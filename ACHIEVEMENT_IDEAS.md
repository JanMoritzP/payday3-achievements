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
| Kill X cops with Shotguns / Pistols / Sniper / AR, and {GUN_TYPE} 10/100/500/1k/10k | 🆕⚠ | WEAPON TYPES tab: AR, SMG, shotgun, LMG, marksman ("sniper"), pistol, revolver, 5 tiers each. Needs weapon classes mapped (2 of 48 confirmed so far) |
| Kill X cops with Sentries | 🔍 | a sentry's damage is not instigated by your controller, so it is not credited. Play while your sentry kills: `SBZSentryGun`, `Multicast_FireProjectileSentry` |
| Kill 10/100/500/1k with Overkill weapons | ✅ | Overkill … Weapon of Mass Destruction |
| Kill 10/100/1k guards while undetected | 🆕 | guard kills before the alarm |
| Revive 10/100/500 | ✅ + 🆕 | 5/25/100/250 existed, added 500. Unverified: the revive hook may also count others' revives |
| 10/100/500 double kills | 🆕⚠ | two kills within 0.25 s of game time (`GetServerWorldTimeSeconds`, unverified) |
| Kill 10/100/1k {SPECIAL_UNIT} | ✅ | 10/50/150/500 for snipers, shields, tasers, cloakers, dozers |
| Earn 1M/10M/100M | ✅ + 🆕 | 1M and 10M existed; added 100M. Counts secured loot value (unverified), not the payout screen |
| Level guns to max | 🔍 | weapon progression lives in the main menu / profile; play in the main menu while a weapon levels up |
| Kill 10/100/1k with explosives | 🆕 | Demolitions ladder |
| Trade 10/100/1k civilians | ✅ + 🆕 | 1/5/25 existed, added 100 and 1,000 |
| Place 10/100/1k {CONSUMABLE} | 🔍 | candidates `SBZPlaceableToolBase`, `SBZPlaceableCharges`, ammo bag `Multicast_OnAmmoBagConsumeCharges`. Play while placing each deployable |
| Collect 10/100/1k {BAG_TYPE} | ⏳ | generic ladders per bag type once the bag type names are known (DEBUG → Bag types; heist specials exist) |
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

## For the next play session (recorded automatically)

Most 🔍 items only need **doing that thing once** (recording is automatic; send the `data/` folder afterwards); the catalogue then shows the rare function that
fired, and DEBUG → Fields shows which of the new fields arrive. Most useful, in order:
1. A loud heist with several weapon types (maps weapon classes → Only Pistol / weapon type ladders).
2. Carry and throw bags; call in an Overkill weapon; trade a hostage (Hot Potato, No Overkill, No Trading).
3. Touch the Sky: Mason's class name. Full runs of First World Bank / Road Rage with every bag (totals).
4. Place each deployable; let a sentry kill; shoot windows; reload; a teammate in custody.
5. Main menu: open the skill screen (skill point source) and level a weapon.
