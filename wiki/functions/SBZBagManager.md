# SBZBagManager

[Back to all classes](../functions.md)

## Multicast_ClaimBag

`Multicast_ClaimBag(Int BagId, Object Actor)`  
`/Script/Starbreeze.SBZBagManager:Multicast_ClaimBag`

- Calls: 245 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (86), Road Rage (82), Turbid Station (74), Party Powder (3)
- Samples:
  - `[Road Rage t=11s] self=SBZBagManager BagManager  Actor=CH_Chains_C CH_Chains_C_2147470720  BagId=3`
  - `[Road Rage t=29s] self=SBZBagManager BagManager  Actor=userdata  BagId=3`
  - `[Rock the Cradle t=76s] self=SBZBagManager BagManager  Actor=userdata  BagId=24`
  - `[Rock the Cradle t=77s] self=SBZBagManager BagManager  Actor=userdata  BagId=25`
  - `[Turbid Station t=39s] self=SBZBagManager BagManager  Actor=CH_Fool_C CH_Fool_C_2147402279  BagId=2`
  - `[Turbid Station t=68s] self=SBZBagManager BagManager  Actor=CH_Fool_C CH_Fool_C_2147402279  BagId=0`

## Multicast_CreateBag

`Multicast_CreateBag(Int BagId, Object BagType)`  
`/Script/Starbreeze.SBZBagManager:Multicast_CreateBag`

- Calls: 18 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (8), Turbid Station (6), Party Powder (2), Road Rage (2)
- Samples:
  - `[Road Rage t=221s] self=SBZBagManager BagManager  BagId=16  BagType=SBZBagType DA_OverkillWeaponBagType`
  - `[Road Rage t=248s] self=SBZBagManager BagManager  BagId=17  BagType=SBZBagType DA_OverkillWeaponBagType`
  - `[Rock the Cradle t=76s] self=SBZBagManager BagManager  BagId=24  BagType=SBZBagType DA_CageBag`
  - `[Rock the Cradle t=77s] self=SBZBagManager BagManager  BagId=25  BagType=SBZBagType DA_CageBag`
  - `[Turbid Station t=179s] self=SBZBagManager BagManager  BagId=27  BagType=SBZBagType DA_OverkillWeaponBagType`
  - `[Turbid Station t=369s] self=SBZBagManager BagManager  BagId=28  BagType=SBZBagType DA_OverkillWeaponBagType`

## Multicast_RemoveBag

`Multicast_RemoveBag(Int BagId)`  
`/Script/Starbreeze.SBZBagManager:Multicast_RemoveBag`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (12), Party Powder (5), Rock the Cradle (4), Road Rage (2)
- Samples:
  - `[Road Rage t=1s] self=SBZBagManager BagManager  BagId=5`
  - `[Road Rage t=1s] self=SBZBagManager BagManager  BagId=4`
  - `[Rock the Cradle t=2s] self=SBZBagManager BagManager  BagId=0`
  - `[Rock the Cradle t=513s] self=SBZBagManager BagManager  BagId=10`
  - `[Turbid Station t=4s] self=SBZBagManager BagManager  BagId=20`
  - `[Turbid Station t=4s] self=SBZBagManager BagManager  BagId=8`

## Multicast_RemoveClaim

`Multicast_RemoveClaim(Int BagId)`  
`/Script/Starbreeze.SBZBagManager:Multicast_RemoveClaim`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (7), Party Powder (6), Turbid Station (6), Road Rage (4)
- Samples:
  - `[Road Rage t=30s] self=SBZBagManager BagManager  BagId=3`
  - `[Road Rage t=75s] self=SBZBagManager BagManager  BagId=0`
  - `[Rock the Cradle t=180s] self=SBZBagManager BagManager  BagId=26`
  - `[Rock the Cradle t=181s] self=SBZBagManager BagManager  BagId=25`
  - `[Turbid Station t=192s] self=SBZBagManager BagManager  BagId=27`
  - `[Turbid Station t=411s] self=SBZBagManager BagManager  BagId=28`

## Multicast_SecureBag

`Multicast_SecureBag(Int BagId, Bool bClearClaim, Bool bIsMissionEndCarried)`  
`/Script/Starbreeze.SBZBagManager:Multicast_SecureBag`

- Calls: 86 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`bag.secured`](../events.md#bagsecured)
- Where: Rock the Cradle (36), Turbid Station (30), Road Rage (20)
- Samples:
  - `[Road Rage t=342s] self=SBZBagManager BagManager  BagId=11  bClearClaim=true  bIsMissionEndCarried=false`
  - `[Road Rage t=342s] self=SBZBagManager BagManager  BagId=11  bClearClaim=true  bIsMissionEndCarried=false`
  - `[Rock the Cradle t=225s] self=SBZBagManager BagManager  BagId=8  bClearClaim=true  bIsMissionEndCarried=false`
  - `[Rock the Cradle t=225s] self=SBZBagManager BagManager  BagId=8  bClearClaim=true  bIsMissionEndCarried=false`
  - `[Turbid Station t=336s] self=SBZBagManager BagManager  BagId=14  bClearClaim=true  bIsMissionEndCarried=false`
  - `[Turbid Station t=336s] self=SBZBagManager BagManager  BagId=14  bClearClaim=true  bIsMissionEndCarried=false`

## OnRep_Bags

`OnRep_Bags(Array OldBags)`  
`/Script/Starbreeze.SBZBagManager:OnRep_Bags`

- Calls: 13 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (10), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=SBZBagManager BagManager  OldBags=userdata`
  - `[Rock the Cradle t=0s] self=SBZBagManager BagManager  OldBags=userdata`
  - `[Turbid Station t=0s] self=SBZBagManager BagManager  OldBags=userdata`
  - `[Party Powder t=0s] self=SBZBagManager BagManager  OldBags=userdata`
  - `[Party Powder t=0s] self=SBZBagManager BagManager  OldBags=userdata`
  - `[Party Powder t=0s] self=SBZBagManager BagManager  OldBags=userdata`
