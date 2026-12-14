# SBZInteractorComponent

[Back to all classes](../functions.md)

## Client_Removed

`Client_Removed(Object Interaction, Int Id)`  
`/Script/Starbreeze.SBZInteractorComponent:Client_Removed`

- Calls: 6 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (3), Rock the Cradle (2), Turbid Station (1)
- Samples:
  - `[Road Rage t=341s] self=SBZPlayerInteractorComponent Interactor  Id=38  Interaction=SBZInteractableComponent PickupInteract`
  - `[Road Rage t=341s] self=SBZPlayerInteractorComponent Interactor  Id=39  Interaction=SBZInteractableComponent PickupInteract`
  - `[Rock the Cradle t=65s] self=SBZPlayerInteractorComponent Interactor  Id=11  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Rock the Cradle t=308s] self=SBZPlayerInteractorComponent Interactor  Id=34  Interaction=SBZInteractableComponent Interactable`
  - `[Turbid Station t=622s] self=SBZPlayerInteractorComponent Interactor  Id=14  Interaction=SBZInteractableComponent SBZInteractableComponent`

## Client_StopInteraction

`Client_StopInteraction(Object Interaction, Int Id)`  
`/Script/Starbreeze.SBZInteractorComponent:Client_StopInteraction`

- Calls: 10 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (4), Road Rage (4), Turbid Station (1), Party Powder (1)
- Samples:
  - `[Road Rage t=39s] self=SBZPlayerInteractorComponent Interactor  Id=5  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Road Rage t=47s] self=SBZPlayerInteractorComponent Interactor  Id=8  Interaction=SBZInteractableComponent SBZInteractable_pickup`
  - `[Rock the Cradle t=48s] self=SBZPlayerInteractorComponent Interactor  Id=4  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Rock the Cradle t=55s] self=SBZPlayerInteractorComponent Interactor  Id=5  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Turbid Station t=597s] self=SBZPlayerInteractorComponent Interactor  Id=12  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Party Powder t=181s] self=SBZPlayerInteractorComponent Interactor  Id=4  Interaction=SBZPlayerInteractableComponent SBZInteractableComponent`

## Multicast_AbortInteraction

`Multicast_AbortInteraction(Object Interaction)`  
`/Script/Starbreeze.SBZInteractorComponent:Multicast_AbortInteraction`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (11), Road Rage (5), Turbid Station (4), Party Powder (3)
- Samples:
  - `[Road Rage t=231s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent Interactable`
  - `[Road Rage t=231s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent Interactable`
  - `[Rock the Cradle t=41s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Rock the Cradle t=65s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Turbid Station t=279s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent SBZInteractableComponent`
  - `[Turbid Station t=349s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent PickupInteract`

## Multicast_CompletedInteraction

`Multicast_CompletedInteraction(Object Interaction, Bool bIsInstant)`  
`/Script/Starbreeze.SBZInteractorComponent:Multicast_CompletedInteraction`

- Calls: 910 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`interaction.completed`](../events.md#interactioncompleted)
- Where: Rock the Cradle (456), Turbid Station (238), Road Rage (198), Party Powder (18)
- Samples:
  - `[Road Rage t=8s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent SBZInteractable  bIsInstant=false`
  - `[Road Rage t=8s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent SBZInteractable  bIsInstant=false`
  - `[Rock the Cradle t=28s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent ActivationInteraction  bIsInstant=false`
  - `[Rock the Cradle t=28s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableComponent ActivationInteraction  bIsInstant=false`
  - `[Turbid Station t=28s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableDoorComponent SBZInteractableComponent  bIsInstant=true`
  - `[Turbid Station t=28s] self=SBZPlayerInteractorComponent Interactor  Interaction=SBZInteractableDoorComponent SBZInteractableComponent  bIsInstant=true`

## Multicast_StartSimulatedInteraction

`Multicast_StartSimulatedInteraction(Object Interaction, Int8 InModeIndex)`  
`/Script/Starbreeze.SBZInteractorComponent:Multicast_StartSimulatedInteraction`

- Calls: 406 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (216), Turbid Station (94), Road Rage (85), Party Powder (11)
- Samples:
  - `[Road Rage t=6s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=0  Interaction=SBZInteractableComponent SBZInteractable`
  - `[Road Rage t=7s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=0  Interaction=SBZInteractableComponent SBZInteractable_pickup`
  - `[Rock the Cradle t=27s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=0  Interaction=SBZInteractableComponent ActivationInteraction`
  - `[Rock the Cradle t=28s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=1  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Turbid Station t=30s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=1  Interaction=SBZAICharacterInteractableComponent SBZInteractableComponent`
  - `[Turbid Station t=34s] self=SBZPlayerInteractorComponent Interactor  InModeIndex=0  Interaction=SBZInteractableComponent SBZInteractable`

## Multicast_StopSimulatedInteraction

`Multicast_StopSimulatedInteraction()`  
`/Script/Starbreeze.SBZInteractorComponent:Multicast_StopSimulatedInteraction`

- Calls: 406 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (216), Turbid Station (94), Road Rage (85), Party Powder (11)
- Samples:
  - `[Road Rage t=8s] self=SBZPlayerInteractorComponent Interactor`
  - `[Road Rage t=9s] self=SBZPlayerInteractorComponent Interactor`
  - `[Rock the Cradle t=28s] self=SBZPlayerInteractorComponent Interactor`
  - `[Rock the Cradle t=29s] self=SBZPlayerInteractorComponent Interactor`
  - `[Turbid Station t=32s] self=SBZPlayerInteractorComponent Interactor`
  - `[Turbid Station t=36s] self=SBZPlayerInteractorComponent Interactor`
