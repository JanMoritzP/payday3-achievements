# SBZReplicatedIntStateActor

[Back to all classes](../functions.md)

## Multicast_SetState

`Multicast_SetState(Int NewState)`  
`/Script/Starbreeze.SBZReplicatedIntStateActor:Multicast_SetState`

- Calls: 19 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (13), Rock the Cradle (3), Turbid Station (3)
- Samples:
  - `[Road Rage t=9s] self=BP_WheelRamp_interactable_C BP_WheelRamp_interactable_Pickup7  NewState=3`
  - `[Road Rage t=12s] self=BP_WheelRamp_interactable_C BP_WheelRamp_interactable_Location3_5  NewState=0`
  - `[Rock the Cradle t=180s] self=BP_ReplicatedBinaryActor_HelicopterCage_1_C BP_ReplicatedBinaryActor_HelicopterCage_1  NewState=1`
  - `[Rock the Cradle t=181s] self=BP_ReplicatedBinaryActor_HelicopterCage_1_C BP_ReplicatedBinaryActor_HelicopterCage_1  NewState=2`
  - `[Turbid Station t=210s] self=BP_Signalflare_C BP_Signalflare_2  NewState=1`
  - `[Turbid Station t=243s] self=BP_Signalflare_C BP_Signalflare_2  NewState=2`

## OnRep_State

`OnRep_State(Int OldState)`  
`/Script/Starbreeze.SBZReplicatedIntStateActor:OnRep_State`

- Calls: 15 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (14), Turbid Station (1)
- Samples:
  - `[Turbid Station t=62s] self=BP_Murk_LocationWhiteboard_C BP_Station_LocationWhiteboard2  OldState=4`
  - `[Party Powder t=0s] self=BP_Meth_HydrogenChloride_C BP_Meth_HydrogenChloride_2  OldState=0`
  - `[Party Powder t=0s] self=BP_Meth_MuriaticAcid_C BP_Meth_MuriaticAcid6  OldState=0`
