# Lookups

Raw game names mapped to the ids the mod uses. Fix wrong ones in `game/hookdefs.lua` / `achievements/*.lua`.

## Difficulty index

| Index | Read as | Seen on |
|---|---|---|
| 2 | veryhard | Road Rage |

## Weapons

Every player weapon class (2026-12-14 class list) and its weapon. **seen** = used in a recorded heist, *guess* = mapped by elimination, not confirmed yet.

| Class | Weapon | Type | Overkill | Status |
|---|---|---|---|---|
| `AssaultRifle_CAR4` | CAR-4 (`car4`) | ar |  | **seen** |
| `AssaultRifle_CHS3` | Chanit S3 (`chanit_s3`) | ar |  | mapped |
| `AssaultRifle_Julius` | Skogskrigare AG-9 (`skogskrigare_ag9`) | ar |  | *guess* |
| `AssaultRifle_KU59` | KU-59 (`ku59`) | ar |  | **seen** |
| `AssaultRifle_NWB9` | Northwest B-9 (`northwest_b9`) | ar |  | **seen** |
| `AssaultRifle_Pilum` | Pilum MPAR (`pilum_mpar`) | ar |  | mapped |
| `AssaultRifle_RG5` | Adelig RG5 (`adelig_rg5`) | ar |  | mapped |
| `AssaultRifle_VF7S` | VF-7S (`vf7s`) | ar |  | mapped |
| `Dual_Grimshot` | Dual Grimshot (`dual_grimshot`) | dual |  | mapped |
| `Dual_Outlaw` | Dual Outlaw (`dual_outlaw`) | dual |  | mapped |
| `LMG_MX63` | Blyspruta MX63 (`blyspruta_mx63`) | lmg |  | mapped |
| `LMG_PFLK` | Zokas-17 (`zokas17`) | lmg |  | mapped |
| `Marksman_A114` | SA A144 (`sa_a144`) | marksman |  | mapped |
| `Marksman_FIK22` | FIK-22 TLR (`fik22_tlr`) | marksman |  | mapped |
| `Marksman_Osiris` | Gila LRR (`gila_lrr`) | marksman |  | *guess* |
| `Marksman_R900S` | Reinfeld 900S (`reinfeld900s`) | marksman |  | mapped |
| `Marksman_Spearfish` | Spearfish 1895 (`spearfish1895`) | marksman |  | mapped |
| `OVK_ARGES` | M135 Arges (`m135_arges`) | overkill | yes | **seen** |
| `OVK_HET5` | HET-5 Red Fox (`het5_red_fox`) | overkill | yes | **seen** |
| `OVK_M606` | Karl Alfred M606 (`karl_alfred_m606`) | overkill | yes | mapped |
| `OVK_Mamba` | Marcom Mamba MGL (`marcom_mamba`) | overkill | yes | mapped |
| `OVK_Saw` | OVE9050 (`ove9050`) | overkill | yes | *guess* |
| `OVK_ThePunch` | The Punch (`the_punch`) | overkill | yes | mapped |
| `Pistol_GarstiniViper` | Garstini Viper .50AE (`garstini_viper`) | pistol |  | mapped |
| `Pistol_PD5` | Picchio Duro 5 (`picchio_duro5`) | pistol |  | mapped |
| `Pistol_S40` | Signature 40 (`signature40`) | pistol |  | **seen** |
| `Pistol_S403` | Signature 403 (`signature403`) | pistol |  | **seen** |
| `Pistol_SE5` | Jackknife SE5 (`jackknife_se5`) | pistol |  | mapped |
| `Pistol_SPM11` | SP Model 11 (`sp_model11`) | pistol |  | mapped |
| `Pistol_Stryk7` | Stryk 7 (`stryk7`) | pistol |  | **seen** |
| `Pistol_T32` | Tribune 32 (`tribune32`) | pistol |  | mapped |
| `Pistol_Yates` | Yates (`yates`) | pistol |  | mapped |
| `Revolver_Bison` | Sforza Bison (`sforza_bison`) | revolver |  | mapped |
| `Revolver_Bullkick500` | Bullkick 500 (`bullkick500`) | revolver |  | mapped |
| `Revolver_Castigo44` | J&M Castigo 44 (`castigo44`) | revolver |  | mapped |
| `Revolver_Justicar` | Justicar (`justicar`) | shotgun |  | **seen** |
| `SMG_ATK7` | ATK-7 (`atk7`) | smg |  | mapped |
| `SMG_Commando` | Ziv Commando (`ziv_commando`) | smg |  | mapped |
| `SMG_Compact7` | SG Compact-7 (`sg_compact7`) | smg |  | mapped |
| `SMG_PC9` | FIK PC9 (`fik_pc9`) | smg |  | mapped |
| `SMG_WAR45` | WAR-45 (`war45`) | smg |  | mapped |
| `Shotgun_FSA12` | FSA-12G (`fsa12g`) | shotgun |  | mapped |
| `Shotgun_M7P` | M7 Pursuivant (`m7_pursuivant`) | shotgun |  | **seen** |
| `Shotgun_Mosconi12C` | Mosconi 12 Classic (`mosconi12`) | shotgun |  | mapped |
| `Shotgun_Pocket` | Locomotive 12G (`locomotive12g`) | shotgun |  | *guess* |
| `Shotgun_R880` | Reinfeld 880 (`reinfeld880`) | shotgun |  | mapped |
| `Shotgun_TAS12` | TAS-12 (`tas12`) | shotgun |  | mapped |
| `Special_Bessy` | Bessy (`bessy`) | special |  | mapped |

