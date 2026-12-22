local ADDON_NAME, addon = ...
local L = LibStub("AceLocale-3.0"):NewLocale(ADDON_NAME, "zhCN")
if not L then return end

L["Welecome"] = "|cff8788ee" .. ADDON_NAME .. "|r: 欢迎! 你的配置已经被初始化, 你可以使用 \"|cff8788ee/hbt|r\" 命令来更改设置"
L["WelecomeInfo"] = "欢迎! 感谢你使用|cff8788ee" .. ADDON_NAME .. "|r!"
L["WelecomeSetting"] = "你可以使用 \"|cff8788ee/hbt|r\" 命令打开配置面板来更改设置"
L["WarlockWelecome"] = "你好,|cff8788ee术士|r大人,本恶魔随时为你服务!"
L["GUITitle"] = "%s" .. ADDON_NAME .. "|r"
L["GUIVersion"] = "v%s"
L["CombatLock"] = "|cffff0000战斗中|r, 无法打开配置面板或开启测试模式"
L["Notifications"] = "通知"
L["NotificationContent"] =
	"配置面板的GUI已经从零开始完全重建, 并且独立于AceGUI\n" ..
	"希望你喜欢新的UI体验!\n\n" ..
	"测试模式可以让你预览以及调整大部分模块\n" ..
	"左键拖动每个控件, 右键点击进入对应模块的设置面板\n" ..
	"测试模式可以通过输入\"|cff8788ee/hbt test|r\"或\"|cff8788ee/hbt unlock|r\"命令来开启\n\n" ..
	"你可以在|cff8788eeHBLyx|r的页面里找到:\n" ..
	"|cff8788eeHBLyx_Tools|r: 一个包含战斗指示器, 战斗计时器, 焦点打断以及更多模块的集合\n" ..
	"|cff8788eeMidnightFocusInterrupt|r: 焦点打断模块的独立版本\n" ..
	"|cff8788eeSharedMedia_HBLyx|r: 一个AI生成的中文语音素材包(LibSharedMedia)"

-- MARK: Modules Overview
L["ModulesOverview"] = "模块概览"
L["LoadedModules"] = "已加载的模块"
L["UnloadedModules"] = "未加载的模块"

-- MARK： Downloads/Update
L["Downloads/Update"] = "下载/更新"
L["Release_Info"] = "官方发布版本|cffff0000仅在以下地址提供, 其他所有版本均非作者发布|r"

-- MARK: Change Log
L["ChangeLog"] = "更新日志"
L["ChangeLogContent"] = "完整的更新日志可以在以下地址找到:"
L["ChangeLogLink"] = "https://discord.gg/NkjEKddwDr"

-- MARK: Contact
L["Contact"] = "联系方式"
L["GitHub"] = "在GitHub提交问题"
L["CurseForge"] = "在CurseForge发表评论"

