LibEventor = {
    TITLE = "Eventor - Events Spam Online",
    AUTHOR = "Ek1",
    DESCRIPTION = "One stop event library about the numerous ticket giving ESO events to keep track what you have done, how many and when plus offering API for other add-on's to retieve event quest data and event loot history.",
    VERSION = "1051.261226",
    VARIABLEVERSION = "32",
    LICENSE = "CC BY-SA 4.0 = Creative Commons Attribution-ShareAlike 4.0 International License",
    URL = "https://github.com/Ek1/Eventor",
}

local ADDON = "Eventor"
-- Update 49: Tickets were replaced by Trade Bars. While CURT_EVENT_TICKETS was 9 its now nil while CURT_TRADE_BARS is now 9. Thanks ZOS for this abrupt dropping of CONSTANT lot of history got lost
local CURRENCY_ID = 9 -- Fallback to 9 if the constant is again nil

-------------------------------------------------------------------------------
-- 1. DATA TABLES
-------------------------------------------------------------------------------
local EVENTLOOT = {
	-- W03 or W36	Undaunted Celebration
	[156679] = 2,	-- Undaunted Reward Box
	[156717] = 1,	-- Hefty Undaunted Reward Box
	[171267] = 2,	-- Undaunted Reward Box
	[171268] = 1, -- Glorious Undaunted Reward Box
	[182317] = 2, -- Undaunted Reward Box	2021-11-18
	[182318] = 1, --	Glorious Undaunted Reward Box	2021-11-18

	[190124] = 1,    -- Glorious Undaunted Box: Veteran Banished Cells
	[190125] = 1,    -- Glorious Undaunted Box: Veteran Fungal Grotto
	[190126] = 1,    -- Glorious Undaunted Box: Veteran Spindleclutch
	[190127] = 1,    -- Glorious Undaunted Box: Veteran Darkshade Cavern
	[190128] = 1,    -- Glorious Undaunted Box: Veteran Elden Hollow
	[190129] = 1,    -- Glorious Undaunted Box: Veteran Wayrest Sewers
	[190130] = 1,    -- Glorious Undaunted Box: Veteran Crypt of Hearts
	[190131] = 1,    -- Glorious Undaunted Box: Veteran Arx Corinium
	[190132] = 1,    -- Glorious Undaunted Box: Veteran City of Ash
	[190133] = 1,    -- Glorious Undaunted Box: Veteran Direfrost Keep
	[190134] = 1,    -- Glorious Undaunted Box: Veteran Tempest Island
	[190135] = 1,    -- Glorious Undaunted Box: Veteran Volenfell
	[190136] = 1,    -- Glorious Undaunted Box: Veteran Blackheart Haven
	[190137] = 1,    -- Glorious Undaunted Box: Veteran Blessed Crucible
	[190138] = 1,    -- Glorious Undaunted Box: Veteran Selene's Web
	[190139] = 1,    -- Glorious Undaunted Box: Veteran Vaults of Madness
	[190140] = 1,    -- Glorious Undaunted Box: Veteran Imperial Prison
	[190141] = 1,    -- Glorious Undaunted Box: Veteran White-Gold Tower
	[190142] = 1,    -- Glorious Undaunted Box: Veteran Ruins of Mazzatun
	[190143] = 1,    -- Glorious Undaunted Box: Veteran Cradle of Shadows
	[190144] = 1,    -- Glorious Undaunted Box: Veteran Falkreath Hold
	[190145] = 1,    -- Glorious Undaunted Box: Veteran Bloodroot Forge
	[190146] = 1,    -- Glorious Undaunted Box: Veteran Fang Lair
	[190147] = 1,    -- Glorious Undaunted Box: Veteran Scalecaller Peak
	[190148] = 1,    -- Glorious Undaunted Box: Veteran Moon Hunter
	[190149] = 1,    -- Glorious Undaunted Box: Veteran March of Sacrifice
	[190150] = 1,    -- Glorious Undaunted Box: Veteran Depths of Malatar
	[190151] = 1,    -- Glorious Undaunted Box: Veteran Frostvault
	[190152] = 1,    -- Glorious Undaunted Box: Veteran Moongrave Fane
	[190153] = 1,    -- Glorious Undaunted Box: Veteran Lair of Maarselok
	[190154] = 1,    -- Glorious Undaunted Box: Veteran Icereach
	[190155] = 1,    -- Glorious Undaunted Box: Veteran Unhallowed Grave
	[190156] = 1,    -- Glorious Undaunted Box: Veteran Castle Thorn
	[190157] = 1,    -- Glorious Undaunted Box: Veteran Stone Garden
	[190158] = 1,    -- Glorious Undaunted Box: Veteran Black Drake Villa
	[190159] = 1,    -- Glorious Undaunted Box: Veteran the Cauldron
	[190160] = 1,    -- Glorious Undaunted Box: Veteran Red Petal Bastion
	[190161] = 1,    -- Glorious Undaunted Box: Veteran the Dread Cellar
	[190162] = 1,    -- Glorious Undaunted Box: Veteran Coral Aerie
	[190163] = 1,    -- Glorious Undaunted Box: Veteran Shipwright's Regre
	[190164] = 1,    -- Glorious Undaunted Box: Veteran Earthen Root
	[190165] = 1,    -- Glorious Undaunted Box: Veteran Graven Deep
	[190166] = 1,    -- Glorious Undaunted Box: Banished Cells
	[190167] = 1,    -- Glorious Undaunted Box: Fungal Grotto
	[190168] = 1,    -- Glorious Undaunted Box: Spindleclutch
	[190169] = 1,    -- Glorious Undaunted Box: Darkshade Cavern
	[190170] = 1,    -- Glorious Undaunted Box: Elden Hollow
	[190171] = 1,    -- Glorious Undaunted Box: Wayrest Sewers
	[190172] = 1,    -- Glorious Undaunted Box: Crypt of Hearts
	[190173] = 1,    -- Glorious Undaunted Box: Arx Corinium
	[190174] = 1,    -- Glorious Undaunted Box: City of Ash
	[190175] = 1,    -- Glorious Undaunted Box: Direfrost Keep
	[190176] = 1,    -- Glorious Undaunted Box: Tempest Island
	[190177] = 1,    -- Glorious Undaunted Box: Volenfell
	[190178] = 1,    -- Glorious Undaunted Box: Blackheart Haven
	[190179] = 1,    -- Glorious Undaunted Box: Blessed Crucible
	[190180] = 1,    -- Glorious Undaunted Box: Selene's Web
	[190181] = 1,    -- Glorious Undaunted Box: Vaults of Madness
	[190182] = 1,    -- Glorious Undaunted Box: Imperial City Prison
	[190183] = 1,    -- Glorious Undaunted Box: White-Gold Tower
	[190184] = 1,    -- Glorious Undaunted Box: Ruins of Mazzatun
	[190185] = 1,    -- Glorious Undaunted Box: Cradle of Shadows
	[190186] = 1,    -- Glorious Undaunted Box: Falkreath Hold
	[190187] = 1,    -- Glorious Undaunted Box: Bloodroot Forge
	[190188] = 1,    -- Glorious Undaunted Box: Fang Lair
	[190189] = 1,    -- Glorious Undaunted Box: Scalecaller Peak
	[190190] = 1,    -- Glorious Undaunted Box: Moon Hunter
	[190191] = 1,    -- Glorious Undaunted Box: March of Sacrifices
	[190192] = 1,    -- Glorious Undaunted Box: Depths of Malatar
	[190193] = 1,    -- Glorious Undaunted Box: Frostvault
	[190194] = 1,    -- Glorious Undaunted Box: Moongrave Fane
	[190195] = 1,    -- Glorious Undaunted Box: Lair of Maarselok
	[190196] = 1,    -- Glorious Undaunted Box: Icereach
	[190197] = 1,    -- Glorious Undaunted Box: Unhallowed Grave
	[190198] = 1,    -- Glorious Undaunted Box: Castle Thorn
	[190199] = 1,    -- Glorious Undaunted Box: Stone Garden
	[190200] = 1,    -- Glorious Undaunted Box: Black Drake Villa
	[190201] = 1,    -- Glorious Undaunted Box: The Cauldron
	[190202] = 1,    -- Glorious Undaunted Box: Red Petal Bastion
	[190203] = 1,    -- Glorious Undaunted Box: The Dread Cellar
	[190204] = 1,    -- Glorious Undaunted Box: Coral Aerie
	[190205] = 1,    -- Glorious Undaunted Box: Shipwright's Regret
	[190206] = 1,    -- Glorious Undaunted Box: Earthen Root
	[190207] = 1,    -- Glorious Undaunted Box: Graven Deep
	[190208] = 2,    -- Undaunted Box: Veteran Banished Cells
	[190209] = 2,    -- Undaunted Box: Veteran Fungal Grotto
	[190210] = 2,    -- Undaunted Box: Veteran Spindleclutch
	[190211] = 2,    -- Undaunted Box: Veteran Darkshade Cavern
	[190212] = 2,    -- Undaunted Box: Veteran Elden Hollow
	[190213] = 2,    -- Undaunted Box: Veteran Wayrest Sewers
	[190214] = 2,    -- Undaunted Box: Veteran Crypt of Hearts
	[190215] = 2,    -- Undaunted Box: Veteran Arx Corinium
	[190216] = 2,    -- Undaunted Box: Veteran City of Ash
	[190217] = 2,    -- Undaunted Box: Veteran Direfrost Keep
	[190218] = 2,    -- Undaunted Box: Veteran Tempest Island
	[190219] = 2,    -- Undaunted Box: Veteran Volenfell
	[190220] = 2,    -- Undaunted Box: Veteran Blackheart Haven
	[190221] = 2,    -- Undaunted Box: Veteran Blessed Crucible
	[190222] = 2,    -- Undaunted Box: Veteran Selene's Web
	[190223] = 2,    -- Undaunted Box: Veteran Vaults of Madness
	[190224] = 2,    -- Undaunted Box: Veteran Imperial City Prison
	[190225] = 2,    -- Undaunted Box: Veteran White-Gold Tower
	[190226] = 2,    -- Undaunted Box: Veteran Ruins of Mazzatun
	[190227] = 2,    -- Undaunted Box: Veteran Cradle of Shadows
	[190228] = 2,    -- Undaunted Box: Veteran Falkreath Hold
	[190229] = 2,    -- Undaunted Box: Veteran Bloodroot Forge
	[190230] = 2,    -- Undaunted Box: Veteran Fang Lair
	[190231] = 2,    -- Undaunted Box: Veteran Scalecaller Peak
	[190232] = 2,    -- Undaunted Box: Veteran Moon Hunter
	[190233] = 2,    -- Undaunted Box: Veteran March of Sacrifices
	[190234] = 2,    -- Undaunted Box: Veteran Depths of Malatar
	[190235] = 2,    -- Undaunted Box: Veteran Frostvault
	[190236] = 2,    -- Undaunted Box: Veteran Moongrave Fane
	[190237] = 2,    -- Undaunted Box: Veteran Lair of Maarselok
	[190238] = 2,    -- Undaunted Box: Veteran Icereach
	[190239] = 2,    -- Undaunted Box: Veteran Unhallowed Grave
	[190240] = 2,    -- Undaunted Box: Veteran Castle Thorn
	[190241] = 2,    -- Undaunted Box: Veteran Stone Garden
	[190242] = 2,    -- Undaunted Box: Veteran Black Drake Villa
	[190243] = 2,    -- Undaunted Box: Veteran the Cauldron
	[190244] = 2,    -- Undaunted Box: Veteran Red Petal Bastion
	[190245] = 2,    -- Undaunted Box: Veteran the Dread Cellar
	[190246] = 2,    -- Undaunted Box: Veteran Coral Aerie
	[190247] = 2,    -- Undaunted Box: Veteran Shipwright's Regret
	[190248] = 2,    -- Undaunted Box: Veteran Earthen Root Enclave
	[190249] = 2,    -- Undaunted Box: Veteran Graven Deep
	[190250] = 2,    -- Undaunted Box: Banished Cells
	[190251] = 2,    -- Undaunted Box: Fungal Grotto
	[190252] = 2,    -- Undaunted Box: Spindleclutch
	[190253] = 2,    -- Undaunted Box: Darkshade Cavern
	[190254] = 2,    -- Undaunted Box: Elden Hollow
	[190255] = 2,    -- Undaunted Box: Wayrest Sewers
	[190256] = 2,    -- Undaunted Box: Crypt of Hearts
	[190257] = 2,    -- Undaunted Box: Arx Corinium
	[190258] = 2,    -- Undaunted Box: City of Ash
	[190259] = 2,    -- Undaunted Box: Direfrost Keep
	[190260] = 2,    -- Undaunted Box: Tempest Island
	[190261] = 2,    -- Undaunted Box: Volenfell
	[190262] = 2,    -- Undaunted Box: Blackheart Haven
	[190263] = 2,    -- Undaunted Box: Blessed Crucible
	[190264] = 2,    -- Undaunted Box: Selene's Web
	[190265] = 2,    -- Undaunted Box: Vaults of Madness
	[190266] = 2,    -- Undaunted Box: Imperial City Prison
	[190267] = 2,    -- Undaunted Box: White-Gold Tower
	[190268] = 2,    -- Undaunted Box: Ruins of Mazzatun
	[190269] = 2,    -- Undaunted Box: Cradle of Shadows
	[190270] = 2,    -- Undaunted Box: Falkreath Hold
	[190271] = 2,    -- Undaunted Box: Bloodroot Forge
	[190272] = 2,    -- Undaunted Box: Fang Lair
	[190273] = 2,    -- Undaunted Box: Scalecaller Peak
	[190274] = 2,    -- Undaunted Box: Moon Hunter
	[190275] = 2,    -- Undaunted Box: March of Sacrifices
	[190276] = 2,    -- Undaunted Box: Depths of Malatar
	[190277] = 2,    -- Undaunted Box: Frostvault
	[190278] = 2,    -- Undaunted Box: Moongrave Fane
	[190279] = 2,    -- Undaunted Box: Lair of Maarselok
	[190280] = 2,    -- Undaunted Box: Icereach
	[190281] = 2,    -- Undaunted Box: Unhallowed Grave
	[190282] = 2,    -- Undaunted Box: Castle Thorn
	[190283] = 2,    -- Undaunted Box: Stone Garden
	[190284] = 2,    -- Undaunted Box: Black Drake Villa
	[190285] = 2,    -- Undaunted Box: The Cauldron
	[190286] = 2,    -- Undaunted Box: Red Petal Bastion
	[190287] = 2,    -- Undaunted Box: The Dread Cellar
	[190288] = 2,    -- Undaunted Box: Coral Aerie
	[190289] = 2,    -- Undaunted Box: Shipwright's Regret
	[190290] = 2,    -- Undaunted Box: Earthen Root Enclave
	[190291] = 2,    -- Undaunted Box: Graven Deep
	[198588] = 1,    -- Glorious Undaunted Box: Veteran Bal Sunnar
	[198589] = 1,    -- Glorious Undaunted Box: Veteran Scrivener's Hall
	[198594] = 1,    -- Glorious Undaunted Box: Bal Sunnar
	[198595] = 1,    -- Glorious Undaunted Box: Scrivener's Hall
	[198592] = 2,    -- Undaunted Box: Veteran Bal Sunnar
	[198593] = 2,    -- Undaunted Box: Veteran Scrivener's Hall
	[198594] = 2,    -- Undaunted Box: Bal Sunnar
	[198595] = 2,    -- Undaunted Box: Scrivener's Hall
	-- 
	[211107] = 1,    -- 24W37 Glorious Undaunted Box: Veteran Bedlam Veil		
	[211108] = 1,    -- 24W37 Glorious Undaunted Box: Veteran Oathsworn Pit		
	[211109] = 1,    -- 24W37 Glorious Undaunted Box: Bedlam Veil		
	[211110] = 1,    -- 24W37 Glorious Undaunted Box: Oathsworn Pit		
	[211111] = 2,    -- 24W37 Undaunted Box: Veteran Bedlam Veil		
	[211112] = 2,    -- 24W37 Undaunted Box: Veteran Oathsworn Pit		
	[211113] = 2,    -- 24W37 Undaunted Box: Bedlam Veil		
	[211114] = 2,    -- 24W37 Undaunted Box: Oathsworn Pit
	[219749] = 1,    -- Glorious Undaunted Box: Veteran Exiled Redoubt
	[219750] = 2,    -- Glorious Undaunted Box: Exiled Redoubt
	[219753] = 1,    -- Glorious Undaunted Box: Veteran Lep Seclusa
	[219754] = 2,    -- Glorious Undaunted Box: Lep Seclusa
	[219757] = 1,    -- Glorious Undaunted Box: Veteran Black Gem Foundry
	[219758] = 2,    -- Glorious Undaunted Box: Black Gem Foundry
	[219761] = 1,    -- Glorious Undaunted Box: Veteran Naj-Caldeesh
	[219762] = 2,    -- Glorious Undaunted Box: Naj-Caldeesh

	-- W03
	[182599] = 2,	-- Daedric War Spoils
	[182592] = 1,	-- Glorious Daedric War Spoils

	-- W04 & W29	Midyear Mayhem
	[121526] = 2,	-- Pelinal's Midyear Boon Box
	[171535] = 2, -- Pelinal's Midyear Boon Box 2021-01-28
	[175563] = 2, -- Pelinal's Midyear Boon Box 2021-01-28
	[192612] = 2, -- 26 Pelinal's Boon Box

	--	W4 Season of the Dragon celebration
	[193734] = 1, -- Glorious Elsweyr Coffer	2023-01-26
	[193735] = 2, -- Elsweyr Coffer						2023-01-26

	-- W07 Whitestrake's Mayhem
	[182501] = 2, -- Pelinal's Midyear Boon Box 2021-02-18

	-- W07	Murkmire Celebration

	-- W07	Hearts Week
	[223678] = 1, -- 26 Mara's Extravagant Parcel
	[223679] = 2, -- 26 Mara's Delectable Parcel
	[223680] = 2, -- 26 Mara's Piquant Parcel

	-- W08	Tribunal Celebration
	[171476] = 2,	-- Tribunal Coffer
	[171480] = 1,	-- Glorious Tribunal Coffer

	-- W09	Thieves Guild and Dark Brotherhood Celebration
	[203809] = 1,	-- Glorious Orsinium Coffer	2024-01-19 +26
	[203810] = 2,	-- Orsinium Coffer	2024-01-19 +26
	[203811] = 1,	-- Glorious Thieves Guild Coffer	2024-01-19 +26
	[203812] = 2,	-- Thieves Guild Coffer	2024-01-19 +26
	[203813] = 1,	-- Glorious Dark Brotherhood Coffer	2024-01-19 +26
	[203814] = 2,	-- Dark Brotherhood Coffer	2024-01-19 +26
	[203815] = 1,	-- Glorious Maelstrom Arena Coffer	2024-01-19 +26
	[203816] = 2,	-- Maelstrom Arena Coffer	2024-01-19 +26
	[203817] = 1,	-- Glorious Imperial Prison Coffer	2024-01-19 +26
	[203819] = 2,	-- Imperial Prison Coffer	2024-01-19 +26
	[203820] = 1,	-- Glorious White-Gold Tower Coffer	2024-01-19 +26
	[203821] = 2,	-- White-Gold Tower Coffer	2024-01-19 +26
	[203822] = 1,	-- Glorious Imperial City Coffer 2024-01-19 +26
	[203823] = 2,	-- Imperial City Coffer	2024-01-19 +26

	
	-- W12	Jester's Festival
	[171731] = 1,	-- Stupendous Jester's Festival Box
	[171732] = 2,	-- Jester's Festival Box
	[183873] = 1,	-- Stupendous Jester's Festival Box	2022-03-31 +8
	[183872] = 2,	-- Jester's Festival Box	2022-03-31 +8
	[194412] = 1,	-- Stupendous Jester's Festival Box	2022-03-29 +9
	[194414] = 2,	-- Jester's Festival Box	2022-03-29 +9

	-- W13	(4th April) 	Anniversary Jubilee
	[171779] = 2,	-- 7th Anniversary Jubilee Gift Box	21-04-01 +14
	[183890] = 2,	-- 8th Anniversary Jubilee Gift Box	22-04-07 +12
	[194428] = 2,	-- 9th- Anniversary Jubilee Gift Box	23-04-05 +13
	[204459] = 1,	-- 10th Glorious Anniversary Jubilee Gift Box Box	24-04-05 +13

	-- W13	(4th April) 	Anniversary Jubilee
	[171779] = 2,	-- Glorious Night Market Reward Coffer

	-- W18	Vampire Week

	-- W25	Midyear Mayhem

	-- 	Zeal of Zenithar
	--	23-07-23
	[187746] = 1,	-- Zenithar’s Sublime Parcel
  [187701] = 2,	-- Zenithar’s Delightful Parcel

	-- W29	Summerset Celebration

	-- W31	Orsinium Celebration

	-- w34 Year one
  [175795] = 1,	-- Glorious Year One Coffer
  [175796] = 2,	-- Year One Coffer

	-- W35	Imperial City Celebration

	-- W38	Lost treasures of Skyrim
  [167227] = 1,	-- Bulging Box of Gray Host Pillage	2020
	[167226] = 2,	-- Box of Gray Host Pillage	2020
	-- W39	Lost treasures of Skyrim
	[181433] = 1,	-- 20	Glorious Blackwood Legates' Coffer
	[178723] = 2,	-- 20	Blackwood Legates' Coffer
	-- W39	Heroes of High Isle
	[190059] = 1,	-- 22	Society of the Steadfast's Largesse
	[190058] = 2,	-- 22	Society of the Steadfast's Munificence

	-- W39'23	Secret Telvanni Coffers
	[199050] = 1,	-- 22	Sublime Secret Telvanni Coffer
	[199051] = 2,	-- 23	Secret Telvanni Coffer

	-- W39'24	Fallen Leaves of West Weald
	[211177] = 1,	-- 24	Sublime Fallen Leaves Coffer
	[211178] = 2,	-- 24	Fallen Leaves Coffer

	-- W42	Witches Festival
	[84521] = 2,	-- 16	Plunder Skull
	[128358] = 2,	-- 17	Plunder Skull
	[141770] = 2,	-- 18	Plunder Skull
	[141771] = 1,	-- 18 Dremora Plunder Skull, Arena
	[141772] = 1,	-- 18 Dremora Plunder Skull, Insurgent
	[141773] = 1,	-- 18 Dremora Plunder Skull, Delve
	[141774] = 1,	-- 18 Dremora Plunder Skull, Dungeon
	[141775] = 1,	-- 18 Dremora Plunder Skull, Public & Sweeper
	[141776] = 1,	-- 18 Dremora Plunder Skull, Trial
	[141777] = 1,	-- 18 Dremora Plunder Skull, World
	[153502] = 2,	-- 19	Plunder Skull
	[153503] = 1,	-- 19 Dremora Plunder Skull, Arena
	[153504] = 1,	-- 19 Dremora Plunder Skull, Insurgent
	[153505] = 1,	-- 19 Dremora Plunder Skull, Delve
	[153506] = 1,	-- 19 Dremora Plunder Skull, Dungeon
	[153507] = 1,	-- 19 Dremora Plunder Skull, Public & Sweeper
	[153508] = 1,	-- 19 Dremora Plunder Skull, Trial
	[153509] = 1,	-- 19 Dremora Plunder Skull, World
	[167234] = 2,	-- 20 Plunder Skull
	[167235] = 1,	-- 20 Dremora Plunder Skull, Arena
	[167236] = 1,	-- 20 Dremora Plunder Skull, Insurgent
	[167237] = 1,	-- 20 Dremora Plunder Skull, Delve
	[167238] = 1,	-- 20 Dremora Plunder Skull, Dungeon
	[167239] = 1,	-- 20 Dremora Plunder Skull, Public & Sweeper
	[167240] = 1,	-- 20 Dremora Plunder Skull, Trial
	[167241] = 1,	-- 20 Dremora Plunder Skull, World
	[178686] = 2,	-- 21 Plunder Skull
	[178687] = 1,	-- 21 Dremora Plunder Skull, Arena
	[178688] = 1,	-- 21 Dremora Plunder Skull, Insurgent
	[178689] = 1,	-- 21 Dremora Plunder Skull, Delve
	[178690] = 1,	-- 21 Dremora Plunder Skull, Dungeon
	[178691] = 1,	-- 21 Dremora Plunder Skull, Public & Sweeper
	[178692] = 1,	-- 21 Dremora Plunder Skull, Trial
	[178693] = 1,	-- 21 Dremora Plunder Skull, World
	[190013] = 1, --	22 Dremora Plunder Skull, Arena
	[190014] = 1, --	22 Dremora Plunder Skull, Incursions
	[190015] = 1, --	22 Dremora Plunder Skull, Delve
	[190016] = 1, --	22 Dremora Plunder Skull, Dungeon
	[190017] = 1, --	22 Dremora Plunder Skull, Public & Sweeper
	[190018] = 1, --	22 Dremora Plunder Skull, Trial
	[190019] = 1, --	22 Dremora Plunder Skull, World
	[190038] = 1, --	22 Dremora Plunder Skull, Crowborne Horror
	[190037] = 2, --	22 Plunder Skull
	[211125] = 1, --	24 Dremora Plunder Skull, Lord Hollowjack
	[211126] = 1, --	24 Dremora Plunder Skull, Infinite Archive

	--	W42 Writting wall
	[219781] = 1, --	25 Glorious Writhing Rewards Coffer
	[219791] = 2, --	25 Glorious Writhing Alchemy Reward Coffer
	[219792] = 2, --	25 Writhing Alchemy Reward Coffer
	[219793] = 1, --	25 Glorious Writhing Blacksmith Reward Coffer
	[219794] = 2, --	25 Writhing Clothier Reward Coffer
	[219795] = 1, --	25 Glorious Writhing Clothier Reward Coffer
	[219796] = 2, --	25 Writhing Provisioning Reward Coffer
	[219797] = 1, --	25 Glorious Writhing Provisioning Reward Coffer
	[219798] = 2, --	25 Writhing Clothier Reward Coffer
	[219799] = 1, --	25 Glorious Writhing Woodworking Reward Coffer
	[219800] = 2, --	25 Writhing Woodworking Reward Coffer

	-- W46	Dark Heart of Skyrim Celebration
	[167226] = 2, --	21 Box of Gray Host Pillage
	[167227] = 1, --	21 Bulging Box of Gray Host Pillage
	[193761] = 2, --	22 Box of Gray Host Pillage
	[193762] = 1, --	22 Glorious Box of Gray Host Pillage

	-- W46	Gates of Oblivion Celebration
	[203568] = 1, --	23 Blackwood Coffer
	[203569] = 1, --	23 Fargrave Coffer
	[203566] = 2, --	23 Glorious Blackwood Coffer
	[203567] = 2, --	23 Glorious Fargrave Coffer
	[203171] = 1, --	23 Dread Cellar Coffer
	[203172] = 1, --	23 Red Petal Bastion Coffer
	[203173] = 1, --	23 Black Drake Villa Coffer
	[203174] = 1, --	23 The Cauldron Coffer

	-- W47	Legacy of the Bretons Celebration
	[212163] = 2,	-- 24	Glorious High Isle Coffer
	[212164] = 1,	-- 24	High Isle Coffer
	[212165] = 2,	-- 24	Glorious Galen Coffer
	[212166] = 1,	-- 24	Galen Coffer

	-- w50	New Life Festival
	[96390] = 2,	-- 16	New Life Festival Box
	[133557] = 2,	-- 17	New Life Festival Box.
	[141823] = 2,	-- 18	New Life Festival Box
	[159463] = 1,	-- 19	Stupendous Jester's Festival Box
	[156779] = 2,	-- 19	New Life Festival Box
	[171731] = 1,	-- 20	Stupendous Jester's Festival Box
	[171327] = 2,	-- 20	New Life Festival Box
	[182494] = 2,	-- 21	New Life Festival Box
	[182494] = 2,	-- 21	New Life Festival Box
	[183873] = 1,	-- 21	Stupendous Jester's Festival Box
	[192368] = 2,	-- 22	New Life Festival Box
}

