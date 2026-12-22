local ADDON_NAME, addon = ...
local L = LibStub("AceLocale-3.0"):NewLocale(ADDON_NAME, "enUS", true)

L["Welecome"] = "|cff8788ee" .. ADDON_NAME .. "|r: Welcome! Your profile has been initialized, and you can set up with: /hbt"
L["WelecomeInfo"] = "Welecome! Thank you for using |cff8788ee" .. ADDON_NAME .. "|r!"
L["WelecomeSetting"] = "You can change settings with \"|cff8788ee/hbt|r\""
L["WarlockWelecome"] = "Hello, |cff8788eeWarlock|r. Ready to serve you!"
L["GUITitle"] = "%s" .. ADDON_NAME .. "|r"
L["GUIVersion"] = "v%s"
L["CombatLock"] = "|cffff0000In combat|r, cannot open the configuration panel or turn on test mode"
L["Notifications"] = "Notifications"
L["NotificationContent"] =
	"The GUI of Configurations panel is totally re-built from scratch and independent from AceGUI\n" ..
	"Hope you enjoy the new UI experience!\n\n" ..
	"Test mode allows you to preview and adjust positions of most modules\n" ..
	"Left-click to drag each widget, right-click to enter the corresponding module's configuration panel\n" ..
	"Test mode can be toggled by using \"|cff8788ee/hbt test|r\" or \"|cff8788ee/hbt unlock|r\"\n\n" ..
	"You can find on |cff8788eeHBLyx|r's page:\n" ..
	"|cff8788eeHBLyx_Tools|r: a collection of modules including Combat Indicator, Combat Timer, Focus Interrupt and more modules\n" ..
	"|cff8788eeMidnightFocusInterrupt|r: Focus Interrupt module standalone version\n" ..
	"|cff8788eeSharedMedia_HBLyx|r: an AI-generated Chinese sound pack(LibSharedMedia)"

-- MARK: Modules Overview
L["ModulesOverview"] = "Modules Overview"
L["LoadedModules"] = "Loaded Modules"
L["UnloadedModules"] = "Unloaded Modules"

-- MARK： Downloads/Update
L["Downloads/Update"] = "Downloads/Update"
L["Release_Info"] = "The official release version is |cffff0000only available on the following sites, all others are not from the author|r"

-- MARK: Change Log
L["ChangeLog"] = "Change Log"
L["ChangeLogContent"] = "The full change log can be found on:"
L["ChangeLogLink"] = "https://discord.gg/NkjEKddwDr"

-- MARK: Contact
L["Contact"] = "Contact"
L["GitHub"] = "Submit issue on GitHub"
L["CurseForge"] = "Comments on CurseForge"

-- MARK: Sound Channel
L["SoundChannelSettings"] = "Sound Channel"
L["SoundChannel"] = {
	Master = "Master",
	SFX = "Effects",
	Music = "Music",
	Ambience = "Ambience",
	Dialog = "Dialog",
}

