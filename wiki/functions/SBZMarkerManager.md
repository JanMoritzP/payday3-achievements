# SBZMarkerManager

[Back to all classes](../functions.md)

## Multicast_AddMarker

`Multicast_AddMarker(UInt32 ID, Object MarkerAsset, Struct<Vector> Translation, Object WaypointVolume, Object DataObject)`  
`/Script/Starbreeze.SBZMarkerManager:Multicast_AddMarker`

- Calls: 36 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (17), Turbid Station (10), Rock the Cradle (9)
- Samples:
  - `[Road Rage t=8s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypoint_EMPPickup  ID=0  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_Loot  Translation=ScriptStruct Vector  WaypointVolume=userdata`
  - `[Road Rage t=11s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypoint_LootDropEMP  ID=1  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_Lootdrop  Translation=ScriptStruct Vector  WaypointVolume=userdata`
  - `[Rock the Cradle t=89s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypointQuestionMark  ID=0  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_Questionmark  Translation=ScriptStruct Vector  WaypointVolume=userdata`
  - `[Rock the Cradle t=116s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypointVaultDoor  ID=1  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_GenericLook  Translation=ScriptStruct Vector  WaypointVolume=userdata`
  - `[Turbid Station t=126s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypoint_ControlRoom_1  ID=0  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_GoTo  Translation=ScriptStruct Vector  WaypointVolume=userdata`
  - `[Turbid Station t=183s] self=SBZMarkerManager SBZMarkerManager  DataObject=SBZWaypoint SBZWaypoint_ControlRoom_01_Interact  ID=1  MarkerAsset=SBZMarkerDataAsset DA_Waypoint_GenericInteraction  Translation=ScriptStruct Vector  WaypointVolume=userdata`

## Multicast_RemoveMarker

`Multicast_RemoveMarker(UInt32 ID)`  
`/Script/Starbreeze.SBZMarkerManager:Multicast_RemoveMarker`

- Calls: 31 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (16), Turbid Station (8), Rock the Cradle (7)
- Samples:
  - `[Road Rage t=11s] self=SBZMarkerManager SBZMarkerManager  ID=0`
  - `[Road Rage t=30s] self=SBZMarkerManager SBZMarkerManager  ID=1`
  - `[Rock the Cradle t=101s] self=SBZMarkerManager SBZMarkerManager  ID=0`
  - `[Rock the Cradle t=121s] self=SBZMarkerManager SBZMarkerManager  ID=1`
  - `[Turbid Station t=134s] self=SBZMarkerManager SBZMarkerManager  ID=0`
  - `[Turbid Station t=183s] self=SBZMarkerManager SBZMarkerManager  ID=1`

## OnRep_ReplicatedMarkers

`OnRep_ReplicatedMarkers()`  
`/Script/Starbreeze.SBZMarkerManager:OnRep_ReplicatedMarkers`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=SBZMarkerManager SBZMarkerManager`