local EVENTQUESTIDS = {
	-- 	Witches Festival
	[5742] = 1, -- 16	The Witchmother's Bargain  also gained through Crown store/Quest starters/Events
		[6695] = 1, -- 21	Plucking the Crow
		[7228] = 1, -- 24	The Lord of Fear

	--	Jester's Festival
	[5941] = 1,	-- 17 The Jester's Festival  also gained through Crown store/Quest starters/Events
		[5921] = 1,	-- 17 Springtime Flair
		[5931] = 1,	-- 17 A Noble Guest
		[5937] = 1,	-- 17 Royal Revelry
		[6622] = 1,	-- 21 A Foe Most Porcine
		[6632] = 1,	-- 21 The King's Spoils
		[6640] = 1,	-- 21 Prankster's Carnival
		[6722] = 1,	-- 22 Getting the Band Together

	--	The New Life Festival
	[5879] = 1,	-- 16	The New Life Festival  also gained through Crown store/Quest starters/Events
	[6134] = 1,	-- 20	The New Life Festival  also gained through Crown store/Quest starters/Events
		[5811] = 1,	-- 16	Snow Bear Plunge
		[5835] = 1,	-- 16	The Trial of Five-Clawed Guile
		[5837] = 1,	-- 16	Lava Foot Stomp
		[5838] = 1,	-- 16	Mud Ball Merriment
		[5839] = 1,	-- 16	Signal Fire Sprint
		[5845] = 1,	-- 16	Castle Charm Challenge
		[5855] = 1,	-- 16	Fish Boon Feast
		[5856] = 1,	-- 16	Stonetooth Bash
		[6588] = 1,	-- 20	Old Life Observance
		[5779] = 1, -- 25	Icy Intrigue
		[7334] = 1, -- 25	Cold War
		[7346] = 1, -- 25	Food for New Life
		[7355] = 1, -- 25	The Dragon's Hoard
		[7361] = 1, -- 25	The Hunt for Dakoi
		[7362] = 1, -- 25	The Mudman
		[7364] = 1, -- 25	Betnihk's Boon
		[7365] = 1, -- 25	The Judgment of Garth
		[7366] = 1, -- 25	The Desert and the Sea

	--	Whitestrake's Mayhem
	[6014] = 1,	-- 17	Whitestrake's Mayhem  also gained through Crown store/Quest starters/Events

	--	Undaunted Celebration
	[6564] = 1,	-- 20	Glory of the Undaunted  also gained through Crown store/Quest starters/Events

	--	Zeal of Zenithar
	[6749] = 1,	-- 22	The Unrefusable Offer  also gained through Crown store/Quest starters/Events
		[6750] = 1,	-- 22	Honest Toil

	--	Annual Anniversary
	[5635] = 1,	-- 16	Ache for Cake
	[5936] = 1,	-- 17	Ache for Cake
	[6168] = 1,	-- 18	Ache for Cake
	[6370] = 1,	-- 19	Ache for Cake
	[6749] = 1,	-- 22	Ache for Cake
	[7191] = 1,	-- 24	For Cake's Sake  also gained through Crown store/Quest starters/Events
}
-------------------------------------------------------------------------------
-- 2. VARIABLES & HELPERS
-------------------------------------------------------------------------------
local vaultCurrent, vaultRecent, vaultArchive, eventorSettings
local dailysReset, dailysReseted, todaysYear, todaysDate

