# SBZPlayerState

[Back to all classes](../functions.md)

## Client_ChallengeCompleted

`Client_ChallengeCompleted(Struct<SBZInternalChallengeNotifPayload> ChallengeNotifPayload)`  
`/Script/Starbreeze.SBZPlayerState:Client_ChallengeCompleted`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=217s] self=BP_PlayerState_C BP_PlayerState_C_2147466232  ChallengeNotifPayload=ScriptStruct SBZInternalChallengeNotifPayload`

## Client_IncrementPlayerStatistics

`Client_IncrementPlayerStatistics(Str UserID, Struct<UniqueNetIdRepl> UniqueNetId, Enum<ESBZFirstPartyPlatform> LocalFirstPartyPlatform, Array StatItemIncArray, Bool bSendImmediately, Bool bIsBatcherAllowed)`  
`/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatistics`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=39s] self=BP_PlayerState_C BP_PlayerState_C_2147466232  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`

## Client_IncrementPlayerStatisticsShared

`Client_IncrementPlayerStatisticsShared(Str UserID, Struct<UniqueNetIdRepl> UniqueNetId, Enum<ESBZFirstPartyPlatform> LocalFirstPartyPlatform, Array StatItemIncArray, Bool bSendImmediately, Bool bIsBatcherAllowed)`  
`/Script/Starbreeze.SBZPlayerState:Client_IncrementPlayerStatisticsShared`

- Calls: 82 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (65), Turbid Station (11), Party Powder (5), Road Rage (1)
- Samples:
  - `[Road Rage t=357s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`
  - `[Rock the Cradle t=64s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  LocalFirstPartyPlatform=3  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`
  - `[Rock the Cradle t=72s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`
  - `[Turbid Station t=293s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`
  - `[Turbid Station t=436s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`
  - `[Party Powder t=44s] self=BP_PlayerState_C BP_PlayerState_C_2147466232  LocalFirstPartyPlatform=2  StatItemIncArray=userdata  UniqueNetId=ScriptStruct UniqueNetIdRepl  UserID=str "<id>"  bIsBatcherAllowed=true  bSendImmediately=false`

## Client_IncrementStat

`Client_IncrementStat(Str InStatCode, Float InIncrement)`  
`/Script/Starbreeze.SBZPlayerState:Client_IncrementStat`

