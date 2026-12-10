# Adding achievements from another mod

Two parts: **declare** achievements (always), and optionally **feed** them events.

## 1. Declare: `pd3ach_extension.lua`
Put this file in the root of your mod folder (`Mods/<YourMod>/pd3ach_extension.lua`). PD3Achievements finds it on
startup (and rescans ~every 10s for a minute, so load order doesn't matter). Alternatively drop a `.lua` file into
`Mods/PD3Achievements/extensions/`. Folders are listed without starting any process (UE4SS's
`IterateGameDirectories`); if that is unavailable, sibling mods are found through UE4SS's `mods.txt` (so list your
mod there) and files in `extensions/` through an `extensions/index.txt` with one file name per line. See [`examples/example_mod/pd3ach_extension.lua`](examples/example_mod/pd3ach_extension.lua).

```lua
return {
  modid = "mymod", name = "My Mod", api = 1,
  achievements = {
    { id = "boss_5", name = "Boss Slayer", description = "Defeat Foo 5 times.", goal = 5,
      event = "mymod.boss_killed", where = { boss = "foo" } },
  },
  setup = function(api) end,   -- optional code
}
```
- Fields are the same as core achievements (`goal`, `event`, `requires`, `mode`, `progressWhileLocked`, `hidden`,
  `category`, ...). Data-only mods can use `where = {key=value | key={a,b}}` and `amountFrom = "field"` instead of Lua functions.
- Ids are namespaced automatically: `mymod/boss_5`. In `requires`, plain ids resolve to your own first, then to
  core ids (`heists_1`); reference another mod with `othermod/id`.
- Rules: your events must be named `mymod.*`.
- Your achievements can listen to **core events** (`enemy.killed`, `heist.completed`, `achievement.completed`, ...) too.
- A broken extension (bad ids, cycles, errors) is rejected and rolled back with a log line; it never breaks the core.
  Progress for a mod that is uninstalled is kept in the save and returns when it is installed again.

## 2. Feed events (pick one)
**A. Inside the extension (simplest, robust).** `setup(api)` runs inside PD3Achievements' Lua state with full UE4SS API, so you
can `RegisterHook(...)` there and call `api.emit("mymod.boss_killed", { boss = "foo" })`.

**B. From your own mod's Lua state (UNVERIFIED shared-variable bridge).** Copy [`sdk/PD3AchClient.lua`](sdk/PD3AchClient.lua):
```lua
local Ach = require("PD3AchClient").new("mymod")
Ach.emit("mymod.boss_killed", { boss = "foo" })
```
Event names must start with your modid, payload values are numbers/booleans/strings. Uses UE4SS shared variables
(`SetSharedVariable`), whose exact behaviour in your UE4SS build still needs an in-game check; (A) does not depend on it.

## API available in `setup(api)`
`api.define(def)`, `api.emit(name, payload)`, `api.on(event, fn)`, `api.status(id)`, `api.progress(id)`, `api.log(msg)`,
`api.events()`, `api.hook(def)`.

**Which events exist and what they carry:** [wiki/events.md](wiki/events.md) (generated from `game/events.lua`), or
`api.events()` at runtime: `{ ["enemy.killed"] = { summary, when, status, fields = { {name, type, desc, verified}, ... } }, ... }`.
Which game functions fire where (signatures, argument samples, per-heist timelines): [wiki/](wiki/README.md).

**Hooking game functions yourself (e.g. story missions):** use `api.hook` instead of `RegisterHook`. It goes through
the same resolver as the core hooks: retried while heist classes load, and every call is recorded into
`collected.lua`, so your triggers show up in the wiki (signature, arguments, which heist, when in the mission).
```lua
setup = function(api)
  api.hook{ event = "story.vault_opened", candidates = {
    { path = "/Script/Starbreeze.SomeClass:Multicast_SomethingHappened", when = "post",
      extract = function(self, ...) return { door = "vault" } end },   -- return nil to drop the call
  } }
  api.on("story.vault_opened", function(p) api.log("vault opened") end)
  api.on("heist.completed", function(p) if p.heist == "cook_off" then --[[ next story step ]] end end)
end
```
The event must be named `<modid>.*`. Extract functions receive the unwrapped arguments (`self` first).
Everything here is covered by `tests/ext_test.lua`, with a fake engine; the in-game parts (directory scan via `io.popen`, shared variables) are not yet tested in Payday 3.