-- MARK: Config
L["Modules"] = "Modules"
L["CombatModules"] = "Combat Modules"
L["UtilityModules"] = "Utility Modules"
L["SkinModules"] = "Skin Modules"
L["ClassSpecificModules"] = "Class Modules"
L["BasicSettings"] = "Basic Settings"
L["Others"] = "Others"
L["ConfigPanel"] = "Open Configurations Panel"
L["EditMode"] = "Edit Mode"
L["Mute"] = "Mute"
L["Enable"] = "Enable"
L["SoundSettings"] = "Sound Settings"
L["PetSettings"] = "Pet Reminder"
L["PetStanceEnable"] = "Enable Pet Stance Check"
L["PetTypeSettings"] = "Enable Pet Type Check"
L["FadeTime"] = "Fade Time"
L["FadeOutTime"] = "Fade Out Time"
L["IconSize"] = "Icon Size"
L["Color"] = "Color"
L["BackgroundAlpha"] = "Background Alpha"
L["Texture"] = "Texture"
L["Width"] = "Width"
L["Height"] = "Height"
L["Sound"] = "Sound"
L["Time"] = "Time"
L["Count"] = "Count"
L["TimeFontScale"] = "Time Font Scale"
L["StackFontSize"] = "Stack/Charge Font Size"
L["Reminders"] = "Reminders"
L["Ready"] = "Ready"
L["NotLearned"] = "Not Learned"
L["NotAcquired"] = "Not Acquired"
L["Reload"] = "Reload(RL)"
L["ReloadNeeded"] = "Need to reload to take effect of changes"
L["IconZoom"] = "Icon Zoom"
L["ResetMod"] = "Reset Module"
L["ComfirmResetMod"] = "Are you sure you want to reset all settings for this module?(also reload UI)"
L["Anchor"] = "Anchor"
L["Grow"] = "Grow Direction"
L["General"] = "General"
L["Profile"] = "Profile"
L["Export"] = "Export"
L["Import"] = "Import"
L["Export/Import"] = "Export/Import"
L["ProfileSettingsDesc"] = "Export and Import your profile with the string below.\n\nExported string contains all modules"
L["ImportSuccess"] = "Profile imported successfully. Please reload your UI to apply the changes."
L["ModuleProfile"] = "Module Profile"
L["ModuleProfileDesc"] = "You can select a module to export/import profile separately.\n\nTo export, select the module below first. To import, the module will be automatically recognized from the string"
L["SelectModule"] = "Select Module"
L["SpellID"] = "Spell ID"
L["Duration"] = "Duration"
L["Cooldown"] = "Cooldown"
L["ActiveSound"] = "Active Sound"
L["ExpireSound"] = "Expire Sound"
L["Add"] = "Add"
L["Remove"] = "Remove"
L["AddSuccess"] = "|cffffff00added|r successfully"
L["AddFailed"] = "Failed to |cffffff00add|r"
L["UpdateSuccess"] = "|cffffff00updated|r successfully"
L["RemoveSuccess"] = "|cffffff00removed|r successfully"
L["RemoveFailed"] = "Failed to |cffffff00remove|r"
L["LoadingSpecs"] = "Loading Specializations"
L["LoadingSpecsDesc"] = "Select the specializations(none or multiple) for which the aura will be active. |cffff0000If none of specializations is selected, the aura will be active for all specializations|r.\n\nWhen you select an existing aura, the specializations information will also be automatically filled."
L["LeftButton"] = "Left Click"
L["RightButton"] = "Right Click"
L["ShowInInstance"] = "Only Show in Instance"
L["HideMinimapIcon"] = "Hide Minimap Icon"
L["Select"] = "Select"
L["PrivateAura"] = "Private Aura"
L["HideIfFriendly"] = "Hide if Friendly"
L["Missing"] = "Missing"
L["MissingText"] = "Missing Text"
L["Hide"] = "Hide"
L["Show"] = "Show"
L["Random"] = "Random"
L["MaxCount"] = "Max Count"
L["ShowBorder"] = "Show Border"
L["GeneralMacroSlotsFull"] = "Unable to create macro: general macro slots are full - "
L["DispellSettings"] = "Dispel Settings"

-- MARK: Style
L["StyleSettings"] = "Style Settings"
L["Font"] = "Font"
L["FontSize"] = "Font Size"
L["FontSettings"] = "Font Settings"
L["X"] = "Horizontal Position"
L["Y"] = "Vertical Position"
L["PositionSettings"] = "Position Settings"
L["IconSettings"] = "Icon Settings"
L["TextureSettings"] = "Texture Settings"
L["SizeSettings"] = "Size Settings"
L["ColorSettings"] = "Color Settings"
L["ChallengeEnhanceTierColorDescription"] = "Default: 0-959 (Level 2-4)\nLow: 960-1599 (Level 5-7)\nModerate: 1600-2399 (Level 8-10)\nHigh: 2400-3199 (Level 11-12)\nVery High: 3200-3899 (Level 13-19)\nExceptional: 3900+ (Level 20+)"
L["ChallengeEnhanceTierDefault"] = "Default"
L["ChallengeEnhanceTierUncommon"] = "Low"
L["ChallengeEnhanceTierRare"] = "Moderate"
L["ChallengeEnhanceTierEpic"] = "High"
L["ChallengeEnhanceTierLegendary"] = "Very High"
L["ChallengeEnhanceTierHero"] = "Exceptional"
L["TextSettings"] = "Text Settings"
L["InterruptibleColor"] = "Interruptible Color"
L["NotInterruptibleColor"] = "Non-Interruptible Color"
L["FrameStrata"] = "Frame Strata Level"

-- MARK: Input
L["InvalidInput"] = "Invalid input, please check all required inputs and their format and type."
L["InvalidSpellID"] = "Invalid spell ID, the spell ID must be a positive integer and must exist in the game."
L["SpellIDNotFound"] = "Spell ID not found in the game."
L["InvalidTime"] = "Invalid time, time inputs must be a non-negative number(float/decimal is allowed) in seconds."

-- MARK: Constants
L["PetFamily"] = {
	Felguard = "Felguard",
	Felhunter = "Felhunter",
	Imp = "Imp",
	WRONG = "Wrong Pet!",
}
L["PetStance"] = {
	ASSIST = "ASSIST",
	DEFENSIVE = "DEFENSIVE",
	PASSIVE = "PASSIVE",
}
L["GroupRole"] = {
	TANK = "TANK",
	HEALER = "HEALER",
	DAMAGER = "DPS",
}

