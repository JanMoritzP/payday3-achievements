# SBZCharacter

[Back to all classes](../functions.md)

## HandleTakePointDamage

`HandleTakePointDamage(Object DamagedActor, Float Damage, Object InstigatedBy, Struct<Vector> HitLocation, Object HitComponent, Name BoneName, Struct<Vector> ShotFromDirection, Object DamageType, Object DamageCauser)`  
`/Script/Starbreeze.SBZCharacter:HandleTakePointDamage`

- Calls: 12213 (hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`damage.dealt`](../events.md#damagedealt)
- Where: Turbid Station (4379), Road Rage (3609), Party Powder (2182), Rock the Cradle (2043)
- Samples:
  - `[Road Rage t=121s] self=CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799  BoneName=str "LeftForeArm"  Damage=43.400  DamageCauser=BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147470622  DamageType=BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C  DamagedActor=CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799  HitComponent=SBZSkeletalMeshComponentBudgeted CharacterMesh0  HitLocation=ScriptStruct Vector  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147471148  ShotFromDirection=ScriptStruct Vector`
  - `[Road Rage t=121s] self=CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799  BoneName=str "Spine1"  Damage=43.400  DamageCauser=BP_RangedWeapon_Revolver_Justicar_C BP_RangedWeapon_Revolver_Justicar_C_2147470622  DamageType=BP_DamageType_Justicar_C Default__BP_DamageType_Justicar_C  DamagedActor=CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799  HitComponent=SBZSkeletalMeshComponentBudgeted CharacterMesh0  HitLocation=ScriptStruct Vector  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147471148  ShotFromDirection=ScriptStruct Vector`
  - `[Rock the Cradle t=18s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899  BoneName=str "Hips"  Damage=90.100  DamageCauser=BP_RangedWeapon_Pistol_S40_C BP_RangedWeapon_Pistol_S40_C_2147432117  DamageType=SBZBulletDamageType Default__SBZBulletDamageType  DamagedActor=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899  HitComponent=SBZSkeletalMeshComponentBudgeted CharacterMesh0  HitLocation=ScriptStruct Vector  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147435300  ShotFromDirection=ScriptStruct Vector`
  - `[Rock the Cradle t=19s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899  BoneName=str "LeftForeArm"  Damage=90.100  DamageCauser=BP_RangedWeapon_Pistol_S40_C BP_RangedWeapon_Pistol_S40_C_2147432117  DamageType=SBZBulletDamageType Default__SBZBulletDamageType  DamagedActor=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899  HitComponent=SBZSkeletalMeshComponentBudgeted CharacterMesh0  HitLocation=ScriptStruct Vector  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147435300  ShotFromDirection=ScriptStruct Vector`
  - `[Turbid Station t=23s] self=CH_Fool_C CH_Fool_C_2147402279  BoneName=str "None"  Damage=6  DamageCauser=BP_RangedWeapon_Pistol_AI_C BP_RangedWeapon_Pistol_AI_C_2147401655  DamageType=SBZBulletDamageType Default__SBZBulletDamageType  DamagedActor=CH_Fool_C CH_Fool_C_2147402279  HitComponent=CapsuleComponent CollisionCylinder  HitLocation=ScriptStruct Vector  InstigatedBy=userdata  ShotFromDirection=ScriptStruct Vector`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671  BoneName=str "Head"  Damage=149.330  DamageCauser=BP_RangedWeapon_Pistol_GarstiniViper_C BP_RangedWeapon_Pistol_GarstiniViper_C_2147402211  DamageType=SBZBulletDamageType Default__SBZBulletDamageType  DamagedActor=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671  HitComponent=SBZSkeletalMeshComponentBudgeted CharacterMesh0  HitLocation=ScriptStruct Vector  InstigatedBy=userdata  ShotFromDirection=ScriptStruct Vector`

## HandleTakeRadialDamage

`HandleTakeRadialDamage(Object DamagedActor, Float Damage, Object InstigatedBy, Array HitInfos, Struct<RadialDamageParams> Params, Struct<Vector> Origin, Object DamageType, Object DamageCauser)`  
`/Script/Starbreeze.SBZCharacter:HandleTakeRadialDamage`

- Calls: 488 (hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`damage.dealt`](../events.md#damagedealt)
- Where: Turbid Station (240), Road Rage (109), Rock the Cradle (109), Party Powder (30)
- Samples:
  - `[Road Rage t=140s] self=CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466570  Damage=565.565  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466570  HitInfos=userdata  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147471148  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`
  - `[Road Rage t=140s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466580  Damage=79.654  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147468582  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147466580  HitInfos=userdata  InstigatedBy=BP_PlayerController_C BP_PlayerController_C_2147471148  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`
  - `[Rock the Cradle t=234s] self=CH_Empress_C CH_Empress_C_2147432084  Damage=10.753  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_Empress_C CH_Empress_C_2147432084  HitInfos=userdata  InstigatedBy=userdata  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`
  - `[Rock the Cradle t=234s] self=CH_Dozer_C CH_Dozer_C_2147429406  Damage=544.311  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147431865  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_Dozer_C CH_Dozer_C_2147429406  HitInfos=userdata  InstigatedBy=userdata  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`
  - `[Turbid Station t=119s] self=CH_Wolf_C CH_Wolf_C_2147402088  Damage=34.535  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147402008  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_Wolf_C CH_Wolf_C_2147402088  HitInfos=userdata  InstigatedBy=userdata  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`
  - `[Turbid Station t=119s] self=CH_SWAT_AR_C CH_SWAT_AR_C_2147400554  Damage=742.092  DamageCauser=BP_Throwable_FragGrenade_C BP_Throwable_FragGrenade_C_2147402008  DamageType=DT_Throwable_FragGrenade_C Default__DT_Throwable_FragGrenade_C  DamagedActor=CH_SWAT_AR_C CH_SWAT_AR_C_2147400554  HitInfos=userdata  InstigatedBy=userdata  Origin=ScriptStruct Vector  Params=ScriptStruct RadialDamageParams`

## Multicast_ActivateMelee

`Multicast_ActivateMelee(Bool bIsHeavy, Int InAnimationIndex)`  
`/Script/Starbreeze.SBZCharacter:Multicast_ActivateMelee`

- Calls: 49 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (21), Rock the Cradle (11), Party Powder (11), Road Rage (6)
- Samples:
  - `[Road Rage t=33s] self=CH_Chains_C CH_Chains_C_2147470720  InAnimationIndex=-1  bIsHeavy=false`
  - `[Road Rage t=37s] self=CH_Chains_C CH_Chains_C_2147470720  InAnimationIndex=-1  bIsHeavy=false`
  - `[Rock the Cradle t=44s] self=CH_Fool_C CH_Fool_C_2147432378  InAnimationIndex=-1  bIsHeavy=false`
  - `[Rock the Cradle t=44s] self=CH_Fool_C CH_Fool_C_2147432378  InAnimationIndex=-1  bIsHeavy=false`
  - `[Turbid Station t=6s] self=CH_Fool_C CH_Fool_C_2147402279  InAnimationIndex=-1  bIsHeavy=false`
  - `[Turbid Station t=20s] self=CH_Fool_C CH_Fool_C_2147402279  InAnimationIndex=-1  bIsHeavy=false`

## Multicast_CancelMelee

`Multicast_CancelMelee()`  
`/Script/Starbreeze.SBZCharacter:Multicast_CancelMelee`

- Calls: 12 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (5), Party Powder (4), Rock the Cradle (2), Road Rage (1)
- Samples:
  - `[Road Rage t=44s] self=CH_Fool_C CH_Fool_C_2147470749`
  - `[Rock the Cradle t=45s] self=CH_Fool_C CH_Fool_C_2147432378`
  - `[Rock the Cradle t=500s] self=CH_Fool_C CH_Fool_C_2147432378`
  - `[Turbid Station t=7s] self=CH_Fool_C CH_Fool_C_2147402279`
  - `[Turbid Station t=52s] self=CH_Fool_C CH_Fool_C_2147402279`
  - `[Party Powder t=14s] self=CH_Star_C CH_Star_C_2147466150`

## Multicast_DisableThrowState

`Multicast_DisableThrowState()`  
`/Script/Starbreeze.SBZCharacter:Multicast_DisableThrowState`

- Calls: 208 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (67), Rock the Cradle (59), Road Rage (56), Party Powder (26)
- Samples:
  - `[Road Rage t=29s] self=CH_Chains_C CH_Chains_C_2147470720`
  - `[Road Rage t=71s] self=CH_Fool_C CH_Fool_C_2147470749`
  - `[Rock the Cradle t=163s] self=CH_Chains_C CH_Chains_C_2147432293`
  - `[Rock the Cradle t=163s] self=CH_Chains_C CH_Chains_C_2147432293`
  - `[Turbid Station t=119s] self=CH_Wolf_C CH_Wolf_C_2147402088`
  - `[Turbid Station t=132s] self=CH_Grenadier_C CH_Grenadier_C_2147400409`

## Multicast_EnableThrowState

`Multicast_EnableThrowState()`  
`/Script/Starbreeze.SBZCharacter:Multicast_EnableThrowState`

- Calls: 208 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (67), Rock the Cradle (59), Road Rage (56), Party Powder (26)
- Samples:
  - `[Road Rage t=29s] self=CH_Chains_C CH_Chains_C_2147470720`
  - `[Road Rage t=71s] self=CH_Fool_C CH_Fool_C_2147470749`
  - `[Rock the Cradle t=163s] self=CH_Chains_C CH_Chains_C_2147432293`
  - `[Rock the Cradle t=163s] self=CH_Chains_C CH_Chains_C_2147432293`
  - `[Turbid Station t=118s] self=CH_Wolf_C CH_Wolf_C_2147402088`
  - `[Turbid Station t=132s] self=CH_Grenadier_C CH_Grenadier_C_2147400409`

## Multicast_HumanShieldInstigatorSlotReached

`Multicast_HumanShieldInstigatorSlotReached()`  
`/Script/Starbreeze.SBZCharacter:Multicast_HumanShieldInstigatorSlotReached`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`humanshield.taken`](../events.md#humanshieldtaken)
- Where: Turbid Station (2), Rock the Cradle (2)
- Samples:
  - `[Rock the Cradle t=33s] self=CH_Empress_C CH_Empress_C_2147432084`
  - `[Rock the Cradle t=500s] self=CH_Fool_C CH_Fool_C_2147432378`
  - `[Turbid Station t=567s] self=CH_Hoxton_C CH_Hoxton_C_2147402192`
  - `[Turbid Station t=590s] self=CH_Hoxton_C CH_Hoxton_C_2147402192`

## Multicast_OnKill

`Multicast_OnKill()`  
`/Script/Starbreeze.SBZCharacter:Multicast_OnKill`

- Calls: 1612 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`enemy.killed`](../events.md#enemykilled)
- Where: Turbid Station (672), Road Rage (444), Rock the Cradle (394), Party Powder (102)
- Samples:
  - `[Road Rage t=119s] self=CH_Taser_C CH_Taser_C_2147466802`
  - `[Road Rage t=119s] self=CH_Taser_C CH_Taser_C_2147466802`
  - `[Rock the Cradle t=19s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899`
  - `[Rock the Cradle t=19s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`

## Multicast_OnPickupCarryActor

`Multicast_OnPickupCarryActor(UInt64 NetID)`  
`/Script/Starbreeze.SBZCharacter:Multicast_OnPickupCarryActor`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (2), Rock the Cradle (2)
- Samples:
  - `[Rock the Cradle t=33s] self=CH_Empress_C CH_Empress_C_2147432084  NetID=24`
  - `[Rock the Cradle t=500s] self=CH_Fool_C CH_Fool_C_2147432378  NetID=7184`
  - `[Turbid Station t=567s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NetID=8142`
  - `[Turbid Station t=590s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NetID=8738`

## Multicast_OnThrowCarryActor

`Multicast_OnThrowCarryActor(UInt64 NetID, Bool bInIsCarriedLastHitByIgnored)`  
`/Script/Starbreeze.SBZCharacter:Multicast_OnThrowCarryActor`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (2), Rock the Cradle (2)
- Samples:
  - `[Rock the Cradle t=35s] self=CH_Empress_C CH_Empress_C_2147432084  NetID=24  bInIsCarriedLastHitByIgnored=false`
  - `[Rock the Cradle t=504s] self=CH_Fool_C CH_Fool_C_2147432378  NetID=7184  bInIsCarriedLastHitByIgnored=false`
  - `[Turbid Station t=575s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NetID=8142  bInIsCarriedLastHitByIgnored=false`
  - `[Turbid Station t=597s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NetID=8738  bInIsCarriedLastHitByIgnored=false`

## Multicast_SetCurrentPlaceableIndex

`Multicast_SetCurrentPlaceableIndex(Int NewPlaceableIndex)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentPlaceableIndex`

- Calls: 16 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (4), Road Rage (4), Rock the Cradle (4), Party Powder (4)
- Samples:
  - `[Road Rage t=2s] self=CH_Fool_C CH_Fool_C_2147470749  NewPlaceableIndex=0`
  - `[Road Rage t=2s] self=CH_Chains_C CH_Chains_C_2147470720  NewPlaceableIndex=0`
  - `[Rock the Cradle t=3s] self=CH_Fool_C CH_Fool_C_2147432378  NewPlaceableIndex=0`
  - `[Rock the Cradle t=3s] self=CH_Chains_C CH_Chains_C_2147432293  NewPlaceableIndex=0`
  - `[Turbid Station t=18s] self=CH_Fool_C CH_Fool_C_2147402279  NewPlaceableIndex=0`
  - `[Turbid Station t=18s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NewPlaceableIndex=0`

## Multicast_SetCurrentThrowableIndex

`Multicast_SetCurrentThrowableIndex(Int NewThrowableIndex)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetCurrentThrowableIndex`

- Calls: 821 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (310), Road Rage (234), Rock the Cradle (183), Party Powder (94)
- Samples:
  - `[Road Rage t=2s] self=CH_Fool_C CH_Fool_C_2147470749  NewThrowableIndex=0`
  - `[Road Rage t=2s] self=CH_Chains_C CH_Chains_C_2147470720  NewThrowableIndex=0`
  - `[Rock the Cradle t=3s] self=CH_Fool_C CH_Fool_C_2147432378  NewThrowableIndex=0`
  - `[Rock the Cradle t=3s] self=CH_Chains_C CH_Chains_C_2147432293  NewThrowableIndex=0`
  - `[Turbid Station t=18s] self=CH_Fool_C CH_Fool_C_2147402279  NewThrowableIndex=0`
  - `[Turbid Station t=18s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  NewThrowableIndex=0`

## Multicast_SetEnableRandomMeshScale

`Multicast_SetEnableRandomMeshScale(Bool bInEnableRandomMeshScale)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetEnableRandomMeshScale`

- Calls: 19 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (9), Road Rage (7), Rock the Cradle (3)
- Samples:
  - `[Road Rage t=0s] self=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569  bInEnableRandomMeshScale=true`
  - `[Road Rage t=0s] self=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588  bInEnableRandomMeshScale=true`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431846  bInEnableRandomMeshScale=true`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431843  bInEnableRandomMeshScale=true`
  - `[Turbid Station t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147402025  bInEnableRandomMeshScale=true`
  - `[Turbid Station t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401980  bInEnableRandomMeshScale=true`

## Multicast_SetEquipStateAndIndex

`Multicast_SetEquipStateAndIndex(Byte InEquipStateAndIndex)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetEquipStateAndIndex`

- Calls: 3001 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1195), Rock the Cradle (964), Road Rage (842)
- Samples:
  - `[Road Rage t=0s] self=CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566  InEquipStateAndIndex=1`
  - `[Road Rage t=0s] self=CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566  InEquipStateAndIndex=17`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431902  InEquipStateAndIndex=1`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431899  InEquipStateAndIndex=1`
  - `[Turbid Station t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147402025  InEquipStateAndIndex=1`
  - `[Turbid Station t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401980  InEquipStateAndIndex=1`

## Multicast_SetHET5TanSkill

`Multicast_SetHET5TanSkill(Bool bIsTanSkill)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetHET5TanSkill`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (23)
- Samples:
  - `[Turbid Station t=646s] self=CH_Grenadier_C CH_Grenadier_C_2147388673  bIsTanSkill=true`
  - `[Turbid Station t=649s] self=CH_Grenadier_C CH_Grenadier_C_2147389651  bIsTanSkill=true`

## Multicast_SetMarked

`Multicast_SetMarked(Bool bIsMarked)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetMarked`

- Calls: 188 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (69), Turbid Station (63), Road Rage (44), Party Powder (12)
- Samples:
  - `[Road Rage t=207s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147463957  bIsMarked=true`
  - `[Road Rage t=207s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147463957  bIsMarked=false`
  - `[Rock the Cradle t=260s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147428985  bIsMarked=true`
  - `[Rock the Cradle t=260s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147428985  bIsMarked=false`
  - `[Turbid Station t=403s] self=CH_SWAT_SHIELD_C CH_SWAT_SHIELD_C_2147395025  bIsMarked=true`
  - `[Turbid Station t=403s] self=CH_SWAT_SHIELD_C CH_SWAT_SHIELD_C_2147395025  bIsMarked=false`

## Multicast_SetStance

`Multicast_SetStance(Enum<ESBZCharacterStance> NewStance)`  
`/Script/Starbreeze.SBZCharacter:Multicast_SetStance`

- Calls: 278 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (210), Turbid Station (37), Road Rage (25), Party Powder (6)
- Samples:
  - `[Road Rage t=0s] self=CH_CrewAI_Hoxton_C CH_CrewAI_Hoxton_C_2147470566  NewStance=4`
  - `[Road Rage t=0s] self=CH_Chains_C CH_Chains_C_2147470720  NewStance=4`
  - `[Rock the Cradle t=17s] self=CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190  NewStance=5`
  - `[Rock the Cradle t=17s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431902  NewStance=4`
  - `[Turbid Station t=0s] self=CH_Chains_C CH_Chains_C_2147402130  NewStance=4`
  - `[Turbid Station t=1s] self=CH_Fool_C CH_Fool_C_2147402279  NewStance=4`

## Multicast_StartTargeting

`Multicast_StartTargeting()`  
`/Script/Starbreeze.SBZCharacter:Multicast_StartTargeting`

- Calls: 2345 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1040), Road Rage (930), Rock the Cradle (375)
- Samples:
  - `[Road Rage t=123s] self=CH_Sniper_C CH_Sniper_C_2147466792`
  - `[Road Rage t=124s] self=CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466762`
  - `[Rock the Cradle t=21s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431902`
  - `[Rock the Cradle t=32s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431846`
  - `[Turbid Station t=23s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`

## Multicast_StopRecoil

`Multicast_StopRecoil(Bool bWasCancelled)`  
`/Script/Starbreeze.SBZCharacter:Multicast_StopRecoil`

- Calls: 3001 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (2145), Rock the Cradle (665), Turbid Station (191)
- Samples:
  - `[Road Rage t=120s] self=CH_Chains_C CH_Chains_C_2147470720  bWasCancelled=false`
  - `[Road Rage t=121s] self=CH_Fool_C CH_Fool_C_2147470749  bWasCancelled=false`
  - `[Rock the Cradle t=18s] self=CH_Chains_C CH_Chains_C_2147432293  bWasCancelled=false`
  - `[Rock the Cradle t=19s] self=CH_Chains_C CH_Chains_C_2147432293  bWasCancelled=false`
  - `[Turbid Station t=23s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671  bWasCancelled=false`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671  bWasCancelled=false`

## Multicast_StopTargeting

`Multicast_StopTargeting()`  
`/Script/Starbreeze.SBZCharacter:Multicast_StopTargeting`

- Calls: 2342 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1037), Road Rage (930), Rock the Cradle (375)
- Samples:
  - `[Road Rage t=125s] self=CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466762`
  - `[Road Rage t=125s] self=CH_SWAT_Shotgun_HEAVY_C CH_SWAT_Shotgun_HEAVY_C_2147466694`
  - `[Rock the Cradle t=22s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431902`
  - `[Rock the Cradle t=33s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147431846`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`
  - `[Turbid Station t=24s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147401671`

## OnRep_BagHandleArray

`OnRep_BagHandleArray(Array OldBagHandleArray)`  
`/Script/Starbreeze.SBZCharacter:OnRep_BagHandleArray`

- Calls: 214 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (78), Rock the Cradle (74), Turbid Station (62)
- Samples:
  - `[Road Rage t=11s] self=CH_Chains_C CH_Chains_C_2147470720  OldBagHandleArray=userdata`
  - `[Road Rage t=29s] self=CH_Chains_C CH_Chains_C_2147470720  OldBagHandleArray=userdata`
  - `[Rock the Cradle t=151s] self=CH_Chains_C CH_Chains_C_2147432293  OldBagHandleArray=userdata`
  - `[Rock the Cradle t=161s] self=CH_Chains_C CH_Chains_C_2147432293  OldBagHandleArray=userdata`
  - `[Turbid Station t=39s] self=CH_Fool_C CH_Fool_C_2147402279  OldBagHandleArray=userdata`
  - `[Turbid Station t=68s] self=CH_Fool_C CH_Fool_C_2147402279  OldBagHandleArray=userdata`

## OnRep_CurrentPlaceableIndex

`OnRep_CurrentPlaceableIndex(Int OldPlaceableIndex)`  
`/Script/Starbreeze.SBZCharacter:OnRep_CurrentPlaceableIndex`

- Calls: 2 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2)
- Samples:
  - `[Party Powder t=0s] self=CH_Hoxton_C CH_Hoxton_C_2147466250  OldPlaceableIndex=-1`
  - `[Party Powder t=0s] self=CH_Star_C CH_Star_C_2147466150  OldPlaceableIndex=-1`

## OnRep_CurrentThrowableIndex

`OnRep_CurrentThrowableIndex(Int OldThrowableIndex)`  
`/Script/Starbreeze.SBZCharacter:OnRep_CurrentThrowableIndex`

- Calls: 31 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (20), Rock the Cradle (4), Turbid Station (4), Road Rage (3)
- Samples:
  - `[Road Rage t=2s] self=CH_Fool_C CH_Fool_C_2147470749  OldThrowableIndex=-1`
  - `[Road Rage t=2s] self=CH_Chains_C CH_Chains_C_2147470720  OldThrowableIndex=-1`
  - `[Rock the Cradle t=3s] self=CH_Fool_C CH_Fool_C_2147432378  OldThrowableIndex=-1`
  - `[Rock the Cradle t=3s] self=CH_Chains_C CH_Chains_C_2147432293  OldThrowableIndex=-1`
  - `[Turbid Station t=18s] self=CH_Fool_C CH_Fool_C_2147402279  OldThrowableIndex=-1`
  - `[Turbid Station t=18s] self=CH_Hoxton_C CH_Hoxton_C_2147402192  OldThrowableIndex=-1`

## OnRep_EquipStateAndIndex

`OnRep_EquipStateAndIndex()`  
`/Script/Starbreeze.SBZCharacter:OnRep_EquipStateAndIndex`

- Calls: 42 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (35), Rock the Cradle (6), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147434896`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147434892`
  - `[Turbid Station t=1s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147404151`
  - `[Party Powder t=0s] self=CH_Cop_Street_C CH_Cop_Street_C_2147371126`
  - `[Party Powder t=0s] self=CH_Cop_Street_C CH_Cop_Street_C_2147371056`
  - `[Party Powder t=0s] self=CH_Dozer_C CH_Dozer_C_2147466431`

## OnRep_RandomMeshScaleEnabled

`OnRep_RandomMeshScaleEnabled()`  
`/Script/Starbreeze.SBZCharacter:OnRep_RandomMeshScaleEnabled`

- Calls: 22 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (10), Road Rage (7), Rock the Cradle (5)
- Samples:
  - `[Road Rage t=0s] self=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147470569`
  - `[Road Rage t=0s] self=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468588`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147434892`
  - `[Rock the Cradle t=1s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147434595`
  - `[Turbid Station t=1s] self=CH_Civilian_Murk_QRWorker_male_01_C CH_Civilian_Murk_QRWorker_male_01_C_2147404162`
  - `[Turbid Station t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147402025`

## OnRep_ReplicatedEquippableState

`OnRep_ReplicatedEquippableState()`  
`/Script/Starbreeze.SBZCharacter:OnRep_ReplicatedEquippableState`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=CH_SWAT_SMG_HEAVY_C CH_SWAT_SMG_HEAVY_C_2147466370`

## OnRep_Seed

`OnRep_Seed()`  
`/Script/Starbreeze.SBZCharacter:OnRep_Seed`

- Calls: 1157 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (391), Rock the Cradle (332), Road Rage (276), Party Powder (158)
- Samples:
  - `[Road Rage t=2s] self=CH_Fool_C CH_Fool_C_2147470749`
  - `[Road Rage t=2s] self=CH_Chains_C CH_Chains_C_2147470720`
  - `[Rock the Cradle t=0s] self=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147434900`
  - `[Rock the Cradle t=0s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147434896`
  - `[Turbid Station t=1s] self=CH_Civilian_Murk_QRWorker_male_01_C CH_Civilian_Murk_QRWorker_male_01_C_2147404162`
  - `[Turbid Station t=1s] self=CH_SecurityGuard_C CH_SecurityGuard_C_2147404151`

## OnRep_Stance

`OnRep_Stance(Enum<ESBZCharacterStance> InStance)`  
`/Script/Starbreeze.SBZCharacter:OnRep_Stance`

- Calls: 992 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (373), Road Rage (264), Rock the Cradle (219), Party Powder (136)
- Samples:
  - `[Road Rage t=118s] self=CH_Taser_C CH_Taser_C_2147466802  InStance=0`
  - `[Road Rage t=118s] self=CH_SWAT_Shotgun_C CH_SWAT_Shotgun_C_2147466799  InStance=0`
  - `[Rock the Cradle t=62s] self=CH_ArmedCop_C CH_ArmedCop_C_2147430158  InStance=0`
  - `[Rock the Cradle t=62s] self=CH_ArmedCop_C CH_ArmedCop_C_2147430155  InStance=0`
  - `[Turbid Station t=86s] self=CH_SWAT_AR_C CH_SWAT_AR_C_2147400554  InStance=0`
  - `[Turbid Station t=86s] self=CH_SWAT_AR_HEAVY_C CH_SWAT_AR_HEAVY_C_2147400550  InStance=0`