local function EventorLog(message)
	if eventorSettings and eventorSettings.showLootFeed then
		d("|cFFFF00[" .. ADDON .. "]|r " .. message)
	end
end

local function updateDailyTimes()
	local nextDailyReset = math.floor((GetTimeStamp() + GetTimeUntilNextDailyLoginRewardClaimS() + 30) / 60) * 60
	dailysReset = nextDailyReset
	dailysReseted = nextDailyReset - 86400
	todaysYear = tostring(os.date("%Y", dailysReseted))
	todaysDate = tonumber(os.date("%Y%m%d", dailysReseted))
end

local function GetVaultByYear(year)
	local yNum = tonumber(year)
	local curY = tonumber(todaysYear)
	if yNum == curY then return vaultCurrent end
	if yNum >= curY - 2 then return vaultRecent end
	return vaultArchive
end

local function DeepCopy(orig)
	local orig_type = type(orig)
	local copy
	if orig_type == 'table' then
		copy = {}
		for orig_key, orig_value in next, orig, nil do copy[DeepCopy(orig_key)] = DeepCopy(orig_value) end
	else copy = orig end
	return copy
end

-------------------------------------------------------------------------------
-- 3. MIGRATION
-------------------------------------------------------------------------------
local function ScanAndMigrate(node)
    for key, value in pairs(node) do
        if type(value) == "table" then
            local itemId = tonumber(key)
            
            -- Check for event boxes OR our currency index 9
            if itemId and (EVENTLOOT[itemId] or itemId == CURRENCY_ID) then
                for subKey, subValue in pairs(value) do
                    local nKey = tonumber(subKey)
                    if nKey and nKey > 20100000 then -- Valid Date
                        local yNum = math.floor(nKey / 10000)
                        local yStr = tostring(yNum)
                        local vault = GetVaultByYear(yNum)
                        
                        vault[yStr] = vault[yStr] or {}
                        vault[yStr][itemId] = vault[yStr][itemId] or { [0] = 0 }
                        
                        -- Move the data into the new vault
                        vault[yStr][itemId][nKey] = subValue
                        
                        -- Update Yearly Totals
                        if EVENTLOOT[itemId] == 1 then
                            vault[yStr][itemId][0] = (vault[yStr][itemId][0] or 0) + 1
                            vault[yStr][1] = (vault[yStr][1] or 0) + 1
                        else
                            -- This handles both Repeatable Boxes and Currency (9)
                            vault[yStr][itemId][0] = (vault[yStr][itemId][0] or 0) + subValue
                            -- Index 3 is for Currency, Index 2 is for Boxes
                            local totalIndex = (itemId == CURRENCY_ID) and 3 or 2
                            vault[yStr][totalIndex] = (vault[yStr][totalIndex] or 0) + subValue
                        end
                    end
                end
            else
                -- Dive deeper into tables, but skip raw numbers to avoid crashes
                ScanAndMigrate(value)
            end
        end
    end
