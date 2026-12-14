-- 100 kills with each weapon. Event: enemy.killed{ weapon = <id below> }.
-- Weapon list: PAYDAY 3 wiki navbox "Player gear in PAYDAY 3" (Template:Navbox PD3 Weapons), fetched 2026-12-10.
-- The game's weapon CLASS (pawn.CurrentEquippable, e.g. BP_RangedWeapon_LMG_PFLK_C) is mapped to these ids in
-- game/hookdefs.lua WEAPON_BY_CLASS; new classes are logged in game as "unmapped weapon class".
-- ADD / REMOVE weapons by editing the table; everything else regenerates.
local KILLS_NEEDED = 100

-- cat: weapon type, used by "kills with <type>" ladders and the run modifiers (Only Pistol, ...).
-- Types: ar, smg, shotgun, lmg, marksman, pistol, revolver, dual, special, overkill.
-- Game classes: game/hookdefs.lua WEAPON_BY_CLASS (all player weapon classes of the 2026-12-14 class list are mapped).
local WEAPONS = {
    -- PRIMARY: Assault rifles
    { id = "car4",              name = "CAR-4", cat = "ar" },
    { id = "northwest_b9",      name = "Northwest B-9", cat = "ar" },
    { id = "vf7s",              name = "VF-7S", cat = "ar" },
    { id = "ku59",              name = "KU-59", cat = "ar" },
    { id = "pilum_mpar",        name = "Pilum MPAR", cat = "ar" },
    { id = "adelig_rg5",        name = "Adelig RG5", cat = "ar" },
    { id = "chanit_s3",         name = "Chanit S3", cat = "ar" },
    { id = "skogskrigare_ag9",  name = "Skogskrigare AG-9", cat = "ar" },
    -- PRIMARY: Dual
    { id = "dual_outlaw",       name = "Dual Outlaw", cat = "dual" },
    { id = "dual_grimshot",     name = "Dual Grimshot", cat = "dual" },
    -- PRIMARY: LMGs
    { id = "zokas17",           name = "Zokas-17", cat = "lmg" },
    { id = "blyspruta_mx63",    name = "Blyspruta MX63", cat = "lmg" },
    -- PRIMARY: Marksman rifles
    { id = "reinfeld900s",      name = "Reinfeld 900S", cat = "marksman" },
    { id = "spearfish1895",     name = "Spearfish 1895", cat = "marksman" },
    { id = "gila_lrr",          name = "Gila LRR", cat = "marksman" },
    { id = "sa_a144",           name = "SA A144", cat = "marksman" },
    { id = "fik22_tlr",         name = "FIK-22 TLR", cat = "marksman" },
    -- PRIMARY: Shotguns
    { id = "reinfeld880",       name = "Reinfeld 880", cat = "shotgun" },
    { id = "mosconi12",         name = "Mosconi 12 Classic", cat = "shotgun" },
    { id = "fsa12g",            name = "FSA-12G", cat = "shotgun" },
    { id = "m7_pursuivant",     name = "M7 Pursuivant", cat = "shotgun" },
    { id = "tas12",             name = "TAS-12", cat = "shotgun" },
    -- PRIMARY: SMGs
    { id = "fik_pc9",           name = "FIK PC9", cat = "smg" },
    { id = "ziv_commando",      name = "Ziv Commando", cat = "smg" },
    { id = "sg_compact7",       name = "SG Compact-7", cat = "smg" },
    { id = "atk7",              name = "ATK-7", cat = "smg" },
    { id = "war45",             name = "WAR-45", cat = "smg" },
    -- SECONDARY: Pistols
    { id = "signature40",       name = "Signature 40", cat = "pistol" },
    { id = "tribune32",         name = "Tribune 32", cat = "pistol" },
    { id = "signature403",      name = "Signature 403", cat = "pistol" },
    { id = "sp_model11",        name = "SP Model 11", cat = "pistol" },
    { id = "stryk7",            name = "Stryk 7", cat = "pistol" },
    { id = "garstini_viper",    name = "Garstini Viper .50AE", cat = "pistol" },
    { id = "jackknife_se5",     name = "Jackknife SE5", cat = "pistol" },
    { id = "picchio_duro5",     name = "Picchio Duro 5", cat = "pistol" },
    -- class BP_RangedWeapon_Pistol_Yates (2026-12-14 class list); not on the wiki list: rename in tools/text_editor.html
    { id = "yates",             name = "Yates", cat = "pistol" },
    -- SECONDARY: Revolvers
    { id = "castigo44",         name = "J&M Castigo 44", cat = "revolver" },
    { id = "sforza_bison",      name = "Sforza Bison", cat = "revolver" },
    { id = "bullkick500",       name = "Bullkick 500", cat = "revolver" },
    -- SECONDARY: Shotguns (Justicar, Locomotive) / SMG (Russell JB-9)
    { id = "justicar",          name = "Justicar", cat = "shotgun" },
    { id = "locomotive12g",     name = "Locomotive 12G", cat = "shotgun" },
    { id = "russell_jb9",       name = "Russell JB-9", cat = "smg" },
    -- SPECIAL: class BP_RangedWeapon_Special_Bessy (DLC "DEMA" = Shopping Spree); not on the wiki list
    { id = "bessy",             name = "Bessy", cat = "special" },
    -- OVERKILL
    { id = "marcom_mamba",      name = "Marcom Mamba MGL", cat = "overkill" },
    { id = "karl_alfred_m606",  name = "Karl Alfred M606", cat = "overkill" },
    { id = "het5_red_fox",      name = "HET-5 Red Fox", cat = "overkill" },
    { id = "m135_arges",        name = "M135 Arges", cat = "overkill" },
    { id = "interceptor",       name = "Interceptor", cat = "overkill" },
    { id = "ove9050",           name = "OVE9050", cat = "overkill" },
    { id = "sociopath",         name = "Sociopath", cat = "overkill" },
    -- melee Overkill weapon: class BP_MeleeWeapon_OVK_ThePunch (2026-12-14 class list)
    { id = "the_punch",         name = "The Punch", cat = "overkill" },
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

local CAT = {}
for _, w in ipairs(WEAPONS) do CAT[w.id] = w.cat end

return setmetatable({ WEAPONS = WEAPONS, CAT = CAT }, { __call = function(_, R) return define(R) end })
