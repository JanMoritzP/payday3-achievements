-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (road_rage, 2026-12-14 15:56:42).
return {
  events = {},
  functions = {
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "road_rage", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "5", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 1},
        {args = {BagId = "4", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:OnRep_Bags"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldBags", type = "Array"},
      },
      samples = {
        {args = {OldBags = "userdata", self = "SBZBagManager BagManager"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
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
        {args = {NewPlaceableIndex = "0", self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 2},
        {args = {NewPlaceableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 2},
        {args = {NewThrowableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {OldThrowableIndex = "-1", self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 2},
        {args = {OldThrowableIndex = "-1", self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "CH_Fool_C CH_Fool_C_2147470749"}, heist = "road_rage", t = 2},
        {args = {self = "CH_Chains_C CH_Chains_C_2147470720"}, heist = "road_rage", t = 2},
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
        {args = {self = "SBZDestroyGroup SBZDestroyGroup_ChuteNotThere"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "OldValue", type = "Bool"},
      },
      samples = {
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_GateBox5"}, heist = "road_rage", t = 0},
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_GateBox2"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "bOldInteractionEnabled", type = "Bool"},
      },
      samples = {
        {args = {bOldInteractionEnabled = "false", self = "SBZInteractableComponent SBZInteractable_location"}, heist = "road_rage", t = 0},
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent SBZInteractable_pickup"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SkipIntroSequence"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_Difficulty"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147471045"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147470842"}, heist = "road_rage", t = 0},
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147470842"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"] = {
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
        {args = {NewCurrentValue = "130", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 1},
        {args = {NewCurrentValue = "260", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "220", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "OldCharges", type = "Float"},
      },
      samples = {
        {args = {OldCharges = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack6"}, heist = "road_rage", t = 0},
        {args = {OldCharges = "0", self = "BP_Level_AmmoBag_C BP_Level_AmmoBag_2"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 11,
      },
      last = "2026-12-14",
      n = 11,
      params = {
        {name = "OldPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {OldPlaceableChargeState = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack6"}, heist = "road_rage", t = 0},
        {args = {OldPlaceableChargeState = "0", self = "BP_Level_AmmoBag_C BP_Level_AmmoBag_2"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InDisplayName", type = "Str"},
      },
      samples = {
        {args = {InDisplayName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InDisplayName = "str \"Raz256\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470947"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "InAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "InAccelByteUserName", type = "Str"},
      },
      samples = {
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 2},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InInfamyLevel", type = "Int"},
      },
      samples = {
        {args = {InInfamyLevel = "150", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InInfamyLevel = "126", self = "BP_PlayerState_C BP_PlayerState_C_2147470947"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "InPlatform", type = "Enum<ESBZPlatform>"},
      },
      samples = {
        {args = {InPlatform = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
        {args = {InPlatform = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147470947"}, heist = "road_rage", t = 0},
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
        {args = {NewSlotId = "3", self = "BP_PlayerState_C BP_PlayerState_C_2147470947"}, heist = "road_rage", t = 0},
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
        {args = {InRenownLevel = "347", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetSkipIntroSequence"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {
        {name = "bInIsSkipIntroSequence", type = "Bool"},
      },
      samples = {
        {args = {bInIsSkipIntroSequence = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 1},
        {args = {bInIsSkipIntroSequence = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147470996"}, heist = "road_rage", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {OldAccelByteUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldEOSProductUserId", type = "Str"},
      },
      samples = {
        {args = {OldEOSProductUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_Platform"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147470854"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        road_rage = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_ArmoredTransport_C BP_ArmoredTransport"}, heist = "road_rage", t = 0},
        {args = {self = "BP_MovingForklift_C BP_MovingForklift_2"}, heist = "road_rage", t = 0},
      },
      src = {
        catalog = true,
      },
    },
  },
  meta = {
    duration = 2,
    ended = "2026-12-14 15:56:44",
    endedBy = "level load",
    first = "2026-12-14",
    heist = "road_rage",
    kind = "heist",
    last = "2026-12-14",
    map = "ArmoredTransport",
    result = "left",
    saved = "2026-12-14 15:56:44",
    sessions = 0,
    started = "2026-12-14 15:56:42",
    version = 2,
  },
  missions = {
    {
      date = "2026-12-14",
      heist = "road_rage",
      map = "ArmoredTransport",
      time = "15:56:42",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_Difficulty"},
        {t = 0, what = "/Script/Starbreeze.SBZBagManager:OnRep_Bags"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlayerSlotId"},
        {t = 0, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_Platform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
        {t = 0, what = "/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 0, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 1, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"},
        {t = 1, what = "/Script/Starbreeze.SBZDestroyGroup:Multicast_DestroyActors"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetSkipIntroSequence"},
        {t = 1, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetArmor"},
        {t = 1, what = "/Script/Starbreeze.SBZPawnAttributeSet:Multicast_SetHealth"},
        {t = 1, what = "/Script/Starbreeze.SBZMissionState:Multicast_SkipIntroSequence"},
        {t = 2, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"},
        {t = 2, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"},
        {t = 2, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 2, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 2, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 2, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"},
      },
    },
  },
  values = {},
}
