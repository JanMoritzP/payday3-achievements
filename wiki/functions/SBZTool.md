# SBZTool

[Back to all classes](../functions.md)

## Multicast_SetToolState

`Multicast_SetToolState(Enum<ESBZToolState> NewToolState)`  
`/Script/Starbreeze.SBZTool:Multicast_SetToolState`

- Calls: 44 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (17), Rock the Cradle (13), Road Rage (13), Party Powder (1)
- Samples:
  - `[Road Rage t=78s] self=BP_ECMJammer_C BP_ECMJammer_C_2147467158  NewToolState=0`
  - `[Road Rage t=79s] self=BP_ECMJammer_C BP_ECMJammer_C_2147467158  NewToolState=1`
  - `[Rock the Cradle t=210s] self=BP_ECMJammer_C BP_ECMJammer_C_2147429443  NewToolState=0`
  - `[Rock the Cradle t=211s] self=BP_ECMJammer_C BP_ECMJammer_C_2147429443  NewToolState=4`
  - `[Turbid Station t=7s] self=BP_ECMJammer_C BP_ECMJammer_C_2147401257  NewToolState=0`
  - `[Turbid Station t=8s] self=BP_ECMJammer_C BP_ECMJammer_C_2147401257  NewToolState=1`

## OnRep_ToolState

`OnRep_ToolState(Enum<ESBZToolState> OldToolState)`  
`/Script/Starbreeze.SBZTool:OnRep_ToolState`

- Calls: 18 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (7), Rock the Cradle (6), Turbid Station (3), Party Powder (2)
- Samples:
  - `[Road Rage t=78s] self=BP_ECMJammer_C BP_ECMJammer_C_2147467158  OldToolState=4`
  - `[Road Rage t=197s] self=BP_TripperLaser_C BP_TripperLaser_C_2147464087  OldToolState=4`
  - `[Rock the Cradle t=210s] self=BP_ECMJammer_C BP_ECMJammer_C_2147429443  OldToolState=4`
  - `[Rock the Cradle t=212s] self=BP_ECMJammer_C BP_ECMJammer_C_2147429421  OldToolState=4`
  - `[Turbid Station t=7s] self=BP_ECMJammer_C BP_ECMJammer_C_2147401257  OldToolState=4`
  - `[Turbid Station t=24s] self=BP_ECMJammer_C BP_ECMJammer_C_2147401103  OldToolState=4`