- Calls: 521 (catalog) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`stat.incremented`](../events.md#statincremented)
- Where: Rock the Cradle (196), Turbid Station (175), Road Rage (90), Party Powder (60)
- Samples:
  - `[Road Rage t=36s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InIncrement=1  InStatCode=str "zip-tie"`
  - `[Road Rage t=39s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InIncrement=1  InStatCode=str "zip-tie"`
  - `[Rock the Cradle t=16s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InIncrement=1  InStatCode=str "mask-on"`
  - `[Rock the Cradle t=19s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InIncrement=1  InStatCode=str "ammo-pickup"`
  - `[Turbid Station t=8s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InIncrement=1  InStatCode=str "place-ecm"`
  - `[Turbid Station t=20s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InIncrement=91.659  InStatCode=str "slide-distance"`

## Client_QuestChallengeCompleted

`Client_QuestChallengeCompleted(Bool bIsQuestCompleted, Array CompletedQuestChallenges, Struct<SBZQuestChallengePair> NextQuestChallenge)`  
`/Script/Starbreeze.SBZPlayerState:Client_QuestChallengeCompleted`

- Calls: 3 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=416s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  CompletedQuestChallenges=userdata  NextQuestChallenge=ScriptStruct SBZQuestChallengePair  bIsQuestCompleted=false`
  - `[Rock the Cradle t=514s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  CompletedQuestChallenges=userdata  NextQuestChallenge=ScriptStruct SBZQuestChallengePair  bIsQuestCompleted=false`
  - `[Turbid Station t=657s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  CompletedQuestChallenges=userdata  NextQuestChallenge=ScriptStruct SBZQuestChallengePair  bIsQuestCompleted=true`

## Multicast_OnConstantFlowReset

`Multicast_OnConstantFlowReset()`  
`/Script/Starbreeze.SBZPlayerState:Multicast_OnConstantFlowReset`

- Calls: 53 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (53)
- Samples:
  - `[Party Powder t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`
  - `[Party Powder t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`

## Multicast_SetAccelByteDisplayName

`Multicast_SetAccelByteDisplayName(Str InDisplayName)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteDisplayName`

- Calls: 11 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (3), Road Rage (3), Rock the Cradle (3), Party Powder (2)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InDisplayName=str "Karlino"`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470947  InDisplayName=str "Raz256"`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InDisplayName=str "Karlino"`
  - `[Rock the Cradle t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  InDisplayName=str "Raz256"`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InDisplayName=str "Karlino"`
  - `[Turbid Station t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147404273  InDisplayName=str "Raz256"`

## Multicast_SetAccelByteUserId

`Multicast_SetAccelByteUserId(Str InAccelByteUserId)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserId`

- Calls: 16 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (4), Rock the Cradle (4), Turbid Station (4)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InAccelByteUserId=str "<id>"`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InAccelByteUserId=str "<id>"`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InAccelByteUserId=str "<id>"`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InAccelByteUserId=str "<id>"`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InAccelByteUserId=str "<id>"`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InAccelByteUserId=str "<id>"`

## Multicast_SetAccelByteUserName

`Multicast_SetAccelByteUserName(Str InAccelByteUserName)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetAccelByteUserName`

- Calls: 16 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (4), Rock the Cradle (4), Turbid Station (4)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InAccelByteUserName=str "Karlino"`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InAccelByteUserName=str "Karlino"`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InAccelByteUserName=str "Karlino"`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InAccelByteUserName=str "Karlino"`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InAccelByteUserName=str "Karlino"`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InAccelByteUserName=str "Karlino"`

## Multicast_SetDefeatState

`Multicast_SetDefeatState(Enum<EPD3DefeatState> InDefeatState)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetDefeatState`

- Calls: 32 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (15), Turbid Station (8), Party Powder (5), Road Rage (4)
- Samples:
  - `[Road Rage t=228s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  InDefeatState=1`
  - `[Road Rage t=228s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  InDefeatState=0`
  - `[Rock the Cradle t=230s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  InDefeatState=4`
  - `[Rock the Cradle t=238s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  InDefeatState=5`
  - `[Turbid Station t=395s] self=BP_PlayerState_C BP_PlayerState_C_2147404273  InDefeatState=7`
  - `[Turbid Station t=399s] self=BP_PlayerState_C BP_PlayerState_C_2147404273  InDefeatState=0`

## Multicast_SetEquipStateAndIndex

`Multicast_SetEquipStateAndIndex(Byte InEquipStateAndIndex)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetEquipStateAndIndex`

- Calls: 1618 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (592), Road Rage (425), Rock the Cradle (316), Party Powder (285)
- Samples:
  - `[Road Rage t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  InEquipStateAndIndex=2`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InEquipStateAndIndex=2`
  - `[Rock the Cradle t=3s] self=BP_PlayerState_C BP_PlayerState_C_2147434420  InEquipStateAndIndex=2`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InEquipStateAndIndex=2`
  - `[Turbid Station t=18s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  InEquipStateAndIndex=2`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InEquipStateAndIndex=2`

## Multicast_SetFirstOverkillWeaponEquip

`Multicast_SetFirstOverkillWeaponEquip(Bool bIsFirstEquip)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetFirstOverkillWeaponEquip`

- Calls: 20 (catalog, hook) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`overkill.equipped`](../events.md#overkillequipped)
- Where: Turbid Station (14), Road Rage (4), Rock the Cradle (2)
- Samples:
  - `[Road Rage t=225s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  bIsFirstEquip=false`
  - `[Road Rage t=225s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  bIsFirstEquip=false`
  - `[Rock the Cradle t=451s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  bIsFirstEquip=false`
  - `[Rock the Cradle t=451s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  bIsFirstEquip=false`
  - `[Turbid Station t=230s] self=BP_PlayerState_C BP_PlayerState_C_2147404094  bIsFirstEquip=false`
  - `[Turbid Station t=230s] self=BP_PlayerState_C BP_PlayerState_C_2147404094  bIsFirstEquip=false`

## Multicast_SetInfamyLevel

`Multicast_SetInfamyLevel(Int InInfamyLevel)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetInfamyLevel`

- Calls: 11 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (3), Road Rage (3), Rock the Cradle (3), Party Powder (2)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InInfamyLevel=150`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470947  InInfamyLevel=126`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InInfamyLevel=150`
  - `[Rock the Cradle t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  InInfamyLevel=127`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InInfamyLevel=150`
  - `[Turbid Station t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147404273  InInfamyLevel=128`

## Multicast_SetMiniGameState

`Multicast_SetMiniGameState(Enum<EPD3MiniGameState> InMiniGameState, Object InWinningParticipant)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetMiniGameState`

- Calls: 26 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (12), Rock the Cradle (10), Turbid Station (4)
- Samples:
  - `[Road Rage t=228s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  InMiniGameState=1  InWinningParticipant=userdata`
  - `[Road Rage t=229s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  InMiniGameState=5  InWinningParticipant=BP_PlayerState_C BP_PlayerState_C_2147467380`
  - `[Rock the Cradle t=107s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InMiniGameState=1  InWinningParticipant=userdata`
  - `[Rock the Cradle t=111s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InMiniGameState=5  InWinningParticipant=BP_PlayerState_C BP_PlayerState_C_2147434794`
  - `[Turbid Station t=28s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  InMiniGameState=1  InWinningParticipant=userdata`
  - `[Turbid Station t=32s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  InMiniGameState=5  InWinningParticipant=BP_PlayerState_C BP_PlayerState_C_2147404169`

## Multicast_SetPlatform

`Multicast_SetPlatform(Enum<ESBZPlatform> InPlatform)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetPlatform`

- Calls: 11 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (3), Road Rage (3), Rock the Cradle (3), Party Powder (2)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InPlatform=1`
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470947  InPlatform=1`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InPlatform=1`
  - `[Rock the Cradle t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  InPlatform=1`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InPlatform=1`
  - `[Turbid Station t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147404273  InPlatform=1`

## Multicast_SetPlayerSlotId

`Multicast_SetPlayerSlotId(Byte NewSlotId)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetPlayerSlotId`

- Calls: 5 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Road Rage (2), Rock the Cradle (2), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470947  NewSlotId=3`
  - `[Road Rage t=72s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  NewSlotId=4`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  NewSlotId=3`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434696  NewSlotId=4`
  - `[Turbid Station t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147404094  NewSlotId=4`

## Multicast_SetRenownLevel

`Multicast_SetRenownLevel(Int InRenownLevel)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetRenownLevel`

- Calls: 6 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Road Rage (2), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  InRenownLevel=347`
  - `[Road Rage t=72s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  InRenownLevel=1716`
  - `[Rock the Cradle t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InRenownLevel=348`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InRenownLevel=348`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371180  InRenownLevel=349`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466232  InRenownLevel=349`

## Multicast_SetServerReloadState

`Multicast_SetServerReloadState(Struct<SBZReplicatedReloadState> InServerReloadState)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetServerReloadState`

- Calls: 1478 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (527), Road Rage (438), Rock the Cradle (286), Party Powder (227)
- Samples:
  - `[Road Rage t=94s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  InServerReloadState=ScriptStruct SBZReplicatedReloadState`
  - `[Road Rage t=96s] self=BP_PlayerState_C BP_PlayerState_C_2147467380  InServerReloadState=ScriptStruct SBZReplicatedReloadState`
  - `[Rock the Cradle t=24s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InServerReloadState=ScriptStruct SBZReplicatedReloadState`
  - `[Rock the Cradle t=24s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  InServerReloadState=ScriptStruct SBZReplicatedReloadState`
  - `[Turbid Station t=31s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InServerReloadState=ScriptStruct SBZReplicatedReloadState`
  - `[Turbid Station t=31s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  InServerReloadState=ScriptStruct SBZReplicatedReloadState`

## Multicast_SetSkipIntroSequence

`Multicast_SetSkipIntroSequence(Bool bInIsSkipIntroSequence)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetSkipIntroSequence`

- Calls: 15 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (6), Rock the Cradle (4), Road Rage (3), Party Powder (2)
- Samples:
  - `[Road Rage t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  bInIsSkipIntroSequence=true`
  - `[Road Rage t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147470996  bInIsSkipIntroSequence=true`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420  bInIsSkipIntroSequence=true`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434794  bInIsSkipIntroSequence=true`
  - `[Turbid Station t=11s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  bInIsSkipIntroSequence=true`
  - `[Turbid Station t=11s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  bInIsSkipIntroSequence=true`

## Multicast_SetTaserTase

`Multicast_SetTaserTase(Bool bInIsTaserTase)`  
`/Script/Starbreeze.SBZPlayerState:Multicast_SetTaserTase`

- Calls: 10 (catalog) · first seen 2026-12-14, last 2026-12-14
- Mod event: [`player.tased`](../events.md#playertased)
- Where: Road Rage (4), Rock the Cradle (4), Turbid Station (2)
- Samples:
  - `[Road Rage t=228s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  bInIsTaserTase=true`
  - `[Road Rage t=228s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  bInIsTaserTase=false`
  - `[Rock the Cradle t=269s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  bInIsTaserTase=true`
  - `[Rock the Cradle t=269s] self=BP_PlayerState_C BP_PlayerState_C_2147434753  bInIsTaserTase=false`
  - `[Turbid Station t=579s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  bInIsTaserTase=true`
  - `[Turbid Station t=583s] self=BP_PlayerState_C BP_PlayerState_C_2147404271  bInIsTaserTase=false`

## Multicast_StartTargeting

`Multicast_StartTargeting()`  
`/Script/Starbreeze.SBZPlayerState:Multicast_StartTargeting`

- Calls: 348 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (137), Road Rage (122), Rock the Cradle (56), Party Powder (33)
- Samples:
  - `[Road Rage t=3s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Road Rage t=4s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=32s] self=BP_PlayerState_C BP_PlayerState_C_2147434794`
  - `[Rock the Cradle t=33s] self=BP_PlayerState_C BP_PlayerState_C_2147434794`
  - `[Turbid Station t=14s] self=BP_PlayerState_C BP_PlayerState_C_2147404271`
  - `[Turbid Station t=21s] self=BP_PlayerState_C BP_PlayerState_C_2147404273`

## Multicast_StopTargeting

`Multicast_StopTargeting()`  
`/Script/Starbreeze.SBZPlayerState:Multicast_StopTargeting`

- Calls: 346 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (136), Road Rage (121), Rock the Cradle (56), Party Powder (33)
- Samples:
  - `[Road Rage t=3s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Road Rage t=4s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=33s] self=BP_PlayerState_C BP_PlayerState_C_2147434794`
  - `[Rock the Cradle t=33s] self=BP_PlayerState_C BP_PlayerState_C_2147434794`
  - `[Turbid Station t=14s] self=BP_PlayerState_C BP_PlayerState_C_2147404271`
  - `[Turbid Station t=22s] self=BP_PlayerState_C BP_PlayerState_C_2147404273`

## OnRep_AccelByteDisplayName

`OnRep_AccelByteDisplayName()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteDisplayName`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`

## OnRep_AccelByteUserId

`OnRep_AccelByteUserId(Str OldAccelByteUserId)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserId`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  OldAccelByteUserId=str ""`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420  OldAccelByteUserId=str ""`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  OldAccelByteUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078  OldAccelByteUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227  OldAccelByteUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216  OldAccelByteUserId=str ""`

## OnRep_AccelByteUserName

`OnRep_AccelByteUserName()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_AccelByteUserName`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`

## OnRep_ConstantFlowCount

`OnRep_ConstantFlowCount(UInt16 OldCount)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_ConstantFlowCount`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227  OldCount=0`

## OnRep_CustodyCharacterClass

`OnRep_CustodyCharacterClass()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_CustodyCharacterClass`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147466024`

## OnRep_DefeatState

`OnRep_DefeatState(Enum<EPD3DefeatState> OldDefeatState)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_DefeatState`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147466024  OldDefeatState=0`

## OnRep_EOSProductUserId

`OnRep_EOSProductUserId(Str OldEOSProductUserId)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_EOSProductUserId`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854  OldEOSProductUserId=str ""`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420  OldEOSProductUserId=str ""`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169  OldEOSProductUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078  OldEOSProductUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227  OldEOSProductUserId=str ""`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216  OldEOSProductUserId=str ""`

## OnRep_EquipStateAndIndex

`OnRep_EquipStateAndIndex(Byte OldEquipStateAndIndex)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_EquipStateAndIndex`

- Calls: 2 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2)
- Samples:
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227  OldEquipStateAndIndex=0`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216  OldEquipStateAndIndex=0`

## OnRep_InfamyLevel

`OnRep_InfamyLevel()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_InfamyLevel`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`

## OnRep_IsMaskOn

`OnRep_IsMaskOn()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_IsMaskOn`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4)
- Samples:
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466232`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`

## OnRep_MiniGameState

`OnRep_MiniGameState(Enum<EPD3MiniGameState> OldMiniGameState)`  
`/Script/Starbreeze.SBZPlayerState:OnRep_MiniGameState`

- Calls: 3 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (3)
- Samples:
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227  OldMiniGameState=0`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216  OldMiniGameState=0`

## OnRep_OnKillNetID

`OnRep_OnKillNetID()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_OnKillNetID`

- Calls: 2 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2)
- Samples:
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147466024`

## OnRep_PlaceableToolsArray

`OnRep_PlaceableToolsArray()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_PlaceableToolsArray`

- Calls: 1 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (1)
- Samples:
  - `[Party Powder t=1s] self=BP_PlayerState_C BP_PlayerState_C_2147466024`

## OnRep_Platform

`OnRep_Platform()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_Platform`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`

## OnRep_RenownLevel

`OnRep_RenownLevel()`  
`/Script/Starbreeze.SBZPlayerState:OnRep_RenownLevel`

- Calls: 7 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (4), Road Rage (1), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Road Rage t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147470854`
  - `[Rock the Cradle t=2s] self=BP_PlayerState_C BP_PlayerState_C_2147434420`
  - `[Turbid Station t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147404169`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147371078`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466227`
  - `[Party Powder t=0s] self=BP_PlayerState_C BP_PlayerState_C_2147466216`
