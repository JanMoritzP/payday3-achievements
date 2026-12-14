# Achievement ideas: cross-check and feasibility

Every idea from the idea lists, checked against our own achievements and against what the game can tell us.

| Mark | Meaning |
|---|---|
| ✅ existed | was already in the mod (maybe with other tiers) |
| 🆕 added | added now; the data behind it is known to work |
| 🆕⚠ added, unverified | added now; relies on a guess (class name, hook) that one play session confirms or fixes |
| ⏳ added, waiting | added now, but **cannot complete yet**: the data source is still unknown (shows in DEBUG → Fields) |
| 🔍 needs discovery | not added: needs a game function we have not seen yet (the automatic recording picks it up once you do it in-game; see the last column) |
| ❌ not feasible | no practical way to detect it |

"Kills" are always kills by **you** (last hit within 10 s). "Cops" = all enemies (guards, cops, specials).

## Run modifiers (`achievements/modifiers.lua`, MODIFIERS tab)

Each modifier has 4 achievements: 1 heist, 10 heists, on Overkill, and on every heist (each heist counts once).

| Idea | Status | How it is detected / what is missing |
|---|---|---|
| Only Pistol | 🆕⚠ | all your kills this run with pistols / revolvers / dual pistols (at least one). Weapon types come from the weapon list; classes not yet mapped are guessed from the class name |
| Only Shotgun | 🆕⚠ | same, shotguns only |
| Only X Skillpoints | ⏳ | 40 / 30 / 20 / 10 / 0 points, any heist. **No source for equipped skill points yet** (main-menu functions only: `SBZMainMenuSkillsMenu`, `GetEquippedSkillCount`) |
| No Overkill weapon | 🆕⚠ | loud run without an Overkill kill and without `SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip` for you (both unverified) |
| No Civ Kills | 🆕 | no civilian died from your damage (same kill attribution as enemy kills) |
| No Trading | 🆕⚠ | loud run without a hostage-trade interaction (interaction kinds unverified) |
| Hot Potato (bags ≤ 10 s) | 🆕⚠ | longest hold ≤ 10 s, at least one bag carried. Pick-up = `SBZCarriedBag:BP_AttachmentComplete`, release = `SBZCharacter:Server_ThrowBag` (both guesses) |
| Never be discovered | ✅ | = stealth: Ghost per heist, Quiet Entrance … Unseen, Not a Sound |
| Loud Only | ✅ | Going Loud per heist, Door Kicker … Wrecking Crew |
| No Explosives | 🆕 | loud run without explosive damage dealt by you |
| Combos | 🆕⚠ | Purist (pistols, no Overkill weapon, no explosives, Overkill), Saint (loud VH+, no civ kills, no trades, never down), Not a Single Shot (Overkill, nobody in the crew fired) |

## Tiered

| Idea | Status | Notes |
|---|---|---|
| Play {LEVEL} 1/10/100/500 times | ✅ + 🆕 | 1 = Normal clear, 10 = Regular (existed); added Veteran 100, Resident 500. "Play" = finish successfully |
| Kill 100/1k/10k/100k cops | ✅ + 🆕 | 100 … 10,000 existed; added 100,000 (Extinction Event) |
| Kill X cops with Shotguns / Pistols / Sniper / AR, and {GUN_TYPE} 10/100/500/1k/10k | 🆕 | WEAPON TYPES tab: AR, SMG, shotgun, LMG, marksman ("sniper"), pistol, revolver, dual, 5 tiers each. The weapon now comes from the hit's `DamageCauser` (verified parameter); all 48 player weapon classes of the class list are mapped (10 seen in kills, 4 by elimination: see wiki/lookups.md) |
| Kill X cops with Sentries | 🔍 | a sentry's damage is not instigated by your controller, so it is not credited. Play while your sentry kills: `SBZSentryGun`, `Multicast_FireProjectileSentry` |
| Kill 10/100/500/1k with Overkill weapons | ✅ | Overkill … Weapon of Mass Destruction |
| Kill 10/100/1k guards while undetected | 🆕 | guard kills before the alarm |
| Revive 10/100/500 | ✅ + 🆕 | 5/25/100/250 existed, added 500. Unverified: the revive hook may also count others' revives |
| 10/100/500 double kills | 🆕⚠ | two kills within 0.25 s of game time (`GetServerWorldTimeSeconds`, unverified) |
| Kill 10/100/1k {SPECIAL_UNIT} | ✅ | 10/50/150/500 for snipers, shields, tasers, cloakers, dozers |
| Earn 1M/10M/100M | ✅ + 🆕 | 1M and 10M existed; added 100M. Counts secured loot value: **now readable** (verified: $135,441 per Road Rage mineral bag; it was read from the wrong argument before). Added Big Score / Bank Breaker / The Big One: $1M / 5M / 10M in one heist |
| Level guns to max | 🔍 | weapon progression lives in the main menu / profile; play in the main menu while a weapon levels up |
| Kill 10/100/1k with explosives | 🆕 | Demolitions ladder |
| Trade 10/100/1k civilians | ✅ + 🆕 | 1/5/25 existed, added 100 and 1,000 |
| Place 10/100/1k {CONSUMABLE} | 🆕 (ECM) / 🔍 | ECM: the game's own stat `place-ecm` (`Client_IncrementStat`, verified). Other deployables: their stat codes appear in the log / DEBUG → Game stats once placed |
| Collect 10/100/1k {BAG_TYPE} | 🆕 (some) / ⏳ | bag type names are now read (verified: `DA_RareMinerals`, `DA_PaintingBagType_LowValue`, `DA_CageBag`, `DA_SatellitePrototype_Omega`, `DA_SatellitePart_LowValue`); Road Rage, Rock the Cradle and Turbid Station bag achievements use them. Other heists: play them once |
| Answer 10/50/500 pagers | ✅ + 🆕 | 1/10/25/100 existed, added 500 |
| Beat all levels on {DIFFICULTY} | ✅ | Master of Normal … Overkill, Grand Slam |
| Beat {LEVEL} on {DIFFICULTY} | ✅ | per heist |
| Destroy 100/1k/10k windows | 🔍 | only AI glass handlers known; play while shooting windows |