end

-------------------------------------------------------------------------------
-- 4. PUBLIC API SERVICES
-------------------------------------------------------------------------------
function LibEventor:IsEventActive()
    if not vaultCurrent[todaysYear] then return false end
    return vaultCurrent[todaysYear].lastResetSeen == dailysReseted
end

function LibEventor:GetCurrencyAmountByDate(year, date)
    local yStr = tostring(year)
    local vault = GetVaultByYear(year)
    
    -- Using the hardcoded 9 (CURRENCY_ID) ensures we see the bars
    if not vault or not vault[yStr] or not vault[yStr][CURRENCY_ID] then 
        return nil 
    end
    
    local amount = vault[yStr][CURRENCY_ID][date]
    return amount -- This will now return 44900 for today
end

function LibEventor:GetTicketsToday()
    return self:GetCurrencyAmountByDate(todaysYear, todaysDate)
end

function LibEventor:SetEventActive(active)
    if active then
        vaultCurrent[todaysYear] = vaultCurrent[todaysYear] or {}
        vaultCurrent[todaysYear].lastResetSeen = dailysReseted
    end
end

-------------------------------------------------------------------------------
-- LOG HELPERS
-------------------------------------------------------------------------------
local function OpenStoreLink(linkData)
    -- linkData will look like "1:ext:crownstore:2"
    if string.find(linkData, "crownstore") then
        local tabIndex = tonumber(string.match(linkData, ":(%d+)$")) or 1
        
        -- Open the market scene to the specific tab
        if OnMarketShowGroup then
            OnMarketShowGroup(tabIndex)
        else
            SCENE_MANAGER:Show('market')
        end
        
        return true -- CRITICAL: Consumes the event so tooltips don't crash
    end
