-- PD3Achievements collected game data (format: game/collect.lua).
-- One heist (party_powder, 2026-12-14 17:02:38).
return {
  events = {},
  functions = {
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
    ["/Script/Starbreeze.SBZAIBaseCharacter:OnRep_AgentId"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 33,
      },
      last = "2026-12-14",
      n = 33,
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
        party_powder = 32,
      },
      last = "2026-12-14",
      n = 32,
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
    ["/Script/Starbreeze.SBZAIExplosiveWeakPoint:Multicast_ReplicateExplosion"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "Result", type = "Struct<SBZExplosionResult>"},
      },
      samples = {
        {args = {Result = "ScriptStruct SBZExplosionResult", self = "AITaserBattery_C AITaserBattery"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPoint:Multicast_OnWeakPointDestroyed"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "AITaserBattery_C AITaserBattery"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:Multicast_SetWeakPointHealth"] = {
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
        {args = {NewCurrentValue = "0", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAIWeakPointAttributeSet:OnRep_WeakPointHealth"] = {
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
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 0},
        {args = {OldValue = "ScriptStruct GameplayAttributeData", self = "SBZAIWeakPointAttributeSet SBZAIWeakPointAttributeSet"}, heist = "party_powder", t = 0},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 12,
      },
      last = "2026-12-14",
      n = 12,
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
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465843"}, heist = "party_powder", t = 1},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465810"}, heist = "party_powder", t = 1},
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
        party_powder = 13,
      },
      last = "2026-12-14",
      n = 13,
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
    ["/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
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
        party_powder = 35,
      },
      last = "2026-12-14",
      n = 35,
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
        party_powder = 35,
      },
      last = "2026-12-14",
      n = 35,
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
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465865"}, heist = "party_powder", t = 1},
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465859"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZGate:OnRep_State"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {
        {name = "OldState", type = "Enum<ESBZGateState>"},
      },
      samples = {
        {args = {OldState = "5", self = "BP_container_Double_doors_C BP_container_Double_doors5"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 30,
      },
      last = "2026-12-14",
      n = 30,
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
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock6"}, heist = "party_powder", t = 1},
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
        party_powder = 1,
      },
      last = "2026-12-14",
      n = 1,
      params = {},
      samples = {
        {args = {self = "SBZOnlineSlotsSync SBZOnlineSlotsSync_2147465681"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPawnAttributeSet:OnRep_Armor"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 8,
      },
      last = "2026-12-14",
      n = 8,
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
        party_powder = 6,
      },
      last = "2026-12-14",
      n = 6,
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
    ["/Script/Starbreeze.SBZPlaceableWeaponBagItem:OnRep_ReplicatedMarkerInfo"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 5,
      },
      last = "2026-12-14",
      n = 5,
      params = {},
      samples = {
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465843"}, heist = "party_powder", t = 1},
        {args = {self = "BP_OverkillBag_C BP_OverkillBag_C_2147465810"}, heist = "party_powder", t = 1},
      },
      src = {
        catalog = true,
      },
    },
    ["/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetArmorTrauma"] = {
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
        {args = {NewCurrentValue = "130.320", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 1},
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
        {args = {NewCurrentValue = "4", self = "SBZPlayerAttributeSet SBZPlayerAttributeSet"}, heist = "party_powder", t = 1},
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
    ["/Script/Starbreeze.SBZPlayerCharacter:OnRep_DefeatTime"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "CH_Hoxton_C CH_Hoxton_C_2147466250"}, heist = "party_powder", t = 0},
        {args = {self = "CH_Star_C CH_Star_C_2147466150"}, heist = "party_powder", t = 0},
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
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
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
    ["/Script/Starbreeze.SBZThrowable:OnRep_SpawnIndex"] = {
      first = "2026-12-14",
      heists = {
        party_powder = 2,
      },
      last = "2026-12-14",
      n = 2,
      params = {},
      samples = {
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465865"}, heist = "party_powder", t = 1},
        {args = {self = "BP_Throwable_Flashbang_C BP_Throwable_Flashbang_C_2147465859"}, heist = "party_powder", t = 1},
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
    duration = 1,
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
    started = "2026-12-14 17:02:38",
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
  },
  values = {},
}
