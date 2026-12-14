-- Heist achievements: every PAYDAY 3 heist (source: payday.fandom.com, Template:Navbox PD3 Heists, Dec 2026).
-- Events:
--   heist.completed{ heist, difficulty, stealth, solo, downs, duration, bags, civiliansAlive }
--     difficulty: "normal"|"hard"|"veryhard"|"overkill"   stealth: finished without the alarm
--     bags: bags secured in that run (local count)          duration: seconds
--   loot.secured{ heist, bag, value }   one per secured bag; bag = the game's bag type name (lower-cased match below)
-- Each heist gets its own menu page (category "Heist: <name>"): 4 difficulty clears, Ghost, Loud, Flawless,
-- Regular, and up to 4 heist-specific ones (from the wiki's achievements / challenges / loot list).
-- ADD NEW HEISTS HERE; the standard set and the "every heist" meta achievements regenerate automatically.
local Lib = require("achievements.lib")

local DIFFS = {
    { id = "normal",   name = "Normal",    rank = 1 },
    { id = "hard",     name = "Hard",      rank = 2 },
    { id = "veryhard", name = "Very Hard", rank = 3 },
    { id = "overkill", name = "Overkill",  rank = 4 },
}
local RANK = {}
for _, d in ipairs(DIFFS) do RANK[d.id] = d.rank end
local function atLeast(p, diff) return (RANK[p.difficulty] or 0) >= RANK[diff] end

-- Special achievement kinds:
--   bags:   secure `goal` bags whose type matches `match` (Lua patterns, any of them) on this heist, across runs
--   clear:  finish the heist once with `when(p)` true
--   haul:   secure at least `goal` bags in a single run (optional minimum difficulty `diff`)
--   fast:   finish within `secs` seconds (optional minimum difficulty `diff`)
-- Bag type names are UNVERIFIED guesses from the wiki's loot names: the mod logs every new bag type
-- ("loot bag type '...' on heist ...") so the patterns can be corrected.
local HEISTS = {
    -- Family Ties (Act 1)
    { id = "no_rest_for_the_wicked", name = "No Rest for the Wicked", maps = { "BranchBank", "BB", "BEBE", "lvl06" }, special = {
        { kind = "bags", id = "dyed", name = "Dye Hard", goal = 8, match = { "dye" }, desc = "Secure 8 dyed money bags." },
        { kind = "bags", id = "gold", name = "Gold Digger", goal = 10, match = { "gold" }, desc = "Secure 10 bags of gold." },
        { kind = "clear", id = "colors", name = "Color Me Surprised", desc = "Complete it in stealth on Very Hard or above.",
          when = function(p) return p.stealth and atLeast(p, "veryhard") end },
        { kind = "fast", id = "quick", name = "In and Out", secs = 600, desc = "Complete it in under 10 minutes." },
    } },
    { id = "dirty_ice", name = "Dirty Ice", maps = { "JewelryStore", "Jewelry", "lvl01" }, special = {
        { kind = "fast", id = "smash", name = "Smash and Grab", secs = 120, desc = "Complete it within 120 seconds." },
        { kind = "bags", id = "clean", name = "Cleanin' It Out", goal = 15, match = { "clean" }, desc = "Secure 15 bags of cleaned jewelry." },
        { kind = "bags", id = "stone", name = "Rock Collector", goal = 5, match = { "stone", "rare" }, desc = "Secure the rare stone 5 times." },
        { kind = "bags", id = "stone10", name = "Diamond Hands", goal = 10, match = { "stone", "rare" }, desc = "Secure the rare stone 10 times." },
        { kind = "bags", id = "stone100", name = "Forever Yours", goal = 100, match = { "stone", "rare" }, desc = "Secure the rare stone 100 times." },
    } },
    { id = "delivery_charge", name = "Delivery Charge", maps = { "Shiya", "lvl0015" }, special = {
        { kind = "bags", id = "proto", name = "Signed for Delivery", goal = 5, match = { "component", "proto" }, desc = "Secure 5 component prototypes." },
        { kind = "bags", id = "art", name = "Fragile Contents", goal = 10, match = { "art" }, desc = "Secure 10 bags of artwork." },
        { kind = "haul", id = "haul", name = "Overtime", goal = 12, diff = "hard", desc = "Secure 12 bags in one run on Hard or above." },
    } },
    { id = "cook_off", name = "Cook Off", maps = { "Villa", "CookOff", "rmk02" }, special = {
        { kind = "bags", id = "burnt", name = "Burnt Offerings", goal = 10, match = { "burn" }, desc = "Secure 10 bags of burnt meth." },
        { kind = "bags", id = "pure", name = "It Is Not Meth", goal = 19, match = { "pure" }, desc = "Secure 19 bags of pure meth." },
        { kind = "haul", id = "haul", name = "Batch Job", goal = 10, desc = "Secure 10 bags in one run." },
    } },
    { id = "diamond_district", name = "Diamond District", maps = { "DIDI" }, special = {
        { kind = "bags", id = "clean", name = "Shine Bright", goal = 20, match = { "clean" }, desc = "Secure 20 bags of clean jewelry." },
        { kind = "bags", id = "stone", name = "Hard Rock", goal = 5, match = { "stone", "rare" }, desc = "Secure 5 rare stones." },
        { kind = "haul", id = "haul", name = "Window Shopping", goal = 15, diff = "hard", desc = "Secure 15 bags in one run on Hard or above." },
    } },
    { id = "party_powder", name = "Party Powder", maps = { "bust" }, special = {
        { kind = "bags", id = "coke", name = "Party Favors", goal = 30, match = { "coke", "cocain" }, desc = "Secure 30 bags of cocaine." },
        { kind = "bags", id = "meth", name = "Mixed Batch", goal = 15, match = { "meth" }, desc = "Secure 15 bags of meth." },
        { kind = "haul", id = "haul", name = "Raid the Raid", goal = 15, diff = "veryhard", desc = "Secure 15 bags in one run on Very Hard or above." },
    } },
    { id = "shopping_spree", name = "Shopping Spree", maps = { "DEMA" }, special = {
        { kind = "bags", id = "pietro", name = "Special Delivery", goal = 1, match = { "pietro", "palatucci" }, desc = "Secure Pietro Palatucci." },
        { kind = "bags", id = "rifles", name = "Arms Dealer", goal = 20, match = { "rifle", "weapon", "gun" }, desc = "Secure 20 bags of rifles." },
        { kind = "bags", id = "meth", name = "Retail Therapy", goal = 20, match = { "meth" }, desc = "Secure 20 bags of pure meth." },
    } },
    -- Reckoning (Act 2)
    { id = "rock_the_cradle", name = "Rock the Cradle", maps = { "Nightclub", "lvl03" }, special = {
        { kind = "bags", id = "crypto", name = "Cold Wallet", goal = 5, match = { "crypto", "wallet" }, desc = "Secure the crypto wallet 5 times." },
        { kind = "bags", id = "coke", name = "Snow Day", goal = 20, match = { "coke", "cocain" }, desc = "Secure 20 bags of cocaine." },
        -- bag types seen 2026-12-14: DA_PaintingBagType_LowValue, DA_CageBag
        { kind = "bags", id = "paint", name = "Art of the Deal", goal = 10, match = { "painting" }, desc = "Secure 10 paintings." },
        { kind = "bags", id = "cage", name = "Caged", goal = 10, match = { "cage" }, desc = "Secure 10 cage bags." },
        { kind = "clear", id = "afterparty", name = "Afterparty", desc = "Complete it loud on Very Hard or above.",
          when = function(p) return not p.stealth and atLeast(p, "veryhard") end },
    } },
    { id = "boys_in_blue", name = "Boys in Blue", maps = { "Fort" }, special = {
        { kind = "bags", id = "gold", name = "Seized Assets", goal = 10, match = { "gold" }, desc = "Secure 10 bags of gold." },
        { kind = "bags", id = "rare", name = "Evidence Locker", goal = 10, match = { "rare", "element" }, desc = "Secure 10 bags of rare elements." },
        { kind = "haul", id = "haul", name = "Clean Sweep", goal = 10, diff = "hard", desc = "Secure 10 bags in one run on Hard or above." },
    } },
    { id = "houston_breakout", name = "Houston Breakout", maps = { "Courthouse", "Chus" }, special = {
        { kind = "bags", id = "evidence", name = "Paper Trail", goal = 20, match = { "evidence" }, desc = "Secure 20 bags of evidence." },
        { kind = "bags", id = "server", name = "Hung Jury", goal = 10, match = { "server" }, desc = "Secure 10 servers." },
        { kind = "clear", id = "justice", name = "Scales of Justice", desc = "Complete it on Overkill.",
          when = function(p) return atLeast(p, "overkill") end },
    } },
    { id = "road_rage", name = "Road Rage", maps = { "ArmoredTransport", "Transport", "lvl05" }, special = {
        -- bag type seen 2026-12-14: DA_RareMinerals
        { kind = "bags", id = "rare", name = "Rare Earth", goal = 20, match = { "rare", "element", "mineral" }, desc = "Secure 20 bags of rare minerals." },
        { kind = "bags", id = "rare100", name = "Strip Mine", goal = 100, match = { "rare", "element", "mineral" }, desc = "Secure 100 bags of rare minerals." },
        { kind = "clear", id = "crowd", name = "Crowd Control", desc = "Complete it on Hard or above with every civilian alive.",
          when = function(p) return atLeast(p, "hard") and p.civiliansAlive == true end },
        { kind = "clear", id = "traffic", name = "Traffic Control", desc = "Complete it on Overkill without going down.",
          when = function(p) return atLeast(p, "overkill") and (p.downs or 0) == 0 end },
    } },
    { id = "first_world_bank", name = "First World Bank", maps = { "ONE" }, special = {
        { kind = "bags", id = "money", name = "Cash Out", goal = 40, match = { "money", "cash" }, desc = "Secure 40 money bags." },
        { kind = "haul", id = "haul", name = "Vault Cleaner", goal = 15, diff = "hard", desc = "Secure 15 bags in one run on Hard or above." },
        { kind = "clear", id = "ghost_ok", name = "Private Banking", desc = "Complete it in stealth on Overkill.",
          when = function(p) return p.stealth and atLeast(p, "overkill") end },
    } },
    { id = "touch_the_sky", name = "Touch the Sky", maps = { "Penthouse" }, special = {
        { kind = "clear", id = "specops", name = "Spec Ops", desc = "Complete it in stealth on Overkill.",
          when = function(p) return p.stealth and atLeast(p, "overkill") end },
        { kind = "bags", id = "ssd", name = "Hard Drive", goal = 5, match = { "ssd" }, desc = "Secure Mason's SSD 5 times." },
        -- UNVERIFIED: Mason's character class is guessed to contain "mason" (DEBUG / wiki: character classes)
        { kind = "kill", id = "mason", name = "Hostile Takeover", match = { "mason" }, desc = "Kill Mason." },
        { kind = "haul", id = "haul", name = "Penthouse Haul", goal = 19, diff = "hard", desc = "Secure 19 bags in one run on Hard or above." },
    } },
    { id = "under_the_surphaze", name = "Under the Surphaze", maps = { "ArtGallery" }, special = {
        { kind = "bags", id = "art", name = "Art Critic", goal = 50, match = { "paint", "art" }, desc = "Secure 50 paintings." },
        { kind = "clear", id = "connoisseur", name = "True Connoisseur", desc = "Complete it in stealth on Very Hard or above.",
          when = function(p) return p.stealth and atLeast(p, "veryhard") end },
        { kind = "haul", id = "haul", name = "Full Exhibition", goal = 21, diff = "veryhard", desc = "Secure 21 bags in one run on Very Hard or above." },
    } },
    -- SINS of the Future (Act 3)
    { id = "99_boxes", name = "99 Boxes", maps = { "CargoDocks" }, special = {
        { kind = "bags", id = "proto", name = "Tech Mogul", goal = 10, match = { "proto", "tech", "device" }, desc = "Secure 10 hi-tech prototypes." },
        { kind = "haul", id = "haul", name = "No Stone Unturned", goal = 8, diff = "hard", desc = "Secure 8 bags in one run on Hard or above." },
    } },
    { id = "gold_and_sharke", name = "Gold & Sharke", maps = { "FirstPlayable" }, special = {
        { kind = "fast", id = "loan", name = "Loan Sharke", secs = 660, diff = "overkill", desc = "Complete it on Overkill in under 11 minutes." },
        { kind = "clear", id = "hardway", name = "The Hard Way", desc = "Complete it in stealth on Hard or above.",
          when = function(p) return p.stealth and atLeast(p, "hard") end },
        { kind = "bags", id = "money", name = "Closing the Account", goal = 30, match = { "money", "cash" }, desc = "Secure 30 money bags." },
    } },
    { id = "turbid_station", name = "Turbid Station", maps = { "Murk", "Station", "MurkyStation", "rmk01" }, special = {
        -- bag types seen 2026-12-14: DA_SatellitePrototype_Omega, DA_SatellitePart_LowValue
        { kind = "bags", id = "satellite", name = "Space Program", goal = 10, match = { "satelliteproto" }, desc = "Secure 10 satellite prototypes." },
        { kind = "bags", id = "parts", name = "Spare Parts", goal = 25, match = { "satellitepart" }, desc = "Secure 25 bags of satellite parts." },
        { kind = "bags", id = "solar", name = "Solar Powered", goal = 10, match = { "solar" }, desc = "Secure 10 solar panels." },
        { kind = "bags", id = "orbit", name = "Stable Orbit", goal = 10, match = { "orbit", "stabil" }, desc = "Secure 10 orbit stabilizers." },
    } },
    { id = "syntax_error", name = "Syntax Error", maps = { "DataCenter" }, special = {
        { kind = "bags", id = "core", name = "Pull the Plug", goal = 5, match = { "core" }, desc = "Secure the AI core 5 times." },
        { kind = "bags", id = "data", name = "Data Hoarder", goal = 10, match = { "drone", "data" }, desc = "Secure 10 bags of drone data." },
        { kind = "clear", id = "silent", name = "Blue Screen", desc = "Complete it in stealth on Very Hard or above.",
          when = function(p) return p.stealth and atLeast(p, "veryhard") end },
    } },
    { id = "fear_and_greed", name = "Fear & Greed", maps = { "Stonk" }, special = {
        { kind = "clear", id = "insider", name = "Insider Trading", desc = "Complete it in stealth on Very Hard or above.",
          when = function(p) return p.stealth and atLeast(p, "veryhard") end },
        { kind = "clear", id = "crash", name = "Market Crash", desc = "Complete it loud on Overkill.",
          when = function(p) return not p.stealth and atLeast(p, "overkill") end },
    } },
    -- Side Hustles
    { id = "feeding_frenzy", name = "Feeding Frenzy", maps = { "SharkeNight" }, special = {
        { kind = "bags", id = "money", name = "Shark Bait", goal = 20, match = { "money", "cash" }, desc = "Secure 20 money bags." },
        { kind = "clear", id = "frenzy", name = "Blood in the Water", desc = "Complete it on Overkill without going down.",
          when = function(p) return atLeast(p, "overkill") and (p.downs or 0) == 0 end },
    } },
    -- Smash & Grab
    { id = "bank_withdrawal", name = "Bank Withdrawal", maps = { "SnGBB" }, special = {
        { kind = "fast", id = "quick", name = "Express Withdrawal", secs = 300, desc = "Complete it in under 5 minutes." },
        { kind = "haul", id = "haul", name = "Overdraft", goal = 12, desc = "Secure 12 bags in one run." },
    } },
    { id = "search_and_seizure", name = "Search and Seizure", maps = { "SnGFO" }, special = {
        { kind = "fast", id = "quick", name = "Impound Express", secs = 300, desc = "Complete it in under 5 minutes." },
        { kind = "haul", id = "haul", name = "Contraband", goal = 16, desc = "Secure 16 bags in one run." },
    } },
}

-- Map folder (from the game state's path, ".../Maps/<folder>/...") -> heist id. Case- and punctuation-insensitive.
local BY_MAP = {}
local function norm(s) return (tostring(s):lower():gsub("[^%w]", "")) end
for _, h in ipairs(HEISTS) do for _, m in ipairs(h.maps or {}) do BY_MAP[norm(m)] = h.id end end

local function is(heist, extra)
    return function(p) return p.heist == heist and (not extra or extra(p)) end
end
-- "Without X" achievements need the whole mission: p.partial = the mod started mid-heist (UE4SS restart), so downs,
-- kills and the alarm before that are unknown (verified 2026-12-14: a hot reload gave a fake Flawless + Pacifist).
local function whole(f) return function(p) return not p.partial and f(p) end end
local function bagMatches(bag, patterns)
    bag = tostring(bag or ""):lower()
    for _, pat in ipairs(patterns) do if bag:find(pat) then return true end end
    return false
end

local module = setmetatable({ HEISTS = HEISTS, DIFFS = DIFFS }, { __call = function(_, R)
    -- Career (totals) and Master (meta): first two pages of the HEISTS tab
    Lib.ladder(R, { prefix = "heists", unit = "heists", category = "Heist Career", event = "heist.completed", title = "Pro",
        thresholds = { 1, 5, 10, 25, 50, 100, 250 },
        names = { "First Job", "Getting the Hang of It", "Seasoned Crook", "Career Criminal", "Crime Boss", "Legend of the Underworld", "Heist Machine" },
        describe = function(g) return "Complete " .. Lib.fmt(g) .. (g == 1 and " heist." or " heists.") end })
    Lib.ladder(R, { prefix = "stealth_total", unit = "heists", category = "Heist Career", event = "heist.completed", title = "Ghost",
        thresholds = { 1, 5, 10, 25, 50 },
        names = { "Quiet Entrance", "Shadow", "Ghost", "Phantom", "Unseen" },
        filter = whole(function(p) return p.stealth == true end),
        describe = function(g) return "Complete " .. g .. " heists without raising the alarm." end })
    Lib.ladder(R, { prefix = "loud_total", unit = "heists", category = "Heist Master", event = "heist.completed", title = "Loud",
        thresholds = { 1, 5, 10, 25, 50 },
        names = { "Door Kicker", "Noise Complaint", "Guns Blazing", "Shock and Awe", "Wrecking Crew" },
        filter = function(p) return p.stealth == false end,
        describe = function(g) return "Complete " .. g .. " heists loud." end })

    for _, h in ipairs(HEISTS) do
        local cat = "Heist: " .. h.name
        for _, d in ipairs(DIFFS) do
            R.define{ id = "clear_" .. h.id .. "_" .. d.id, category = cat, event = "heist.completed", goal = 1,
                name = d.name, description = "Complete " .. h.name .. " on " .. d.name .. " or above.",
                filter = is(h.id, function(p) return atLeast(p, d.id) end) }
        end
        R.define{ id = "stealth_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = "Ghost", description = "Complete " .. h.name .. " without raising the alarm.",
            filter = is(h.id, whole(function(p) return p.stealth == true end)) }
        R.define{ id = "loud_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = "Going Loud", description = "Complete " .. h.name .. " loud.",
            filter = is(h.id, function(p) return p.stealth == false end) }
        R.define{ id = "flawless_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = "Flawless", description = "Complete " .. h.name .. " without going down.",
            filter = is(h.id, whole(function(p) return (p.downs or 0) == 0 end)) }
        R.define{ id = "regular_" .. h.id, category = cat, event = "heist.completed", goal = 10, unit = "runs",
            name = "Regular", description = "Complete " .. h.name .. " 10 times.", filter = is(h.id) }
        R.define{ id = "veteran_" .. h.id, category = cat, event = "heist.completed", goal = 100, unit = "runs",
            name = "Veteran", description = "Complete " .. h.name .. " 100 times.", filter = is(h.id),
            requires = { "regular_" .. h.id }, progressWhileLocked = true }
        R.define{ id = "resident_" .. h.id, category = cat, event = "heist.completed", goal = 500, unit = "runs",
            name = "Resident", description = "Complete " .. h.name .. " 500 times.", filter = is(h.id),
            requires = { "veteran_" .. h.id }, progressWhileLocked = true }
        R.define{ id = "pacifist_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = "Pacifist", description = "Complete " .. h.name .. " without killing anyone.",
            filter = is(h.id, whole(function(p) return p.kills == 0 and p.civKills == 0 end)) }
        R.define{ id = "nocivs_" .. h.id, category = cat, event = "heist.completed", goal = 1,
            name = "No Casualties", description = "Complete " .. h.name .. " without killing a civilian.",
            filter = is(h.id, whole(function(p) return p.civKills == 0 and p.civiliansAlive ~= false end)) }
        -- skill points cannot be read yet (heist.completed skillPoints = nil): these wait for a hook
        for _, x in ipairs({ 40, 30, 20, 10, 0 }) do
            R.define{ id = "skills" .. x .. "_" .. h.id, category = cat, event = "heist.completed", goal = 1,
                name = x == 0 and "No Skills" or ("Max " .. x .. " Skill Points"),
                description = "Complete " .. h.name .. " on Overkill with " .. (x == 0 and "no skill points." or ("at most " .. x .. " skill points.")),
                filter = is(h.id, function(p) return atLeast(p, "overkill") and type(p.skillPoints) == "number" and p.skillPoints <= x end) }
        end
        for _, s in ipairs(h.special or {}) do
            local id = "special_" .. h.id .. "_" .. s.id
            if s.kind == "bags" then
                R.define{ id = id, category = cat, event = "loot.secured", goal = s.goal, unit = "bags", name = s.name, description = s.desc,
                    amount = function() return 1 end,
                    filter = function(p) return p.heist == h.id and bagMatches(p.bag, s.match) end }
            elseif s.kind == "kill" then
                R.define{ id = id, category = cat, event = "enemy.killed", goal = s.goal or 1, name = s.name, description = s.desc,
                    filter = function(p) return p.heist == h.id and bagMatches(p.enemyType, s.match) end }
            elseif s.kind == "haul" then
                R.define{ id = id, category = cat, event = "heist.completed", goal = 1, name = s.name, description = s.desc,
                    filter = is(h.id, function(p) return (p.bags or 0) >= s.goal and (not s.diff or atLeast(p, s.diff)) end) }
            elseif s.kind == "fast" then
                R.define{ id = id, category = cat, event = "heist.completed", goal = 1, name = s.name, description = s.desc,
                    filter = is(h.id, function(p) return (p.duration or 1e9) > 0 and (p.duration or 1e9) <= s.secs
                        and (not s.diff or atLeast(p, s.diff)) end) }
            else -- clear
                R.define{ id = id, category = cat, event = "heist.completed", goal = 1, name = s.name, description = s.desc,
                    filter = is(h.id, whole(s.when)) }
            end
        end
    end

    -- Meta: clear every heist on a difficulty (counts distinct per-heist clears)
    local all = {}
    for _, d in ipairs(DIFFS) do
        local set = {}
        for _, h in ipairs(HEISTS) do
            set["clear_" .. h.id .. "_" .. d.id] = true
            all["clear_" .. h.id .. "_" .. d.id] = true
        end
        R.define{ id = "all_" .. d.id, category = "Heist Master", event = "achievement.completed", goal = #HEISTS, unit = "heists",
            name = "Master of " .. d.name, description = "Complete every heist on " .. d.name .. ".",
            filter = function(p) return set[p.id] end }
    end
    R.define{ id = "all_everything", category = "Heist Master", event = "achievement.completed", goal = #HEISTS * #DIFFS,
        name = "Grand Slam", description = "Complete every heist on every difficulty.",
        filter = function(p) return all[p.id] end }
    local ghosts = {}
    for _, h in ipairs(HEISTS) do ghosts["stealth_" .. h.id] = true end
    R.define{ id = "all_ghost", category = "Heist Master", event = "achievement.completed", goal = #HEISTS,
        name = "Not a Sound", description = "Earn the Ghost achievement on every heist.",
        filter = function(p) return ghosts[p.id] end }
end })

-- Map folder -> heist id (used by game/hookdefs.lua); nil if unknown.
function module.heistForMap(folder) return folder and BY_MAP[norm(folder)] or nil end

return module