-- MARK: Default values
-- combat indicator
L["CInText"] = "Enter Combat Text"
L["COutText"] = "Leave Combat Text"
L["CombatInText"] = "Enter Combat"
L["CombatOutText"] = "Leave Combat"
-- combat timer
L["TimerPrintTextIntro"] = "Last combat: "
-- warlock reminder
L["PetMissingText"] = "Missing Pet!"
L["CandyMissingText"] = "Missing Candy!"

--MARK: Combat Indicator
L["CombatSettings"] = "Combat Indicator"
L["CombatSettingsDesc"] = "Display a text alert of enter/leave combat"
L["CombatIndicatorTextDesc"] = "Text displayed when enter/leave combat"
-- combat indicator style settings
L["CombatInColor"] = "Enter Combat Text Color"
L["CombatOutColor"] = "Out Combat Text Color"
-- combat indicator sound settings
L["CombatInSoundMedia"] = "Enter-Combat Sound"
L["CombatOutSoundMedia"] = "Out-Combat Sound"

-- MARK: Combat Timer
L["TimerSettings"] = "Combat Timer"
L["TimerSettingsDesc"] = "Display a Timer(MM:SS) to show the combat duration"
L["TimerCombatShow"] = "Show ONLY in Combat"
L["TimerPrintEnabled"] = "Print to Chat"
L["TimerTimeFormat"] = "TimeFormat"
L["TimerTimeFormatDesc"] = "Format of the time display: the first \"%0nd\" is the minutes with n digits kept, and the second \"%0nd\" is the seconds\nDefault: %02d:%02d\nThe length of this text is limited to approximately 7 characters"

-- MARK: Focus Interrupt
L["FocusInterruptSettings"] = "Focus Interrupt"
L["FocusInterruptSettingsDesc"] = "Focus Interrupt alert and Focus Cast Bar settings"
L["Interrupted"] = "Interrupted"
L["InterruptedColor"] = "Interrupted Color"
-- Focus Cast Bar Settings
L["FocusCastBarHidden"] = "Hide Focus Cast Bar"
L["FocusColorPriorityDesc"] = "NotInterruptibleColor > InterruptibleColor > InterruptNotReadyColor"
L["ShowTotalTime"] = "Show Total Time"
-- Focus Interrupt Settings
L["InteruptSettings"] = "Focus Interupt"
L["FocusInterruptCooldownFilter"] = "Hide if Kick NOT Ready"
L["FocusInterruptNotReadyColor"] = "Kick Not Ready Color"
L["FocusInterruptibleFilter"] = "Hide if Non-Interruptible"
L["EnabledMarkNotification"] = "Notify Kick Mark"
L["EnabledMarkNotificationDesc"] = "When a ready check starts, notify the party which raid marker is assigned to interrupt\nThis module also generate a macro which automatically sets the focus on mouserover/target with the configured kick mark\nThe macro is named 'HBT_SetFocus' in general macros"
L["KickMark"] = "Kick Mark"
L["KickMarkMessage"] = "My focus mark is: %s"
L["InterruptedFadeTime"] = "Interrpted Fade Time"
L["ShowInterrupter"] = "Show Interrupter"
L["ShowTarget"] = "Show Target"
L["InterruptedSettings"] = "Interrupted Settings"
L["InterruptedSettingsDesc"] = "When the focus is interrupted, there is a short fade time for the cast bar, you can make the fade time zero to make it disappear immediately\nAlso, there is information showing during the fade time"
L["InterruptibleCast"] = "Interruptible Cast"
L["FailKickSound"] = "Failed Interrupt"
L["InterruptIconsSettings"] = "Interrupt Icon"
L["InterruptIconDesc"] = "When the player is capable of interrupt(interruptible + interrupt ready), display an icon of interrupt\nMainly for multiple interrupts classes to show which interrupt is available"
L["ShowDemoWarlockOnly"] = "Only Show >1 Kicks"
L["TextProportionDesc"] = "How much proportion of the cast bar the text can take, the length of the string will not exceed the space limits\n0 proportion means no length limit to the text\n"
L["SpellProportion"] = "Spell Proportion"
L["TargetProportion"] = "Target Proportion"
L["TimeProportion"] = "Time Proportion"
-- Target Interrupt Settings
L["TargetBarSettings"] = "Target Cast Bar"
L["TargetBarSettingsDesc"] = "|cffffff00Enable a target cast bar as same as the focus cast bar|r. Most settings are shared, only the style settings below are independent."
-- Spark Settings
L["SparkSettings"] = "Spark Settings"
L["SparkEnabled"] = "Cast Spark"
L["KickSparkEnabled"] = "Kick Spark"
L["SparkColor"] = "Spark Color"
L["SparkWidth"] = "Spark Width"

