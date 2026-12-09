-- Declarative mapping: game function -> mod event. THIS FILE is what phase 2 fills in from in-game discovery.
--
-- Entry:
--   event      mod event emitted (see achievements/*.lua: enemy.killed, heist.completed, loot.secured, ...)
--   candidates ordered list; ALL that resolve are hooked (game updates rename things, so keep fallbacks)
--       path    "/Script/<Module>.<Class>:<Function>"  (exactly as `discover` prints it)
--       when    "post" (default, after the game ran the function) or "pre"
--       extract function(self, ...) -> payload table | nil.  nil = do not emit (e.g. not the local player).
--               Params are already unwrapped. Must not throw (it is pcall'd; errors are logged).
--
-- Status: NO candidates verified yet. Workflow to fill them in:
--   1. In game press F2 (scan) -> Mods/PD3Achievements/discovery.txt lists candidate functions per keyword.
--   2. Press F3 to start tracing those, do the thing (kill an enemy, finish a heist...), press F3 again:
--      trace.txt shows which functions fired, how often and with which argument types.
--   3. Copy the right path into `candidates` below and write `extract`.
local H = {}

H.defs = {
    { event = "enemy.killed",    candidates = {
        -- { path = "/Script/???.???:OnDeath", when = "post",
        --   extract = function(self, ...) return { headshot = false } end },
    } },
    { event = "kill.streak",     candidates = {} },  -- usually derived in Lua from enemy.killed, see derived.lua
    { event = "heist.completed", candidates = {} },
    { event = "loot.secured",    candidates = {} },
}

-- PROBES: exact functions to trace (F3) with their arguments. Taken from the first discovery run (heist, UE5 build).
-- Goal of the next trace: see which of these fire when you kill / secure a bag / finish / go down, and with what arguments.
-- Trace the keyword matches too? OFF: hooking ~500 functions (some run on worker threads) is the prime suspect for a
-- hard crash (EXCEPTION_ACCESS_VIOLATION in lua_rawgeti while building hook arguments). Probes only.
H.traceKeywords = false

H.probes = {
    -- the game's OWN statistics counters (Client_* only runs for the local player: ideal for per-player achievements)
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatistics",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementStat",
    "/Script/Starbreeze.SBZPlayerState:Client_IncrementStatsArray",
    "/Script/Starbreeze.SBZMissionState:Multicast_IncrementPlayerStatistics",
    -- damage feed (what you deal, with type / critical flag) and the game's event broker
    "/Script/Starbreeze.SBZDamageFeedBridge:OnGameDamageEvent",
    "/Script/Starbreeze.SBZDamageFeedContainer:OnDamageDealt",
    "/Script/Starbreeze.SBZGameEventBroker:PostOnLoudNoiseInStealth",
    -- throwables / melee / stealth
    "/Script/Starbreeze.SBZThrowable:OnThrow",
    "/Script/Starbreeze.SBZThrowableKnife:Multicast_FireKnife",
    "/Script/Starbreeze.SBZGrenade:OnExplosion",
    "/Script/Starbreeze.SBZGrenadeProjectile:Multicast_ReplicateExplosion",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_Melee",
    "/Script/Starbreeze.SBZAbilitySystemComponent:Multicast_FireGrenadeProjectile",
    "/Script/Starbreeze.PD3DetectionMeter:OnPlayerDetected",
    "/Script/Starbreeze.PD3HeistGameState:StealthBranch",
    -- kills
    "/Script/Starbreeze.SBZPlayerState:Multicast_OnKill",
    "/Script/Starbreeze.SBZPlayerState:OnRep_OnKillNetID",
    "/Script/Starbreeze.SBZCharacter:Multicast_OnKill",
    "/Script/Starbreeze.SBZCharacter:BP_OnKill",
    "/Script/Starbreeze.SBZAIController:OnEnemyKilled",
    "/Script/Starbreeze.SBZAISquad:OnMemberKilled",
    "/Script/Starbreeze.SBZSpawnWaveManager:OnPawnKilled",
    "/Script/Starbreeze.PD3ActionNotificationWidget:OnAICharacterKilled",
    "/Script/Starbreeze.SBZCharacterVoiceComponent:OnDeath",
    -- mission end / result
    "/Script/Starbreeze.SBZMissionState:Multicast_MissionEnd",
    "/Script/Starbreeze.SBZMissionState:Multicast_MissionResult",
    "/Script/Starbreeze.SBZMissionState:GetMissionResult",
    "/Script/Starbreeze.SBZMissionState:GetMissionResultData",
    "/Script/Starbreeze.SBZStateMachineStateActionPhase:HandleMissionEnd",
    "/Script/Starbreeze.SBZStateMachineStateOutro:HandleMissionResultReady",
    "/Script/Starbreeze.SBZResultsScreenBaseWidget:OnMissionResultReady",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersHaveKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersHaveSpecialKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersBeenKilledCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetAllPlayersBeenRevivedCount",
    "/Script/Starbreeze.SBZMissionResultLibrary:GetTotalNumberOfSecuredBags",
    -- heist state / stealth (HandleHeistGoneLoud already fired once when going loud)
    "/Script/Starbreeze.PD3HeistGameState:Multicast_SetHeistState",
    "/Script/Starbreeze.PD3HeistGameState:OnRep_CurrentHeistState",
    "/Script/Starbreeze.PD3HUDRoomStatusWidget:HandleHeistGoneLoud",
    "/Script/Starbreeze.PD3DetectionMeterContainer:HandleHeistGoneLoud",
    -- bags / loot
    "/Script/Starbreeze.SBZBagManager:SecureBag",
    "/Script/Starbreeze.SBZBagManager:Multicast_SecureBag",
    "/Script/Starbreeze.SBZLevelScriptActor:OnBagSecured",
    "/Script/Starbreeze.SBZLevelScriptActor:OnAllBagSecured",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:OnBagSecured",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayValue",
    "/Script/Starbreeze.SBZHUDLootSecureNotification:GetLootBagDisplayName",
    "/Script/Starbreeze.PD3GameIntensityAnalyzer:HandleBagSecured",
    "/Script/Starbreeze.SBZLevelScriptActor:OnPlayerPickedUpBag",
    "/Script/Starbreeze.SBZInstantLoot:OnLooted",
    "/Script/Starbreeze.SBZMissionState:OnInstantLootTaken",
    -- downs / revives
    "/Script/Starbreeze.SBZPlayerAttributeSet:Multicast_SetDownedCount",
    "/Script/Starbreeze.SBZPlayerAttributeSet:OnRep_DownedCount",
    "/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted",
    "/Script/Starbreeze.PD3ReviveInteractionWidget:OnReviveInteractionEnded",
    "/Script/Starbreeze.PD3ActionNotificationWidget:OnRevive",
    -- the game's own challenge/achievement system (may be a better source for some stats)
    "/Script/Starbreeze.SBZAchievementManager:OnChallengeCompleted",
    "/Script/Starbreeze.SBZPlayerState:Client_ChallengeCompleted",
    "/Script/Starbreeze.SBZObjective:Complete",
}

-- Classes whose full function list we want (F4 -> classes.txt): where weapons / damage / local player live.
H.classPatterns = { "SBZGameEventBroker", "SBZDamageFeed", "SBZEquippable", "SBZRangedWeapon", "SBZMeleeComponent",
                    "SBZGrenade", "SBZAbilitySystemComponent", "SBZPawnAttributeSet", "PD3DetectionMeter",
                    "SBZPlayerState", "SBZPlayerCharacter", "SBZCharacter", "SBZMissionState", "SBZMissionResultLibrary",
                    "SBZWeapon", "SBZThrowable", "SBZHealth", "SBZDamage", "SBZBagManager", "PD3HeistGameState",
                    "SBZAchievementManager", "SBZChallengeManager", "SBZPlayerController", "PD3ActionNotificationWidget" }

-- Keywords for F2 / keyword part of F3. Second discovery pass adds the weapon / damage vocabulary.
H.keywords = { "Death", "Kill", "Die", "Heist", "Mission", "Objective", "Loot", "Secure", "Bag",
               "Payout", "Complete", "Success", "Fail", "Down", "Revive", "Headshot",
               "Damage", "Weapon", "Fire", "Shoot", "Hit", "Throw", "Grenade", "Explo", "Stun", "Smoke", "Flash",
               "Shock", "Melee", "Knife", "Projectile", "Equip", "Health", "Hurt", "Stealth", "Detect", "Alarm" }

return H
