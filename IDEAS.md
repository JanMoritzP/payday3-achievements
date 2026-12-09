# Achievement ideas

Implemented (164 so far, see `Scripts/achievements/`): kill / headshot / streak ladders, special-enemy hunters,
revives, downs, heist totals (all / stealth / loud), per heist: clear on each of 4 difficulties, Ghost, Flawless,
Lone Wolf, 3 run-count tiers; "clear every heist on <difficulty>", Grand Slam, cash and bag ladders.
Heists/difficulties: 8 launch heists x Normal/Hard/Very Hard/Overkill. **Add newer heists in `heists.lua` (`HEISTS` table), one line each.**

## Events the mod expects (what hooks must emit)
| event | payload |
|---|---|
| enemy.killed | headshot, enemyType, weapon |
| heist.completed | heist, difficulty, stealth, solo, downs, duration |
| loot.secured / bag.secured | value / - |
| player.revived / player.downed | - |
| throwable.affected (new) | throwable, count |
Every new idea below needs one of these or a new event; the ones marked (new event) need an extra hook.

Weapons: 100 kills with each of 34 weapons + Arsenal meta (`weapons.lua`; weapons marked `-- check` are listed by only some sources).

Throwables: 20 kills each with Shock and Smoke (skills let them kill), Frag, Throwing Knife, Shock (100 kills each); Flashbang, Smoke (100 enemies affected) + Gadget Guru meta (`throwables.lua`).

## Ideas to pick from
**Heist challenges (per heist, mostly filters on heist.completed)**
- Speedrun: finish under N minutes (duration) per heist, per difficulty
- Overkill + stealth, Overkill + solo, Overkill + flawless (combo filters)
- Full-crew flawless (no one downed) (new event/field: teamDowns)
- Finish with maximum loot / all optional loot (new field: lootPercent)
- Finish with no kills / no civilians harmed (new field: civilianKills)
- Complete every heist in a row without failing (streak across heists; new event heist.failed)
- Complete a heist N times in one session (needs session counter)

**Combat**
- Weapon mastery: 100 kills per weapon is done; still open: higher tiers per weapon, per weapon class ladders, melee
- Melee/takedown kills, throwable kills, explosive/environment kills
- Kill N enemies in one heist; kill N with a single magazine / without reloading
- Headshot streak (new derived event), long-range kills (new field: distance)
- Damage dealt/taken ladders; survive on 1 HP; armor-only heist (never lose health)
- Kill a Dozer/Cloaker with a melee weapon; kill a Sniper before it fires (new fields)

**Stealth**
- Silent takedown ladders; hide N bodies; no pagers answered / all pagers answered (new events)
- Zero-detections heist; complete without being spotted by any camera
- Disable N cameras; knock out N guards; avoid civilians seeing you
- Blocks Loud/Stealth path: mutually exclusive pair "Ghost vs. Rampage" for a heist (excludes)

**Teamwork**
- Revive ladders (done), carry a downed teammate, assist kills, share ammo/med packs
- Play with N distinct players; finish with a full 4-player crew; host N heists

**Loot & economy**
- Cash and bag ladders (done), secure N high-value loot, per-loot-type ladders (gold, art, cash, jewelry)
- Spend N in the shop, buy N weapons/masks, unlock all attachments for a weapon (new events)
- Biggest single-heist payout

**Progression**
- Reach infamy/level milestones, skill points spent, challenges completed, mask collection
- Meta: complete N / all achievements per category (pattern already in heists.lua)

**Chains / exclusive paths (use `requires` / `excludes`)**
- Tier ladders per weapon, a "Hitman path" vs "Brawler path" where picking one blocks the other
- Story chains: unlock "Mastermind" only after Ghost on all heists

**Fun / hidden (`hidden = true`)**
- Die N times to the same enemy type, get downed within 10s of a heist start, open N doors, jump N times,
  stand on the heist's lobby ... (needs custom hooks, tell me which ones you want)

Send me the specific ones you want and tell me which of the "(new event)" ones to add hooks for.