end

-------------------------------------------------------------------------------
-- HANDLERS
-------------------------------------------------------------------------------
local function OnLootReceived(_, _, itemLink, _, _, _, selfLoot, _, _, itemId)
    if not selfLoot or not EVENTLOOT[itemId] then return end

    -- Safety Shield (In case loot fires before Init)
    if not vaultCurrent or not todaysYear then 
        updateDailyTimes() 
        if not vaultCurrent then return end 
    end

    LibEventor:SetEventActive(true)

    -- Update the New Vault Structure
    vaultCurrent[todaysYear] = vaultCurrent[todaysYear] or {}
    vaultCurrent[todaysYear][itemId] = vaultCurrent[todaysYear][itemId] or { [0] = 0 }
    local itemTable = vaultCurrent[todaysYear][itemId]
    
    itemTable[0] = 1 + (itemTable[0] or 0) -- Yearly total

    if EVENTLOOT[itemId] == 1 then
        -- Logic 1: Glorious/Daily (Matches your "gained" style)
        itemTable[todaysDate] = GetTimeStamp()
        vaultCurrent[todaysYear][1] = 1 + (vaultCurrent[todaysYear][1] or 0)
        
        -- Style: [Item Link] gained (1st @ 2026)
        local msg = itemLink .. " gained (" .. zo_strformat("<<i:1>>", itemTable[0]) .. " @ " .. todaysYear .. ")"
        EventorLog(msg)
    else
        -- Logic 2: Repeatable (EXACTLY your original snippet)
        itemTable[todaysDate] = 1 + (itemTable[todaysDate] or 0)
        itemTable[-1] = GetTimeStamp()
        vaultCurrent[todaysYear][2] = 1 + (vaultCurrent[todaysYear][2] or 0)
        
        -- Style: 2nd [Item Link] today and it was 10th @ 2026
        local msg = zo_strformat("<<i:1>>", itemTable[todaysDate]) .. " " .. itemLink .. " today and it was " .. zo_strformat("<<i:1>>", itemTable[0]) .. " @ " .. todaysYear
        EventorLog(msg)
    end
    
    vaultCurrent[0] = 1 + (vaultCurrent[0] or 0) -- Grand Odometer