-- MARK: BattleRes
L["BattleResSettings"] = "BattleRes Timer"
L["BattleResSettingsDesc"] = "display the cooldown and charges of Battle-Res"
L["HideInactive"] = "Hide When Inactive"

-- MARK: Range Alert
L["RangeAlertSettings"] = "Range Alert"
L["RangeAlertSettingsDesc"] = "The alert shows if the target is out of range based on player's current specialization"
L["RangeAlertText"] = "Out of Range"
L["RangeAlertTextLabel"] = "Alert Text"
L["RangeAlertLibMissing"] = "LibRangeCheck-3.0 was not found, Range Alert cannot work."
L["RangeAlertInfo"] = "Range: 40yds, Mid-range: 25yds, Melee: 5yds\nThe alert only triggers when you have a valid target(enemy)"
L["RangeAlertRangeDisplay"] = "Show Range Display"
L["ShowRangeDisplay"] = "Enable Range Display"
L["ShowRangeDisplayDesc"] = "When your target is within range, show the live distance estimate(colored by distance) instead of hiding the reminder. The out-of-range alert text/color always takes priority when your target is out of range."
L["RangeDisplayColorDesc"] = "Set the color used for the live range display at each distance bracket(yards)."

-- MARK: Bloodlust Helper
L["BloodlustHelperSettings"] = "Bloodlust Helper"
L["BloodlustHelperSettingsDesc"] = "Play customizable sound alerts when you gain Bloodlust/Heroism and Exhaustion-like debuffs"
L["BloodlustLustSound"] = "Bloodlust Sound"
L["BloodlustExhaustionSound"] = "Ready Sound"
L["BloodlustMuteDesc"] = "Register aura-applied sound alerts for player buffs/debuffs. You can pick separate sounds for Bloodlust/Heroism and Exhaustion effects."
L["AuraSettings"] = "Aura Settings"
L["AuraSize"] = "Aura Frame Size"
L["EnableAura"] = "Enable Aura Container"
L["BloodlustContainerDesc"] = "Show a movable aura icon container for Bloodlust/Heroism effects."
L["BloodlustHelperNotValidVersion"] = "|cffff0000This module is only available for 12.1 and above, and this module will be automatically disabled with incompatible version."

--MARK: Warlock
L["WarlockReminders"] = "Warlock Reminders"
L["WarlockRemindersIntro"] = "Pet + healthstone reminders + Portal party/raid notifications"
-- Warlock Pet settings
L["PetTypeSettingsDesc"] = "Felguard check for Demonology, and Felhunter/Imp check for other specs"
L["FelguardEnable"] = "Enable Felguard Check"
L["FelhunterEnable"] = "Enable Felhunter/Imp Check"
L["PetMissingTextSettings"] = "Pet Missing Text"
L["PetWrongTypeTextSettings"] = "Pet Wrong Type Text"
-- Warlock Candy settings
L["CandySetting"] = "Healthstone Reminder"
L["CandyMissingTextSettings"] = "Healthstone Missing Text"
-- Warlock Portal settings
L["PortalNotificationSettings"] = "Portal Notification Settings"
L["PortalText"] = "Casting %s, please click the portal!"
L["PortalTextSettings"] = "Portal Text"
L["PortalTextSettingsDesc"] = "The text for notification when casting the portal, use \"%s\" to replace the portal name(spell link)"

-- MARK: ChallengeEnhance
L["ChallengeEnhanceSettings"] = "M+ Panel Enhance"
L["ChallengeEnhanceSettingsDesc"] = "Display score and dungeon name and clickable M+ dungeon portal on the M+ Panel"
L["ChallengeEnhanceLevelSettings"] = "Highest Level Settings"
L["ChallengeEnhanceScoreSettings"] = " Score Settings"
L["ChallengeEnhanceNameSettings"] = "Name Settings"
L["PortalUsed"] = ADDON_NAME .. ": portal to %s"
L["PortalPartyMessage"] = "Portal Notification"
L["TeamKeystone"] = "Party Keystone"
L["WeeklyReport"] = "Weekly Report"
L["WeeklyTop8"] = "Top 8 Weekly Runs:"
L["WeeklyTotal"] = "Weekly Total Runs:"
--current season
L["Iron Docks_short"] = "ID"
L["The Underrot_short"] = "TU"
L["Sanguine Depths_short"] = "SD"
L["Uldaman: Legacy of Tyr_short"] = "UL"
L["Magisters' Terrace_short"] = "MT"
L["Maisara Caverns_short"] = "MC"
L["The Stonecore_short"] = "SC"
L["Thraegar's Stand_short"] = "TS"