No game class known yet: Russell JB-9, Interceptor, Sociopath.

## Throwables

| Class (DamageCauser) | Id | Status |
|---|---|---|
| `PlayerGrenadeProjectile` | `marcom_mamba` | mapped |
| `PlayerGrenadeProjectileCluster` | `marcom_mamba` | mapped |
| `ShockGrenade` | `shock_grenade` | mapped |
| `ThrowableKnife` | `throwing_knife` | mapped |
| `Throwable_FlashBang_Cluster` | `flashbang` | mapped |
| `Throwable_Flashbang` | `flashbang` | mapped |
| `Throwable_FragGrenade` | `frag_grenade` | mapped |
| `Throwable_FragGrenade_Cluster` | `frag_grenade` | mapped |
| `Throwable_SmokeGrenade` | `smoke_grenade` | mapped |
| `Throwable_SpringGrenade` | `studsgranat_s18` | *guess* |

## Game stat codes (stat.incremented)

| Code | Seen on | Count |
|---|---|---|
| `zip-tie`, `mask-on`, `ammo-pickup`, `place-ecm`, `slide-distance` | (from catalogue samples of SBZPlayerState:Client_IncrementStat) | |

## Interactions

| Class | Kind | Seen on | Count |
|---|---|---|---|
| `SBZAICharacterInteractableComponent` | other | Road Rage | 18 |
| `SBZConsumableInteractableComponent` | other | Rock the Cradle | 4 |
| `SBZInteractableComponent` | other | Road Rage | 90 |
| `SBZInteractableDoorComponent` | lockpick | Rock the Cradle | 17 |
| `SBZPlayerInteractableComponent` | other | Road Rage | 3 |

## Loot bag types

| Bag type | Heist | Count |
|---|---|---|
| `?` | Road Rage | 8 |
| `?` | Rock the Cradle | 31 |

## Characters that died

| Class | Kind | Type | Seen on | Count |
|---|---|---|---|---|
| `CH_ArmedCop_C` | enemy | cop | Rock the Cradle | 4 |
| `CH_Civilian_Employee_Male_01_C` | civilian | civilian | Road Rage | 1 |
| `CH_Cloaker_C` | enemy | cloaker | Road Rage | 23 |
| `CH_Dozer_C` | enemy | dozer | Road Rage | 8 |
| `CH_Grenadier_C` | enemy | grenadier | Road Rage | 24 |
| `CH_SWAT_AR_C` | enemy | swat | Road Rage | 41 |
| `CH_SWAT_AR_HEAVY_C` | enemy | heavy | Road Rage | 244 |
| `CH_SWAT_SHIELD_C` | enemy | shield | Road Rage | 113 |
| `CH_SWAT_SMG_C` | enemy | swat | Road Rage | 29 |
| `CH_SWAT_SMG_HEAVY_C` | enemy | heavy | Road Rage | 132 |
| `CH_SWAT_Shotgun_C` | enemy | swat | Road Rage | 30 |
| `CH_SWAT_Shotgun_HEAVY_C` | enemy | heavy | Road Rage | 135 |
| `CH_SecurityGuard_C` | enemy | guard | Rock the Cradle | 13 |
| `CH_Sniper_C` | enemy | sniper | Road Rage | 12 |
| `CH_Taser_C` | enemy | taser | Road Rage | 37 |
| `CH_Tower_C` | enemy | tower | Road Rage | 11 |

## Doors

| Class | Seen on | Count |
|---|---|---|
| `BP_Int_DoubleDoor_Wood_02_C` | Rock the Cradle | 2 |
| `BP_Int_SingleDoor_NightClub_02_C` | Rock the Cradle | 9 |
