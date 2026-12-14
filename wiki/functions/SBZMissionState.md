# SBZMissionState

[Back to all classes](../functions.md)

## Multicast_IncrementPlayerStatistics

`Multicast_IncrementPlayerStatistics(Array InOutArray)`  
`/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics`

- Calls: 43 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (18), Turbid Station (15), Road Rage (10)
- Samples:
  - `[Road Rage t=342s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InOutArray=userdata`
  - `[Road Rage t=343s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InOutArray=userdata`
  - `[Rock the Cradle t=225s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InOutArray=userdata`
  - `[Rock the Cradle t=225s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InOutArray=userdata`
  - `[Turbid Station t=336s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InOutArray=userdata`
  - `[Turbid Station t=338s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InOutArray=userdata`

## Multicast_MissionEnd

`Multicast_MissionEnd(Struct<SBZEndMissionRequestData> RequestData)`  
`/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1), Road Rage (1), Rock the Cradle (1), Party Powder (1)
- Samples:
  - `[Road Rage t=415s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  RequestData=ScriptStruct SBZEndMissionRequestData`
  - `[Rock the Cradle t=513s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  RequestData=ScriptStruct SBZEndMissionRequestData`
  - `[Turbid Station t=657s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  RequestData=ScriptStruct SBZEndMissionRequestData`
  - `[Party Powder t=216s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659  RequestData=ScriptStruct SBZEndMissionRequestData`

## Multicast_MissionResult

`Multicast_MissionResult(Struct<SBZEndMissionResultData> InMissionResultData)`  
`/Script/Starbreeze.SBZMissionState:Multicast_MissionResult`

- Calls: 12 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`heist.completed`](../events.md#heistcompleted)
- Where: Turbid Station (4), Party Powder (4), Road Rage (2), Rock the Cradle (2)
- Samples:
  - `[Road Rage t=417s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Road Rage t=417s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Rock the Cradle t=516s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Rock the Cradle t=516s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Turbid Station t=659s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Turbid Station t=659s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InMissionResultData=ScriptStruct SBZEndMissionResultData`

## Multicast_SetAssaultPhaseEndReason

`Multicast_SetAssaultPhaseEndReason(Enum<EPD3AssaultPhase> InPhase, Enum<EPD3PhaseTransitionReason> InReason)`  
`/Script/Starbreeze.SBZMissionState:Multicast_SetAssaultPhaseEndReason`

- Calls: 14 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (6), Road Rage (6), Rock the Cradle (2)
- Samples:
  - `[Road Rage t=118s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InPhase=1  InReason=1`
  - `[Road Rage t=119s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InPhase=2  InReason=1`
  - `[Rock the Cradle t=212s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InPhase=1  InReason=1`
  - `[Rock the Cradle t=213s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InPhase=2  InReason=1`
  - `[Turbid Station t=86s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InPhase=1  InReason=1`
  - `[Turbid Station t=87s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InPhase=2  InReason=1`

## Multicast_SetDrama

`Multicast_SetDrama(Float NewDrama, Float RequestedDrama)`  
`/Script/Starbreeze.SBZMissionState:Multicast_SetDrama`

- Calls: 1143 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (422), Rock the Cradle (295), Road Rage (235), Party Powder (191)
- Samples:
  - `[Road Rage t=123s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewDrama=0.009  RequestedDrama=0.009`
  - `[Road Rage t=128s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewDrama=0.005  RequestedDrama=0.005`
  - `[Rock the Cradle t=222s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewDrama=0.027  RequestedDrama=0.027`
  - `[Rock the Cradle t=227s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewDrama=0.025  RequestedDrama=0.025`
  - `[Turbid Station t=103s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewDrama=0.027  RequestedDrama=0.027`
  - `[Turbid Station t=104s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewDrama=0.036  RequestedDrama=0.036`

## Multicast_SetDramaActivation

`Multicast_SetDramaActivation(Struct<PD3DramaActivationData> NewActivationData)`  
`/Script/Starbreeze.SBZMissionState:Multicast_SetDramaActivation`

- Calls: 14 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (6), Road Rage (6), Rock the Cradle (2)
- Samples:
  - `[Road Rage t=88s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewActivationData=ScriptStruct PD3DramaActivationData`
  - `[Road Rage t=118s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewActivationData=ScriptStruct PD3DramaActivationData`
  - `[Rock the Cradle t=182s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewActivationData=ScriptStruct PD3DramaActivationData`
  - `[Rock the Cradle t=212s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewActivationData=ScriptStruct PD3DramaActivationData`
  - `[Turbid Station t=56s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewActivationData=ScriptStruct PD3DramaActivationData`
  - `[Turbid Station t=86s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewActivationData=ScriptStruct PD3DramaActivationData`

## Multicast_SetEscapeTimeLeft

`Multicast_SetEscapeTimeLeft(Int NewTime)`  
`/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeTimeLeft`

- Calls: 15 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (4), Road Rage (4), Rock the Cradle (4), Party Powder (3)
- Samples:
  - `[Road Rage t=406s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewTime=3`
  - `[Road Rage t=410s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  NewTime=2`
  - `[Rock the Cradle t=26s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewTime=3`
  - `[Rock the Cradle t=508s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  NewTime=2`
  - `[Turbid Station t=28s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewTime=3`
  - `[Turbid Station t=652s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  NewTime=2`

## Multicast_SetEscapeVolumeData

`Multicast_SetEscapeVolumeData(Byte InPlayersInVolume, Byte InTotal)`  
`/Script/Starbreeze.SBZMissionState:Multicast_SetEscapeVolumeData`

- Calls: 54 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (30), Party Powder (14), Rock the Cradle (6), Road Rage (4)
- Samples:
  - `[Road Rage t=406s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InPlayersInVolume=1  InTotal=4`
  - `[Road Rage t=407s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InPlayersInVolume=2  InTotal=4`
  - `[Rock the Cradle t=463s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InPlayersInVolume=1  InTotal=4`
  - `[Rock the Cradle t=471s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InPlayersInVolume=2  InTotal=4`
  - `[Turbid Station t=350s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InPlayersInVolume=1  InTotal=4`
  - `[Turbid Station t=351s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InPlayersInVolume=0  InTotal=4`

## Multicast_SkipIntroSequence

`Multicast_SkipIntroSequence()`  
`/Script/Starbreeze.SBZMissionState:Multicast_SkipIntroSequence`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1), Road Rage (1), Rock the Cradle (1), Party Powder (1)
- Samples:
  - `[Road Rage t=1s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045`
  - `[Rock the Cradle t=2s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210`
  - `[Turbid Station t=18s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831`
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147371402`

## Multicast_UpdateMissionEndClientPlayerData

`Multicast_UpdateMissionEndClientPlayerData(Struct<SBZEndMissionResultData> InMissionResultData, Int InHumanShieldInstigatorAmount)`  
`/Script/Starbreeze.SBZMissionState:Multicast_UpdateMissionEndClientPlayerData`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1), Road Rage (1), Rock the Cradle (1), Party Powder (1)
- Samples:
  - `[Road Rage t=415s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045  InHumanShieldInstigatorAmount=0  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Rock the Cradle t=513s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210  InHumanShieldInstigatorAmount=0  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Turbid Station t=657s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831  InHumanShieldInstigatorAmount=0  InMissionResultData=ScriptStruct SBZEndMissionResultData`
  - `[Party Powder t=216s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659  InHumanShieldInstigatorAmount=0  InMissionResultData=ScriptStruct SBZEndMissionResultData`

## OnRep_Difficulty

`OnRep_Difficulty()`  
`/Script/Starbreeze.SBZMissionState:OnRep_Difficulty`

- Calls: 5 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045`
  - `[Rock the Cradle t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210`
  - `[Turbid Station t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831`
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147371402`
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_Drama

`OnRep_Drama()`  
`/Script/Starbreeze.SBZMissionState:OnRep_Drama`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_DramaActivationData

`OnRep_DramaActivationData()`  
`/Script/Starbreeze.SBZMissionState:OnRep_DramaActivationData`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_EscapeTimeLeft

`OnRep_EscapeTimeLeft()`  
`/Script/Starbreeze.SBZMissionState:OnRep_EscapeTimeLeft`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_IsIntroSequenceSkipped

`OnRep_IsIntroSequenceSkipped()`  
`/Script/Starbreeze.SBZMissionState:OnRep_IsIntroSequenceSkipped`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_PlayersRequiredInEscapeVolume

`OnRep_PlayersRequiredInEscapeVolume()`  
`/Script/Starbreeze.SBZMissionState:OnRep_PlayersRequiredInEscapeVolume`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_RandomSeed

`OnRep_RandomSeed()`  
`/Script/Starbreeze.SBZMissionState:OnRep_RandomSeed`

- Calls: 5 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147471045`
  - `[Rock the Cradle t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147435210`
  - `[Turbid Station t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147404831`
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147371402`
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`

## OnRep_ReplicatedSharedKeyItemTagCount

`OnRep_ReplicatedSharedKeyItemTagCount()`  
`/Script/Starbreeze.SBZMissionState:OnRep_ReplicatedSharedKeyItemTagCount`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_HeistGameState_C BP_HeistGameState_C_2147466659`
