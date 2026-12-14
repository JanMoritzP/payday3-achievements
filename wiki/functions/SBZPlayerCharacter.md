# SBZPlayerCharacter

[Back to all classes](../functions.md)

## Client_SetDetectionData

`Client_SetDetectionData(UInt32 PackedData)`  
`/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetectionData`

- Calls: 51 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (32), Road Rage (19)
- Samples:
  - `[Road Rage t=27s] self=CH_Chains_C CH_Chains_C_2147470720  PackedData=17`
  - `[Road Rage t=27s] self=CH_Chains_C CH_Chains_C_2147470720  PackedData=0`
  - `[Rock the Cradle t=16s] self=CH_Chains_C CH_Chains_C_2147432293  PackedData=572926763`
  - `[Rock the Cradle t=17s] self=CH_Chains_C CH_Chains_C_2147432293  PackedData=105940480`

## Client_SetDetector

`Client_SetDetector(Byte Index, Object Detector)`  
`/Script/Starbreeze.SBZPlayerCharacter:Client_SetDetector`

- Calls: 29 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (25), Road Rage (4)
- Samples:
  - `[Road Rage t=27s] self=CH_Chains_C CH_Chains_C_2147470720  Detector=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468528  Index=0`
  - `[Road Rage t=28s] self=CH_Chains_C CH_Chains_C_2147470720  Detector=CH_Civilian_Employee_Male_01_C CH_Civilian_Employee_Male_01_C_2147468483  Index=0`
  - `[Rock the Cradle t=16s] self=CH_Chains_C CH_Chains_C_2147432293  Detector=CH_Civilian_01_C CH_Civilian_01_C_2147434562  Index=0`
  - `[Rock the Cradle t=16s] self=CH_Chains_C CH_Chains_C_2147432293  Detector=CH_Civilian_Female_01_C CH_Civilian_Female_01_C_2147434190  Index=1`

## Client_SetObserved

`Client_SetObserved(Bool bObserved)`  
`/Script/Starbreeze.SBZPlayerCharacter:Client_SetObserved`

- Calls: 10 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Rock the Cradle (10)
- Samples:
  - `[Rock the Cradle t=4s] self=CH_Chains_C CH_Chains_C_2147432293  bObserved=true`
  - `[Rock the Cradle t=8s] self=CH_Chains_C CH_Chains_C_2147432293  bObserved=false`

## Multicast_AbortPhoneInteraction

`Multicast_AbortPhoneInteraction(Bool bWasCompleted)`  
`/Script/Starbreeze.SBZPlayerCharacter:Multicast_AbortPhoneInteraction`

- Calls: 15 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Turbid Station (6), Rock the Cradle (5), Party Powder (2), Road Rage (2)
- Samples:
  - `[Road Rage t=222s] self=CH_Dallas_C CH_Dallas_C_2147470601  bWasCompleted=true`
  - `[Road Rage t=249s] self=CH_Fool_C CH_Fool_C_2147470749  bWasCompleted=true`
  - `[Rock the Cradle t=361s] self=CH_Chains_C CH_Chains_C_2147432293  bWasCompleted=true`
  - `[Rock the Cradle t=384s] self=CH_Fool_C CH_Fool_C_2147432378  bWasCompleted=true`
  - `[Turbid Station t=180s] self=CH_Wolf_C CH_Wolf_C_2147402088  bWasCompleted=true`
  - `[Turbid Station t=370s] self=CH_Chains_C CH_Chains_C_2147402130  bWasCompleted=true`

## Multicast_PauseDefeatTime

`Multicast_PauseDefeatTime()`  
`/Script/Starbreeze.SBZPlayerCharacter:Multicast_PauseDefeatTime`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=246s] self=CH_Dallas_C CH_Dallas_C_2147432027`
  - `[Turbid Station t=472s] self=CH_Wolf_C CH_Wolf_C_2147402088`
  - `[Party Powder t=132s] self=CH_Hoxton_C CH_Hoxton_C_2147466250`
  - `[Party Powder t=179s] self=CH_Star_C CH_Star_C_2147466150`

## Multicast_ResumeDefeatTime

`Multicast_ResumeDefeatTime(Float InDefeatTime)`  
`/Script/Starbreeze.SBZPlayerCharacter:Multicast_ResumeDefeatTime`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=248s] self=CH_Dallas_C CH_Dallas_C_2147432027  InDefeatTime=412.881`
  - `[Turbid Station t=473s] self=CH_Wolf_C CH_Wolf_C_2147402088  InDefeatTime=611.976`
  - `[Party Powder t=134s] self=CH_Hoxton_C CH_Hoxton_C_2147466250  InDefeatTime=2118.347`
  - `[Party Powder t=181s] self=CH_Star_C CH_Star_C_2147466150  InDefeatTime=2172.938`

## Multicast_ReviveInteractionStarted

`Multicast_ReviveInteractionStarted(Float EndTime)`  
`/Script/Starbreeze.SBZPlayerCharacter:Multicast_ReviveInteractionStarted`

- Calls: 4 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (2), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=246s] self=CH_Dallas_C CH_Dallas_C_2147432027  EndTime=428.976`
  - `[Turbid Station t=472s] self=CH_Wolf_C CH_Wolf_C_2147402088  EndTime=622.988`
  - `[Party Powder t=132s] self=CH_Hoxton_C CH_Hoxton_C_2147466250  EndTime=2129.756`
  - `[Party Powder t=179s] self=CH_Star_C CH_Star_C_2147466150  EndTime=2176.685`

## Multicast_SetDefeatTime

`Multicast_SetDefeatTime(Float InDefeatTime)`  
`/Script/Starbreeze.SBZPlayerCharacter:Multicast_SetDefeatTime`

- Calls: 5 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (3), Rock the Cradle (1), Turbid Station (1)
- Samples:
  - `[Rock the Cradle t=230s] self=CH_Dallas_C CH_Dallas_C_2147432027  InDefeatTime=410.935`
  - `[Turbid Station t=461s] self=CH_Wolf_C CH_Wolf_C_2147402088  InDefeatTime=610.982`
  - `[Party Powder t=53s] self=CH_Fool_C CH_Fool_C_2147461710  InDefeatTime=2048.233`
  - `[Party Powder t=121s] self=CH_Hoxton_C CH_Hoxton_C_2147466250  InDefeatTime=2116.351`

## OnRep_DefeatTime

`OnRep_DefeatTime()`  
`/Script/Starbreeze.SBZPlayerCharacter:OnRep_DefeatTime`

- Calls: 3 (catalog) · first seen 2026-12-14, last 2026-12-14
- Where: Party Powder (3)
- Samples:
  - `[Party Powder t=0s] self=CH_Hoxton_C CH_Hoxton_C_2147466250`
  - `[Party Powder t=0s] self=CH_Star_C CH_Star_C_2147466150`
