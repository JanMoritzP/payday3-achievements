# SBZHackableActor

[Back to all classes](../functions.md)

## Multicast_SetState

`Multicast_SetState(Enum<ESBZHackableActorState> NewState)`  
`/Script/Starbreeze.SBZHackableActor:Multicast_SetState`

- Calls: 15 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (14), Rock the Cradle (1)
- Samples:
  - `[Rock the Cradle t=251s] self=BP_HackableNetworkBox_NoActiveWaypoint_C BP_HackableNetworkBox_2  NewState=6`
  - `[Turbid Station t=26s] self=BP_GenericHackableComputer_C BP_GenericHackableComputer_Vault_01  NewState=1`
  - `[Turbid Station t=44s] self=BP_HackableTrainDoorPanel_C BP_HackableTrainDoor_Panel_01_B  NewState=5`

## OnRep_ReplicatedData

`OnRep_ReplicatedData(Struct<SBZHackableActorReplicatedData> OldData)`  
`/Script/Starbreeze.SBZHackableActor:OnRep_ReplicatedData`

- Calls: 3 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=2s] self=BP_GenericHackableComputer_NoActiveWaypoint_C BP_GenericHackableComputer_Owner  OldData=ScriptStruct SBZHackableActorReplicatedData`
  - `[Turbid Station t=1s] self=BP_GenericHackableComputer_NoActiveWaypoint_C BP_GenericHackableComputer_ControlRoom_1_01  OldData=ScriptStruct SBZHackableActorReplicatedData`
  - `[Party Powder t=1s] self=BP_GenericHackableComputer_C ComputerOffice4  OldData=ScriptStruct SBZHackableActorReplicatedData`
