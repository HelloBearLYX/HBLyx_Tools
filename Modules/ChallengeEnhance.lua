local ADDON_NAME, addon = ...
local L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)
local LibKS = LibStub("LibKeystone")

---@class ChallengeEnhance
---@field buttons table ChallengeEnhance buttons
---@field eventFrame frame Handle Blizzard PVEFrame loaded
---@field modName string module name for registering in core
---@field keystoneFrame frame frame showing teammates' keystone info
---@field keystoneRows table array of up to KEYSTONE_MAX_ROWS row frames (icon + dungeonName + playerName), one per teammate; row.name tracks which teammate currently occupies it
---@field leaderName string|nil short name of the current party leader
---@field leaderCacheHooked boolean whether the initial leader cache hook is installed
---@field leaderCacheInitialized boolean whether the leader has been cached on first PVEFrame show
local ChallengeEnhance = {
    modName = "ChallengeEnhance",
    buttons = {},
    loaded = false,
    updateHooked = false,
    keystoneShowHooked = false,
    keystoneFrame = nil,
    keystoneRows = nil,
    leaderName = nil,
    leaderCacheHooked = false,
    leaderCacheInitialized = false,
    weeklyFrame = nil,
    weeklyLines = nil,
    eventFrame = CreateFrame("Frame", ADDON_NAME .. "_ChallengeEnhanceEvent"),
}

local HOOK_UPDATE_DELAY = 0.5
local EVENT_UPDATE_DELAY = 1

local KEYSTONE_MAX_ROWS = 5 -- a full party (4 members + self)
local KEYSTONE_ICON_SIZE = 30
local KEYSTONE_ROW_SPACING = 2
local KEYSTONE_RATING_WIDTH = 48
local KEYSTONE_LEVEL_FONT_SIZE = 16
local KEYSTONE_TEXT_FONT_SIZE = 12

local WEEKLY_WIDTH = 240
local KEYSTONE_FRAME_HEIGHT = KEYSTONE_MAX_ROWS * KEYSTONE_ICON_SIZE + (KEYSTONE_MAX_ROWS - 1) * KEYSTONE_ROW_SPACING + 8 - 5
local WEEKLY_FONT_SIZE = 12
local WEEKLY_LINE_SPACING = 2

---Get the display color for a keystone level
---@param keyLevel integer keystone level
---@return ColorMixin color configured tier color for the level
local function GetKeyLevelColor(keyLevel)
    local setting
    if keyLevel >= 20 then setting = "TierColorHero"
    elseif keyLevel >= 13 then setting = "TierColorLegendary"
    elseif keyLevel >= 11 then setting = "TierColorEpic"
    elseif keyLevel >= 8 then setting = "TierColorRare"
    elseif keyLevel >= 5 then setting = "TierColorUncommon"
    else setting = "TierColorDefault" end
    local r, g, b = addon.Utility:HexToRGB(addon.db[ChallengeEnhance.modName][setting])
    return CreateColor(r, g, b, 1)
end

---Get the display color for a player's Mythic+ rating
---@param playerRating number Mythic+ rating
---@return table color configured tier color for the rating
local function GetPlayerRatingColor(playerRating)
    local setting
    if playerRating >= 3900 then setting = "TierColorHero"
    elseif playerRating >= 3200 then setting = "TierColorLegendary"
    elseif playerRating >= 2400 then setting = "TierColorEpic"
    elseif playerRating >= 1600 then setting = "TierColorRare"
    elseif playerRating >= 960 then setting = "TierColorUncommon"
    else setting = "TierColorDefault" end
    local r, g, b = addon.Utility:HexToRGB(addon.db[ChallengeEnhance.modName][setting])
    return { r = r, g = g, b = b }
end

---Wrap text in a color escape sequence using only a color's r/g/b fields
---@param text string text to color
---@param color table|nil table with r,g,b fields, or nil to leave text uncolored
---@return string text color-wrapped text
local function WrapTextColor(text, color)
    if not color then return text end
    return string.format("|cff%02x%02x%02x%s|r", color.r * 255, color.g * 255, color.b * 255, text)
end

---Refresh the level and rating text colors for a keystone row
---@param row frame keystone row
local function RefreshKeystoneRowColors(row)
    if type(row.keyLevel) == "number" and row.keyLevel > 0 then
        row.icon.level:SetText(WrapTextColor(tostring(row.keyLevel), GetKeyLevelColor(row.keyLevel)))
    else
        row.icon.level:SetText("")
    end

    if type(row.ratingValue) == "number" then
        row.playerRating:SetText(WrapTextColor(string.format("%d", row.ratingValue), GetPlayerRatingColor(row.ratingValue)))
    else
        row.playerRating:SetText("")
    end