end

-------------------------------------------------------------------------------
-- QUEST HANDLER
-------------------------------------------------------------------------------
function OnQuestAdded(_, journalIndex, questName)
    local qId = GetJournalQuestId(journalIndex)
    if EVENTQUESTIDS[qId] then
        LibEventor:SetEventActive(true)
        EventorLog("Event Quest detected: " .. questName)
    end
end

-------------------------------------------------------------------------------
-- CURRENCY HANDLER
-------------------------------------------------------------------------------
function OnCurrencyUpdate(_, currencyType, _, newAmount, oldAmount, CurrencyChangeReason)
    -- 1. THE FIREWALL: Combined filter
    -- Trade Bars (9), only gains, and only from LOOT (Reason 0).
    -- This ignores the 100k+ login sync but catches the daily cake loot.
    if currencyType ~= CURRENCY_ID or newAmount <= oldAmount or CurrencyChangeReason ~= 0 then return end
    
    local gained = newAmount - oldAmount

    -- 2. Safety Shield
    if not vaultCurrent or not todaysYear or not todaysDate then updateDailyTimes() end
    if not vaultCurrent then return end

    LibEventor:SetEventActive(true)

    -- 3. Data Storage
    vaultCurrent[todaysYear] = vaultCurrent[todaysYear] or {}
    vaultCurrent[todaysYear][CURRENCY_ID] = vaultCurrent[todaysYear][CURRENCY_ID] or { [0] = 0 }
    local ec = vaultCurrent[todaysYear][CURRENCY_ID]
    
    ec[0] = (ec[0] or 0) + gained
    ec[todaysDate] = (ec[todaysDate] or 0) + gained
    vaultCurrent[todaysYear][3] = (vaultCurrent[todaysYear][3] or 0) + gained
    
    -- 4. ICON & LINK FORMATTING
    local iconPath = "esoui/art/currency/u49_tt_tradebars_64.dds"
    local iconMarkup = "|t24:24:" .. iconPath .. "|t"
    
    -- Link is wrapped only around the number 'gained'
    -- The icon is placed immediately after the link.
    local clickAmount = "|H1:ext:crownstore:2|h" .. gained .. "|h " .. iconMarkup
    
    local msg = clickAmount .. " Trade Bars gained (" .. ec[0] .. " @ " .. todaysYear .. ")"
    EventorLog(msg)
