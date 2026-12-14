# Events

Every event PD3Achievements emits. Listen to them from another mod with `api.on(name, fn)` in an extension's
`setup(api)` (see [EXTENSIONS.md](../EXTENSIONS.md)); `api.events()` returns this reference as a table.
Source of truth: `game/events.lua` (descriptions) and `game/hookdefs.lua` (game functions). Observed data comes
from real play sessions (`wiki/data/`).

| Status | Meaning |
|---|---|
| verified | fired in-game, payload checked |
| partly verified | fires in-game, fields marked ? are guesses |
| UNVERIFIED | written from function names, never seen firing |
| NO HOOK YET | no game function known |

- **Combat**: [enemy.killed](#enemykilled), [kill.multi](#killmulti), [kill.streak](#killstreak), [damage.dealt](#damagedealt), [player.fired](#playerfired), [throwable.affected](#throwableaffected), [player.downed](#playerdowned), [player.revived](#playerrevived), [overkill.equipped](#overkillequipped)
- **Heist**: [heist.loud](#heistloud), [heist.completed](#heistcompleted), [loot.secured](#lootsecured), [bag.secured](#bagsecured), [bag.carried](#bagcarried), [interaction.completed](#interactioncompleted), [door.shot](#doorshot)
- **Player**: [stat.incremented](#statincremented), [player.tased](#playertased), [humanshield.taken](#humanshieldtaken)
- **Crew**: [crew.event](#crewevent)
- **Mod**: [achievement.completed](#achievementcompleted), [achievement.unlocked](#achievementunlocked), [achievement.progress](#achievementprogress), [tracker.changed](#trackerchanged), [extension.loaded](#extensionloaded)

## Combat

### enemy.killed

**partly verified** · used by 158 achievements

The local player killed an enemy (guards, cops, specials; not civilians).  
Fires: Once per enemy, when it dies and the local player dealt the last damage within 10 s.

Game functions: [`SBZCharacter:Multicast_OnKill`](functions/SBZCharacter.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `headshot` | bool | Last hit was on the head bone. | true, false |
| `enemyType` ? | id | Enemy class group: guard, cop, swat, heavy, shield, sniper, cloaker, taser, nader, techie, dozer, ... | swat, taser, sniper, cloaker, shield, dozer, grenadier |
| `explosive` | bool | Killed by radial (explosion) damage. | false, true |
| `weapon` | id | Weapon / throwable id (achievements/weapons.lua, throwables.lua) from the hit's DamageCauser (verified parameter), nil if the class is unmapped. | - |
| `weaponClass` | string | Weapon class tail, e.g. AssaultRifle_CAR4, OVK_ARGES, Throwable_FragGrenade (debug / mapping). | Revolver_Justicar, Shotgun_M7P, Pistol_S40, AssaultRifle_CAR4, OVK_ARGES, AssaultRifle_KU59, AssaultRifle_NWB9, Pistol_Stryk7 |
| `overkill` | bool | Overkill weapon (class tail OVK_..., verified: OVK_ARGES, OVK_HET5). | false |
| `weaponCat` | id | Weapon type: ar, smg, shotgun, lmg, marksman, pistol, revolver, dual, special, overkill, throwable, explosive, unknown. | revolver, explosive, shotgun, pistol, ar, unknown |
| `throwable` | bool | Killed with a throwable (grenade, knife, ...). | - |
| `melee` ? | bool | Melee damage (damage type name contains 'Melee'): the Bessy's bayonet, melee Overkill weapons. No achievement uses it (the shove does not kill). | - |
| `loud` | bool | The heist was already loud (false = stealth kill, before the alarm). | true, false |
| `heist` | id | Heist it happened in. | road_rage, rock_the_cradle, party_powder |
| `time` ? | number | Game time in seconds (GameState:GetServerWorldTimeSeconds, falls back to os.clock). | 272.44925400987, 291.59764835611, 291.78134899586, 292.67228192464, 301.33260430023, 303.25462900847, 2000.1364437006, 2000.6998830214, 2005.2552030347, 2015.7010714151 |

Observed: 219 times. Where: Road Rage (69), Rock the Cradle (68), Party Powder (46), Turbid Station (36)

### kill.multi

**partly verified** · used by 6 achievements

Several kills at (almost) the same moment: double kills, one grenade killing many.  
Fires: Every time a cluster of kills within 0.25 s of game time grows (count 2, 3, ...).

Derived from `enemy.killed` by the mod (no own game hook).

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `count` | int | Kills in this cluster so far. | - |
| `explosive` | bool | Every kill in the cluster was explosive. | - |

### kill.streak

**partly verified** · used by 5 achievements

Kills in a row without the local player getting downed.  
Fires: After every enemy.killed (computed by game/derived.lua, no own hook).

Derived from `enemy.killed` by the mod (no own game hook).

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `streak` | int | Current streak length. | - |

### damage.dealt

**verified**

The local player hit a character (any character: enemies, civilians, ...). Also used to attribute kills.  
Fires: Every hit (point damage = bullets / melee, radial = explosions).

Game functions: [`SBZCharacter:HandleTakePointDamage`](functions/SBZCharacter.md), [`SBZCharacter:HandleTakeRadialDamage`](functions/SBZCharacter.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `victim` | string | Full object name of the character hit (unique per character in a mission). | CH_SWAT_Shotgun_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_Shotgun_C_2147466799, CH_Sniper_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_Sniper_C_2147466792, CH_SWAT_SMG_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_SMG_HEAVY_C_2147466570, CH_SWAT_AR_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_AR_HEAVY_C_2147466580, CH_SWAT_Shotgun_HEAVY_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_Shotgun_HEAVY_C_2147466559, CH_SWAT_AR_C /Game/Prototype/Maps/ArmoredTransport/ArmoredTransport.ArmoredTransport:PersistentLevel.CH_SWAT_AR_C_2147466648, CH_Sniper_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_Sniper_C_2147466262, CH_Sniper_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_Sniper_C_2147466255, CH_SWAT_SHIELD_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_SHIELD_C_2147466284, CH_SWAT_Shotgun_HEAVY_C /Game/DLCs/00120-DLCBUST/Maps/Bust.Bust:PersistentLevel.CH_SWAT_Shotgun_HEAVY_C_2147466295 |
| `damage` | number | Damage of this hit. | 43.400001525879, 46.5, 24.200000762939, 26.39999961853, 565.56530761719, 79.654365539551, 65.0, 68.0, 81.599998474121, 70.0 |
| `headshot` | bool | Hit on the head bone (point damage only). | false, true |
| `radial` | bool | Radial (explosion) damage. | false, true |

Observed: 2324 times. Where: Road Rage (1239), Rock the Cradle (471), Party Powder (413), Turbid Station (201)

### player.fired

**verified** · internal (no payload emitted)

Bookkeeping: the local player fired a projectile. No payload is emitted.  
Fires: Every shot.

Game functions: [`SBZAbilitySystemComponent:Multicast_FireProjectile`](functions/SBZAbilitySystemComponent.md)

### throwable.affected

**NO HOOK YET** · used by 2 achievements

A non-lethal throwable (flashbang, smoke) affected enemies.  
Fires: Once per throw.

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `throwable` | id | Throwable id: flashbang, smoke_grenade, ... | - |
| `count` | int | Number of enemies affected. | - |

### player.downed

**verified** · used by 3 achievements

The local player was downed (the attribute set's owner is compared with the local player).  
Fires: Once per down.

Game functions: [`SBZPlayerAttributeSet:Multicast_SetDownedCount`](functions/SBZPlayerAttributeSet.md)

Observed: 4 times. Where: Party Powder (2), Rock the Cradle (1), Turbid Station (1)

### player.revived

**partly verified** · used by 5 achievements

A revive finished (shown on the local HUD; who revived whom is not read yet).  
Fires: Once per revive.

Game functions: [`PD3ActionNotificationWidget:OnRevive`](functions/PD3ActionNotificationWidget.md)

Observed: 4 times. Where: Party Powder (2), Rock the Cradle (1), Turbid Station (1)

### overkill.equipped

**UNVERIFIED**

The local player received their Overkill weapon.  
Fires: Once per call-in.

Game functions: [`SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip`](functions/SBZPlayerState.md)

## Heist

### heist.loud

**verified**

The heist went loud (alarm): HUD notice or the game state's heist state (>= 2).  
Fires: Once per mission.

Game functions: [`PD3HUDRoomStatusWidget:HandleHeistGoneLoud`](functions/PD3HUDRoomStatusWidget.md), [`PD3HeistGameState:Multicast_SetHeistState`](functions/PD3HeistGameState.md)

Observed: 3 times. Where: Rock the Cradle (1), Road Rage (1), Turbid Station (1)

### heist.completed

**partly verified** · used by 459 achievements

A mission ended successfully.  
Fires: Once, on the end-of-mission result.

Game functions: [`SBZMissionState:Multicast_MissionResult`](functions/SBZMissionState.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `heist` | id | Heist id from achievements/heists.lua (HEISTS), or the lower-cased map folder if unknown. | road_rage, rock_the_cradle, murk, party_powder |
| `difficulty` ? | id | normal \| hard \| veryhard \| overkill (index order UNVERIFIED). | veryhard |
| `stealth` | bool | heist.loud never fired and the heist state at the end is below 2 (heists that start loud are loud). | false, true |
| `solo` | bool | Only one player in the game. | false |
| `downs` | int | Downs during the mission. | 0, 1, 2 |
| `duration` | number | Mission time in seconds. | 416.0, 514.0, 658.0, 1751.0 |
| `bags` | int | Bags secured during the mission (bag.secured count). | 10, 18, 15, 0 |
| `civiliansAlive` ? | bool | No civilian died (only when the result struct exposes it). | false, true |
| `kills` | int | Enemies the local player killed. | 69, 68, 36, 0, 46 |
| `civKills` | int | Civilians the local player killed. | 0 |
| `weaponCats` ? | string | Weapon types the local player killed with, sorted, comma separated ("pistol,revolver"). | revolver,shotgun, ar,pistol,unknown, , ar,pistol |
| `overkillUsed` ? | bool | The local player called in or killed with an Overkill weapon. | false |
| `explosiveUsed` | bool | The local player dealt explosive (radial) damage. | true, false |
| `trades` ? | int | Hostage trades by the local player (interaction kind trade). | 0 |
| `teamShots` ? | int | Shots fired by the whole crew. | 1293, 2406, 1854, 0, 1033 |
| `bagsCarried` ? | int | Bags the local player carried and threw (bag.carried). | 0 |
| `maxBagCarry` ? | number | Longest time in seconds the local player held one bag. | 0 |
| `skillPoints` ? | int | Equipped skill points. NO SOURCE YET: always nil. | - |
| `loot` | number | Value of the loot the HUD showed as secured this mission ($). | - |
| `partial` | bool | true = the mod started mid-mission (UE4SS restart): 'without X' achievements ignore the run. | - |

Observed: 6 times. Where: Turbid Station (2), Party Powder (2), Road Rage (1), Rock the Cradle (1)

### loot.secured

**partly verified** · used by 46 achievements

A loot bag was secured; carries its value and type.  
Fires: Once per secured bag.

Game functions: [`SBZHUDLootSecureNotification:GetLootBagDisplayValue`](functions/SBZHUDLootSecureNotification.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `value` | number | Bag value in $ (verified 2026-12-14: 135441 for a Road Rage mineral bag). | 0 |
| `bag` | string | Bag type asset name, e.g. DA_RareMinerals, DA_PaintingBagType_LowValue (verified). | ? |
| `heist` | id | Heist the bag was secured in. | road_rage, rock_the_cradle |

Observed: 39 times. Where: Rock the Cradle (18), Turbid Station (13), Road Rage (8)

### bag.secured

**verified** · used by 6 achievements

A bag was secured (any player). Counts bags per mission.  
Fires: Once per bag.

Game functions: [`SBZBagManager:Multicast_SecureBag`](functions/SBZBagManager.md)

Observed: 43 times. Where: Rock the Cradle (18), Turbid Station (15), Road Rage (10)

### bag.carried

**UNVERIFIED**

The local player let go of a carried bag (threw it); how long it was held.  
Fires: Once per throw.

Game functions: `SBZCarriedBag:BP_AttachmentComplete`, [`SBZCharacter:Server_ThrowBag`](functions/SBZCharacter.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `seconds` | number | Seconds the bag was held. | - |

### interaction.completed

**UNVERIFIED** · used by 26 achievements

The local player finished an interaction (drill fix, hack, pager, lockpick, safe, hostage trade, ...).  
Fires: Once per finished interaction.

Game functions: [`SBZInteractorComponent:Multicast_CompletedInteraction`](functions/SBZInteractorComponent.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `kind` | id | drill \| hack \| pager \| lockpick \| safe \| trade \| tie \| other (from the owner's class, see H.INTERACTIONS). | other, lockpick |
| `class` | string | Class of the interacted object (the component's owner: drill, computer, door, guard). | SBZInteractableComponent, SBZAICharacterInteractableComponent, SBZPlayerInteractableComponent, SBZInteractableDoorComponent, SBZConsumableInteractableComponent |
| `component` | string | Interactable component class (verified: SBZInteractableComponent, SBZInteractableDoorComponent, ...). | - |
| `heist` | id | Heist it happened in. | road_rage, rock_the_cradle, party_powder |

Observed: 132 times. Where: Rock the Cradle (56), Road Rage (43), Turbid Station (27), Party Powder (6)

### door.shot

**UNVERIFIED** · used by 3 achievements

A door was damaged by gunfire / explosives (UNVERIFIED: by anyone).  
Fires: Once per door per mission.

Game functions: [`SBZInteractableDoor:HandleBreachPropDamageHits`](functions/SBZInteractableDoor.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `door` | string | Door class. | BP_Int_DoubleDoor_Wood_02_C, BP_Int_SingleDoor_NightClub_02_C |
| `heist` | id | Heist it happened in. | rock_the_cradle |

Observed: 11 times. Where: Rock the Cradle (11)

## Player

### stat.incremented

**partly verified** · used by 17 achievements

The game's own per-player statistic went up (PlayerState:Client_IncrementStat).  
Fires: Every increment.

Game functions: [`SBZPlayerState:Client_IncrementStat`](functions/SBZPlayerState.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `code` | string | Stat code. Seen: zip-tie, mask-on, ammo-pickup, place-ecm, slide-distance (more are logged as they appear). | - |
| `amount` | number | Increment (1 for counters; centimetres for slide-distance). | - |
| `heist` | id | Heist it happened in. | - |

### player.tased

**partly verified** · used by 3 achievements

The local player got tased (PlayerState:Multicast_SetTaserTase(true)).  
Fires: Once per tase.

Game functions: [`SBZPlayerState:Multicast_SetTaserTase`](functions/SBZPlayerState.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `heist` | id | Heist it happened in. | - |

### humanshield.taken

**partly verified** · used by 3 achievements

The local player grabbed a human shield (Character:Multicast_HumanShieldInstigatorSlotReached).  
Fires: Once per grab.

Game functions: [`SBZCharacter:Multicast_HumanShieldInstigatorSlotReached`](functions/SBZCharacter.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `heist` | id | Heist it happened in. | - |

## Crew

### crew.event

**partly verified** · used by 15 achievements

Something the crew did, without a reliable 'who' (counts for everyone in the heist).  
Fires: Once per event.

Game functions: [`SBZAIDrone:Multicast_OnKill`](functions/SBZAIDrone.md), [`SBZAIShield:Multicast_ShieldBreak`](functions/SBZAIShield.md), [`SBZAIWeakPoint:Multicast_OnWeakPointDestroyed`](functions/SBZAIWeakPoint.md), [`SBZAICharacter:Multicast_Surrender`](functions/SBZAICharacter.md)

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `what` | id | drone \| shield_break \| taser_battery \| grenade_belt \| weak_point \| surrender | - |
| `class` | string | Class of the drone / shield / weak point / character. | - |
| `enemyType` | id | surrender only: who gave up (guard, cop, ...). | - |
| `heist` | id | Heist it happened in. | - |

## Mod

### achievement.completed

**verified** · used by 8 achievements

An achievement was completed.  
Fires: Once per achievement.

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `id` | string | Achievement id (namespaced for extensions: mymod/id). | - |

### achievement.unlocked

**verified**

An achievement's requirements are now met (it starts counting).  
Fires: Once per achievement.

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `id` | string | Achievement id. | - |

### achievement.progress

**verified**

An achievement's progress changed.  
Fires: Every change.

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `id` | string | Achievement id. | - |
| `value` | number | New value. | - |
| `goal` | number | Goal. | - |
| `old` | number | Previous value. | - |

### tracker.changed

**verified**

The set of tracked achievements changed.  
Fires: On every track / untrack.

### extension.loaded

**verified**

An extension mod was loaded.  
Fires: Once per extension.

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `modid` | string | The extension's modid. | - |