end

local NAME_TO_INFO = {}
for mapID, mapInfo in pairs(addon.data.SEASON_MAP) do
    if mapInfo.short then
        NAME_TO_INFO[mapInfo.name] = mapID
    end
end

-- MARK: Initialize

---Intialize(Constructor)
---@return ChallengeEnhance ChallengeEnhance a ChallengeEnhance object
function ChallengeEnhance:Initialize()
    self.portals = {}
    self.lastUpdate = 0

    return self
end

-- MARK: GetPortalID

---Get portalID for a specific mapID
---@param mapID integer mapID of the dungeon
---@return integer|nil portalID of the dungeon, return nil if not found
local function GetPortalID(mapID)
    local portalID = addon.data.SEASON_MAP[mapID] and addon.data.SEASON_MAP[mapID].portalID or nil
    if type(portalID) == "table" then
        for _, id in ipairs(portalID) do
            if C_SpellBook.IsSpellInSpellBook(id) then
                return id
            end
        end
        return portalID[1]
    end

    return portalID
end

-- MARK:Tooltip

---UpdateTooltip for ChallengeEnhance buttons
---@param parent frame parent frame of the button
---@param mapID integer mapID of the dungeon
local function UpdateTooltip(parent, mapID)
    local onEnterParent = parent:GetScript("OnEnter")
    if onEnterParent then
        onEnterParent(parent)
    end

    if addon.states["inCombat"] then
        return
    end

    local portalID = GetPortalID(mapID)
    local portalName =  portalID and C_Spell.GetSpellInfo(portalID).name or ""

    if not C_SpellBook.IsSpellInSpellBook(portalID) then
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine(portalName .. ":", L["NotLearned"], 1, 1, 1, 1, 0, 0)
    else
        local cooldown = C_Spell.GetSpellCooldownDuration(portalID):GetRemainingDuration()
        if not issecretvalue(cooldown) then
            GameTooltip:AddLine(" ")
            if cooldown <= 0 then
                GameTooltip:AddDoubleLine(portalName .. ":", L["Ready"], 1, 1, 1, 0, 1, 0)
            else
                GameTooltip:AddDoubleLine(portalName .. ":", tostring(SecondsToTime(cooldown)), 1, 1, 1, 1, 0, 0)
            end
        end
    end

    GameTooltip:Show()
end

-- MARK: Refresh Map Info

local function RefreshMapInfo(self, mapID)
    local button = self.buttons[mapID]
    if button then
        local mapBestInfo = C_MythicPlus.GetSeasonBestForMap(mapID)
        local level = mapBestInfo and mapBestInfo.level or 0
        local levelColor = GetKeyLevelColor(level)
        if level and addon.db[self.modName]["LevelEnabled"] and level > 0 then
            button.level:SetText(WrapTextColor(tostring(level), levelColor))
        else
            button.level:SetText("")
        end

        local score = select(2, C_MythicPlus.GetSeasonBestAffixScoreInfoForMap(mapID)) or 0
        if score and addon.db[self.modName]["ScoreEnabled"] and score > 0 then
            button.score:SetText(WrapTextColor(tostring(score), levelColor))
        else
            button.score:SetText("")
        end

        local name = addon.data.SEASON_MAP[mapID] and addon.data.SEASON_MAP[mapID].short or ""
        if name and addon.db[self.modName]["NameEnabled"] then
            button.mapName:SetText(name)
        else
            button.mapName:SetText("")
        end
    end
end

--MARK: UpdateStyle

---Anchor keystoneFrame to ChallengesFrame with the configured offsets
---@param self ChallengeEnhance self
local function ApplyKeystonePosition(self)
    local db = addon.db[self.modName]
    self.keystoneFrame:ClearAllPoints()
    self.keystoneFrame:SetPoint("BOTTOMLEFT", ChallengesFrame, "BOTTOMRIGHT", tonumber(db["KeystoneX"]) or 5, tonumber(db["KeystoneY"]) or 0)
end

