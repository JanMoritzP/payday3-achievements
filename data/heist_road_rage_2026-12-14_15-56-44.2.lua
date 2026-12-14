-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (road_rage, 2026-12-14 15:56:44).
return {
  events = {
    ["bag.secured"] = {
      fields = {},
      heists = {
        road_rage = 10,
      },
      n = 10,
    },
    ["damage.dealt"] = {
      fields = {
        damage = {n = 1239, types = {number = true}, values = {"43.400001525879", "46.5", "24.200000762939", "26.39999961853", "565.56530761719", "79.654365539551"}},
        headshot = {n = 1239, types = {boolean = true}, values = {"false", "true"}},
        radial = {n = 1239, types = {boolean = true}, values = {"false", "true"}},
        victim = {n = 1239, types = {string = true}, values = {"CH_SWAT_Shotgun_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_Shotgun_C_2147466799", "CH_Sniper_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_Sniper_C_2147466792", "CH_SWAT_SMG_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_SMG_HEAVY_C_2147466570", "CH_SWAT_AR_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_AR_HEAVY_C_2147466580", "CH_SWAT_Shotgun_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_Shotgun_HEAVY_C_2147466559", "CH_SWAT_AR_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_AR_C_2147466648"}},
      },
      heists = {
        road_rage = 1239,
      },
      n = 1239,
    },
    ["enemy.killed"] = {
      fields = {
        enemyType = {n = 69, types = {string = true}, values = {"swat", "taser", "sniper", "cloaker", "shield", "dozer"}},
        explosive = {n = 69, types = {boolean = true}, values = {"false", "true"}},
        headshot = {n = 69, types = {boolean = true}, values = {"true", "false"}},
        heist = {n = 69, types = {string = true}, values = {"road_rage"}},
        loud = {n = 69, types = {boolean = true}, values = {"true"}},
        overkill = {n = 69, types = {boolean = true}, values = {"false"}},
        time = {n = 69, types = {number = true}, values = {"272.44925400987", "291.59764835611", "291.78134899586", "292.67228192464", "301.33260430023", "303.25462900847"}},
        weaponCat = {n = 69, types = {string = true}, values = {"revolver", "explosive", "shotgun"}},
        weaponClass = {n = 57, types = {string = true}, values = {"Revolver_Justicar", "Shotgun_M7P"}},
      },
      heists = {
        road_rage = 69,
      },
      n = 69,
    },
    ["heist.completed"] = {
      fields = {
        bags = {n = 1, types = {number = true}, values = {"10"}},
        bagsCarried = {n = 1, types = {number = true}, values = {"0"}},
        civKills = {n = 1, types = {number = true}, values = {"0"}},
        civiliansAlive = {n = 1, types = {boolean = true}, values = {"false"}},
        difficulty = {n = 1, types = {string = true}, values = {"veryhard"}},
        downs = {n = 1, types = {number = true}, values = {"0"}},
        duration = {n = 1, types = {number = true}, values = {"416.0"}},
        explosiveUsed = {n = 1, types = {boolean = true}, values = {"true"}},
        heist = {n = 1, types = {string = true}, values = {"road_rage"}},
        kills = {n = 1, types = {number = true}, values = {"69"}},
        maxBagCarry = {n = 1, types = {number = true}, values = {"0"}},
        overkillUsed = {n = 1, types = {boolean = true}, values = {"false"}},
        solo = {n = 1, types = {boolean = true}, values = {"false"}},
        stealth = {n = 1, types = {boolean = true}, values = {"false"}},
        teamShots = {n = 1, types = {number = true}, values = {"1293"}},
        trades = {n = 1, types = {number = true}, values = {"0"}},
        weaponCats = {n = 1, types = {string = true}, values = {"revolver,shotgun"}},
      },
      heists = {
        road_rage = 1,
      },
      n = 1,
    },
    ["heist.loud"] = {
      fields = {},
      heists = {
        road_rage = 1,
      },
      n = 1,
    },
    ["interaction.completed"] = {
      fields = {
        class = {n = 43, types = {string = true}, values = {"SBZInteractableComponent", "SBZAICharacterInteractableComponent", "SBZPlayerInteractableComponent"}},
        heist = {n = 43, types = {string = true}, values = {"road_rage"}},
        kind = {n = 43, types = {string = true}, values = {"other"}},
      },
      heists = {
        road_rage = 43,
      },
      n = 43,
    },
    ["loot.secured"] = {
      fields = {
        bag = {n = 8, types = {string = true}, values = {"?"}},
        heist = {n = 8, types = {string = true}, values = {"road_rage"}},
        value = {n = 8, types = {number = true}, values = {"0"}},
      },
      heists = {
        road_rage = 8,
      },
      n = 8,
    },
  },
  functions = {
    ["/Script/Starbreeze.PD3Dispatcher:Multicast_CallDispatcherByAsset"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "CallerReason", type = "Object"},
      },
      samples = {
        {args = {CallerReason = "SBZActionNotificationAsset DA_ActionNotify_GenericAlarm", self = "PD3Dispatcher PD3Dispatcher"}, heist = "road_rage", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "WBP_UI_Widget_RoomStatus_C Widget_RoomStatus"}, heist = "road_rage", t = 73},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_NotifyRegroupingDramaTimeAdded"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "TimeAdded", type = "Float"},
      },
      samples = {
        {args = {TimeAdded = "10", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 272},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultPhaseEndTime"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "EndTime", type = "Float"},
      },
      samples = {
        {args = {EndTime = "267.661", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 88},
        {args = {EndTime = "268.662", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 118},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultTimerCount"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 310,
      },
      last = "2026-12-14",
      n = 310,
      params = {
        {name = "Count", type = "Int"},
      },
      samples = {
        {args = {Count = "30", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 88},
        {args = {Count = "29", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 89},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "HeistState", type = "Enum<EPD3HeistState>"},
      },
      samples = {
        {args = {HeistState = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 73},
        {args = {HeistState = "5", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 88},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetHostagesDemand"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Count", type = "Byte"},
      },
      samples = {
        {args = {Count = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 272},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationTradeType"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "Type", type = "Enum<ESBZNegotiationTradeType>"},
      },
      samples = {
        {args = {Type = "3", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 272},
        {args = {Type = "0", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 317},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SuspenseValueChanged"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewSuspenseValue", type = "Byte"},
      },
      samples = {
        {args = {NewSuspenseValue = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 8},
        {args = {NewSuspenseValue = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIAbilitySystemComponent:Multicast_ApplyHurtInterrupt"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "HurtReactionPrediction", type = "Struct<SBZHurtReactionPrediction>"},
      },
      samples = {
        {args = {HurtReactionPrediction = "ScriptStruct SBZHurtReactionPrediction", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "road_rage", t = 228},
        {args = {HurtReactionPrediction = "ScriptStruct SBZHurtReactionPrediction", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "road_rage", t = 355},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 140,
      },
      last = "2026-12-14",
      n = 140,
      params = {
        {name = "EvadeType", type = "Enum<ESBZEvadeType>"},
        {name = "Montage", type = "Object"},
      },
      samples = {
        {args = {EvadeType = "0", Montage = "AnimMontage AM_SWT_Cbt_RiPG_Std_Evade_R_Slow_TP_03", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466762"}, heist = "road_rage", t = 126},
        {args = {EvadeType = "1", Montage = "AnimMontage AM_SWT_Cbt_RiPG_Std_Evade_R_Fast_TP_01", self = "CH_SWAT_AR_C CH_SWAT_AR_C_2147466776"}, heist = "road_rage", t = 128},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 16,
      },
      last = "2026-12-14",
      n = 16,
      params = {
        {name = "LifeActionSlot", type = "Object"},
      },
      samples = {
        {args = {LifeActionSlot = "SBZLifeActionSlot SBZLifeActionSlot", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
        {args = {LifeActionSlot = "SBZLifeActionSlot SBZLifeActionSlot", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 911,
      },
      last = "2026-12-14",
      n = 911,
      params = {
        {name = "NewTarget", type = "Object"},
      },
      samples = {
        {args = {NewTarget = "CH_Dallas_C CH_Dallas_C_2147470601", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 22},
        {args = {NewTarget = "CH_Chains_C CH_Chains_C_2147470720", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468483"}, heist = "road_rage", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetInCover"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1540,
      },
      last = "2026-12-14",
      n = 1540,
      params = {
        {name = "bInIsInCover", type = "Bool"},
      },
      samples = {
        {args = {bInIsInCover = "true", self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 43},
        {args = {bInIsInCover = "false", self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 64},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 272,
      },
      last = "2026-12-14",
      n = 272,
      params = {},
      samples = {
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
        {args = {self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_HideSuspiciousMarker"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 10},
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 22},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_HostageState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 38,
      },
      last = "2026-12-14",
      n = 38,
      params = {
        {name = "InHostageState", type = "Byte"},
      },
      samples = {
        {args = {InHostageState = "2", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 24},
        {args = {InHostageState = "6", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 27},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 325,
      },
      last = "2026-12-14",
      n = 325,
      params = {
        {name = "RepCategory", type = "Enum<ESBZAIBehaviorCategory>"},
      },
      samples = {
        {args = {RepCategory = "1", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
        {args = {RepCategory = "1", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_SetVariationCategory"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "Category", type = "Enum<ESBZAICharacterVariationCategory>"},
      },
      samples = {
        {args = {Category = "1", self = "CH_SWAT_AR_C CH_SWAT_AR_C_2147466648"}, heist = "road_rage", t = 122},
        {args = {Category = "1", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466643"}, heist = "road_rage", t = 122},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_ShowAlertedMarker"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "DetectedActor", type = "Object"},
      },
      samples = {
        {args = {DetectedActor = "CH_Dallas_C CH_Dallas_C_2147470601", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 22},
        {args = {DetectedActor = "CH_Chains_C CH_Chains_C_2147470720", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468483"}, heist = "road_rage", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_UpdateSuspiciousMarkers"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1465,
      },
      last = "2026-12-14",
      n = 1465,
      params = {
        {name = "DetectedPlayers", type = "Array"},
      },
      samples = {
        {args = {DetectedPlayers = "userdata", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 9},
        {args = {DetectedPlayers = "userdata", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412"}, heist = "road_rage", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 88,
      },
      last = "2026-12-14",
      n = 88,
      params = {},
      samples = {
        {args = {self = "CH_Taser_C CH_Taser_C_2147466802"}, heist = "road_rage", t = 118},
        {args = {self = "CH_SWAT_Shotgun_HEAVY_C CH_SWAT_Shotgun_HEAVY_C_2147466796"}, heist = "road_rage", t = 118},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 40,
      },
      last = "2026-12-14",
      n = 40,
      params = {},
      samples = {
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466792"}, heist = "road_rage", t = 123},
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466792"}, heist = "road_rage", t = 126},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_VariationCategory"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466625"}, heist = "road_rage", t = 122},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_Character"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldCharacter", type = "Object"},
      },
      samples = {
        {args = {OldCharacter = "userdata", self = "SBZAICrewState SBZAICrewState_2147468570"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_CharacterClass"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZAICrewState SBZAICrewState_2147468570"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICrewState:OnRep_IsMaskOn"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZAICrewState SBZAICrewState_2147468570"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147462896"}, heist = "road_rage", t = 232},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461963"}, heist = "road_rage", t = 254},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147462896"}, heist = "road_rage", t = 229},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461963"}, heist = "road_rage", t = 252},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147462896"}, heist = "road_rage", t = 221},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147461963"}, heist = "road_rage", t = 248},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "AITaserBattery_C AITaserBattery"}, heist = "road_rage", t = 150},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "AITaserBattery_C AITaserBattery"}, heist = "road_rage", t = 157},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "road_rage", t = 345},
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "road_rage", t = 361},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "road_rage", t = 345},
        {args = {NewCurrentValue = "87.500", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "road_rage", t = 361},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAITaserMine:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_TaserMine_C BP_TaserMine_C_2147459678"}, heist = "road_rage", t = 351},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "AITaserBattery_C AITaserBattery"}, heist = "road_rage", t = 150},
        {args = {self = "AITaserBattery_C AITaserBattery"}, heist = "road_rage", t = 157},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "road_rage", t = 150},
        {args = {NewCurrentValue = "0", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "road_rage", t = 157},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "road_rage", t = 118},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "road_rage", t = 142},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 270},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 271},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4556,
      },
      last = "2026-12-14",
      n = 4556,
      params = {
        {name = "TargetData", type = "Struct<SBZProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 120},
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 120},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 227},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 227},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildupEnded"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 885,
      },
      last = "2026-12-14",
      n = 885,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 120},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 832,
      },
      last = "2026-12-14",
      n = 832,
      params = {},
      samples = {
        {args = {self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "road_rage", t = 125},
        {args = {self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "road_rage", t = 125},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAerialVehicle:Multicast_SetDoorState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "NewState", type = "Byte"},
      },
      samples = {
        {args = {NewState = "1", self = "BP_PoliceHelicopter_C BP_PoliceHelicopter_C_2147465143"}, heist = "road_rage", t = 212},
        {args = {NewState = "3", self = "BP_PoliceHelicopter_C BP_PoliceHelicopter_C_2147465143"}, heist = "road_rage", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagItem:OnRep_BagId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 41,
      },
      last = "2026-12-14",
      n = 41,
      params = {},
      samples = {
        {args = {self = "BP_EMPBagWorldItem_C BP_EMPBagWorldItem_C_2147468183"}, heist = "road_rage", t = 29},
        {args = {self = "BP_DeviceBagWorldItem_C BP_DeviceBagWorldItem_C_2147467386"}, heist = "road_rage", t = 71},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 82,
      },
      last = "2026-12-14",
      n = 82,
      params = {
        {name = "BagId", type = "Int"},
        {name = "Actor", type = "Object"},
      },
      samples = {
        {args = {Actor = "CH_Chains_C CH_Chains_C_2147470720", BagId = "3", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 11},
        {args = {Actor = "userdata", BagId = "3", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 29},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "BagId", type = "Int"},
        {name = "BagType", type = "Object"},
      },
      samples = {
        {args = {BagId = "16", BagType = "SBZBagType DA_OverkillWeaponBagType", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 221},
        {args = {BagId = "17", BagType = "SBZBagType DA_OverkillWeaponBagType", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 248},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "3", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 30},
        {args = {BagId = "0", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 75},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_SecureBag"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {
        {name = "BagId", type = "Int"},
        {name = "bClearClaim", type = "Bool"},
        {name = "bIsMissionEndCarried", type = "Bool"},
      },
      samples = {
        {args = {BagId = "11", bClearClaim = "true", bIsMissionEndCarried = "false", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 342},
        {args = {BagId = "11", bClearClaim = "true", bIsMissionEndCarried = "false", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 342},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetEstimatedDurationLeft"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InDurationLeft", type = "Float"},
      },
      samples = {
        {args = {InDurationLeft = "30", self = "BP_PocketDrill_C BP_PocketDrill_Hatch"}, heist = "road_rage", t = 188},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewState", type = "Enum<ESBZBreachingEquipmentState>"},
      },
      samples = {
        {args = {NewState = "3", self = "BP_PocketDrill_C BP_PocketDrill_Hatch"}, heist = "road_rage", t = 187},
        {args = {NewState = "6", self = "BP_PocketDrill_C BP_PocketDrill_Hatch"}, heist = "road_rage", t = 218},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3609,
      },
      last = "2026-12-14",
      n = 3609,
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
        {args = {BoneName = "str \"LeftForeArm\"", Damage = "43.400", DamageCauser = "BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147470622", DamageType = "BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C", DamagedActor = "CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147471148", ShotFromDirection = "ScriptStruct Vector", self = "CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799"}, heist = "road_rage", t = 121},
        {args = {BoneName = "str \"Spine1\"", Damage = "43.400", DamageCauser = "BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147470622", DamageType = "BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C", DamagedActor = "CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147471148", ShotFromDirection = "ScriptStruct Vector", self = "CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799"}, heist = "road_rage", t = 121},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 109,
      },
      last = "2026-12-14",
      n = 109,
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
        {args = {Damage = "565.565", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466570", HitInfos = "userdata", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147471148", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466570"}, heist = "road_rage", t = 140},
        {args = {Damage = "79.654", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466580", HitInfos = "userdata", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147471148", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466580"}, heist = "road_rage", t = 140},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "bIsHeavy", type = "Bool"},
        {name = "InAnimationIndex", type = "Int"},
      },
      samples = {
        {args = {InAnimationIndex = "-1", bIsHeavy = "false", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 33},
        {args = {InAnimationIndex = "-1", bIsHeavy = "false", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 44},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 56,
      },
      last = "2026-12-14",
      n = 56,
      params = {},
      samples = {
        {args = {self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 29},
        {args = {self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 71},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 56,
      },
      last = "2026-12-14",
      n = 56,
      params = {},
      samples = {
        {args = {self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 29},
        {args = {self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 71},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 444,
      },
      last = "2026-12-14",
      n = 444,
      params = {},
      samples = {
        {args = {self = "CH_Taser_C CH_Taser_C_2147466802"}, heist = "road_rage", t = 119},
        {args = {self = "CH_Taser_C CH_Taser_C_2147466802"}, heist = "road_rage", t = 119},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewPlaceableIndex", type = "Int"},
      },
      samples = {
        {args = {NewPlaceableIndex = "0", self = "CH_Dallas_C CH_Dallas_C_2147470601"}, heist = "road_rage", t = 0},
        {args = {NewPlaceableIndex = "0", self = "CH_Hoxton_C CH_Hoxton_C_2147467292"}, heist = "road_rage", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 232,
      },
      last = "2026-12-14",
      n = 232,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_Dallas_C CH_Dallas_C_2147470601"}, heist = "road_rage", t = 0},
        {args = {NewThrowableIndex = "0", self = "CH_Hoxton_C CH_Hoxton_C_2147467292"}, heist = "road_rage", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetEnableRandomMeshScale"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "bInEnableRandomMeshScale", type = "Bool"},
      },
      samples = {
        {args = {bInEnableRandomMeshScale = "true", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
        {args = {bInEnableRandomMeshScale = "true", self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 842,
      },
      last = "2026-12-14",
      n = 842,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "1", self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 0},
        {args = {InEquipStateAndIndex = "17", self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 44,
      },
      last = "2026-12-14",
      n = 44,
      params = {
        {name = "bIsMarked", type = "Bool"},
      },
      samples = {
        {args = {bIsMarked = "true", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147463957"}, heist = "road_rage", t = 207},
        {args = {bIsMarked = "false", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147463957"}, heist = "road_rage", t = 207},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetStance"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 25,
      },
      last = "2026-12-14",
      n = 25,
      params = {
        {name = "NewStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {NewStance = "4", self = "CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566"}, heist = "road_rage", t = 0},
        {args = {NewStance = "4", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StartTargeting"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 930,
      },
      last = "2026-12-14",
      n = 930,
      params = {},
      samples = {
        {args = {self = "CH_Sniper_C CH_Sniper_C_2147466792"}, heist = "road_rage", t = 123},
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466762"}, heist = "road_rage", t = 124},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StopRecoil"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2145,
      },
      last = "2026-12-14",
      n = 2145,
      params = {
        {name = "bWasCancelled", type = "Bool"},
      },
      samples = {
        {args = {bWasCancelled = "false", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 120},
        {args = {bWasCancelled = "false", self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StopTargeting"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 930,
      },
      last = "2026-12-14",
      n = 930,
      params = {},
      samples = {
        {args = {self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466762"}, heist = "road_rage", t = 125},
        {args = {self = "CH_SWAT_Shotgun_HEAVY_C CH_SWAT_Shotgun_HEAVY_C_2147466694"}, heist = "road_rage", t = 125},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_BagHandleArray"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 78,
      },
      last = "2026-12-14",
      n = 78,
      params = {
        {name = "OldBagHandleArray", type = "Array"},
      },
      samples = {
        {args = {OldBagHandleArray = "userdata", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 11},
        {args = {OldBagHandleArray = "userdata", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 29},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {OldThrowableIndex = "-1", self = "CH_Dallas_C CH_Dallas_C_2147470601"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_RandomMeshScaleEnabled"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 274,
      },
      last = "2026-12-14",
      n = 274,
      params = {},
      samples = {
        {args = {self = "CH_Dallas_C CH_Dallas_C_2147470601"}, heist = "road_rage", t = 0},
        {args = {self = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Stance"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 264,
      },
      last = "2026-12-14",
      n = 264,
      params = {
        {name = "InStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {InStance = "0", self = "CH_Taser_C CH_Taser_C_2147466802"}, heist = "road_rage", t = 118},
        {args = {InStance = "0", self = "CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799"}, heist = "road_rage", t = 118},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDestroyGroup:Multicast_DestroyActors"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZDestroyGroup SBZDestroyGroup_EscapeFenceCollision"}, heist = "road_rage", t = 397},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDialogManager:Multicast_PlayDialog"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {
        {name = "DialogDataAsset", type = "Object"},
        {name = "Performers", type = "Array"},
        {name = "DialogInstigator", type = "Object"},
        {name = "bCanBeQueued", type = "Bool"},
      },
      samples = {
        {args = {DialogDataAsset = "SBZDialogDataAsset sha_lvl05_01", DialogInstigator = "userdata", Performers = "userdata", bCanBeQueued = "false", self = "SBZDialogManager SBZDialogManager"}, heist = "road_rage", t = 2},
        {args = {DialogDataAsset = "SBZDialogDataAsset sha_lvl05_02", DialogInstigator = "userdata", Performers = "userdata", bCanBeQueued = "false", self = "SBZDialogManager SBZDialogManager"}, heist = "road_rage", t = 8},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 54,
      },
      last = "2026-12-14",
      n = 54,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 0},
        {args = {self = "BP_ShockGrenade_C BP_ShockGrenade_C_2147468580"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZExplosiveLevelProp:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PropaneCanister_01_B_C BP_PropaneCanister_01_B9"}, heist = "road_rage", t = 143},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PropaneCanister_01_B_C BP_PropaneCanister_01_B_2"}, heist = "road_rage", t = 146},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamageNoParams"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "BP_PropaneCanister_01_B_C BP_PropaneCanister_01_B9"}, heist = "road_rage", t = 140},
        {args = {self = "BP_PropaneCanister_01_B_C BP_PropaneCanister_01_B_2"}, heist = "road_rage", t = 143},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_ShippingContainer_02_Doors_C BP_ShippingContainer_02_Doors_2"}, heist = "road_rage", t = 79},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {InState = "0", self = "BP_ext_door_01_Sliding_fence_512_C BP_ext_door_01_Sliding_fence_512_Front"}, heist = "road_rage", t = 32},
        {args = {InState = "1", self = "BP_ShippingContainer_02_Doors_C BP_ShippingContainer_02_Doors_2"}, heist = "road_rage", t = 79},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "bInIsExplodedOnEnemy", type = "Bool"},
        {name = "InLocation", type = "Struct<Vector_NetQuantize>"},
      },
      samples = {
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "false", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 140},
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "false", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147466287"}, heist = "road_rage", t = 142},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 16,
      },
      last = "2026-12-14",
      n = 16,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 140},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147466287"}, heist = "road_rage", t = 142},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:Multicast_DestroyBreakable"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InBreakableHitResult", type = "Struct<HitResult>"},
      },
      samples = {
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147460857"}, heist = "road_rage", t = 274},
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147460857"}, heist = "road_rage", t = 274},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 60,
      },
      last = "2026-12-14",
      n = 60,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147461072"}, heist = "road_rage", t = 270},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PlayerGrenadeProjectileCluster_C BP_PlayerGrenadeProjectileCluster_C_2147461065"}, heist = "road_rage", t = 270},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:Multicast_SetGrenadeProjectileVelocity"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 60,
      },
      last = "2026-12-14",
      n = 60,
      params = {
        {name = "ProjectileDirection", type = "Struct<Vector_NetQuantizeNormal>"},
      },
      samples = {
        {args = {ProjectileDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147461072"}, heist = "road_rage", t = 270},
        {args = {ProjectileDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_PlayerGrenadeProjectileCluster_C BP_PlayerGrenadeProjectileCluster_C_2147461070"}, heist = "road_rage", t = 270},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 66,
      },
      last = "2026-12-14",
      n = 66,
      params = {},
      samples = {
        {args = {self = "BP_PlayerSaw_Silent_Projectile_C BP_PlayerSaw_Silent_Projectile_C_2147462766"}, heist = "road_rage", t = 225},
        {args = {self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147461072"}, heist = "road_rage", t = 267},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "InBagSecured", type = "Object"},
        {name = "ReturnValue", type = "Int"},
      },
      samples = {
        {args = {InBagSecured = "135441", ReturnValue = "SBZBagType DA_RareMinerals", self = "WBP_HUD_SecureInformation_C SecureInformation"}, heist = "road_rage", t = 342},
        {args = {InBagSecured = "135441", ReturnValue = "SBZBagType DA_RareMinerals", self = "WBP_HUD_SecureInformation_C SecureInformation"}, heist = "road_rage", t = 345},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 345,
      },
      last = "2026-12-14",
      n = 345,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "true", self = "SBZInteractableComponent InteractablePowerBox"}, heist = "road_rage", t = 0},
        {args = {bEnabled = "false", self = "SBZInteractableComponent InteractableDoor"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "bOldInteractionEnabled", type = "Bool"},
      },
      samples = {
        {args = {bOldInteractionEnabled = "false", self = "SBZInteractableComponent SBZInteractable_location"}, heist = "road_rage", t = 14},
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent SBZInteractable_pickup"}, heist = "road_rage", t = 14},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Client_Removed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "Id", type = "Int"},
      },
      samples = {
        {args = {Id = "38", Interaction = "SBZInteractableComponent PickupInteract", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 341},
        {args = {Id = "39", Interaction = "SBZInteractableComponent PickupInteract", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 341},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "Id", type = "Int"},
      },
      samples = {
        {args = {Id = "5", Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 39},
        {args = {Id = "8", Interaction = "SBZInteractableComponent SBZInteractable_pickup", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 47},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "Interaction", type = "Object"},
      },
      samples = {
        {args = {Interaction = "SBZInteractableComponent Interactable", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 231},
        {args = {Interaction = "SBZInteractableComponent Interactable", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 231},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 198,
      },
      last = "2026-12-14",
      n = 198,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "bIsInstant", type = "Bool"},
      },
      samples = {
        {args = {Interaction = "SBZInteractableComponent SBZInteractable", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 8},
        {args = {Interaction = "SBZInteractableComponent SBZInteractable", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 8},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 85,
      },
      last = "2026-12-14",
      n = 85,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "InModeIndex", type = "Int8"},
      },
      samples = {
        {args = {InModeIndex = "0", Interaction = "SBZInteractableComponent SBZInteractable", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 6},
        {args = {InModeIndex = "0", Interaction = "SBZInteractableComponent SBZInteractable_pickup", self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 7},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 85,
      },
      last = "2026-12-14",
      n = 85,
      params = {},
      samples = {
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 8},
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "road_rage", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerComponent:Multicast_SetMarkerState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "RepMarkerState", type = "Enum<ESBZMarkerState>"},
      },
      samples = {
        {args = {RepMarkerState = "0", self = "SBZMarkerComponent SBZMarkerComponent"}, heist = "road_rage", t = 9},
        {args = {RepMarkerState = "0", self = "SBZMarkerComponent SBZMarkerComponent"}, heist = "road_rage", t = 20},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerManager:Multicast_AddMarker"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 17,
      },
      last = "2026-12-14",
      n = 17,
      params = {
        {name = "ID", type = "UInt32"},
        {name = "MarkerAsset", type = "Object"},
        {name = "Translation", type = "Struct<Vector>"},
        {name = "WaypointVolume", type = "Object"},
        {name = "DataObject", type = "Object"},
      },
      samples = {
        {args = {DataObject = "SBZWaypoint SBZWaypoint_EMPPickup", ID = "0", MarkerAsset = "SBZMarkerDataAsset DA_Waypoint_Loot", Translation = "ScriptStruct Vector", WaypointVolume = "userdata", self = "SBZMarkerManager SBZMarkerManager"}, heist = "road_rage", t = 8},
        {args = {DataObject = "SBZWaypoint SBZWaypoint_LootDropEMP", ID = "1", MarkerAsset = "SBZMarkerDataAsset DA_Waypoint_Lootdrop", Translation = "ScriptStruct Vector", WaypointVolume = "userdata", self = "SBZMarkerManager SBZMarkerManager"}, heist = "road_rage", t = 11},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerManager:Multicast_RemoveMarker"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 16,
      },
      last = "2026-12-14",
      n = 16,
      params = {
        {name = "ID", type = "UInt32"},
      },
      samples = {
        {args = {ID = "0", self = "SBZMarkerManager SBZMarkerManager"}, heist = "road_rage", t = 11},
        {args = {ID = "1", self = "SBZMarkerManager SBZMarkerManager"}, heist = "road_rage", t = 30},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZPlayerMeleeComponent SBZMeleeComponent"}, heist = "road_rage", t = 33},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZPlayerMeleeComponent SBZMeleeComponent"}, heist = "road_rage", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMiniGameActor:Multicast_OnComplete"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 16,
      },
      last = "2026-12-14",
      n = 16,
      params = {},
      samples = {
        {args = {self = "BP_SafetyBox_C BP_SafetyBox8"}, heist = "road_rage", t = 228},
        {args = {self = "BP_SafetyBox_C BP_SafetyBox16"}, heist = "road_rage", t = 229},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "InOutArray", type = "Array"},
      },
      samples = {
        {args = {InOutArray = "userdata", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 342},
        {args = {InOutArray = "userdata", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 343},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "RequestData", type = "Struct<SBZEndMissionRequestData>"},
      },
      samples = {
        {args = {RequestData = "ScriptStruct SBZEndMissionRequestData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 415},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
      },
      samples = {
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 417},
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 417},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetAssaultPhaseEndReason"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "InPhase", type = "Enum<EPD3AssaultPhase>"},
        {name = "InReason", type = "Enum<EPD3PhaseTransitionReason>"},
      },
      samples = {
        {args = {InPhase = "1", InReason = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 118},
        {args = {InPhase = "2", InReason = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 119},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 235,
      },
      last = "2026-12-14",
      n = 235,
      params = {
        {name = "NewDrama", type = "Float"},
        {name = "RequestedDrama", type = "Float"},
      },
      samples = {
        {args = {NewDrama = "0.009", RequestedDrama = "0.009", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 123},
        {args = {NewDrama = "0.005", RequestedDrama = "0.005", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 128},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDramaActivation"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "NewActivationData", type = "Struct<PD3DramaActivationData>"},
      },
      samples = {
        {args = {NewActivationData = "ScriptStruct PD3DramaActivationData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 88},
        {args = {NewActivationData = "ScriptStruct PD3DramaActivationData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 118},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewTime", type = "Int"},
      },
      samples = {
        {args = {NewTime = "3", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 406},
        {args = {NewTime = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 410},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "InPlayersInVolume", type = "Byte"},
        {name = "InTotal", type = "Byte"},
      },
      samples = {
        {args = {InPlayersInVolume = "1", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 406},
        {args = {InPlayersInVolume = "2", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 407},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
        {name = "InHumanShieldInstigatorAmount", type = "Int"},
      },
      samples = {
        {args = {InHumanShieldInstigatorAmount = "0", InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 415},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModifiableTimer:Multicast_SetTimerState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewState", type = "Enum<ESBZTimerState>"},
      },
      samples = {
        {args = {NewState = "1", self = "SBZModifiableTimer SBZModifiableTimer_TransportArrival"}, heist = "road_rage", t = 8},
        {args = {NewState = "1", self = "SBZModifiableTimer SBZModifiableTimer_TransportHack"}, heist = "road_rage", t = 78},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:Multicast_OnProgressChanged"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewProgress", type = "Int"},
      },
      samples = {
        {args = {NewProgress = "17", self = "SBZObjective SBZObjective_SecureTheLoot"}, heist = "road_rage", t = 342},
        {args = {NewProgress = "34", self = "SBZObjective SBZObjective_SecureTheLoot"}, heist = "road_rage", t = 343},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:Multicast_OnStateChanged"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 43,
      },
      last = "2026-12-14",
      n = 43,
      params = {
        {name = "NewState", type = "Enum<ESBZObjectiveState>"},
      },
      samples = {
        {args = {NewState = "1", self = "SBZObjective SBZObjective_Preparations"}, heist = "road_rage", t = 1},
        {args = {NewState = "1", self = "SBZObjective SBZObjective_PlaceTrap"}, heist = "road_rage", t = 8},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147470842"}, heist = "road_rage", t = 57},
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147470842"}, heist = "road_rage", t = 60},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 87,
      },
      last = "2026-12-14",
      n = 87,
      params = {
        {name = "NewActiveReplicated", type = "Object"},
      },
      samples = {
        {args = {NewActiveReplicated = "SBZOutlineAsset DA_MoneyBag", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "road_rage", t = 139},
        {args = {NewActiveReplicated = "SBZOutlineAsset DA_MoneyBag", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "road_rage", t = 141},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1163,
      },
      last = "2026-12-14",
      n = 1163,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "260", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 73},
        {args = {NewCurrentValue = "23.000", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "road_rage", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmorDamageReduction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0.100", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 334},
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 334},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 566,
      },
      last = "2026-12-14",
      n = 566,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "209.300", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "road_rage", t = 122},
        {args = {NewCurrentValue = "122.100", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "road_rage", t = 123},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOverHeal"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 138,
      },
      last = "2026-12-14",
      n = 138,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "165", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 190},
        {args = {NewCurrentValue = "161.400", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 191},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewScreenState", type = "Enum<ESBZPhoneScreenState>"},
      },
      samples = {
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147468575"}, heist = "road_rage", t = 221},
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147468586"}, heist = "road_rage", t = 248},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "InTargetLocation", type = "Struct<Vector>"},
        {name = "InTargetRotation", type = "Struct<Rotator>"},
      },
      samples = {
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534"}, heist = "road_rage", t = 188},
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147467185"}, heist = "road_rage", t = 210},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "NewCharges", type = "Float"},
      },
      samples = {
        {args = {NewCharges = "5", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534"}, heist = "road_rage", t = 190},
        {args = {NewCharges = "1", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147467185"}, heist = "road_rage", t = 211},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 22,
      },
      last = "2026-12-14",
      n = 22,
      params = {
        {name = "NewPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {NewPlaceableChargeState = "1", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534"}, heist = "road_rage", t = 188},
        {args = {NewPlaceableChargeState = "2", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534"}, heist = "road_rage", t = 188},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "OldCharges", type = "Float"},
      },
      samples = {
        {args = {OldCharges = "0", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147468538"}, heist = "road_rage", t = 0},
        {args = {OldCharges = "0", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {OldPlaceableChargeState = "0", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147459265"}, heist = "road_rage", t = 357},
        {args = {OldPlaceableChargeState = "0", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147458893"}, heist = "road_rage", t = 367},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147462664"}, heist = "road_rage", t = 229},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147461896"}, heist = "road_rage", t = 252},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Client_UnblockAbility"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Handle", type = "Struct<GameplayAbilitySpecHandle>"},
      },
      samples = {
        {args = {Handle = "ScriptStruct GameplayAbilitySpecHandle", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 34},
        {args = {Handle = "ScriptStruct GameplayAbilitySpecHandle", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_RemoveEncumbered"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 285},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 350},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ResetSpeedBuffTime"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 88},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 161},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetEncumbered"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 280},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 300},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 480,
      },
      last = "2026-12-14",
      n = 480,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0.798", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 125},
        {args = {NewCurrentValue = "1.990", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 127},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 33},
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 360},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 215,
      },
      last = "2026-12-14",
      n = 215,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "3", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 33},
        {args = {NewCurrentValue = "6", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 34},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetPrimaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1130,
      },
      last = "2026-12-14",
      n = 1130,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "30", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 127},
        {args = {NewCurrentValue = "29", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 127},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 58,
      },
      last = "2026-12-14",
      n = 58,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "4", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 120},
        {args = {NewCurrentValue = "9", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 121,
      },
      last = "2026-12-14",
      n = 121,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "299", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 227},
        {args = {NewCurrentValue = "298", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 228},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetectionData"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 19,
      },
      last = "2026-12-14",
      n = 19,
      params = {
        {name = "PackedData", type = "UInt32"},
      },
      samples = {
        {args = {PackedData = "17", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 27},
        {args = {PackedData = "0", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 27},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetector"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Index", type = "Byte"},
        {name = "Detector", type = "Object"},
      },
      samples = {
        {args = {Detector = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468528", Index = "0", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 27},
        {args = {Detector = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468483", Index = "0", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bWasCompleted", type = "Bool"},
      },
      samples = {
        {args = {bWasCompleted = "true", self = "CH_Dallas_C CH_Dallas_C_2147470601"}, heist = "road_rage", t = 222},
        {args = {bWasCompleted = "true", self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 249},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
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
        {args = {LocalFirstPartyPlatform = "2", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 357},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 90,
      },
      last = "2026-12-14",
      n = 90,
      params = {
        {name = "InStatCode", type = "Str"},
        {name = "InIncrement", type = "Float"},
      },
      samples = {
        {args = {InIncrement = "1", InStatCode = "str \"zip-tie\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 36},
        {args = {InIncrement = "1", InStatCode = "str \"zip-tie\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 39},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_QuestChallengeCompleted"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bIsQuestCompleted", type = "Bool"},
        {name = "CompletedQuestChallenges", type = "Array"},
        {name = "NextQuestChallenge", type = "Struct<SBZQuestChallengePair>"},
      },
      samples = {
        {args = {CompletedQuestChallenges = "userdata", NextQuestChallenge = "ScriptStruct SBZQuestChallengePair", bIsQuestCompleted = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 416},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InDisplayName", type = "Str"},
      },
      samples = {
        {args = {InDisplayName = "str \"NukEe\"", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InAccelByteUserName", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserName = "str \"NukEe\"", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "InDefeatState", type = "Enum<EPD3DefeatState>"},
      },
      samples = {
        {args = {InDefeatState = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 228},
        {args = {InDefeatState = "0", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 228},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 424,
      },
      last = "2026-12-14",
      n = 424,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "bIsFirstEquip", type = "Bool"},
      },
      samples = {
        {args = {bIsFirstEquip = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 225},
        {args = {bIsFirstEquip = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 225},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InInfamyLevel", type = "Int"},
      },
      samples = {
        {args = {InInfamyLevel = "150", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetMiniGameState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "InMiniGameState", type = "Enum<EPD3MiniGameState>"},
        {name = "InWinningParticipant", type = "Object"},
      },
      samples = {
        {args = {InMiniGameState = "1", InWinningParticipant = "userdata", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 228},
        {args = {InMiniGameState = "5", InWinningParticipant = "BP_PlayerState_C BP_PlayerState_C_2147467380", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 229},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InPlatform", type = "Enum<ESBZPlatform>"},
      },
      samples = {
        {args = {InPlatform = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetPlayerSlotId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewSlotId", type = "Byte"},
      },
      samples = {
        {args = {NewSlotId = "4", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InRenownLevel", type = "Int"},
      },
      samples = {
        {args = {InRenownLevel = "1716", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 438,
      },
      last = "2026-12-14",
      n = 438,
      params = {
        {name = "InServerReloadState", type = "Struct<SBZReplicatedReloadState>"},
      },
      samples = {
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 94},
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147467380"}, heist = "road_rage", t = 96},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "bInIsTaserTase", type = "Bool"},
      },
      samples = {
        {args = {bInIsTaserTase = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 228},
        {args = {bInIsTaserTase = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 228},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 122,
      },
      last = "2026-12-14",
      n = 122,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 3},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 4},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 121,
      },
      last = "2026-12-14",
      n = 121,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 3},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 4},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "OldDamagePool", type = "Array"},
      },
      samples = {
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "road_rage", t = 0},
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "road_rage", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedBinaryStateActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "bNewState", type = "Bool"},
      },
      samples = {
        {args = {bNewState = "true", self = "BP_BollardControll_C BP_StaticInteraction_GateBox2_1"}, heist = "road_rage", t = 0},
        {args = {bNewState = "true", self = "BP_WoodenCrate_C BP_WoodenCrate_2"}, heist = "road_rage", t = 8},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bOldState", type = "Bool"},
      },
      samples = {
        {args = {bOldState = "false", self = "BP_MarkerZone_C BP_EscapeArea_DropNet"}, heist = "road_rage", t = 25},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedIntStateActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "NewState", type = "Int"},
      },
      samples = {
        {args = {NewState = "3", self = "BP_WheelRamp_interactable_C BP_WheelRamp_interactable_Pickup7"}, heist = "road_rage", t = 9},
        {args = {NewState = "0", self = "BP_WheelRamp_interactable_C BP_WheelRamp_interactable_Location3_5"}, heist = "road_rage", t = 12},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSabotagableVehicle:Multicast_SetEscortModeEnabled"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "true", self = "BP_ArmoredTransport_C BP_ArmoredTransport"}, heist = "road_rage", t = 110},
        {args = {bEnabled = "false", self = "BP_ArmoredTransport_C BP_ArmoredTransport"}, heist = "road_rage", t = 186},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSabotagableVehicle:Multicast_SetRearDoorsState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewState", type = "Enum<ESBZVehicleDoorState>"},
      },
      samples = {
        {args = {NewState = "0", self = "BP_ArmoredTransport_C BP_ArmoredTransport"}, heist = "road_rage", t = 223},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSecuredBagVisualizeComponent:Multicast_AddBagType"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "BagType", type = "Object"},
      },
      samples = {
        {args = {BagType = "SBZBagType DA_RareMinerals", self = "SBZSecuredBagVisualizeComponent SBZSecuredBagVisualize"}, heist = "road_rage", t = 342},
        {args = {BagType = "SBZBagType DA_RareMinerals", self = "SBZSecuredBagVisualizeComponent SBZSecuredBagVisualize"}, heist = "road_rage", t = 343},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "Actor", type = "Object"},
        {name = "Action", type = "Enum<ESBZShoutActionType>"},
        {name = "Target", type = "Object"},
      },
      samples = {
        {args = {Action = "1", Actor = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412", Target = "userdata", self = "SBZShoutoutComponent Shoutout"}, heist = "road_rage", t = 19},
        {args = {Action = "1", Actor = "CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468412", Target = "userdata", self = "SBZShoutoutComponent Shoutout"}, heist = "road_rage", t = 20},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_ForceTeleport"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "State", type = "Struct<SBZSimplePhysicsState>"},
      },
      samples = {
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "road_rage", t = 345},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 65,
      },
      last = "2026-12-14",
      n = 65,
      params = {},
      samples = {
        {args = {self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "road_rage", t = 251},
        {args = {self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "road_rage", t = 257},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 90,
      },
      last = "2026-12-14",
      n = 90,
      params = {
        {name = "State", type = "Struct<SBZSimplePhysicsState>"},
      },
      samples = {
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "road_rage", t = 72},
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "road_rage", t = 230},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "3477.936", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "road_rage", t = 353},
        {args = {NewCurrentValue = "2996.156", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "road_rage", t = 353},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_DestroyBreakable"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InBreakableHitResult", type = "Struct<HitResult>"},
      },
      samples = {
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147458488"}, heist = "road_rage", t = 374},
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_ShockGrenade_C BP_ShockGrenade_C_2147459134"}, heist = "road_rage", t = 380},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 23,
      },
      last = "2026-12-14",
      n = 23,
      params = {
        {name = "ThrowDirection", type = "Struct<Vector_NetQuantizeNormal>"},
      },
      samples = {
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 140},
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147466287"}, heist = "road_rage", t = 142},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 92,
      },
      last = "2026-12-14",
      n = 92,
      params = {
        {name = "NewThrowState", type = "Enum<ESBZThrowableState>"},
      },
      samples = {
        {args = {NewThrowState = "2", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 138},
        {args = {NewThrowState = "3", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 138},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 43,
      },
      last = "2026-12-14",
      n = 43,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582"}, heist = "road_rage", t = 0},
        {args = {self = "BP_ShockGrenade_C BP_ShockGrenade_C_2147468580"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147459796"}, heist = "road_rage", t = 346},
        {args = {self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147458488"}, heist = "road_rage", t = 374},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowableKnife:Multicast_CreateImpact"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "bInShouldBladeBounce", type = "Bool"},
        {name = "bInHasRetrieverSkill", type = "Bool"},
      },
      samples = {
        {args = {bInHasRetrieverSkill = "false", bInShouldBladeBounce = "false", self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147459650"}, heist = "road_rage", t = 412},
        {args = {bInHasRetrieverSkill = "false", bInShouldBladeBounce = "false", self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147459649"}, heist = "road_rage", t = 412},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowableKnife:Multicast_FireKnife"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "TargetData", type = "Struct<SBZKnifeProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZKnifeProjectileTargetData", self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147459650"}, heist = "road_rage", t = 412},
        {args = {TargetData = "ScriptStruct SBZKnifeProjectileTargetData", self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147459649"}, heist = "road_rage", t = 412},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:Multicast_SetToolState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "NewToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {NewToolState = "0", self = "BP_ECMJammer_C BP_ECMJammer_C_2147467158"}, heist = "road_rage", t = 78},
        {args = {NewToolState = "1", self = "BP_ECMJammer_C BP_ECMJammer_C_2147467158"}, heist = "road_rage", t = 79},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:OnRep_ToolState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "OldToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {OldToolState = "4", self = "BP_ECMJammer_C BP_ECMJammer_C_2147467158"}, heist = "road_rage", t = 78},
        {args = {OldToolState = "4", self = "BP_TripperLaser_C BP_TripperLaser_C_2147464087"}, heist = "road_rage", t = 197},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 39,
      },
      last = "2026-12-14",
      n = 39,
      params = {
        {name = "InHitActor", type = "Object"},
      },
      samples = {
        {args = {InHitActor = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147463957", self = "BP_TripperLaser_C BP_TripperLaser_C_2147464056"}, heist = "road_rage", t = 207},
        {args = {InHitActor = "CH_SWAT_SMG_C CH_SWAT_SMG_C_2147463949", self = "BP_TripperLaser_C BP_TripperLaser_C_2147464056"}, heist = "road_rage", t = 207},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnBeginStop"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnPathEndReached"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 70},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEndReached"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 23,
      },
      last = "2026-12-14",
      n = 23,
      params = {
        {name = "Spline", type = "Object"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_Forklift", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_ArrivalShort", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 61},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 21,
      },
      last = "2026-12-14",
      n = 21,
      params = {
        {name = "Spline", type = "Object"},
        {name = "bPathEntered", type = "Bool"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_Forklift", bPathEntered = "true", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 13},
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_ArrivalShort", bPathEntered = "true", bTeleportToPathStart = "true", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 35},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineLeft"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 15,
      },
      last = "2026-12-14",
      n = 15,
      params = {
        {name = "Spline", type = "Object"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_ArrivalShort", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 61},
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_ArrivalShort_End", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 68},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStarted"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 19,
      },
      last = "2026-12-14",
      n = 19,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 13},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 35},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStopped"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "Spline", type = "Object"},
        {name = "Distance", type = "Float"},
      },
      samples = {
        {args = {Distance = "1718.158", Spline = "SBZTrafficSpline SBZTrafficSpline_Forklift", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
        {args = {Distance = "1718.158", Spline = "SBZTrafficSpline SBZTrafficSpline_Forklift", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 29},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_PushPath"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "InPath", type = "Array"},
      },
      samples = {
        {args = {InPath = "userdata", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 111},
        {args = {InPath = "userdata", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 125},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetCruisingSpeed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 28,
      },
      last = "2026-12-14",
      n = 28,
      params = {
        {name = "ServerCurrentSpeed", type = "Float"},
        {name = "InServerPath", type = "Array"},
        {name = "InServerTraveledDistance", type = "Float"},
        {name = "InSpeed", type = "Float"},
        {name = "bForceUpdateTargetSpeed", type = "Bool"},
      },
      samples = {
        {args = {InServerPath = "userdata", InServerTraveledDistance = "0", InSpeed = "4", ServerCurrentSpeed = "0", bForceUpdateTargetSpeed = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 13},
        {args = {InServerPath = "userdata", InServerTraveledDistance = "0", InSpeed = "45", ServerCurrentSpeed = "0", bForceUpdateTargetSpeed = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 35},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "InPath", type = "Array"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {InPath = "userdata", bTeleportToPathStart = "true", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 35},
        {args = {InPath = "userdata", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 93},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPathSpline"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "InPath", type = "Object"},
      },
      samples = {
        {args = {InPath = "SBZTrafficSpline SBZTrafficSpline_Forklift", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 13},
        {args = {InPath = "SBZTrafficSpline SBZTrafficSplineSwatHelicopterStart", self = "SBZAerialVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 164},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_Start"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 21,
      },
      last = "2026-12-14",
      n = 21,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 13},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "road_rage", t = 35},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_SwatVan_C BP_SwatVan_C_2147466919"}, heist = "road_rage", t = 93},
      },
      src = {
        catalog = true,
      },
    },
  },
  meta = {
    completed = {
      bags = "10",
      bagsCarried = "0",
      civKills = "0",
      civiliansAlive = "false",
      difficulty = "veryhard",
      downs = "0",
      duration = "416.0",
      explosiveUsed = "true",
      heist = "road_rage",
      kills = "69",
      maxBagCarry = "0",
      overkillUsed = "false",
      solo = "false",
      stealth = "false",
      teamShots = "1293",
      trades = "0",
      weaponCats = "revolver,shotgun",
    },
    duration = 431,
    ended = "2026-12-14 16:03:55",
    endedBy = "level load",
    first = "2026-12-14",
    heist = "road_rage",
    kind = "heist",
    last = "2026-12-14",
    map = "ArmoredTransport",
    result = "completed",
    saved = "2026-12-14 16:03:55",
    sessions = 0,
    started = "2026-12-14 15:56:44",
    version = 2,
  },
  missions = {
    {
      date = "2026-12-14",
      heist = "road_rage",
      map = "ArmoredTransport",
      time = "15:56:44",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZReplicatedBinaryStateActor:Multicast_SetState"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_RandomMeshScaleEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetEnableRandomMeshScale"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"},
        {t = 0, what = "/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetStance"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"},
        {t = 0, what = "/Script/Starbreeze.SBZAICrewState:OnRep_Character"},
        {t = 0, what = "/Script/Starbreeze.SBZAICrewState:OnRep_CharacterClass"},
        {t = 0, what = "/Script/Starbreeze.SBZAICrewState:OnRep_IsMaskOn"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 1, what = "/Script/Starbreeze.SBZObjective:Multicast_OnStateChanged"},
        {t = 2, what = "/Script/Starbreeze.SBZDialogManager:Multicast_PlayDialog"},
        {t = 3, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"},
        {t = 3, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"},
        {t = 6, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"},
        {t = 8, what = "/Script/Starbreeze.SBZModifiableTimer:Multicast_SetTimerState"},
        {t = 8, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SuspenseValueChanged"},
        {t = 8, what = "/Script/Starbreeze.SBZMarkerManager:Multicast_AddMarker"},
        {t = 8, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"},
        {t = 8, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"},
        {t = 8, what = "event interaction.completed"},
        {t = 9, what = "/Script/Starbreeze.SBZReplicatedIntStateActor:Multicast_SetState"},
        {t = 9, what = "/Script/Starbreeze.SBZMarkerComponent:Multicast_SetMarkerState"},
        {t = 9, what = "/Script/Starbreeze.SBZAICharacter:Multicast_UpdateSuspiciousMarkers"},
        {t = 10, what = "/Script/Starbreeze.SBZAICharacter:Multicast_HideSuspiciousMarker"},
        {t = 11, what = "/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"},
        {t = 11, what = "/Script/Starbreeze.SBZMarkerManager:Multicast_RemoveMarker"},
        {t = 11, what = "/Script/Starbreeze.SBZCharacter:OnRep_BagHandleArray"},
        {t = 13, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"},
        {t = 13, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPathSpline"},
        {t = 13, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetCruisingSpeed"},
        {t = 13, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_Start"},
        {t = 13, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStarted"},
        {t = 14, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 19, what = "/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"},
        {t = 22, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentTarget"},
        {t = 22, what = "/Script/Starbreeze.SBZAICharacter:Multicast_ShowAlertedMarker"},
        {t = 24, what = "/Script/Starbreeze.SBZAICharacter:Multicast_HostageState"},
        {t = 25, what = "/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"},
        {t = 27, what = "/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetector"},
        {t = 27, what = "/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetectionData"},
        {t = 29, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEndReached"},
        {t = 29, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnPathEndReached"},
        {t = 29, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnBeginStop"},
        {t = 29, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStopped"},
        {t = 29, what = "/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"},
        {t = 29, what = "/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"},
        {t = 29, what = "/Script/Starbreeze.SBZBagItem:OnRep_BagId"},
        {t = 30, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"},
        {t = 32, what = "/Script/Starbreeze.SBZGate:Multicast_SetState"},
        {t = 33, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"},
        {t = 33, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"},
        {t = 33, what = "/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"},
        {t = 33, what = "/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"},
        {t = 34, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Client_UnblockAbility"},
        {t = 35, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"},
        {t = 36, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"},
        {t = 39, what = "/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"},
        {t = 43, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetInCover"},
        {t = 44, what = "/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"},
        {t = 57, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
        {t = 61, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineLeft"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlayerSlotId"},
        {t = 72, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"},
        {t = 72, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"},
        {t = 73, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState"},
        {t = 73, what = "/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud"},
        {t = 73, what = "event heist.loud"},
        {t = 73, what = "/Script/Starbreeze.PD3Dispatcher:Multicast_CallDispatcherByAsset"},
        {t = 73, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"},
        {t = 78, what = "/Script/Starbreeze.SBZTool:OnRep_ToolState"},
        {t = 78, what = "/Script/Starbreeze.SBZTool:Multicast_SetToolState"},
        {t = 79, what = "/Script/Starbreeze.SBZGate:Multicast_ReplicateExplosion"},
        {t = 88, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDramaActivation"},
        {t = 88, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultPhaseEndTime"},
        {t = 88, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultTimerCount"},
        {t = 88, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_ResetSpeedBuffTime"},
        {t = 93, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"},
        {t = 94, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"},
        {t = 110, what = "/Script/Starbreeze.SBZSabotagableVehicle:Multicast_SetEscortModeEnabled"},
        {t = 111, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_PushPath"},
        {t = 118, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetAssaultPhaseEndReason"},
        {t = 118, what = "/Script/Starbreeze.SBZCharacter:OnRep_Stance"},
        {t = 118, what = "/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"},
        {t = 118, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"},
        {t = 119, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnKill"},
        {t = 120, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"},
        {t = 120, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"},
        {t = 120, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildupEnded"},
        {t = 120, what = "/Script/Starbreeze.SBZCharacter:Multicast_StopRecoil"},
        {t = 121, what = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"},
        {t = 121, what = "event damage.dealt"},
        {t = 122, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"},
        {t = 122, what = "/Script/Starbreeze.SBZAICharacter:Multicast_SetVariationCategory"},
        {t = 122, what = "/Script/Starbreeze.SBZAICharacter:OnRep_VariationCategory"},
        {t = 123, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"},
        {t = 123, what = "event enemy.killed"},
        {t = 123, what = "/Script/Starbreeze.SBZCharacter:Multicast_StartTargeting"},
        {t = 123, what = "/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"},
        {t = 125, what = "/Script/Starbreeze.SBZCharacter:Multicast_StopTargeting"},
        {t = 125, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd"},
        {t = 125, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"},
        {t = 126, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"},
        {t = 127, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetPrimaryEquippableAmmoLoaded"},
        {t = 138, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"},
        {t = 139, what = "/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"},
        {t = 140, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"},
        {t = 140, what = "/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"},
        {t = 140, what = "/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"},
        {t = 140, what = "/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"},
        {t = 140, what = "/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamageNoParams"},
        {t = 143, what = "/Script/Starbreeze.SBZExplosiveLevelProp:Multicast_ReplicateExplosion"},
        {t = 150, what = "/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"},
        {t = 150, what = "/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"},
        {t = 150, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"},
        {t = 187, what = "/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetState"},
        {t = 188, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"},
        {t = 188, what = "/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetEstimatedDurationLeft"},
        {t = 188, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"},
        {t = 190, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOverHeal"},
        {t = 190, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"},
        {t = 207, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"},
        {t = 207, what = "/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"},
        {t = 212, what = "/Script/Starbreeze.SBZAerialVehicle:Multicast_SetDoorState"},
        {t = 221, what = "/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"},
        {t = 221, what = "/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"},
        {t = 221, what = "/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"},
        {t = 222, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"},
        {t = 223, what = "/Script/Starbreeze.SBZSabotagableVehicle:Multicast_SetRearDoorsState"},
        {t = 225, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip"},
        {t = 225, what = "/Script/Starbreeze.SBZGrenadeProjectile:OnRep_EquippableIndex"},
        {t = 227, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup"},
        {t = 227, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"},
        {t = 228, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"},
        {t = 228, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase"},
        {t = 228, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetMiniGameState"},
        {t = 228, what = "/Script/Starbreeze.SBZAIAbilitySystemComponent:Multicast_ApplyHurtInterrupt"},
        {t = 228, what = "/Script/Starbreeze.SBZMiniGameActor:Multicast_OnComplete"},
        {t = 229, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"},
        {t = 229, what = "/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"},
        {t = 231, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"},
        {t = 232, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"},
        {t = 251, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"},
        {t = 270, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile"},
        {t = 270, what = "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_SetGrenadeProjectileVelocity"},
        {t = 270, what = "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion"},
        {t = 272, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHostagesDemand"},
        {t = 272, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationTradeType"},
        {t = 272, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_NotifyRegroupingDramaTimeAdded"},
        {t = 274, what = "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_DestroyBreakable"},
        {t = 280, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetEncumbered"},
        {t = 285, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_RemoveEncumbered"},
        {t = 334, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmorDamageReduction"},
        {t = 341, what = "/Script/Starbreeze.SBZInteractorComponent:Client_Removed"},
        {t = 342, what = "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag"},
        {t = 342, what = "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue"},
        {t = 342, what = "event loot.secured"},
        {t = 342, what = "event bag.secured"},
        {t = 342, what = "/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics"},
        {t = 342, what = "/Script/Starbreeze.SBZObjective:Multicast_OnProgressChanged"},
        {t = 342, what = "/Script/Starbreeze.SBZSecuredBagVisualizeComponent:Multicast_AddBagType"},
        {t = 345, what = "/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"},
        {t = 345, what = "/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"},
        {t = 345, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_ForceTeleport"},
        {t = 346, what = "/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"},
        {t = 351, what = "/Script/Starbreeze.SBZAITaserMine:Multicast_ReplicateExplosion"},
        {t = 353, what = "/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"},
        {t = 357, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"},
        {t = 357, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 374, what = "/Script/Starbreeze.SBZThrowable:Multicast_DestroyBreakable"},
        {t = 397, what = "/Script/Starbreeze.SBZDestroyGroup:Multicast_DestroyActors"},
        {t = 406, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"},
        {t = 406, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"},
        {t = 412, what = "/Script/Starbreeze.SBZThrowableKnife:Multicast_FireKnife"},
        {t = 412, what = "/Script/Starbreeze.SBZThrowableKnife:Multicast_CreateImpact"},
        {t = 415, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"},
        {t = 415, what = "/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"},
        {t = 416, what = "/Script/Starbreeze.SBZPlayerState:Client_QuestChallengeCompleted"},
        {t = 417, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"},
        {t = 417, what = "event heist.completed"},
      },
    },
  },
  values = {
    bag = {
      ["road_rage/?"] = {
        bag = "?",
        first = "2026-12-14",
        heist = "road_rage",
        n = 8,
      },
    },
    character = {
      CH_Civilian_Employee_Male_01_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "civilian",
        n = 1,
        type = "civilian",
      },
      CH_Cloaker_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 2,
        type = "cloaker",
      },
      CH_Dozer_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 1,
        type = "dozer",
      },
      CH_Grenadier_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 3,
        type = "grenadier",
      },
      CH_SWAT_AR_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 21,
        type = "swat",
      },
      CH_SWAT_AR_HEAVY_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 57,
        type = "swat",
      },
      CH_SWAT_SHIELD_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 12,
        type = "shield",
      },
      CH_SWAT_SMG_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 17,
        type = "swat",
      },
      CH_SWAT_SMG_HEAVY_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 35,
        type = "swat",
      },
      CH_SWAT_Shotgun_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 20,
        type = "swat",
      },
      CH_SWAT_Shotgun_HEAVY_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 34,
        type = "swat",
      },
      CH_Sniper_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 7,
        type = "sniper",
      },
      CH_Taser_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 11,
        type = "taser",
      },
      CH_Tower_C = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "enemy",
        n = 1,
        type = "tower",
      },
    },
    difficulty = {
      ["2"] = {
        assumed = "veryhard",
        first = "2026-12-14",
        heist = "road_rage",
        n = 1,
      },
    },
    interaction = {
      SBZAICharacterInteractableComponent = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "other",
        n = 4,
      },
      SBZInteractableComponent = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "other",
        n = 38,
      },
      SBZPlayerInteractableComponent = {
        first = "2026-12-14",
        heist = "road_rage",
        kind = "other",
        n = 1,
      },
    },
    map = {
      ArmoredTransport = {
        first = "2026-12-14",
        heist = "road_rage",
        n = 1,
      },
    },
    weapon = {
      Revolver_Justicar = {
        first = "2026-12-14",
        id = "?",
        n = 14,
        overkill = false,
        path = "BP_RangedWeapon_Revolver_Justicar_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.BP_RangedWeapon_Revolver_Justicar_C_",
      },
      Shotgun_M7P = {
        first = "2026-12-14",
        id = "?",
        n = 1206,
        overkill = false,
        path = "BP_RangedWeapon_Shotgun_M7P_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.BP_RangedWeapon_Shotgun_M7P_C_2147470640",
      },
    },
  },
}