end

-------------------------------------------------------------------------------
-- 6. INITIALIZATION
-------------------------------------------------------------------------------
function LibEventor.Initialize()
    updateDailyTimes()

    -- Load SavedVars
    eventorSettings = ZO_SavedVars:NewAccountWide("Eventor_eventorSettings", 1, nil, { showLootFeed = true })
    vaultCurrent = ZO_SavedVars:NewAccountWide("Eventor_Vault_Current", 1, nil, {})
    vaultRecent  = ZO_SavedVars:NewAccountWide("Eventor_Vault_Recent", 1, nil, {})
    vaultArchive = ZO_SavedVars:NewAccountWide("Eventor_Vault_Archive", 1, nil, {})

    -- Register the Custom Link Handler for the Crown Store clicker
    LINK_HANDLER:RegisterCallback(LINK_HANDLER.LINK_MOUSE_UP_EVENT, OpenStoreLink)

    -- Run Migration if the old flat table exists
    if _G["Eventor_accountEventLootHistory"] then
        ScanAndMigrate(_G["Eventor_accountEventLootHistory"])
        _G["Eventor_accountEventLootHistory"] = nil -- The "Clean Sweep"
        EventorLog("History successfully migrated and organized.")
    end

    -- Event Registrations
    EVENT_MANAGER:RegisterForEvent(ADDON, EVENT_LOOT_RECEIVED, OnLootReceived)
    EVENT_MANAGER:RegisterForEvent(ADDON, EVENT_CURRENCY_UPDATE, OnCurrencyUpdate)
    EVENT_MANAGER:RegisterForEvent(ADDON, EVENT_QUEST_ADDED, OnQuestAdded)
		LINK_HANDLER:RegisterCallback(LINK_HANDLER.LINK_MOUSE_UP_EVENT, OpenStoreLink)
    LINK_HANDLER:RegisterCallback(LINK_HANDLER.LINK_MOUSE_ENTER_EVENT, OpenStoreLink)
end

function LibEventor.OnAddOnLoaded(_, addonName)
    if addonName == ADDON then
        EVENT_MANAGER:UnregisterForEvent(ADDON, EVENT_ADD_ON_LOADED)
        LibEventor.Initialize()
    end
end

EVENT_MANAGER:RegisterForEvent(ADDON, EVENT_ADD_ON_LOADED, LibEventor.OnAddOnLoaded)