-- MARK: Custom Aura Tracker
L["CustomAuraSettings"] = "Auras Settings"
L["AuraSettingsDesc"] = "Although the function is limited, but it still can be supportive. For example, you can track your potion and active trinkets\n\n" ..
"Taking 12.0 potion as an example, you can add \"Light's Potential\" with its spell ID(1236616) + duration(30s) + cooldown(300s) + expire sound(X sound effect), and then you will get a 30s icon to show aura when you use the potion and a sound alert played after the cooldown time(300s).\n\n" ..
"You can also use it as a simple sound alert after a period of time after you cast a certain spell. For example, after 300s of using \"health potion\" play a sound effect, you can set spell ID=\"spell ID of health potion\" + duration=0 + cooldown=300 + expire sound\n\n" ..
"|cffff0000NOTE|r: Spell IDs for items are |cffff0000\"spell ID\"|r instead of |cffff0000\"item ID\"|r(you can aquire them with other addon like \"idTip\"), and you can delete/update(delete/add button below) an aura by entering spell ID manually or selecting an existing aura by the dropdown menu below. Additionally, duration and cooldown are in seconds. Eventually, if you want to cancel a sound effect, you can select |cffff0000\"None\"|r for the sound effect to cancel it.\n\n" ..
"|cffffff00TO ADD/UPDATE|r: |cffffff00Spell ID, Duration, and Cooldown are required|r to add/update an aura. Spell ID must be a positive integer and exist in the game, Duration and Cooldown must be non-negative numbers(can be decimal/float or zero).\n\n" ..
"|cffffff00TO REMOVE|r: Only |cffffff00Spell ID is required|r, and it must be an existing aura's spell ID. You can also select an existing aura from the dropdown menu to auto-fill the spell ID for deletion or update."
L["SelectAura"] = "Select an existing aura"
L["ClearSpecsSelection"] = "Clear Specializations Selection"

-- MARK: Auto Roll
L["AutoRollSettings"] = "Auto Roll"
L["AutoRollSettingsDesc"] = "Automatically select Need/Greed/Pass on the loot roll window based on customizable rules"
L["AutoRollMessage"] = "Auto Rolled: %s on %s"
L["ApplyAutoRoll"] = "Apply"
L["FirstChoice"] = "First Choice"
L["SecondaryChoice"] = "Secondary Choice"
-- roll type
L["RollType"] = {
	PASS = "|TInterface\\Buttons\\UI-GroupLoot-Pass-Up:16|tPass",
	NEED = "|TInterface\\Buttons\\UI-GroupLoot-Dice-Up:16|tNeed",
	GREED = "|TInterface\\Buttons\\UI-GroupLoot-Coin-Up:16|tGreed",
	TRANSMOG = "|TInterface\\Minimap\\Tracking\\Transmogrifier:16|tTransmog",
}
L["ItemType"] = {
	Gear = "|TInterface\\Icons\\ui_itemupgrade:16|tGear",
	Recipe = "|TInterface\\Icons\\inv_scroll_03:16|tRecipe",
	Mount = "|TInterface\\Icons\\MountJournalPortrait:16|tMount",
	Toy = "|TInterface\\Icons\\inv_misc_toy_01:16|tToy",
	Housing = "|TInterface\\Housing\\inv_12ph_genericfixture:16|tHousing",
}

-- MARK: Demonology Portals
L["DemonologyPortalsSettings"] = "Demonology Portals"
L["DemonologyPortalsSettingsDesc"] = "Display the count of portals during this/last Tyrant"
L["PortalExpiredMessage"] = "The portal count: %s"

-- MARK: Misdirection Helper
L["AutoMacroHelperSettings"] = "Auto Macro Helper"
L["AutoMacroHelperSettingsDesc"] = "Automatically create and update a macro for your class(misdirection, power infusion, and innervate), and automatically set the target"
L["MDHelperTarget"] = "Target"
L["MDHelperTargetDesc"] = "The macro name is \"HBT_AutoMacroHelper\" in general macros\n\nEnter \"TANK\", \"HEALER\" or \"DAMAGER\" to auto-search a group member with that role, or a specific \"Name-Realm\"(not validated)"
L["MDHelperGenerateMacro"] = "Generate/Update Macro"
L["PotionMacroSettings"] = "Combat Potion Macro"
L["PotionMacroDesc"] = "The macro name is \"HBT_Potion\" in general macros\n\nScans your custom potion list below first, then the current season's combat potion(s), and uses the first one found\n\nWithin the same potion, priority is: Fleeting Level 2 > Fleeting Level 1 > Level 2 > Level 1"
L["CustomPotionList"] = "Custom Potions"
L["CustomPotionID"] = "Potion Item ID"
L["InvalidPotionItemID"] = "Please enter a valid positive integer item ID"
L["PotionAlreadyAdded"] = "This item ID is already in the custom potion list"