## Every heist

| Idea | Status | Notes |
|---|---|---|
| Beat on {DIFFICULTY} | ✅ | |
| Without going down | ✅ | Flawless |
| While all your crew is alive | 🔍 | needs custody / teammate death events; play while a teammate goes to custody |
| Without triggering an alarm | ✅ | Ghost |
| Without killing anyone | 🆕 | Pacifist |
| Without civilian casualties | 🆕 | No Casualties (your kills; plus the result flag when readable) |
| Only 40/30/20/10 skill points on Overkill, no skill points | ⏳ | added per heist, waiting for a skill point source |

## Specific heists

| Heist | Idea | Status | Notes |
|---|---|---|---|
| No Rest for the Wicked | Don't trigger sprinklers | 🔍 | level blueprint; play until the sprinklers go off |
| | All bags without / all with dye damage | 🔍 | needs the dyed bag type name (DEBUG → Bag types) **and** the total bag count of a run |
| Dirty Ice | All bags cleaned / all dirty | 🔍 | same as above |
| | Collect the diamond 10/100 times | 🆕⚠ | added next to the existing 5×; bag name guessed (`stone` / `rare`) |
| | Cops never shut off the power | 🔍 | play until the power goes out |
| | Secondary chopper for all bags | 🔍 | play while using it |
| 99 Boxes | All prototypes undamaged / all damaged | 🔍 | prototype damage state unknown |
| First World Bank | All money bags | 🔍 | needs the run's total money bags (one full run with every bag gives the number) |
| | Right security computer first time | 🔍 | play the computers |
| Road Rage | All bags | 🔍 | needs total bags (one full run) |
| | Crack all truck safes without pressing a button | 🔍 | play the truck |
| Touch the Sky | Kill Mason | 🆕⚠ | Mason's class is guessed to contain "mason" (DEBUG / wiki: character classes) |
| | Don't kill Mason / bring him to extraction | 🔍 | needs Mason's real class first (otherwise "not killed" is free) and an escort/extraction event |
| | Hack of the SSD never interrupted | 🔍 | play the hack |

## Timed, weapon, legendary

| Idea | Status | Notes |
|---|---|---|
| {LEVEL} in {TIME} or less, 4 tiers per heist | ⏳ | mission time is read already. **Needs 88 target times**: either you give them, or I derive them from your recorded run times (collected.lua) |
| 100 headshots with one magazine | 🔍 | needs a reload event; play while reloading |
| Kill X cops with one grenade | 🆕⚠ | 3 / 5 / 10 kills in one explosion |
| Let hostages walk 42 km | 🔍 | follow order exists (`SBZAIOrder_FollowTarget`); needs hostage positions polled while following |
| Kill 1000 cops in elevators | ❌ | the game does not tell where a kill happened in level terms; no elevator data |
| Mission without the team firing a shot | 🆕⚠ | "Not a Single Shot" (Overkill); counts every player's fired projectiles |

## New from the 2026-12-14 recordings (`achievements/stats.lua`, PLAYER and CREW tabs)

