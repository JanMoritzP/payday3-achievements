# SBZReplicatedBinaryStateActor

[Back to all classes](../functions.md)

## Multicast_SetState

`Multicast_SetState(Bool bNewState)`  
`/Script/Starbreeze.SBZReplicatedBinaryStateActor:Multicast_SetState`

- Calls: 96 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (69), Rock the Cradle (17), Road Rage (10)
- Samples:
  - `[Road Rage t=0s] self=BP_BollardControll_C BP_StaticInteraction_GateBox2_1  bNewState=true`
  - `[Road Rage t=8s] self=BP_WoodenCrate_C BP_WoodenCrate_2  bNewState=true`
  - `[Rock the Cradle t=26s] self=BP_ReplicatedCollision_C BP_ReplicatedCollision_Vent_05  bNewState=true`
  - `[Rock the Cradle t=26s] self=BP_ReplicatedCollision_C BP_ReplicatedCollision_Vent_06  bNewState=true`
  - `[Turbid Station t=36s] self=BP_WoodenCrate_SatellitePart_C BP_WoodenCrate_SatellitePart4  bNewState=true`
  - `[Turbid Station t=65s] self=BP_WoodenCrate_SatellitePart_C BP_WoodenCrate_SatellitePart2  bNewState=true`

## OnRep_State

`OnRep_State(Bool bOldState)`  
`/Script/Starbreeze.SBZReplicatedBinaryStateActor:OnRep_State`

- Calls: 50 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (49), Road Rage (1)
- Samples:
  - `[Road Rage t=25s] self=BP_MarkerZone_C BP_EscapeArea_DropNet  bOldState=false`
  - `[Party Powder t=0s] self=BUST_BPL_WallLamp_SWITCH_01_C BUST_BPL_WallLampIndustrial_01_PBL3  bOldState=true`
  - `[Party Powder t=0s] self=BP_BUS_SecurityShutter_01_C BP_BUS_SecurityShutter_13  bOldState=false`
