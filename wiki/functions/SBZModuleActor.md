# SBZModuleActor

[Back to all classes](../functions.md)

## Multicast_SetState

`Multicast_SetState(Enum<ESBZModuleActorState> NewState)`  
`/Script/Starbreeze.SBZModuleActor:Multicast_SetState`

- Calls: 5 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (3), Turbid Station (2)
- Samples:
  - `[Rock the Cradle t=26s] self=BP_DigitalKeyReader_C BP_DigitalKeyReader_2  NewState=2`
  - `[Rock the Cradle t=26s] self=BP_Keypad_C BP_KeypadVaultBL  NewState=2`
  - `[Turbid Station t=26s] self=BP_DigitalKeyReader_C BP_DigitalKeyReader_01  NewState=2`
  - `[Turbid Station t=26s] self=BP_DigitalKeyReader_C BP_DigitalKeyReader_02  NewState=2`

## OnRep_CurrentState

`OnRep_CurrentState()`  
`/Script/Starbreeze.SBZModuleActor:OnRep_CurrentState`

- Calls: 13 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (12), Rock the Cradle (1)
- Samples:
  - `[Rock the Cradle t=97s] self=BP_BlueKeycardReader_C BP_KeycardReader_SecRoomTR`
  - `[Party Powder t=1s] self=BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock6`
  - `[Party Powder t=0s] self=BP_ShippingContainer_01_BlueCardReaderLock_C BP_ShippingContainer_01_BlueCardReaderLock5`