-- MARK: Talent Reminder
L["TalentReminderSettings"] = "Talent Reminder"
L["TalentReminderSettingsDesc"] = "Display talent reminders when you enter a Mythic Dungeon"
L["TalentInputRequirement"] = "Dungeon, SpellID, Specialization are required to add a talent reminder. The existing entries are fetched after dungeon is selected."
L["SelectDungeon"] = "Select Dungeon"
L["SpellIDInput"] = "Spell ID"
L["SelectTalentReminder"] = "Select Existing Talent Reminder"
L["Scale"] = "Scale"

-- MARK: Targeted Spells
L["TargetedSpellsSettings"] = "Targeted Spells"
L["TargetedSpellsSettingsDesc"] = "Show the spells enemies are casting at you as a group of icons centered around an anchor"
L["TargetedSpellsNameplateNote"] = "Casts are tracked through enemy nameplates. Enable enemy nameplates, and \"Show nameplates offscreen\" (CVar nameplateShowOffscreen) to also track enemies outside of your view."
L["IconGap"] = "Icon Gap"
L["Opacity"] = "Opacity"
L["ShowAsTank"] = "Show on Tank Specializations"
L["GrowCentered"] = "Centered"
L["GrowLeft"] = "Left"
L["GrowRight"] = "Right"

-- MARK: Auction Helper
L["AuctionHelperSettings"] = "Auction Helper"
L["AuctionHelperTitle"] = "HBLyx Auction Helper"
L["AuctionHelperSettingsDesc"] = "A consumerables, enhancements, and craft quick search panel for the auction house"
L["AuctionCategory"] = {
	Consumerables = "Consumerables",
	Enhancements = "Enhancements",
	Crafts = "Crafts",
	-- sub-categories
	Flask = "Flask",
	Rune = "Rune",
	Oil = "Oil",
	Food = "Food",
	Potion = "Potion",
	Utility = "Utility",
	Diamond = "Diamond",
	Crit = "Crit",
	Haste = "Haste",
	Mastery = "Mastery",
	Vers = "Vers",
	Gems = "Gems",
	Finger = "Finger",
	Weapon = "Weapon",
	Chest = "Chest",
	Leg = "Leg",
	Head = "Head",
	Shoulder = "Shoulder",
	Feet = "Feet",
	Missive = "Missive",
	Embellishment = "Embellishment",
}
L["AuctionTag"] = {
	Crit = "Crit",
	Haste = "Haste",
	Mastery = "Mast",
	Vers = "Vers",
	Rune = "Rune",
	Vantus = "Vantus",
	Proc = "Proc",
	Healer = "Healer",
	Primary = "Primary",
	Secondary = "Stats",
	Sharp = "Sharp",
	Blunt = "Blunt",
	Health = "Health",
	Invisible = "Stealth",
	Mana = "Mana",
	Utility = "Utility",
	Bloodlust = "BL",
	BattleRes = "BR",
	Repair = "Repair",
	Armor = "Armor",
	Damage = "Damage",
	Intelligence = "Int",
	Martial = "Martial",
	Avoidance = "Avoid",
	Leech = "Leech",
	Speed = "Speed",
	CritHaste = "C/H",
	CritMastery = "C/M",
	CritVers = "C/V",
	HasteMastery = "H/M",
	HasteVers = "H/V",
	MasteryVers = "M/V",
}

-- MARK: Micro Menu
L["MicroMenuSettings"] = "Micro Menu"
L["MicroMenuSettingsDesc"] = "Custom quick-access menu for character, bags, talents, social, and more"
L["GroupMenuSettings"] = "Group Menu"
L["GroupMenuOnlyInGroup"] = "Show only in group"
L["CountdownSeconds"] = "Countdown Duration"
L["HearthStoneSelection"] = "Hearthstone Selection"
L["MicroMenuButton"] = {
	Character = "Character",
	Spellbook = "|cff00ff00Left|r:Talents\n|cff00ff00Right|r:Spellbook",
	Profession = "Profession",
	Bag = "Bag",
	Social = "|cff00ff00Left|r:Friends\n|cff00ff00Right|r:Guild",
	Achievements = "Achievements",
	Teleport1 = "|cff00ff00Left|r:Hearthstone%s",
	Teleport2 = "|cff00ff00Right|r:Personal Key to the Arcantin%s",
	Housing = "Housing Panel",
	Journal = "Encounter Journal",
	LFG = "|cff00ff00Left|r:Looking For Group\n|cff00ff00Right|r:MeetingStone AddOns",
	LFGNoMeetingStone = "|cff00ff00Left|r:Looking For Group",
}
L["GroupMenuButton"] = {
	ReadyCheck = "Ready Check",
	CountdownTen = "|cff00ff00Left|r:Countdown\n|cff00ff00Right|r:Cancel Countdown",
	ConvertRaid = "Convert Party/Raid",
	ResetInstance = "Reset Instances",
	Marker = "|cff00ff00Left|r:Raid Mark\n|cff00ff00Right|r:World Mark",
	ClearMarkers = "|cff00ff00Left|r:Clear Raid Marks\n|cff00ff00Right|r:Clear World Marks",
}

