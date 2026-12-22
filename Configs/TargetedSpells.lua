local ADDON_NAME, addon = ...
local L = LibStub("AceLocale-3.0"):GetLocale(ADDON_NAME)
local GUI = addon.GUI
local MOD_KEY = "TargetedSpells"
local MOD_LABEL = L["TargetedSpellsSettings"] or "Targeted Spells"

-- MARK: Defaults
addon.core:RegisterDBDefaults(MOD_KEY, {
	Enabled = true,
	IconSize = 35,
	Gap = 0,
	Opacity = 0.8,
	ShowAsTank = true,
	Grow = addon.Utility.Anchors.CENTER,
	X = 0,
	Y = 0,
	FrameStrata = "HIGH",
})

-- MARK: Safe update
local function update()
	return addon.core:GetSafeUpdate(MOD_KEY)()
end

-- GUI
local function RenderPanel(parent)
	-- MARK: General
	local frame = parent

	GUI:CreateToggleCheckBox(frame, L["Enable"] .. "|cff0070DD" .. MOD_LABEL .. "|r", addon.db[MOD_KEY].Enabled, function(value)
		addon.db[MOD_KEY].Enabled = value
		addon.core:ToggleModule(MOD_KEY, value)
	end)

	GUI:CreateResetModButton(frame, MOD_KEY, MOD_LABEL)

	GUI:CreateInformationTag(frame, L["TargetedSpellsNameplateNote"], "LEFT")

	GUI:CreateToggleCheckBox(frame, L["ShowAsTank"], addon.db[MOD_KEY].ShowAsTank, function(value)
		addon.db[MOD_KEY].ShowAsTank = value
		update()
	end)

	-- MARK: Style Settings
	local styleGroup = GUI:CreateInlineGroup(frame, L["StyleSettings"])
	GUI:CreateFrameStrataDropdown(styleGroup, addon.db[MOD_KEY].FrameStrata, function(value)
		addon.db[MOD_KEY].FrameStrata = value
		update()
	end)

	local growList = {
		[addon.Utility.Anchors.CENTER] = L["GrowCentered"],
		[addon.Utility.Grows.LEFT] = L["GrowLeft"],
		[addon.Utility.Grows.RIGHT] = L["GrowRight"],
	}
	local growOrder = {addon.Utility.Anchors.CENTER, addon.Utility.Grows.LEFT, addon.Utility.Grows.RIGHT}
	GUI:CreateDropdown(styleGroup, L["Grow"], growList, growOrder, addon.db[MOD_KEY].Grow, function(value)
		addon.db[MOD_KEY].Grow = value
		update()
	end)

	local iconGroup = GUI:CreateInlineGroup(styleGroup, L["IconSettings"])
	GUI:CreateSlider(iconGroup, L["IconSize"], 10, 120, 1, addon.db[MOD_KEY].IconSize, function(value)
		addon.db[MOD_KEY].IconSize = value
		update()
	end)
	GUI:CreateSlider(iconGroup, L["IconGap"], 0, 40, 1, addon.db[MOD_KEY].Gap, function(value)
		addon.db[MOD_KEY].Gap = value
		update()
	end)

	GUI:CreateSlider(iconGroup, L["Opacity"], 0.1, 1, 0.01, addon.db[MOD_KEY].Opacity, function(value)
		addon.db[MOD_KEY].Opacity = value
		update()
	end)

	local positionGroup = GUI:CreateInlineGroup(styleGroup, L["PositionSettings"])
	GUI:CreateSlider(positionGroup, L["X"], -2000, 2000, 1, addon.db[MOD_KEY].X, function(value)
		addon.db[MOD_KEY].X = value
		update()
	end)
	GUI:CreateSlider(positionGroup, L["Y"], -1000, 1000, 1, addon.db[MOD_KEY].Y, function(value)
		addon.db[MOD_KEY].Y = value
		update()
	end)

	return frame
end

GUI:RegisterModule(MOD_KEY, RenderPanel)