-- MARK: Sound Channel
L["SoundChannelSettings"] = "声音通道"
L["SoundChannel"] = {
	Master = "主音量",
	SFX = "效果",
	Music = "音乐",
	Ambience = "环境音",
	Dialog = "对话",
}
-- MARK: Config
L["Modules"] = "模块"
L["CombatModules"] = "战斗模块"
L["UtilityModules"] = "实用模块"
L["SkinModules"] = "美化模块"
L["ClassSpecificModules"] = "职业模块"
L["BasicSettings"] = "基础设置"
L["Others"] = "其他"
L["ConfigPanel"] = "打开配置面板"
L["EditMode"] = "编辑模式"
L["Mute"] = "静音"
L["Enable"] = "启用"
L["SoundSettings"] = "声音设置"
L["PetSettings"] = "宠物提醒"
L["PetStanceEnable"] = "启用宠物姿态检查"
L["PetTypeSettings"] = "启用宠物类型检查"
L["FadeTime"] = "淡入/淡出时间"
L["FadeOutTime"] = "淡出时间"
L["IconSize"] = "图标大小"
L["Color"] = "颜色"
L["BackgroundAlpha"] = "背景透明度"
L["Texture"] = "材质"
L["Width"] = "宽度"
L["Height"] = "高度"
L["Sound"] = "音效"
L["Time"] = "时间"
L["Count"] = "计数"
L["TimeFontScale"] = "时间大小缩放"
L["StackFontSize"] = "层数/充能字体大小"
L["Reminders"] = "提醒"
L["Ready"] = "就绪"
L["NotLearned"] = "尚未学习"
L["NotAcquired"] = "尚未获得"
L["Reload"] = "重载(RL)"
L["ReloadNeeded"] = "需要重载(Reload)才能使更改生效"
L["IconZoom"] = "图标缩放"
L["ResetMod"] = "重置本模块"
L["ComfirmResetMod"] = "您确定要重置此模块的所有设置吗?(同时重载)"
L["Anchor"] = "锚点"
L["Grow"] = "成长方向"
L["General"] = "综合"
L["Profile"] = "配置文件"
L["Export"] = "导出"
L["Import"] = "导入"
L["Export/Import"] = "导出/导入"
L["ProfileSettingsDesc"] = "使用下面的字符串导出和导入你的配置文件\n\n导出的字符串包含了所有模块的设置"
L["ImportSuccess"] = "配置文件导入成功,请重载界面以应用更改"
L["ModuleProfile"] = "模块配置文件"
L["ModuleProfileDesc"] = "你可以选择一个模块来单独导出/导入配置文件\n\n导出时先在下面选择模块,导入时字符串会自动识别模块"
L["SelectModule"] = "选择模块"
L["SpellID"] = "法术ID"
L["Duration"] = "持续时间"
L["Cooldown"] = "冷却时间"
L["ActiveSound"] = "激活音效"
L["ExpireSound"] = "过期音效"
L["Add"] = "添加"
L["Remove"] = "删除"
L["AddSuccess"] = "成功|cffffff00添加|r"
L["AddFailed"] = "|cffffff00添加|r失败"
L["UpdateSuccess"] = "成功|cffffff00更新|r"
L["RemoveSuccess"] = "成功|cffffff00删除|r"
L["RemoveFailed"] = "|cffffff00删除|r失败"
L["LoadingSpecs"] = "加载专精"
L["LoadingSpecsDesc"] = "选择光环将在哪些专精下生效(可以选择多个或不选择), |cffff0000如果没有选择任何专精, 光环将在所有专精下生效|r\n\n" .. "当你选择一个已经存在的光环时, 专精相关信息也会被自动填充到专精选择中"
L["LeftButton"] = "左键"
L["RightButton"] = "右键"
L["ShowInInstance"] = "仅在副本中显示"
L["HideMinimapIcon"] = "隐藏小地图图标"
L["Select"] = "选择"
L["PrivateAura"] = "私有光环"
L["HideIfFriendly"] = "友方则隐藏"
L["Missing"] = "缺失"
L["MissingText"] = "缺失文本"
L["Hide"] = "隐藏"
L["Show"] = "显示"
L["Random"] = "随机"
L["MaxCount"] = "最大数量"
L["ShowBorder"] = "显示边框"
L["GeneralMacroSlotsFull"] = "无法创建宏：通用宏栏位已满 - "
L["DispellSettings"] = "驱散设置"

-- MARK: Style
L["StyleSettings"] = "样式设置"
L["Font"] = "字体"
L["FontSize"] = "字体大小"
L["FontSettings"] = "字体设置"
L["X"] = "水平位置"
L["Y"] = "垂直位置"
L["PositionSettings"] = "位置设置"
L["IconSettings"] = "图标设置"
L["TextureSettings"] = "材质设置"
L["SizeSettings"] = "大小设置"
L["ColorSettings"] = "颜色设置"
L["ChallengeEnhanceTierColorDescription"] = "默认：0-959（层数 2-4）\n低：960-1599（层数 5-7）\n中等：1600-2399（层数 8-10）\n高：2400-3199（层数 11-12）\n很高：3200-3899（层数 13-19）\n卓越：3900+（层数 20+）"
L["ChallengeEnhanceTierDefault"] = "默认"
L["ChallengeEnhanceTierUncommon"] = "低"
L["ChallengeEnhanceTierRare"] = "中等"
L["ChallengeEnhanceTierEpic"] = "高"
L["ChallengeEnhanceTierLegendary"] = "很高"
L["ChallengeEnhanceTierHero"] = "卓越"
L["TextSettings"] = "文本设置"
L["InterruptibleColor"] = "可打断颜色"
L["NotInterruptibleColor"] = "不可打断颜色"
L["FrameStrata"] = "框架层级"

-- MARK: Input
L["InvalidInput"] = "输入无效, 请检查所有必填项及其格式和类型"
L["InvalidSpellID"] = "无效的法术ID, 法术ID必须是一个正整数, 并且游戏中必须存在"
L["SpellIDNotFound"] = "游戏中未找到此法术ID"
L["InvalidTime"] = "无效的时间, 时间必须是一个非负的数字(允许浮点数/小数), 单位为秒"

-- MARK: Constants
L["PetFamily"] = {
	Felguard = "恶魔卫士",
	Felhunter = "地狱猎犬",
	Imp = "小鬼",
	WRONG = "宝宝错误!",
}
L["PetStance"] = {
	ASSIST = "协助姿态",
	DEFENSIVE = "防御姿态",
	PASSIVE = "被动姿态",
}
L["GroupRole"] = {
	TANK = "坦克",
	HEALER = "治疗",
	DAMAGER = "输出",
}