-- MARK: Aura Helper
L["AuraHelperSettings"] = "Aura Helper"
L["AuraHelperSettingsDesc"] = "Create cutomizable aura containers to track buffs/debuffs on player/co-tank"
L["DispellColorDesc"] = "Set the border color used for each dispel type on aura icons.\nOnce you changed any color, please reload to apply the changes"
L["ApplyDispellColor"] = "Apply Dispel Colors"
L["BorderSize"] = "Border Size"
L["ShowDispelIcon"] = "Show Dispel Icon"
L["DispellType"] = {
	None = "No Dispel Type",
	Magic = "Magic",
	Curse = "Curse",
	Disease = "Disease",
	Poison = "Poison",
	Bleed = "Bleed",
}
L["AuraFilter"] = {
	Helpful = "Helpful",
	Harmful = "Harmful",
	Player = "Player",
	NonPlayer = "Non-Player",
	Raid = "Raid",
	Defensive = "Defensive(Blizzard)",
	External = "External Defensive",
	CrowdControl = "Crowd Control",
	Dispellable = "Dispellable",
	Power_Infusion = "External Team",
	Personal_Defensive = "Personal Defensive",
	Role = "Role",
	Priority = "Priority",
	Stealable = "Stealable",
	Boss = "Boss",
	Bloodlust = "Bloodlust",
	ExcludingExhaustion = "Excluding Exhaustion",
	Trinkets = "Trinkets",
	Potions = "Potions",
}
L["FilterDetails"] = "Filter Details"
L["BlizzardFilters"] = "Blizzard Filters"
L["AddonFilters"] = "Addon Filters"
L["FiltersRecommendation"] = "Filters Recommendation"
L["FiltersRecommendationDesc"] = "Recommended filters based on the author's preferences:\nHighlight buffs: External Team + Personal Defensive\nNon-warlock debuffs: Excluding Exhaustion\nWarlock debuffs: Non-Player (excluding Fel Armor debuff for warlocks, but also excluding some essential no caster debuffs)"
L["FilterDetailsDesc"] = "The filters are generally only applicable based on the type of auras(buff/debuff)\nMost filters are Blizzard's filters, and other filters are made by the addon author.\nFor filters by Blizzard, the rule and actual mixed effects are not guaranteed due to Blizzard's chaotic implementation. Addon-made filters can be used mixed with each other freely."
L["AuraFilterDetails"] = {
	Player = "Auras cast by you.",
	Raid = "Auras that are relevant in raid frames, as selected by Blizzard.",
	Defensive = "Major defensive cooldowns flagged by Blizzard.",
	CrowdControl = "Crowd control effects such as stuns, roots and incapacitates.",
	Dispellable = "Auras you are able to dispel.",
	PI = "Auras cast by players/team, including team utilities(e.g. Power Infusion), external defensives(e.g. Bless of Sacrifice), team movement(e.g. Stampeding Roar) and team defensives(e.g. Rallying Cry).",
	PDefensive = "Personal defensive cooldowns of every class, includes several defensive abilities that the Blizzard's defensive does not cover(e.g. Dark Pact for warlock).",
	LUST = "Bloodlust / Heroism buff effects.",
	EXHAUSTION = "Hides Bloodlust exhaustion debuffs (Exhaustion, Sated, Temporal Displacement, Fatigue).",
	POTION = "Combat potion buffs.",
	NonPlayer = "Auras not cast by you or your pets.",
	Role = "Auras flagged as important for your role.",
	Priority = "Auras flagged as high priority by Blizzard.",
	Stealable = "Auras that can be stolen or purged.",
	Boss = "Auras applied by bosses.",
}
L["AuraSoundTrigger"] = {
	Add = "Aura Applied",
	Apply = "Aura Stacked",
	Remove = "Aura Removed",
}
L["AuraContainerDesc"] = "Each aura container is an independent group of aura icons.\n\nSelect an existing container to edit it, or type a name(letters, digits and underscore only) and add a new one."
L["AuraContainerSettings"] = "Container Settings"
L["SelectAuraContainer"] = "Select Container"
L["AuraContainerName"] = "Container Name"
L["InvalidAuraContainerName"] = "Invalid container name, only letters, digits and underscore are allowed, and it cannot be empty."
L["AuraFilters"] = "Filters"
L["AuraType"] = "Buff / Debuff"
L["AuraTypeRequired"] = "Select whether the container tracks buffs or debuffs first, the other options depend on it."
L["AuraFilterDesc"] = "Select which auras the container tracks. Filters are combined, so a container with no filter shows nothing."
L["IconSpacing"] = "Icon Spacing"
L["AuraSoundSettings"] = "Aura Sound Settings"
L["AuraSoundDesc"] = "Register sound alerts for aura applied/stacked/removed events. You can select different sounds for each trigger."
L["SelectAuraSound"] = "Select Aura"
L["AuraSoundMedia"] = "Aura Sound"
L["SoundTriggers"] = "Sound Triggers"
L["AuraSpellID"] = "Aura Spell ID"
L["InvalidAuraSpellID"] = "Invalid aura spell ID"
L["AuraSoundTriggerRequired"] = "Select a sound trigger, it is required."
L["AuraSoundMediaRequired"] = "Select a sound, it is required."
L["EnableCoTank"] = "Enable Co-Tank Container"
L["CoTankLabel"] = "Co-Tank"
L["CoTankDesc"] = "Tracks auras on the co-tank in your raid. This container only appears and works once a co-tank is found(and player is assigned as a Tank) in your group, so it may stay hidden outside of raids or when you are the only tank.\nThe recommended filters for this container is \"Harmful\" + \"Non-Player\"\nThe name \"CoTank\" is reserved for this feature"
L["ReservedAuraContainerName"] = "\"CoTank\" is reserved by the addon, please choose another name."

