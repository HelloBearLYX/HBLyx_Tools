local ADDON_NAME, addon = ...
local L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)

---@class TargetedSpells
local TargetedSpells = {
    modName = "TargetedSpells",
    head = nil, -- the head frame of the module, every icon is centered around it
    shards = {}, -- frames registering the nameplate unit events (a unit event only accepts a limited number of tokens)
    spareFrames = {}, -- frame pool, local to this module
    activeFrames = {}, -- ordered list of the showing icons (cast order)
    unitFrames = {}, -- unit token -> icon
    idleUnits = {}, -- unit tokens known not to be casting, skips the very frequent UNIT_TARGET
    testing = false,
}

-- MARK: Constants

local Anchors = addon.Utility.Anchors
local Grows = addon.Utility.Grows

local CAST_DELAY = 0.2 -- the target of a cast is not resolved right when it starts
local MAX_NAMEPLATES = 40
local TEST_SPELLS = {1259790, 105174, 116858}
local UNKNOWN_ICON = 134400
local COOLDOWN_TEXT_SCALE = 0.75 -- same as AuraHelper, the template's countdown text auto-sizes with the frame
local VISIBLE_COLOR = CreateColor(1, 1, 1, 1)
local HIDDEN_COLOR = CreateColor(1, 1, 1, 0)

local UNIT_EVENTS = {
    "UNIT_TARGET",
    "UNIT_SPELLCAST_START",
    "UNIT_SPELLCAST_STOP",
    "UNIT_SPELLCAST_INTERRUPTED",
    "UNIT_SPELLCAST_CHANNEL_START",
    "UNIT_SPELLCAST_CHANNEL_STOP",
    "UNIT_SPELLCAST_EMPOWER_START",
    "UNIT_SPELLCAST_EMPOWER_STOP",
}

local START_EVENTS = {
    UNIT_SPELLCAST_START = true,
    UNIT_SPELLCAST_CHANNEL_START = true,
    UNIT_SPELLCAST_EMPOWER_START = true,
}

local STOP_EVENTS = {
    UNIT_SPELLCAST_STOP = true,
    UNIT_SPELLCAST_INTERRUPTED = true,
    UNIT_SPELLCAST_CHANNEL_STOP = true,
    UNIT_SPELLCAST_EMPOWER_STOP = true,
}

local targetTokens = setmetatable({}, {
    __index = function(tokens, unit)
        local token = unit .. "target"
        tokens[unit] = token
        return token
    end,
})

-- MARK: Initialize

---Initialize (Constructor)
---@return TargetedSpells? TargetedSpells a TargetedSpells object, nil if the client lacks the required APIs
function TargetedSpells:Initialize()
    if not PlayerIsSpellTarget or not UnitCastingDuration or not UnitChannelDuration then
        return nil
    end

    local size = addon.db[self.modName].IconSize
    self.head = CreateFrame("Frame", ADDON_NAME .. self.modName, UIParent)
    self.head:SetSize(size, size)
    self.head:Hide()

    return self
end

-- MARK: Cast Helpers

---Whether the module is active for the current specialization, the test mode ignores it
---@param self TargetedSpells
---@return boolean
local function IsActive(self)
    if addon.db[self.modName].ShowAsTank then
        return true
    end

    local specID = addon.states.playerSpec
    return not (specID and GetSpecializationRoleByID(specID) == "TANK")
end

---Whether the cast of the unit is worth tracking: in combat, hostile, and not aimed at an enemy or an outsider
---@param unit string
---@return boolean
local function IsRelevant(unit)
    if not UnitAffectingCombat(unit) or UnitCanAssist("player", unit) then
        return false
    end

    local target = targetTokens[unit]
    if UnitExists(target)
        and (not UnitIsVisible(target) or UnitCanAttack("player", target) or IsInGroup() and not UnitInParty(target)) then
        return false
    end

    return true
end