---Anchor weeklyFrame to PVEFrame with the configured offsets
---@param self ChallengeEnhance self
local function ApplyWeeklyPosition(self)
    local db = addon.db[self.modName]
    self.weeklyFrame:ClearAllPoints()
    self.weeklyFrame:SetPoint("TOPLEFT", PVEFrame, "TOPRIGHT", tonumber(db["WeeklyX"]) or 5, tonumber(db["WeeklyY"]) or 0)
end

---Update style settings and render it in-game for ChallengeEnhance
function ChallengeEnhance:UpdateStyle()
    if self.keystoneFrame then
        self.keystoneFrame:SetScale(tonumber(addon.db[self.modName]["KeystoneScale"]) or 1)
        ApplyKeystonePosition(self)
    end

    for _, row in ipairs(self.keystoneRows or {}) do
        RefreshKeystoneRowColors(row)
    end

    if self.weeklyFrame then
        self.weeklyFrame:SetScale(tonumber(addon.db[self.modName]["WeeklyScale"]) or 1)
        ApplyWeeklyPosition(self)
    end

    for mapID, button in pairs(self.buttons) do
        button.level:SetFont(
            addon.LSM:Fetch("font", addon.db[self.modName]["Font"]) or addon.DEFAULTS.font,
            addon.db[self.modName]["LevelFontSize"],
            "OUTLINE"
        )
        button.level:ClearAllPoints()
        button.level:SetPoint("CENTER", button, addon.db[self.modName]["LevelAnchor"], addon.db[self.modName]["LevelX"], addon.db[self.modName]["LevelY"])

        button.score:SetFont(
            addon.LSM:Fetch("font", addon.db[self.modName]["Font"]) or addon.DEFAULTS.font,
            addon.db[self.modName]["ScoreFontSize"],
            "OUTLINE"
        )
        button.score:ClearAllPoints()
        button.score:SetPoint("CENTER", button, addon.db[self.modName]["ScoreAnchor"], addon.db[self.modName]["ScoreX"], addon.db[self.modName]["ScoreY"])

        button.mapName:SetFont(
            addon.LSM:Fetch("font", addon.db[self.modName]["Font"]) or addon.DEFAULTS.font,
            addon.db[self.modName]["NameFontSize"],
            "OUTLINE"
        )
        button.mapName:ClearAllPoints()
        button.mapName:SetPoint("CENTER", button, addon.db[self.modName]["NameAnchor"], addon.db[self.modName]["NameX"], addon.db[self.modName]["NameY"])
    
        RefreshMapInfo(self, mapID)
    end
end

-- MARK: UpdateButtons

local function UpdateButtonHelper(self)
    for _, icon in pairs(ChallengesFrame.DungeonIcons) do
        local mapID = icon.mapID
        local button = self.buttons[mapID]
        if button then
            if button:GetParent() ~= icon then
                button:ClearAllPoints()
                button:SetParent(icon)
                button:SetAllPoints()
            end
            RefreshMapInfo(self, mapID)
            -- Only refresh tooltip content while the icon tooltip is currently shown.
            if GameTooltip:IsOwned(icon) then
                UpdateTooltip(icon, mapID)
            end
        end
    end
end

---Update buttons for ChallengeEnhance
---@param self ChallengeEnhance self
---@param delay number delay time for updating buttons, default is 0.25s
local function UpdateButtons(self, delay)
    -- modify the delay to only update the last trigger
    -- make a timer to update buttons after the specified delay
    -- if there is a recent update within the delay, schedule an update instead of updating immediately
    if not delay then delay = 0.5 end
    if not ChallengesFrame or not ChallengesFrame.DungeonIcons then return end
    local now = GetTime()
    if self.loaded == false or self.lastUpdate + delay >= now then
        -- cancel the previous timer if it exists
        if self.timer then
            self.timer:Cancel()
            self.timer = nil
        end
        self.timer = C_Timer.NewTimer(delay, function() UpdateButtonHelper(self) end)
        self.lastUpdate = now
        return
    end

    self.lastUpdate = now
    UpdateButtonHelper(self)
end

-- MARK: CreateButtons