-- MARK: Default values
-- combat indicator
L["CInText"] = "进入战斗文字"
L["COutText"] = "脱离战斗文字"
L["CombatInText"] = "进入战斗"
L["CombatOutText"] = "脱离战斗"
-- combat timer
L["TimerPrintTextIntro"] = "本次战斗: "
-- warlock reminders
L["PetMissingText"] = "没宝宝!"
L["CandyMissingText"] = "没糖了!"

--MARK: Combat Indicator
L["CombatSettings"] = "战斗指示器"
L["CombatSettingsDesc"] = "在进入/脱离战斗时显示一个文字提示"
L["CombatIndicatorTextDesc"] = "进入/脱离战斗时显示的文字"
-- combat indicator style settings
L["CombatInColor"] = "进入战斗文字颜色"
L["CombatOutColor"] = "脱离战斗文字颜色"
-- combat indicator sound settings
L["CombatInSoundMedia"] = "进入战斗声音"
L["CombatOutSoundMedia"] = "脱离战斗声音"

-- MARK: Combat Timer
L["TimerSettings"] = "战斗计时器"
L["TimerSettingsDesc"] = "显示一个战斗时长的计时器(MM:SS)"
L["TimerCombatShow"] = "只在战斗中显示"
L["TimerPrintEnabled"] = "打印到聊天框"
L["TimerTimeFormat"] = "时间格式"
L["TimerTimeFormatDesc"] = "时间显示的格式: 第一个\"%0nd\"为分钟(保留n位数字), 第二个\"%0nd\"为秒\n默认: %02d:%02d\n该文本的长度限制大约为7个字符"

-- MARK: Focus Interrupt
L["FocusInterruptSettings"] = "焦点打断"
L["FocusInterruptSettingsDesc"] = "焦点打断警报与焦点施法条设置"
L["Interrupted"] = "被打断"
L["InterruptedColor"] = "被打断颜色"
-- Focus Cast Bar Settings
L["FocusCastBarHidden"] = "隐藏施法条"
L["FocusColorPriorityDesc"] = "不可打断颜色 > 可打断颜色 > 打断未就绪颜色"
L["ShowTotalTime"] = "显示总时间"
-- Focus Interrupt Settings
L["InteruptSettings"] = "焦点打断"
L["FocusInterruptCooldownFilter"] = "打断技能未就绪时隐藏"
L["FocusInterruptNotReadyColor"] = "打断未就绪颜色"
L["FocusInterruptibleFilter"] = "不可打断时隐藏"
L["EnabledMarkNotification"] = "通告打断标记"
L["EnabledMarkNotificationDesc"] = "当就位检查开始时, 向队伍通知负责打断的团队标记\n本模块还会生成一个宏, 可自动将焦点设置为鼠标悬停/目标, 并使用所设置的打断标记\n该宏名为'HBT_SetFocus'在通用宏中"
L["KickMark"] = "打断标记"
L["KickMarkMessage"] = "我的焦点标记为: %s"
L["InterruptedFadeTime"] = "被打断淡出时间"
L["ShowInterrupter"] = "显示打断者"
L["ShowTarget"] = "显示目标"
L["InterruptedSettings"] = "被打断设置"
L["InterruptedSettingsDesc"] = "当焦点被打断时, 施法条会有一个短暂的淡出时间, 你可以将淡出时间设置为0来让它立即消失\n同时, 在淡出时间内会显示一些信息"
L["InterruptibleCast"] = "可打断施法"
L["FailKickSound"] = "打断失败"
L["InterruptIconsSettings"] = "打断图标"
L["InterruptIconDesc"] = "在可以打断的时候(可打断+打断就绪)的情况下,显示打断图标\n主要为多个打断的职业显示哪个打断技能是可用的"
L["ShowDemoWarlockOnly"] = "仅>1个打断时显示"
L["TextProportionDesc"] = "施法条中文本可以占用的比例, 字符串的长度不会超过空间限制\n0比例表示文本没有长度限制\n"
L["SpellProportion"] = "法术比例"
L["TargetProportion"] = "目标比例"
L["TimeProportion"] = "时间比例"
-- Target Interrupt Settings
L["TargetBarSettings"] = "目标施法条"
L["TargetBarSettingsDesc"] = "|cffffff00启用一个与焦点施法条相同的目标施法条|r。大部分设置是共享的, 只有下面的样式设置是独立的。"
-- Spark Settings
L["SparkSettings"] = "火花设置"
L["SparkEnabled"] = "施法火花"
L["KickSparkEnabled"] = "打断火花"
L["SparkColor"] = "火花颜色"
L["SparkWidth"] = "火花宽度"

