# SBZPlaceableCharges

[Back to all classes](../functions.md)

## Multicast_Fall

`Multicast_Fall(Struct<Vector> InStartLocation, Struct<Vector> InTargetLocation, Struct<Quat> InTargetQuat)`  
`/Script/Starbreeze.SBZPlaceableCharges:Multicast_Fall`

- Calls: 3 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (3)
- Samples:
  - `[Turbid Station t=447s] self=BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147393490  InStartLocation=ScriptStruct Vector  InTargetLocation=ScriptStruct Vector  InTargetQuat=ScriptStruct Quat`
  - `[Turbid Station t=467s] self=BP_ArmorRepairKit_C BP_ArmorRepairKit_C_2147392877  InStartLocation=ScriptStruct Vector  InTargetLocation=ScriptStruct Vector  InTargetQuat=ScriptStruct Quat`

## Multicast_ReachedTargetLocation

`Multicast_ReachedTargetLocation(Struct<Vector> InTargetLocation, Struct<Rotator> InTargetRotation)`  
`/Script/Starbreeze.SBZPlaceableCharges:Multicast_ReachedTargetLocation`

- Calls: 44 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (21), Rock the Cradle (10), Road Rage (8), Party Powder (5)
- Samples:
  - `[Road Rage t=188s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`
  - `[Road Rage t=210s] self=BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147467185  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`
  - `[Rock the Cradle t=43s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`
  - `[Rock the Cradle t=46s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147430313  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`
  - `[Turbid Station t=110s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147401992  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`
  - `[Turbid Station t=113s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147400219  InTargetLocation=ScriptStruct Vector  InTargetRotation=ScriptStruct Rotator`

## Multicast_SetCharges

`Multicast_SetCharges(Float NewCharges)`  
`/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetCharges`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (7), Road Rage (7), Rock the Cradle (6), Party Powder (3)
- Samples:
  - `[Road Rage t=190s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534  NewCharges=5`
  - `[Road Rage t=211s] self=BP_Placeable_ArmorBag_C BP_Placeable_ArmorBag_C_2147467185  NewCharges=1`
  - `[Rock the Cradle t=253s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147431863  NewCharges=5`
  - `[Rock the Cradle t=255s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147431863  NewCharges=4`
  - `[Turbid Station t=280s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147401986  NewCharges=5`
  - `[Turbid Station t=358s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147401986  NewCharges=4`

## Multicast_SetPlaceableChargeState

`Multicast_SetPlaceableChargeState(Enum<ESBZPlaceableChargeState> NewPlaceableChargeState)`  
`/Script/Starbreeze.SBZPlaceableCharges:Multicast_SetPlaceableChargeState`

- Calls: 102 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (45), Rock the Cradle (24), Road Rage (22), Party Powder (11)
- Samples:
  - `[Road Rage t=188s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534  NewPlaceableChargeState=1`
  - `[Road Rage t=188s] self=BP_Placeable_DoctorBag_C BP_Placeable_DoctorBag_C_2147468534  NewPlaceableChargeState=2`
  - `[Rock the Cradle t=43s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855  NewPlaceableChargeState=1`
  - `[Rock the Cradle t=43s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147431855  NewPlaceableChargeState=2`
  - `[Turbid Station t=109s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147401992  NewPlaceableChargeState=1`
  - `[Turbid Station t=110s] self=BP_PlaceableSentry_C BP_PlaceableSentry_C_2147401992  NewPlaceableChargeState=2`

## OnRep_Charges

`OnRep_Charges(Float OldCharges)`  
`/Script/Starbreeze.SBZPlaceableCharges:OnRep_Charges`

- Calls: 133 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (42), Party Powder (41), Rock the Cradle (26), Road Rage (24)
- Samples:
  - `[Road Rage t=0s] self=BP_Level_FirstAidPack_C BP_FirstAidPack6  OldCharges=0`
  - `[Road Rage t=0s] self=BP_Level_AmmoBag_C BP_Level_AmmoBag_2  OldCharges=0`
  - `[Rock the Cradle t=2s] self=BP_Level_AmmoBag_C BP_Level_AmmoBag_2  OldCharges=0`
  - `[Rock the Cradle t=2s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit5  OldCharges=0`
  - `[Turbid Station t=1s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit4  OldCharges=0`
  - `[Turbid Station t=1s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit3  OldCharges=0`

## OnRep_PlaceableChargeState

`OnRep_PlaceableChargeState(Enum<ESBZPlaceableChargeState> OldPlaceableChargeState)`  
`/Script/Starbreeze.SBZPlaceableCharges:OnRep_PlaceableChargeState`

- Calls: 84 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (32), Turbid Station (24), Rock the Cradle (15), Road Rage (13)
- Samples:
  - `[Road Rage t=0s] self=BP_Level_FirstAidPack_C BP_FirstAidPack6  OldPlaceableChargeState=0`
  - `[Road Rage t=0s] self=BP_Level_AmmoBag_C BP_Level_AmmoBag_2  OldPlaceableChargeState=0`
  - `[Rock the Cradle t=2s] self=BP_Level_AmmoBag_C BP_Level_AmmoBag_2  OldPlaceableChargeState=0`
  - `[Rock the Cradle t=2s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit5  OldPlaceableChargeState=0`
  - `[Turbid Station t=1s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit4  OldPlaceableChargeState=0`
  - `[Turbid Station t=1s] self=BP_Level_ArmorRepairKit_C BP_Level_ArmorRepairKit3  OldPlaceableChargeState=0`
