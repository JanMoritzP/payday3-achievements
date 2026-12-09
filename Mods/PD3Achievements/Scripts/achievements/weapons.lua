-- 100 kills with each weapon. Event: enemy.killed{ weapon = <id below> }.
-- The hook's extract() must map the game's weapon object to one of these ids (done in phase 2).
-- ADD / REMOVE weapons by editing the table; everything else regenerates.
-- "core" = named by most sources; "check" = only some sources list it, verify in game / delete if not real.
local KILLS_NEEDED = 100

local WEAPONS = {
    -- Assault / marksman rifles
    { id = "car4",            name = "CAR-4" },
    { id = "ku59",            name = "KU-59" },
    { id = "vf7s",            name = "VF-7S" },
    { id = "northwest_b9",    name = "Northwest B-9" },
    { id = "sa_a144",         name = "SA-A144" },
    { id = "chanit_s3",       name = "Chanit S3" },          -- check
    { id = "adeling_rg5",     name = "Adeling RG-5" },       -- check
    { id = "queens_revenge",  name = "Queen's Revenge" },    -- check
    { id = "fik22_tlr",       name = "FIK-22 TLR" },         -- check
    -- SMGs
    { id = "fik_pc9",         name = "FIK PC9" },
    { id = "sg_compact7",     name = "SG Compact-7" },
    { id = "ziv_commando",    name = "ZIV Commando" },
    { id = "atk7",            name = "ATK-7" },              -- check
    { id = "war45",           name = "WAR-45" },             -- check
    { id = "tribune32",       name = "Tribune 32" },         -- check
    -- LMG
    { id = "blyspruta_mx63",  name = "Blyspruta MX63" },     -- check
    -- Shotguns
    { id = "mosconi12",       name = "Mosconi 12 Classic" },
    { id = "reinfeld880",     name = "Reinfeld 880" },
    { id = "tas12",           name = "TAS-12" },             -- check
    { id = "fsa12",           name = "FSA-12" },             -- check
    { id = "m7_pursuivant",   name = "M7 Pursuivant" },      -- check
    -- Snipers
    { id = "reinfeld900s",    name = "Reinfeld 900S" },
    -- Pistols & revolvers
    { id = "signature40",     name = "Signature 40" },
    { id = "signature403",    name = "Signature 403" },
    { id = "stryk7",          name = "Stryk 7" },
    { id = "sp_model11",      name = "SP Model 11" },
    { id = "castigo44",       name = "J&M Castigo 44" },
    { id = "sforza_bison",    name = "Sforza Bison" },
    { id = "picchio_duro5",   name = "Picchio Duro 5" },     -- check
    { id = "jackknife_se5",   name = "Jackknife SE5" },      -- check
    { id = "garstini_viper",  name = "Garstini Viper" },     -- check
    { id = "bullkick500",     name = "Bullkick 500" },       -- check
    -- Overkill
    { id = "het5_red_fox",    name = "HET-5 Red Fox" },
    { id = "marcom_mamba",    name = "Marcom Mamba MGL" },
    { id = "minigun",         name = "Minigun" },            -- check
}

return function(R)
    local ids = {}
    for _, w in ipairs(WEAPONS) do
        local id = "weapon_" .. w.id
        ids[id] = true
        R.define{ id = id, category = "Weapons", event = "enemy.killed", goal = KILLS_NEEDED, unit = "kills",
            name = w.name .. " Specialist", description = "Kill " .. KILLS_NEEDED .. " enemies with the " .. w.name .. ".",
            filter = function(p) return p.weapon == w.id end }
    end
    R.define{ id = "weapon_all", category = "Weapons", event = "achievement.completed", goal = #WEAPONS,
        name = "Arsenal", description = "Earn every weapon specialist achievement.",
        filter = function(p) return ids[p.id] end }
end