-- MARK: BattleRes
L["BattleResSettings"] = "战复助手"
L["BattleResSettingsDesc"] = "显示战复的冷却和充能"
L["HideInactive"] = "未激活时隐藏"

-- MARK: Range Alert
L["RangeAlertSettings"] = "距离提醒"
L["RangeAlertSettingsDesc"] = "根据玩家当前专精判断目标是否超出距离时显示提醒"
L["RangeAlertText"] = "超出距离"
L["RangeAlertTextLabel"] = "提醒文本"
L["RangeAlertLibMissing"] = "未找到LibRangeCheck-3.0, 距离提醒模块无法工作。"
L["RangeAlertInfo"] = "远程: 40码, 中距离: 25码, 近战: 5码\n该提醒仅在拥有有效目标(敌对)时触发"
L["ShowRangeDisplay"] = "启用距离显示"
L["ShowRangeDisplayDesc"] = "当目标处于范围内时, 显示实时的距离估计(按距离着色), 而不是隐藏提醒。目标超出距离时, 上方的提醒文本/颜色始终优先显示。"
L["RangeAlertRangeDisplay"] = "距离显示"
L["RangeDisplayColorDesc"] = "设置实时距离显示在各个距离区间(码)下使用的颜色。"

-- MARK: Bloodlust Helper
L["BloodlustHelperSettings"] = "嗜血助手"
L["BloodlustHelperSettingsDesc"] = "当你获得嗜血/英勇和疲劳类减益时播放可自定义的声音提醒"
L["BloodlustLustSound"] = "嗜血音效"
L["BloodlustExhaustionSound"] = "就绪音效"
L["BloodlustMuteDesc"] = "为玩家获得光环时注册声音提醒。你可以分别设置嗜血/英勇和疲劳效果的提示音。"
L["AuraSettings"] = "容器设置"
L["AuraSize"] = "光环图标大小"
L["EnableAura"] = "启用光环容器"
L["BloodlustContainerDesc"] = "显示一个可移动的嗜血/英勇光环图标容器。"
L["BloodlustHelperNotValidVersion"] = "|cffff0000此模块仅适用于12.1及以上版本, 并且在不兼容的版本下将自动禁用|r"

--MARK: Warlock
L["WarlockReminders"] = "术士提醒"
L["WarlockRemindersIntro"] = "宠物和治疗石的提醒+传送门小队/团队通告"
-- Warlock Pet settings
L["PetTypeSettingsDesc"] = "恶魔卫士检查用于恶魔天赋, 地狱猎犬/小鬼检查用于其他天赋"
L["FelguardEnable"] = "启用恶魔卫士检查"
L["FelhunterEnable"] = "启用地狱猎犬/小鬼检查"
L["PetMissingTextSettings"] = "宠物缺失文本"
L["PetWrongTypeTextSettings"] = "宠物类型错误文本"
-- Warlock Candy settings
L["CandySetting"] = "治疗石提醒"
L["CandyMissingTextSettings"] = "治疗石缺失文本"
-- Warlock Portal settings
L["PortalNotificationSettings"] = "传送门通告设置"
L["PortalText"] = "正在使用%s, 请点门!"
L["PortalTextSettings"] = "传送门文本设置"
L["PortalTextSettingsDesc"] = "施放传送门时的通知文本，使用 \"%s\" 替换传送门名称(法术链接)"

-- MARK: ChallengeEnhance
L["ChallengeEnhanceSettings"] = "M+面板增强"
L["ChallengeEnhanceSettingsDesc"] = "在大秘境(PVE)面板上显示分数、地下城名称以及可点击的M+地下城传送门"
L["ChallengeEnhanceLevelSettings"] = "最高层数设置"
L["ChallengeEnhanceScoreSettings"] = " 分数设置"
L["ChallengeEnhanceNameSettings"] = "名称设置"
L["PortalUsed"] = ADDON_NAME .. ": 传送到 %s"
L["PortalPartyMessage"] = "传送门通告"
L["TeamKeystone"] = "队伍钥石"
L["WeeklyReport"] = "每周报告"
L["WeeklyTop8"] = "本周前 8 次大秘境:"
L["WeeklyTotal"] = "本周大秘境总次数:"
-- current season
L["Iron Docks_short"] = "钢铁码头"
L["The Underrot_short"] = "地渊孢林"
L["Sanguine Depths_short"] = "赤红深渊"
L["Uldaman: Legacy of Tyr_short"] = "奥达曼"
L["Magisters' Terrace_short"] = "魔导师平台"
L["Maisara Caverns_short"] = "迈萨拉洞穴"
L["The Stonecore_short"] = "巨石之核"
L["Thraegar's Stand_short"] = "斯雷加坚守"