---Create buttons and stored them in self.buttons
---@param self ChallengeEnhance self
local function CreateButtons(self)
    for _, icon in pairs(ChallengesFrame.DungeonIcons) do
        local mapID = icon.mapID
        -- level text on the icon, keep a reference in button.level
        local level = icon.HighestLevel

        if mapID and not self.buttons[mapID] then
            local portalID = GetPortalID(mapID)
            local button = CreateFrame("Button", nil, icon, "InsecureActionButtonTemplate")
            button:SetAllPoints()
            button:RegisterForClicks("AnyDown", "AnyUp")
            button:SetAttribute("type", "spell")
            button:SetAttribute("spell", portalID)

            button.selectOverlay = button:CreateTexture(nil, "HIGHLIGHT")
            button.selectOverlay:SetAllPoints()
            button.selectOverlay:SetBlendMode("ADD")
            button.selectOverlay:SetColorTexture(1, 1, 1, 0.25)
            
            button.score = button:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            button.mapName = button:CreateFontString(nil, "OVERLAY", "GameFontHighlight")

            button.level = level

            button:SetScript("OnEnter", function(self)
                UpdateTooltip(icon, mapID)
            end)
            button:SetScript("OnLeave", function(self)
                if GameTooltip:IsOwned(icon) then
                    GameTooltip:Hide()
                end
            end)

            if portalID then
                self.portals[portalID] = addon.data.SEASON_MAP[mapID].name or ""
            end

            self.buttons[mapID] = button

            self.buttons[mapID]:Show()
        end
    end

    self.lastUpdate = GetTime()
end

-- MARK: Keystone Frame

---Strip the realm suffix off a full player name
---@param fullName string full player name, possibly with "-Realm" suffix
---@return string name name without the realm suffix
local function StripRealm(fullName)
    if not fullName then return "?" end
    return Ambiguate(fullName, "short") or fullName:match("^([^%-]+)") or fullName
end

---Cache the current party leader's short name
---@param self ChallengeEnhance self
local function UpdateGroupLeader(self)
    if self.keystoneFrame and self.keystoneFrame.leaderIcon then
        self.keystoneFrame.leaderIcon:Hide()
    end

    self.leaderName = nil
    if not IsInGroup() or IsInRaid() then return end

    for i = 0, GetNumGroupMembers() - 1 do
        local unit = i == 0 and "player" or "party" .. i
        if UnitIsGroupLeader(unit) then
            self.leaderName = StripRealm(UnitName(unit))
            return
        end
    end
end

---Place the cached leader marker on a row's keystone icon
---@param self ChallengeEnhance self
---@param row frame keystone row
local function ShowLeaderIcon(self, row)
    local leaderIcon = self.keystoneFrame and self.keystoneFrame.leaderIcon
    if not leaderIcon then return end

    leaderIcon:SetParent(row.icon)
    leaderIcon:ClearAllPoints()
    leaderIcon:SetPoint("TOPLEFT", row.icon, "TOPLEFT", -2, 2)
    leaderIcon:Show()
end

---Cache the leader when PVEFrame is first opened
---@param self ChallengeEnhance self
local function HookInitialGroupLeaderCache(self)
    if not PVEFrame or self.leaderCacheHooked then return end

    self.leaderCacheHooked = true
    local function OnPVEFrameShow()
        if self.leaderCacheInitialized then return end
        UpdateGroupLeader(self)
        self.leaderCacheInitialized = true
        for _, row in ipairs(self.keystoneRows or {}) do
            if self.leaderName and row.name and StripRealm(row.name) == self.leaderName then
                ShowLeaderIcon(self, row)
                break
            end
        end
    end
    PVEFrame:HookScript("OnShow", OnPVEFrameShow)
    if PVEFrame:IsShown() then
        OnPVEFrameShow()
    end
end

---Build a short name -> classFile lookup for everyone currently in the group
---@return table classMap short name -> classFile
local function BuildClassColorMap()
    local map = {}
    if IsInGroup() then
        local prefix = IsInRaid() and "raid" or "party"
        local count = GetNumGroupMembers()
        for i = 1, (IsInRaid() and count or count - 1) do
            local unit = prefix .. i
            local name = UnitName(unit)
            local _, classFile = UnitClass(unit)
            if name and classFile then
                map[name] = classFile
            end
        end
    end

    local myName = UnitName("player")
    local _, myClassFile = UnitClass("player")
    if myName and myClassFile then
        map[myName] = myClassFile
    end

    return map
end

---Find the row currently showing a teammate's keystone, or the first still-empty row to claim for a new teammate
---@param self ChallengeEnhance self
---@param name string party member name
---@return frame|nil row row already assigned to name, the first empty row, or nil if all rows are taken
local function FindKeystoneRow(self, name)
    local emptyRow
    for _, row in ipairs(self.keystoneRows) do
        if row.name == name then
            return row
        elseif not emptyRow and not row.name then
            emptyRow = row
        end
    end
    return emptyRow
