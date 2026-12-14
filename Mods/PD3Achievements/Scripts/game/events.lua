-- THE event reference: every event this mod emits, what it means and what its payload carries.
-- Single source of truth for the DEBUG tab (what is still missing), the generated wiki (wiki/events.md) and other
-- mods (api.events() in an extension). When a hook in game/hookdefs.lua changes its payload, change it here too:
-- tests/hooks_test.lua checks that every hookdef event is documented here.
--
-- status:  "verified"   fired in-game and the payload was checked
--          "partial"    fires in-game, some fields are still guesses (see the field's `verified = false`)
--          "unverified" written from the game's function names, never seen firing
--          "nohook"     no game function known yet (achievements listening to it cannot progress)
-- The game functions behind each event are in game/hookdefs.lua (the wiki lists them next to the event).
-- Field types: bool, number, int, string, id (one of a fixed list of strings, see `values`).
local E = {}

E.list = {
    -- ===== combat =====
    { name = "enemy.killed", group = "Combat", status = "partial",
      summary = "The local player killed an enemy (guards, cops, specials; not civilians).",
      when = "Once per enemy, when it dies and the local player dealt the last damage within 10 s.",
      hint = "Kill enemies: guards, cops, specials, headshots, explosives, an Overkill weapon.",
      fields = {
          { "headshot",    "bool",   "Last hit was on the head bone." },
          { "enemyType",   "id",     "Enemy class group: guard, cop, swat, heavy, shield, sniper, cloaker, taser, nader, techie, dozer, ...", verified = false },
          { "explosive",   "bool",   "Killed by radial (explosion) damage." },
          { "weapon",      "id",     "Weapon / throwable id (achievements/weapons.lua, throwables.lua) from the hit's DamageCauser (verified parameter), nil if the class is unmapped." },
          { "weaponClass", "string", "Weapon class tail, e.g. AssaultRifle_CAR4, OVK_ARGES, Throwable_FragGrenade (debug / mapping)." },
          { "overkill",    "bool",   "Overkill weapon (class tail OVK_..., verified: OVK_ARGES, OVK_HET5)." },
          { "weaponCat",   "id",     "Weapon type: ar, smg, shotgun, lmg, marksman, pistol, revolver, dual, special, overkill, throwable, explosive, unknown." },
          { "throwable",   "bool",   "Killed with a throwable (grenade, knife, ...)." },
          { "melee",       "bool",   "Melee damage (damage type name contains 'Melee'): the Bessy's bayonet, melee Overkill weapons. No achievement uses it (the shove does not kill).", verified = false },
          { "loud",        "bool",   "The heist was already loud (false = stealth kill, before the alarm)." },
          { "heist",       "id",     "Heist it happened in." },
          { "time",        "number", "Game time in seconds (GameState:GetServerWorldTimeSeconds, falls back to os.clock).", verified = false },
      } },
    { name = "kill.multi", group = "Combat", status = "partial", derived = "enemy.killed",
      summary = "Several kills at (almost) the same moment: double kills, one grenade killing many.",
      when = "Every time a cluster of kills within 0.25 s of game time grows (count 2, 3, ...).",
      fields = { { "count", "int", "Kills in this cluster so far." },
                 { "explosive", "bool", "Every kill in the cluster was explosive." } } },
    { name = "kill.streak", group = "Combat", status = "partial", derived = "enemy.killed",
      summary = "Kills in a row without the local player getting downed.",
      when = "After every enemy.killed (computed by game/derived.lua, no own hook).",
      fields = { { "streak", "int", "Current streak length." } } },
    { name = "damage.dealt", group = "Combat", status = "verified",
      summary = "The local player hit a character (any character: enemies, civilians, ...). Also used to attribute kills.",
      when = "Every hit (point damage = bullets / melee, radial = explosions).",
      fields = {
          { "victim",   "string", "Full object name of the character hit (unique per character in a mission)." },
          { "damage",   "number", "Damage of this hit." },
          { "headshot", "bool",   "Hit on the head bone (point damage only)." },
          { "radial",   "bool",   "Radial (explosion) damage." },
      } },
    { name = "player.fired", group = "Combat", status = "verified", internal = true,
      summary = "Bookkeeping: the local player fired a projectile. No payload is emitted.",
      when = "Every shot.", fields = {} },
    { name = "throwable.affected", group = "Combat", status = "nohook",
      summary = "A non-lethal throwable (flashbang, smoke) affected enemies.",
      when = "Once per throw.", hint = "Throw flashbangs / smoke at enemies (recorded automatically).",
      fields = { { "throwable", "id", "Throwable id: flashbang, smoke_grenade, ..." },
                 { "count", "int", "Number of enemies affected." } } },
    { name = "player.downed", group = "Combat", status = "verified",
      summary = "The local player was downed (the attribute set's owner is compared with the local player).",
      when = "Once per down.", hint = "Get downed once.",
      fields = {} },
    { name = "player.revived", group = "Combat", status = "partial",
      summary = "A revive finished (shown on the local HUD; who revived whom is not read yet).",
      when = "Once per revive.", hint = "Revive a teammate.",
      fields = {} },

    -- ===== heist =====
    { name = "heist.loud", group = "Heist", status = "verified",
      summary = "The heist went loud (alarm): HUD notice or the game state's heist state (>= 2).", when = "Once per mission.", hint = "Trigger the alarm.", fields = {} },
    { name = "heist.completed", group = "Heist", status = "partial",
      summary = "A mission ended successfully.",
      when = "Once, on the end-of-mission result.", hint = "Finish heists: stealth and loud, every difficulty.",
      fields = {
          { "heist",          "id",     "Heist id from achievements/heists.lua (HEISTS), or the lower-cased map folder if unknown." },
          { "difficulty",     "id",     "normal | hard | veryhard | overkill (index order UNVERIFIED).", verified = false },
          { "stealth",        "bool",   "heist.loud never fired and the heist state at the end is below 2 (heists that start loud are loud)." },
          { "solo",           "bool",   "Only one player in the game." },
          { "downs",          "int",    "Downs during the mission." },
          { "duration",       "number", "Mission time in seconds." },
          { "bags",           "int",    "Bags secured during the mission (bag.secured count)." },
          { "civiliansAlive", "bool",   "No civilian died (only when the result struct exposes it).", verified = false },
          { "kills",          "int",    "Enemies the local player killed." },
          { "civKills",       "int",    "Civilians the local player killed." },
          { "weaponCats",     "string", "Weapon types the local player killed with, sorted, comma separated (\"pistol,revolver\").", verified = false },
          { "overkillUsed",   "bool",   "The local player called in or killed with an Overkill weapon.", verified = false },
          { "explosiveUsed",  "bool",   "The local player dealt explosive (radial) damage." },
          { "trades",         "int",    "Hostage trades by the local player (interaction kind trade).", verified = false },
          { "teamShots",      "int",    "Shots fired by the whole crew.", verified = false },
          { "bagsCarried",    "int",    "Bags the local player carried and threw (bag.carried).", verified = false },
          { "maxBagCarry",    "number", "Longest time in seconds the local player held one bag.", verified = false },
          { "skillPoints",    "int",    "Equipped skill points. NO SOURCE YET: always nil.", verified = false },
          { "loot",           "number", "Value of the loot the HUD showed as secured this mission ($)." },
          { "partial",        "bool",   "true = the mod started mid-mission (UE4SS restart): 'without X' achievements ignore the run." },
      } },
    { name = "loot.secured", group = "Heist", status = "partial",
      summary = "A loot bag was secured; carries its value and type.",
      when = "Once per secured bag.", hint = "Secure loot bags of every type.",
      fields = {
          { "value", "number", "Bag value in $ (verified 2026-12-14: 135441 for a Road Rage mineral bag)." },
          { "bag",   "string", "Bag type asset name, e.g. DA_RareMinerals, DA_PaintingBagType_LowValue (verified)." },
          { "heist", "id",     "Heist the bag was secured in." },
      } },
    { name = "bag.secured", group = "Heist", status = "verified",
      summary = "A bag was secured (any player). Counts bags per mission.", when = "Once per bag.",
      hint = "Secure a loot bag.", fields = {} },
    { name = "bag.carried", group = "Heist", status = "unverified",
      summary = "The local player let go of a carried bag (threw it); how long it was held.",
      when = "Once per throw.", hint = "Pick up a bag and throw it.",
      fields = { { "seconds", "number", "Seconds the bag was held." } } },
    { name = "overkill.equipped", group = "Combat", status = "unverified",
      summary = "The local player received their Overkill weapon.",
      when = "Once per call-in.", hint = "Call in your Overkill weapon.", fields = {} },
    { name = "interaction.completed", group = "Heist", status = "unverified",
      summary = "The local player finished an interaction (drill fix, hack, pager, lockpick, safe, hostage trade, ...).",
      when = "Once per finished interaction.",
      hint = "Fix a drill, hack a PC, lockpick a door, answer a pager, open a safe, trade a hostage.",
      fields = {
          { "kind",  "id",     "drill | hack | pager | lockpick | safe | trade | tie | other (from the owner's class, see H.INTERACTIONS)." },
          { "class", "string", "Class of the interacted object (the component's owner: drill, computer, door, guard)." },
          { "component", "string", "Interactable component class (verified: SBZInteractableComponent, SBZInteractableDoorComponent, ...)." },
          { "heist", "id",     "Heist it happened in." },
      } },
    { name = "door.shot", group = "Heist", status = "unverified",
      summary = "A door was damaged by gunfire / explosives (UNVERIFIED: by anyone).",
      when = "Once per door per mission.", hint = "Shoot a locked door open.",
      fields = { { "door", "string", "Door class." }, { "heist", "id", "Heist it happened in." } } },

    -- ===== added from the recordings of 2026-12-14 =====
    { name = "stat.incremented", group = "Player", status = "partial",
      summary = "The game's own per-player statistic went up (PlayerState:Client_IncrementStat).",
      when = "Every increment.", hint = "Play normally: zip-tie someone, put the mask on, pick up ammo, place an ECM, slide.",
      fields = {
          { "code",   "string", "Stat code. Seen: zip-tie, mask-on, ammo-pickup, place-ecm, slide-distance (more are logged as they appear)." },
          { "amount", "number", "Increment (1 for counters; centimetres for slide-distance)." },
          { "heist",  "id",     "Heist it happened in." },
      } },
    { name = "player.tased", group = "Player", status = "partial",
      summary = "The local player got tased (PlayerState:Multicast_SetTaserTase(true)).",
      when = "Once per tase.", hint = "Get tased by a Taser.", fields = { { "heist", "id", "Heist it happened in." } } },
    { name = "humanshield.taken", group = "Player", status = "partial",
      summary = "The local player grabbed a human shield (Character:Multicast_HumanShieldInstigatorSlotReached).",
      when = "Once per grab.", hint = "Grab a cop as a human shield.", fields = { { "heist", "id", "Heist it happened in." } } },
    { name = "crew.event", group = "Crew", status = "partial",
      summary = "Something the crew did, without a reliable 'who' (counts for everyone in the heist).",
      when = "Once per event.", hint = "Shoot down drones, break shields, shoot taser batteries / grenadier belts, make guards surrender.",
      fields = {
          { "what",  "id",     "drone | shield_break | taser_battery | grenade_belt | weak_point | surrender" },
          { "class", "string", "Class of the drone / shield / weak point / character." },
          { "enemyType", "id", "surrender only: who gave up (guard, cop, ...)." },
          { "heist", "id",     "Heist it happened in." },
      } },

    -- ===== mod (always available, no game hook) =====
    { name = "achievement.completed", group = "Mod", status = "verified", mod = true,
      summary = "An achievement was completed.", when = "Once per achievement.",
      fields = { { "id", "string", "Achievement id (namespaced for extensions: mymod/id)." } } },
    { name = "achievement.unlocked", group = "Mod", status = "verified", mod = true,
      summary = "An achievement's requirements are now met (it starts counting).", when = "Once per achievement.",
      fields = { { "id", "string", "Achievement id." } } },
    { name = "achievement.progress", group = "Mod", status = "verified", mod = true,
      summary = "An achievement's progress changed.", when = "Every change.",
      fields = { { "id", "string", "Achievement id." }, { "value", "number", "New value." },
                 { "goal", "number", "Goal." }, { "old", "number", "Previous value." } } },
    { name = "tracker.changed", group = "Mod", status = "verified", mod = true,
      summary = "The set of tracked achievements changed.", when = "On every track / untrack.", fields = {} },
    { name = "extension.loaded", group = "Mod", status = "verified", mod = true,
      summary = "An extension mod was loaded.", when = "Once per extension.",
      fields = { { "modid", "string", "The extension's modid." } } },
}

E.byName = {}
for _, e in ipairs(E.list) do E.byName[e.name] = e end
function E.get(name) return E.byName[name] end

-- Plain copy for other mods (api.events()): { name = { summary, when, status, fields = { {name,type,desc}, ... } } }
function E.export()
    local out = {}
    for _, e in ipairs(E.list) do
        local f = {}
        for _, x in ipairs(e.fields) do f[#f + 1] = { name = x[1], type = x[2], desc = x[3], verified = x.verified ~= false } end
        out[e.name] = { group = e.group, status = e.status, summary = e.summary, when = e.when, fields = f, internal = e.internal }
    end
    return out
end

return E
