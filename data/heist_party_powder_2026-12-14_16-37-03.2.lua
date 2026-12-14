-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (party_powder, 2026-12-14 16:37:03).
return {
  events = {},
  functions = {
    ["/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "LifeActionSlot", type = "Object"},
      },
      samples = {
        {args = {LifeActionSlot = "SBZLifeActionSlot 1", self = "CH_Cop_Street_C CH_Cop_Street_C_2147370998"}, heist = "party_powder", t = 0},
        {args = {LifeActionSlot = "SBZLifeActionSlot Speaker_FirstToJoin", self = "CH_Cop_Street_C CH_Cop_Street_C_2147370984"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {},
      samples = {
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371126"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371056"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 10,
      },
      last = "2026-12-14",
      n = 10,
      params = {
        {name = "RepCategory", type = "Enum<ESBZAIBehaviorCategory>"},
      },
      samples = {
        {args = {RepCategory = "1", self = "CH_Cop_Street_C CH_Cop_Street_C_2147370998"}, heist = "party_powder", t = 0},
        {args = {RepCategory = "1", self = "CH_Cop_Street_C CH_Cop_Street_C_2147370984"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {},
      samples = {
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371126"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371056"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {
        {name = "BagId", type = "Int"},
      },
      samples = {
        {args = {BagId = "4", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 0},
        {args = {BagId = "3", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZBagManager:OnRep_Bags"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldBags", type = "Array"},
      },
      samples = {
        {args = {OldBags = "userdata", self = "SBZBagManager BagManager"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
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
        {args = {NewPlaceableIndex = "0", self = "CH_Fool_C CH_Fool_C_2147369074"}, heist = "party_powder", t = 1},
        {args = {NewPlaceableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147368984"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_Fool_C CH_Fool_C_2147369074"}, heist = "party_powder", t = 1},
        {args = {NewThrowableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147368984"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "OldThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {OldThrowableIndex = "-1", self = "CH_Fool_C CH_Fool_C_2147369074"}, heist = "party_powder", t = 1},
        {args = {OldThrowableIndex = "-1", self = "CH_Chains_C CH_Chains_C_2147368984"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_EquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {},
      samples = {
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371126"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371056"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 20,
      },
      last = "2026-12-14",
      n = 20,
      params = {},
      samples = {
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371126"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Cop_Street_C CH_Cop_Street_C_2147371056"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 18,
      },
      last = "2026-12-14",
      n = 18,
      params = {
        {name = "OldValue", type = "Bool"},
      },
      samples = {
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_WarehouseDoorUpper"}, heist = "party_powder", t = 0},
        {args = {OldValue = "false", self = "SBZDestroyGroup SBZDestroyGroup_WarehouseDoorQR2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZMissionState:Multicast_SkipIntroSequence"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147371402"}, heist = "party_powder", t = 0},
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
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147371402"}, heist = "party_powder", t = 0},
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
        {args = {self = "BP_HeistGameState_C BP_HeistGameState_C_2147371402"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147371172"}, heist = "party_powder", t = 0},
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147371172"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "OldCharges", type = "Float"},
      },
      samples = {
        {args = {OldCharges = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack7"}, heist = "party_powder", t = 1},
        {args = {OldCharges = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack1"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
      params = {
        {name = "OldPlaceableChargeState", type = "Enum<ESBZPlaceableChargeState>"},
      },
      samples = {
        {args = {OldPlaceableChargeState = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack7"}, heist = "party_powder", t = 1},
        {args = {OldPlaceableChargeState = "0", self = "BP_Level_FirstAidPack_C BP_FirstAidPack1"}, heist = "party_powder", t = 1},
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
        {args = {InDisplayName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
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
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
        {args = {InAccelByteUserId = "str \"<id>\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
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
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
        {args = {InAccelByteUserName = "str \"Karlino\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InEquipStateAndIndex", type = "Byte"},
      },
      samples = {
        {args = {InEquipStateAndIndex = "2", self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 1},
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
        {args = {InInfamyLevel = "150", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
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
        {args = {InPlatform = "1", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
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
        {args = {InRenownLevel = "349", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:Multicast_SetSkipIntroSequence"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {
        {name = "bInIsSkipIntroSequence", type = "Bool"},
      },
      samples = {
        {args = {bInIsSkipIntroSequence = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
        {args = {bInIsSkipIntroSequence = "true", self = "BP_PlayerState_C BP_PlayerState_C_2147371180"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldAccelByteUserId", type = "Str"},
      },
      samples = {
        {args = {OldAccelByteUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldEOSProductUserId", type = "Str"},
      },
      samples = {
        {args = {OldEOSProductUserId = "str \"\"", self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_Platform"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_PlayerState_C BP_PlayerState_C_2147371078"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Spline", type = "Object"},
        {name = "bPathEntered", type = "Bool"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {Spline = "SBZTrafficSpline SBZTrafficSpline_StealthEscape_DriveOut2", bPathEntered = "true", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "InPath", type = "Array"},
        {name = "bTeleportToPathStart", type = "Bool"},
      },
      samples = {
        {args = {InPath = "userdata", bTeleportToPathStart = "false", self = "SBZVehicleSplineFollowingComponent SBZVehicleSplineFollowingComponent"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
      params = {},
      samples = {
        {args = {self = "BP_EscapeVan_C BP_EscapeVan3"}, heist = "party_powder", t = 0},
        {args = {self = "BP_EscapeVan_C BP_EscapeVanLoud1"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
  },
  meta = {
    duration = 1,
    ended = "2026-12-14 16:37:04",
    endedBy = "level load",
    first = "2026-12-14",
    heist = "party_powder",
    kind = "heist",
    last = "2026-12-14",
    map = "Bust",
    result = "left",
    saved = "2026-12-14 16:37:04",
    sessions = 0,
    started = "2026-12-14 16:37:03",
    version = 2,
  },
  missions = {
    {
      date = "2026-12-14",
      heist = "party_powder",
      map = "Bust",
      time = "16:37:03",
      timeline = {
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:OnRep_Difficulty"},
        {t = 0, what = "/Script/Starbreeze.SBZBagManager:OnRep_Bags"},
        {t = 0, what = "/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_EquipStateAndIndex"},
        {t = 0, what = "/Script/Starbreeze.SBZCharacter:OnRep_Seed"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"},
        {t = 0, what = "/Script/Starbreeze.SBZAICharacter:OnRep_BehaviorCategory"},
        {t = 0, what = "/Script/Starbreeze.SBZDestroyGroup:OnRep_HasDestroyedActors"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_Platform"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId"},
        {t = 0, what = "/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag"},
        {t = 0, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetSkipIntroSequence"},
        {t = 0, what = "/Script/Starbreeze.SBZAIBaseCharacter:Multicast_SetCurrentLifeActionSlot"},
        {t = 0, what = "/Script/Starbreeze.SBZAICharacter:Multicast_SetBehaviorCategory"},
        {t = 0, what = "/Script/Starbreeze.SBZMissionState:Multicast_SkipIntroSequence"},
        {t = 0, what = "/Script/Starbreeze.SBZWheeledVehicle:OnRep_Seed"},
        {t = 1, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"},
        {t = 1, what = "/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState"},
        {t = 1, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_SetPath"},
        {t = 1, what = "/Script/Starbreeze.SBZVehicleSplineFollowingComponent:Multicast_OnSplineEntered"},
        {t = 1, what = "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"},
        {t = 1, what = "/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex"},
      },
    },
  },
  values = {},
}