end

---Push a teammate's keystone from LibKeystone straight into its row, with no intermediate cache
---@param self ChallengeEnhance self
---@param name string party member name
---@param keyLevel integer keystone level
---@param keyChallengeMapID integer keystone challenge map ID
---@param playerRating number|nil Mythic+ rating
local function RenderKeystoneRow(self, name, keyLevel, keyChallengeMapID, playerRating)
    local row = FindKeystoneRow(self, name)
    if not row then return end -- more reports than rows, ignore the overflow

    row.name = name
    row.keyLevel = keyLevel
    row.ratingValue = playerRating
    row:Show()

    local classMap = BuildClassColorMap()
    local shortName = StripRealm(name)
    local nameColor = RAID_CLASS_COLORS[classMap[shortName]]
    row.playerName:SetText(WrapTextColor(shortName, nameColor))
    RefreshKeystoneRowColors(row)
    if self.leaderName and shortName == self.leaderName then
        ShowLeaderIcon(self, row)
    end

    if keyLevel <= 0 then
        row.icon.art:SetTexture(nil)
        row.dungeonName:SetText(L["NotAcquired"])
    else
        local mapName, _, _, mapTexture = C_ChallengeMode.GetMapUIInfo(keyChallengeMapID)
        local mapID = mapName and NAME_TO_INFO[mapName]
        local seasonInfo = mapID and addon.data.SEASON_MAP[mapID]
        row.icon.art:SetTexture(mapTexture or 134400)
        row.dungeonName:SetText(seasonInfo and seasonInfo.name or (mapName or ""))
    end
end

---Create a single keystone row with a keystone icon, two left-side labels, and a centered rating
---@param self ChallengeEnhance self
---@param parent frame frame to parent the row to
---@param index integer row index, used to anchor beneath the previous row
---@return frame row row frame with .icon (icon.art texture, icon.level fontString), .dungeonName, .playerName, and .playerRating fields
local function CreateKeystoneRow(self, parent, index)
    local row = CreateFrame("Frame", nil, parent)
    local rowWidth = WEEKLY_WIDTH - 8
    local textWidth = rowWidth - KEYSTONE_ICON_SIZE - KEYSTONE_RATING_WIDTH - 12
    row:SetSize(rowWidth, KEYSTONE_ICON_SIZE)
    if index == 1 then
        row:SetPoint("TOPLEFT", parent, "TOPLEFT", 4, -4)
    else
        row:SetPoint("TOPLEFT", self.keystoneRows[index - 1], "BOTTOMLEFT", 0, -KEYSTONE_ROW_SPACING)
    end

    local icon = CreateFrame("Frame", nil, row, "BackdropTemplate")
    icon:SetSize(KEYSTONE_ICON_SIZE, KEYSTONE_ICON_SIZE)
    icon:SetPoint("LEFT", row, "LEFT", 0, 0)
    icon:SetBackdrop({
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
        insets = { left = 0, right = 0, top = 0, bottom = 0 },
    })
    icon:SetBackdropBorderColor(0, 0, 0, 1)

    -- the dungeon's portal icon texture, swapped whenever the cached keystone changes
    icon.art = icon:CreateTexture(nil, "BACKGROUND")
    icon.art:SetAllPoints()

    icon.level = icon:CreateFontString(nil, "OVERLAY")
    icon.level:SetPoint("CENTER", icon, "CENTER", 0, 0)
    icon.level:SetFont(addon.DEFAULTS.font, KEYSTONE_LEVEL_FONT_SIZE, "OUTLINE")
    row.icon = icon

    local dungeonName = row:CreateFontString(nil, "OVERLAY")
    dungeonName:SetPoint("TOPLEFT", icon, "TOPRIGHT", 4, 0)
    dungeonName:SetSize(textWidth, KEYSTONE_ICON_SIZE / 2)
    dungeonName:SetJustifyH("LEFT")
    dungeonName:SetFont(addon.DEFAULTS.font, KEYSTONE_TEXT_FONT_SIZE, "OUTLINE")
    row.dungeonName = dungeonName

    local playerName = row:CreateFontString(nil, "OVERLAY")
    playerName:SetPoint("BOTTOMLEFT", icon, "BOTTOMRIGHT", 4, 0)
    playerName:SetSize(textWidth, KEYSTONE_ICON_SIZE / 2)
    playerName:SetJustifyH("LEFT")
    playerName:SetFont(addon.DEFAULTS.font, KEYSTONE_TEXT_FONT_SIZE, "OUTLINE")
    row.playerName = playerName

    local playerRating = row:CreateFontString(nil, "OVERLAY")
    playerRating:SetPoint("RIGHT", row, "RIGHT", -4, 0)
    playerRating:SetSize(KEYSTONE_RATING_WIDTH, KEYSTONE_ICON_SIZE)
    playerRating:SetJustifyH("CENTER")
    playerRating:SetJustifyV("MIDDLE")
    playerRating:SetFont(addon.DEFAULTS.font, KEYSTONE_TEXT_FONT_SIZE, "OUTLINE")
    row.playerRating = playerRating

    return row