---Get the current cast/channel of the unit
---@param unit string
---@return boolean isChannel
---@return any spellID nil if the unit is not casting
---@return any duration a DurationObject, nil if unavailable (e.g. unit out of sight)
local function GetCastInformation(unit)
    local _, _, _, _, _, _, _, _, castSpellID = UnitCastingInfo(unit)
    if castSpellID ~= nil then
        return false, castSpellID, UnitCastingDuration(unit)
    end

    local _, _, _, _, _, _, _, channelSpellID = UnitChannelInfo(unit)
    if channelSpellID == nil then
        return false, nil, nil
    end

    return true, channelSpellID, UnitChannelDuration(unit)
end

-- MARK: Icon Pool

---Create an icon
---@param self TargetedSpells
---@return Frame icon
local function CreateIcon(self)
    local icon = CreateFrame("Frame", nil, self.head)

    icon.texture = icon:CreateTexture(nil, "BACKGROUND")
    icon.texture:SetAllPoints()
    icon.texture:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    icon.cooldown = CreateFrame("Cooldown", nil, icon, "CooldownFrameTemplate")
    icon.cooldown:SetAllPoints()
    icon.cooldown:SetDrawEdge(false)
    icon.cooldown:SetHideCountdownNumbers(false)
    icon.cooldown:SetCountdownAbbrevThreshold(600)
    icon.cooldown:SetScale(COOLDOWN_TEXT_SCALE)
    -- casts are short, the default threshold would hide the numbers
    if icon.cooldown.SetMinimumCountdownDuration then
        icon.cooldown:SetMinimumCountdownDuration(0)
    end

    icon.border = CreateFrame("Frame", nil, icon, "BackdropTemplate")
    icon.border:SetAllPoints()
    icon.border:SetBackdrop({edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1, insets = {left = 1, right = 1, top = 1, bottom = 1}})
    icon.border:SetBackdropBorderColor(0, 0, 0, 1)

    -- safety net in case the stop event of the cast was missed
    icon.cooldown:SetScript("OnCooldownDone", function()
        if icon.unit and self.unitFrames[icon.unit] == icon then
            self:ReleaseUnit(icon.unit)
        end
    end)

    return icon
end

---Take an icon from the pool, or create one
---@param self TargetedSpells
---@return Frame icon
local function AcquireIcon(self)
    local icon = table.remove(self.spareFrames) or CreateIcon(self)
    table.insert(self.activeFrames, icon)

    return icon
end

---Reset an icon and return it to the pool
---@param self TargetedSpells
---@param icon Frame
local function ReleaseIcon(self, icon)
    for index, active in ipairs(self.activeFrames) do
        if active == icon then
            table.remove(self.activeFrames, index)
            break
        end
    end

    if icon.unit then
        self.unitFrames[icon.unit] = nil
    end

    icon.unit = nil
    icon.hidden = nil
    icon.cooldown:Clear()
    icon:SetAlpha(1)
    icon:ClearAllPoints()
    icon:Hide()
    table.insert(self.spareFrames, icon)
end

-- MARK: Layout

---Get the anchor of the head, and of the icons on it, for a grow layout
---@param grow string Anchors.CENTER, Grows.LEFT or Grows.RIGHT
---@return string anchorFrom
local function GetLayoutAnchor(grow)
    if grow == Grows.LEFT or grow == Grows.RIGHT then
        return (addon.Utility:GetGrowAnchors(grow))
    end

    return Anchors.CENTER
end

---Arrange the visible icons according to the grow layout.
---Centered: around the center of the head, an odd number of icons has one icon at the center,
---an even number of icons has two icons sharing the center.
---Left/Right: the first icon sits on the matching edge of the head and the others grow away from it
---@param self TargetedSpells
local function Relayout(self)
    local db = addon.db[self.modName]
    local size = db.IconSize
    local step = size + db.Gap
    local anchor = GetLayoutAnchor(db.Grow)
    local direction = db.Grow == Grows.LEFT and -1 or 1

    local count = 0
    for _, icon in ipairs(self.activeFrames) do
        if not icon.hidden then
            count = count + 1
        end
    end

    local index = 0
    for _, icon in ipairs(self.activeFrames) do
        if icon.hidden then
            icon:Hide()
        else
            index = index + 1
            icon:SetSize(size, size)
            icon:ClearAllPoints()
            local offset = anchor == Anchors.CENTER and (index - (count + 1) / 2) * step or (index - 1) * step * direction
            icon:SetPoint(anchor, self.head, anchor, offset, 0)
            icon:Show()
        end
    end

    -- the head matches the row so the edit frame of the test mode covers it, it stays fixed at its anchor
    self.head:SetSize(math.max(count * step - db.Gap, size), size)
    self.head:SetShown(count > 0 or self.testing)
