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
- **Mod**: [achievement.completed](#achievementcompleted), [achievement.unlocked](#achievementunlocked), [achievement.progress](#achievementprogress), [tracker.changed](#trackerchanged), [extension.loaded](#extensionloaded)

## Combat

### enemy.killed

**partly verified** · used by 136 achievements

The local player killed an enemy (guards, cops, specials; not civilians).  
Fires: Once per enemy, when it dies and the local player dealt the last damage within 10 s.

Game functions: `SBZCharacter:Multicast_OnKill`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `headshot` | bool | Last hit was on the head bone. | - |
| `enemyType` ? | id | Enemy class group: guard, cop, swat, heavy, shield, sniper, cloaker, taser, nader, techie, dozer, ... | - |
| `explosive` | bool | Killed by radial (explosion) damage. | - |
| `weapon` ? | id | Weapon id from achievements/weapons.lua (WEAPONS), nil if the class is unmapped. | - |
| `weaponClass` | string | Raw weapon class name of the equipped weapon (debug / mapping). | - |
| `overkill` ? | bool | Weapon is an Overkill weapon (class path contains 'overkill'). | - |
| `weaponCat` ? | id | Weapon type: ar, smg, shotgun, lmg, marksman, pistol, revolver, dual, overkill, explosive, unknown. | - |
| `loud` | bool | The heist was already loud (false = stealth kill, before the alarm). | - |
| `heist` | id | Heist it happened in. | - |
| `time` ? | number | Game time in seconds (GameState:GetServerWorldTimeSeconds, falls back to os.clock). | - |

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

Game functions: `SBZCharacter:HandleTakePointDamage`, `SBZCharacter:HandleTakeRadialDamage`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `victim` | string | Full object name of the character hit (unique per character in a mission). | - |
| `damage` | number | Damage of this hit. | - |
| `headshot` | bool | Hit on the head bone (point damage only). | - |
| `radial` | bool | Radial (explosion) damage. | - |

### player.fired

**verified** · internal (no payload emitted)

Bookkeeping: the local player fired a projectile. No payload is emitted.  
Fires: Every shot.

Game functions: `SBZAbilitySystemComponent:Multicast_FireProjectile`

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

A player was downed (UNVERIFIED: currently any player, not only the local one).  
Fires: Once per down.

Game functions: `SBZPlayerAttributeSet:Multicast_SetDownedCount`

### player.revived

**partly verified** · used by 5 achievements

A revive finished (shown on the local HUD; who revived whom is not read yet).  
Fires: Once per revive.

Game functions: `PD3ActionNotificationWidget:OnRevive`

### overkill.equipped

**UNVERIFIED**

The local player received their Overkill weapon.  
Fires: Once per call-in.

Game functions: `SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip`

## Heist

### heist.loud

**verified**

The heist went loud (alarm).  
Fires: Once per mission.

Game functions: `PD3HUDRoomStatusWidget:HandleHeistGoneLoud`

### heist.completed

**partly verified** · used by 456 achievements

A mission ended successfully.  
Fires: Once, on the end-of-mission result.

Game functions: `SBZMissionState:Multicast_MissionResult`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `heist` | id | Heist id from achievements/heists.lua (HEISTS), or the lower-cased map folder if unknown. | - |
| `difficulty` ? | id | normal \| hard \| veryhard \| overkill (index order UNVERIFIED). | - |
| `stealth` | bool | heist.loud never fired during the mission. | - |
| `solo` | bool | Only one player in the game. | - |
| `downs` | int | Downs during the mission. | - |
| `duration` | number | Mission time in seconds. | - |
| `bags` | int | Bags secured during the mission (bag.secured count). | - |
| `civiliansAlive` ? | bool | No civilian died (only when the result struct exposes it). | - |
| `kills` | int | Enemies the local player killed. | - |
| `civKills` | int | Civilians the local player killed. | - |
| `weaponCats` ? | string | Weapon types the local player killed with, sorted, comma separated ("pistol,revolver"). | - |
| `overkillUsed` ? | bool | The local player called in or killed with an Overkill weapon. | - |
| `explosiveUsed` | bool | The local player dealt explosive (radial) damage. | - |
| `trades` ? | int | Hostage trades by the local player (interaction kind trade). | - |
| `teamShots` ? | int | Shots fired by the whole crew. | - |
| `bagsCarried` ? | int | Bags the local player carried and threw (bag.carried). | - |
| `maxBagCarry` ? | number | Longest time in seconds the local player held one bag. | - |
| `skillPoints` ? | int | Equipped skill points. NO SOURCE YET: always nil. | - |

### loot.secured

**partly verified** · used by 42 achievements

A loot bag was secured; carries its value and type.  
Fires: Once per secured bag.

Game functions: `SBZHUDLootSecureNotification:GetLootBagDisplayValue`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `value` ? | number | Displayed bag value in $ (UNVERIFIED: 0 when unreadable). | - |
| `bag` ? | string | Bag type name (last path segment of the bag type object). | - |
| `heist` | id | Heist the bag was secured in. | - |

### bag.secured

**verified** · used by 6 achievements

A bag was secured (any player). Counts bags per mission.  
Fires: Once per bag.

Game functions: `SBZBagManager:Multicast_SecureBag`

### bag.carried

**UNVERIFIED**

The local player let go of a carried bag (threw it); how long it was held.  
Fires: Once per throw.

Game functions: `SBZCarriedBag:BP_AttachmentComplete`, `SBZCharacter:Server_ThrowBag`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `seconds` | number | Seconds the bag was held. | - |

### interaction.completed

**UNVERIFIED** · used by 26 achievements

The local player finished an interaction (drill fix, hack, pager, lockpick, safe, hostage trade, ...).  
Fires: Once per finished interaction.

Game functions: `SBZInteractorComponent:Multicast_CompletedInteraction`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `kind` | id | drill \| hack \| pager \| lockpick \| safe \| trade \| tie \| other (from the object class, see H.INTERACTIONS). | - |
| `class` | string | Class of the interacted object. | - |
| `heist` | id | Heist it happened in. | - |

### door.shot

**UNVERIFIED** · used by 3 achievements

A door was damaged by gunfire / explosives (UNVERIFIED: by anyone).  
Fires: Once per door per mission.

Game functions: `SBZInteractableDoor:HandleBreachPropDamageHits`

| Field | Type | Meaning | Seen values |
|---|---|---|---|
| `door` | string | Door class. | - |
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