end

---Create the keystoneFrame anchored to the right of ChallengesFrame, with up to KEYSTONE_MAX_ROWS rows
---@param self ChallengeEnhance self
local function CreateKeystoneFrame(self)
    local frame = CreateFrame("Frame", ADDON_NAME .. "_ChallengeEnhanceKeystoneFrame", ChallengesFrame, "BackdropTemplate")
    frame:SetSize(WEEKLY_WIDTH, KEYSTONE_FRAME_HEIGHT)
    frame:SetPoint("BOTTOMLEFT", ChallengesFrame, "BOTTOMRIGHT", 5, 0)
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        tile = false,
        edgeSize = 1,
        insets = { left = 0, right = 0, top = 0, bottom = 0 }
    })
    frame:SetBackdropColor(0, 0, 0, 0.5)
    frame:SetBackdropBorderColor(0, 0, 0, 1)
    frame:SetScale(tonumber(addon.db[self.modName]["KeystoneScale"]) or 1)

    frame.leaderIcon = frame:CreateTexture(nil, "OVERLAY")
    frame.leaderIcon:SetSize(10, 10)
    frame.leaderIcon:SetTexture("Interface\\GroupFrame\\UI-Group-LeaderIcon")
    frame.leaderIcon:Hide()

    self.keystoneFrame = frame
    ApplyKeystonePosition(self)
    self.keystoneRows = {}
    for i = 1, KEYSTONE_MAX_ROWS do
        self.keystoneRows[i] = CreateKeystoneRow(self, frame, i)
    end
end

---Read the player's own keystone directly and push it into the first row, bypassing LibKeystone entirely
---@param self ChallengeEnhance self
local function RecordOwnKeystone(self)
    local myName = UnitName("player")
    if not myName then return end

    RenderKeystoneRow(
        self,
        myName,
        C_MythicPlus.GetOwnedKeystoneLevel() or 0,
        C_MythicPlus.GetOwnedKeystoneChallengeMapID() or 0
    )
end

---Clear every row and request fresh keystones from the party; rows are repopulated directly as LibKeystone reports arrive
---@param self ChallengeEnhance self
local function RefreshKeystoneFrame(self)
    if not self.keystoneFrame then return end

    self.keystoneFrame.leaderIcon:Hide()
    for _, row in ipairs(self.keystoneRows) do
        row.name = nil
        row:Hide()
    end
    -- surface any error instead of letting it silently abort the rebuild
    local ok, err = pcall(RecordOwnKeystone, self)
    if not ok then geterrorhandler()(err) end
    LibKS.Request("PARTY")
end

-- MARK: Weekly Frame