end

-- MARK: Process Cast

---Show the icon only if the cast targets the player, without ever branching on a secret value
---@param icon Frame
local function ApplyTargetVisibility(icon)
    local isPlayerTarget = PlayerIsSpellTarget(icon.unit)

    if issecretvalue and issecretvalue(isPlayerTarget) then
        -- the icon keeps its slot, only its alpha follows the secret target
        local color = C_CurveUtil.EvaluateColorFromBoolean(isPlayerTarget, VISIBLE_COLOR, HIDDEN_COLOR)
        icon:SetAlpha(select(4, color:GetRGBA()))
        icon.hidden = nil
    else
        icon:SetAlpha(1)
        icon.hidden = not isPlayerTarget
    end
end

---Release the icon of a unit
---@param unit string
function TargetedSpells:ReleaseUnit(unit)
    local icon = self.unitFrames[unit]
    if icon then
        ReleaseIcon(self, icon)
        Relayout(self)
    end
end

---Release every icon
local function ReleaseAll(self)
    for index = #self.activeFrames, 1, -1 do
        ReleaseIcon(self, self.activeFrames[index])
    end
    table.wipe(self.unitFrames)
    Relayout(self)
end

---Show, update, or release the icon of a unit according to its current cast. Safe to call repeatedly
---@param self TargetedSpells
---@param unit string
local function ProcessUnit(self, unit)
    if self.testing then return end

    local isChannel, spellID, duration = GetCastInformation(unit)
    if not IsActive(self) or spellID == nil or duration == nil or not IsRelevant(unit) or UnitSpellTargetName(unit) == nil then
        self:ReleaseUnit(unit)
        return
    end

    local icon = self.unitFrames[unit]
    if not icon then
        icon = AcquireIcon(self)
        icon.unit = unit
        self.unitFrames[unit] = icon
    end

    icon.texture:SetTexture(C_Spell.GetSpellTexture(spellID) or UNKNOWN_ICON)
    icon.cooldown:SetReverse(isChannel)
    icon.cooldown:SetCooldownFromDurationObject(duration)
    ApplyTargetVisibility(icon)
    Relayout(self)
end

-- MARK: Events

local function OnEvent(self, event, unit)
    if self.testing then return end

    if event == "NAME_PLATE_UNIT_ADDED" then
        self.idleUnits[unit] = nil
        ProcessUnit(self, unit)
    elseif event == "NAME_PLATE_UNIT_REMOVED" then
        self.idleUnits[unit] = nil
        self:ReleaseUnit(unit)
    elseif event == "LOADING_SCREEN_DISABLED" then
        table.wipe(self.idleUnits)
        ReleaseAll(self)
    elseif event == "UNIT_TARGET" then
        if self.idleUnits[unit] then return end

        if select(2, GetCastInformation(unit)) == nil then
            self.idleUnits[unit] = true
            return
        end
        ProcessUnit(self, unit)
    elseif START_EVENTS[event] then
        self.idleUnits[unit] = nil
        C_Timer.After(CAST_DELAY, function() ProcessUnit(self, unit) end)
    elseif STOP_EVENTS[event] then
        self.idleUnits[unit] = true
        self:ReleaseUnit(unit)
    end
end

