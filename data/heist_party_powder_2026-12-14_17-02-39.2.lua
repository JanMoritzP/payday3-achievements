-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (party_powder, 2026-12-14 17:02:39).
return {
  events = {},
  functions = {
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "TargetData", type = "Struct<SBZProjectileTargetData>"},
      },
      samples = {
        {args = {TargetData = "ScriptStruct SBZProjectileTargetData", self = "SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent"}, heist = "party_powder", t = 0},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:HandleTakePointDamage"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 7,
      },
      last = "2026-12-14",
      n = 7,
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
        {args = {BoneName = "str \"Spine2\"", Damage = "70.740", DamageCauser = "BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147465995", DamageType = "BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C", DamagedActor = "CH_Taser_C CH_Taser_C_2147466279", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "userdata", ShotFromDirection = "ScriptStruct Vector", self = "CH_Taser_C CH_Taser_C_2147466279"}, heist = "party_powder", t = 0},
        {args = {BoneName = "str \"Spine2\"", Damage = "70.740", DamageCauser = "BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147465995", DamageType = "BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C", DamagedActor = "CH_Taser_C CH_Taser_C_2147466279", HitComponent = "SBZSkeletalMeshComponentBudgeted CharacterMesh0", HitLocation = "ScriptStruct Vector", InstigatedBy = "userdata", ShotFromDirection = "ScriptStruct Vector", self = "CH_Taser_C CH_Taser_C_2147466279"}, heist = "party_powder", t = 0},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_OnKill"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_Taser_C CH_Taser_C_2147466279"}, heist = "party_powder", t = 0},
      },
      src = {
        hook = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewPlaceableIndex", type = "Int"},
      },
      samples = {
        {args = {NewPlaceableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewThrowableIndex", type = "Int"},
      },
      samples = {
        {args = {NewThrowableIndex = "0", self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZCharacter:OnRep_Seed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "CH_Chains_C CH_Chains_C_2147465521"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZEquippable:OnRep_EquippableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 3,
      },
      last = "2026-12-14",
      n = 3,
      params = {},
      samples = {
        {args = {self = "BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147465390"}, heist = "party_powder", t = 0},
        {args = {self = "BP_Placeable_AmmoBag_C BP_Placeable_AmmoBag_C_2147465335"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 7,
      },
      last = "2026-12-14",
      n = 7,
      params = {
        {name = "OldState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {OldState = "5", self = "BP_container_Double_doors_C BP_container_Double_doors_2"}, heist = "party_powder", t = 0},
        {args = {OldState = "5", self = "BP_FOR_FenceDoor_01_C BP_FOR_FenceDoor_01_2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "bEnabled", type = "Bool"},
      },
      samples = {
        {args = {bEnabled = "false", self = "SBZAICharacterInteractableComponent SBZInteractableComponent"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 21,
      },
      last = "2026-12-14",
      n = 21,
      params = {
        {name = "bOldInteractionEnabled", type = "Bool"},
      },
      samples = {
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent SBZInteractable"}, heist = "party_powder", t = 0},
        {args = {bOldInteractionEnabled = "true", self = "SBZInteractableComponent initial_SBZInteractable"}, heist = "party_powder", t = 0},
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
    ["/Script/Starbreeze.SBZMissionState:Multicast_SetDrama"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewDrama", type = "Float"},
        {name = "RequestedDrama", type = "Float"},
      },
      samples = {
        {args = {NewDrama = "0.049", RequestedDrama = "0.049", self = "BP_HeistGameState_C BP_HeistGameState_C_2147466659"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock5"}, heist = "party_powder", t = 0},
        {args = {self = "BP_Keypad_C BP_Keypad_2"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZOnlineSlotsSync:OnRep_SlotsData"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147465681"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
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
        party_powder = 4,
      },
      last = "2026-12-14",
      n = 4,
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
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetOverskillProgression"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "100", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetSecondaryEquippableAmmoLoaded"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "NewCurrentValue", type = "Float"},
      },
      samples = {
        {args = {NewCurrentValue = "3", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPropDamageComponent:OnRep_DamagePools"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
      params = {
        {name = "OldDamagePool", type = "Array"},
      },
      samples = {
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "party_powder", t = 0},
        {args = {OldDamagePool = "userdata", self = "SBZPropDamageComponent SBZPropDamageComponent"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 16,
      },
      last = "2026-12-14",
      n = 16,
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
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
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
  },
  meta = {
    duration = 0,
    ended = "2026-12-14 17:02:39",
    endedBy = "level load",
    first = "2026-12-14",
    heist = "party_powder",
    kind = "heist",
    last = "2026-12-14",
    map = "Bust",
    result = "left",
    saved = "2026-12-14 17:02:39",
    sessions = 0,
    started = "2026-12-14 17:02:39",
    version = 2,
  },
  missions = {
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
  },
  values = {
    character = {
      CH_Taser_C = {
        first = "2026-12-14",
        heist = "party_powder",
        kind = "enemy",
        n = 1,
        type = "taser",
      },
    },
  },
}
