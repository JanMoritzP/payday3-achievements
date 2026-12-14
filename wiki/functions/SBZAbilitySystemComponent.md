# SBZAbilitySystemComponent

[Back to all classes](../functions.md)

## Multicast_ApplyHurtReaction

`Multicast_ApplyHurtReaction(Struct<SBZHurtReactionPrediction> HurtReactionPrediction)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ApplyHurtReaction`

- Calls: 12 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (8), Rock the Cradle (4)
- Samples:
  - `[Rock the Cradle t=458s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  HurtReactionPrediction=ScriptStruct SBZHurtReactionPrediction`
  - `[Rock the Cradle t=463s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  HurtReactionPrediction=ScriptStruct SBZHurtReactionPrediction`
  - `[Turbid Station t=153s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  HurtReactionPrediction=ScriptStruct SBZHurtReactionPrediction`
  - `[Turbid Station t=155s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  HurtReactionPrediction=ScriptStruct SBZHurtReactionPrediction`

## Multicast_EnterVolumeDamage

`Multicast_EnterVolumeDamage(UInt64 NetID)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_EnterVolumeDamage`

- Calls: 136 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (80), Turbid Station (54), Party Powder (2)
- Samples:
  - `[Rock the Cradle t=238s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=33`
  - `[Rock the Cradle t=243s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=3280`
  - `[Turbid Station t=138s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=220`
  - `[Turbid Station t=138s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=220`
  - `[Party Powder t=134s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  NetID=24004`
  - `[Party Powder t=153s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  NetID=24128`

## Multicast_ExitVolumeDamage

`Multicast_ExitVolumeDamage(UInt64 NetID)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ExitVolumeDamage`

- Calls: 88 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (46), Turbid Station (40), Party Powder (2)
- Samples:
  - `[Rock the Cradle t=239s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=33`
  - `[Rock the Cradle t=250s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  NetID=33`
  - `[Turbid Station t=139s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=220`
  - `[Turbid Station t=140s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  NetID=220`
  - `[Party Powder t=135s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  NetID=24004`
  - `[Party Powder t=153s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  NetID=24128`

## Multicast_FireGrenadeProjectile

`Multicast_FireGrenadeProjectile()`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile`

- Calls: 72 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (48), Road Rage (12), Rock the Cradle (12)
- Samples:
  - `[Road Rage t=270s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Road Rage t=271s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=401s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=403s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=196s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=199s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`

## Multicast_FireProjectile

`Multicast_FireProjectile(Struct<SBZProjectileTargetData> TargetData)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectile`

- Calls: 13595 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`player.fired`](../events.md#playerfired)
- Where: Road Rage (4556), Turbid Station (3655), Rock the Cradle (2996), Party Powder (2388)
- Samples:
  - `[Road Rage t=120s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Road Rage t=120s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Rock the Cradle t=18s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Rock the Cradle t=19s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Turbid Station t=23s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Turbid Station t=24s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`

## Multicast_FireProjectileSentry

`Multicast_FireProjectileSentry(Struct<SBZProjectileTargetData> TargetData)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireProjectileSentry`

- Calls: 3001 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1987), Rock the Cradle (1014)
- Samples:
  - `[Rock the Cradle t=241s] self=SBZAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Rock the Cradle t=241s] self=SBZAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Turbid Station t=111s] self=SBZAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Turbid Station t=112s] self=SBZAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZProjectileTargetData`

## Multicast_FireWeaponBuildup

`Multicast_FireWeaponBuildup()`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildup`

- Calls: 146 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (131), Turbid Station (8), Road Rage (7)
- Samples:
  - `[Road Rage t=227s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Road Rage t=227s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=419s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=421s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=418s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=481s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`

## Multicast_FireWeaponBuildupEnded

`Multicast_FireWeaponBuildupEnded()`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponBuildupEnded`

- Calls: 2840 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1418), Road Rage (885), Rock the Cradle (537)
- Samples:
  - `[Road Rage t=120s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Road Rage t=121s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=18s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=19s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=23s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`
  - `[Turbid Station t=24s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`

## Multicast_FireWeaponEnd

`Multicast_FireWeaponEnd()`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireWeaponEnd`

- Calls: 2412 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (1144), Road Rage (832), Rock the Cradle (436)
- Samples:
  - `[Road Rage t=125s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`
  - `[Road Rage t=125s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`
  - `[Rock the Cradle t=187s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`
  - `[Rock the Cradle t=187s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent`
  - `[Turbid Station t=53s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=54s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`

## Multicast_MaskOn

`Multicast_MaskOn()`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_MaskOn`

- Calls: 9 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (4), Turbid Station (3), Road Rage (1), Party Powder (1)
- Samples:
  - `[Road Rage t=2s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=16s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Rock the Cradle t=20s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=18s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Turbid Station t=0s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`
  - `[Party Powder t=1s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent`

## Multicast_Melee

`Multicast_Melee(Struct<SBZMeleeTargetData> TargetData)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_Melee`

- Calls: 23 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (20), Turbid Station (3)
- Samples:
  - `[Rock the Cradle t=312s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZMeleeTargetData`
  - `[Rock the Cradle t=313s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZMeleeTargetData`
  - `[Turbid Station t=395s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZMeleeTargetData`
  - `[Turbid Station t=397s] self=SBZAIAbilitySystemComponent SBZAbilitySystemComponent  TargetData=ScriptStruct SBZMeleeTargetData`

## Multicast_OnGrenadeProjectileServerCollision

`Multicast_OnGrenadeProjectileServerCollision(Object Projectile, Struct<SBZProjectileTargetData> TargetData)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_OnGrenadeProjectileServerCollision`

- Calls: 17 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (17)
- Samples:
  - `[Turbid Station t=196s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  Projectile=BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147398242  TargetData=ScriptStruct SBZProjectileTargetData`
  - `[Turbid Station t=199s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  Projectile=BP_PlayerGrenadeProjectile_C BP_PlayerGrenadeProjectile_C_2147398172  TargetData=ScriptStruct SBZProjectileTargetData`

## Multicast_ShoveHumanShield

`Multicast_ShoveHumanShield(Struct<SBZActorMultiHitResult> ActorMultiHitResult)`  
`/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_ShoveHumanShield`

- Calls: 2 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (2)
- Samples:
  - `[Rock the Cradle t=35s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  ActorMultiHitResult=ScriptStruct SBZActorMultiHitResult`
  - `[Rock the Cradle t=504s] self=SBZPlayerAbilitySystemComponent SBZPlayerAbilitySystemComponent  ActorMultiHitResult=ScriptStruct SBZActorMultiHitResult`