---Create the shard frames, each one registering as many nameplate tokens as a unit event accepts
local function CreateShards(self)
    local perShard = Constants.UnitEventConstants.MAX_UNIT_TOKENS_IN_EVENT

    for first = 1, MAX_NAMEPLATES, perShard do
        local units = {}
        for token = first, math.min(first + perShard - 1, MAX_NAMEPLATES) do
            table.insert(units, "nameplate" .. token)
        end

        local shard = CreateFrame("Frame", nil, self.head)
        shard:SetScript("OnEvent", function(_, event, unit) OnEvent(self, event, unit) end)
        for _, event in ipairs(UNIT_EVENTS) do
            addon.core:RegisterEvent(event, shard, self.modName, units)
        end
        table.insert(self.shards, shard)
    end
end

---Register events
function TargetedSpells:RegisterEvents()
    CreateShards(self)

    addon.core:RegisterEvent("NAME_PLATE_UNIT_ADDED", self.head, self.modName)
    addon.core:RegisterEvent("NAME_PLATE_UNIT_REMOVED", self.head, self.modName)
    addon.core:RegisterEvent("LOADING_SCREEN_DISABLED", self.head, self.modName)
    self.head:SetScript("OnEvent", function(_, event, unit) OnEvent(self, event, unit) end)

    -- drop the showing icons when switching to a specialization the module is not active for
    addon.core:RegisterStateMonitor("playerSpec", self.modName, function()
        if not self.testing and not IsActive(self) then
            ReleaseAll(self)
        end
    end)

    -- nameplates already shown when the module loads
    for _, plate in ipairs(C_NamePlate.GetNamePlates()) do
        ProcessUnit(self, plate.namePlateUnitToken)
    end
end

---Unregister events
function TargetedSpells:UnregisterEvents()
    for _, shard in ipairs(self.shards) do
        for _, event in ipairs(UNIT_EVENTS) do
            addon.core:UnregisterEvent(event, shard, self.modName)
        end
        shard:SetScript("OnEvent", nil)
    end
    table.wipe(self.shards)

    addon.core:UnregisterEvent("NAME_PLATE_UNIT_ADDED", self.head, self.modName)
    addon.core:UnregisterEvent("NAME_PLATE_UNIT_REMOVED", self.head, self.modName)
    addon.core:UnregisterEvent("LOADING_SCREEN_DISABLED", self.head, self.modName)
    addon.core:UnregisterStateMonitor("playerSpec", self.modName)
    ReleaseAll(self)
end

-- MARK: UpdateStyle

---Update style settings and render them in-game
function TargetedSpells:UpdateStyle()
    local db = addon.db[self.modName]
    -- the option may have just been switched off while icons are showing
    if not self.testing and not IsActive(self) then
        ReleaseAll(self)
    end

    local anchor = GetLayoutAnchor(db.Grow)
    self.head:ClearAllPoints()
    self.head:SetPoint(anchor, UIParent, "CENTER", db.X, db.Y)
    self.head:SetFrameStrata(db.FrameStrata)
    -- children multiply the head alpha, so this stays independent of the alpha driven by the secret target
    self.head:SetAlpha(db.Opacity)
    Relayout(self)

    -- the edit frame drags the head by the anchor of the current layout
    if self.testing then
        addon.Utility:ShowEditFrame(self.head, db, "X", "Y", anchor, L["TargetedSpellsSettings"], self.modName)
    end
end

-- MARK: Test

---Test Mode
---@param on boolean turn the Test mode on or off
function TargetedSpells:Test(on)
    if on then
        self.testing = true
        ReleaseAll(self)
        for _, spellID in ipairs(TEST_SPELLS) do
            local icon = AcquireIcon(self)
            icon.texture:SetTexture(C_Spell.GetSpellTexture(spellID) or UNKNOWN_ICON)
        end
        Relayout(self)
        local db = addon.db[self.modName]
        addon.Utility:ShowEditFrame(self.head, db, "X", "Y", GetLayoutAnchor(db.Grow), L["TargetedSpellsSettings"], self.modName)
    else
        self.testing = false
        addon.Utility:HideEditFrame(self.head)
        ReleaseAll(self)
    end
end

-- MARK: Register Module
addon.core:RegisterModule(TargetedSpells.modName, L["TargetedSpellsSettings"], function() return TargetedSpells:Initialize() end)
