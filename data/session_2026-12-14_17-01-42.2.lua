-- PD3Achievements collected game data (format: game/collect.lua).
-- One game session. Send every session_*.lua file.
return {
  events = {
    ["damage.dealt"] = {
      fields = {
        damage = {n = 413, types = {number = true}, values = {"65.0", "68.0", "81.599998474121", "70.0", "84.0", "56.722236633301"}},
        headshot = {n = 413, types = {boolean = true}, values = {"false", "true"}},
        radial = {n = 413, types = {boolean = true}, values = {"false", "true"}},
        victim = {n = 413, types = {string = true}, values = {"CH_Sniper_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_Sniper_C_2147466262", "CH_Sniper_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_Sniper_C_2147466255", "CH_SWAT_SHIELD_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_SHIELD_C_2147466284", "CH_SWAT_Shotgun_HEAVY_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_Shotgun_HEAVY_C_2147466295", "CH_SWAT_Shotgun_HEAVY_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_Shotgun_HEAVY_C_2147465961", "CH_SWAT_SMG_HEAVY_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_SMG_HEAVY_C_2147466018"}},
      },
      heists = {
        party_powder = 413,
      },
      n = 413,
    },
    ["enemy.killed"] = {
      fields = {
        enemyType = {n = 46, types = {string = true}, values = {"sniper", "shield", "swat", "grenadier", "dozer", "taser"}},
        explosive = {n = 46, types = {boolean = true}, values = {"false"}},
        headshot = {n = 46, types = {boolean = true}, values = {"false", "true"}},
        heist = {n = 46, types = {string = true}, values = {"party_powder"}},
        loud = {n = 46, types = {boolean = true}, values = {"false"}},
        overkill = {n = 46, types = {boolean = true}, values = {"false"}},
        time = {n = 46, types = {number = true}, values = {"2000.1364437006", "2000.6998830214", "2005.2552030347", "2015.7010714151", "2017.9954840876", "2019.0120319799"}},
        weaponCat = {n = 46, types = {string = true}, values = {"ar", "pistol"}},
        weaponClass = {n = 46, types = {string = true}, values = {"AssaultRifle_NWB9", "Pistol_Stryk7"}},
      },
      heists = {
        party_powder = 46,
      },
      n = 46,
    },
    ["heist.completed"] = {
      fields = {
        bags = {n = 2, types = {number = true}, values = {"0"}},
        bagsCarried = {n = 2, types = {number = true}, values = {"0"}},
        civKills = {n = 2, types = {number = true}, values = {"0"}},
        civiliansAlive = {n = 2, types = {boolean = true}, values = {"true"}},
        difficulty = {n = 2, types = {string = true}, values = {"veryhard"}},
        downs = {n = 2, types = {number = true}, values = {"2", "0"}},
        duration = {n = 2, types = {number = true}, values = {"1751.0"}},
        explosiveUsed = {n = 2, types = {boolean = true}, values = {"true", "false"}},
        heist = {n = 2, types = {string = true}, values = {"party_powder"}},
        kills = {n = 2, types = {number = true}, values = {"46", "0"}},
        maxBagCarry = {n = 2, types = {number = true}, values = {"0"}},
        overkillUsed = {n = 2, types = {boolean = true}, values = {"false"}},
        solo = {n = 2, types = {boolean = true}, values = {"false"}},
        stealth = {n = 2, types = {boolean = true}, values = {"true"}},
        teamShots = {n = 2, types = {number = true}, values = {"1033", "0"}},
        trades = {n = 2, types = {number = true}, values = {"0"}},
        weaponCats = {n = 2, types = {string = true}, values = {"ar,pistol", ""}},
      },
      heists = {
        party_powder = 2,
      },
      n = 2,
    },
    ["interaction.completed"] = {
      fields = {
        class = {n = 6, types = {string = true}, values = {"SBZInteractableComponent", "SBZConsumableInteractableComponent", "SBZPlayerInteractableComponent"}},
        heist = {n = 6, types = {string = true}, values = {"party_powder"}},
        kind = {n = 6, types = {string = true}, values = {"other"}},
      },
      heists = {
        party_powder = 6,
      },
      n = 6,
    },
    ["player.downed"] = {
      fields = {},
      heists = {
        party_powder = 2,
      },
      n = 2,
    },
    ["player.revived"] = {
      fields = {},
      heists = {
        party_powder = 2,
      },
      n = 2,
    },
  },
  functions = {
    ["/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "ReviveEventData", type = "Struct<SBZReviveEvent>"},
      },
      samples = {
        {args = {ReviveEventData = "ScriptStruct SBZReviveEvent", self = "WBP_UI_Widget_ActionNotification_C Widget_ActionNotification"}, heist = "party_powder", t = 134},
        {args = {ReviveEventData = "ScriptStruct SBZReviveEvent", self = "WBP_UI_Widget_ActionNotification_C Widget_ActionNotification"}, heist = "party_powder", t = 181},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:OnRep_AssaultPhaseEndTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldEndTime", type = "Float"},
      },
      samples = {
        {args = {OldEndTime = "-1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:OnRep_AssaultTimerCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:OnRep_CurrentHeistState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldHeistState", type = "Enum<EPD3HeistState>"},
      },
      samples = {
        {args = {OldHeistState = "0", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:OnRep_NrHostagesDemand"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldDemand", type = "Byte"},
      },
      samples = {
        {args = {OldDemand = "0", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 103,
      },
      last = "2026-12-14",
      n = 103,
      params = {
        {name = "EvadeType", type = "Enum<ESBZEvadeType>"},
        {name = "Montage", type = "Object"},
      },
      samples = {
        {args = {EvadeType = "2", Montage = "AnimMontage AM_SWT_Cbt_RiPG_Std_Evade_L_Slow_TP_03", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466310"}, heist = "party_powder", t = 4},
        {args = {EvadeType = "3", Montage = "AnimMontage AM_SWT_Cbt_RiPG_Std_Evade_L_Fast_TP_01", self = "CH_SWAT_Shotgun_HEAVY_C CH_SWAT_Shotgun_HEAVY_C_2147465964"}, heist = "party_powder", t = 21},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "LifeActionSlot", type = "Object"},
      },
      samples = {
        {args = {LifeActionSlot = "SBZLifeActionSlot SBZLifeActionSlot", self = "CH_Cloaker_C CH_Cloaker_C_2147462616"}, heist = "party_powder", t = 24},
        {args = {LifeActionSlot = "userdata", self = "CH_Cloaker_C CH_Cloaker_C_2147462616"}, heist = "party_powder", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 134,
      },
      last = "2026-12-14",
      n = 134,
      params = {},
      samples = {
        {args = {self = "CH_Dozer_C CH_Dozer_C_2147466431"}, heist = "party_powder", t = 0},
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 129,
      },
      last = "2026-12-14",
      n = 129,
      params = {},
      samples = {
        {args = {self = "CH_Dozer_C CH_Dozer_C_2147466431"}, heist = "party_powder", t = 0},
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_HostageState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldHostageState", type = "Byte"},
      },
      samples = {
        {args = {OldHostageState = "0", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147465623"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_IsSurrendered"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147465623"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 53,
      },
      last = "2026-12-14",
      n = 53,
      params = {},
      samples = {
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466255"}, heist = "party_powder", t = 1},
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466262"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_Character"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldCharacter", type = "Object"},
      },
      samples = {
        {args = {OldCharacter = "userdata", self = "SBZAICrewState SBZAICrewState_2147465869"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_CharacterClass"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZAICrewState SBZAICrewState_2147465869"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_IsMaskOn"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZAICrewState SBZAICrewState_2147465869"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461530"}, heist = "party_powder", t = 78},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461530"}, heist = "party_powder", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461530"}, heist = "party_powder", t = 60},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147457939"}, heist = "party_powder", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDrone:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147458625"}, heist = "party_powder", t = 195},
        {args = {self = "BP_Moon_Tactical_C BP_Moon_Tactical_C_2147458347"}, heist = "party_powder", t = 206},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDrone:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "NewTarget", type = "Object"},
      },
      samples = {
        {args = {NewTarget = "CH_Hoxton_C CH_Hoxton_C_2147466250", self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147458625"}, heist = "party_powder", t = 186},
        {args = {NewTarget = "CH_Fool_C CH_Fool_C_2147461710", self = "BP_Moon_Tactical_C BP_Moon_Tactical_C_2147458562"}, heist = "party_powder", t = 188},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "AITaserBattery_C AITaserBattery"}, heist = "party_powder", t = 1},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZAIGrenadeBelt SBZAIGrenadeBelt"}, heist = "party_powder", t = 156},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {},
      samples = {
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "party_powder", t = 42},
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "party_powder", t = 70},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 19,
      },
      last = "2026-12-14",
      n = 19,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "132", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "party_powder", t = 9},
        {args = {NewCurrentValue = "100", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "party_powder", t = 42},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAITowerSpecialComponent:Multicast_RetractShield"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZAITowerSpecialComponent SBZAITowerSpecial"}, heist = "party_powder", t = 85},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAITowerSpecialComponent:OnRep_RefractorShield"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldRefractorShield", type = "Object"},
      },
      samples = {
        {args = {OldRefractorShield = "userdata", self = "SBZAITowerSpecialComponent SBZAITowerSpecial"}, heist = "party_powder", t = 84},
        {args = {OldRefractorShield = "userdata", self = "SBZAITowerSpecialComponent SBZAITowerSpecial"}, heist = "party_powder", t = 183},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "AITaserBattery_C AITaserBattery"}, heist = "party_powder", t = 1},
        {args = {self = "SBZAIGrenadeBelt SBZAIGrenadeBelt"}, heist = "party_powder", t = 156},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 1},
        {args = {NewCurrentValue = "202", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_EnterVolumeDamage"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NetID", type = "UInt64"},
      },
      samples = {
        {args = {NetID = "24004", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 134},
        {args = {NetID = "24128", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 153},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ExitVolumeDamage"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NetID", type = "UInt64"},
      },
      samples = {
        {args = {NetID = "24004", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 135},
        {args = {NetID = "24128", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 153},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2388,
      },
      last = "2026-12-14",
      n = 2388,
      params = {
        {name = "TargetData", type = "Struct<SBZProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "party_powder", t = 0},
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "party_powder", t = 0},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZBagItem:OnRep_BagId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465843"}, heist = "party_powder", t = 1},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465810"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "BagId", type = "Int"},
        {name = "Actor", type = "Object"},
      },
      samples = {
        {args = {Actor = "userdata", BagId = "61", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 60},
        {args = {Actor = "userdata", BagId = "61", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "BagId", type = "Int"},
        {name = "BagType", type = "Object"},
      },
      samples = {
        {args = {BagId = "61", BagType = "SBZBagType DA_OverkillWeaponBagType", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 60},
        {args = {BagId = "62", BagType = "SBZBagType DA_OverkillWeaponBagType", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "7", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "44", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 216},
        {args = {BagId = "53", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:OnRep_Bags"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "OldBags", type = "Array"},
      },
      samples = {
        {args = {OldBags = "userdata", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 0},
        {args = {OldBags = "userdata", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2182,
      },
      last = "2026-12-14",
      n = 2182,
      params = {
        {name = "DamagedActor", type = "Object"},
        {name = "Damage", type = "Float"},
        {name = "InstigatedBy", type = "Object"},
        {name = "HitLocation", type = "Struct<Vector>"},
        {name = "HitComponent", type = "Object"},
        {name = "BoneName", type = "Name"},
        {name = "ShotFromDirection", type = "Struct<Vector>"},
        {name = "DamageType", type = "Object"},
        {name = "DamageCauser", type = "Object"},
      },
      samples = {
        {args = {BoneName = "str \"Spine2\"", Damage = "4", DamageCauser = "BP_RangedWeapon_SMG_Heavy_AI_C BP_RangedWeapon_SMG_Heavy_AI_C_2147466365", DamageType = "SBZBulletDamageType Default__SBZBulletDamageType", DamagedActor = "CH_CrewAI_Chains_C CH_CrewAI_Chains_C_2147466321", HitComponent = "SBZModularCharacterComponent CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "userdata", ShotFromDirection = "ScriptStruct Vector", self = "CH_CrewAI_Chains_C CH_CrewAI_Chains_C_2147466321"}, heist = "party_powder", t = 0},
        {args = {BoneName = "str \"Spine1\"", Damage = "6.000", DamageCauser = "BP_RangedWeapon_AR_AI_Heavy_C BP_RangedWeapon_AR_AI_Heavy_C_2147466386", DamageType = "SBZBulletDamageType Default__SBZBulletDamageType", DamagedActor = "CH_CrewAI_Chains_C CH_CrewAI_Chains_C_2147466321", HitComponent = "SBZModularCharacterComponent CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "userdata", ShotFromDirection = "ScriptStruct Vector", self = "CH_CrewAI_Chains_C CH_CrewAI_Chains_C_2147466321"}, heist = "party_powder", t = 1},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 30,
      },
      last = "2026-12-14",
      n = 30,
      params = {
        {name = "DamagedActor", type = "Object"},
        {name = "Damage", type = "Float"},
        {name = "InstigatedBy", type = "Object"},
        {name = "HitInfos", type = "Array"},
        {name = "Params", type = "Struct<RadialDamageParams>"},
        {name = "Origin", type = "Struct<Vector>"},
        {name = "DamageType", type = "Object"},
        {name = "DamageCauser", type = "Object"},
      },
      samples = {
        {args = {Damage = "24.895", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462440", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_Chains_C CH_Chains_C_2147465521", HitInfos = "userdata", InstigatedBy = "userdata", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 33},
        {args = {Damage = "56.722", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462103", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466370", HitInfos = "userdata", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147466760", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466370"}, heist = "party_powder", t = 43},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "bIsHeavy", type = "Bool"},
        {name = "InAnimationIndex", type = "Int"},
      },
      samples = {
        {args = {InAnimationIndex = "3", bIsHeavy = "true", self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 8},
        {args = {InAnimationIndex = "0", bIsHeavy = "true", self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 14},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 14},
        {args = {self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 26,
      },
      last = "2026-12-14",
      n = 26,
      params = {},
      samples = {
        {args = {self = "CH_Grenadier_C CH_Grenadier_C_2147466289"}, heist = "party_powder", t = 31},
        {args = {self = "CH_Cloaker_C CH_Cloaker_C_2147462616"}, heist = "party_powder", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 26,
      },
      last = "2026-12-14",
      n = 26,
      params = {},
      samples = {
        {args = {self = "CH_Grenadier_C CH_Grenadier_C_2147466289"}, heist = "party_powder", t = 30},
        {args = {self = "CH_Cloaker_C CH_Cloaker_C_2147462616"}, heist = "party_powder", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 102,
      },
      last = "2026-12-14",
      n = 102,
      params = {},
      samples = {
        {args = {self = "CH_Taser_C CH_Taser_C_2147466279"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466255"}, heist = "party_powder", t = 5},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewPlaceableIndex", type = "Int"},
      },
      samples = {
        {args = {NewPlaceableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 0},
        {args = {NewPlaceableIndex = "0", self = "CH_Fool_C CH_Fool_C_2147461710"}, heist = "party_powder", t = 53},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 92,
      },
      last = "2026-12-14",
      n = 92,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466021"}, heist = "party_powder", t = 1},
        {args = {NewThrowableIndex = "0", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466018"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "bIsMarked", type = "Bool"},
      },
      samples = {
        {args = {bIsMarked = "true", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 24},
        {args = {bIsMarked = "false", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 24},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetStance"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "NewStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {NewStance = "4", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 1},
        {args = {NewStance = "4", self = "CH_Fool_C CH_Fool_C_2147461710"}, heist = "party_powder", t = 53},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentPlaceableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldPlaceableIndex", type = "Int"},
      },
      samples = {
        {args = {OldPlaceableIndex = "-1", self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 0},
        {args = {OldPlaceableIndex = "-1", self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "OldThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {OldThrowableIndex = "-1", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
        {args = {OldThrowableIndex = "-1", self = "CH_SWAT_Shotgun_HEAVY_C CH_SWAT_Shotgun_HEAVY_C_2147466406"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_EquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 27,
      },
      last = "2026-12-14",
      n = 27,
      params = {},
      samples = {
        {args = {self = "CH_Dozer_C CH_Dozer_C_2147466431"}, heist = "party_powder", t = 0},
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_ReplicatedEquippableState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466370"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 138,
      },
      last = "2026-12-14",
      n = 138,
      params = {},
      samples = {
        {args = {self = "CH_Dozer_C CH_Dozer_C_2147466431"}, heist = "party_powder", t = 0},
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Stance"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 136,
      },
      last = "2026-12-14",
      n = 136,
      params = {
        {name = "InStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {InStance = "0", self = "CH_Dozer_C CH_Dozer_C_2147466431"}, heist = "party_powder", t = 0},
        {args = {InStance = "0", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCookingStation:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_MethCookingStation_C BP_MethCookingStation_3"}, heist = "party_powder", t = 8},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 19,
      },
      last = "2026-12-14",
      n = 19,
      params = {
        {name = "OldValue", type = "Bool"},
      },
      samples = {
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_Computers3"}, heist = "party_powder", t = 1},
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_Cameras1"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 41,
      },
      last = "2026-12-14",
      n = 41,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465865"}, heist = "party_powder", t = 1},
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465859"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasGrenade:Multicast_ReplicateExplosionLocation"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Location", type = "Struct<Vector_NetQuantize>"},
      },
      samples = {
        {args = {Location = "ScriptStruct Vector_NetQuantize", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147460476"}, heist = "party_powder", t = 110},
        {args = {Location = "ScriptStruct Vector_NetQuantize", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147460005"}, heist = "party_powder", t = 131},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasVolumeComponent:Multicast_Init"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "party_powder", t = 111},
        {args = {self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "party_powder", t = 131},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasVolumeComponent:Multicast_SetRadius"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Radius", type = "Float"},
      },
      samples = {
        {args = {Radius = "300", self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "party_powder", t = 111},
        {args = {Radius = "300", self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "party_powder", t = 131},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {
        {name = "OldState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {OldState = "5", self = "BP_container_Double_doors_C BP_container_Double_doors5"}, heist = "party_powder", t = 1},
        {args = {OldState = "5", self = "BP_container_Double_doors_C BP_container_Double_doors_2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "bInIsExplodedOnEnemy", type = "Bool"},
        {name = "InLocation", type = "Struct<Vector_NetQuantize>"},
      },
      samples = {
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "true", self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147462472"}, heist = "party_powder", t = 174},
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "true", self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147459054"}, heist = "party_powder", t = 174},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 22,
      },
      last = "2026-12-14",
      n = 22,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462440"}, heist = "party_powder", t = 33},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147462402"}, heist = "party_powder", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZHackableActor:OnRep_ReplicatedData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldData", type = "Struct<SBZHackableActorReplicatedData>"},
      },
      samples = {
        {args = {OldData = "ScriptStruct SBZHackableActorReplicatedData", self = "BP_GenericHackableComputer_C ComputerOffice4"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 107,
      },
      last = "2026-12-14",
      n = 107,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "false", self = "SBZAICharacterInteractableComponent SBZInteractableComponent"}, heist = "party_powder", t = 0},
        {args = {bEnabled = "false", self = "SBZAICharacterInteractableComponent SBZInteractableComponent"}, heist = "party_powder", t = 5},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 112,
      },
      last = "2026-12-14",
      n = 112,
      params = {
        {name = "bOldInteractionEnabled", type = "Bool"},
      },
      samples = {
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent SBZInteractableComponent"}, heist = "party_powder", t = 1},
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent SBZInteractableComponent"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "Id", type = "Int"},
      },
      samples = {
        {args = {Id = "4", Interaction = "SBZPlayerInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 181},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "Interaction", type = "Object"},
      },
      samples = {
        {args = {Interaction = "SBZInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 76},
        {args = {Interaction = "SBZInteractableComponent SBZInteractable", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 81},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "bIsInstant", type = "Bool"},
      },
      samples = {
        {args = {Interaction = "SBZInteractableComponent SBZInteractableComponent", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 32},
        {args = {Interaction = "SBZInteractableComponent SBZInteractableComponent", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 32},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "InModeIndex", type = "Int8"},
      },
      samples = {
        {args = {InModeIndex = "0", Interaction = "SBZInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 31},
        {args = {InModeIndex = "0", Interaction = "SBZInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 61},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {},
      samples = {
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 32},
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "party_powder", t = 62},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZKeypadBase:OnRep_GuessedCode"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_Keypad_C BP_Keypad_2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZKeypadBase:OnRep_IsInteractable"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_Keypad_C BP_Keypad_2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerManager:OnRep_ReplicatedMarkers"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZMarkerManager SBZMarkerManager"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZPlayerMeleeComponent SBZMeleeComponent"}, heist = "party_powder", t = 23},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZMeleeComponent SBZMeleeComponent"}, heist = "party_powder", t = 68},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMeleeComponent:Multicast_SetRemoveStaggeredTagNetIDArray"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InRemoveStaggeredTagNetIDArray", type = "Array"},
      },
      samples = {
        {args = {InRemoveStaggeredTagNetIDArray = "userdata", self = "SBZMeleeComponent SBZMeleeComponent"}, heist = "party_powder", t = 135},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMiniGameActor:OnRep_IsUnlocked"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 25,
      },
      last = "2026-12-14",
      n = 25,
      params = {},
      samples = {
        {args = {self = "BP_Locker_02_C BP_Locker_21"}, heist = "party_powder", t = 1},
        {args = {self = "BP_Locker_02_C BP_Locker_18"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "RequestData", type = "Struct<SBZEndMissionRequestData>"},
      },
      samples = {
        {args = {RequestData = "ScriptStruct SBZEndMissionRequestData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
      },
      samples = {
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 218},
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 218},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 191,
      },
      last = "2026-12-14",
      n = 191,
      params = {
        {name = "NewDrama", type = "Float"},
        {name = "RequestedDrama", type = "Float"},
      },
      samples = {
        {args = {NewDrama = "0.049", RequestedDrama = "0.049", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
        {args = {NewDrama = "0.063", RequestedDrama = "0.063", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 5},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewTime", type = "Int"},
      },
      samples = {
        {args = {NewTime = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 211},
        {args = {NewTime = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {
        {name = "InPlayersInVolume", type = "Byte"},
        {name = "InTotal", type = "Byte"},
      },
      samples = {
        {args = {InPlayersInVolume = "1", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 147},
        {args = {InPlayersInVolume = "0", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 150},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
        {name = "InHumanShieldInstigatorAmount", type = "Int"},
      },
      samples = {
        {args = {InHumanShieldInstigatorAmount = "0", InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_Difficulty"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_Drama"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_DramaActivationData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_EscapeTimeLeft"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_IsIntroSequenceSkipped"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_PlayersRequiredInEscapeVolume"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_ReplicatedSharedKeyItemTagCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock6"}, heist = "party_powder", t = 1},
        {args = {self = "BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock5"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:OnRep_Progress"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {},
      samples = {
        {args = {self = "SBZObjective SBZObjective_SecureAllOpt17"}, heist = "party_powder", t = 1},
        {args = {self = "SBZObjective SBZObjective_SecureAllOpt19"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 21,
      },
      last = "2026-12-14",
      n = 21,
      params = {},
      samples = {
        {args = {self = "SBZObjective SBZObjective_SecureAllOpt17"}, heist = "party_powder", t = 1},
        {args = {self = "SBZObjective SBZObjective_IncomingThermite"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147465681"}, heist = "party_powder", t = 1},
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147465681"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 22,
      },
      last = "2026-12-14",
      n = 22,
      params = {
        {name = "NewActiveReplicated", type = "Object"},
      },
      samples = {
        {args = {NewActiveReplicated = "SBZOutlineAsset DA_MarkedEnemy", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "party_powder", t = 53},
        {args = {NewActiveReplicated = "userdata", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "party_powder", t = 53},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetIncomingDamageMultiplier"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 17,
      },
      last = "2026-12-14",
      n = 17,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "2.100", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "party_powder", t = 149},
        {args = {NewCurrentValue = "2.100", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "party_powder", t = 149},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_ArmorDamageReduction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Health"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OverHeal"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewScreenState", type = "Enum<ESBZPhoneScreenState>"},
      },
      samples = {
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147465489"}, heist = "party_powder", t = 60},
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147465489"}, heist = "party_powder", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "InTargetLocation", type = "Struct<Vector>"},
        {name = "InTargetRotation", type = "Struct<Rotator>"},
      },
      samples = {
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147461961"}, heist = "party_powder", t = 45},
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147460835"}, heist = "party_powder", t = 86},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewCharges", type = "Float"},
      },
      samples = {
        {args = {NewCharges = "1", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147465390"}, heist = "party_powder", t = 32},
        {args = {NewCharges = "2", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147463333"}, heist = "party_powder", t = 193},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "NewPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {NewPlaceableChargeState = "2", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147461961"}, heist = "party_powder", t = 45},
        {args = {NewPlaceableChargeState = "3", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147461961"}, heist = "party_powder", t = 45},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 33,
      },
      last = "2026-12-14",
      n = 33,
      params = {
        {name = "OldCharges", type = "Float"},
      },
      samples = {
        {args = {OldCharges = "0", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147465390"}, heist = "party_powder", t = 0},
        {args = {OldCharges = "0", self = "BP_DroneDelivery_AmmoBag_C BP_DroneDelivery_AmmoBag_C_2147465385"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {
        {name = "OldPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {OldPlaceableChargeState = "0", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147465390"}, heist = "party_powder", t = 0},
        {args = {OldPlaceableChargeState = "0", self = "BP_DroneDelivery_AmmoBag_C BP_DroneDelivery_AmmoBag_C_2147465385"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465843"}, heist = "party_powder", t = 1},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465810"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ResetSpeedBuffTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 24},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 70},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetRepairArmorInteractionImmuneTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "ImmuneTime", type = "Float"},
      },
      samples = {
        {args = {ImmuneTime = "2093.798", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 95},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ThePunchActivated"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "bInHeavy", type = "Bool"},
      },
      samples = {
        {args = {bInHeavy = "true", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 8},
        {args = {bInHeavy = "true", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 14},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ThePunchDeactivated"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "bInHeavy", type = "Bool"},
      },
      samples = {
        {args = {bInHeavy = "true", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 14},
        {args = {bInHeavy = "true", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 23},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_AddEquippableAmmoLoadedPickup"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 19,
      },
      last = "2026-12-14",
      n = 19,
      params = {
        {name = "Index", type = "Int"},
        {name = "AddValue", type = "Float"},
      },
      samples = {
        {args = {AddValue = "6.406", Index = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 20},
        {args = {AddValue = "6.797", Index = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 36},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 253,
      },
      last = "2026-12-14",
      n = 253,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "130.320", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 1},
        {args = {NewCurrentValue = "130.995", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 22},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 94},
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 95},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 121},
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 121},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 135,
      },
      last = "2026-12-14",
      n = 135,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "100", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {NewCurrentValue = "35.500", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 5},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 117,
      },
      last = "2026-12-14",
      n = 117,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "4", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 1},
        {args = {NewCurrentValue = "3", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 7},
        {args = {NewCurrentValue = "-1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_ArmorTrauma"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldArmorTrauma", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldArmorTrauma = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldArmorTrauma = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_ConsumableCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldConsumableCount", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldConsumableCount = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldConsumableCount = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_DownedCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldDownedCount", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldDownedCount = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldDownedCount = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_HealthTrauma"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldArmorTrauma", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldArmorTrauma = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldArmorTrauma = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_OutgoingArmorPenetration"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_OverskillProgression"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_PrimaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldData", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldData = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldData = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_SecondaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldData", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldData = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldData = "ScriptStruct GameplayAttributeData", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bWasCompleted", type = "Bool"},
      },
      samples = {
        {args = {bWasCompleted = "true", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 61},
        {args = {bWasCompleted = "true", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 213},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_PauseDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 132},
        {args = {self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 179},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_ResumeDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InDefeatTime", type = "Float"},
      },
      samples = {
        {args = {InDefeatTime = "2118.347", self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 134},
        {args = {InDefeatTime = "2172.938", self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 181},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "EndTime", type = "Float"},
      },
      samples = {
        {args = {EndTime = "2129.756", self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 132},
        {args = {EndTime = "2176.685", self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 179},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_SetDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "InDefeatTime", type = "Float"},
      },
      samples = {
        {args = {InDefeatTime = "2048.233", self = "CH_Fool_C CH_Fool_C_2147461710"}, heist = "party_powder", t = 53},
        {args = {InDefeatTime = "2116.351", self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:OnRep_DefeatTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_ChallengeCompleted"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "ChallengeNotifPayload", type = "Struct<SBZInternalChallengeNotifPayload>"},
      },
      samples = {
        {args = {ChallengeNotifPayload = "ScriptStruct SBZInternalChallengeNotifPayload", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 217},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatistics"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "UserID", type = "Str"},
        {name = "UniqueNetId", type = "Struct<UniqueNetIdRepl>"},
        {name = "LocalFirstPartyPlatform", type = "Enum<ESBZFirstPartyPlatform>"},
        {name = "StatItemIncArray", type = "Array"},
        {name = "bSendImmediately", type = "Bool"},
        {name = "bIsBatcherAllowed", type = "Bool"},
      },
      samples = {
        {args = {LocalFirstPartyPlatform = "2", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 39},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "UserID", type = "Str"},
        {name = "UniqueNetId", type = "Struct<UniqueNetIdRepl>"},
        {name = "LocalFirstPartyPlatform", type = "Enum<ESBZFirstPartyPlatform>"},
        {name = "StatItemIncArray", type = "Array"},
        {name = "bSendImmediately", type = "Bool"},
        {name = "bIsBatcherAllowed", type = "Bool"},
      },
      samples = {
        {args = {LocalFirstPartyPlatform = "2", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 44},
        {args = {LocalFirstPartyPlatform = "2", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 45},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 60,
      },
      last = "2026-12-14",
      n = 60,
      params = {
        {name = "InStatCode", type = "Str"},
        {name = "InIncrement", type = "Float"},
      },
      samples = {
        {args = {InIncrement = "1", InStatCode = "str \"ammo-pickup\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 12},
        {args = {InIncrement = "1", InStatCode = "str \"ammo-pickup\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 16},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_OnConstantFlowReset"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 53,
      },
      last = "2026-12-14",
      n = 53,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 1},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InDisplayName", type = "Str"},
      },
      samples = {
        {args = {InDisplayName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InAccelByteUserName", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "InDefeatState", type = "Enum<EPD3DefeatState>"},
      },
      samples = {
        {args = {InDefeatState = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466024"}, heist = "party_powder", t = 53},
        {args = {InDefeatState = "4", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 284,
      },
      last = "2026-12-14",
      n = 284,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 1},
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InInfamyLevel", type = "Int"},
      },
      samples = {
        {args = {InInfamyLevel = "150", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InPlatform", type = "Enum<ESBZPlatform>"},
      },
      samples = {
        {args = {InPlatform = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InRenownLevel", type = "Int"},
      },
      samples = {
        {args = {InRenownLevel = "349", self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 227,
      },
      last = "2026-12-14",
      n = 227,
      params = {
        {name = "InServerReloadState", type = "Struct<SBZReplicatedReloadState>"},
      },
      samples = {
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 1},
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 33,
      },
      last = "2026-12-14",
      n = 33,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 3},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 33,
      },
      last = "2026-12-14",
      n = 33,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 6},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 10},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {OldAccelByteUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {OldAccelByteUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_ConstantFlowCount"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldCount", type = "UInt16"},
      },
      samples = {
        {args = {OldCount = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_CustodyCharacterClass"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466024"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_DefeatState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldDefeatState", type = "Enum<EPD3DefeatState>"},
      },
      samples = {
        {args = {OldDefeatState = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466024"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldEOSProductUserId", type = "Str"},
      },
      samples = {
        {args = {OldEOSProductUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {OldEOSProductUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_EquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {OldEquipStateAndIndex = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {OldEquipStateAndIndex = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_IsMaskOn"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466232"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_MiniGameState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldMiniGameState", type = "Enum<EPD3MiniGameState>"},
      },
      samples = {
        {args = {OldMiniGameState = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {OldMiniGameState = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_OnKillNetID"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466024"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_PlaceableToolsArray"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466024"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_Platform"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466227"}, heist = "party_powder", t = 0},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147466216"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 69,
      },
      last = "2026-12-14",
      n = 69,
      params = {
        {name = "OldDamagePool", type = "Array"},
      },
      samples = {
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "party_powder", t = 1},
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 49,
      },
      last = "2026-12-14",
      n = 49,
      params = {
        {name = "bOldState", type = "Bool"},
      },
      samples = {
        {args = {bOldState = "true", self = "BUST_BPL_WallLamp_SWITCH_01_C BUST_BPL_WallLampIndustrial_01_PBL3"}, heist = "party_powder", t = 0},
        {args = {bOldState = "false", self = "BP_BUS_SecurityShutter_01_C BP_BUS_SecurityShutter_13"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedIntStateActor:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {
        {name = "OldState", type = "Int"},
      },
      samples = {
        {args = {OldState = "0", self = "BP_Meth_HydrogenChloride_C BP_Meth_HydrogenChloride_2"}, heist = "party_powder", t = 0},
        {args = {OldState = "0", self = "BP_Meth_MuriaticAcid_C BP_Meth_MuriaticAcid6"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSabotagePoint:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_CableGeneratorSabotage_C BP_CableGeneratorSabotage2"}, heist = "party_powder", t = 7},
        {args = {self = "BP_FlipSwitch_SabotagePoint_C BP_FlipSwitch_SabotagePoint_2"}, heist = "party_powder", t = 143},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSecuredBagVisualizeComponent:OnRep_BagTypes"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZSecuredBagVisualizeComponent SBZSecuredBagVisualize"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Actor", type = "Object"},
        {name = "Action", type = "Enum<ESBZShoutActionType>"},
        {name = "Target", type = "Object"},
      },
      samples = {
        {args = {Action = "1", Actor = "CH_Dozer_C CH_Dozer_C_2147466431", Target = "userdata", self = "SBZShoutoutComponent Shoutout"}, heist = "party_powder", t = 39},
        {args = {Action = "4", Actor = "CH_Fool_C CH_Fool_C_2147461710", Target = "userdata", self = "SBZShoutoutComponent Shoutout"}, heist = "party_powder", t = 197},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "party_powder", t = 21},
        {args = {self = "SBZSimplePhysicsCorrector SBZSimplePhysicsCorrector"}, heist = "party_powder", t = 34},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "State", type = "Struct<SBZSimplePhysicsState>"},
      },
      samples = {
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "party_powder", t = 21},
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "party_powder", t = 34},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 56,
      },
      last = "2026-12-14",
      n = 56,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "2310.362", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "party_powder", t = 38},
        {args = {NewCurrentValue = "2174.362", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "party_powder", t = 41},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTankAttributeSet:OnRep_VisorArmor"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 26,
      },
      last = "2026-12-14",
      n = 26,
      params = {
        {name = "ThrowDirection", type = "Struct<Vector_NetQuantizeNormal>"},
      },
      samples = {
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462440"}, heist = "party_powder", t = 31},
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147462402"}, heist = "party_powder", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 109,
      },
      last = "2026-12-14",
      n = 109,
      params = {
        {name = "NewThrowState", type = "Enum<ESBZThrowableState>"},
      },
      samples = {
        {args = {NewThrowState = "2", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462440"}, heist = "party_powder", t = 30},
        {args = {NewThrowState = "3", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147462440"}, heist = "party_powder", t = 30},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 29,
      },
      last = "2026-12-14",
      n = 29,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465865"}, heist = "party_powder", t = 1},
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465859"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147462402"}, heist = "party_powder", t = 33},
        {args = {self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147462279"}, heist = "party_powder", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:Multicast_SetToolState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {NewToolState = "5", self = "BP_TripperLaser_C BP_TripperLaser_C_2147465761"}, heist = "party_powder", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:OnRep_ToolState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {OldToolState = "4", self = "BP_TripperLaser_C BP_TripperLaser_C_2147465793"}, heist = "party_powder", t = 1},
        {args = {OldToolState = "4", self = "BP_TripperLaser_C BP_TripperLaser_C_2147465761"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "InHitActor", type = "Object"},
      },
      samples = {
        {args = {InHitActor = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466411", self = "BP_TripperLaser_C BP_TripperLaser_C_2147465761"}, heist = "party_powder", t = 24},
        {args = {InHitActor = "userdata", self = "BP_TripperLaser_C BP_TripperLaser_C_2147465761"}, heist = "party_powder", t = 24},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_DoorStatesPerType"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_EscapeVan_C BP_EscapeVanLoud1"}, heist = "party_powder", t = 1},
        {args = {self = "BP_EscapeVan_C BP_EscapeVan_Loud2"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {},
      samples = {
        {args = {self = "BP_SwatVan_C BP_SwatVan_C_2147466225"}, heist = "party_powder", t = 0},
        {args = {self = "BP_SwatVan_C BP_SwatVan_C_2147466125"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
  },
  meta = {
    first = "2026-12-14",
    kind = "session",
    last = "2026-12-14",
    saved = "2026-12-14 17:06:36",
    sessions = 1,
    started = "2026-12-14 17:01:42",
    version = 2,
  },
  missions = {
    {
      date = "2026-12-14",
      heist = "party_powder",
      map = "Bust",
      time = "17:02:38",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_Difficulty"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_ReplicatedSharedKeyItemTagCount"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_PlayersRequiredInEscapeVolume"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_EscapeTimeLeft"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_Drama"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_DramaActivationData"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_IsIntroSequenceSkipped"},
        {t = 0, what = "/Script/Starbreeze.PD3HeistGameState:OnRep_CurrentHeistState"},
        {t = 0, what = "/Script/Starbreeze.PD3HeistGameState:OnRep_AssaultPhaseEndTime"},
        {t = 0, what = "/Script/Starbreeze.PD3HeistGameState:OnRep_AssaultTimerCount"},
        {t = 0, what = "/Script/Starbreeze.PD3HeistGameState:OnRep_NrHostagesDemand"},
        {t = 0, what = "/Script/Starbreeze.SBZBagManager:OnRep_Bags"},
        {t = 0, what = "/Script/Starbreeze.SBZMarkerManager:OnRep_ReplicatedMarkers"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Stance"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_EquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"},
        {t = 0, what = "/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"},
        {t = 0, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"},
        {t = 0, what = "/Script/Starbreeze.SBZTankAttributeSet:OnRep_VisorArmor"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_ReplicatedEquippableState"},
        {t = 0, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"},
        {t = 0, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Health"},
        {t = 0, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentPlaceableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerCharacter:OnRep_DefeatTime"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_IsMaskOn"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_OverskillProgression"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_Platform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_EquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_OnKillNetID"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_MiniGameState"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_ConstantFlowCount"},
        {t = 0, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OverHeal"},
        {t = 0, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_ArmorDamageReduction"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_PrimaryEquippableAmmoLoaded"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_SecondaryEquippableAmmoLoaded"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_DownedCount"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_ArmorTrauma"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_HealthTrauma"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_ConsumableCount"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_OutgoingArmorPenetration"},
        {t = 0, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:OnRep_CustodyCharacterClass"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:OnRep_DefeatState"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:OnRep_PlaceableToolsArray"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"},
        {t = 1, what = "/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"},
        {t = 1, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"},
        {t = 1, what = "/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"},
        {t = 1, what = "/Script/Starbreeze.SBZAICrewState:OnRep_Character"},
        {t = 1, what = "/Script/Starbreeze.SBZAICrewState:OnRep_CharacterClass"},
        {t = 1, what = "/Script/Starbreeze.SBZAICrewState:OnRep_IsMaskOn"},
        {t = 1, what = "/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"},
        {t = 1, what = "/Script/Starbreeze.SBZBagItem:OnRep_BagId"},
        {t = 1, what = "/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"},
        {t = 1, what = "/Script/Starbreeze.SBZObjective:OnRep_State"},
        {t = 1, what = "/Script/Starbreeze.SBZObjective:OnRep_Progress"},
        {t = 1, what = "/Script/Starbreeze.SBZMiniGameActor:OnRep_IsUnlocked"},
        {t = 1, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 1, what = "/Script/Starbreeze.SBZTool:OnRep_ToolState"},
        {t = 1, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_DoorStatesPerType"},
        {t = 1, what = "/Script/Starbreeze.SBZSecuredBagVisualizeComponent:OnRep_BagTypes"},
        {t = 1, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
        {t = 1, what = "/Script/Starbreeze.SBZAICharacter:OnRep_HostageState"},
        {t = 1, what = "/Script/Starbreeze.SBZAICharacter:OnRep_IsSurrendered"},
        {t = 1, what = "/Script/Starbreeze.SBZGate:OnRep_State"},
        {t = 1, what = "/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"},
      },
    },
    {
      date = "2026-12-14",
      heist = "party_powder",
      map = "Bust",
      time = "17:02:39",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"},
        {t = 0, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZReplicatedIntStateActor:OnRep_State"},
        {t = 0, what = "/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"},
        {t = 0, what = "/Script/Starbreeze.SBZGate:OnRep_State"},
        {t = 0, what = "/Script/Starbreeze.SBZKeypadBase:OnRep_GuessedCode"},
        {t = 0, what = "/Script/Starbreeze.SBZKeypadBase:OnRep_IsInteractable"},
        {t = 0, what = "/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"},
        {t = 0, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
        {t = 0, what = "/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"},
        {t = 0, what = "/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"},
        {t = 0, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnKill"},
      },
    },
    {
      date = "2026-12-14",
      heist = "party_powder",
      map = "Bust",
      time = "17:02:40",
      timeline = {
        {t = 1, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 1, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 1, what = "/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZHackableActor:OnRep_ReplicatedData"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetStance"},
        {t = 1, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"},
        {t = 1, what = "/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:Multicast_OnConstantFlowReset"},
        {t = 2, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 2, what = "/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"},
        {t = 3, what = "/Script/Starbreeze.SBZGate:OnRep_State"},
        {t = 3, what = "/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"},
        {t = 3, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"},
        {t = 4, what = "event damage.dealt"},
        {t = 4, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"},
        {t = 5, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"},
        {t = 5, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"},
        {t = 5, what = "/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"},
        {t = 5, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnKill"},
        {t = 5, what = "event enemy.killed"},
        {t = 5, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"},
        {t = 6, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"},
        {t = 6, what = "/Script/Starbreeze.SBZReplicatedIntStateActor:OnRep_State"},
        {t = 7, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"},
        {t = 7, what = "/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"},
        {t = 7, what = "/Script/Starbreeze.SBZSabotagePoint:OnRep_CurrentState"},
        {t = 8, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ThePunchActivated"},
        {t = 8, what = "/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"},
        {t = 8, what = "/Script/Starbreeze.SBZCookingStation:OnRep_CurrentState"},
        {t = 9, what = "/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"},
        {t = 9, what = "/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"},
        {t = 12, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"},
        {t = 14, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ThePunchDeactivated"},
        {t = 14, what = "/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"},
        {t = 20, what = "/Script/Starbreeze.SBZCharacter:OnRep_Stance"},
        {t = 20, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 20, what = "/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"},
        {t = 20, what = "/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"},
        {t = 20, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 20, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_AddEquippableAmmoLoadedPickup"},
        {t = 21, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"},
        {t = 21, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"},
        {t = 22, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"},
        {t = 23, what = "/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"},
        {t = 24, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"},
        {t = 24, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ResetSpeedBuffTime"},
        {t = 24, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"},
        {t = 24, what = "/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"},
        {t = 30, what = "/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"},
        {t = 30, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"},
        {t = 31, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"},
        {t = 31, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"},
        {t = 31, what = "/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"},
        {t = 32, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"},
        {t = 32, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"},
        {t = 32, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"},
        {t = 32, what = "event interaction.completed"},
        {t = 32, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"},
        {t = 33, what = "/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"},
        {t = 33, what = "/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"},
        {t = 33, what = "/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"},
        {t = 37, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"},
        {t = 38, what = "/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"},
        {t = 39, what = "/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"},
        {t = 39, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatistics"},
        {t = 42, what = "/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"},
        {t = 44, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"},
        {t = 45, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"},
        {t = 45, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"},
        {t = 53, what = "/Script/Starbreeze.SBZPlayerCharacter:OnRep_DefeatTime"},
        {t = 53, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_SetDefeatTime"},
        {t = 53, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 53, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"},
        {t = 53, what = "/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"},
        {t = 60, what = "/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"},
        {t = 60, what = "/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"},
        {t = 60, what = "/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"},
        {t = 60, what = "/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"},
        {t = 61, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"},
        {t = 73, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"},
        {t = 73, what = "/Script/Starbreeze.SBZBagItem:OnRep_BagId"},
        {t = 73, what = "/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"},
        {t = 76, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"},
        {t = 78, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"},
        {t = 84, what = "/Script/Starbreeze.SBZAITowerSpecialComponent:OnRep_RefractorShield"},
        {t = 85, what = "/Script/Starbreeze.SBZAITowerSpecialComponent:Multicast_RetractShield"},
        {t = 94, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"},
        {t = 95, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetRepairArmorInteractionImmuneTime"},
        {t = 110, what = "/Script/Starbreeze.SBZGasGrenade:Multicast_ReplicateExplosionLocation"},
        {t = 111, what = "/Script/Starbreeze.SBZGasVolumeComponent:Multicast_SetRadius"},
        {t = 111, what = "/Script/Starbreeze.SBZGasVolumeComponent:Multicast_Init"},
        {t = 121, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount"},
        {t = 121, what = "event player.downed"},
        {t = 132, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted"},
        {t = 132, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_PauseDefeatTime"},
        {t = 134, what = "/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive"},
        {t = 134, what = "event player.revived"},
        {t = 134, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ResumeDefeatTime"},
        {t = 134, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_EnterVolumeDamage"},
        {t = 135, what = "/Script/Starbreeze.SBZMeleeComponent:Multicast_SetRemoveStaggeredTagNetIDArray"},
        {t = 135, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ExitVolumeDamage"},
        {t = 147, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"},
        {t = 149, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetIncomingDamageMultiplier"},
        {t = 156, what = "/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"},
        {t = 156, what = "/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"},
        {t = 174, what = "/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"},
        {t = 181, what = "/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"},
        {t = 186, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Health"},
        {t = 186, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"},
        {t = 186, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OverHeal"},
        {t = 186, what = "/Script/Starbreeze.SBZAIDrone:Multicast_SetCurrentTarget"},
        {t = 195, what = "/Script/Starbreeze.SBZAIDrone:Multicast_OnKill"},
        {t = 211, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"},
        {t = 216, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"},
        {t = 216, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"},
        {t = 216, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"},
        {t = 216, what = "/Script/Starbreeze.SBZTool:Multicast_SetToolState"},
        {t = 216, what = "/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"},
        {t = 217, what = "/Script/Starbreeze.SBZPlayerState:Client_ChallengeCompleted"},
        {t = 218, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"},
        {t = 218, what = "event heist.completed"},
        {t = 218, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
      },
    },
  },
  values = {
    character = {
      CH_Cloaker_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 4,
        type = "cloaker",
      },
      CH_Dozer_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 2,
        type = "dozer",
      },
      CH_Grenadier_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 3,
        type = "grenadier",
      },
      CH_SWAT_AR_HEAVY_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 29,
        type = "swat",
      },
      CH_SWAT_SHIELD_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 19,
        type = "shield",
      },
      CH_SWAT_SMG_HEAVY_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 21,
        type = "swat",
      },
      CH_SWAT_Shotgun_HEAVY_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 13,
        type = "swat",
      },
      CH_Sniper_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 4,
        type = "sniper",
      },
      CH_Taser_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 5,
        type = "taser",
      },
      CH_Tower_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 2,
        type = "tower",
      },
    },
    difficulty = {
      ["2"] = {
        assumed = "veryhard",
        first = "2026-12-14",
        heist = "party_powder",
        n = 2,
      },
    },
    interaction = {
      SBZConsumableInteractableComponent = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "other",
        n = 1,
      },
      SBZInteractableComponent = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "other",
        n = 3,
      },
      SBZPlayerInteractableComponent = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "other",
        n = 2,
      },
    },
    map = {
      Bust = {
        first = "2026-12-14",
        heist = "party_powder",
        n = 2,
      },
    },
    weapon = {
      AssaultRifle_NWB9 = {
        first = "2026-12-14",
        id = "?",
        n = 387,
        overkill = false,
        path = "BP_RangedWeapon_AssaultRifle_NWB9_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.BP_RangedWeapon_AssaultRifle_NWB9_C_2147465381",
      },
      Pistol_Stryk7 = {
        first = "2026-12-14",
        id = "?",
        n = 18,
        overkill = false,
        path = "BP_RangedWeapon_Pistol_Stryk7_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.BP_RangedWeapon_Pistol_Stryk7_C_2147465356",
      },
    },
  },
}