| Idea | Status | Source (all fired in the recorded heists) |
|---|---|---|
| Zip-tie 10/50/250/1000 | 🆕 | the game's own stat `zip-tie` (`SBZPlayerState:Client_IncrementStat`, local player only) |
| Mask on 10/100/500 | 🆕 | stat `mask-on` |
| Ammo pickups 100/1000/5000 | 🆕 | stat `ammo-pickup` |
| Place ECMs 1/25/100 | 🆕 | stat `place-ecm` |
| Slide 100 m / 1 km / 10 km / a marathon | 🆕 | stat `slide-distance` (centimetres) |
| Get tased 1/25/100 | 🆕 | `SBZPlayerState:Multicast_SetTaserTase(true)` on your player state |
| Grab human shields 1/10/50 | 🆕 | `SBZCharacter:Multicast_HumanShieldInstigatorSlotReached` on your character |
| ~~Melee kills~~ | ❌ | removed: the melee shove does not kill in PAYDAY 3. The melee Overkill weapons (OVE9050, Sociopath) count as Overkill / weapon kills |
| Throwable kills 10/100/1000 | 🆕 | `DamageCauser` = grenade / knife class |
| Kill Naders / Techies 10/50/150/500 | 🆕 | `CH_Grenadier`, `CH_Tower` (seen; the wiki gives "grenadier" / "tower" as the internal names of the Nader and the Techie) |
| Kill 50/250/1000/2500 special enemies | 🆕 | official challenge "Realistic Experience" (250 specials) |
| Kill 10/50/200 snipers with a marksman rifle | 🆕 | daily challenge "Kill 10 Snipers with a marksman rifle" |
| Crew: drones, shields broken, taser batteries, grenadier belts, surrenders | 🆕 | `SBZAIDrone:Multicast_OnKill`, `SBZAIShield:Multicast_ShieldBreak`, `SBZAIWeakPoint:Multicast_OnWeakPointDestroyed` (`AITaserBattery`, `SBZAIGrenadeBelt`), `SBZAICharacter:Multicast_Surrender`. No reliable "who": counted for the whole crew and worded "you or your crew" |
| Weapon classes `Pistol_Yates`, `Special_Bessy`, `OVK_ThePunch` | ✅ | the wiki's internal names: Yates = Russell JB-9 (secondary SMG), Bessy = Overkill weapon of Shopping Spree, The_Punch = Sociopath. The Interceptor (internal "Operator") is a stealth ability, not a weapon: its kill achievement is gone |
| Turbid Station bags | 🆕 | map folder `Murk` added; Space Program now only counts satellite prototypes, new Spare Parts (25 satellite parts) |
| More candidates seen, not used yet | 🔍 | `PD3HeistGameState:Multicast_SetCurrentECMJammerCount`, `SBZLaserGrid:*` (Turbid Station), `SBZCarriedHackableKey:Multicast_OnHackComplete`, `SBZSentryGun:Multicast_SetCurrentTarget`, `SBZPlayerAbilitySystemComponent:Multicast_ThePunchActivated`, `SBZMiniGameActor:Multicast_OnComplete`, `SBZDisplayCase:Multicast_SetState`, `SBZCookingStation:OnRep_CurrentState`, `SBZPlayerState:Client_ChallengeCompleted` / `Client_QuestChallengeCompleted` (the game's own challenges) |

### Fixed after the 2026-12-14 session (these had given wrong unlocks)

- `Multicast_MissionResult` fires **twice** per mission; the second call came after the reset and reported 0 downs / 0 kills / stealth:
  fake Flawless, Pacifist, Ghost, `stealth_total_1`, double heist counts. Now only the first call counts.
- UE4SS restart (Ctrl+R) mid-heist: the run is marked `partial` and no "without X" achievement (Flawless, Pacifist, Ghost,
  No Casualties, modifiers) can complete from it. A new level resets the run state (leaving a heist early no longer
  carries its kills / downs into the next).
- Stealth: heists that start loud (Party Powder) never fire the "gone loud" notice; the heist state (`CurrentHeistState`
  ≥ 2, also `Multicast_SetHeistState`) now marks them loud.
- Downs of teammates no longer count as yours (Flawless).
- Overkill weapons: detected by the class (`OVK_*`); the old path guess never matched (Arges / HET-5 kills counted as "no Overkill").
- Heisters `CH_Star`, `CH_Fool`, `CH_Empress`, `CH_CrewAI_*` are players, not enemies.
- Interactions are classified by the object (drill, computer, door, guard) instead of the interaction component (everything was "other").
- Unknown map `map:Murk` made a file name with `:`, which Windows turned into an empty file `heist_map`: names are sanitised now.
- Respawning (`ClientRestart`) no longer splits a heist recording into several files.

## For the next play session (recorded automatically)

Most 🔍 items only need **doing that thing once** (recording is automatic; send the `data/` folder afterwards); the catalogue then shows the rare function that
fired, and DEBUG → Fields shows which of the new fields arrive. Most useful, in order:
1. All weapon classes are now confirmed by the wiki's internal names (wiki/reference.md); only the Studsgranat S18
   (`Throwable_SpringGrenade`) is still a guess. Class names of the GS-50 Mine, Tomahawk and Snitch are unknown: throw them once.
2. A stealth heist start to finish without Ctrl+R (verifies the heist-state values), trade a hostage (No Trading),
   throw bags (Hot Potato).
3. Touch the Sky: Mason's class name. Full runs of First World Bank / Road Rage with every bag (totals).
4. Place each deployable; let a sentry kill; shoot windows; reload; a teammate in custody.
5. Main menu: open the skill screen (skill point source) and level a weapon.
