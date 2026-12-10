-- 100 kills with each weapon. Event: enemy.killed{ weapon = <id below> }.
-- Weapon list: PAYDAY 3 wiki navbox "Player gear in PAYDAY 3" (Template:Navbox PD3 Weapons), fetched 2026-12-10.
-- The game's weapon CLASS (pawn.CurrentEquippable, e.g. BP_RangedWeapon_LMG_PFLK_C) is mapped to these ids in
-- game/hookdefs.lua WEAPON_BY_CLASS; new classes are logged in game as "unmapped weapon class".
-- ADD / REMOVE weapons by editing the table; everything else regenerates.
local KILLS_NEEDED = 100

local WEAPONS = {
    -- PRIMARY: Assault rifles
    { id = "car4",              name = "CAR-4" },
    { id = "northwest_b9",      name = "Northwest B-9" },
    { id = "vf7s",              name = "VF-7S" },
    { id = "ku59",              name = "KU-59" },
    { id = "pilum_mpar",        name = "Pilum MPAR" },
    { id = "adelig_rg5",        name = "Adelig RG5" },
    { id = "chanit_s3",         name = "Chanit S3" },
    { id = "skogskrigare_ag9",  name = "Skogskrigare AG-9" },
    -- PRIMARY: Dual
    { id = "dual_outlaw",       name = "Dual Outlaw" },
    { id = "dual_grimshot",     name = "Dual Grimshot" },
    -- PRIMARY: LMGs
    { id = "zokas17",           name = "Zokas-17" },
    { id = "blyspruta_mx63",    name = "Blyspruta MX63" },
    -- PRIMARY: Marksman rifles
    { id = "reinfeld900s",      name = "Reinfeld 900S" },
    { id = "spearfish1895",     name = "Spearfish 1895" },
    { id = "gila_lrr",          name = "Gila LRR" },
    { id = "sa_a144",           name = "SA A144" },
    { id = "fik22_tlr",         name = "FIK-22 TLR" },
    -- PRIMARY: Shotguns
    { id = "reinfeld880",       name = "Reinfeld 880" },
    { id = "mosconi12",         name = "Mosconi 12 Classic" },
    { id = "fsa12g",            name = "FSA-12G" },
    { id = "m7_pursuivant",     name = "M7 Pursuivant" },
    { id = "tas12",             name = "TAS-12" },
    -- PRIMARY: SMGs
    { id = "fik_pc9",           name = "FIK PC9" },
    { id = "ziv_commando",      name = "Ziv Commando" },
    { id = "sg_compact7",       name = "SG Compact-7" },
    { id = "atk7",              name = "ATK-7" },
    { id = "war45",             name = "WAR-45" },
    -- SECONDARY: Pistols
    { id = "signature40",       name = "Signature 40" },
    { id = "tribune32",         name = "Tribune 32" },
    { id = "signature403",      name = "Signature 403" },
    { id = "sp_model11",        name = "SP Model 11" },
    { id = "stryk7",            name = "Stryk 7" },
    { id = "garstini_viper",    name = "Garstini Viper .50AE" },
    { id = "jackknife_se5",     name = "Jackknife SE5" },
    { id = "picchio_duro5",     name = "Picchio Duro 5" },
    -- SECONDARY: Revolvers
    { id = "castigo44",         name = "J&M Castigo 44" },
    { id = "sforza_bison",      name = "Sforza Bison" },
    { id = "bullkick500",       name = "Bullkick 500" },
    -- SECONDARY: Shotguns / SMG
    { id = "justicar",          name = "Justicar" },
    { id = "locomotive12g",     name = "Locomotive 12G" },
    { id = "russell_jb9",       name = "Russell JB-9" },
    -- OVERKILL
    { id = "marcom_mamba",      name = "Marcom Mamba MGL" },
    { id = "karl_alfred_m606",  name = "Karl Alfred M606" },
    { id = "het5_red_fox",      name = "HET-5 Red Fox" },
    { id = "m135_arges",        name = "M135 Arges" },
    { id = "interceptor",       name = "Interceptor" },
    { id = "ove9050",           name = "OVE9050" },
    { id = "sociopath",         name = "Sociopath" },
}

local function define(R)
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

return setmetatable({ WEAPONS = WEAPONS }, { __call = function(_, R) return define(R) end })