-- MARK: Countdown
L["CountdownSettings"] = "Countdown"
L["CountdownSettingsDesc"] = "Customizable replacement for Blizzard's countdown timer, with customizable sound alerts."
L["CountdownSound"] = "Countdown Sound"
L["CountdownSoundSettings"] = "Countdown Sound Settings"
L["CountdownTextWarning"] = " started a countdown: "
L["VictorySound"] = "Victory Sound"

-- MARK: Text Warning Skins
L["TextWarningSkinsSettings"] = "Text Warning"
L["TextWarningSkinsSettingsDesc"] = "Customizable replacement for Blizzard's boss text warnings."
L["PrivateWarningSettings"] = "Private Warning"
L["PrivateWarningSettingsDesc"] = "Blizzard's private warnings which is highly associated with target spells, it is controlled by Blizzard except the anchor"

-- MARK: Gossip Helper
L["GossipHelperSettings"] = "Gossip Helper"
L["GossipHelperSettingsDesc"] = "Automatically select the registered gossip options."
L["GossipSeasonEnable"] = "Auto Select Current Season Gossips"
L["GossipSeasonDesc"] = "Automatically handles the gossip options of the current season's Mythic+ dungeons."
L["GossipShowID"] = "Show Gossip ID On Gossip Options"
L["GossipShowIDDesc"] = "Appends the gossip ID to each gossip option text, so you can find the ID to register below."
L["GossipListSettings"] = "Gossip List"
L["GossipListDesc"] = "Gossip options registered here are selected automatically.\nEnable the gossip ID display above, then type the ID shown on the gossip option to add it."
L["SelectGossipID"] = "Select Gossip"
L["GossipID"] = "Gossip ID"
L["InvalidGossipID"] = "Invalid gossip ID"

-- MARK: Channel Helper
L["ChannelHelperSettings"] = "Channel Helper"
L["ChannelHelperSettingsDesc"] = "A bar which helps to quickly switch between chat channels"
L["ChannelHelperChannels"] = {
	["say"] = "Say",
	["yell"] = "Yell",
	["party"] = "Party",
	["raid"] = "Raid",
	["raidwarning"] = "Raid Warning",
	["guild"] = "Guild",
	["custom"] = "Custom",
	["roll"] = "Roll"
}
L["ChannelHelperSpacing"] = "Button Spacing"
L["ChannelHelperVertical"] = "Vertical Layout"
L["ChannelHelperCustomSettings"] = "Custom Channel"
L["ChannelHelperCustomSettingsDesc"] = "The command to switch to for the custom channel, e.g. \"5\" or \"/5\"."
L["ChannelHelperCustomCommand"] = "Custom Channel Command"
L["ChannelHelperChannelsSettings"] = "Channels"
L["ChannelHelperText"] = "Text"