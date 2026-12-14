# SBZGate

[Back to all classes](../functions.md)

## Multicast_ReplicateExplosion

`Multicast_ReplicateExplosion(Struct<SBZExplosionResult> Result)`  
`/Script/Starbreeze.SBZGate:Multicast_ReplicateExplosion`

- Calls: 41 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (32), Turbid Station (8), Road Rage (1)
- Samples:
  - `[Road Rage t=79s] self=BP_ShippingContainer_02_Doors_C BP_ShippingContainer_02_Doors_2  Result=ScriptStruct SBZExplosionResult`
  - `[Rock the Cradle t=5s] self=BP_Ext_DoubleDoor_Glass_01_C BP_Mkp_Int_Door_01_Double_double_hinge3  Result=ScriptStruct SBZExplosionResult`
  - `[Rock the Cradle t=19s] self=BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor34  Result=ScriptStruct SBZExplosionResult`
  - `[Turbid Station t=16s] self=BP_Int_SingleDoor_Reinforced_Industrial_03_C BP_Int_SingleDoor_Reinforced_Industrial_6  Result=ScriptStruct SBZExplosionResult`
  - `[Turbid Station t=17s] self=BP_Int_SingleDoor_Reinforced_Industrial_03_C BP_Int_SingleDoor_Reinforced_Industrial_6  Result=ScriptStruct SBZExplosionResult`

## Multicast_SetState

`Multicast_SetState(Enum<ESBZGateState> InState)`  
`/Script/Starbreeze.SBZGate:Multicast_SetState`

- Calls: 84 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (47), Turbid Station (35), Road Rage (2)
- Samples:
  - `[Road Rage t=32s] self=BP_ext_door_01_Sliding_fence_512_C BP_ext_door_01_Sliding_fence_512_Front  InState=0`
  - `[Road Rage t=79s] self=BP_ShippingContainer_02_Doors_C BP_ShippingContainer_02_Doors_2  InState=1`
  - `[Rock the Cradle t=5s] self=BP_Ext_DoubleDoor_Glass_01_C BP_Mkp_Int_Door_01_Double_double_hinge3  InState=1`
  - `[Rock the Cradle t=19s] self=BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor34  InState=0`
  - `[Turbid Station t=16s] self=BP_Int_SingleDoor_Reinforced_Industrial_03_C BP_Int_SingleDoor_Reinforced_Industrial_6  InState=0`
  - `[Turbid Station t=17s] self=BP_Int_SingleDoor_Reinforced_Industrial_03_C BP_Int_SingleDoor_Reinforced_Industrial_6  InState=4`

## OnRep_State

`OnRep_State(Enum<ESBZGateState> OldState)`  
`/Script/Starbreeze.SBZGate:OnRep_State`

- Calls: 31 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (24), Rock the Cradle (4), Turbid Station (3)
- Samples:
  - `[Rock the Cradle t=94s] self=BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor31  OldState=4`
  - `[Rock the Cradle t=95s] self=BP_Int_SingleDoor_NightClub_02_C BP_InteractableStaticMeshDoor28  OldState=4`
  - `[Turbid Station t=31s] self=BP_Int_SingleDoor_Reinforced_Industrial_03_C BP_Int_SingleDoor_Reinforced_Industrial_8  OldState=4`
  - `[Turbid Station t=31s] self=BP_Int_DoubleDoor_Reinforced_Industrial_01_C BP_Int_DoubleDoor_Reinforced_Industrial_01_NB_1  OldState=3`
  - `[Party Powder t=1s] self=BP_container_Double_doors_C BP_container_Double_doors5  OldState=5`
  - `[Party Powder t=0s] self=BP_container_Double_doors_C BP_container_Double_doors_2  OldState=5`