---Generate the weekly report lines rendered in weeklyFrame
---Each line: dungeon_short(count): level1, level2, ... with completed runs green and incompleted runs red
---@return string[] lines array of strings, one per line
local function GenerateWeeklyReport()
    -- only this week's runs, include incompleted runs, current season only
    local history = C_MythicPlus.GetRunHistory(false, true, true) or {}

    table.sort(history, function(a, b)
        if a.level ~= b.level then return a.level > b.level end
        if a.completed ~= b.completed then return a.completed end
        return a.mapChallengeModeID < b.mapChallengeModeID
    end)

    local groups = {}
    local topEight = {}
    for _, run in ipairs(history) do
        local mapID = run.mapChallengeModeID
        local info = addon.data.SEASON_MAP[mapID]
        if info then
            local color = run.completed and { r = 0, g = 1, b = 0 } or { r = 1, g = 0, b = 0 }
            local levelText = WrapTextColor(tostring(run.level), color)
            local shortName = info.short or info.name or tostring(mapID)
            if #topEight < 8 then
                topEight[#topEight + 1] = levelText .. "  " .. shortName
            end

            local group = groups[mapID]
            if not group then
                group = { levels = {} }
                groups[mapID] = group
            end
            group.levels[#group.levels + 1] = levelText
        end
    end

    local highlightRGBA = addon.UICore:GetHighlightColor()
    local highlight = { r = highlightRGBA[1], g = highlightRGBA[2], b = highlightRGBA[3] }
    local lines = {}
    lines[#lines + 1] = WrapTextColor(L["WeeklyTop8"], highlight)
    for i = 1, 8 do
        lines[#lines + 1] = "  " .. (topEight[i] or "-")
    end

    local order = {}
    local total = 0
    for mapID, info in pairs(addon.data.SEASON_MAP) do
        if info.enabled or groups[mapID] then
            order[#order + 1] = mapID
        end
        if groups[mapID] then
            total = total + #groups[mapID].levels
        end
    end
    table.sort(order)

    local countColor = { r = 1, g = 0.49, b = 0.04 }
    lines[#lines + 1] = WrapTextColor(L["WeeklyTotal"], highlight) .. " " .. WrapTextColor(tostring(total), countColor)
    for _, mapID in ipairs(order) do
        local info = addon.data.SEASON_MAP[mapID]
        local name = info.short or info.name or tostring(mapID)
        local group = groups[mapID]
        if group then
            lines[#lines + 1] = string.format("%s(%s): %s", name, WrapTextColor(tostring(#group.levels), countColor), table.concat(group.levels, ", "))
        else
            lines[#lines + 1] = string.format("%s(%s): -", name, WrapTextColor("0", countColor))
        end
    end
    return lines
end

---Re-render weeklyFrame from GenerateWeeklyReport, only while PVEFrame is shown
---@param self ChallengeEnhance self
local function RefreshWeeklyFrame(self)
    if not self.weeklyFrame or not PVEFrame or not PVEFrame:IsShown() then return end

    local lines = GenerateWeeklyReport() or {}
    local lineHeight = WEEKLY_FONT_SIZE + WEEKLY_LINE_SPACING
    for i, text in ipairs(lines) do
        local line = self.weeklyLines[i]
        if not line then
            line = self.weeklyFrame:CreateFontString(nil, "OVERLAY")
            line:SetFont(addon.DEFAULTS.font, WEEKLY_FONT_SIZE, "OUTLINE")
            line:SetJustifyH("LEFT")
            line:SetWidth(WEEKLY_WIDTH - 8)
            line:SetPoint("TOPLEFT", self.weeklyFrame, "TOPLEFT", 4, -4 - (i - 1) * lineHeight)
            self.weeklyLines[i] = line
        end
        line:SetText(text)
        line:Show()
    end
    for i = #lines + 1, #self.weeklyLines do
        self.weeklyLines[i]:SetText("")
        self.weeklyLines[i]:Hide()
    end
end

---Create the weeklyFrame anchored to the top right of PVEFrame, refreshed whenever PVEFrame is shown
---@param self ChallengeEnhance self
local function CreateWeeklyFrame(self)
    local frame = CreateFrame("Frame", ADDON_NAME .. "_ChallengeEnhanceWeeklyFrame", PVEFrame, "BackdropTemplate")
    -- default height: weekly + keystone = PVEFrame height
    frame:SetSize(WEEKLY_WIDTH, math.max(PVEFrame:GetHeight() - KEYSTONE_FRAME_HEIGHT, 1))
    frame:SetPoint("TOPLEFT", PVEFrame, "TOPRIGHT", 5, 0)
    frame:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        tile = false,
        edgeSize = 1,
        insets = { left = 0, right = 0, top = 0, bottom = 0 }
    })
    frame:SetBackdropColor(0, 0, 0, 0.5)
    frame:SetBackdropBorderColor(0, 0, 0, 1)
    frame:SetScale(tonumber(addon.db[self.modName]["WeeklyScale"]) or 1)

    self.weeklyFrame = frame
    ApplyWeeklyPosition(self)
    self.weeklyLines = {}

    PVEFrame:HookScript("OnShow", function() RefreshWeeklyFrame(self) end)
    RefreshWeeklyFrame(self)
end

---Create buttons for dungeons in the PVEFrame
---This must be executed after Blizzard_ChallengesUI loaded the PVEFrame and its icons
---@return boolean success if the buttons are created
function ChallengeEnhance:Create()
    if addon.states["inCombat"] or not ChallengesFrame or not ChallengesFrame.DungeonIcons then return false end

    if addon.db[self.modName]["TeamKeystone"] then
        HookInitialGroupLeaderCache(self)
    end

    if ChallengesFrame.Update and not self.updateHooked then
        local firstExecute = true
        hooksecurefunc(ChallengesFrame, "Update", function()
            -- only execute once when all dungeon icons are set up by Blizzard_ChallengesUI
            -- and #ChallengesFrame.DungeonIcons >= #ChallengesFrame.maps -> latent callback can wait till the dungeon icons are set, not need to check whether Blizzard_ChallengesUI set all icons up
            if firstExecute  then
                -- use a callback function to execute this later after all dungeon icons are sorted
                C_Timer.After(0.25, function ()
                    if addon.states["inCombat"] or not ChallengesFrame or not ChallengesFrame.DungeonIcons then return end
                    CreateButtons(self)
                    self:UpdateStyle()
                    UpdateButtons(self, 0)

                    if addon.db[self.modName]["WeeklyEnabled"] and not self.weeklyFrame and PVEFrame then
                        CreateWeeklyFrame(self)
                    end

                    if addon.db[self.modName]["TeamKeystone"] and not self.keystoneFrame then
                        CreateKeystoneFrame(self)
                        LibKS.Register(self, function(keyLevel, keyChallengeMapID, playerRating, name, channel)
                            if channel ~= "PARTY" then return end
                            -- LibKeystone invokes this via securecallfunction, which silently swallows errors, so surface them ourselves
                            local ok, err = pcall(RenderKeystoneRow, self, name, keyLevel, keyChallengeMapID, playerRating)
                            if not ok then geterrorhandler()(err) end
                        end)
                        RefreshKeystoneFrame(self)
                    end
                end)
                firstExecute = false
            else
                UpdateButtons(self, HOOK_UPDATE_DELAY)
            end
        end)
        self.updateHooked = true
    end

    if addon.db[self.modName]["TeamKeystone"] and not self.keystoneShowHooked then
        hooksecurefunc(ChallengesFrame, "Show", function()
            RefreshKeystoneFrame(self)
        end)
        self.keystoneShowHooked = true
    end

    return true
end

--MARK: Register Event

---Register ChallengeEnhance for "Blizzard_ChallengesUI" loaded
---This only run once after loaded
function ChallengeEnhance:RegisterEvents()
    -- this feature only load on Blizzard_ChallengesUI loaded
    self.eventFrame:RegisterEvent("ADDON_LOADED")
    if addon.db.ChallengeEnhance.PortalPartyMessage then
        addon.core:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED", self.eventFrame, self.modName, "player")
    end
    addon.core:RegisterEvent("GROUP_ROSTER_UPDATE", self.eventFrame, self.modName)

    self.eventFrame:SetScript("OnEvent", function(_, event, ...)
        if event == "ADDON_LOADED" then
            local name = ...
            if name == "Blizzard_ChallengesUI" then
                self.loaded = addon.core:GetModule(ChallengeEnhance.modName):Create()
                if self.loaded then
                    self.eventFrame:UnregisterEvent("ADDON_LOADED")
                end
            end
        elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
            local unit, _, spellID = ...
            if unit ~= "player" then return end
            if self.portals[spellID] then
                local msg = L["PortalUsed"]:format(self.portals[spellID])
                if IsInGroup() then
                    C_ChatInfo.SendChatMessage(msg, "PARTY")
                end
            end
        elseif event == "GROUP_ROSTER_UPDATE" then
            UpdateGroupLeader(self)
            RefreshKeystoneFrame(self)
        else
            UpdateButtons(self, EVENT_UPDATE_DELAY)
        end
    end)
end

---Unregister events
function ChallengeEnhance:UnregisterEvents()
    self.eventFrame:UnregisterEvent("ADDON_LOADED")
    addon.core:UnregisterEvent("UNIT_SPELLCAST_SUCCEEDED", self.eventFrame, self.modName)
    addon.core:UnregisterEvent("GROUP_ROSTER_UPDATE", self.eventFrame, self.modName)
end

-- MARK: Register Module
addon.core:RegisterModule(ChallengeEnhance.modName, L["ChallengeEnhanceSettings"], function() return ChallengeEnhance:Initialize() end)