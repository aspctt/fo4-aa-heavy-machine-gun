Scriptname Dank_GunLLInject2 extends Quest
{Created by a_blind_man. Modified by DankRafft.}

;---------------------------------------------- Variables ----------------------------------------------

Group MainSettings
	{Main Settings.}
	String Property WeaponName Auto Const
	{Name of the weapon. Appears in the ingame notification. Leave empty if you don't want to see a notification.}
	Weapon Property WeaponForm Auto Const
	{The weapon you want to add to the Leveled Lists. Only used if filled.}
	LeveledItem Property ListForm Auto Const
	{The Leveled List you wish to add to other Leveled Lists. Only used if filled.}
	int Property PlayerLevel = 1 Auto Const
	{Choose a player level at which to add the weapon to Leveled Lists. This can be overwritten for individual lists below.}
EndGroup

Group CommonLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LL_Weapons_Guns_Long Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Weapons_Guns_Long Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Weapons_Guns_Short Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Weapons_Guns_Short Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Weapon_Any_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Weapon_Any_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group VendorLists
	LeveledItem Property LL_Vendor_Weapon_GunSpecialty Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Vendor_Weapon_GunSpecialty Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Vendor_Weapon_GunGeneralStore Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Vendor_Weapon_GunGeneralStore Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Vendor_Weapon_GunBoS Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Vendor_Weapon_GunBoS Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group BrotherhoodLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_BoSScribe_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_BoSScribe_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_BoSSoldier_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_BoSSoldier_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_BoSSoldier_Auto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_BoSSoldier_Auto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_BoSSoldier_SemiAuto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_BoSSoldier_SemiAuto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group GunnerLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_Gunner_Auto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Gunner_Auto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Gunner_SemiAuto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Gunner_SemiAuto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Gunner_SemiAuto_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Gunner_SemiAuto_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Gunner_Sniper Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Gunner_Sniper Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Gunner_Weapon_High Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Gunner_Weapon_High Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group SynthLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_Synth_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Synth_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Synth_Weapons_Rifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Synth_Weapons_Rifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Synth_Weapons_Shotgun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Synth_Weapons_Shotgun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group MinutemenLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LL_Minutemen_Weapons_Auto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Minutemen_Weapons_Auto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Minutemen_Weapons_NonAuto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Minutemen_Weapons_NonAuto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Minutemen_Weapons_Random Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Minutemen_Weapons_Random Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group RaiderLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_Raider_Auto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Raider_Auto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Raider_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Raider_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Raider_Weapons_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Raider_Weapons_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group RailroadLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_RRAgent_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_RRAgent_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group SupermutantLists
	{Only use this group if the injected weapon comes with animations for Supermutants. Auto-fill any lists you want to use.}
	LeveledItem Property LLI_Supermutant_Autorifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Supermutant_Autorifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Supermutant_Autorifle_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Supermutant_Autorifle_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Supermutant_BoltAction_Rifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Supermutant_BoltAction_Rifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Supermutant_Semiauto_Rifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Supermutant_Semiauto_Rifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Supermutant_Semiauto_Rifle_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Supermutant_Semiauto_Rifle_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group TriggermanLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property LLI_Triggerman_Weapons_Pistol Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Triggerman_Weapons_Pistol Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LLI_Triggerman_Weapons_Rifle_Auto Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LLI_Triggerman_Weapons_Rifle_Auto Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group LegendaryLists
	{These lists make guns appear in legendary variants, spawned on legendary enemies.}
	LeveledItem Property LGND_PossibleLegendaryItemBaseLists_GunGroupHigh Auto Const
	{Auto-fill me / active from level 15}
	int Property PlayerLevel_LGND_PossibleLegendaryItemBaseLists_GunGroupHigh Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LGND_PossibleLegendaryItemBaseLists_GunGroupLow Auto Const
	{Auto-fill me / active from level 1}
	int Property PlayerLevel_LGND_PossibleLegendaryItemBaseLists_GunGroupLow Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group QuestRewardLists
	{These lists are used as rewards for certain side and radiant quests.}
	LeveledItem Property LL_Quest_Reward_Weapon_HighLevel Auto Const
	{Auto-fill me / active from level 30}
	int Property PlayerLevel_LL_Quest_Reward_Weapon_HighLevel Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Quest_Reward_Weapon_MidLevel Auto Const
	{Auto-fill me / active from level 15}
	int Property PlayerLevel_LL_Quest_Reward_Weapon_MidLevel Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Quest_Reward_Weapon_LowLevel Auto Const
	{Auto-fill me / active from level 1}
	int Property PlayerLevel_LL_Quest_Reward_Weapon_LowLevel Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group WeaponSpecificLists
	{These lists should be used with caution. When the game references them it usually expects to find the specific weapon it was made for in there. By injecting other weapons you might mess with the game.}
	LeveledItem Property LL_10mm Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_10mm Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_44 Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_44 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_AssaultRifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_AssaultRifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_CombatRifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_CombatRifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_CombatShotgun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_CombatShotgun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_DoubleBarrelShotgun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_DoubleBarrelShotgun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_GatlingLaser Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_GatlingLaser Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_GaussRifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_GaussRifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_HandmadeGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_HandmadeGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_HuntingRifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_HuntingRifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_InstituteLaserGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_InstituteLaserGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_LaserGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_LaserGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_LaserMusket Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_LaserMusket Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_Minigun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_Minigun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_PipeBoltAction Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_PipeBoltAction Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_PipeGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_PipeGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_PipeRevolver Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_PipeRevolver Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_PlasmaGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_PlasmaGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property LL_SubmachineGun Auto Const
	{Auto-fill me}
	int Property PlayerLevel_LL_SubmachineGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group FarHarborLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Coast Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Coast_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Coast_Rifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast_Rifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Woods Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Woods_Boss Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods_Boss Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LLI_Trapper_Weapons_Woods_Rifle Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods_Rifle Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LL_HarpoonGun Auto Const
	{Auto-fill me / Weapon specific / Use with caution}
	int Property PlayerLevel_DLC03_LL_HarpoonGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC03_LL_LeverGun Auto Const
	{Auto-fill me / Weapon specific / Use with caution}
	int Property PlayerLevel_DLC03_LL_LeverGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group NukaWorldLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property DLC04_LLI_RaiderDisciples_Weapons_Ranged Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC04_LLI_RaiderDisciples_Weapons_Ranged Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LLI_RaiderOperators_Weapons_Ranged Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC04_LLI_RaiderOperators_Weapons_Ranged Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LLI_RaiderPack_Weapons_Ranged Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC04_LLI_RaiderPack_Weapons_Ranged Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LL_Weapons_Guns_Long_Nukacade Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC04_LL_Weapons_Guns_Long_Nukacade Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LL_Weapons_Guns_Short_Nukacade Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC04_LL_Weapons_Guns_Short_Nukacade Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LL_HandMadeGun Auto Const
	{Auto-fill me / Weapon specific / Use with caution}
	int Property PlayerLevel_DLC04_LL_HandMadeGun Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property DLC04_LL_Revolver Auto Const
	{Auto-fill me / Weapon specific / Use with caution}
	int Property PlayerLevel_DLC04_LL_Revolver Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group AutomatronLists
	{Auto-fill any lists you want to use and optionally set a custom level that overrides the global level for that LL.}
	LeveledItem Property DLC01LLI_BotRaider_Weapons Auto Const
	{Auto-fill me}
	int Property PlayerLevel_DLC01LLI_BotRaider_Weapons Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

Group CustomLists
	{Use these if you can't find a LL you want to use above.}
	LeveledItem Property Custom_LL_1 Auto Const
	{Choose a Level List to add your weapon to.}
	int Property PlayerLevel_Custom_LL_1 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property Custom_LL_2 Auto Const
	{Choose a Level List to add your weapon to.}
	int Property PlayerLevel_Custom_LL_2 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property Custom_LL_3 Auto Const
	{Choose a Level List to add your weapon to.}
	int Property PlayerLevel_Custom_LL_3 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property Custom_LL_4 Auto Const
	{Choose a Level List to add your weapon to.}
	int Property PlayerLevel_Custom_LL_4 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
	LeveledItem Property Custom_LL_5 Auto Const
	{Choose a Level List to add your weapon to.}
	int Property PlayerLevel_Custom_LL_5 Auto Const
	{Player level to add weapon to above list. Defaults to what you specified as PlayerLevel in MainSettings.}
EndGroup

;---------------------------------------------- Functions ----------------------------------------------

Function addWeaponToLL(LeveledItem lst, int custlvl)						; gets called in function OnQuestInit
	int lvl = PlayerLevel
	If custlvl != 0															; if custom level inject was set
		lvl = custlvl														; then replace main level with custom level
	EndIf
	If WeaponForm															; if variable is set by user
		lst.AddForm(WeaponForm as Form, lvl, 1)								; adds the weapon to a leveled list
	EndIf
	If ListForm																; if variable is set by user
		lst.AddForm(ListForm as Form, lvl, 1)								; adds the leveled list to another leveled list
	EndIf
EndFunction

Event OnQuestInit()
	; common lists
	If LL_Weapons_Guns_Long														; if variable is set by user
		addWeaponToLL(LL_Weapons_Guns_Long, PlayerLevel_LL_Weapons_Guns_Long)	; then call function addWeaponToLL and pass variables
	EndIf
	If LL_Weapons_Guns_Short
		addWeaponToLL(LL_Weapons_Guns_Short, PlayerLevel_LL_Weapons_Guns_Short)
	EndIf
	If LL_Weapon_Any_Boss
		addWeaponToLL(LL_Weapon_Any_Boss, PlayerLevel_LL_Weapon_Any_Boss)
	EndIf
	; vendor lists
	If LL_Vendor_Weapon_GunSpecialty
		addWeaponToLL(LL_Vendor_Weapon_GunSpecialty, PlayerLevel_LL_Vendor_Weapon_GunSpecialty)
	EndIf
	If LL_Vendor_Weapon_GunGeneralStore
		addWeaponToLL(LL_Vendor_Weapon_GunGeneralStore, PlayerLevel_LL_Vendor_Weapon_GunGeneralStore)
	EndIf
	If LL_Vendor_Weapon_GunBoS
		addWeaponToLL(LL_Vendor_Weapon_GunBoS, PlayerLevel_LL_Vendor_Weapon_GunBoS)
	EndIf
	; brotherhood lists
	If LLI_BoSScribe_Weapons
		addWeaponToLL(LLI_BoSScribe_Weapons, PlayerLevel_LLI_BoSScribe_Weapons)
	EndIf
	If LLI_BoSSoldier_Weapons
		addWeaponToLL(LLI_BoSSoldier_Weapons, PlayerLevel_LLI_BoSSoldier_Weapons)
	EndIf
	If LLI_BoSSoldier_Auto
		addWeaponToLL(LLI_BoSSoldier_Auto, PlayerLevel_LLI_BoSSoldier_Auto)
	EndIf
	If LLI_BoSSoldier_SemiAuto
		addWeaponToLL(LLI_BoSSoldier_SemiAuto, PlayerLevel_LLI_BoSSoldier_SemiAuto)
	EndIf
	; gunner lists
	If LLI_Gunner_Auto
		addWeaponToLL(LLI_Gunner_Auto, PlayerLevel_LLI_Gunner_Auto)
	EndIf
	If LLI_Gunner_SemiAuto
		addWeaponToLL(LLI_Gunner_SemiAuto, PlayerLevel_LLI_Gunner_SemiAuto)
	EndIf
	If LLI_Gunner_SemiAuto_Boss
		addWeaponToLL(LLI_Gunner_SemiAuto_Boss, PlayerLevel_LLI_Gunner_SemiAuto_Boss)
	EndIf
	If LLI_Gunner_Sniper
		addWeaponToLL(LLI_Gunner_Sniper, PlayerLevel_LLI_Gunner_Sniper)
	EndIf
	If LLI_Gunner_Weapon_High
		addWeaponToLL(LLI_Gunner_Weapon_High, PlayerLevel_LLI_Gunner_Weapon_High)
	EndIf
	; synth lists
	If LLI_Synth_Weapons
		addWeaponToLL(LLI_Synth_Weapons, PlayerLevel_LLI_Synth_Weapons)
	EndIf
	If LLI_Synth_Weapons_Rifle
		addWeaponToLL(LLI_Synth_Weapons_Rifle, PlayerLevel_LLI_Synth_Weapons_Rifle)
	EndIf
	If LLI_Synth_Weapons_Shotgun
		addWeaponToLL(LLI_Synth_Weapons_Shotgun, PlayerLevel_LLI_Synth_Weapons_Shotgun)
	EndIf
	; minutemen lists
	If LL_Minutemen_Weapons_Auto
		addWeaponToLL(LL_Minutemen_Weapons_Auto, PlayerLevel_LL_Minutemen_Weapons_Auto)
	EndIf
	If LL_Minutemen_Weapons_NonAuto
		addWeaponToLL(LL_Minutemen_Weapons_NonAuto, PlayerLevel_LL_Minutemen_Weapons_NonAuto)
	EndIf
	If LL_Minutemen_Weapons_Random
		addWeaponToLL(LL_Minutemen_Weapons_Random, PlayerLevel_LL_Minutemen_Weapons_Random)
	EndIf
	; raider lists
	If LLI_Raider_Auto
		addWeaponToLL(LLI_Raider_Auto, PlayerLevel_LLI_Raider_Auto)
	EndIf
	If LLI_Raider_Weapons
		addWeaponToLL(LLI_Raider_Weapons, PlayerLevel_LLI_Raider_Weapons)
	EndIf
	If LLI_Raider_Weapons_Boss
		addWeaponToLL(LLI_Raider_Weapons_Boss, PlayerLevel_LLI_Raider_Weapons_Boss)
	EndIf
	; railroad lists
	If LLI_RRAgent_Weapons
		addWeaponToLL(LLI_RRAgent_Weapons, PlayerLevel_LLI_RRAgent_Weapons)
	EndIf
	; supermutant lists
	If LLI_Supermutant_Autorifle
		addWeaponToLL(LLI_Supermutant_Autorifle, PlayerLevel_LLI_Supermutant_Autorifle)
	EndIf
	If LLI_Supermutant_Autorifle_Boss
		addWeaponToLL(LLI_Supermutant_Autorifle_Boss, PlayerLevel_LLI_Supermutant_Autorifle_Boss)
	EndIf
	If LLI_Supermutant_BoltAction_Rifle
		addWeaponToLL(LLI_Supermutant_BoltAction_Rifle, PlayerLevel_LLI_Supermutant_BoltAction_Rifle)
	EndIf
	If LLI_Supermutant_Semiauto_Rifle
		addWeaponToLL(LLI_Supermutant_Semiauto_Rifle, PlayerLevel_LLI_Supermutant_Semiauto_Rifle)
	EndIf
	If LLI_Supermutant_Semiauto_Rifle_Boss
		addWeaponToLL(LLI_Supermutant_Semiauto_Rifle_Boss, PlayerLevel_LLI_Supermutant_Semiauto_Rifle_Boss)
	EndIf
	; triggerman lists
	If LLI_Triggerman_Weapons_Pistol
		addWeaponToLL(LLI_Triggerman_Weapons_Pistol, PlayerLevel_LLI_Triggerman_Weapons_Pistol)
	EndIf
	If LLI_Triggerman_Weapons_Rifle_Auto
		addWeaponToLL(LLI_Triggerman_Weapons_Rifle_Auto, PlayerLevel_LLI_Triggerman_Weapons_Rifle_Auto)
	EndIf
	; legendary lists
	If LGND_PossibleLegendaryItemBaseLists_GunGroupHigh
		addWeaponToLL(LGND_PossibleLegendaryItemBaseLists_GunGroupHigh, PlayerLevel_LGND_PossibleLegendaryItemBaseLists_GunGroupHigh)
	EndIf
	If LGND_PossibleLegendaryItemBaseLists_GunGroupLow
		addWeaponToLL(LGND_PossibleLegendaryItemBaseLists_GunGroupLow, PlayerLevel_LGND_PossibleLegendaryItemBaseLists_GunGroupLow)
	EndIf
	; quest reward lists
	If LL_Quest_Reward_Weapon_HighLevel
		addWeaponToLL(LL_Quest_Reward_Weapon_HighLevel, PlayerLevel_LL_Quest_Reward_Weapon_HighLevel)
	EndIf
	If LL_Quest_Reward_Weapon_MidLevel
		addWeaponToLL(LL_Quest_Reward_Weapon_MidLevel, PlayerLevel_LL_Quest_Reward_Weapon_MidLevel)
	EndIf
	If LL_Quest_Reward_Weapon_LowLevel
		addWeaponToLL(LL_Quest_Reward_Weapon_LowLevel, PlayerLevel_LL_Quest_Reward_Weapon_LowLevel)
	EndIf
	; weapon specific lists
	If LL_10mm
		addWeaponToLL(LL_10mm, PlayerLevel_LL_10mm)
	EndIf
	If LL_44
		addWeaponToLL(LL_44, PlayerLevel_LL_44)
	EndIf
	If LL_AssaultRifle
		addWeaponToLL(LL_AssaultRifle, PlayerLevel_LL_AssaultRifle)
	EndIf
	If LL_CombatRifle
		addWeaponToLL(LL_CombatRifle, PlayerLevel_LL_CombatRifle)
	EndIf
	If LL_CombatShotgun
		addWeaponToLL(LL_CombatShotgun, PlayerLevel_LL_CombatShotgun)
	EndIf
	If LL_DoubleBarrelShotgun
		addWeaponToLL(LL_DoubleBarrelShotgun, PlayerLevel_LL_DoubleBarrelShotgun)
	EndIf
	If LL_GatlingLaser
		addWeaponToLL(LL_GatlingLaser, PlayerLevel_LL_GatlingLaser)
	EndIf
	If LL_GaussRifle
		addWeaponToLL(LL_GaussRifle, PlayerLevel_LL_GaussRifle)
	EndIf
	If LL_HandmadeGun
		addWeaponToLL(LL_HandmadeGun, PlayerLevel_LL_HandmadeGun)
	EndIf
	If LL_HuntingRifle
		addWeaponToLL(LL_HuntingRifle, PlayerLevel_LL_HuntingRifle)
	EndIf
	If LL_InstituteLaserGun
		addWeaponToLL(LL_InstituteLaserGun, PlayerLevel_LL_InstituteLaserGun)
	EndIf
	If LL_LaserGun
		addWeaponToLL(LL_LaserGun, PlayerLevel_LL_LaserGun)
	EndIf
	If LL_LaserMusket
		addWeaponToLL(LL_LaserMusket, PlayerLevel_LL_LaserMusket)
	EndIf
	If LL_Minigun
		addWeaponToLL(LL_Minigun, PlayerLevel_LL_Minigun)
	EndIf
	If LL_PipeBoltAction
		addWeaponToLL(LL_PipeBoltAction, PlayerLevel_LL_PipeBoltAction)
	EndIf
	If LL_PipeGun
		addWeaponToLL(LL_PipeGun, PlayerLevel_LL_PipeGun)
	EndIf
	If LL_PipeRevolver
		addWeaponToLL(LL_PipeRevolver, PlayerLevel_LL_PipeRevolver)
	EndIf
	If LL_PlasmaGun
		addWeaponToLL(LL_PlasmaGun, PlayerLevel_LL_PlasmaGun)
	EndIf
	If LL_SubmachineGun
		addWeaponToLL(LL_SubmachineGun, PlayerLevel_LL_SubmachineGun)
	EndIf
	; far harbor lists
	If DLC03_LLI_Trapper_Weapons_Coast
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Coast, PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast)
	EndIf
	If DLC03_LLI_Trapper_Weapons_Coast_Boss
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Coast_Boss, PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast_Boss)
	EndIf
	If DLC03_LLI_Trapper_Weapons_Coast_Rifle
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Coast_Rifle, PlayerLevel_DLC03_LLI_Trapper_Weapons_Coast_Rifle)
	EndIf
	If DLC03_LLI_Trapper_Weapons_Woods
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Woods, PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods)
	EndIf
	If DLC03_LLI_Trapper_Weapons_Woods_Boss
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Woods_Boss, PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods_Boss)
	EndIf
	If DLC03_LLI_Trapper_Weapons_Woods_Rifle
		addWeaponToLL(DLC03_LLI_Trapper_Weapons_Woods_Rifle, PlayerLevel_DLC03_LLI_Trapper_Weapons_Woods_Rifle)
	EndIf
	If DLC03_LL_HarpoonGun
		addWeaponToLL(DLC03_LL_HarpoonGun, PlayerLevel_DLC03_LL_HarpoonGun)
	EndIf
	If DLC03_LL_LeverGun
		addWeaponToLL(DLC03_LL_LeverGun, PlayerLevel_DLC03_LL_LeverGun)
	EndIf
	; nuka world lists
	If DLC04_LLI_RaiderDisciples_Weapons_Ranged
		addWeaponToLL(DLC04_LLI_RaiderDisciples_Weapons_Ranged, PlayerLevel_DLC04_LLI_RaiderDisciples_Weapons_Ranged)
	EndIf
	If DLC04_LLI_RaiderOperators_Weapons_Ranged
		addWeaponToLL(DLC04_LLI_RaiderOperators_Weapons_Ranged, PlayerLevel_DLC04_LLI_RaiderOperators_Weapons_Ranged)
	EndIf
	If DLC04_LLI_RaiderPack_Weapons_Ranged
		addWeaponToLL(DLC04_LLI_RaiderPack_Weapons_Ranged, PlayerLevel_DLC04_LLI_RaiderPack_Weapons_Ranged)
	EndIf
	If DLC04_LL_Weapons_Guns_Long_Nukacade
		addWeaponToLL(DLC04_LL_Weapons_Guns_Long_Nukacade, PlayerLevel_DLC04_LL_Weapons_Guns_Long_Nukacade)
	EndIf
	If DLC04_LL_Weapons_Guns_Short_Nukacade
		addWeaponToLL(DLC04_LL_Weapons_Guns_Short_Nukacade, PlayerLevel_DLC04_LL_Weapons_Guns_Short_Nukacade)
	EndIf
	If DLC04_LL_HandMadeGun
		addWeaponToLL(DLC04_LL_HandMadeGun, PlayerLevel_DLC04_LL_HandMadeGun)
	EndIf
	If DLC04_LL_Revolver
		addWeaponToLL(DLC04_LL_Revolver, PlayerLevel_DLC04_LL_Revolver)
	EndIf
	; automatron lists
	If DLC01LLI_BotRaider_Weapons
		addWeaponToLL(DLC01LLI_BotRaider_Weapons, PlayerLevel_DLC01LLI_BotRaider_Weapons)
	EndIf
	; custom lists
	If Custom_LL_1
		addWeaponToLL(Custom_LL_1, PlayerLevel_Custom_LL_1)
	EndIf
	If Custom_LL_2
		addWeaponToLL(Custom_LL_2, PlayerLevel_Custom_LL_2)
	EndIf
	If Custom_LL_3
		addWeaponToLL(Custom_LL_3, PlayerLevel_Custom_LL_3)
	EndIf
	If Custom_LL_4
		addWeaponToLL(Custom_LL_4, PlayerLevel_Custom_LL_4)
	EndIf
	If Custom_LL_5
		addWeaponToLL(Custom_LL_5, PlayerLevel_Custom_LL_5)
	EndIf
	; notification once injection is complete
	If WeaponName
		Debug.Notification("Leveled list injection complete: " + WeaponName)
	EndIf
EndEvent