-- MARK: Custom Aura Tracker
L["CustomAuraSettings"] = "光环设置"
L["AuraSettingsDesc"] = "虽然功能有限, 但它仍然可以提供支持, 比方说, 你可以追踪你的药水和主动饰品。\n\n" .. 
"例如12.0版本的\"圣光潜力\"药水, 你可以添加它的法术ID(1236616) + 持续时间(30秒) + 冷却时间(300秒) + 过期声音(X音效), 然后当你使用药水时会显示一个持续30秒的图标, 并且在300秒冷却时间结束后播放一个声音警报。\n\n" ..
"你也可以把它当作一个简单的声音警报, 在你施放某个技能后的一段时间播放一个声音效果. 例如, 在使用\"治疗药水\"后300秒播放一个声音效果, 你可以设置法术ID=\"治疗药水的法术ID\" + 持续时间=0 + 冷却时间=300 + 过期声音。\n\n" ..
"|cffff0000注意|r: 物品的法术ID是|cffff0000\"法术ID\"|r而不是|cffff0000\"物品ID\"|r(你可以使用其他插件如\"idTip\"来获取), 并且, 你可以通过手动输入法术ID或者使用下面的下拉菜单选择光环来更新/删除(添加/删除按钮)已经存在的光环。另外, 持续时间和冷却时间的单位是秒。最后, 如果你想取消一个声音效果, 你可以选择|cffff0000\"None\"|r作为声音效果来取消。\n\n" ..
"|cffffff00添加/更新|r: 添加/更新光环时, |cffffff00法术ID、持续时间和冷却时间是必填项|r。法术ID必须是正整数并且存在于游戏中, 持续时间和冷却时间必须是非负数(可以是小数/浮点数或零)。\n\n" ..
"|cffffff00删除|r: 删除光环时, 只有 |cffffff00法术ID是必填项|r, 并且它必须是一个已经存在的光环的法术ID。你也可以从下面的下拉菜单选择一个已经存在的光环来自动填充法术ID以进行删除或更新。"
L["SelectAura"] = "选择一个存在的光环"
L["ClearSpecsSelection"] = "清除专精选择"

-- MARK: Auto Roll
L["AutoRollSettings"] = "自动Roll点"
L["AutoRollSettingsDesc"] = "根据自定义规则自动在Roll点窗口上选择"
L["AutoRollMessage"] = "自动Roll点: %s 对于 %s"
L["ApplyAutoRoll"] = "启用"
L["FirstChoice"] = "第一选择"
L["SecondaryChoice"] = "第二选择"
-- roll type
L["RollType"] = {
	PASS = "|TInterface\\Buttons\\UI-GroupLoot-Pass-Up:16|t放弃",
	NEED = "|TInterface\\Buttons\\UI-GroupLoot-Dice-Up:16|t需求",
	GREED = "|TInterface\\Buttons\\UI-GroupLoot-Coin-Up:16|t贪婪",
	TRANSMOG = "|TInterface\\Minimap\\Tracking\\Transmogrifier:16|t幻化",
}
L["ItemType"] = {
	Gear = "|TInterface\\Icons\\ui_itemupgrade:16|t装备",
	Housing = "|TInterface\\Housing\\inv_12ph_genericfixture:16|t住宅",
	Recipe = "|TInterface\\Icons\\inv_scroll_03:16|t配方",
	Mount = "|TInterface\\Icons\\MountJournalPortrait:16|t坐骑",
	Toy = "|TInterface\\Icons\\inv_misc_toy_01:16|t玩具",
}

-- MARK: Demonology Portals
L["DemonologyPortalsSettings"] = "恶魔术传送门"
L["DemonologyPortalsSettingsDesc"] = "显示本次/上次暴君期间的传送门数量"
L["PortalExpiredMessage"] = "本次传送门数量: %s"

