-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (rock_the_cradle, 2026-12-14 16:06:55).
return {
  events = {
    ["bag.secured"] = {
      fields = {},
      heists = {
        rock_the_cradle = 18,
      },
      n = 18,
    },
    ["damage.dealt"] = {
      fields = {
        damage = {n = 471, types = {number = true}, values = {"90.099998474121", "108.11999511719", "90.0", "108.0", "36.586368560791", "37.914752960205"}},
        headshot = {n = 471, types = {boolean = true}, values = {"false", "true"}},
        radial = {n = 471, types = {boolean = true}, values = {"false", "true"}},
        victim = {n = 471, types = {string = true}, values = {"CH_SecurityGuard_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_SecurityGuard_C_2147431899", "CH_SecurityGuard_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_SecurityGuard_C_2147431902", "CH_SecurityGuard_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_SecurityGuard_C_2147431843", "CH_Tower_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_Tower_C_2147429431", "CH_SWAT_SHIELD_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_SWAT_SHIELD_C_2147428921", "CH_SWAT_SMG_HEAVY_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.CH_SWAT_SMG_HEAVY_C_2147428939"}},
      },
      heists = {
        rock_the_cradle = 471,
      },
      n = 471,
    },
    ["door.shot"] = {
      fields = {
        door = {n = 11, types = {string = true}, values = {"BP_Int_DoubleDoor_Wood_02_C", "BP_Int_SingleDoor_NightClub_02_C"}},
        heist = {n = 11, types = {string = true}, values = {"rock_the_cradle"}},
      },
      heists = {
        rock_the_cradle = 11,
      },
      n = 11,
    },
    ["enemy.killed"] = {
      fields = {
        enemyType = {n = 68, types = {string = true}, values = {"guard", "tower", "swat", "shield", "grenadier", "taser"}},
        explosive = {n = 68, types = {boolean = true}, values = {"false"}},
        headshot = {n = 68, types = {boolean = true}, values = {"false", "true"}},
        heist = {n = 68, types = {string = true}, values = {"rock_the_cradle"}},
        loud = {n = 68, types = {boolean = true}, values = {"false", "true"}},
        overkill = {n = 68, types = {boolean = true}, values = {"false"}},
        time = {n = 68, types = {number = true}, values = {"199.41822896153", "202.25181918964", "221.27944418043", "410.85179115087", "420.00077073649", "425.36067580432"}},
        weaponCat = {n = 68, types = {string = true}, values = {"pistol", "ar", "unknown"}},
        weaponClass = {n = 68, types = {string = true}, values = {"Pistol_S40", "AssaultRifle_CAR4", "OVK_ARGES"}},
      },
      heists = {
        rock_the_cradle = 68,
      },
      n = 68,
    },
    ["heist.completed"] = {
      fields = {
        bags = {n = 1, types = {number = true}, values = {"18"}},
        bagsCarried = {n = 1, types = {number = true}, values = {"0"}},
        civKills = {n = 1, types = {number = true}, values = {"0"}},
        civiliansAlive = {n = 1, types = {boolean = true}, values = {"false"}},
        difficulty = {n = 1, types = {string = true}, values = {"veryhard"}},
        downs = {n = 1, types = {number = true}, values = {"1"}},
        duration = {n = 1, types = {number = true}, values = {"514.0"}},
        explosiveUsed = {n = 1, types = {boolean = true}, values = {"true"}},
        heist = {n = 1, types = {string = true}, values = {"rock_the_cradle"}},
        kills = {n = 1, types = {number = true}, values = {"68"}},
        maxBagCarry = {n = 1, types = {number = true}, values = {"0"}},
        overkillUsed = {n = 1, types = {boolean = true}, values = {"false"}},
        solo = {n = 1, types = {boolean = true}, values = {"false"}},
        stealth = {n = 1, types = {boolean = true}, values = {"false"}},
        teamShots = {n = 1, types = {number = true}, values = {"2406"}},
        trades = {n = 1, types = {number = true}, values = {"0"}},
        weaponCats = {n = 1, types = {string = true}, values = {"ar,pistol,unknown"}},
      },
      heists = {
        rock_the_cradle = 1,
      },
      n = 1,
    },
    ["heist.loud"] = {
      fields = {},
      heists = {
        rock_the_cradle = 1,
      },
      n = 1,
    },
    ["interaction.completed"] = {
      fields = {
        class = {n = 56, types = {string = true}, values = {"SBZInteractableComponent", "SBZAICharacterInteractableComponent", "SBZInteractableDoorComponent", "SBZConsumableInteractableComponent"}},
        heist = {n = 56, types = {string = true}, values = {"rock_the_cradle"}},
        kind = {n = 56, types = {string = true}, values = {"other", "lockpick"}},
      },
      heists = {
        rock_the_cradle = 56,
      },
      n = 56,
    },
    ["loot.secured"] = {
      fields = {
        bag = {n = 18, types = {string = true}, values = {"?"}},
        heist = {n = 18, types = {string = true}, values = {"rock_the_cradle"}},
        value = {n = 18, types = {number = true}, values = {"0"}},
      },
      heists = {
        rock_the_cradle = 18,
      },
      n = 18,
    },
    ["player.downed"] = {
      fields = {},
      heists = {
        rock_the_cradle = 1,
      },
      n = 1,
    },
    ["player.revived"] = {
      fields = {},
      heists = {
        rock_the_cradle = 1,
      },
      n = 1,
    },
  },
  functions = {
    ["/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "ReviveEventData", type = "Struct<SBZReviveEvent>"},
      },
      samples = {
        {args = {ReviveEventData = "ScriptStruct SBZReviveEvent", self = "WBP_UI_Widget_ActionNotification_C Widget_ActionNotification"}, heist = "rock_the_cradle", t = 248},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.PD3Dispatcher:Multicast_CallDispatcherByAsset"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "CallerReason", type = "Object"},
      },
      samples = {
        {args = {CallerReason = "SBZActionNotificationAsset DA_ActionNotify_Civilian_Escaped", self = "PD3Dispatcher PD3Dispatcher"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "WBP_UI_Widget_RoomStatus_C Widget_RoomStatus"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultPhaseEndTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "EndTime", type = "Float"},
      },
      samples = {
        {args = {EndTime = "392.594", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 182},
        {args = {EndTime = "393.598", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultTimerCount"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 242,
      },
      last = "2026-12-14",
      n = 242,
      params = {
        {name = "Count", type = "Int"},
      },
      samples = {
        {args = {Count = "30", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 182},
        {args = {Count = "29", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 183},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "HeistState", type = "Enum<EPD3HeistState>"},
      },
      samples = {
        {args = {HeistState = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 26},
        {args = {HeistState = "3", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetHostagesDemand"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 70,
      },
      last = "2026-12-14",
      n = 70,
      params = {
        {name = "Count", type = "Byte"},
      },
      samples = {
        {args = {Count = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 62},
        {args = {Count = "0", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 64},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationEndTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "EndTime", type = "Float"},
      },
      samples = {
        {args = {EndTime = "272.592", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 62},
        {args = {EndTime = "287.592", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 64},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationTradeType"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {
        {name = "Type", type = "Enum<ESBZNegotiationTradeType>"},
      },
      samples = {
        {args = {Type = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 62},
        {args = {Type = "0", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 64},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.PD3HeistGameState:Multicast_SetPagerEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NetID", type = "UInt64"},
        {name = "bIsEnabled", type = "Bool"},
        {name = "bIsTimedOut", type = "Bool"},
      },
      samples = {
        {args = {NetID = "2294", bIsEnabled = "false", bIsTimedOut = "false", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 250},
        {args = {NetID = "2274", bIsEnabled = "false", bIsTimedOut = "false", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 250},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 64,
      },
      last = "2026-12-14",
      n = 64,
      params = {
        {name = "EvadeType", type = "Enum<ESBZEvadeType>"},
        {name = "Montage", type = "Object"},
      },
      samples = {
        {args = {EvadeType = "2", Montage = "AnimMontage AM_Cop_Cbt_Hg2H_Std_Evade_L_Slow_TP_01", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431840"}, heist = "rock_the_cradle", t = 35},
        {args = {EvadeType = "2", Montage = "AnimMontage AM_Cop_Cbt_Hg2H_Std_Evade_L_Slow_TP_01", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 136,
      },
      last = "2026-12-14",
      n = 136,
      params = {
        {name = "LifeActionSlot", type = "Object"},
      },
      samples = {
        {args = {LifeActionSlot = "SBZLifeActionSlot SBZLifeActionSlot", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 0},
        {args = {LifeActionSlot = "SBZLifeActionSlot SBZLifeActionSlot", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1749,
      },
      last = "2026-12-14",
      n = 1749,
      params = {
        {name = "NewTarget", type = "Object"},
      },
      samples = {
        {args = {NewTarget = "CH_Chains_C CH_Chains_C_2147432293", self = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190"}, heist = "rock_the_cradle", t = 17},
        {args = {NewTarget = "CH_Chains_C CH_Chains_C_2147432293", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 17},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetInCover"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 718,
      },
      last = "2026-12-14",
      n = 718,
      params = {
        {name = "bInIsInCover", type = "Bool"},
      },
      samples = {
        {args = {bInIsInCover = "true", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 28},
        {args = {bInIsInCover = "false", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 225,
      },
      last = "2026-12-14",
      n = 225,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 0},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_HideSuspiciousMarker"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {},
      samples = {
        {args = {self = "CH_Civilian_01_C CH_Civilian_01_C_2147434642"}, heist = "rock_the_cradle", t = 17},
        {args = {self = "CH_Civilian_01_C CH_Civilian_01_C_2147434599"}, heist = "rock_the_cradle", t = 17},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_HostageState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 693,
      },
      last = "2026-12-14",
      n = 693,
      params = {
        {name = "InHostageState", type = "Byte"},
      },
      samples = {
        {args = {InHostageState = "2", self = "CH_Civilian_01_C CH_Civilian_01_C_2147434456"}, heist = "rock_the_cradle", t = 23},
        {args = {InHostageState = "2", self = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434704"}, heist = "rock_the_cradle", t = 23},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 502,
      },
      last = "2026-12-14",
      n = 502,
      params = {
        {name = "RepCategory", type = "Enum<ESBZAIBehaviorCategory>"},
      },
      samples = {
        {args = {RepCategory = "1", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 0},
        {args = {RepCategory = "1", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_SetVariationCategory"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "Category", type = "Enum<ESBZAICharacterVariationCategory>"},
      },
      samples = {
        {args = {Category = "2", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147429251"}, heist = "rock_the_cradle", t = 228},
        {args = {Category = "2", self = "CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147429247"}, heist = "rock_the_cradle", t = 228},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_ShowAlertedMarker"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 102,
      },
      last = "2026-12-14",
      n = 102,
      params = {
        {name = "DetectedActor", type = "Object"},
      },
      samples = {
        {args = {DetectedActor = "CH_Chains_C CH_Chains_C_2147432293", self = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190"}, heist = "rock_the_cradle", t = 17},
        {args = {DetectedActor = "CH_Chains_C CH_Chains_C_2147432293", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 17},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_Surrender"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147434892"}, heist = "rock_the_cradle", t = 51},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147434889"}, heist = "rock_the_cradle", t = 52},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_UpdateSuspiciousMarkers"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1536,
      },
      last = "2026-12-14",
      n = 1536,
      params = {
        {name = "DetectedPlayers", type = "Array"},
      },
      samples = {
        {args = {DetectedPlayers = "userdata", self = "CH_Civilian_01_C CH_Civilian_01_C_2147434562"}, heist = "rock_the_cradle", t = 16},
        {args = {DetectedPlayers = "userdata", self = "CH_Civilian_01_C CH_Civilian_01_C_2147434642"}, heist = "rock_the_cradle", t = 16},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 204,
      },
      last = "2026-12-14",
      n = 204,
      params = {},
      samples = {
        {args = {self = "CH_Tower_C CH_Tower_C_2147429431"}, heist = "rock_the_cradle", t = 212},
        {args = {self = "CH_Dozer_C CH_Dozer_C_2147429406"}, heist = "rock_the_cradle", t = 216},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {},
      samples = {
        {args = {self = "CH_Cloaker_C CH_Cloaker_C_2147429428"}, heist = "rock_the_cradle", t = 220},
        {args = {self = "CH_Cloaker_C CH_Cloaker_C_2147429428"}, heist = "rock_the_cradle", t = 222},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_VariationCategory"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_SWAT_SHIELD_C CH_SWAT_SHIELD_C_2147429229"}, heist = "rock_the_cradle", t = 228},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147426156"}, heist = "rock_the_cradle", t = 385},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147425356"}, heist = "rock_the_cradle", t = 397},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147426156"}, heist = "rock_the_cradle", t = 376},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147425356"}, heist = "rock_the_cradle", t = 391},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147426156"}, heist = "rock_the_cradle", t = 360},
        {args = {self = "BP_DeliveryDrone_C BP_DeliveryDrone_C_2147425356"}, heist = "rock_the_cradle", t = 383},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDrone:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {},
      samples = {
        {args = {self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147427723"}, heist = "rock_the_cradle", t = 292},
        {args = {self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147427739"}, heist = "rock_the_cradle", t = 298},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDrone:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 45,
      },
      last = "2026-12-14",
      n = 45,
      params = {
        {name = "NewTarget", type = "Object"},
      },
      samples = {
        {args = {NewTarget = "CH_Dallas_C CH_Dallas_C_2147432027", self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147427739"}, heist = "rock_the_cradle", t = 284},
        {args = {NewTarget = "CH_Fool_C CH_Fool_C_2147432378", self = "BP_Moon_Gun_C BP_Moon_Gun_C_2147427723"}, heist = "rock_the_cradle", t = 286},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIDrone:Multicast_TelegraphAttack"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bInIsTelegraphingAttack", type = "Bool"},
      },
      samples = {
        {args = {bInIsTelegraphingAttack = "true", self = "BP_Moon_Tactical_C BP_Moon_Tactical_C_2147427668"}, heist = "rock_the_cradle", t = 302},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "AITaserBattery_C AITaserBattery"}, heist = "rock_the_cradle", t = 270},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZAIGrenadeBelt SBZAIGrenadeBelt"}, heist = "rock_the_cradle", t = 302},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {},
      samples = {
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "rock_the_cradle", t = 245},
        {args = {self = "SBZAIShield SBZAIShield"}, heist = "rock_the_cradle", t = 268},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 25,
      },
      last = "2026-12-14",
      n = 25,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "110", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "rock_the_cradle", t = 239},
        {args = {NewCurrentValue = "20", self = "SBZAIShieldAttributeSet SBZAIShieldAttributeSet"}, heist = "rock_the_cradle", t = 245},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAITaserMine:Multicast_OnWalkedOnTarget"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OtherActor", type = "Object"},
      },
      samples = {
        {args = {OtherActor = "CH_Fool_C CH_Fool_C_2147432378", self = "BP_TaserMine_C BP_TaserMine_C_2147428385"}, heist = "rock_the_cradle", t = 365},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAITowerSpecialComponent:OnRep_RefractorShield"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldRefractorShield", type = "Object"},
      },
      samples = {
        {args = {OldRefractorShield = "userdata", self = "SBZAITowerSpecialComponent SBZAITowerSpecial"}, heist = "rock_the_cradle", t = 281},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "AITaserBattery_C AITaserBattery"}, heist = "rock_the_cradle", t = 270},
        {args = {self = "SBZAIGrenadeBelt SBZAIGrenadeBelt"}, heist = "rock_the_cradle", t = 302},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "rock_the_cradle", t = 270},
        {args = {NewCurrentValue = "139.200", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "rock_the_cradle", t = 302},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "rock_the_cradle", t = 234},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "rock_the_cradle", t = 242},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ApplyHurtReaction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "HurtReactionPrediction", type = "Struct<SBZHurtReactionPrediction>"},
      },
      samples = {
        {args = {HurtReactionPrediction = "ScriptStruct SBZHurtReactionPrediction", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 458},
        {args = {HurtReactionPrediction = "ScriptStruct SBZHurtReactionPrediction", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 463},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_EnterVolumeDamage"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 80,
      },
      last = "2026-12-14",
      n = 80,
      params = {
        {name = "NetID", type = "UInt64"},
      },
      samples = {
        {args = {NetID = "33", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 238},
        {args = {NetID = "3280", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 243},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ExitVolumeDamage"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 46,
      },
      last = "2026-12-14",
      n = 46,
      params = {
        {name = "NetID", type = "UInt64"},
      },
      samples = {
        {args = {NetID = "33", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 239},
        {args = {NetID = "33", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 250},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 401},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 403},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2996,
      },
      last = "2026-12-14",
      n = 2996,
      params = {
        {name = "TargetData", type = "Struct<SBZProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 18},
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectileSentry"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1014,
      },
      last = "2026-12-14",
      n = 1014,
      params = {
        {name = "TargetData", type = "Struct<SBZProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 241},
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 241},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 131,
      },
      last = "2026-12-14",
      n = 131,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 419},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 421},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildupEnded"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 537,
      },
      last = "2026-12-14",
      n = 537,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 18},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 436,
      },
      last = "2026-12-14",
      n = 436,
      params = {},
      samples = {
        {args = {self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 187},
        {args = {self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 187},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 16},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 20},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_Melee"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {
        {name = "TargetData", type = "Struct<SBZMeleeTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZMeleeTargetData", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 312},
        {args = {TargetData = "ScriptStruct SBZMeleeTargetData", self = "SBZAIAbilitySystemComponent SBZAbilitySystemComponent"}, heist = "rock_the_cradle", t = 313},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ShoveHumanShield"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "ActorMultiHitResult", type = "Struct<SBZActorMultiHitResult>"},
      },
      samples = {
        {args = {ActorMultiHitResult = "ScriptStruct SBZActorMultiHitResult", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 35},
        {args = {ActorMultiHitResult = "ScriptStruct SBZActorMultiHitResult", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 504},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagItem:OnRep_BagId"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 43,
      },
      last = "2026-12-14",
      n = 43,
      params = {},
      samples = {
        {args = {self = "BP_HelicopterCageBag_C BP_HelicopterCageBag_C_2147430063"}, heist = "rock_the_cradle", t = 76},
        {args = {self = "BP_HelicopterCageBag_C BP_HelicopterCageBag_C_2147430054"}, heist = "rock_the_cradle", t = 77},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 86,
      },
      last = "2026-12-14",
      n = 86,
      params = {
        {name = "BagId", type = "Int"},
        {name = "Actor", type = "Object"},
      },
      samples = {
        {args = {Actor = "userdata", BagId = "24", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 76},
        {args = {Actor = "userdata", BagId = "25", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 77},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "BagId", type = "Int"},
        {name = "BagType", type = "Object"},
      },
      samples = {
        {args = {BagId = "24", BagType = "SBZBagType DA_CageBag", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 76},
        {args = {BagId = "25", BagType = "SBZBagType DA_CageBag", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 77},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "10", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 513},
        {args = {BagId = "23", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 513},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "26", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 180},
        {args = {BagId = "25", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 181},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_SecureBag"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 36,
      },
      last = "2026-12-14",
      n = 36,
      params = {
        {name = "BagId", type = "Int"},
        {name = "bClearClaim", type = "Bool"},
        {name = "bIsMissionEndCarried", type = "Bool"},
      },
      samples = {
        {args = {BagId = "8", bClearClaim = "true", bIsMissionEndCarried = "false", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 225},
        {args = {BagId = "8", bClearClaim = "true", bIsMissionEndCarried = "false", self = "SBZBagManager BagManager"}, heist = "rock_the_cradle", t = 225},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetEstimatedDurationLeft"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InDurationLeft", type = "Float"},
      },
      samples = {
        {args = {InDurationLeft = "60", self = "BP_PocketDrill_C BP_PocketDrill2_2"}, heist = "rock_the_cradle", t = 28},
        {args = {InDurationLeft = "15.412", self = "BP_PocketDrill_C BP_PocketDrill2_2"}, heist = "rock_the_cradle", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewState", type = "Enum<ESBZBreachingEquipmentState>"},
      },
      samples = {
        {args = {NewState = "3", self = "BP_PocketDrill_C BP_PocketDrill2_2"}, heist = "rock_the_cradle", t = 26},
        {args = {NewState = "4", self = "BP_PocketDrill_C BP_PocketDrill2_2"}, heist = "rock_the_cradle", t = 73},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2043,
      },
      last = "2026-12-14",
      n = 2043,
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
        {args = {BoneName = "str \"Hips\"", Damage = "90.100", DamageCauser = "BP_RangedWeapon_Pistol_S40_C BP_RangedWeapon_Pistol_S40_C_2147432117", DamageType = "SBZBulletDamageType Default__SBZBulletDamageType", DamagedActor = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147435300", ShotFromDirection = "ScriptStruct Vector", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 18},
        {args = {BoneName = "str \"LeftForeArm\"", Damage = "90.100", DamageCauser = "BP_RangedWeapon_Pistol_S40_C BP_RangedWeapon_Pistol_S40_C_2147432117", DamageType = "SBZBulletDamageType Default__SBZBulletDamageType", DamagedActor = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "BP_PlayerController_C BP_PlayerController_C_2147435300", ShotFromDirection = "ScriptStruct Vector", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 109,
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
        {args = {Damage = "10.753", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_Empress_C CH_Empress_C_2147432084", HitInfos = "userdata", InstigatedBy = "userdata", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 234},
        {args = {Damage = "544.311", DamageCauser = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865", DamageType = "DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C", DamagedActor = "CH_Dozer_C CH_Dozer_C_2147429406", HitInfos = "userdata", InstigatedBy = "userdata", Origin = "ScriptStruct Vector", Params = "ScriptStruct RadialDamageParams", self = "CH_Dozer_C CH_Dozer_C_2147429406"}, heist = "rock_the_cradle", t = 234},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "bIsHeavy", type = "Bool"},
        {name = "InAnimationIndex", type = "Int"},
      },
      samples = {
        {args = {InAnimationIndex = "-1", bIsHeavy = "false", self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 44},
        {args = {InAnimationIndex = "-1", bIsHeavy = "false", self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 44},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 45},
        {args = {self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 500},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 59,
      },
      last = "2026-12-14",
      n = 59,
      params = {},
      samples = {
        {args = {self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 163},
        {args = {self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 163},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 59,
      },
      last = "2026-12-14",
      n = 59,
      params = {},
      samples = {
        {args = {self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 163},
        {args = {self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 163},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_HumanShieldInstigatorSlotReached"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 33},
        {args = {self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 500},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 394,
      },
      last = "2026-12-14",
      n = 394,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 19},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnPickupCarryActor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NetID", type = "UInt64"},
      },
      samples = {
        {args = {NetID = "24", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 33},
        {args = {NetID = "7184", self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 500},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnThrowCarryActor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NetID", type = "UInt64"},
        {name = "bInIsCarriedLastHitByIgnored", type = "Bool"},
      },
      samples = {
        {args = {NetID = "24", bInIsCarriedLastHitByIgnored = "false", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 35},
        {args = {NetID = "7184", bInIsCarriedLastHitByIgnored = "false", self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 504},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewPlaceableIndex", type = "Int"},
      },
      samples = {
        {args = {NewPlaceableIndex = "0", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 0},
        {args = {NewPlaceableIndex = "0", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 181,
      },
      last = "2026-12-14",
      n = 181,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 0},
        {args = {NewThrowableIndex = "0", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetEnableRandomMeshScale"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "bInEnableRandomMeshScale", type = "Bool"},
      },
      samples = {
        {args = {bInEnableRandomMeshScale = "true", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 0},
        {args = {bInEnableRandomMeshScale = "true", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431843"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 964,
      },
      last = "2026-12-14",
      n = 964,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "1", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 0},
        {args = {InEquipStateAndIndex = "1", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431899"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 69,
      },
      last = "2026-12-14",
      n = 69,
      params = {
        {name = "bIsMarked", type = "Bool"},
      },
      samples = {
        {args = {bIsMarked = "true", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147428985"}, heist = "rock_the_cradle", t = 260},
        {args = {bIsMarked = "false", self = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147428985"}, heist = "rock_the_cradle", t = 260},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetStance"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 210,
      },
      last = "2026-12-14",
      n = 210,
      params = {
        {name = "NewStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {NewStance = "5", self = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190"}, heist = "rock_the_cradle", t = 17},
        {args = {NewStance = "4", self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 17},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StartTargeting"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 375,
      },
      last = "2026-12-14",
      n = 375,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 21},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 32},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StopRecoil"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 665,
      },
      last = "2026-12-14",
      n = 665,
      params = {
        {name = "bWasCancelled", type = "Bool"},
      },
      samples = {
        {args = {bWasCancelled = "false", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 18},
        {args = {bWasCancelled = "false", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_StopTargeting"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 375,
      },
      last = "2026-12-14",
      n = 375,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431902"}, heist = "rock_the_cradle", t = 22},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_BagHandleArray"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 74,
      },
      last = "2026-12-14",
      n = 74,
      params = {
        {name = "OldBagHandleArray", type = "Array"},
      },
      samples = {
        {args = {OldBagHandleArray = "userdata", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 151},
        {args = {OldBagHandleArray = "userdata", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 161},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {OldThrowableIndex = "-1", self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 0},
        {args = {OldThrowableIndex = "-1", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_RandomMeshScaleEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431846"}, heist = "rock_the_cradle", t = 0},
        {args = {self = "CH_SecurityGuard_C CH_SecurityGuard_C_2147431843"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 227,
      },
      last = "2026-12-14",
      n = 227,
      params = {},
      samples = {
        {args = {self = "CH_Empress_C CH_Empress_C_2147432084"}, heist = "rock_the_cradle", t = 0},
        {args = {self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Stance"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 219,
      },
      last = "2026-12-14",
      n = 219,
      params = {
        {name = "InStance", type = "Enum<ESBZCharacterStance>"},
      },
      samples = {
        {args = {InStance = "0", self = "CH_ArmedCop_C CH_ArmedCop_C_2147430158"}, heist = "rock_the_cradle", t = 62},
        {args = {InStance = "0", self = "CH_ArmedCop_C CH_ArmedCop_C_2147430155"}, heist = "rock_the_cradle", t = 62},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCuttableComponent:OnRep_CuttableState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZCuttableComponent SBZCuttableComponent"}, heist = "rock_the_cradle", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDestroyGroup:Multicast_DestroyActors"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZDestroyGroup SBZDestroyGroup_1"}, heist = "rock_the_cradle", t = 92},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDialogManager:Multicast_PlayDialog"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "DialogDataAsset", type = "Object"},
        {name = "Performers", type = "Array"},
        {name = "DialogInstigator", type = "Object"},
        {name = "bCanBeQueued", type = "Bool"},
      },
      samples = {
        {args = {DialogDataAsset = "SBZDialogDataAsset sha_lvl03_01", DialogInstigator = "userdata", Performers = "userdata", bCanBeQueued = "false", self = "SBZDialogManager SBZDialogManager"}, heist = "rock_the_cradle", t = 3},
        {args = {DialogDataAsset = "SBZDialogDataAsset npc_lvl03_03", DialogInstigator = "userdata", Performers = "userdata", bCanBeQueued = "false", self = "SBZDialogManager SBZDialogManager"}, heist = "rock_the_cradle", t = 3},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDisplayCase:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewState", type = "Enum<ESBZDisplayCaseState>"},
      },
      samples = {
        {args = {NewState = "5", self = "BP_SmallArtDisplayCase_C BP_SmallArtDisplayCase_2"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDisplayCase:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldState", type = "Enum<ESBZDisplayCaseState>"},
      },
      samples = {
        {args = {OldState = "1", self = "BP_SmallArtDisplayCase_C BP_SmallArtDisplayCase_2"}, heist = "rock_the_cradle", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 44,
      },
      last = "2026-12-14",
      n = 44,
      params = {},
      samples = {
        {args = {self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147431894"}, heist = "rock_the_cradle", t = 0},
        {args = {self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147431891"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZExplosiveLevelProp:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_FireExtinguisher_01_Gas_C FireAlarm_38"}, heist = "rock_the_cradle", t = 238},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_FireExtinguisher_Foam_C BP_FireExtinguisher_01_Foam6_22"}, heist = "rock_the_cradle", t = 238},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamage"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "ImpactLocation", type = "Struct<Vector>"},
        {name = "ImpactNormal", type = "Struct<Vector>"},
      },
      samples = {
        {args = {ImpactLocation = "ScriptStruct Vector", ImpactNormal = "ScriptStruct Vector", self = "BP_FireExtinguisher_Foam_C BP_FireExtinguisher_01_Foam4_11"}, heist = "rock_the_cradle", t = 349},
        {args = {ImpactLocation = "ScriptStruct Vector", ImpactNormal = "ScriptStruct Vector", self = "BP_FireExtinguisher_01_Gas_C FireAlarm_32"}, heist = "rock_the_cradle", t = 430},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamageNoParams"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {},
      samples = {
        {args = {self = "BP_FireExtinguisher_Foam_C BP_FireExtinguisher_01_Foam6_22"}, heist = "rock_the_cradle", t = 234},
        {args = {self = "BP_FireExtinguisher_01_Gas_C FireAlarm_38"}, heist = "rock_the_cradle", t = 234},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasGrenade:Multicast_ReplicateExplosionLocation"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "Location", type = "Struct<Vector_NetQuantize>"},
      },
      samples = {
        {args = {Location = "ScriptStruct Vector_NetQuantize", self = "BP_Throwable_SmokeGrenade_C BP_Throwable_SmokeGrenade_C_2147429059"}, heist = "rock_the_cradle", t = 243},
        {args = {Location = "ScriptStruct Vector_NetQuantize", self = "BP_Throwable_GasGrenade_C BP_Throwable_GasGrenade_C_2147427746"}, heist = "rock_the_cradle", t = 288},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasVolumeComponent:Multicast_Init"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {},
      samples = {
        {args = {self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "rock_the_cradle", t = 238},
        {args = {self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "rock_the_cradle", t = 243},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGasVolumeComponent:Multicast_SetRadius"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 14,
      },
      last = "2026-12-14",
      n = 14,
      params = {
        {name = "Radius", type = "Float"},
      },
      samples = {
        {args = {Radius = "300", self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "rock_the_cradle", t = 238},
        {args = {Radius = "660.000", self = "SBZGasVolumeComponent SBZGasVolumeComponent"}, heist = "rock_the_cradle", t = 243},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 32,
      },
      last = "2026-12-14",
      n = 32,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Ext_DoubleDoor_Glass_01_C BP_Mkp_Int_Door_01_Double_double_hinge3"}, heist = "rock_the_cradle", t = 5},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor34"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 47,
      },
      last = "2026-12-14",
      n = 47,
      params = {
        {name = "InState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {InState = "1", self = "BP_Ext_DoubleDoor_Glass_01_C BP_Mkp_Int_Door_01_Double_double_hinge3"}, heist = "rock_the_cradle", t = 5},
        {args = {InState = "0", self = "BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor34"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "OldState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {OldState = "4", self = "BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor31"}, heist = "rock_the_cradle", t = 94},
        {args = {OldState = "4", self = "BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor28"}, heist = "rock_the_cradle", t = 95},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bInIsExplodedOnEnemy", type = "Bool"},
        {name = "InLocation", type = "Struct<Vector_NetQuantize>"},
      },
      samples = {
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "false", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865"}, heist = "rock_the_cradle", t = 234},
        {args = {InLocation = "ScriptStruct Vector_NetQuantize", bInIsExplodedOnEnemy = "false", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147428981"}, heist = "rock_the_cradle", t = 269},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865"}, heist = "rock_the_cradle", t = 234},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147428403"}, heist = "rock_the_cradle", t = 261},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 60,
      },
      last = "2026-12-14",
      n = 60,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147424966"}, heist = "rock_the_cradle", t = 401},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "BP_PlayerGrenadeProjectileCluster_C BP_PlayerGrenadeProjectileCluster_C_2147424964"}, heist = "rock_the_cradle", t = 401},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:Multicast_SetGrenadeProjectileVelocity"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 60,
      },
      last = "2026-12-14",
      n = 60,
      params = {
        {name = "ProjectileDirection", type = "Struct<Vector_NetQuantizeNormal>"},
      },
      samples = {
        {args = {ProjectileDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147424966"}, heist = "rock_the_cradle", t = 401},
        {args = {ProjectileDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_PlayerGrenadeProjectileCluster_C BP_PlayerGrenadeProjectileCluster_C_2147424961"}, heist = "rock_the_cradle", t = 401},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGrenadeProjectile:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 70,
      },
      last = "2026-12-14",
      n = 70,
      params = {},
      samples = {
        {args = {self = "BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147424966"}, heist = "rock_the_cradle", t = 398},
        {args = {self = "BP_PlayerGrenadeProjectileCluster_C BP_PlayerGrenadeProjectileCluster_C_2147424964"}, heist = "rock_the_cradle", t = 398},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "InBagSecured", type = "Object"},
        {name = "ReturnValue", type = "Int"},
      },
      samples = {
        {args = {InBagSecured = "34542", ReturnValue = "SBZBagType DA_PaintingBagType_LowValue", self = "WBP_HUD_SecureInformation_C SecureInformation"}, heist = "rock_the_cradle", t = 225},
        {args = {InBagSecured = "34542", ReturnValue = "SBZBagType DA_PaintingBagType_LowValue", self = "WBP_HUD_SecureInformation_C SecureInformation"}, heist = "rock_the_cradle", t = 228},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZHackableActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewState", type = "Enum<ESBZHackableActorState>"},
      },
      samples = {
        {args = {NewState = "6", self = "BP_HackableNetworkBox_NoActiveWaypoint_C BP_HackableNetworkBox_2"}, heist = "rock_the_cradle", t = 251},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 405,
      },
      last = "2026-12-14",
      n = 405,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "false", self = "SBZAICharacterInteractableComponent SBZInteractableComponent"}, heist = "rock_the_cradle", t = 19},
        {args = {bEnabled = "false", self = "SBZAICharacterInteractableComponent SBZInteractableComponent"}, heist = "rock_the_cradle", t = 22},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 38,
      },
      last = "2026-12-14",
      n = 38,
      params = {
        {name = "bOldInteractionEnabled", type = "Bool"},
      },
      samples = {
        {args = {bOldInteractionEnabled = "false", self = "SBZInteractableComponent DoorInteractable_1"}, heist = "rock_the_cradle", t = 9},
        {args = {bOldInteractionEnabled = "false", self = "SBZInteractableComponent DoorInteractable_1"}, heist = "rock_the_cradle", t = 9},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableDoor:HandleBreachPropDamageHits"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {
        {name = "PoolComponent", type = "Object"},
        {name = "Hits", type = "Int"},
        {name = "bDoCosmetics", type = "Bool"},
        {name = "DamageContext", type = "Struct<SBZPropDamageContext>"},
      },
      samples = {
        {args = {DamageContext = "ScriptStruct SBZPropDamageContext", Hits = "1", PoolComponent = "BoxComponent BreachBox_A", bDoCosmetics = "true", self = "BP_Int_DoubleDoor_Wood_02_C BP_Ext_DoubleDoor_Contemporary_4"}, heist = "rock_the_cradle", t = 214},
        {args = {DamageContext = "ScriptStruct SBZPropDamageContext", Hits = "0", PoolComponent = "BoxComponent BreachBox_A", bDoCosmetics = "true", self = "BP_Int_DoubleDoor_Wood_02_C BP_Ext_DoubleDoor_Contemporary_4"}, heist = "rock_the_cradle", t = 217},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableGate:OnRep_IsMinigameIgnored"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bOldIsMinigameIgnored", type = "Bool"},
      },
      samples = {
        {args = {bOldIsMinigameIgnored = "true", self = "BP_Int_SingleDoor_Reinforced_Industrial_01_C BP_DoorRoomBL"}, heist = "rock_the_cradle", t = 16},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Client_Removed"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "Id", type = "Int"},
      },
      samples = {
        {args = {Id = "11", Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 65},
        {args = {Id = "34", Interaction = "SBZInteractableComponent Interactable", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 308},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "Id", type = "Int"},
      },
      samples = {
        {args = {Id = "4", Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 48},
        {args = {Id = "5", Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 55},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "Interaction", type = "Object"},
      },
      samples = {
        {args = {Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 41},
        {args = {Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 65},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 456,
      },
      last = "2026-12-14",
      n = 456,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "bIsInstant", type = "Bool"},
      },
      samples = {
        {args = {Interaction = "SBZInteractableComponent ActivationInteraction", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 28},
        {args = {Interaction = "SBZInteractableComponent ActivationInteraction", bIsInstant = "false", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 28},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 216,
      },
      last = "2026-12-14",
      n = 216,
      params = {
        {name = "Interaction", type = "Object"},
        {name = "InModeIndex", type = "Int8"},
      },
      samples = {
        {args = {InModeIndex = "0", Interaction = "SBZInteractableComponent ActivationInteraction", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 27},
        {args = {InModeIndex = "1", Interaction = "SBZAICharacterInteractableComponent SBZInteractableComponent", self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 216,
      },
      last = "2026-12-14",
      n = 216,
      params = {},
      samples = {
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 28},
        {args = {self = "SBZPlayerInteractorComponent Interactor"}, heist = "rock_the_cradle", t = 29},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerComponent:Multicast_SetMarkerState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 42,
      },
      last = "2026-12-14",
      n = 42,
      params = {
        {name = "RepMarkerState", type = "Enum<ESBZMarkerState>"},
      },
      samples = {
        {args = {RepMarkerState = "0", self = "SBZMarkerComponent SBZMarkerComponent"}, heist = "rock_the_cradle", t = 16},
        {args = {RepMarkerState = "0", self = "SBZMarkerComponent SBZMarkerComponent"}, heist = "rock_the_cradle", t = 16},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerManager:Multicast_AddMarker"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "ID", type = "UInt32"},
        {name = "MarkerAsset", type = "Object"},
        {name = "Translation", type = "Struct<Vector>"},
        {name = "WaypointVolume", type = "Object"},
        {name = "DataObject", type = "Object"},
      },
      samples = {
        {args = {DataObject = "SBZWaypoint SBZWaypointQuestionMark", ID = "0", MarkerAsset = "SBZMarkerDataAsset DA_Waypoint_Questionmark", Translation = "ScriptStruct Vector", WaypointVolume = "userdata", self = "SBZMarkerManager SBZMarkerManager"}, heist = "rock_the_cradle", t = 89},
        {args = {DataObject = "SBZWaypoint SBZWaypointVaultDoor", ID = "1", MarkerAsset = "SBZMarkerDataAsset DA_Waypoint_GenericLook", Translation = "ScriptStruct Vector", WaypointVolume = "userdata", self = "SBZMarkerManager SBZMarkerManager"}, heist = "rock_the_cradle", t = 116},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMarkerManager:Multicast_RemoveMarker"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "ID", type = "UInt32"},
      },
      samples = {
        {args = {ID = "0", self = "SBZMarkerManager SBZMarkerManager"}, heist = "rock_the_cradle", t = 101},
        {args = {ID = "1", self = "SBZMarkerManager SBZMarkerManager"}, heist = "rock_the_cradle", t = 121},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZPlayerMeleeComponent SBZMeleeComponent"}, heist = "rock_the_cradle", t = 44},
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "SBZPlayerMeleeComponent SBZMeleeComponent"}, heist = "rock_the_cradle", t = 45},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMiniGameActor:Multicast_OnComplete"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_Safe_01_C BP_Safe_01_2"}, heist = "rock_the_cradle", t = 147},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMiniGameComponent:Multicast_ActivateMiniGame"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Character", type = "Object"},
      },
      samples = {
        {args = {Character = "CH_Chains_C CH_Chains_C_2147432293", self = "SBZMiniGameComponent SBZMiniGameComponent"}, heist = "rock_the_cradle", t = 107},
        {args = {Character = "CH_Chains_C CH_Chains_C_2147432293", self = "SBZMiniGameComponent SBZMiniGameComponent"}, heist = "rock_the_cradle", t = 113},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "InOutArray", type = "Array"},
      },
      samples = {
        {args = {InOutArray = "userdata", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 225},
        {args = {InOutArray = "userdata", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 225},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "RequestData", type = "Struct<SBZEndMissionRequestData>"},
      },
      samples = {
        {args = {RequestData = "ScriptStruct SBZEndMissionRequestData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 513},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
      },
      samples = {
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 516},
        {args = {InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 516},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetAssaultPhaseEndReason"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InPhase", type = "Enum<EPD3AssaultPhase>"},
        {name = "InReason", type = "Enum<EPD3PhaseTransitionReason>"},
      },
      samples = {
        {args = {InPhase = "1", InReason = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 212},
        {args = {InPhase = "2", InReason = "1", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 213},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 295,
      },
      last = "2026-12-14",
      n = 295,
      params = {
        {name = "NewDrama", type = "Float"},
        {name = "RequestedDrama", type = "Float"},
      },
      samples = {
        {args = {NewDrama = "0.027", RequestedDrama = "0.027", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 222},
        {args = {NewDrama = "0.025", RequestedDrama = "0.025", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 227},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDramaActivation"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewActivationData", type = "Struct<PD3DramaActivationData>"},
      },
      samples = {
        {args = {NewActivationData = "ScriptStruct PD3DramaActivationData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 182},
        {args = {NewActivationData = "ScriptStruct PD3DramaActivationData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewTime", type = "Int"},
      },
      samples = {
        {args = {NewTime = "3", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 26},
        {args = {NewTime = "2", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 508},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "InPlayersInVolume", type = "Byte"},
        {name = "InTotal", type = "Byte"},
      },
      samples = {
        {args = {InPlayersInVolume = "1", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 463},
        {args = {InPlayersInVolume = "2", InTotal = "4", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 471},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InMissionResultData", type = "Struct<SBZEndMissionResultData>"},
        {name = "InHumanShieldInstigatorAmount", type = "Int"},
      },
      samples = {
        {args = {InHumanShieldInstigatorAmount = "0", InMissionResultData = "ScriptStruct SBZEndMissionResultData", self = "BP_HeistGameState_C BP_HeistGameState_C_2147435210"}, heist = "rock_the_cradle", t = 513},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModifiableTimer:Multicast_SetTimerState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewState", type = "Enum<ESBZTimerState>"},
      },
      samples = {
        {args = {NewState = "1", self = "SBZModifiableTimer SBZModifiableTimer_EscapeVanDelay"}, heist = "rock_the_cradle", t = 26},
        {args = {NewState = "4", self = "SBZModifiableTimer SBZModifiableTimer_EscapeVanDelay"}, heist = "rock_the_cradle", t = 66},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModuleActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewState", type = "Enum<ESBZModuleActorState>"},
      },
      samples = {
        {args = {NewState = "2", self = "BP_DigitalKeyReader_C BP_DigitalKeyReader_2"}, heist = "rock_the_cradle", t = 26},
        {args = {NewState = "2", self = "BP_Keypad_C BP_KeypadVaultBL"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_BlueKeycardReader_C BP_KeycardReader_SecRoomTR"}, heist = "rock_the_cradle", t = 97},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:Multicast_OnProgressChanged"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {
        {name = "NewProgress", type = "Int"},
      },
      samples = {
        {args = {NewProgress = "1", self = "SBZObjective SBZObjective_LOUD_AssembleCage_withAmount"}, heist = "rock_the_cradle", t = 180},
        {args = {NewProgress = "2", self = "SBZObjective SBZObjective_LOUD_AssembleCage_withAmount"}, heist = "rock_the_cradle", t = 181},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZObjective:Multicast_OnStateChanged"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 32,
      },
      last = "2026-12-14",
      n = 32,
      params = {
        {name = "NewState", type = "Enum<ESBZObjectiveState>"},
      },
      samples = {
        {args = {NewState = "1", self = "SBZObjective SBZObjective_EnterNC"}, heist = "rock_the_cradle", t = 1},
        {args = {NewState = "3", self = "SBZObjective SBZObjective_EnterNC"}, heist = "rock_the_cradle", t = 7},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147434513"}, heist = "rock_the_cradle", t = 516},
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147434513"}, heist = "rock_the_cradle", t = 516},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 105,
      },
      last = "2026-12-14",
      n = 105,
      params = {
        {name = "NewActiveReplicated", type = "Object"},
      },
      samples = {
        {args = {NewActiveReplicated = "SBZOutlineAsset DA_MarkedEnemy", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "rock_the_cradle", t = 268},
        {args = {NewActiveReplicated = "userdata", self = "SBZOutlineComponent SBZOutlineComponent"}, heist = "rock_the_cradle", t = 268},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1043,
      },
      last = "2026-12-14",
      n = 1043,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "254.540", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 22},
        {args = {NewCurrentValue = "260", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 28},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmorDamageReduction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 9,
      },
      last = "2026-12-14",
      n = 9,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "0.100", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 422},
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 446},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1447,
      },
      last = "2026-12-14",
      n = 1447,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "34.900", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "rock_the_cradle", t = 18},
        {args = {NewCurrentValue = "0", self = "SBZAICharacterAttributeSet SBZAICharacterAttributeSet"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOutgoingDamageMultiplier"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 41,
      },
      last = "2026-12-14",
      n = 41,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1.050", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 242},
        {args = {NewCurrentValue = "1.050", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 242},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOverHeal"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 169,
      },
      last = "2026-12-14",
      n = 169,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "30", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 8},
        {args = {NewCurrentValue = "29", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 22},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 43},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Health"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 43},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OutgoingDamageMultiplier"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 43},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OverHeal"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "OldValue", type = "Struct<GameplayAttributeData>"},
      },
      samples = {
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 43},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZSentryGunAttributeSet SBZSentryGunAttributeSet"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "NewScreenState", type = "Enum<ESBZPhoneScreenState>"},
      },
      samples = {
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147431889"}, heist = "rock_the_cradle", t = 360},
        {args = {NewScreenState = "2", self = "BP_PhoneToolClickable_C BP_PhoneToolClickable_C_2147431872"}, heist = "rock_the_cradle", t = 383},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "InTargetLocation", type = "Struct<Vector>"},
        {name = "InTargetRotation", type = "Struct<Rotator>"},
      },
      samples = {
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855"}, heist = "rock_the_cradle", t = 43},
        {args = {InTargetLocation = "ScriptStruct Vector", InTargetRotation = "ScriptStruct Rotator", self = "BP_PlaceableSentry_C BP_PlaceableSentry_C_2147430313"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "NewCharges", type = "Float"},
      },
      samples = {
        {args = {NewCharges = "5", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147431863"}, heist = "rock_the_cradle", t = 253},
        {args = {NewCharges = "4", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147431863"}, heist = "rock_the_cradle", t = 255},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {
        {name = "NewPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {NewPlaceableChargeState = "1", self = "BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855"}, heist = "rock_the_cradle", t = 43},
        {args = {NewPlaceableChargeState = "2", self = "BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855"}, heist = "rock_the_cradle", t = 43},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 16,
      },
      last = "2026-12-14",
      n = 16,
      params = {
        {name = "OldCharges", type = "Float"},
      },
      samples = {
        {args = {OldCharges = "0", self = "BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147431863"}, heist = "rock_the_cradle", t = 0},
        {args = {OldCharges = "0", self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147431858"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "OldPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {OldPlaceableChargeState = "0", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147429187"}, heist = "rock_the_cradle", t = 230},
        {args = {OldPlaceableChargeState = "0", self = "BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147428686"}, heist = "rock_the_cradle", t = 243},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableSensorTool:Client_DisablePickup"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_PlaceableSensorTool_C BP_PlaceableSensorTool_C_2147428353"}, heist = "rock_the_cradle", t = 260},
        {args = {self = "BP_PlaceableSensorTool_C BP_PlaceableSensorTool_C_2147428174"}, heist = "rock_the_cradle", t = 269},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableSensorTool:Multicast_SensorAmmoDepleted"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlaceableSensorTool_C BP_PlaceableSensorTool_C_2147428353"}, heist = "rock_the_cradle", t = 263},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147425575"}, heist = "rock_the_cradle", t = 376},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147425196"}, heist = "rock_the_cradle", t = 391},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Client_UnblockAbility"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Handle", type = "Struct<GameplayAbilitySpecHandle>"},
      },
      samples = {
        {args = {Handle = "ScriptStruct GameplayAbilitySpecHandle", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 124},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_RemoveEncumbered"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 449},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 454},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetEncumbered"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 412},
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 452},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetRepairArmorInteractionImmuneTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "ImmuneTime", type = "Float"},
      },
      samples = {
        {args = {ImmuneTime = "527.969", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "rock_the_cradle", t = 344},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_AddEquippableAmmoLoadedPickup"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 41,
      },
      last = "2026-12-14",
      n = 41,
      params = {
        {name = "Index", type = "Int"},
        {name = "AddValue", type = "Float"},
      },
      samples = {
        {args = {AddValue = "4.550", Index = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 230},
        {args = {AddValue = "4.972", Index = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 239},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 187,
      },
      last = "2026-12-14",
      n = 187,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1.008", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 37},
        {args = {NewCurrentValue = "0.008", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 37},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 231},
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 255},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 230},
        {args = {NewCurrentValue = "1", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 230},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetHealthTrauma"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "40", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 230},
        {args = {NewCurrentValue = "0", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 253},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 247,
      },
      last = "2026-12-14",
      n = 247,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "6", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 7},
        {args = {NewCurrentValue = "2.500", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetPrimaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1032,
      },
      last = "2026-12-14",
      n = 1032,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "99", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 189},
        {args = {NewCurrentValue = "98", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 189},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 76,
      },
      last = "2026-12-14",
      n = 76,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "19", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 18},
        {args = {NewCurrentValue = "18", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1316,
      },
      last = "2026-12-14",
      n = 1316,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "5", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 401},
        {args = {NewCurrentValue = "4", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "rock_the_cradle", t = 403},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetectionData"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 32,
      },
      last = "2026-12-14",
      n = 32,
      params = {
        {name = "PackedData", type = "UInt32"},
      },
      samples = {
        {args = {PackedData = "572926763", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 16},
        {args = {PackedData = "105940480", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 17},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetector"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 25,
      },
      last = "2026-12-14",
      n = 25,
      params = {
        {name = "Index", type = "Byte"},
        {name = "Detector", type = "Object"},
      },
      samples = {
        {args = {Detector = "CH_Civilian_01_C CH_Civilian_01_C_2147434562", Index = "0", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 16},
        {args = {Detector = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190", Index = "1", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 16},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Client_SetObserved"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "bObserved", type = "Bool"},
      },
      samples = {
        {args = {bObserved = "true", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 4},
        {args = {bObserved = "false", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 8},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "bWasCompleted", type = "Bool"},
      },
      samples = {
        {args = {bWasCompleted = "true", self = "CH_Chains_C CH_Chains_C_2147432293"}, heist = "rock_the_cradle", t = 361},
        {args = {bWasCompleted = "true", self = "CH_Fool_C CH_Fool_C_2147432378"}, heist = "rock_the_cradle", t = 384},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_PauseDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 246},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_ResumeDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InDefeatTime", type = "Float"},
      },
      samples = {
        {args = {InDefeatTime = "412.881", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 248},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "EndTime", type = "Float"},
      },
      samples = {
        {args = {EndTime = "428.976", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 246},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerCharacter:Multicast_SetDefeatTime"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InDefeatTime", type = "Float"},
      },
      samples = {
        {args = {InDefeatTime = "410.935", self = "CH_Dallas_C CH_Dallas_C_2147432027"}, heist = "rock_the_cradle", t = 230},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 65,
      },
      last = "2026-12-14",
      n = 65,
      params = {
        {name = "UserID", type = "Str"},
        {name = "UniqueNetId", type = "Struct<UniqueNetIdRepl>"},
        {name = "LocalFirstPartyPlatform", type = "Enum<ESBZFirstPartyPlatform>"},
        {name = "StatItemIncArray", type = "Array"},
        {name = "bSendImmediately", type = "Bool"},
        {name = "bIsBatcherAllowed", type = "Bool"},
      },
      samples = {
        {args = {LocalFirstPartyPlatform = "3", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434753"}, heist = "rock_the_cradle", t = 64},
        {args = {LocalFirstPartyPlatform = "2", StatItemIncArray = "userdata", UniqueNetId = "ScriptStruct UniqueNetIdRepl", UserID = "str \"<id>\"", bIsBatcherAllowed = "true", bSendImmediately = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 72},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 196,
      },
      last = "2026-12-14",
      n = 196,
      params = {
        {name = "InStatCode", type = "Str"},
        {name = "InIncrement", type = "Float"},
      },
      samples = {
        {args = {InIncrement = "1", InStatCode = "str \"mask-on\"", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 16},
        {args = {InIncrement = "1", InStatCode = "str \"ammo-pickup\"", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 19},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Client_QuestChallengeCompleted"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bIsQuestCompleted", type = "Bool"},
        {name = "CompletedQuestChallenges", type = "Array"},
        {name = "NextQuestChallenge", type = "Struct<SBZQuestChallengePair>"},
      },
      samples = {
        {args = {CompletedQuestChallenges = "userdata", NextQuestChallenge = "ScriptStruct SBZQuestChallengePair", bIsQuestCompleted = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 514},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 15,
      },
      last = "2026-12-14",
      n = 15,
      params = {
        {name = "InDefeatState", type = "Enum<EPD3DefeatState>"},
      },
      samples = {
        {args = {InDefeatState = "4", self = "BP_PlayerState_C BP_PlayerState_C_2147434696"}, heist = "rock_the_cradle", t = 230},
        {args = {InDefeatState = "5", self = "BP_PlayerState_C BP_PlayerState_C_2147434696"}, heist = "rock_the_cradle", t = 238},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 315,
      },
      last = "2026-12-14",
      n = 315,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 0},
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bIsFirstEquip", type = "Bool"},
      },
      samples = {
        {args = {bIsFirstEquip = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434753"}, heist = "rock_the_cradle", t = 451},
        {args = {bIsFirstEquip = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434753"}, heist = "rock_the_cradle", t = 451},
      },
      src = {
        catalog = true,
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetMiniGameState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "InMiniGameState", type = "Enum<EPD3MiniGameState>"},
        {name = "InWinningParticipant", type = "Object"},
      },
      samples = {
        {args = {InMiniGameState = "1", InWinningParticipant = "userdata", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 107},
        {args = {InMiniGameState = "5", InWinningParticipant = "BP_PlayerState_C BP_PlayerState_C_2147434794", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 111},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 286,
      },
      last = "2026-12-14",
      n = 286,
      params = {
        {name = "InServerReloadState", type = "Struct<SBZReplicatedReloadState>"},
      },
      samples = {
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 24},
        {args = {InServerReloadState = "ScriptStruct SBZReplicatedReloadState", self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 24},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "bInIsTaserTase", type = "Bool"},
      },
      samples = {
        {args = {bInIsTaserTase = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147434753"}, heist = "rock_the_cradle", t = 269},
        {args = {bInIsTaserTase = "false", self = "BP_PlayerState_C BP_PlayerState_C_2147434753"}, heist = "rock_the_cradle", t = 269},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 56,
      },
      last = "2026-12-14",
      n = 56,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 32},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 56,
      },
      last = "2026-12-14",
      n = 56,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 33},
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147434794"}, heist = "rock_the_cradle", t = 33},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "OldDamagePool", type = "Array"},
      },
      samples = {
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "rock_the_cradle", t = 0},
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "rock_the_cradle", t = 234},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedBinaryStateActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 17,
      },
      last = "2026-12-14",
      n = 17,
      params = {
        {name = "bNewState", type = "Bool"},
      },
      samples = {
        {args = {bNewState = "true", self = "BP_ReplicatedCollision_C BP_ReplicatedCollision_Vent_05"}, heist = "rock_the_cradle", t = 26},
        {args = {bNewState = "true", self = "BP_ReplicatedCollision_C BP_ReplicatedCollision_Vent_06"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedIntStateActor:Multicast_SetState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "NewState", type = "Int"},
      },
      samples = {
        {args = {NewState = "1", self = "BP_ReplicatedBinaryActor_HelicopterCage_1_C BP_ReplicatedBinaryActor_HelicopterCage_1"}, heist = "rock_the_cradle", t = 180},
        {args = {NewState = "2", self = "BP_ReplicatedBinaryActor_HelicopterCage_1_C BP_ReplicatedBinaryActor_HelicopterCage_1"}, heist = "rock_the_cradle", t = 181},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSecuredBagVisualizeComponent:Multicast_AddBagType"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "BagType", type = "Object"},
      },
      samples = {
        {args = {BagType = "SBZBagType DA_PaintingBagType_LowValue", self = "SBZSecuredBagVisualizeComponent SBZSecuredBagVisualize"}, heist = "rock_the_cradle", t = 225},
        {args = {BagType = "SBZBagType DA_PaintingBagType_LowValue", self = "SBZSecuredBagVisualizeComponent SBZSecuredBagVisualize"}, heist = "rock_the_cradle", t = 225},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSentryGun:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 330,
      },
      last = "2026-12-14",
      n = 330,
      params = {
        {name = "NewCurrentTarget", type = "Object"},
      },
      samples = {
        {args = {NewCurrentTarget = "CH_SWAT_SHIELD_C CH_SWAT_SHIELD_C_2147429289", self = "BP_SentryGun_C BP_SentryGun_C_2147430311"}, heist = "rock_the_cradle", t = 240},
        {args = {NewCurrentTarget = "CH_SWAT_SHIELD_C CH_SWAT_SHIELD_C_2147429289", self = "BP_SentryGun_C BP_SentryGun_C_2147430233"}, heist = "rock_the_cradle", t = 240},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSentryGun:OnRep_OwnerPlayerState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_SentryGun_C BP_SentryGun_C_2147430311"}, heist = "rock_the_cradle", t = 43},
        {args = {self = "BP_SentryGun_C BP_SentryGun_C_2147430259"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 24,
      },
      last = "2026-12-14",
      n = 24,
      params = {
        {name = "Actor", type = "Object"},
        {name = "Action", type = "Enum<ESBZShoutActionType>"},
        {name = "Target", type = "Object"},
      },
      samples = {
        {args = {Action = "6", Actor = "CH_Civilian_01_C CH_Civilian_01_C_2147434292", Target = "SBZShoutTargetComponent SBZShoutTargetComponent", self = "SBZShoutoutComponent Shoutout"}, heist = "rock_the_cradle", t = 22},
        {args = {Action = "6", Actor = "CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434786", Target = "SBZShoutTargetComponent SBZShoutTargetComponent", self = "SBZShoutoutComponent Shoutout"}, heist = "rock_the_cradle", t = 24},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "rock_the_cradle", t = 234},
        {args = {self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "rock_the_cradle", t = 234},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 29,
      },
      last = "2026-12-14",
      n = 29,
      params = {
        {name = "State", type = "Struct<SBZSimplePhysicsState>"},
      },
      samples = {
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "rock_the_cradle", t = 77},
        {args = {State = "ScriptStruct SBZSimplePhysicsState", self = "SBZSimplePhysicsCorrector SimplePhysicsCorrector"}, heist = "rock_the_cradle", t = 78},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 45,
      },
      last = "2026-12-14",
      n = 45,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "3593.400", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "rock_the_cradle", t = 226},
        {args = {NewCurrentValue = "3445.940", self = "BP_TankAttributeSet_C BP_TankAttributeSet_C"}, heist = "rock_the_cradle", t = 232},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_DestroyBreakable"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {
        {name = "InBreakableHitResult", type = "Struct<HitResult>"},
      },
      samples = {
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147428403"}, heist = "rock_the_cradle", t = 259},
        {args = {InBreakableHitResult = "ScriptStruct HitResult", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147428403"}, heist = "rock_the_cradle", t = 259},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 22,
      },
      last = "2026-12-14",
      n = 22,
      params = {
        {name = "ThrowDirection", type = "Struct<Vector_NetQuantizeNormal>"},
      },
      samples = {
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865"}, heist = "rock_the_cradle", t = 234},
        {args = {ThrowDirection = "ScriptStruct Vector_NetQuantizeNormal", self = "BP_Throwable_SmokeGrenade_C BP_Throwable_SmokeGrenade_C_2147429059"}, heist = "rock_the_cradle", t = 241},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 98,
      },
      last = "2026-12-14",
      n = 98,
      params = {
        {name = "NewThrowState", type = "Enum<ESBZThrowableState>"},
      },
      samples = {
        {args = {NewThrowState = "1", self = "BP_Throwable_SmokeGrenade_C BP_Throwable_SmokeGrenade_C_2147429059"}, heist = "rock_the_cradle", t = 231},
        {args = {NewThrowState = "2", self = "BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865"}, heist = "rock_the_cradle", t = 234},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 33,
      },
      last = "2026-12-14",
      n = 33,
      params = {},
      samples = {
        {args = {self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147431894"}, heist = "rock_the_cradle", t = 0},
        {args = {self = "BP_ThrowableKnife_C BP_ThrowableKnife_C_2147431891"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_SmokeGrenade_C BP_Throwable_SmokeGrenade_C_2147429059"}, heist = "rock_the_cradle", t = 231},
        {args = {self = "BP_Throwable_SmokeGrenade_C BP_Throwable_SmokeGrenade_C_2147428778"}, heist = "rock_the_cradle", t = 241},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:Multicast_SetToolState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 13,
      },
      last = "2026-12-14",
      n = 13,
      params = {
        {name = "NewToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {NewToolState = "0", self = "BP_ECMJammer_C BP_ECMJammer_C_2147429443"}, heist = "rock_the_cradle", t = 210},
        {args = {NewToolState = "4", self = "BP_ECMJammer_C BP_ECMJammer_C_2147429443"}, heist = "rock_the_cradle", t = 211},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTool:OnRep_ToolState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "OldToolState", type = "Enum<ESBZToolState>"},
      },
      samples = {
        {args = {OldToolState = "4", self = "BP_ECMJammer_C BP_ECMJammer_C_2147429443"}, heist = "rock_the_cradle", t = 210},
        {args = {OldToolState = "4", self = "BP_ECMJammer_C BP_ECMJammer_C_2147429421"}, heist = "rock_the_cradle", t = 212},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 46,
      },
      last = "2026-12-14",
      n = 46,
      params = {
        {name = "InHitActor", type = "Object"},
      },
      samples = {
        {args = {InHitActor = "CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147424326", self = "BP_TripperLaser_C BP_TripperLaser_C_2147428461"}, heist = "rock_the_cradle", t = 475},
        {args = {InHitActor = "userdata", self = "BP_TripperLaser_C BP_TripperLaser_C_2147428461"}, heist = "rock_the_cradle", t = 475},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnBeginStop"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 61},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 74},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnPathEndReached"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 62},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 75},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEndReached"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Spline", type = "Object"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_FirstResponders2", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 62},
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_EscapeStart", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 75},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Spline", type = "Object"},
        {name = "bPathEntered", type = "Bool"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_EscapeStart", bPathEntered = "true", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 0},
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_FirstResponders2", bPathEntered = "true", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStarted"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 46},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 66},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStopped"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "Spline", type = "Object"},
        {name = "Distance", type = "Float"},
      },
      samples = {
        {args = {Distance = "10246.982", Spline = "SBZTrafficSpline SBZTrafficSpline_FirstResponders2", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 62},
        {args = {Distance = "5958.394", Spline = "SBZTrafficSpline SBZTrafficSpline_EscapeStart", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 77},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "InPath", type = "Array"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {InPath = "userdata", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 0},
        {args = {InPath = "userdata", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 46},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_Start"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 46},
        {args = {self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "rock_the_cradle", t = 66},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVolumeDamageProp:Multicast_CollisionEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {
        {name = "bIsEnabled", type = "Bool"},
      },
      samples = {
        {args = {bIsEnabled = "true", self = "BP_VentGasVolumeDamage_C BP_VentGasVolumeDamage3_8"}, heist = "rock_the_cradle", t = 26},
        {args = {bIsEnabled = "false", self = "BP_VentGasVolumeDamage_C BP_VentGasVolumeDamage3_8"}, heist = "rock_the_cradle", t = 26},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:Multicast_SetDoorState"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "DoorType", type = "Enum<ESBZVehicleDoorType>"},
        {name = "DoorState", type = "Enum<ESBZVehicleDoorState>"},
      },
      samples = {
        {args = {DoorState = "0", DoorType = "1", self = "BP_Sedan_FirstResponders_Base_C BP_Sedan_FirstResponders_Base_C_2147430279"}, heist = "rock_the_cradle", t = 62},
        {args = {DoorState = "0", DoorType = "2", self = "BP_Sedan_FirstResponders_Base_C BP_Sedan_FirstResponders_Base_C_2147430279"}, heist = "rock_the_cradle", t = 62},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_Sedan_FirstResponders_Base_C BP_Sedan_FirstResponders_Base_C_2147430279"}, heist = "rock_the_cradle", t = 46},
        {args = {self = "BP_Sedan_FirstResponders_Base_C BP_Sedan_FirstResponders_Base_C_2147430129"}, heist = "rock_the_cradle", t = 68},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZZipline:Multicast_ZiplineEnabled"] = {
      first = "2026-12-14",
      heists = {
        rock_the_cradle = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "false", self = "BP_Zipline_BasesOnly_C BP_Zipline_BasesOnly_2"}, heist = "rock_the_cradle", t = 0},
      },
      src = {
        catalog = true,
      },
    },
  },
  meta = {
    completed = {
      bags = "18",
      bagsCarried = "0",
      civKills = "0",
      civiliansAlive = "false",
      difficulty = "veryhard",
      downs = "1",
      duration = "514.0",
      explosiveUsed = "true",
      heist = "rock_the_cradle",
      kills = "68",
      maxBagCarry = "0",
      overkillUsed = "false",
      solo = "false",
      stealth = "false",
      teamShots = "2406",
      trades = "0",
      weaponCats = "ar,pistol,unknown",
    },
    duration = 531,
    ended = "2026-12-14 16:15:46",
    endedBy = "level load",
    first = "2026-12-14",
    heist = "rock_the_cradle",
    kind = "heist",
    last = "2026-12-14",
    map = "NightClub",
    result = "completed",
    saved = "2026-12-14 16:15:46",
    sessions = 0,
    started = "2026-12-14 16:06:55",
    version = 2,
  },
  missions = {
    {
      date = "2026-12-14",
      heist = "rock_the_cradle",
      map = "NightClub",
      time = "16:06:55",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"},
        {t = 0, what = "/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"},
        {t = 0, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"},
        {t = 0, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"},
        {t = 0, what = "/Script/Starbreeze.SBZZipline:Multicast_ZiplineEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_RandomMeshScaleEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetEnableRandomMeshScale"},
        {t = 1, what = "/Script/Starbreeze.SBZObjective:Multicast_OnStateChanged"},
        {t = 3, what = "/Script/Starbreeze.SBZDialogManager:Multicast_PlayDialog"},
        {t = 4, what = "/Script/Starbreeze.SBZPlayerCharacter:Client_SetObserved"},
        {t = 5, what = "/Script/Starbreeze.SBZGate:Multicast_SetState"},
        {t = 5, what = "/Script/Starbreeze.SBZGate:Multicast_ReplicateExplosion"},
        {t = 7, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"},
        {t = 8, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOverHeal"},
        {t = 9, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 9, what = "/Script/Starbreeze.SBZDisplayCase:OnRep_CurrentState"},
        {t = 9, what = "/Script/Starbreeze.SBZCuttableComponent:OnRep_CuttableState"},
        {t = 16, what = "/Script/Starbreeze.SBZInteractableGate:OnRep_IsMinigameIgnored"},
        {t = 16, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat"},
        {t = 16, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"},
        {t = 16, what = "/Script/Starbreeze.SBZMarkerComponent:Multicast_SetMarkerState"},
        {t = 16, what = "/Script/Starbreeze.SBZAICharacter:Multicast_UpdateSuspiciousMarkers"},
        {t = 16, what = "/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetector"},
        {t = 16, what = "/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetectionData"},
        {t = 17, what = "/Script/Starbreeze.SBZAICharacter:Multicast_HideSuspiciousMarker"},
        {t = 17, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentTarget"},
        {t = 17, what = "/Script/Starbreeze.SBZAICharacter:Multicast_ShowAlertedMarker"},
        {t = 17, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetStance"},
        {t = 18, what = "/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"},
        {t = 18, what = "event damage.dealt"},
        {t = 18, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"},
        {t = 18, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"},
        {t = 18, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"},
        {t = 18, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildupEnded"},
        {t = 18, what = "/Script/Starbreeze.SBZCharacter:Multicast_StopRecoil"},
        {t = 19, what = "/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"},
        {t = 19, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnKill"},
        {t = 19, what = "event enemy.killed"},
        {t = 21, what = "/Script/Starbreeze.SBZCharacter:Multicast_StartTargeting"},
        {t = 22, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"},
        {t = 22, what = "/Script/Starbreeze.SBZCharacter:Multicast_StopTargeting"},
        {t = 22, what = "/Script/Starbreeze.SBZShoutoutComponent:Multicast_Shoutout"},
        {t = 23, what = "/Script/Starbreeze.SBZAICharacter:Multicast_HostageState"},
        {t = 24, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState"},
        {t = 26, what = "/Script/Starbreeze.SBZDisplayCase:Multicast_SetState"},
        {t = 26, what = "/Script/Starbreeze.SBZVolumeDamageProp:Multicast_CollisionEnabled"},
        {t = 26, what = "/Script/Starbreeze.SBZReplicatedBinaryStateActor:Multicast_SetState"},
        {t = 26, what = "/Script/Starbreeze.SBZModifiableTimer:Multicast_SetTimerState"},
        {t = 26, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft"},
        {t = 26, what = "/Script/Starbreeze.SBZModuleActor:Multicast_SetState"},
        {t = 26, what = "/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetState"},
        {t = 26, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState"},
        {t = 26, what = "/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud"},
        {t = 26, what = "event heist.loud"},
        {t = 26, what = "/Script/Starbreeze.PD3Dispatcher:Multicast_CallDispatcherByAsset"},
        {t = 27, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction"},
        {t = 28, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetInCover"},
        {t = 28, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction"},
        {t = 28, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction"},
        {t = 28, what = "event interaction.completed"},
        {t = 28, what = "/Script/Starbreeze.SBZBreachingEquipmentBase:Multicast_SetEstimatedDurationLeft"},
        {t = 32, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting"},
        {t = 33, what = "/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting"},
        {t = 33, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnPickupCarryActor"},
        {t = 33, what = "/Script/Starbreeze.SBZCharacter:Multicast_HumanShieldInstigatorSlotReached"},
        {t = 35, what = "/Script/Starbreeze.SBZCharacter:Multicast_OnThrowCarryActor"},
        {t = 35, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ShoveHumanShield"},
        {t = 35, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_Evade"},
        {t = 37, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"},
        {t = 41, what = "/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction"},
        {t = 43, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState"},
        {t = 43, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation"},
        {t = 43, what = "/Script/Starbreeze.SBZSentryGun:OnRep_OwnerPlayerState"},
        {t = 43, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Health"},
        {t = 43, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"},
        {t = 43, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OverHeal"},
        {t = 43, what = "/Script/Starbreeze.SBZPawnAttributeSet:OnRep_OutgoingDamageMultiplier"},
        {t = 44, what = "/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee"},
        {t = 44, what = "/Script/Starbreeze.SBZMeleeComponent:Multicast_ReplicateExplosion"},
        {t = 45, what = "/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee"},
        {t = 46, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"},
        {t = 46, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_Start"},
        {t = 46, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStarted"},
        {t = 48, what = "/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction"},
        {t = 51, what = "/Script/Starbreeze.SBZAICharacter:Multicast_Surrender"},
        {t = 61, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnBeginStop"},
        {t = 62, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEndReached"},
        {t = 62, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnPathEndReached"},
        {t = 62, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationEndTime"},
        {t = 62, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHostagesDemand"},
        {t = 62, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetNegotiationTradeType"},
        {t = 62, what = "/Script/Starbreeze.SBZCharacter:OnRep_Stance"},
        {t = 62, what = "/Script/Starbreeze.SBZWheeledVehicle:Multicast_SetDoorState"},
        {t = 62, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnStopped"},
        {t = 64, what = "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared"},
        {t = 65, what = "/Script/Starbreeze.SBZInteractorComponent:Client_Removed"},
        {t = 76, what = "/Script/Starbreeze.SBZBagManager:Multicast_CreateBag"},
        {t = 76, what = "/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag"},
        {t = 76, what = "/Script/Starbreeze.SBZBagItem:OnRep_BagId"},
        {t = 77, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_SyncState"},
        {t = 89, what = "/Script/Starbreeze.SBZMarkerManager:Multicast_AddMarker"},
        {t = 92, what = "/Script/Starbreeze.SBZDestroyGroup:Multicast_DestroyActors"},
        {t = 94, what = "/Script/Starbreeze.SBZGate:OnRep_State"},
        {t = 97, what = "/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"},
        {t = 101, what = "/Script/Starbreeze.SBZMarkerManager:Multicast_RemoveMarker"},
        {t = 107, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetMiniGameState"},
        {t = 107, what = "/Script/Starbreeze.SBZMiniGameComponent:Multicast_ActivateMiniGame"},
        {t = 124, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Client_UnblockAbility"},
        {t = 147, what = "/Script/Starbreeze.SBZMiniGameActor:Multicast_OnComplete"},
        {t = 151, what = "/Script/Starbreeze.SBZCharacter:OnRep_BagHandleArray"},
        {t = 163, what = "/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState"},
        {t = 163, what = "/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState"},
        {t = 180, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim"},
        {t = 180, what = "/Script/Starbreeze.SBZObjective:Multicast_OnProgressChanged"},
        {t = 180, what = "/Script/Starbreeze.SBZReplicatedIntStateActor:Multicast_SetState"},
        {t = 182, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDramaActivation"},
        {t = 182, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultPhaseEndTime"},
        {t = 182, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetAssaultTimerCount"},
        {t = 187, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd"},
        {t = 189, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetPrimaryEquippableAmmoLoaded"},
        {t = 210, what = "/Script/Starbreeze.SBZTool:OnRep_ToolState"},
        {t = 210, what = "/Script/Starbreeze.SBZTool:Multicast_SetToolState"},
        {t = 212, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetAssaultPhaseEndReason"},
        {t = 212, what = "/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"},
        {t = 214, what = "/Script/Starbreeze.SBZInteractableDoor:HandleBreachPropDamageHits"},
        {t = 214, what = "event door.shot"},
        {t = 220, what = "/Script/Starbreeze.SBZAICharacter:OnRep_TelegraphAttack"},
        {t = 222, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"},
        {t = 225, what = "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag"},
        {t = 225, what = "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue"},
        {t = 225, what = "event loot.secured"},
        {t = 225, what = "event bag.secured"},
        {t = 225, what = "/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics"},
        {t = 225, what = "/Script/Starbreeze.SBZSecuredBagVisualizeComponent:Multicast_AddBagType"},
        {t = 226, what = "/Script/Starbreeze.SBZTankAttributeSet:Multicast_SetVisorArmor"},
        {t = 228, what = "/Script/Starbreeze.SBZAICharacter:Multicast_SetVariationCategory"},
        {t = 228, what = "/Script/Starbreeze.SBZAICharacter:OnRep_VariationCategory"},
        {t = 230, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 230, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_AddEquippableAmmoLoadedPickup"},
        {t = 230, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState"},
        {t = 230, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount"},
        {t = 230, what = "event player.downed"},
        {t = 230, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_SetDefeatTime"},
        {t = 230, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetHealthTrauma"},
        {t = 231, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetConsumableCount"},
        {t = 231, what = "/Script/Starbreeze.SBZThrowable:OnRep_ThrowableState"},
        {t = 231, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowState"},
        {t = 234, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"},
        {t = 234, what = "/Script/Starbreeze.SBZThrowable:Multicast_SetThrowDirection"},
        {t = 234, what = "/Script/Starbreeze.SBZGrenade:Multicast_OnServerCollision"},
        {t = 234, what = "/Script/Starbreeze.SBZGrenade:Multicast_ReplicateExplosion"},
        {t = 234, what = "/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage"},
        {t = 234, what = "/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamageNoParams"},
        {t = 234, what = "/Script/Starbreeze.SBZSimplePhysicsCorrector:Multicast_InvalidateState"},
        {t = 238, what = "/Script/Starbreeze.SBZExplosiveLevelProp:Multicast_ReplicateExplosion"},
        {t = 238, what = "/Script/Starbreeze.SBZGasVolumeComponent:Multicast_SetRadius"},
        {t = 238, what = "/Script/Starbreeze.SBZGasVolumeComponent:Multicast_Init"},
        {t = 238, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_EnterVolumeDamage"},
        {t = 239, what = "/Script/Starbreeze.SBZAIShieldAttributeSet:Multicast_SetVisorArmor"},
        {t = 239, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ExitVolumeDamage"},
        {t = 240, what = "/Script/Starbreeze.SBZSentryGun:Multicast_SetCurrentTarget"},
        {t = 241, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectileSentry"},
        {t = 242, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetOutgoingDamageMultiplier"},
        {t = 243, what = "/Script/Starbreeze.SBZGasGrenade:Multicast_ReplicateExplosionLocation"},
        {t = 245, what = "/Script/Starbreeze.SBZAIShield:Multicast_ShieldBreak"},
        {t = 246, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted"},
        {t = 246, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_PauseDefeatTime"},
        {t = 248, what = "/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive"},
        {t = 248, what = "event player.revived"},
        {t = 248, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ResumeDefeatTime"},
        {t = 250, what = "/Script/Starbreeze.PD3HeistGameState:Multicast_SetPagerEnabled"},
        {t = 251, what = "/Script/Starbreeze.SBZHackableActor:Multicast_SetState"},
        {t = 253, what = "/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges"},
        {t = 259, what = "/Script/Starbreeze.SBZThrowable:Multicast_DestroyBreakable"},
        {t = 260, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetMarked"},
        {t = 260, what = "/Script/Starbreeze.SBZPlaceableSensorTool:Client_DisablePickup"},
        {t = 263, what = "/Script/Starbreeze.SBZPlaceableSensorTool:Multicast_SensorAmmoDepleted"},
        {t = 268, what = "/Script/Starbreeze.SBZOutlineComponent:Multicast_SetActiveReplicated"},
        {t = 269, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase"},
        {t = 270, what = "/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"},
        {t = 270, what = "/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"},
        {t = 270, what = "/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"},
        {t = 281, what = "/Script/Starbreeze.SBZAITowerSpecialComponent:OnRep_RefractorShield"},
        {t = 284, what = "/Script/Starbreeze.SBZAIDrone:Multicast_SetCurrentTarget"},
        {t = 292, what = "/Script/Starbreeze.SBZAIDrone:Multicast_OnKill"},
        {t = 302, what = "/Script/Starbreeze.SBZAIDrone:Multicast_TelegraphAttack"},
        {t = 312, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_Melee"},
        {t = 344, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetRepairArmorInteractionImmuneTime"},
        {t = 349, what = "/Script/Starbreeze.SBZExplosiveTrap:Multicast_CriticalDamage"},
        {t = 360, what = "/Script/Starbreeze.SBZPhoneTool:Multicast_ToggleScreenMode"},
        {t = 360, what = "/Script/Starbreeze.SBZAIDeliveryDrone:OnRep_ReplicatedMarkerInfo"},
        {t = 361, what = "/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction"},
        {t = 365, what = "/Script/Starbreeze.SBZAITaserMine:Multicast_OnWalkedOnTarget"},
        {t = 376, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DropBag"},
        {t = 376, what = "/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"},
        {t = 385, what = "/Script/Starbreeze.SBZAIDeliveryDrone:Multicast_DespawnSplineReached"},
        {t = 398, what = "/Script/Starbreeze.SBZGrenadeProjectile:OnRep_EquippableIndex"},
        {t = 401, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile"},
        {t = 401, what = "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_SetGrenadeProjectileVelocity"},
        {t = 401, what = "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetTertiaryEquippableAmmoLoaded"},
        {t = 401, what = "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion"},
        {t = 412, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_SetEncumbered"},
        {t = 419, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup"},
        {t = 422, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmorDamageReduction"},
        {t = 449, what = "/Script/Starbreeze.SBZPlayerAbilitySystemComponent:Multicast_RemoveEncumbered"},
        {t = 451, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip"},
        {t = 458, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ApplyHurtReaction"},
        {t = 463, what = "/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData"},
        {t = 475, what = "/Script/Starbreeze.SBZTripper:Multicast_SetCurrentTarget"},
        {t = 513, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd"},
        {t = 513, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"},
        {t = 513, what = "/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData"},
        {t = 514, what = "/Script/Starbreeze.SBZPlayerState:Client_QuestChallengeCompleted"},
        {t = 516, what = "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult"},
        {t = 516, what = "event heist.completed"},
        {t = 516, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
      },
    },
  },
  values = {
    bag = {
      ["rock_the_cradle/?"] = {
        bag = "?",
        first = "2026-12-14",
        heist = "rock_the_cradle",
        n = 18,
      },
    },
    character = {
      CH_ArmedCop_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 4,
        type = "cop",
      },
      CH_Cloaker_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 7,
        type = "cloaker",
      },
      CH_Dozer_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 2,
        type = "dozer",
      },
      CH_Grenadier_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 6,
        type = "grenadier",
      },
      CH_SWAT_AR_HEAVY_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 71,
        type = "swat",
      },
      CH_SWAT_SHIELD_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 28,
        type = "shield",
      },
      CH_SWAT_SMG_HEAVY_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 28,
        type = "swat",
      },
      CH_SWAT_Shotgun_HEAVY_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 34,
        type = "swat",
      },
      CH_SecurityGuard_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 6,
        type = "guard",
      },
      CH_Taser_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 8,
        type = "taser",
      },
      CH_Tower_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "enemy",
        n = 3,
        type = "tower",
      },
    },
    difficulty = {
      ["2"] = {
        assumed = "veryhard",
        first = "2026-12-14",
        heist = "rock_the_cradle",
        n = 1,
      },
    },
    door = {
      BP_Int_DoubleDoor_Wood_02_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        n = 2,
      },
      BP_Int_SingleDoor_NightClub_02_C = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        n = 9,
      },
    },
    interaction = {
      SBZAICharacterInteractableComponent = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "other",
        n = 12,
      },
      SBZConsumableInteractableComponent = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "other",
        n = 2,
      },
      SBZInteractableComponent = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "other",
        n = 31,
      },
      SBZInteractableDoorComponent = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        kind = "lockpick",
        n = 11,
      },
    },
    map = {
      NightClub = {
        first = "2026-12-14",
        heist = "rock_the_cradle",
        n = 1,
      },
    },
    weapon = {
      AssaultRifle_CAR4 = {
        first = "2026-12-14",
        id = "?",
        n = 361,
        overkill = false,
        path = "BP_RangedWeapon_AssaultRifle_CAR4_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.BP_RangedWeapon_AssaultRifle_CAR4_C_2147432140",
      },
      OVK_ARGES = {
        first = "2026-12-14",
        id = "?",
        n = 93,
        overkill = false,
        path = "BP_RangedWeapon_OVK_ARGES_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.BP_RangedWeapon_OVK_ARGES_C_2147423275",
      },
      Pistol_S40 = {
        first = "2026-12-14",
        id = "?",
        n = 10,
        overkill = false,
        path = "BP_RangedWeapon_Pistol_S40_C /Game/Prototype/Maps/NightClub/NightClub.NightClub:PersistentLevel.BP_RangedWeapon_Pistol_S40_C_2147432117",
      },
    },
  },
}
