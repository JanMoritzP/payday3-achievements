# SBZInteractableComponent

[Back to all classes](../functions.md)

## Multicast_SetInteractionEnabled

`Multicast_SetInteractionEnabled(Bool bEnabled)`  
`/Script/Starbreeze.SBZInteractableComponent:Multicast_SetInteractionEnabled`

- Calls: 1332 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (475), Rock the Cradle (405), Road Rage (345), Party Powder (107)
- Samples:
  - `[Road Rage t=0s] self=SBZInteractableComponent InteractablePowerBox  bEnabled=true`
  - `[Road Rage t=0s] self=SBZInteractableComponent InteractableDoor  bEnabled=false`
  - `[Rock the Cradle t=19s] self=SBZAICharacterInteractableComponent SBZInteractableComponent  bEnabled=false`
  - `[Rock the Cradle t=22s] self=SBZAICharacterInteractableComponent SBZInteractableComponent  bEnabled=false`
  - `[Turbid Station t=24s] self=SBZAICharacterInteractableComponent SBZInteractableComponent  bEnabled=false`
  - `[Turbid Station t=26s] self=SBZInteractableComponent SBZInteractableComponent  bEnabled=false`

## OnRep_InteractionEnabled

`OnRep_InteractionEnabled(Bool bOldInteractionEnabled)`  
`/Script/Starbreeze.SBZInteractableComponent:OnRep_InteractionEnabled`

- Calls: 184 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (112), Rock the Cradle (39), Turbid Station (24), Road Rage (9)
- Samples:
  - `[Road Rage t=0s] self=SBZInteractableComponent SBZInteractable_location  bOldInteractionEnabled=false`
  - `[Road Rage t=0s] self=SBZInteractableComponent SBZInteractable_pickup  bOldInteractionEnabled=true`
  - `[Rock the Cradle t=2s] self=SBZInteractableComponent SBZInteractableComponent  bOldInteractionEnabled=false`
  - `[Rock the Cradle t=9s] self=SBZInteractableComponent DoorInteractable_1  bOldInteractionEnabled=false`
  - `[Turbid Station t=1s] self=SBZInteractableComponent SBZInteractable  bOldInteractionEnabled=true`
  - `[Turbid Station t=26s] self=SBZInteractableDoorComponent SBZInteractableComponent  bOldInteractionEnabled=true`