-- MARK: Misdirection Helper
L["AutoMacroHelperSettings"] = "自动宏助手"
L["AutoMacroHelperSettingsDesc"] = "自动为你的职业创建和更新宏(误导,能量灌注,激活), 并自动设置目标"
L["MDHelperTarget"] = "目标"
L["MDHelperTargetDesc"] = "宏的名称在通用宏中为\"HBT_AutoMacro\"\n\n输入\"TANK\",\"HEALER\"或\"DAMAGER\"以自动搜索该职责的队伍成员，或输入具体的\"名字-服务器\"(不会校验格式)"
L["MDHelperGenerateMacro"] = "生成/更新宏"
L["PotionMacroSettings"] = "战斗药水宏"
L["PotionMacroDesc"] = "宏的名称在通用宏中为\"HBT_Potion\"\n\n会先扫描下方的自定义药水列表,若未找到再扫描本赛季的战斗药水,并使用找到的第一个\n\n同一种药水内的优先级为: 飞逝二级 > 飞逝一级 > 二级 > 一级"
L["CustomPotionList"] = "自定义药水"
L["CustomPotionID"] = "药水物品ID"
L["InvalidPotionItemID"] = "请输入有效的正整数物品ID"
L["PotionAlreadyAdded"] = "该物品ID已在自定义药水列表中"

-- MARK: Talent Reminder
L["TalentReminderSettings"] = "天赋提醒"
L["TalentReminderSettingsDesc"] = "当你进入一个史诗地下城时显示天赋提醒"
L["TalentInputRequirement"] = "地下城、法术ID和专精是必须的。现有的条目会在选择地下城后加载。"
L["SelectDungeon"] = "选择地下城"
L["SpellIDInput"] = "法术ID"
L["SelectTalentReminder"] = "选择已存在提醒"
L["Scale"] = "缩放"

-- MARK: Targeted Spells
L["TargetedSpellsSettings"] = "被点名提示"
L["TargetedSpellsSettingsDesc"] = "以围绕锚点居中排列的图标组显示敌人正在对你施放的法术"
L["TargetedSpellsNameplateNote"] = "施法通过敌方姓名板追踪。请开启敌方姓名板，并开启“显示屏幕外姓名板”（CVar nameplateShowOffscreen）以追踪视野之外的敌人。"
L["IconGap"] = "图标间距"
L["Opacity"] = "不透明度"
L["ShowAsTank"] = "坦克专精时显示"
L["GrowCentered"] = "居中"
L["GrowLeft"] = "向左"
L["GrowRight"] = "向右"

-- MARK: Auction Helper
L["AuctionHelperSettings"] = "拍卖助手"
L["AuctionHelperTitle"] = "HBLyx拍卖助手"
L["AuctionHelperSettingsDesc"] = "一个用于拍卖行的消耗品、附魔和制作材料快速搜索面板"
L["AuctionCategory"] = {
	Consumerables = "消耗品",
	Enhancements = "强化",
	Crafts = "制作",
	Flask = "合剂",
	Rune = "符文",
	Oil = "刀油",
	Food = "食物",
	Potion = "药水",
	Utility = "实用",
	Diamond = "钻石",
	Crit = "暴击",
	Haste = "急速",
	Mastery = "精通",
	Vers = "全能",
	Gems = "宝石",
	Finger = "戒指",
	Weapon = "武器",
	Chest = "胸甲",
	Leg = "腿部",
	Head = "头部",
	Shoulder = "肩部",
	Feet = "脚部",
	Missive = "公函",
	Embellishment = "美化",
}
L["AuctionTag"] = {
	Crit = "暴击",
	Haste = "急速",
	Mastery = "精通",
	Vers = "全能",
	Rune = "符文",
	Vantus = "凡图斯",
	Proc = "触发",
	Healer = "治疗",
	Primary = "主属性",
	Secondary = "副属性",
	Sharp = "利器",
	Blunt = "钝器",
	Health = "生命",
	Invisible = "隐形",
	Mana = "法力",
	Utility = "实用",
	Bloodlust = "嗜血",
	BattleRes = "战复",
	Repair = "修理",
	Armor = "护甲",
	Damage = "伤害",
	Intelligence = "智力",
	Martial = "攻强",
	Avoidance = "闪避",
	Leech = "吸血",
	Speed = "加速",
	CritHaste = "暴急",
	CritMastery = "暴精",
	CritVers = "暴全",
	HasteMastery = "急精",
	HasteVers = "急全",
	MasteryVers = "精全",
}

-- MARK: Micro Menu
L["MicroMenuSettings"] = "微型菜单"
L["MicroMenuSettingsDesc"] = "自定义快捷菜单，快速访问角色、背包、天赋、社交等界面"
L["GroupMenuSettings"] = "队伍菜单"
L["GroupMenuOnlyInGroup"] = "仅在队伍中显示"
L["CountdownSeconds"] = "倒计时时长"
L["HearthStoneSelection"] = "炉石选择"
L["MicroMenuButton"] = {
	Character = "角色",
	Spellbook = "|cff00ff00左键|r:天赋\n|cff00ff00右键|r:法术书",
	Profession = "专业技能",
	Bag = "背包",
	Social = "|cff00ff00左键|r:好友\n|cff00ff00右键|r:公会",
	Achievements = "成就",
	Teleport1 = "|cff00ff00左键|r:炉石%s",
	Teleport2 = "|cff00ff00右键|r:奥术秘社的私人钥匙%s",
	Housing = "家宅面板",
	Journal = "冒险者手册",
	LFG = "|cff00ff00左键|r:寻找队伍\n|cff00ff00右键|r:集合石插件",
	LFGNoMeetingStone = "|cff00ff00左键|r:寻找队伍",
}
L["GroupMenuButton"] = {
	ReadyCheck = "就位检查",
	CountdownTen = "|cff00ff00左键|r:倒计时\n|cff00ff00右键|r:取消倒计时",
	ConvertRaid = "转换队伍/团队",
	ResetInstance = "重置副本",
	Marker = "|cff00ff00左键|r:团队标记\n|cff00ff00右键|r:世界标记",
	ClearMarkers = "|cff00ff00左键|r:清除团队标记\n|cff00ff00右键|r:清除世界标记",
}

-- MARK: Aura Helper
L["AuraHelperSettings"] = "光环助手"
L["AuraHelperSettingsDesc"] = "创建可自定义的光环容器以跟踪玩家/副坦克的增益/减益效果"
L["DispellColorDesc"] = "设置光环图标上各驱散类型使用的边框颜色\n一旦你更改了任何颜色,请重新加载(Reload)以应用更改"
L["ApplyDispellColor"] = "应用驱散颜色"
L["BorderSize"] = "边框大小"
L["ShowDispelIcon"] = "显示驱散类型图标"
L["DispellType"] = {
	None = "无驱散类型",
	Magic = "魔法",
	Curse = "诅咒",
	Disease = "疾病",
	Poison = "中毒",
	Bleed = "流血",
}
L["AuraFilter"] = {
	Helpful = "有益",
	Harmful = "有害",
	Player = "玩家",
	NonPlayer = "非玩家",
	Raid = "团队",
	Defensive = "减伤(暴雪)",
	External = "外部防御",
	CrowdControl = "控制",
	Dispellable = "可驱散",
	Power_Infusion = "外部团队",
	Personal_Defensive = "个人减伤",
	Role = "职责",
	Priority = "优先",
	Stealable = "可偷取",
	Boss = "首领",
	Bloodlust = "嗜血",
	ExcludingExhaustion = "排除精疲力尽",
	Trinkets = "饰品",
	Potions = "药水",
}
L["FilterDetails"] = "过滤器详情"
L["BlizzardFilters"] = "暴雪过滤器"
L["AddonFilters"] = "插件过滤器"
L["FiltersRecommendation"] = "过滤器推荐"
L["FiltersRecommendationDesc"] = "基于作者偏好的推荐过滤器:\n高亮Buffs: 外部团队 + 个人减伤\n非术士Debuffs: 排除精疲力尽\n术士Debuffs: 非玩家(排除邪甲术debuff, 但也排除一些关键的无施法者debuffs)"
L["FilterDetailsDesc"] = "过滤器通常仅根据光环类型(增益/减益)适用\n大多数过滤器是暴雪的过滤器, 其他过滤器由插件作者制作\n对于暴雪的过滤器, 由于暴雪混乱的过滤器情况, 其规则和实际混用效果不被保证. 插件制作的过滤器可以自由混合使用"
L["AuraFilterDetails"] = {
	Player = "由你施放的光环",
	Raid = "暴雪判定在团队框架中相关的光环",
	Defensive = "暴雪标记的主要减伤技能",
	CrowdControl = "控制效果, 如眩晕, 定身, 瘫痪等",
	Dispellable = "你可以驱散的光环",
	PI = "由玩家/团队施放的光环, 包括团队实用buff(如能量灌注), 外部减伤(如牺牲祝福), 团队移动(如狂奔怒吼)和团队减伤(如集结呐喊)",
	PDefensive = "各职业的个人减伤技能, 包括若干暴雪减伤未覆盖的减伤技能(如术士的黑暗契约)",
	LUST = "嗜血/英勇等增益效果",
	EXHAUSTION = "隐藏嗜血的负面效果(精疲力尽, 心满意足, 时间位移, 疲倦)",
	POTION = "战斗药水增益",
	NonPlayer = "不是由你或你的宠物施放的光环",
	Role = "被标记为对你的职责重要的光环",
	Priority = "暴雪标记为高优先级的光环",
	Stealable = "可以被偷取或净化的光环",
	Boss = "由首领施加的光环",
}
L["AuraSoundTrigger"] = {
	Add = "光环施加",
	Apply = "光环叠层",
	Remove = "光环移除",
}
L["AuraContainerDesc"] = "每个光环容器都是一组独立的光环图标\n\n选择一个已有的容器进行编辑, 或者输入名称(仅限字母, 数字和下划线)来添加一个新的容器"
L["AuraContainerSettings"] = "容器设置"
L["SelectAuraContainer"] = "选择容器"
L["AuraContainerName"] = "容器名称"
L["InvalidAuraContainerName"] = "无效的容器名称, 名称不能为空, 且只能包含字母, 数字和下划线"
L["AuraFilters"] = "过滤器"
L["AuraType"] = "增益 / 减益"
L["AuraTypeRequired"] = "请先选择容器追踪增益还是减益效果, 其他选项取决于它"
L["AuraFilterDesc"] = "选择容器要追踪的光环, 过滤条件会叠加生效, 因此没有选择任何过滤器的容器不会显示任何光环"
L["IconSpacing"] = "图标间距"
L["AuraSoundSettings"] = "光环声音设置"
L["AuraSoundDesc"] = "为光环的施加/叠层/移除事件注册音效提醒。你可以为每个触发器选择不同的音效"
L["SelectAuraSound"] = "选择光环"
L["AuraSoundMedia"] = "光环音效"
L["SoundTriggers"] = "音效触发"
L["AuraSpellID"] = "光环法术ID"
L["InvalidAuraSpellID"] = "无效的光环法术ID"
L["AuraSoundTriggerRequired"] = "请选择音效触发器, 这是必填项"
L["AuraSoundMediaRequired"] = "请选择音效, 这是必填项"
L["EnableCoTank"] = "启用副坦光环容器"
L["CoTankLabel"] = "副坦克"
L["CoTankDesc"] = "追踪团队中副坦的光环。只有在团队中找到副坦时(且玩家为坦克), 这个容器才会显示并生效, 因此在非团队或你是唯一坦克时它会保持隐藏\n推荐为此容器使用的过滤器为 \"有害\" + \"非玩家\"\n\"CoTank\" 这个名称已被此功能保留"
L["ReservedAuraContainerName"] = "\"CoTank\" 名称已被插件占用, 请选择其他名称"

-- MARK: Countdown
L["CountdownSettings"] = "倒计时"
L["CountdownSettingsDesc"] = "可自定义的暴雪倒计时替代方案，带有可自定义的音效提醒"
L["CountdownSound"] = "倒计时音效"
L["CountdownTextWarning"] = " 发起了一个倒计时: "
L["VictorySound"] = "胜利音效"

-- MARK: Text Warning Skins
L["TextWarningSkinsSettings"] = "文本警告"
L["TextWarningSkinsSettingsDesc"] = "可自定义的暴雪首领文本警告"
L["PrivateWarningSettings"] = "私有警告"
L["PrivateWarningSettingsDesc"] = "暴雪的私有警告高度关联点名技能，除了锚点外由暴雪控制"

-- MARK: Gossip Helper
L["GossipHelperSettings"] = "对话助手"
L["GossipHelperSettingsDesc"] = "自动选择已注册的对话选项"

-- MARK: Channel Helper
L["ChannelHelperSettings"] = "频道助手"
L["ChannelHelperSettingsDesc"] = "一个可以快速切换聊天频道的按钮栏"
L["ChannelHelperChannels"] = {
	["say"] = "说",
	["yell"] = "大喊",
	["party"] = "队伍",
	["raid"] = "团队",
	["raidwarning"] = "团队警告",
	["guild"] = "公会",
	["custom"] = "自定义",
	["roll"] = "Roll点"
}
L["ChannelHelperSpacing"] = "按钮间距"
L["ChannelHelperVertical"] = "竖向排列"
L["ChannelHelperCustomSettings"] = "自定义频道"
L["ChannelHelperCustomSettingsDesc"] = "切换到自定义频道时使用的命令，例如\"5\"或\"/5\"。"
L["ChannelHelperCustomCommand"] = "自定义频道命令"
L["ChannelHelperChannelsSettings"] = "频道设置"
L["ChannelHelperText"] = "文字"
L["GossipSeasonEnable"] = "自动选择当前赛季对话"
L["GossipSeasonDesc"] = "自动处理当前赛季大秘境内的对话选项"
L["GossipShowID"] = "在对话选项上显示对话ID"
L["GossipShowIDDesc"] = "在每个对话选项文本后面附加对话ID, 便于获取需要在下方注册的ID"
L["GossipListSettings"] = "对话列表"
L["GossipListDesc"] = "此处注册的对话选项会被自动选择\n请先开启上方的对话ID显示, 然后输入对话选项上显示的ID来添加"
L["SelectGossipID"] = "选择对话"
L["GossipID"] = "对话ID"
L["InvalidGossipID"] = "无效的对话ID"