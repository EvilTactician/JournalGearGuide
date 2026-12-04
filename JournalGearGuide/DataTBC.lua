-- The Burning Crusade's gear for JournalGearGuide, generated from the realm's world database (tools/extract_tbc.py,
-- tools/gen.py tbc). Don't edit by hand. Loaded after Engine.lua and Extras.lua: instances, tokens, notes and
-- the enchants' and items' details go into the Classic tables (their ids don't overlap); the items, hand-picked
-- lists, enchant choices, gems and consumables are the TBC list's own (itemsTBC, curatedTBC, ...).
--   items and sources as in Data.lua, plus: V ..., Badges of Justice; P ..., arena points, personal rating,
--   arena season (0: honor gear); Q ..., 0, 0, 0, faction, standing (the reputation it needs)
--   heroic instances: heroic = true, keys = { Alliance's key, Horde's key } (0: none), quest = quest it needs
--   sockets[id] = { colour, ... (1 meta, 2 red, 4 yellow, 8 blue), bonus = enchant }

local G = JournalGearGuide
if not (G and G.instances and G.enchantStats) then return end

G.FACTIONS[922] = "Tranquillien"
G.FACTIONS[932] = "The Aldor"
G.FACTIONS[933] = "The Consortium"
G.FACTIONS[934] = "The Scryers"
G.FACTIONS[935] = "The Sha'tar"
G.FACTIONS[941] = "The Mag'har"
G.FACTIONS[942] = "Cenarion Expedition"
G.FACTIONS[946] = "Honor Hold"
G.FACTIONS[947] = "Thrallmar"
G.FACTIONS[967] = "The Violet Eye"
G.FACTIONS[970] = "Sporeggar"
G.FACTIONS[978] = "Kurenai"
G.FACTIONS[989] = "Keepers of Time"
G.FACTIONS[990] = "The Scale of the Sands"
G.FACTIONS[1011] = "Lower City"
G.FACTIONS[1012] = "Ashtongue Deathsworn"
G.FACTIONS[1015] = "Netherwing"
G.FACTIONS[1031] = "Sha'tari Skyguard"
G.FACTIONS[1038] = "Ogri'la"
G.FACTIONS[1077] = "Shattered Sun Offensive"

G.instances[269] = { name = "The Black Morass", raid = false, players = 5, stage = 8, level = 70, map = 269 }
G.instances[532] = { name = "Karazhan", raid = true, players = 10, stage = 8, level = 70, map = 532 }
G.instances[534] = { name = "Hyjal Summit", raid = true, players = 25, stage = 10, level = 70, map = 534 }
G.instances[540] = { name = "The Shattered Halls", raid = false, players = 5, stage = 8, level = 69, map = 540 }
G.instances[542] = { name = "The Blood Furnace", raid = false, players = 5, stage = 8, level = 61, map = 542 }
G.instances[543] = { name = "Hellfire Ramparts", raid = false, players = 5, stage = 8, level = 60, map = 543 }
G.instances[544] = { name = "Magtheridon's Lair", raid = true, players = 25, stage = 8, level = 70, map = 544 }
G.instances[545] = { name = "The Steamvault", raid = false, players = 5, stage = 8, level = 68, map = 545 }
G.instances[546] = { name = "The Underbog", raid = false, players = 5, stage = 8, level = 63, map = 546 }
G.instances[547] = { name = "The Slave Pens", raid = false, players = 5, stage = 8, level = 62, map = 547 }
G.instances[548] = { name = "Serpentshrine Cavern", raid = true, players = 25, stage = 9, level = 70, map = 548 }
G.instances[550] = { name = "Tempest Keep", raid = true, players = 25, stage = 9, level = 70, map = 550 }
G.instances[552] = { name = "The Arcatraz", raid = false, players = 5, stage = 8, level = 70, map = 552 }
G.instances[553] = { name = "The Botanica", raid = false, players = 5, stage = 8, level = 70, map = 553 }
G.instances[554] = { name = "The Mechanar", raid = false, players = 5, stage = 8, level = 70, map = 554 }
G.instances[555] = { name = "Shadow Labyrinth", raid = false, players = 5, stage = 8, level = 69, map = 555 }
G.instances[556] = { name = "Sethekk Halls", raid = false, players = 5, stage = 8, level = 67, map = 556 }
G.instances[557] = { name = "Mana-Tombs", raid = false, players = 5, stage = 8, level = 64, map = 557 }
G.instances[558] = { name = "Auchenai Crypts", raid = false, players = 5, stage = 8, level = 65, map = 558 }
G.instances[560] = { name = "Old Hillsbrad Foothills", raid = false, players = 5, stage = 8, level = 66, map = 560 }
G.instances[564] = { name = "Black Temple", raid = true, players = 25, stage = 10, level = 70, map = 564 }
G.instances[565] = { name = "Gruul's Lair", raid = true, players = 25, stage = 8, level = 70, map = 565 }
G.instances[568] = { name = "Zul'Aman", raid = true, players = 10, stage = 9, level = 70, map = 568 }
G.instances[580] = { name = "Sunwell Plateau", raid = true, players = 25, stage = 12, level = 70, map = 580 }
G.instances[585] = { name = "Magisters' Terrace", raid = false, players = 5, stage = 12, level = 70, map = 585 }
G.instances[10269] = { name = "The Black Morass (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 269, heroic = true, keys = { 30635, 30635 }, quest = 10285 }
G.instances[10540] = { name = "The Shattered Halls (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 540, heroic = true, keys = { 30622, 30637 }, quest = 0 }
G.instances[10542] = { name = "The Blood Furnace (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 542, heroic = true, keys = { 30622, 30637 }, quest = 0 }
G.instances[10543] = { name = "Hellfire Ramparts (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 543, heroic = true, keys = { 30622, 30637 }, quest = 0 }
G.instances[10545] = { name = "The Steamvault (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 545, heroic = true, keys = { 30623, 30623 }, quest = 0 }
G.instances[10546] = { name = "The Underbog (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 546, heroic = true, keys = { 30623, 30623 }, quest = 0 }
G.instances[10547] = { name = "The Slave Pens (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 547, heroic = true, keys = { 30623, 30623 }, quest = 0 }
G.instances[10552] = { name = "The Arcatraz (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 552, heroic = true, keys = { 30634, 30634 }, quest = 0 }
G.instances[10553] = { name = "The Botanica (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 553, heroic = true, keys = { 30634, 30634 }, quest = 0 }
G.instances[10554] = { name = "The Mechanar (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 554, heroic = true, keys = { 30634, 30634 }, quest = 0 }
G.instances[10555] = { name = "Shadow Labyrinth (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 555, heroic = true, keys = { 30633, 30633 }, quest = 0 }
G.instances[10556] = { name = "Sethekk Halls (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 556, heroic = true, keys = { 30633, 30633 }, quest = 0 }
G.instances[10557] = { name = "Mana-Tombs (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 557, heroic = true, keys = { 30633, 30633 }, quest = 0 }
G.instances[10558] = { name = "Auchenai Crypts (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 558, heroic = true, keys = { 30633, 30633 }, quest = 0 }
G.instances[10560] = { name = "Old Hillsbrad Foothills (Heroic)", raid = false, players = 5, stage = 8, level = 70, map = 560, heroic = true, keys = { 30635, 30635 }, quest = 10277 }
G.instances[10585] = { name = "Magisters' Terrace (Heroic)", raid = false, players = 5, stage = 12, level = 70, map = 585, heroic = true, keys = { 0, 0 }, quest = 11492 }

-- heroic keys: keyItems[id] = { name, faction, standing }
G.keyItems = {
	[30622] = { "Flamewrought Key", 946, 6 },
	[30623] = { "Reservoir Key", 942, 6 },
	[30633] = { "Auchenai Key", 1011, 6 },
	[30634] = { "Warpforged Key", 935, 6 },
	[30635] = { "Key of Time", 989, 6 },
	[30637] = { "Flamewrought Key", 947, 6 },
}

G.itemsTBC = {
	[13503] = { "Alchemist's Stone", 12, 711, 90, 0, 4, 1503, 0, 1, { agi = 15, int = 15, spi = 15, sta = 15, str = 15 }, { { "X", "Crafted: Alchemy", 171, 350, 8, "recipe sold by Almaador (Revered)", 0, 1 } }, 171, 350 },
	[21846] = { "Spellfire Belt", 6, 401, 105, 70, 4, 1503, 0, 0, { arcane = 50, armor = 100, fire = 50, int = 18, scrit = 18 }, { { "X", "Crafted: Tailoring", 197, 355, 8, "recipe sold by Gidge Spellweaver", 0, 1 } } },
	[21847] = { "Spellfire Gloves", 10, 401, 105, 70, 4, 1503, 0, 0, { arcane = 50, armor = 111, fire = 50, int = 10, scrit = 23 }, { { "X", "Crafted: Tailoring", 197, 365, 8, "recipe sold by Gidge Spellweaver", 0, 1 } } },
	[21848] = { "Spellfire Robe", 20, 401, 105, 70, 4, 1503, 0, 0, { arcane = 72, armor = 178, fire = 72, int = 17, scrit = 28 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Pathaleon the Calculator in The Mechanar (Heroic)", 10554, 1 } } },
	[21859] = { "Imbued Netherweave Pants", 7, 401, 106, 67, 3, 1503, 0, 0, { armor = 126, int = 26, mp5 = 13, sp = 30, sta = 39 }, { { "X", "Crafted: Tailoring", 197, 340, 8, "recipe sold by Zurai", 0 } } },
	[21860] = { "Imbued Netherweave Boots", 8, 401, 109, 69, 3, 1503, 0, 0, { armor = 102, int = 21, mp5 = 10, sp = 23, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 350, 8, "recipe sold by Zurai", 0 } } },
	[21861] = { "Imbued Netherweave Robe", 20, 401, 114, 70, 3, 1503, 0, 0, { armor = 155, int = 28, mp5 = 14, sp = 33, sta = 42 }, { { "X", "Crafted: Tailoring", 197, 360, 8, "recipe sold by Arrond", 0 } } },
	[21869] = { "Frozen Shadoweave Shoulders", 3, 401, 105, 70, 4, 1503, 0, 0, { armor = 133, frost = 50, int = 15, shadow = 50, sta = 21 }, { { "X", "Crafted: Tailoring", 197, 355, 8, "recipe sold by Andrion Darkspinner", 0, 1 } } },
	[21870] = { "Frozen Shadoweave Boots", 8, 401, 105, 70, 4, 1503, 0, 0, { armor = 122, frost = 57, int = 9, shadow = 57, sta = 15 }, { { "X", "Crafted: Tailoring", 197, 365, 8, "recipe sold by Andrion Darkspinner", 0, 1 } } },
	[21871] = { "Frozen Shadoweave Robe", 20, 401, 105, 70, 4, 1503, 0, 0, { armor = 178, frost = 72, int = 20, shadow = 72, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe sold by Andrion Darkspinner", 0, 1 } } },
	[21873] = { "Primal Mooncloth Belt", 6, 401, 115, 70, 4, 1503, 0, 0, { armor = 109, int = 12, mp5 = 10, sp = 43, spi = 11 }, { { "X", "Crafted: Tailoring", 197, 355, 8, "recipe sold by Nasmara Moonsong", 0, 1 } } },
	[21874] = { "Primal Mooncloth Shoulders", 3, 401, 105, 70, 4, 1503, 0, 0, { armor = 133, int = 16, mp5 = 9, sp = 49, spi = 15 }, { { "X", "Crafted: Tailoring", 197, 365, 8, "recipe sold by Nasmara Moonsong", 0, 1 } } },
	[21875] = { "Primal Mooncloth Robe", 20, 401, 120, 70, 4, 1503, 0, 1, { armor = 202, int = 20, mp5 = 13, sp = 64, spi = 20 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe sold by Nasmara Moonsong", 0, 1 } } },
	[23517] = { "Felsteel Gloves", 10, 404, 114, 70, 3, 3, 0, 0, { armor = 943, def = 25, sta = 27 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "recipe drops from Auchenai Monk in Auchenai Crypts (Heroic) or Auchenai Monk in Auchenai Crypts", 10558 } } },
	[23518] = { "Felsteel Leggings", 7, 404, 114, 70, 3, 3, 0, 0, { armor = 1257, def = 33, sta = 39 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "recipe drops from Unchained Doombringer in The Arcatraz or Unchained Doombringer in The Arcatraz (Heroic)", 552 } } },
	[23523] = { "Khorium Pants", 7, 404, 114, 70, 3, 3, 0, 0, { armor = 1010, int = 28, mp5 = 14, sp = 33, sta = 42 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "from a recipe", 0 } } },
	[23525] = { "Khorium Boots", 8, 404, 115, 70, 3, 3, 0, 0, { armor = 800, int = 21, mp5 = 10, sp = 26, sta = 31 }, { { "X", "Crafted: Blacksmithing", 164, 365, 8, "from a recipe", 0 } } },
	[23532] = { "Gauntlets of the Iron Tower", 10, 404, 105, 70, 4, 3, 0, 0, { armor = 831, def = 20, sta = 30 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23535] = { "Helm of the Stalwart Defender", 1, 404, 105, 70, 4, 3, 0, 0, { armor = 1366, def = 23, sta = 47 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23537] = { "Black Felsteel Bracers", 9, 404, 105, 70, 4, 3, 0, 0, { armor = 581, crit = 22, sta = 15, str = 26 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23538] = { "Bracers of the Green Fortress", 9, 404, 105, 70, 4, 3, 0, 0, { armor = 581, def = 17, dodge = 10, sta = 39 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23540] = { "Felsteel Longblade", 13, 207, 105, 70, 4, 399, 0, 0, { agi = 26, speed = 2.2, sta = 15, wdps = 83.4 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23541] = { "Khorium Champion", 17, 208, 105, 70, 4, 7, 0, 0, { hit = 37, speed = 3.3, str = 50, wdps = 108.5 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23542] = { "Fel Edged Battleaxe", 13, 200, 105, 70, 4, 71, 0, 0, { crit = 21, hit = 14, speed = 2.2, wdps = 83.4 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23543] = { "Felsteel Reaper", 17, 201, 105, 70, 4, 71, 0, 0, { ap = 112, crit = 30, speed = 3.4, wdps = 108.5 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23544] = { "Runic Hammer", 13, 204, 105, 70, 4, 1115, 0, 0, { ap = 50, speed = 2.4, sta = 16, wdps = 83.5 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23546] = { "Fel Hardened Maul", 17, 205, 105, 70, 4, 1091, 0, 0, { crit = 21, speed = 3.3, sta = 46, str = 50, wdps = 108.5 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23554] = { "Eternium Runed Blade", 21, 215, 105, 70, 4, 1501, 0, 0, { int = 19, scrit = 21, sp = 168, speed = 1.7, wdps = 41.5 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23555] = { "Dirge", 13, 215, 105, 70, 4, 1501, 0, 0, { ap = 40, crit = 20, speed = 1.4, wdps = 83.2 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23556] = { "Hand of Eternity", 21, 204, 105, 70, 4, 1115, 0, 0, { int = 20, mp5 = 9, sp = 168, speed = 1.9, wdps = 43.9 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23565] = { "Embrace of the Twisting Nether", 5, 403, 146, 70, 4, 71, 0, 0, { ap = 84, armor = 1022, crit = 35, int = 27, mp5 = 13, sta = 56 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[23748] = { "Ornate Khorium Rifle", 26, 203, 115, 70, 3, 13, 0, 0, { agi = 14, hit = 13, speed = 3.1, wdps = 66.5 }, { { "X", "Crafted: Engineering", 202, 375, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[23828] = { "Gnomish Power Goggles", 1, 401, 95, 0, 4, 1503, 0, 0, { armor = 132, crit = 28, int = 21, sp = 59 }, { { "X", "Crafted: Engineering", 202, 375, 8, "from a trainer", 0, 1 } }, 202, 375 },
	[23829] = { "Gnomish Battle Goggles", 1, 402, 95, 0, 4, 1103, 0, 0, { ap = 100, armor = 249, crit = 28, sta = 21 }, { { "X", "Crafted: Engineering", 202, 375, 8, "from a trainer", 0, 1 } }, 202, 375 },
	[24020] = { "Shadowrend Longblade", 13, 207, 85, 60, 3, 399, 0, 0, { ap = 22, crit = 12, speed = 2.6, sta = 12, wdps = 52.9 }, { { "D", 543, 0.2, "Watchkeeper Gargolmar" } } },
	[24021] = { "Light-Touched Breastplate", 5, 404, 85, 60, 3, 3, 0, 0, { armor = 873, int = 25, mp5 = 6, sta = 25, str = 26 }, { { "D", 543, 0.2, "Watchkeeper Gargolmar" } } },
	[24022] = { "Scale Leggings of the Skirmisher", 7, 403, 85, 60, 3, 71, 0, 0, { agi = 22, ap = 32, armor = 429, int = 15, sta = 24 }, { { "D", 543, 0.2, "Watchkeeper Gargolmar" } } },
	[24023] = { "Bracers of Finesse", 9, 402, 85, 60, 3, 1103, 0, 0, { agi = 18, ap = 28, armor = 99, sta = 16 }, { { "D", 543, 0.2, "Watchkeeper Gargolmar" } } },
	[24024] = { "Pauldrons of Arcane Rage", 3, 401, 85, 60, 3, 1503, 0, 0, { armor = 88, int = 18, sp = 27, spi = 12, sta = 18 }, { { "D", 543, 0.2, "Watchkeeper Gargolmar" } } },
	[24044] = { "Hellreaver", 17, 206, 85, 60, 3, 1031, 0, 0, { crit = 25, speed = 3.4, sta = 27, str = 30, wdps = 68.8 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24045] = { "Band of Renewal", 11, 400, 85, 60, 3, 1503, 0, 0, { int = 14, sp = 15, spi = 12, sta = 13 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24046] = { "Kilt of Rolling Thunders", 7, 403, 85, 60, 3, 64, 0, 0, { armor = 429, int = 19, mp5 = 9, sp = 16, sta = 27 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24063] = { "Shifting Sash of Midnight", 6, 402, 85, 60, 3, 1103, 0, 0, { agi = 15, ap = 28, armor = 127, sta = 19 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24064] = { "Ironsole Clompers", 8, 404, 85, 60, 3, 3, 0, 0, { armor = 600, def = 19, sta = 19, str = 14 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24069] = { "Crystalfire Staff", 17, 210, 85, 60, 3, 1493, 0, 0, { int = 34, scrit = 16, sp = 46, speed = 2.1, sta = 34, wdps = 57.3 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24073] = { "Garrote-String Necklace", 2, 400, 85, 60, 3, 1503, 0, 0, { ap = 36, crit = 14, sta = 16 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24083] = { "Lifegiver Britches", 7, 401, 85, 60, 3, 1503, 0, 0, { armor = 103, int = 25, sp = 23, spi = 12, sta = 16 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24088] = { "Delicate Eternium Ring", 11, 400, 101, 70, 3, 1503, 0, 0, { agi = 25, dodge = 16, sta = 15 }, { { "X", "Crafted: Jewelcrafting", 755, 355, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24090] = { "Bloodstained Ravager Gauntlets", 10, 403, 85, 60, 3, 71, 0, 0, { agi = 13, ap = 26, armor = 307, int = 14, sta = 19 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24091] = { "Tenacious Defender", 6, 404, 85, 60, 3, 3, 0, 0, { agi = 14, armor = 491, sta = 19, str = 15 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24094] = { "Heart Fire Warhammer", 17, 205, 85, 60, 3, 1091, 0, 0, { int = 19, mp5 = 5, sp = 12, speed = 2.2, sta = 23, str = 19, wdps = 68.9 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24096] = { "Heartblood Prayer Beads", 2, 400, 85, 60, 3, 1503, 0, 0, { int = 15, mp5 = 5, sp = 16, sta = 15 }, { { "D", 543, 0.167, "Omor the Unscarred" } } },
	[24116] = { "Eye of the Night", 2, 400, 114, 70, 3, 1503, 0, 0, { scrit = 26, shit = 16, spen = 15 }, { { "X", "Crafted: Jewelcrafting", 755, 360, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24124] = { "Figurine - Felsteel Boar", 12, 400, 115, 70, 3, 1503, 0, 1, { ap = 68 }, { { "X", "Crafted: Jewelcrafting", 755, 370, 8, "recipe sold by Nakodu (Revered)", 0, 1 } } },
	[24125] = { "Figurine - Dawnstone Crab", 12, 400, 115, 70, 3, 1503, 0, 1, { def = 32 }, { { "X", "Crafted: Jewelcrafting", 755, 370, 8, "recipe sold by Quartermaster Urgronn (Revered)", 0, 1 } } },
	[24126] = { "Figurine - Living Ruby Serpent", 12, 400, 115, 70, 3, 1503, 0, 1, { int = 23, sta = 33 }, { { "X", "Crafted: Jewelcrafting", 755, 370, 8, "recipe sold by Alurmi (Revered)", 0, 1 } } },
	[24127] = { "Figurine - Talasite Owl", 12, 400, 115, 70, 3, 1503, 0, 1, { mp5 = 18 }, { { "X", "Crafted: Jewelcrafting", 755, 370, 8, "recipe sold by Almaador (Revered)", 0, 1 } } },
	[24128] = { "Figurine - Nightseye Panther", 12, 400, 115, 70, 3, 1503, 0, 1, { ap = 54 }, { { "X", "Crafted: Jewelcrafting", 755, 370, 8, "recipe sold by Fedryen Swiftspear (Revered)", 0, 1 } } },
	[24150] = { "Mok'Nathal Wildercloak", 16, 401, 85, 60, 3, 1503, 0, 0, { armor = 59, sta = 21 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24151] = { "Mok'Nathal Clan Ring", 11, 400, 85, 60, 3, 1503, 0, 0, { armor = 180, sta = 16 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24154] = { "Witching Band", 11, 400, 85, 60, 3, 1503, 0, 0, { int = 14, sp = 21, sta = 16 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24155] = { "Ursol's Claw", 17, 210, 85, 60, 3, 1493, 0, 0, { agi = 27, fap = 197, speed = 3, sta = 27, str = 28, wdps = 57.3 }, { { "C", 10543, 0.1, "Reinforced Fel Iron Chest" }, { "C", 543, 0.1, "Reinforced Fel Iron Chest" } } },
	[24250] = { "Bracers of Havok", 9, 401, 112, 69, 3, 1503, 0, 0, { armor = 67, int = 12, sp = 30 }, { { "X", "Crafted: Tailoring", 197, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24252] = { "Cloak of the Black Void", 16, 401, 112, 69, 3, 1503, 0, 0, { armor = 76, int = 11, sp = 35 }, { { "X", "Crafted: Tailoring", 197, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24253] = { "Cloak of Eternity", 16, 401, 112, 69, 3, 1503, 0, 0, { armor = 76, def = 23, sta = 36 }, { { "X", "Crafted: Tailoring", 197, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24254] = { "White Remedy Cape", 16, 401, 112, 69, 3, 1503, 0, 0, { armor = 76, mp5 = 9, sp = 32 }, { { "X", "Crafted: Tailoring", 197, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24256] = { "Girdle of Ruination", 6, 401, 105, 70, 4, 1503, 0, 0, { armor = 100, int = 13, scrit = 20, sp = 39, sta = 18 }, { { "X", "Crafted: Tailoring", 197, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24258] = { "Resolute Cape", 16, 401, 105, 70, 4, 1503, 0, 0, { armor = 349, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24259] = { "Vengeance Wrap", 16, 401, 105, 70, 4, 1503, 0, 0, { ap = 52, armor = 89, crit = 23 }, { { "X", "Crafted: Tailoring", 197, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24260] = { "Manaweave Cloak", 16, 401, 105, 70, 4, 1503, 0, 0, { armor = 89, int = 20, mp5 = 10, spi = 21 }, { { "X", "Crafted: Tailoring", 197, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24261] = { "Whitemend Pants", 7, 401, 105, 70, 4, 1503, 0, 0, { armor = 156, int = 21, mp5 = 14, sp = 33, sta = 21 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Dalliah the Doomsayer in The Arcatraz or Dalliah the Doomsayer in The Arcatraz (Heroic)", 552 } } },
	[24262] = { "Spellstrike Pants", 7, 401, 105, 70, 4, 1503, 0, 0, { armor = 156, int = 8, scrit = 26, shit = 22, sp = 46, sta = 12 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Murmur in Shadow Labyrinth (Heroic) or Murmur in Shadow Labyrinth", 10555 } } },
	[24263] = { "Battlecast Pants", 7, 401, 105, 70, 4, 1503, 0, 0, { armor = 156, int = 27, sp = 46, sta = 42 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Thorngrin the Tender in The Botanica or Thorngrin the Tender in The Botanica (Heroic)", 553 } } },
	[24264] = { "Whitemend Hood", 1, 401, 105, 70, 4, 1503, 0, 0, { armor = 145, int = 15, mp5 = 14, sp = 42, sta = 15 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Warp Splinter in The Botanica or Warp Splinter in The Botanica (Heroic)", 553 } } },
	[24266] = { "Spellstrike Hood", 1, 401, 105, 70, 4, 1503, 0, 0, { armor = 145, int = 12, scrit = 24, shit = 16, sp = 46, sta = 16 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe drops from Grand Warlock Nethekurse in The Shattered Halls or Grand Warlock Nethekurse in The Shattered Halls (Heroic)", 540 } } },
	[24356] = { "Wastewalker Shiv", 13, 215, 91, 62, 3, 1501, 0, 1, { ap = 28, hit = 12, speed = 1.8, sta = 12, wdps = 55.3 }, { { "D", 547, 0.2, "Mennu the Betrayer" } } },
	[24357] = { "Vest of Living Lightning", 5, 403, 91, 62, 3, 71, 0, 0, { armor = 523, int = 15, mp5 = 8, sp = 18, sta = 12 }, { { "D", 547, 0.2, "Mennu the Betrayer" } } },
	[24359] = { "Princely Reign Leggings", 7, 401, 91, 62, 3, 1503, 0, 0, { armor = 110, int = 28, shit = 18, sp = 33, spi = 12, sta = 18 }, { { "D", 547, 0.2, "Mennu the Betrayer" } } },
	[24360] = { "Tracker's Belt", 6, 403, 91, 62, 3, 71, 0, 0, { ap = 42, armor = 294, crit = 21, hit = 14, sta = 21 }, { { "D", 547, 0.2, "Mennu the Betrayer" } } },
	[24361] = { "Spellfire Longsword", 21, 207, 91, 62, 3, 399, 0, 0, { int = 14, shit = 10, sp = 56, speed = 2.2, sta = 15, wdps = 41.5 }, { { "D", 547, 0.2, "Mennu the Betrayer" } } },
	[24362] = { "Spore-Soaked Vaneer", 16, 401, 91, 62, 3, 1503, 0, 0, { armor = 63, int = 15, scrit = 11, sp = 19, sta = 15 }, { { "D", 547, 0.2, "Quagmirran" } } },
	[24363] = { "Unscarred Breastplate", 5, 404, 91, 62, 3, 3, 0, 0, { agi = 21, armor = 932, sta = 23, str = 26 }, { { "D", 547, 0.2, "Quagmirran" } } },
	[24364] = { "Azureplate Greaves", 7, 404, 91, 62, 3, 3, 0, 0, { armor = 815, int = 26, mp5 = 8, sta = 27, str = 33 }, { { "D", 547, 0.2, "Quagmirran" } } },
	[24365] = { "Deft Handguards", 10, 402, 91, 62, 3, 1103, 0, 0, { ap = 52, armor = 149, crit = 12, sta = 18 }, { { "D", 547, 0.2, "Quagmirran" } } },
	[24366] = { "Scorpid-Sting Mantle", 3, 403, 91, 62, 3, 71, 0, 0, { agi = 21, ap = 30, armor = 392, mp5 = 8, sta = 12 }, { { "D", 547, 0.2, "Quagmirran" } } },
	[24378] = { "Coilfang Hammer of Renewal", 21, 204, 91, 62, 3, 1115, 0, 0, { int = 13, sp = 56, speed = 2.4, spi = 12, sta = 10, wdps = 41.4 }, { { "D", 547, 0.2, "Rokmar the Crackler" } } },
	[24379] = { "Bogstrok Scale Cloak", 16, 401, 91, 62, 3, 1503, 0, 0, { armor = 271, def = 16, sta = 22 }, { { "D", 547, 0.2, "Rokmar the Crackler" } } },
	[24380] = { "Calming Spore Reed", 26, 219, 91, 62, 3, 400, 0, 0, { int = 8, sp = 11, speed = 1.6, spi = 9, wdps = 96.9 }, { { "D", 547, 0.2, "Rokmar the Crackler" } } },
	[24381] = { "Coilfang Needler", 26, 218, 91, 62, 3, 13, 0, 0, { agi = 12, ap = 22, speed = 2.9, wdps = 53.6 }, { { "D", 547, 0.2, "Rokmar the Crackler" } } },
	[24384] = { "Diamond-Core Sledgemace", 21, 204, 88, 61, 3, 1115, 0, 0, { int = 14, mp5 = 6, sp = 51, speed = 2.5, sta = 12, wdps = 41.2 }, { { "D", 542, 0.2, "The Maker" } } },
	[24385] = { "Pendant of Battle-Lust", 2, 400, 88, 61, 3, 1503, 0, 0, { agi = 14, sta = 19, str = 19 }, { { "D", 542, 0.2, "The Maker" } } },
	[24387] = { "Ironblade Gauntlets", 10, 404, 88, 61, 3, 3, 0, 0, { agi = 14, armor = 564, hit = 6, sta = 19, str = 20 }, { { "D", 542, 0.2, "The Maker" } } },
	[24388] = { "Girdle of the Gale Storm", 6, 403, 88, 61, 3, 71, 0, 0, { armor = 285, int = 19, mp5 = 8, sp = 9, sta = 13 }, { { "D", 542, 0.2, "The Maker" } } },
	[24389] = { "Legion Blunderbuss", 26, 203, 88, 61, 3, 13, 0, 0, { agi = 9, ap = 24, speed = 3, wdps = 52.5 }, { { "D", 542, 0.2, "Broggok" } } },
	[24390] = { "Auslese's Light Channeler", 12, 400, 88, 61, 3, 1503, 0, 0, { sp = 32 }, { { "D", 542, 0.2, "Broggok" } } },
	[24391] = { "Kilt of the Night Strider", 7, 402, 88, 61, 3, 1103, 0, 0, { armor = 203, int = 26, mp5 = 8, sp = 18, spi = 8, sta = 21 }, { { "D", 542, 0.2, "Broggok" } } },
	[24392] = { "Arcing Bracers", 9, 401, 88, 61, 3, 1503, 0, 0, { armor = 53, int = 15, sp = 18, spi = 10, sta = 15 }, { { "D", 542, 0.2, "Broggok" } } },
	[24393] = { "Bloody Surgeon's Mitts", 10, 401, 88, 61, 3, 1503, 0, 0, { armor = 76, int = 20, sp = 16, spi = 12, sta = 10 }, { { "D", 542, 0.2, "Broggok" } } },
	[24394] = { "Warsong Howling Axe", 17, 201, 88, 61, 3, 71, 0, 0, { ap = 80, speed = 3.1, sta = 37, wdps = 70.3 }, { { "D", 542, 0.2, "Keli'dan the Breaker" } } },
	[24395] = { "Mindfire Waistband", 6, 401, 88, 61, 3, 1503, 0, 0, { armor = 68, int = 14, scrit = 11, sp = 21, spi = 8, sta = 10 }, { { "D", 542, 0.2, "Keli'dan the Breaker" } } },
	[24396] = { "Vest of Vengeance", 5, 402, 88, 61, 3, 1103, 0, 0, { agi = 27, ap = 42, armor = 232, hit = 11, sta = 18 }, { { "D", 542, 0.2, "Keli'dan the Breaker" } } },
	[24397] = { "Raiments of Divine Authority", 20, 401, 88, 61, 3, 1503, 0, 0, { armor = 122, int = 21, sp = 25, spi = 18, sta = 16 }, { { "D", 542, 0.2, "Keli'dan the Breaker" } } },
	[24398] = { "Mantle of the Dusk-Dweller", 3, 402, 88, 61, 3, 1103, 0, 0, { agi = 20, ap = 40, armor = 174, hit = 13, sta = 21 }, { { "D", 542, 0.2, "Keli'dan the Breaker" } } },
	[24450] = { "Manaspark Gloves", 10, 401, 94, 63, 3, 1503, 0, 0, { armor = 81, int = 14, shit = 15, sp = 16, spi = 10, sta = 14 }, { { "D", 546, 0.2, "Hungarfen" } } },
	[24451] = { "Lykul Bloodbands", 9, 403, 94, 63, 3, 71, 0, 0, { agi = 18, ap = 30, armor = 236, sta = 18 }, { { "D", 546, 0.2, "Hungarfen" } } },
	[24452] = { "Starlight Gauntlets", 10, 402, 94, 63, 3, 1103, 0, 0, { armor = 153, int = 21, sp = 25, spi = 8, sta = 10 }, { { "D", 546, 0.2, "Hungarfen" } } },
	[24453] = { "Zangartooth Shortblade", 21, 215, 94, 63, 3, 1501, 0, 0, { int = 14, shit = 12, sp = 61, speed = 1.5, sta = 13, wdps = 41.4 }, { { "D", 546, 0.2, "Swamplord Musel'ek" } } },
	[24454] = { "Cloak of Enduring Swiftness", 16, 401, 94, 63, 3, 1503, 0, 0, { agi = 12, armor = 64, dodge = 23, sta = 13 }, { { "D", 546, 0.2, "Swamplord Musel'ek" } } },
	[24455] = { "Tunic of the Nightwatcher", 5, 402, 94, 63, 3, 1103, 0, 0, { armor = 244, int = 21, sp = 26, spi = 18, sta = 27 }, { { "D", 546, 0.2, "Swamplord Musel'ek" } } },
	[24456] = { "Greaves of the Iron Guardian", 7, 404, 94, 63, 3, 3, 0, 0, { armor = 841, hit = 7, sta = 33, str = 32 }, { { "D", 546, 0.2, "Swamplord Musel'ek" } } },
	[24457] = { "Truth Bearer Shoulderguards", 3, 404, 94, 63, 3, 3, 0, 0, { armor = 721, int = 22, sta = 21, str = 17 }, { { "D", 546, 0.2, "Swamplord Musel'ek" } } },
	[24458] = { "Studded Girdle of Virtue", 6, 404, 94, 63, 3, 3, 0, 0, { armor = 540, int = 14, mp5 = 5, sta = 18, str = 19 }, { { "D", 546, 0.2, "Ghaz'an" } } },
	[24459] = { "Cloak of Healing Rays", 16, 401, 94, 63, 3, 1503, 0, 0, { armor = 64, int = 13, sp = 18, spi = 15, sta = 12 }, { { "D", 546, 0.2, "Ghaz'an" } } },
	[24460] = { "Talisman of Tenacity", 2, 400, 94, 63, 3, 1503, 0, 0, { sta = 30 }, { { "D", 546, 0.2, "Ghaz'an" } } },
	[24461] = { "Hatebringer", 17, 205, 94, 63, 3, 1091, 0, 0, { crit = 22, speed = 3.6, sta = 21, str = 25, wdps = 73.6 }, { { "D", 546, 0.2, "Ghaz'an" } } },
	[24462] = { "Luminous Pearls of Insight", 2, 400, 94, 63, 3, 1503, 0, 0, { int = 15, scrit = 11, sp = 25 }, { { "D", 546, 0.2, "Ghaz'an" } } },
	[24463] = { "Pauldrons of Brute Force", 3, 404, 94, 63, 3, 3, 0, 0, { armor = 721, def = 18, sta = 22, str = 16 }, { { "D", 546, 0.2, "The Black Stalker" } } },
	[24464] = { "The Stalker's Fangs", 13, 215, 94, 63, 3, 1501, 0, 0, { ap = 20, crit = 15, speed = 1.8, sta = 16, wdps = 56.7 }, { { "D", 546, 0.2, "The Black Stalker" } } },
	[24465] = { "Shamblehide Chestguard", 5, 403, 94, 63, 3, 71, 0, 0, { ap = 44, armor = 539, crit = 21, int = 19, sta = 16 }, { { "D", 546, 0.2, "The Black Stalker" } } },
	[24466] = { "Skulldugger's Leggings", 7, 402, 94, 63, 3, 1103, 0, 0, { ap = 40, armor = 214, dodge = 21, hit = 16, sta = 24 }, { { "D", 546, 0.2, "The Black Stalker" } } },
	[24481] = { "Robes of the Augurer", 20, 401, 94, 63, 3, 1503, 0, 0, { armor = 129, int = 18, sp = 28, spi = 11, sta = 18 }, { { "D", 546, 0.2, "The Black Stalker" } } },
	[24544] = { "Gladiator's Plate Chestpiece", 5, 404, 123, 70, 4, 1, 0, 0, { armor = 1547, crit = 30, hit = 12, sta = 49, str = 23 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24545] = { "Gladiator's Plate Helm", 1, 404, 123, 70, 4, 1, 0, 0, { armor = 1257, crit = 28, sta = 52, str = 30 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24546] = { "Gladiator's Plate Shoulders", 3, 404, 123, 70, 4, 1, 0, 0, { armor = 1160, crit = 23, sta = 45, str = 22 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[24547] = { "Gladiator's Plate Legguards", 7, 404, 123, 70, 4, 1, 0, 0, { armor = 1353, crit = 36, hit = 12, sta = 55, str = 40 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24549] = { "Gladiator's Plate Gauntlets", 10, 404, 123, 70, 4, 1, 0, 0, { armor = 967, crit = 26, sta = 42, str = 28 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[24550] = { "Gladiator's Greatsword", 17, 208, 123, 70, 4, 7, 0, 0, { crit = 35, hit = 20, speed = 3.6, sta = 48, str = 32, wdps = 118.6 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[24552] = { "Gladiator's Dreadweave Robe", 20, 401, 123, 70, 4, 256, 0, 0, { armor = 207, int = 19, sp = 36, sta = 57 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24553] = { "Gladiator's Dreadweave Hood", 1, 401, 123, 70, 4, 256, 0, 0, { armor = 168, int = 20, sp = 32, sta = 60 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24554] = { "Gladiator's Dreadweave Mantle", 3, 401, 123, 70, 4, 256, 0, 0, { armor = 155, int = 14, shit = 12, sp = 32, sta = 42 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[24555] = { "Gladiator's Dreadweave Leggings", 7, 401, 123, 70, 4, 256, 0, 0, { armor = 181, int = 30, sp = 49, sta = 60 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[24556] = { "Gladiator's Dreadweave Gloves", 10, 401, 123, 70, 4, 256, 0, 0, { armor = 129, int = 25, sp = 32, sta = 39 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[24557] = { "Gladiator's War Staff", 17, 210, 123, 70, 4, 1493, 0, 0, { int = 35, scrit = 36, shit = 21, sp = 199, speed = 2, sta = 48, wdps = 68.7 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[25503] = { "Flamehandler's Gloves", 10, 401, 90, 0, 2, 1503, 0, 0, { armor = 70, int = 11, shit = 16, sp = 19, spi = 10 }, { { "Q", 9391, "Marking the Path", 0, 8, 690, 62, 60, { 9391, "Marking the Path", 1, 0, 1 }, { 9498, "Falcon Watch", 1, 0, 3 }, 0 } } },
	[25504] = { "Pilgrim's Belt", 6, 402, 90, 0, 2, 1103, 0, 0, { agi = 16, ap = 32, armor = 121, hit = 16 }, { { "Q", 9391, "Marking the Path", 0, 8, 690, 62, 60, { 9391, "Marking the Path", 1, 0, 1 }, { 9498, "Falcon Watch", 1, 0, 3 }, 0 } } },
	[25525] = { "Zangar Epaulets", 3, 401, 96, 0, 2, 1503, 0, 0, { armor = 90, int = 12, shit = 17, sp = 20, spi = 12 }, { { "Q", 9709, "Stealing Back the Mushrooms", 0, 8, 0, 64, 61, { 9697, "Watcher Leesa'oh", 1, 0, 5 }, { 9697, "Watcher Leesa'oh", 1, 0, 5 }, 0 } } },
	[25540] = { "Dark Cloak of the Marsh", 16, 401, 94, 0, 3, 1503, 0, 0, { agi = 16, ap = 30, armor = 64, sta = 24 }, { { "Q", 9738, "Lost in Action", 0, 8, 0, 65, 62, { 9738, "Lost in Action", 1, 0, 1 }, { 9738, "Lost in Action", 1, 0, 1 }, 0 } } },
	[25544] = { "Zerid's Vintage Musket", 26, 203, 105, 0, 2, 13, 0, 0, { agi = 8, ap = 14, speed = 2.7, sta = 12, wdps = 54.1 }, { { "Q", 9900, "Gava'xi", 0, 8, 0, 67, 65, { 9900, "Gava'xi", 1, 0, 1 }, { 9900, "Gava'xi", 1, 0, 1 }, 0 } } },
	[25562] = { "Earthen Mark of Razing", 2, 400, 100, 0, 3, 1503, 0, 0, { agi = 23, ap = 20, hit = 13 }, { { "Q", 9853, "Gurok the Usurper", 0, 8, 0, 67, 64, { 9818, "The Underneath", 1, 0, 5 }, { 9818, "The Underneath", 1, 0, 5 }, 0 } } },
	[25578] = { "Caustic Feelers", 10, 402, 105, 0, 2, 1103, 0, 0, { agi = 19, ap = 36, armor = 152, sta = 28 }, { { "Q", 9878, "Solving the Problem", 0, 8, 0, 67, 64, { 9878, "Solving the Problem", 1, 0, 1 }, { 9878, "Solving the Problem", 1, 0, 1 }, 0 } } },
	[25619] = { "Glowing Crystal Insignia", 12, 400, 96, 0, 2, 1503, 0, 0, { sp = 26 }, { { "Q", 9839, "Overlord Gorefist", 0, 8, 1101, 64, 62, { 9835, "Ango'rosh Encroachment", 1, 0, 2 }, { 9839, "Overlord Gorefist", 1, 0, 1 }, 0 } } },
	[25620] = { "Ancient Crystal Talisman", 12, 400, 96, 0, 2, 1503, 0, 0, { sp = 26 }, { { "Q", 9847, "A Spirit Ally?", 0, 8, 0, 64, 60, { 9847, "A Spirit Ally?", 1, 0, 1 }, { 9846, "Spirits of the Feralfen", 1, 0, 2 }, 0 } } },
	[25628] = { "Ogre Mauler's Badge", 12, 400, 102, 0, 2, 1503, 0, 0, { ap = 48 }, { { "Q", 9916, "Bleeding Hollow Supply Crates", 0, 8, 690, 66, 64, { 9916, "Bleeding Hollow Supply Crates", 1, 0, 1 }, { 9888, "The Impotent Leader", 1, 0, 6 }, 0 } } },
	[25633] = { "Uniting Charm", 12, 400, 102, 0, 2, 1503, 0, 0, { ap = 48 }, { { "Q", 9924, "Corki's Gone Missing Again!", 0, 8, 1101, 66, 64, { 9923, "HELP!", 1, 0, 2 }, { 9924, "Corki's Gone Missing Again!", 1, 0, 1 }, 0 } } },
	[25634] = { "Oshu'gun Relic", 12, 400, 105, 0, 2, 1503, 0, 0, { sp = 28 }, { { "Q", 9900, "Gava'xi", 0, 8, 0, 67, 65, { 9900, "Gava'xi", 1, 0, 1 }, { 9900, "Gava'xi", 1, 0, 1 }, 0 } } },
	[25637] = { "Ethereal Sash", 6, 401, 105, 0, 2, 1503, 0, 0, { armor = 73, int = 19, shit = 18, sp = 15, spi = 12, sta = 19 }, { { "Q", 9900, "Gava'xi", 0, 8, 0, 67, 65, { 9900, "Gava'xi", 1, 0, 1 }, { 9900, "Gava'xi", 1, 0, 1 }, 0 } } },
	[25640] = { "Nesingwary Safari Stick", 26, 219, 103, 0, 3, 400, 0, 0, { scrit = 12, sp = 14, speed = 1.8, wdps = 113.1 }, { { "Q", 9852, "The Ultimate Bloodsport", 0, 8, 0, 68, 64, { 9789, "Clefthoof Mastery", 1, 0, 4 }, { 9789, "Clefthoof Mastery", 1, 0, 4 }, 0 } } },
	[25680] = { "Stylin' Purple Hat", 1, 402, 112, 69, 3, 1103, 0, 0, { agi = 48, armor = 232, sta = 45 }, { { "X", "Crafted: Leatherworking", 165, 350, 8, "recipe drops from Blackheart the Inciter in Shadow Labyrinth (Heroic) or Blackheart the Inciter in Shadow Labyrinth", 10555 } } },
	[25685] = { "Fel Leather Gloves", 10, 402, 106, 67, 3, 1103, 0, 0, { ap = 36, armor = 169, crit = 24, hit = 17 }, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe sold by Karaaz (Friendly)", 0 } } },
	[25686] = { "Fel Leather Boots", 8, 402, 112, 69, 3, 1103, 0, 0, { ap = 36, armor = 196, crit = 17, hit = 25 }, { { "X", "Crafted: Leatherworking", 165, 350, 8, "recipe sold by Karaaz (Honored)", 0 } } },
	[25687] = { "Fel Leather Leggings", 7, 402, 112, 69, 3, 1103, 0, 0, { ap = 52, armor = 249, crit = 25, hit = 25 }, { { "X", "Crafted: Leatherworking", 165, 350, 8, "recipe sold by Karaaz (Revered)", 0 } } },
	[25691] = { "Heavy Clefthoof Boots", 8, 402, 113, 69, 3, 1103, 0, 0, { armor = 394, def = 21, sta = 30 }, { { "X", "Crafted: Leatherworking", 165, 355, 8, "recipe sold by Fedryen Swiftspear (Friendly)", 0 } } },
	[25697] = { "Felstalker Bracers", 9, 403, 114, 70, 3, 71, 0, 0, { agi = 18, ap = 38, armor = 283, int = 11 }, { { "X", "Crafted: Leatherworking", 165, 360, 8, "recipe sold by Logistics Officer Ulrike (Honored)", 0 } } },
	[25701] = { "Breastplate of Retribution", 5, 404, 88, 0, 3, 3, 0, 0, { armor = 902, int = 22, sp = 27, sta = 33, str = 23 }, { { "Q", 9589, "The Blood is Life", 540, 8, 1101, 63, 59, { 9587, "Dark Tidings", 0, 0, 2 }, { 9589, "The Blood is Life", 1, 0, 1 }, 0 }, { "Q", 9590, "The Blood is Life", 540, 8, 690, 63, 59, { 9590, "The Blood is Life", 1, 0, 1 }, { 9588, "Dark Tidings", 0, 0, 2 }, 0 } } },
	[25702] = { "Scaled Legs of Ruination", 7, 403, 88, 0, 3, 71, 0, 0, { armor = 444, int = 23, scrit = 22, sp = 27, sta = 33 }, { { "Q", 9589, "The Blood is Life", 540, 8, 1101, 63, 59, { 9587, "Dark Tidings", 0, 0, 2 }, { 9589, "The Blood is Life", 1, 0, 1 }, 0 }, { "Q", 9590, "The Blood is Life", 540, 8, 690, 63, 59, { 9590, "The Blood is Life", 1, 0, 1 }, { 9588, "Dark Tidings", 0, 0, 2 }, 0 } } },
	[25710] = { "Moonkin Headdress", 1, 402, 88, 0, 3, 1103, 0, 0, { armor = 188, int = 20, scrit = 19, sp = 23, spi = 20, sta = 30 }, { { "Q", 9589, "The Blood is Life", 540, 8, 1101, 63, 59, { 9587, "Dark Tidings", 0, 0, 2 }, { 9589, "The Blood is Life", 1, 0, 1 }, 0 }, { "Q", 9590, "The Blood is Life", 540, 8, 690, 63, 59, { 9590, "The Blood is Life", 1, 0, 1 }, { 9588, "Dark Tidings", 0, 0, 2 }, 0 } } },
	[25711] = { "Deadly Borer Leggings", 7, 401, 88, 0, 3, 1503, 0, 0, { armor = 106, int = 23, scrit = 22, sp = 27, spi = 15, sta = 21 }, { { "Q", 9589, "The Blood is Life", 540, 8, 1101, 63, 59, { 9587, "Dark Tidings", 0, 0, 2 }, { 9589, "The Blood is Life", 1, 0, 1 }, 0 }, { "Q", 9590, "The Blood is Life", 540, 8, 690, 63, 59, { 9590, "The Blood is Life", 1, 0, 1 }, { 9588, "Dark Tidings", 0, 0, 2 }, 0 } } },
	[25712] = { "Perfectly Balanced Cape", 16, 401, 88, 0, 3, 1503, 0, 0, { agi = 15, ap = 30, armor = 61, sta = 22 }, { { "Q", 9607, "Heart of Rage", 540, 8, 1101, 63, 59, { 10141, "The Legion Reborn", 1, 0, 4 }, { 9607, "Heart of Rage", 1, 0, 1 }, 0 }, { "Q", 9608, "Heart of Rage", 540, 8, 690, 63, 59, { 9608, "Heart of Rage", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 9 }, 0 } } },
	[25713] = { "Holy Healing Band", 11, 400, 88, 0, 3, 1503, 0, 1, { int = 15, mp5 = 8, sp = 18 }, { { "Q", 9607, "Heart of Rage", 540, 8, 1101, 63, 59, { 10141, "The Legion Reborn", 1, 0, 4 }, { 9607, "Heart of Rage", 1, 0, 1 }, 0 }, { "Q", 9608, "Heart of Rage", 540, 8, 690, 63, 59, { 9608, "Heart of Rage", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 9 }, 0 } } },
	[25714] = { "Crimson Pendant of Clarity", 2, 400, 88, 0, 3, 1503, 0, 0, { int = 15, mp5 = 8, sp = 18 }, { { "Q", 9607, "Heart of Rage", 540, 8, 1101, 63, 59, { 10141, "The Legion Reborn", 1, 0, 4 }, { 9607, "Heart of Rage", 1, 0, 1 }, 0 }, { "Q", 9608, "Heart of Rage", 540, 8, 690, 63, 59, { 9608, "Heart of Rage", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 9 }, 0 } } },
	[25715] = { "Jade Warrior Pauldrons", 3, 404, 85, 0, 3, 3, 0, 0, { agi = 19, armor = 655, sta = 28, str = 20 }, { { "Q", 9572, "Weaken the Ramparts", 540, 8, 690, 62, 59, { 9572, "Weaken the Ramparts", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 8 }, 0 }, { "Q", 9575, "Weaken the Ramparts", 540, 8, 1101, 62, 59, { 10141, "The Legion Reborn", 1, 0, 3 }, { 9575, "Weaken the Ramparts", 1, 0, 1 }, 0 } } },
	[25716] = { "Handguards of Precision", 10, 403, 85, 0, 3, 71, 0, 1, { agi = 20, ap = 38, armor = 307, sta = 28 }, { { "Q", 9572, "Weaken the Ramparts", 540, 8, 690, 62, 59, { 9572, "Weaken the Ramparts", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 8 }, 0 }, { "Q", 9575, "Weaken the Ramparts", 540, 8, 1101, 62, 59, { 10141, "The Legion Reborn", 1, 0, 3 }, { 9575, "Weaken the Ramparts", 1, 0, 1 }, 0 } } },
	[25717] = { "Sure-Step Boots", 8, 402, 85, 0, 3, 1103, 0, 0, { agi = 20, ap = 38, armor = 155, sta = 28 }, { { "Q", 9572, "Weaken the Ramparts", 540, 8, 690, 62, 59, { 9572, "Weaken the Ramparts", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 8 }, 0 }, { "Q", 9575, "Weaken the Ramparts", 540, 8, 1101, 62, 59, { 10141, "The Legion Reborn", 1, 0, 3 }, { 9575, "Weaken the Ramparts", 1, 0, 1 }, 0 } } },
	[25718] = { "Mantle of Magical Might", 3, 401, 85, 0, 3, 1503, 0, 1, { armor = 88, int = 17, scrit = 16, sp = 19, spi = 10, sta = 16 }, { { "Q", 9572, "Weaken the Ramparts", 540, 8, 690, 62, 59, { 9572, "Weaken the Ramparts", 1, 0, 1 }, { 9407, "Through the Dark Portal", 1, 0, 8 }, 0 }, { "Q", 9575, "Weaken the Ramparts", 540, 8, 1101, 62, 59, { 10141, "The Legion Reborn", 1, 0, 3 }, { 9575, "Weaken the Ramparts", 1, 0, 1 }, 0 } } },
	[25761] = { "Staff of Beasts", 17, 210, 103, 0, 3, 1493, 0, 0, { agi = 30, fap = 375, speed = 3.3, sta = 45, str = 31, wdps = 60.2 }, { { "Q", 9977, "The Ring of Blood: The Final Challenge", 0, 8, 0, 68, 65, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 6 }, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 6 }, 0 } } },
	[25777] = { "Ogre Slayer's Cover", 16, 401, 100, 0, 3, 1503, 0, 0, { armor = 68, int = 18, scrit = 16, sp = 20, spi = 11 }, { { "Q", 9946, "Cho'war the Pillager", 0, 8, 690, 67, 65, { 9946, "Cho'war the Pillager", 1, 0, 1 }, { 9944, "Missing Mag'hari Procession", 1, 0, 3 }, 0 }, { "Q", 9955, "Cho'war the Pillager", 0, 8, 1101, 67, 65, { 9923, "HELP!", 1, 0, 4 }, { 9955, "Cho'war the Pillager", 1, 0, 1 }, 0 } } },
	[25778] = { "Manacles of Remembrance", 9, 401, 105, 0, 2, 1503, 0, 0, { armor = 57, int = 10, scrit = 14, sp = 16, spi = 9 }, { { "Q", 9948, "Finding the Survivors", 0, 8, 690, 67, 65, { 9948, "Finding the Survivors", 1, 0, 1 }, { 9948, "Finding the Survivors", 1, 0, 1 }, 0 }, { "Q", 9956, "The Ravaged Caravan", 0, 8, 0, 67, 65, { 9956, "The Ravaged Caravan", 1, 0, 1 }, { 9956, "The Ravaged Caravan", 1, 0, 1 }, 0 } } },
	[25782] = { "Sunstrider Legguards", 7, 403, 93, 0, 2, 71, 0, 0, { agi = 22, ap = 44, armor = 424, hit = 23 }, { { "Q", 9376, "A Pilgrim's Plight", 0, 8, 690, 63, 61, { 9376, "A Pilgrim's Plight", 1, 0, 1 }, { 9375, "The Road to Falcon Watch", 1, 0, 2 }, 0 } } },
	[25788] = { "Dauntless Handguards", 10, 404, 114, 0, 3, 3, 0, 0, { armor = 722, block = 25, bv = 75, sta = 36 }, { { "Q", 9494, "Fel Embers", 540, 8, 1101, 70, 67, { 9494, "Fel Embers", 1, 0, 1 }, { 9494, "Fel Embers", 1, 0, 1 }, 0 } } },
	[25789] = { "Rune-Engraved Belt", 6, 403, 114, 0, 3, 71, 0, 0, { agi = 25, ap = 50, armor = 364, hit = 24 }, { { "Q", 9494, "Fel Embers", 540, 8, 1101, 70, 67, { 9494, "Fel Embers", 1, 0, 1 }, { 9494, "Fel Embers", 1, 0, 1 }, 0 } } },
	[25790] = { "Expedition Scout's Epaulets", 3, 402, 114, 0, 3, 1103, 0, 0, { agi = 25, ap = 50, armor = 217, hit = 24 }, { { "Q", 9494, "Fel Embers", 540, 8, 1101, 70, 67, { 9494, "Fel Embers", 1, 0, 1 }, { 9494, "Fel Embers", 1, 0, 1 }, 0 } } },
	[25791] = { "Gloves of Preservation", 10, 402, 114, 0, 3, 1103, 0, 0, { armor = 181, int = 25, sp = 28, spi = 25 }, { { "Q", 9494, "Fel Embers", 540, 8, 1101, 70, 67, { 9494, "Fel Embers", 1, 0, 1 }, { 9494, "Fel Embers", 1, 0, 1 }, 0 } } },
	[25792] = { "Curate's Boots", 8, 401, 114, 0, 3, 1503, 0, 0, { armor = 106, int = 25, sp = 28, spi = 25 }, { { "Q", 9494, "Fel Embers", 540, 8, 1101, 70, 67, { 9494, "Fel Embers", 1, 0, 1 }, { 9494, "Fel Embers", 1, 0, 1 }, 0 } } },
	[25793] = { "Curate's Footwraps", 8, 401, 114, 0, 2, 1503, 0, 0, { int = 21, spi = 21, sta = 32 }, { { "Q", 9497, "Emblem of the Fel Horde", 540, 8, 0, 70, 67, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, 0 } } },
	[25794] = { "Bone Studded Girdle", 6, 403, 114, 0, 2, 71, 0, 0, { agi = 21, hit = 21, sta = 32 }, { { "Q", 9497, "Emblem of the Fel Horde", 540, 8, 0, 70, 67, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, 0 } } },
	[25795] = { "Gloves of Preservation", 10, 402, 114, 0, 2, 1103, 0, 0, { int = 21, spi = 21, sta = 32 }, { { "Q", 9497, "Emblem of the Fel Horde", 540, 8, 0, 70, 67, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, 0 } } },
	[25796] = { "Lurking Shadow Spaulders", 3, 402, 114, 0, 2, 1103, 0, 0, { agi = 21, hit = 21, sta = 32 }, { { "Q", 9497, "Emblem of the Fel Horde", 540, 8, 0, 70, 67, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, 0 } } },
	[25797] = { "Crushing Grasp", 10, 404, 114, 0, 2, 3, 0, 0, { dodge = 21, parry = 21, sta = 31 }, { { "Q", 9497, "Emblem of the Fel Horde", 540, 8, 0, 70, 67, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, { 9497, "Emblem of the Fel Horde", 0, 0, 1 }, 0 } } },
	[25803] = { "Medallion of the Valiant Guardian", 2, 400, 109, 0, 3, 1503, 0, 0, { def = 18, sta = 27, str = 17 }, { { "Q", 9492, "Turning the Tide", 540, 8, 1101, 70, 67, { 9492, "Turning the Tide", 1, 0, 1 }, { 9492, "Turning the Tide", 1, 0, 1 }, 0 } } },
	[25804] = { "Naliko's Revenge", 11, 400, 109, 0, 3, 1503, 0, 0, { ap = 34, crit = 18, sta = 27 }, { { "Q", 9492, "Turning the Tide", 540, 8, 1101, 70, 67, { 9492, "Turning the Tide", 1, 0, 1 }, { 9492, "Turning the Tide", 1, 0, 1 }, 0 } } },
	[25805] = { "Mantle of Vivification", 16, 401, 109, 0, 3, 1503, 0, 0, { armor = 74, int = 18, mp5 = 9, sp = 21 }, { { "Q", 9492, "Turning the Tide", 540, 8, 1101, 70, 67, { 9492, "Turning the Tide", 1, 0, 1 }, { 9492, "Turning the Tide", 1, 0, 1 }, 0 } } },
	[25806] = { "Nethekurse's Rod of Torment", 26, 219, 109, 0, 3, 400, 0, 0, { int = 10, scrit = 10, sp = 11, speed = 1.8, wdps = 121.1 }, { { "Q", 9492, "Turning the Tide", 540, 8, 1101, 70, 67, { 9492, "Turning the Tide", 1, 0, 1 }, { 9492, "Turning the Tide", 1, 0, 1 }, 0 } } },
	[25808] = { "Rod of Dire Shadows", 26, 219, 109, 0, 3, 400, 0, 0, { int = 10, scrit = 10, sp = 11, speed = 1.8, wdps = 121.1 }, { { "Q", 9495, "The Will of the Warchief", 540, 8, 690, 70, 67, { 9495, "The Will of the Warchief", 1, 0, 1 }, { 9495, "The Will of the Warchief", 1, 0, 1 }, 0 } } },
	[25809] = { "Maimfist's Choker", 2, 400, 109, 0, 3, 1503, 0, 0, { def = 18, sta = 27, str = 17 }, { { "Q", 9495, "The Will of the Warchief", 540, 8, 690, 70, 67, { 9495, "The Will of the Warchief", 1, 0, 1 }, { 9495, "The Will of the Warchief", 1, 0, 1 }, 0 } } },
	[25810] = { "Vicar's Cloak", 16, 401, 109, 0, 3, 1503, 0, 0, { armor = 74, int = 18, mp5 = 9, sp = 21 }, { { "Q", 9495, "The Will of the Warchief", 540, 8, 690, 70, 67, { 9495, "The Will of the Warchief", 1, 0, 1 }, { 9495, "The Will of the Warchief", 1, 0, 1 }, 0 } } },
	[25811] = { "Conqueror's Band", 11, 400, 109, 0, 3, 1503, 0, 0, { ap = 34, crit = 18, sta = 27 }, { { "Q", 9495, "The Will of the Warchief", 540, 8, 690, 70, 67, { 9495, "The Will of the Warchief", 1, 0, 1 }, { 9495, "The Will of the Warchief", 1, 0, 1 }, 0 } } },
	[25821] = { "Leggings of Unending Assault", 7, 402, 103, 0, 3, 1103, 0, 0, { agi = 30, ap = 62, armor = 230, sta = 45 }, { { "Q", 10011, "Forge Camp: Annihilated", 0, 8, 0, 68, 66, { 9982, "He Called Himself Altruis...", 1, 0, 8 }, { 9983, "He Called Himself Altruis...", 1, 0, 8 }, 0 } } },
	[25830] = { "Gladiator's Leather Helm", 1, 402, 123, 70, 4, 8, 0, 0, { agi = 34, ap = 36, armor = 316, crit = 13, sta = 53 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25831] = { "Gladiator's Leather Tunic", 5, 402, 123, 70, 4, 8, 0, 0, { agi = 33, ap = 30, armor = 389, crit = 12, sta = 50 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25832] = { "Gladiator's Leather Spaulders", 3, 402, 123, 70, 4, 8, 0, 0, { agi = 29, ap = 18, armor = 291, crit = 21, sta = 39 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[25833] = { "Gladiator's Leather Legguards", 7, 402, 123, 70, 4, 8, 0, 0, { agi = 36, ap = 42, armor = 340, crit = 19, sta = 54 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25834] = { "Gladiator's Leather Gloves", 10, 402, 123, 70, 4, 8, 0, 0, { agi = 27, ap = 30, armor = 243, crit = 14, sta = 39 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[25854] = { "Gladiator's Silk Amice", 3, 401, 123, 70, 4, 128, 0, 0, { armor = 155, int = 13, scrit = 13, sp = 32, sta = 42 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[25855] = { "Gladiator's Silk Cowl", 1, 401, 123, 70, 4, 128, 0, 0, { armor = 168, int = 15, scrit = 18, sp = 37, sta = 54 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25856] = { "Gladiator's Silk Raiment", 20, 401, 123, 70, 4, 128, 0, 0, { armor = 207, int = 18, scrit = 25, sp = 32, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25857] = { "Gladiator's Silk Handguards", 10, 401, 123, 70, 4, 128, 0, 0, { armor = 129, int = 14, scrit = 21, sp = 32, sta = 39 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[25858] = { "Gladiator's Silk Trousers", 7, 401, 123, 70, 4, 128, 0, 0, { armor = 181, int = 25, scrit = 28, sp = 42, sta = 54 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25927] = { "Consortium Cloak of the Quick", 16, 401, 99, 0, 2, 1503, 0, 0, { agi = 14, ap = 26, armor = 61, hit = 14 }, { { "Q", 10112, "A Personal Favor", 0, 8, 0, 64, 62, { 9968, "Strange Energy", 1, 0, 4 }, { 9968, "Strange Energy", 1, 0, 4 }, 0 } } },
	[25936] = { "Terokkar Tablet of Vim", 12, 400, 99, 0, 2, 1503, 0, 1, { shit = 22 }, { { "Q", 10035, "Torgos!", 0, 8, 1101, 65, 63, { 10033, "Wanted: Bonelashers Dead!", 1, 0, 2 }, { 10035, "Torgos!", 1, 0, 1 }, 0 }, { "Q", 10036, "Torgos!", 0, 8, 690, 65, 63, { 10036, "Torgos!", 1, 0, 1 }, { 10034, "Wanted: Bonelashers Dead!", 1, 0, 2 }, 0 } } },
	[25937] = { "Terokkar Tablet of Precision", 12, 400, 99, 0, 2, 1503, 0, 1, { hit = 22 }, { { "Q", 10035, "Torgos!", 0, 8, 1101, 65, 63, { 10033, "Wanted: Bonelashers Dead!", 1, 0, 2 }, { 10035, "Torgos!", 1, 0, 1 }, 0 }, { "Q", 10036, "Torgos!", 0, 8, 690, 65, 63, { 10036, "Torgos!", 1, 0, 1 }, { 10034, "Wanted: Bonelashers Dead!", 1, 0, 2 }, 0 } } },
	[25939] = { "Voidfire Wand", 26, 219, 97, 64, 3, 400, 0, 0, { int = 9, shit = 7, sp = 11, speed = 1.9, sta = 9, wdps = 103.9 }, { { "D", 557, 0.166, "Pandemonius" } } },
	[25941] = { "Boots of the Outlander", 8, 403, 97, 64, 3, 71, 0, 0, { agi = 22, ap = 44, armor = 381, int = 15, sta = 21 }, { { "D", 557, 0.166, "Pandemonius" } } },
	[25942] = { "Faith Bearer's Gauntlets", 10, 404, 97, 64, 3, 3, 0, 0, { armor = 619, int = 19, mp5 = 4, sta = 18, str = 24 }, { { "D", 557, 0.166, "Pandemonius" } } },
	[25943] = { "Creepjacker", 21, 213, 97, 64, 3, 1101, 0, 0, { ap = 28, crit = 13, speed = 2.6, sta = 13, wdps = 58.3 }, { { "D", 557, 0.166, "Pandemonius" } } },
	[25944] = { "Shaarde the Greater", 17, 208, 97, 64, 3, 7, 0, 0, { crit = 29, speed = 3.4, sta = 33, str = 34, wdps = 75.6 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25945] = { "Cloak of Revival", 16, 401, 97, 64, 3, 1503, 0, 0, { armor = 66, int = 16, mp5 = 5, sp = 19, sta = 15 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25946] = { "Nethershade Boots", 8, 402, 97, 64, 3, 1103, 0, 0, { agi = 22, ap = 44, armor = 172, parry = 15, sta = 21 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25947] = { "Lightning-Rod Pauldrons", 3, 403, 97, 64, 3, 71, 0, 0, { armor = 416, int = 19, mp5 = 6, sp = 22, sta = 18, str = 18 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25950] = { "Staff of Polarities", 17, 210, 97, 64, 3, 1493, 0, 0, { int = 33, shit = 28, sp = 67, speed = 2.1, sta = 34, wdps = 59.1 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25951] = { "Fleet Refugee's Boots", 8, 403, 99, 0, 2, 71, 0, 0, { agi = 18, ap = 36, armor = 353, hit = 17 }, { { "Q", 10031, "Helping the Lost Find Their Way", 0, 8, 0, 65, 63, { 10863, "Secrets of the Arakkoa", 1, 0, 6 }, { 10862, "Surrender to the Horde", 1, 0, 6 }, 0 } } },
	[25952] = { "Scimitar of the Nexus-Stalkers", 13, 207, 97, 64, 3, 399, 0, 0, { agi = 14, hit = 12, speed = 1.5, sta = 16, wdps = 58.3 }, { { "D", 557, 0.166, "Tavarok" } } },
	[25953] = { "Ethereal Warp-Bow", 15, 202, 97, 64, 3, 13, 0, 0, { crit = 14, speed = 2.7, sta = 13, wdps = 55.7 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25954] = { "Sigil of Shaffar", 2, 400, 97, 64, 3, 1503, 0, 0, { int = 16, sp = 21, sta = 18 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25955] = { "Mask of the Howling Storm", 1, 403, 97, 64, 3, 71, 0, 0, { armor = 451, int = 21, sp = 18, sta = 28, str = 20 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25956] = { "Nexus-Bracers of Vigor", 9, 404, 97, 64, 3, 3, 0, 0, { agi = 13, armor = 433, sta = 13, str = 23 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25957] = { "Ethereal Boots of the Skystrider", 8, 401, 97, 64, 3, 1503, 0, 0, { armor = 91, int = 19, scrit = 17, sp = 26, spi = 12, sta = 19 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25962] = { "Longstrider's Loop", 11, 400, 97, 64, 3, 1503, 0, 0, { agi = 16, ap = 32, hit = 11, sta = 15 }, { { "D", 557, 0.166, "Nexus-Prince Shaffar" } } },
	[25964] = { "Shaarde the Lesser", 13, 207, 100, 65, 3, 399, 0, 0, { exp = 14, speed = 2, sta = 25, wdps = 60.2 }, { { "D", 558, 0.2, "Shirrak the Dead Watcher" } } },
	[25965] = { "Cloak of Grasping Talons", 16, 401, 96, 0, 2, 1503, 0, 0, { agi = 11, ap = 22, armor = 60, hit = 11, sta = 16 }, { { "Q", 10874, "Veil Shalas: Signal Fires", 0, 8, 0, 65, 62, { 10863, "Secrets of the Arakkoa", 1, 0, 7 }, { 10862, "Surrender to the Horde", 1, 0, 7 }, 0 } } },
	[25968] = { "Shalassi Sentry's Epaulets", 3, 403, 91, 0, 3, 71, 0, 0, { agi = 15, ap = 42, armor = 392, hit = 15 }, { { "Q", 9980, "Rescue Deirom!", 0, 8, 0, 65, 255, { 9952, "Prospector Balmoral", 0, 0, 7 }, { 9952, "Prospector Balmoral", 0, 0, 7 }, 0 }, { "Q", 9981, "Rescue Dugar!", 0, 8, 0, 65, 255, { 9953, "Lookout Nodak", 0, 0, 7 }, { 9953, "Lookout Nodak", 0, 0, 7 }, 0 } } },
	[25969] = { "Rapscallion's Touch", 10, 402, 91, 0, 3, 1103, 0, 0, { agi = 15, armor = 149, crit = 21, hit = 15 }, { { "Q", 9980, "Rescue Deirom!", 0, 8, 0, 65, 255, { 9952, "Prospector Balmoral", 0, 0, 7 }, { 9952, "Prospector Balmoral", 0, 0, 7 }, 0 }, { "Q", 9981, "Rescue Dugar!", 0, 8, 0, 65, 255, { 9953, "Lookout Nodak", 0, 0, 7 }, { 9953, "Lookout Nodak", 0, 0, 7 }, 0 } } },
	[25997] = { "Gladiator's Linked Armor", 5, 403, 123, 70, 4, 64, 0, 0, { armor = 866, crit = 28, mp5 = 10, sta = 51, str = 29 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25998] = { "Gladiator's Linked Helm", 1, 403, 123, 70, 4, 64, 0, 0, { armor = 703, crit = 26, sta = 51, str = 34 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[25999] = { "Gladiator's Linked Spaulders", 3, 403, 123, 70, 4, 64, 0, 0, { armor = 649, crit = 22, mp5 = 6, sta = 42, str = 19 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[26000] = { "Gladiator's Linked Gauntlets", 10, 403, 123, 70, 4, 64, 0, 0, { armor = 541, crit = 27, sta = 40, str = 25 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[26001] = { "Gladiator's Linked Leggings", 7, 403, 123, 70, 4, 64, 0, 0, { armor = 758, crit = 36, int = 25, sta = 54, str = 30 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[26055] = { "Oculus of the Hidden Eye", 12, 400, 100, 65, 3, 1503, 0, 0, { sp = 33 }, { { "D", 558, 0.2, "Shirrak the Dead Watcher" } } },
	[27408] = { "Hope Bearer Helm", 1, 404, 100, 65, 3, 3, 0, 0, { agi = 23, armor = 827, hit = 13, sta = 19, str = 30 }, { { "D", 558, 0.2, "Shirrak the Dead Watcher" } } },
	[27409] = { "Raven-Heart Headdress", 1, 402, 100, 65, 3, 1103, 0, 0, { armor = 208, int = 23, sp = 19, spi = 16, sta = 24, str = 22 }, { { "D", 558, 0.2, "Shirrak the Dead Watcher" } } },
	[27410] = { "Collar of Command", 1, 401, 100, 65, 3, 1503, 0, 0, { armor = 111, int = 23, sp = 35, spi = 29, sta = 22 }, { { "D", 558, 0.2, "Shirrak the Dead Watcher" } } },
	[27411] = { "Slippers of Serenity", 8, 401, 100, 65, 3, 1503, 0, 0, { armor = 94, int = 22, sp = 19, spi = 15, sta = 10 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27412] = { "Ironstaff of Regeneration", 17, 210, 100, 65, 3, 1493, 0, 0, { int = 29, sp = 76, speed = 2.1, spi = 35, sta = 33, wdps = 59.6 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27413] = { "Ring of the Exarchs", 11, 400, 100, 65, 3, 1503, 0, 0, { agi = 17, ap = 34, sta = 24 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27414] = { "Mok'Nathal Beast-Mask", 1, 403, 100, 65, 3, 71, 0, 0, { agi = 23, ap = 44, armor = 463, int = 15, sta = 22 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27415] = { "Darkguard Face Mask", 1, 402, 100, 65, 3, 1103, 0, 0, { agi = 29, ap = 60, armor = 208, hit = 20, sta = 30 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27416] = { "Fetish of the Fallen", 12, 400, 100, 65, 3, 1503, 0, 0, { ap = 56 }, { { "D", 558, 0.166, "Exarch Maladaar" } } },
	[27417] = { "Ravenwing Pauldrons", 3, 402, 103, 66, 3, 1103, 0, 0, { armor = 197, int = 13, sp = 14, spi = 14, sta = 19, str = 19 }, { { "D", 560, 0.2, "Lieutenant Drake" } } },
	[27418] = { "Stormreaver Shadow-Kilt", 7, 401, 103, 66, 3, 1503, 0, 0, { armor = 123, int = 26, scrit = 25, sp = 30, spi = 14, sta = 19 }, { { "D", 560, 0.2, "Lieutenant Drake" } } },
	[27420] = { "Uther's Ceremonial Warboots", 8, 404, 103, 66, 3, 3, 0, 0, { armor = 720, int = 20, mp5 = 10, sta = 21, str = 25 }, { { "D", 560, 0.2, "Lieutenant Drake" } } },
	[27423] = { "Cloak of Impulsiveness", 16, 401, 103, 66, 3, 1503, 0, 0, { agi = 18, ap = 40, armor = 70, sta = 19 }, { { "D", 560, 0.2, "Lieutenant Drake" } } },
	[27424] = { "Amani Venom-Axe", 13, 200, 103, 66, 3, 71, 0, 0, { ap = 26, crit = 15, speed = 2.3, sta = 15, wdps = 62.8 }, { { "D", 560, 0.2, "Captain Skarloc" } } },
	[27426] = { "Northshire Battlemace", 21, 204, 103, 66, 3, 1115, 0, 0, { int = 15, mp5 = 6, sp = 85, speed = 2.7, sta = 16, wdps = 41.3 }, { { "D", 560, 0.2, "Captain Skarloc" } } },
	[27427] = { "Durotan's Battle Harness", 5, 404, 103, 66, 3, 3, 0, 0, { armor = 1048, crit = 16, sta = 34, str = 31 }, { { "D", 560, 0.2, "Captain Skarloc" } } },
	[27428] = { "Stormfront Gauntlets", 10, 403, 103, 66, 3, 71, 0, 0, { armor = 367, int = 16, mp5 = 8, sp = 19, sta = 22 }, { { "D", 560, 0.2, "Captain Skarloc" } } },
	[27430] = { "Scaled Greaves of Patience", 7, 403, 103, 66, 3, 71, 0, 0, { agi = 28, ap = 46, armor = 513, int = 13, mp5 = 5, sta = 24 }, { { "D", 560, 0.2, "Captain Skarloc" } } },
	[27431] = { "Time-Shifted Dagger", 21, 215, 103, 66, 3, 1501, 0, 0, { int = 15, scrit = 13, sp = 85, speed = 1.7, sta = 15, wdps = 41.3 }, { { "D", 560, 0.2, "Epoch Hunter" } } },
	[27432] = { "Broxigar's Ring of Valor", 11, 400, 103, 66, 3, 1503, 0, 0, { sta = 19, str = 21 }, { { "D", 560, 0.2, "Epoch Hunter" } } },
	[27433] = { "Pauldrons of Sufferance", 3, 401, 103, 66, 3, 1503, 0, 0, { armor = 105, int = 13, sp = 19, spi = 19, sta = 18 }, { { "D", 560, 0.2, "Epoch Hunter" } } },
	[27434] = { "Mantle of Perenolde", 3, 402, 103, 66, 3, 1103, 0, 0, { ap = 20, armor = 197, crit = 23, hit = 23, sta = 24 }, { { "D", 560, 0.2, "Epoch Hunter" } } },
	[27436] = { "Iron Band of the Unbreakable", 11, 400, 103, 66, 3, 1503, 0, 0, { armor = 170, def = 17, sta = 27 }, { { "D", 560, 0.2, "Lieutenant Drake" } } },
	[27440] = { "Diamond Prism of Recurrence", 2, 400, 103, 66, 3, 1503, 0, 0, { int = 18, sp = 14, spi = 20, sta = 12 }, { { "D", 560, 0.2, "Epoch Hunter" } } },
	[27447] = { "Bracers of Just Rewards", 9, 404, 115, 70, 3, 3, 0, 0, { armor = 509, int = 15, mp5 = 5, sta = 16, str = 23 }, { { "D", 10543, 0.2, "Watchkeeper Gargolmar" } } },
	[27448] = { "Cloak of the Everliving", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, mp5 = 11, sp = 28 }, { { "D", 10543, 0.2, "Watchkeeper Gargolmar" } } },
	[27449] = { "Blood Knight Defender", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, block = 18, bv = 86, sta = 26 }, { { "D", 10543, 0.2, "Watchkeeper Gargolmar" } } },
	[27450] = { "Wild Stalker Boots", 8, 403, 115, 70, 3, 71, 0, 0, { ap = 64, armor = 448, hit = 17, int = 17, sta = 24 }, { { "D", 10543, 0.2, "Watchkeeper Gargolmar" } } },
	[27451] = { "Boots of the Darkwalker", 8, 401, 115, 70, 3, 1503, 0, 0, { armor = 107, int = 25, shadow = 37, sta = 36 }, { { "D", 10543, 0.2, "Watchkeeper Gargolmar" } } },
	[27452] = { "Light Scribe Bands", 9, 401, 115, 70, 3, 1503, 0, 0, { armor = 68, int = 15, sp = 15, spi = 22, sta = 12 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27453] = { "Averinn's Ring of Slaying", 11, 400, 115, 70, 3, 1503, 0, 0, { agi = 22, ap = 38, sta = 18 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27454] = { "Volcanic Pauldrons", 3, 403, 115, 70, 3, 71, 0, 0, { armor = 489, int = 25, scrit = 18, sp = 29, sta = 23 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27455] = { "Irondrake Faceguard", 1, 404, 115, 70, 3, 3, 0, 0, { agi = 32, armor = 946, sta = 37, str = 39 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27456] = { "Raiments of Nature's Breath", 20, 402, 115, 70, 3, 1103, 0, 0, { armor = 292, int = 32, mp5 = 9, sp = 40, spi = 18, sta = 25 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27457] = { "Life Bearer's Gauntlets", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, int = 25, scrit = 18, sp = 29, sta = 23 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27458] = { "Oceansong Kilt", 7, 403, 115, 70, 3, 71, 0, 0, { armor = 570, int = 34, sp = 44, sta = 36 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27459] = { "Vambraces of Daring", 9, 404, 115, 70, 3, 3, 0, 0, { armor = 509, bv = 45, def = 11, sta = 26, str = 18 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27460] = { "Reavers' Ring", 11, 400, 117, 70, 3, 1503, 0, 0, { crit = 18, sta = 18, str = 23 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27461] = { "Chestguard of the Prowler", 5, 402, 115, 70, 3, 1103, 0, 0, { agi = 31, ap = 70, armor = 292, hit = 17, parry = 16, sta = 26 }, { { "C", 10543, 0.4, "Reinforced Fel Iron Chest" }, { "C", 543, 0.4, "Reinforced Fel Iron Chest" } } },
	[27462] = { "Crimson Bracers of Gloom", 9, 401, 115, 70, 3, 1503, 0, 0, { armor = 68, int = 18, shit = 12, sp = 22, sta = 18 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27463] = { "Terror Flame Dagger", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 34, hit = 14, speed = 1.8, sta = 15, wdps = 71.7 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27464] = { "Omor's Unyielding Will", 2, 400, 115, 70, 3, 1503, 0, 0, { int = 19, sp = 25, sta = 19 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27465] = { "Mana-Etched Gloves", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 17, scrit = 16, sp = 20, sta = 25 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27466] = { "Headdress of Alacrity", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 33, scrit = 17, sp = 33, spi = 18, sta = 25 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27467] = { "Silent-Strider Kneeboots", 8, 402, 115, 70, 3, 1103, 0, 0, { agi = 27, ap = 50, armor = 201, sta = 30 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27468] = { "Moonglade Handwraps", 10, 402, 115, 70, 3, 1103, 0, 0, { agi = 13, armor = 183, int = 20, sp = 21, spi = 17, sta = 18, str = 19 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[27469] = { "Gladiator's Mail Armor", 5, 403, 123, 70, 4, 64, 0, 0, { armor = 866, int = 23, mp5 = 9, scrit = 23, sp = 32, sta = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27470] = { "Gladiator's Mail Gauntlets", 10, 403, 123, 70, 4, 64, 0, 0, { armor = 541, int = 18, scrit = 21, sp = 32, sta = 36 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[27471] = { "Gladiator's Mail Helm", 1, 403, 123, 70, 4, 64, 0, 0, { armor = 703, int = 15, scrit = 18, sp = 37, sta = 54 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27472] = { "Gladiator's Mail Leggings", 7, 403, 123, 70, 4, 64, 0, 0, { armor = 758, int = 25, mp5 = 8, scrit = 22, sp = 42, sta = 54 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27473] = { "Gladiator's Mail Spaulders", 3, 403, 123, 70, 4, 64, 0, 0, { armor = 649, int = 17, mp5 = 8, scrit = 20, sp = 22, sta = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[27474] = { "Beast Lord Handguards", 10, 403, 115, 70, 3, 71, 0, 0, { agi = 25, ap = 34, armor = 407, int = 17, sta = 12 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27475] = { "Gauntlets of the Bold", 10, 404, 115, 70, 3, 3, 0, 0, { agi = 16, armor = 728, def = 14, sta = 31, str = 17 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27476] = { "Truncheon of Five Hells", 13, 204, 115, 70, 3, 1115, 0, 0, { def = 15, hit = 14, speed = 1.8, sta = 19, wdps = 71.7 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27477] = { "Faol's Signet of Cleansing", 23, 400, 115, 70, 3, 1503, 0, 0, { mp5 = 9, sp = 32 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27478] = { "Girdle of the Blasted Reaches", 6, 403, 115, 70, 3, 71, 0, 0, { agi = 16, ap = 30, armor = 367, int = 20, sta = 22 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27483] = { "Moon-Touched Bands", 9, 402, 115, 70, 3, 1103, 0, 0, { armor = 128, int = 20, sp = 21, spi = 12, sta = 17 }, { { "D", 10542, 0.2, "The Maker" } } },
	[27485] = { "Embroidered Cape of Mysteries", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, int = 20, sp = 25, sta = 18 }, { { "D", 10542, 0.2, "The Maker" } } },
	[27487] = { "Bloodlord Legplates", 7, 404, 115, 70, 3, 3, 0, 0, { armor = 1019, crit = 11, sta = 27, str = 38 }, { { "D", 10542, 0.2, "The Maker" } } },
	[27488] = { "Mage-Collar of the Firestorm", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 33, scrit = 23, sp = 39, sta = 32 }, { { "D", 10542, 0.2, "The Maker" } } },
	[27489] = { "Virtue Bearer's Vambraces", 9, 404, 115, 70, 3, 3, 0, 0, { armor = 509, int = 16, mp5 = 8, scrit = 15, sp = 19 }, { { "D", 10542, 0.2, "Broggok" } } },
	[27490] = { "Firebrand Battleaxe", 13, 200, 115, 70, 3, 71, 0, 0, { exp = 14, speed = 2.4, sta = 15, str = 17, wdps = 71.7 }, { { "D", 10542, 0.2, "Broggok" } } },
	[27491] = { "Signet of Repose", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 18, sp = 14, spi = 20, sta = 17 }, { { "D", 10542, 0.2, "Broggok" } } },
	[27492] = { "Moonchild Leggings", 7, 402, 115, 70, 3, 1103, 0, 0, { armor = 256, int = 20, scrit = 21, sp = 23, spi = 19, sta = 26 }, { { "D", 10542, 0.2, "Broggok" } } },
	[27493] = { "Gloves of the Deadwatcher", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 24, shit = 18, sp = 29, sta = 24 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27494] = { "Emerald Eye Bracer", 9, 403, 115, 70, 3, 71, 0, 0, { ap = 46, armor = 285, crit = 13, int = 12, mp5 = 6 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27495] = { "Soldier's Dog Tags", 2, 400, 115, 70, 3, 1503, 0, 0, { agi = 19, sta = 19, str = 21 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27497] = { "Doomplate Gauntlets", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, sta = 25, str = 31 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27505] = { "Ruby Helm of the Just", 1, 404, 115, 70, 3, 3, 0, 0, { armor = 946, crit = 16, int = 25, mp5 = 13, sta = 24, str = 36 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27506] = { "Robe of Effervescent Light", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 33, mp5 = 9, sp = 39, spi = 18, sta = 25 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27507] = { "Adamantine Repeater", 26, 218, 115, 70, 3, 13, 0, 0, { agi = 15, hit = 10, speed = 3, wdps = 66.3 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27508] = { "Incanter's Gloves", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 24, scrit = 14, sp = 29, spi = 12, sta = 21 }, { { "D", 545, 0.2, "Hydromancer Thespia" }, { "D", 10545, 0.2, "Hydromancer Thespia" } } },
	[27509] = { "Handgrips of Assassination", 10, 402, 115, 70, 3, 1103, 0, 0, { agi = 25, ap = 50, armor = 183, hit = 17, sta = 24 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[27510] = { "Tidefury Gauntlets", 10, 403, 115, 70, 3, 71, 0, 0, { armor = 407, int = 26, mp5 = 9, sp = 29, sta = 22 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27512] = { "The Willbreaker", 21, 207, 115, 70, 3, 399, 0, 1, { int = 14, scrit = 17, sp = 121, speed = 1.8, sta = 15, wdps = 41.4 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27514] = { "Leggings of the Unrepentant", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 25, ap = 60, armor = 256, sta = 25 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27517] = { "Bands of Nethekurse", 9, 401, 112, 68, 3, 1503, 0, 0, { armor = 67, int = 18, sp = 21, spen = 15, spi = 13 }, { { "D", 540, 0.2, "Grand Warlock Nethekurse" }, { "D", 10540, 0.2, "Grand Warlock Nethekurse" } } },
	[27519] = { "Cloak of Malice", 16, 401, 112, 68, 3, 1503, 0, 0, { agi = 21, ap = 38, armor = 76, sta = 18 }, { { "D", 540, 0.2, "Grand Warlock Nethekurse" }, { "D", 10540, 0.2, "Grand Warlock Nethekurse" } } },
	[27520] = { "Greathelm of the Unbreakable", 1, 404, 112, 68, 3, 3, 0, 0, { armor = 922, def = 30, sta = 48, str = 36 }, { { "D", 540, 0.2, "Grand Warlock Nethekurse" }, { "D", 10540, 0.2, "Grand Warlock Nethekurse" } } },
	[27521] = { "Telaari Hunting Girdle", 6, 403, 115, 70, 3, 71, 0, 0, { agi = 24, ap = 50, armor = 367, int = 17, mp5 = 8 }, { { "D", 540, 0.2, "Grand Warlock Nethekurse" }, { "D", 10540, 0.2, "Grand Warlock Nethekurse" } } },
	[27522] = { "World's End Bracers", 9, 403, 115, 70, 3, 71, 0, 0, { armor = 285, int = 19, scrit = 17, sp = 22, sta = 18 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27523] = { "Exarch's Diamond Band", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 19, sp = 25, sta = 19 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27524] = { "Firemaul of Destruction", 17, 205, 112, 68, 3, 1091, 0, 0, { speed = 3.7, sta = 50, str = 31, wdps = 90.3 }, { { "D", 540, 0.2, "Warbringer O'mrogg" }, { "D", 10540, 0.2, "Warbringer O'mrogg" } } },
	[27525] = { "Jeweled Boots of Sanctification", 8, 401, 112, 68, 3, 1503, 0, 0, { armor = 105, int = 25, mp5 = 8, sp = 29, sta = 22 }, { { "D", 540, 0.2, "Warbringer O'mrogg" }, { "D", 10540, 0.2, "Warbringer O'mrogg" } } },
	[27526] = { "Skyfire Hawk-Bow", 15, 202, 112, 68, 3, 13, 0, 0, { ap = 26, hit = 14, speed = 2.4, wdps = 64.6 }, { { "D", 540, 0.2, "Warbringer O'mrogg" }, { "D", 10540, 0.2, "Warbringer O'mrogg" } } },
	[27527] = { "Greaves of the Shatterer", 7, 404, 115, 70, 3, 3, 0, 0, { armor = 1019, def = 25, sta = 37, str = 25 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27528] = { "Gauntlets of Desolation", 10, 403, 115, 70, 3, 71, 0, 0, { ap = 32, armor = 407, crit = 17, int = 16, sta = 25 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27529] = { "Figurine of the Colossus", 12, 400, 115, 70, 3, 1503, 0, 0, { block = 32 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27531] = { "Wastewalker Gloves", 10, 402, 115, 70, 3, 1103, 0, 0, { agi = 32, ap = 16, armor = 183, sta = 33 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27533] = { "Demonblood Eviscerator", 21, 213, 115, 70, 3, 1101, 0, 0, { ap = 28, exp = 17, speed = 2.6, sta = 16, wdps = 71.7 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27534] = { "Hortus' Seal of Brilliance", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 20, sp = 23, sta = 18 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27535] = { "Gauntlets of the Righteous", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, def = 19, int = 20, mp5 = 9, sp = 21, sta = 22 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27536] = { "Hallowed Handwraps", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 20, sp = 27, spi = 26, sta = 19 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27537] = { "Gloves of Oblivion", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 21, shit = 20, sp = 26, sta = 33 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27538] = { "Lightsworn Hammer", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 11, mp5 = 10, sp = 121, speed = 1.8, sta = 12, wdps = 41.4 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27539] = { "Justice Bearer's Pauldrons", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, int = 25, mp5 = 9, sp = 29, sta = 25 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27540] = { "Nexus Torch", 26, 219, 115, 70, 3, 400, 0, 0, { int = 10, scrit = 11, sp = 8, speed = 1.8, sta = 9, wdps = 129.4 }, { { "D", 540, 0.083, "Warchief Kargath Bladefist" }, { "D", 10540, 0.083, "Warchief Kargath Bladefist" } } },
	[27541] = { "Archery Belt of the Broken", 6, 403, 115, 70, 3, 71, 0, 0, { ap = 58, armor = 367, crit = 18, int = 19, sta = 24 }, { { "D", 10547, 0.167, "Mennu the Betrayer" } } },
	[27542] = { "Cord of Belief", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, int = 23, mp5 = 10, sp = 25, spi = 20 }, { { "D", 10547, 0.167, "Mennu the Betrayer" } } },
	[27543] = { "Starlight Dagger", 21, 215, 115, 70, 3, 1501, 0, 1, { int = 15, shit = 16, sp = 121, speed = 1.5, sta = 15, wdps = 41.4 }, { { "D", 10547, 0.167, "Mennu the Betrayer" } } },
	[27545] = { "Mennu's Scaled Leggings", 7, 402, 115, 70, 3, 1103, 0, 0, { ap = 46, armor = 256, crit = 32, sta = 25 }, { { "D", 10547, 0.167, "Mennu the Betrayer" } } },
	[27546] = { "Traitor's Noose", 2, 400, 115, 70, 3, 1503, 0, 0, { ap = 38, crit = 18, hit = 12, sta = 18 }, { { "D", 10547, 0.167, "Mennu the Betrayer" } } },
	[27547] = { "Coldwhisper Cord", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, frost = 36, int = 23, scrit = 16, spi = 12, sta = 19 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[27548] = { "Girdle of Many Blessings", 6, 404, 115, 70, 3, 3, 0, 0, { armor = 655, int = 22, scrit = 21, sp = 25, sta = 24 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[27549] = { "Wavefury Boots", 8, 403, 115, 70, 3, 71, 0, 0, { armor = 448, int = 24, mp5 = 10, sp = 29, sta = 19 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[27550] = { "Ironscale War Cloak", 16, 401, 115, 70, 3, 1503, 0, 1, { armor = 78, block = 19, bv = 29, sta = 26 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[27551] = { "Skeletal Necklace of Battlerage", 2, 400, 115, 70, 3, 1503, 0, 0, { hit = 12, sta = 21, str = 26 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[27631] = { "Needle Shrike", 25, 216, 94, 63, 3, 13, 0, 0, { ap = 24, hit = 11, speed = 1.4, wdps = 51.1 }, { { "D", 546, 0.2, "Hungarfen" } } },
	[27672] = { "Girdle of the Immovable", 6, 404, 115, 70, 3, 3, 0, 0, { armor = 655, block = 12, def = 18, sta = 33, str = 17 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27673] = { "Phosphorescent Blade", 13, 207, 115, 70, 3, 399, 0, 0, { ap = 40, crit = 11, speed = 2.4, sta = 12, wdps = 71.7 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27683] = { "Quagmirran's Eye", 12, 400, 115, 70, 3, 1503, 0, 0, { sp = 37 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27702] = { "Gladiator's Lamellar Chestpiece", 5, 404, 123, 70, 4, 2, 0, 0, { armor = 1547, int = 25, scrit = 30, sp = 20, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27703] = { "Gladiator's Lamellar Gauntlets", 10, 404, 123, 70, 4, 2, 0, 0, { armor = 967, int = 24, scrit = 24, sp = 28, sta = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[27704] = { "Gladiator's Lamellar Helm", 1, 404, 123, 70, 4, 2, 0, 0, { armor = 1257, int = 21, scrit = 22, sp = 33, sta = 57 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27705] = { "Gladiator's Lamellar Legguards", 7, 404, 123, 70, 4, 2, 0, 0, { armor = 1353, int = 21, scrit = 32, sp = 37, sta = 57 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27706] = { "Gladiator's Lamellar Shoulders", 3, 404, 123, 70, 4, 2, 0, 0, { armor = 1160, int = 18, scrit = 24, sp = 19, sta = 34 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[27707] = { "Gladiator's Satin Gloves", 10, 401, 123, 70, 4, 16, 0, 0, { armor = 129, int = 20, sp = 28, sta = 40 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[27708] = { "Gladiator's Satin Hood", 1, 401, 123, 70, 4, 16, 0, 0, { armor = 168, int = 20, sp = 32, sta = 60 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27709] = { "Gladiator's Satin Leggings", 7, 401, 123, 70, 4, 16, 0, 0, { armor = 181, int = 30, sp = 49, sta = 60 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27710] = { "Gladiator's Satin Mantle", 3, 401, 123, 70, 4, 16, 0, 0, { armor = 155, int = 22, sp = 22, sta = 40 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[27711] = { "Gladiator's Satin Robe", 20, 401, 123, 70, 4, 16, 0, 0, { armor = 207, int = 26, sp = 32, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27712] = { "Shackles of Quagmirran", 9, 402, 115, 70, 3, 1103, 0, 0, { agi = 20, ap = 40, armor = 128, sta = 18 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27713] = { "Pauldrons of Desolation", 3, 403, 115, 70, 3, 71, 0, 0, { agi = 23, armor = 489, hit = 17, int = 19, sta = 16 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27714] = { "Swamplight Lantern", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 22, mp5 = 8, sp = 21 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27722] = { "Gloves of Marshmanship", 10, 403, 93, 0, 2, 71, 0, 0, { agi = 17, ap = 34, armor = 303, hit = 16 }, { { "Q", 9817, "Leader of the Bloodscale", 0, 8, 0, 63, 58, { 9817, "Leader of the Bloodscale", 1, 0, 1 }, { 9817, "Leader of the Bloodscale", 1, 0, 1 }, 0 } } },
	[27733] = { "Warden's Ring of Precision", 11, 400, 93, 0, 2, 1503, 0, 0, { agi = 12, ap = 26, hit = 12 }, { { "Q", 9731, "Drain Schematics", 0, 8, 0, 63, 59, { 9731, "Drain Schematics", 0, 0, 1 }, { 9731, "Drain Schematics", 0, 0, 1 }, 0 } } },
	[27737] = { "Moonglade Shoulders", 3, 402, 115, 70, 3, 1103, 0, 0, { agi = 12, armor = 219, int = 19, sp = 15, spi = 18, sta = 18, str = 13 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27738] = { "Incanter's Pauldrons", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 17, sp = 20, spi = 16, sta = 24 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27739] = { "Spaulders of the Righteous", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, def = 20, int = 22, sp = 15, sta = 22 }, { { "D", 553, 0.2, "Laj" }, { "D", 10553, 0.2, "Laj" } } },
	[27740] = { "Band of Ursol", 11, 400, 115, 70, 3, 1503, 0, 0, { agi = 12, sta = 22, str = 23 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27741] = { "Bleeding Hollow Warhammer", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 17, scrit = 16, sp = 121, speed = 2.4, sta = 12, wdps = 41.4 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27742] = { "Mage-Fury Girdle", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, int = 23, scrit = 20, sp = 28, sta = 22 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27743] = { "Girdle of Living Flame", 6, 403, 115, 70, 3, 71, 0, 1, { armor = 367, int = 17, shit = 16, sp = 29, sta = 15 }, { { "D", 10546, 0.167, "Hungarfen" } } },
	[27745] = { "Hungarhide Gauntlets", 10, 403, 115, 70, 3, 71, 0, 0, { agi = 27, ap = 44, armor = 407, int = 20, sta = 21 }, { { "D", 10546, 0.167, "Hungarfen" } } },
	[27746] = { "Arcanium Signet Bands", 9, 401, 115, 70, 3, 1503, 0, 0, { armor = 68, int = 15, sp = 30, sta = 14 }, { { "D", 10546, 0.167, "Hungarfen" } } },
	[27747] = { "Boggspine Knuckles", 22, 213, 115, 70, 3, 1101, 0, 0, { agi = 15, ap = 10, hit = 11, speed = 2.6, sta = 10, wdps = 71.7 }, { { "D", 10546, 0.167, "Hungarfen" } } },
	[27748] = { "Cassock of the Loyal", 7, 404, 115, 70, 3, 3, 0, 0, { armor = 1019, int = 34, scrit = 25, sp = 36, sta = 30 }, { { "D", 10546, 0.167, "Hungarfen" } } },
	[27755] = { "Girdle of Gallantry", 6, 404, 115, 70, 3, 3, 0, 0, { agi = 14, armor = 655, int = 13, sta = 22, str = 27 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27757] = { "Greatstaff of the Leviathan", 17, 210, 115, 70, 3, 1493, 0, 0, { armor = 360, fap = 539, speed = 2.4, sta = 36, str = 39, wdps = 63 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27758] = { "Hydra-fang Necklace", 2, 400, 115, 70, 3, 1503, 0, 0, { int = 16, shit = 16, sp = 19, sta = 17 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27759] = { "Headdress of the Tides", 1, 403, 115, 70, 3, 71, 0, 0, { armor = 530, int = 35, mp5 = 11, sp = 39, sta = 30 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27760] = { "Dunewind Sash", 6, 402, 115, 70, 3, 1103, 0, 0, { agi = 21, ap = 50, armor = 164, sta = 16 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27761] = { "Ring of the Shadow Deeps", 11, 400, 115, 70, 3, 1503, 0, 0, { ap = 24, crit = 21, hit = 13, sta = 15 }, { { "D", 10546, 0.167, "Ghaz'an" } } },
	[27762] = { "Weathered Band of the Swamplord", 11, 400, 115, 70, 3, 1503, 0, 0, { crit = 21, int = 14, str = 20 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27763] = { "Crown of the Forest Lord", 1, 402, 115, 70, 3, 1103, 0, 0, { armor = 237, int = 30, sp = 36, spi = 27, sta = 26 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27764] = { "Hands of the Sun", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, fire = 34, int = 23, scrit = 21, sta = 22 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27765] = { "Armwraps of Disdain", 9, 402, 115, 70, 3, 1103, 0, 0, { ap = 38, armor = 128, crit = 20, sta = 18 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27766] = { "Swampstone Necklace", 2, 400, 115, 70, 3, 1503, 0, 0, { int = 15, sp = 21, spi = 18, sta = 14 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27767] = { "Bogreaver", 13, 200, 115, 70, 3, 71, 0, 0, { ap = 28, crit = 18, speed = 1.7, sta = 15, wdps = 71.8 }, { { "D", 10546, 0.167, "Swamplord Musel'ek" } } },
	[27768] = { "Oracle Belt of Timeless Mystery", 6, 401, 115, 70, 3, 400, 0, 0, { armor = 205, int = 24, sp = 29, spi = 17, sta = 22 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27769] = { "Endbringer", 17, 208, 115, 70, 3, 7, 0, 0, { crit = 45, speed = 3.4, sta = 28, str = 29, wdps = 93.2 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27770] = { "Argussian Compass", 12, 400, 115, 70, 3, 1503, 0, 0, { sta = 36 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27771] = { "Doomplate Shoulderguards", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, crit = 20, sta = 22, str = 19 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27772] = { "Stormshield of Renewal", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, bv = 86, int = 16, sp = 30, sta = 12 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27773] = { "Barbaric Legstraps", 7, 403, 115, 70, 3, 71, 0, 0, { agi = 25, ap = 56, armor = 570, int = 17, mp5 = 9, sta = 13 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27775] = { "Hallowed Pauldrons", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 17, sp = 22, spi = 20, sta = 10 }, { { "D", 10555, 0.2, "Grandmaster Vorpil" }, { "D", 555, 0.2, "Grandmaster Vorpil" } } },
	[27776] = { "Shoulderpads of Assassination", 3, 402, 115, 70, 3, 1103, 0, 0, { agi = 25, ap = 42, armor = 219, sta = 25 }, { { "D", 556, 0.2, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27778] = { "Spaulders of Oblivion", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 17, sp = 29, sta = 25 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27779] = { "Bone Chain Necklace", 2, 400, 115, 70, 3, 1503, 0, 0, { agi = 19, ap = 36, hit = 13, sta = 18 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27780] = { "Ring of Fabled Hope", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 12, sp = 32, spi = 11 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27781] = { "Demonfang Ritual Helm", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 30, shit = 19, sp = 36, sta = 39 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27783] = { "Moonrage Girdle", 6, 402, 112, 68, 3, 1103, 0, 0, { armor = 160, int = 22, scrit = 20, sp = 25, spi = 21 }, { { "D", 545, 0.2, "Hydromancer Thespia" }, { "D", 10545, 0.2, "Hydromancer Thespia" } } },
	[27784] = { "Scintillating Coral Band", 11, 400, 112, 68, 3, 1503, 0, 0, { int = 15, scrit = 17, sp = 21, sta = 14 }, { { "D", 545, 0.2, "Hydromancer Thespia" }, { "D", 10545, 0.2, "Hydromancer Thespia" } } },
	[27787] = { "Chestguard of No Remorse", 5, 402, 112, 68, 3, 1103, 0, 0, { ap = 92, armor = 285, crit = 21, sta = 35 }, { { "D", 545, 0.2, "Hydromancer Thespia" }, { "D", 10545, 0.2, "Hydromancer Thespia" } } },
	[27788] = { "Bloodsworn Warboots", 8, 404, 112, 68, 3, 3, 0, 0, { armor = 780, hit = 17, sta = 29, str = 31 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[27789] = { "Cloak of Whispering Shells", 16, 401, 112, 68, 3, 1503, 0, 0, { armor = 76, int = 16, mp5 = 5, sp = 21, sta = 15 }, { { "D", 545, 0.2, "Hydromancer Thespia" }, { "D", 10545, 0.2, "Hydromancer Thespia" } } },
	[27790] = { "Mask of Penance", 1, 404, 112, 68, 3, 3, 0, 0, { armor = 922, int = 30, mp5 = 13, sp = 35, sta = 27 }, { { "D", 545, 0.2, "Mekgineer Steamrigger" }, { "D", 10545, 0.2, "Mekgineer Steamrigger" } } },
	[27791] = { "Serpentcrest Life-Staff", 17, 210, 112, 68, 3, 1493, 0, 0, { int = 27, sp = 121, speed = 2.4, spi = 46, sta = 27, wdps = 59.9 }, { { "D", 545, 0.2, "Mekgineer Steamrigger" }, { "D", 10545, 0.2, "Mekgineer Steamrigger" } } },
	[27792] = { "Steam-Hinge Chain of Valor", 2, 400, 112, 68, 3, 1503, 0, 0, { block = 19, bv = 29, sta = 26 }, { { "D", 545, 0.2, "Mekgineer Steamrigger" }, { "D", 10545, 0.2, "Mekgineer Steamrigger" } } },
	[27793] = { "Earth Mantle Handwraps", 10, 403, 112, 68, 3, 71, 0, 0, { armor = 397, int = 18, scrit = 16, sp = 19, sta = 21 }, { { "D", 545, 0.2, "Mekgineer Steamrigger" }, { "D", 10545, 0.2, "Mekgineer Steamrigger" } } },
	[27794] = { "Recoilless Rocket Ripper X-54", 26, 203, 112, 68, 3, 13, 0, 0, { crit = 16, speed = 2.9, sta = 13, wdps = 64.7 }, { { "D", 545, 0.2, "Mekgineer Steamrigger" }, { "D", 10545, 0.2, "Mekgineer Steamrigger" } } },
	[27795] = { "Sash of Serpentra", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, int = 21, shit = 17, sp = 25, sta = 31 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27796] = { "Mana-Etched Spaulders", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 17, scrit = 16, sp = 20, sta = 25 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27797] = { "Wastewalker Shoulderpads", 3, 402, 115, 70, 3, 1103, 0, 0, { agi = 25, ap = 34, armor = 219, hit = 16, sta = 13 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[27798] = { "Gauntlets of Vindication", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, int = 25, mp5 = 9, sp = 11, sta = 24 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27799] = { "Vermillion Robes of the Dominant", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 33, shit = 12, sp = 42, sta = 37 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27800] = { "Earthsoul Britches", 7, 402, 115, 70, 3, 1103, 0, 0, { armor = 256, int = 33, sp = 39, spi = 26, sta = 24 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[27801] = { "Beast Lord Mantle", 3, 403, 115, 70, 3, 71, 0, 0, { agi = 25, ap = 34, armor = 489, int = 12, mp5 = 6 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27802] = { "Tidefury Shoulderguards", 3, 403, 115, 70, 3, 71, 0, 0, { armor = 489, int = 23, mp5 = 8, sp = 19, sta = 18 }, { { "D", 540, 0.2, "Warbringer O'mrogg" }, { "D", 10540, 0.2, "Warbringer O'mrogg" } } },
	[27803] = { "Shoulderguards of the Bold", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, def = 17, sta = 25, str = 25 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27804] = { "Devilshark Cape", 16, 401, 115, 70, 3, 1503, 0, 1, { armor = 78, bv = 29, def = 20, dodge = 18, sta = 22 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27805] = { "Ring of the Silver Hand", 11, 400, 115, 70, 3, 1503, 0, 0, { def = 19, int = 18, mp5 = 6, sta = 18 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27806] = { "Fathomheart Gauntlets", 10, 403, 115, 70, 3, 71, 0, 0, { armor = 407, int = 25, mp5 = 9, sp = 29, sta = 24 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27813] = { "Boots of the Colossus", 8, 404, 115, 70, 3, 3, 0, 0, { armor = 800, def = 19, sta = 27, str = 22 }, { { "D", 10557, 0.166, "Pandemonius" } } },
	[27814] = { "Twinblade of Mastery", 13, 215, 115, 70, 3, 1501, 0, 0, { crit = 21, exp = 11, speed = 1.4, sta = 12, wdps = 71.8 }, { { "D", 10557, 0.166, "Pandemonius" } } },
	[27816] = { "Mindrage Pauldrons", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 15, sp = 34, spen = 10, sta = 22 }, { { "D", 10557, 0.166, "Pandemonius" } } },
	[27817] = { "Starbolt Longbow", 15, 202, 115, 70, 3, 13, 0, 0, { crit = 15, speed = 2.8, sta = 19, wdps = 66.4 }, { { "D", 10557, 0.166, "Pandemonius" } } },
	[27818] = { "Starry Robes of the Crescent", 20, 402, 115, 70, 3, 1103, 0, 0, { armor = 292, int = 30, scrit = 19, sp = 39, spi = 24, sta = 23 }, { { "D", 10557, 0.166, "Pandemonius" } } },
	[27821] = { "Extravagant Boots of Malice", 8, 401, 115, 70, 3, 1503, 0, 0, { armor = 107, int = 24, shit = 14, sp = 30, sta = 27 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27822] = { "Crystal Band of Valor", 11, 400, 115, 70, 3, 1503, 0, 0, { def = 22, hit = 16, sta = 27 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27823] = { "Shard Encrusted Breastplate", 5, 403, 115, 70, 3, 71, 0, 0, { agi = 32, ap = 70, armor = 652, int = 23, mp5 = 4, sta = 24 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27824] = { "Robe of the Great Dark Beyond", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 30, scrit = 23, sp = 39, spi = 18, sta = 25 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27825] = { "Predatory Gloves", 10, 402, 115, 70, 3, 1103, 0, 0, { ap = 48, armor = 183, crit = 21, hit = 19, sta = 16 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27826] = { "Mantle of the Sea Wolf", 3, 403, 115, 70, 3, 71, 0, 0, { armor = 489, int = 25, mp5 = 10, sp = 27, sta = 22 }, { { "D", 10557, 0.166, "Tavarok" } } },
	[27827] = { "Lucid Dream Bracers", 9, 402, 115, 70, 3, 1103, 0, 0, { armor = 128, int = 15, sp = 20, spi = 17, sta = 13 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27828] = { "Warp-Scarab Brooch", 12, 400, 115, 70, 3, 1503, 0, 0, { mp5 = 16 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27829] = { "Axe of the Nexus-Kings", 17, 201, 115, 70, 3, 71, 0, 0, { ap = 72, crit = 35, speed = 3.4, sta = 33, wdps = 93.2 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27831] = { "Mantle of the Unforgiven", 3, 402, 115, 70, 3, 1103, 0, 0, { ap = 52, armor = 219, crit = 21, hit = 12, sta = 25 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27835] = { "Stillwater Girdle", 6, 403, 115, 70, 3, 71, 0, 1, { armor = 367, int = 26, mp5 = 10, sp = 28, sta = 18 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27837] = { "Wastewalker Leggings", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 31, ap = 28, armor = 256, hit = 19, sta = 27 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27838] = { "Incanter's Trousers", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 30, scrit = 18, sp = 42, spi = 17, sta = 25 }, { { "D", 556, 0.2, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27839] = { "Legplates of the Righteous", 7, 404, 115, 70, 3, 3, 0, 0, { armor = 1019, def = 26, int = 24, mp5 = 13, sp = 28, sta = 27 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[27840] = { "Scepter of Sha'tar", 17, 205, 115, 70, 3, 1091, 0, 0, { crit = 30, int = 26, speed = 3.5, sta = 28, str = 31, wdps = 93.3 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27842] = { "Grand Scepter of the Nexus-Kings", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 43, shit = 19, sp = 121, speed = 2.4, sta = 45, wdps = 63 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27843] = { "Glyph-Lined Sash", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, int = 23, scrit = 9, sp = 30, sta = 21 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27844] = { "Pauldrons of Swift Retribution", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, crit = 19, int = 20, sta = 24, str = 29 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[27845] = { "Magma Plume Boots", 8, 403, 115, 70, 3, 71, 0, 0, { armor = 448, int = 26, shit = 14, sp = 29, sta = 24 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27846] = { "Claw of the Watcher", 21, 213, 115, 70, 3, 1101, 0, 0, { ap = 24, crit = 12, speed = 2.5, wdps = 71.6 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27847] = { "Fanblade Pauldrons", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, def = 20, parry = 15, sta = 22, str = 16 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27848] = { "Embroidered Spellpyre Boots", 8, 401, 115, 70, 3, 1503, 0, 0, { armor = 107, int = 21, sp = 41, sta = 21 }, { { "D", 10542, 0.2, "Broggok" } } },
	[27865] = { "Bracers of Shirrak", 9, 403, 115, 70, 3, 71, 0, 0, { ap = 48, armor = 285, int = 14, mp5 = 6, sta = 17 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27866] = { "Scintillating Headdress of Second Sight", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 27, sp = 39, spi = 32, sta = 24 }, { { "D", 10558, 0.167, "Shirrak the Dead Watcher" } } },
	[27867] = { "Boots of the Unjust", 8, 402, 115, 70, 3, 1103, 0, 0, { ap = 64, armor = 201, crit = 19, hit = 13, sta = 25 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27868] = { "Runesong Dagger", 21, 215, 112, 68, 3, 1501, 0, 1, { int = 11, scrit = 20, sp = 121, speed = 1.5, sta = 12, wdps = 39.4 }, { { "D", 540, 0.2, "Warbringer O'mrogg" }, { "D", 10540, 0.2, "Warbringer O'mrogg" } } },
	[27869] = { "Soulpriest's Ring of Resolve", 11, 400, 115, 70, 3, 1503, 0, 0, { sta = 34 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27870] = { "Doomplate Legguards", 7, 404, 115, 70, 3, 3, 0, 0, { armor = 1019, crit = 27, hit = 17, sta = 33, str = 36 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27871] = { "Maladaar's Blessed Chaplet", 2, 400, 115, 70, 3, 1503, 0, 0, { def = 20, dodge = 12, sta = 30 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27872] = { "The Harvester of Souls", 13, 200, 115, 70, 3, 71, 0, 0, { crit = 15, speed = 2.6, sta = 13, str = 16, wdps = 71.7 }, { { "D", 10558, 0.167, "Exarch Maladaar" } } },
	[27873] = { "Moonglade Pants", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 16, armor = 256, int = 25, sp = 29, spi = 23, sta = 24, str = 25 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[27874] = { "Beast Lord Leggings", 7, 403, 115, 70, 3, 71, 0, 0, { agi = 30, ap = 52, armor = 570, int = 19, mp5 = 9, sta = 25 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[27875] = { "Hallowed Trousers", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 33, mp5 = 9, sp = 39, spi = 18, sta = 25 }, { { "D", 556, 0.2, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27876] = { "Will of the Fallen Exarch", 21, 204, 115, 70, 3, 1115, 0, 0, { sp = 121, speed = 1.8, sta = 19, wdps = 41.4 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[27877] = { "Draenic Wildstaff", 17, 210, 115, 70, 3, 1493, 0, 0, { agi = 32, fap = 539, hit = 22, speed = 2.4, sta = 33, str = 34, wdps = 63 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[27878] = { "Auchenai Death Shroud", 16, 401, 115, 70, 3, 1503, 0, 0, { agi = 15, ap = 36, armor = 78, hit = 17, sta = 15 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[27879] = { "Gladiator's Scaled Chestpiece", 5, 404, 123, 70, 4, 2, 0, 0, { armor = 1547, crit = 26, int = 23, sta = 45, str = 31 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27880] = { "Gladiator's Scaled Gauntlets", 10, 404, 123, 70, 4, 2, 0, 0, { armor = 967, crit = 16, int = 14, sta = 34, str = 36 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[27881] = { "Gladiator's Scaled Helm", 1, 404, 123, 70, 4, 2, 0, 0, { armor = 1257, crit = 16, int = 21, sta = 48, str = 45 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27882] = { "Gladiator's Scaled Legguards", 7, 404, 123, 70, 4, 2, 0, 0, { armor = 1353, crit = 22, int = 21, sta = 54, str = 48 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[27883] = { "Gladiator's Scaled Shoulders", 3, 404, 123, 70, 4, 2, 0, 0, { armor = 1160, crit = 16, int = 15, sta = 34, str = 32 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[27884] = { "Ornate Boots of the Sanctified", 8, 404, 112, 68, 3, 3, 0, 0, { armor = 780, int = 20, sta = 18, str = 37 }, { { "D", 10555, 0.167, "Ambassador Hellmaw" }, { "D", 555, 0.167, "Ambassador Hellmaw" } } },
	[27885] = { "Soul-Wand of the Aldor", 26, 219, 112, 68, 3, 400, 0, 0, { int = 8, sp = 12, speed = 1.8, spi = 10, sta = 9, wdps = 125.3 }, { { "D", 10555, 0.167, "Ambassador Hellmaw" }, { "D", 555, 0.167, "Ambassador Hellmaw" } } },
	[27887] = { "Platinum Shield of the Valorous", 14, 406, 112, 68, 3, 67, 0, 0, { armor = 3711, bv = 83, def = 24, sta = 33 }, { { "D", 10555, 0.167, "Ambassador Hellmaw" }, { "D", 555, 0.167, "Ambassador Hellmaw" } } },
	[27888] = { "Dream-Wing Helm", 1, 403, 112, 68, 3, 71, 0, 0, { ap = 66, armor = 516, crit = 20, hit = 13, int = 25, mp5 = 8, sta = 16 }, { { "D", 10555, 0.167, "Ambassador Hellmaw" }, { "D", 555, 0.167, "Ambassador Hellmaw" } } },
	[27889] = { "Jaedenfire Gloves of Annihilation", 10, 401, 112, 68, 3, 1503, 0, 0, { armor = 95, int = 25, shadow = 39, sta = 25 }, { { "D", 10555, 0.167, "Ambassador Hellmaw" }, { "D", 555, 0.167, "Ambassador Hellmaw" } } },
	[27890] = { "Wand of the Netherwing", 26, 219, 112, 68, 3, 400, 0, 0, { sp = 16, speed = 1.8, sta = 19, wdps = 125.3 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[27891] = { "Adamantine Figurine", 12, 400, 112, 68, 3, 1503, 0, 0, { def = 32 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[27892] = { "Cloak of the Inciter", 16, 401, 112, 68, 3, 1503, 0, 0, { ap = 30, armor = 76, crit = 18, hit = 16, sta = 15 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[27893] = { "Ornate Leggings of the Venerated", 7, 404, 112, 68, 3, 3, 0, 0, { armor = 993, int = 25, sta = 21, str = 35 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[27895] = { "Band of Many Prisms", 11, 400, 112, 68, 3, 1503, 0, 0, { armor = 190 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27897] = { "Breastplate of Many Graces", 5, 404, 112, 68, 3, 3, 0, 0, { armor = 1135, int = 28, mp5 = 14, sp = 33, sta = 40 }, { { "D", 10555, 0.2, "Grandmaster Vorpil" }, { "D", 555, 0.2, "Grandmaster Vorpil" } } },
	[27898] = { "Wrathfire Hand-Cannon", 26, 203, 112, 68, 3, 13, 0, 0, { ap = 30, crit = 10, speed = 2, wdps = 64.5 }, { { "D", 10555, 0.2, "Grandmaster Vorpil" }, { "D", 555, 0.2, "Grandmaster Vorpil" } } },
	[27899] = { "Mana Wrath", 21, 207, 115, 70, 3, 399, 0, 1, { int = 18, sp = 126, speed = 1.8, sta = 24, wdps = 41.4 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[27901] = { "Blackout Truncheon", 13, 204, 112, 68, 3, 1115, 0, 0, { speed = 1.5, wdps = 69.7 }, { { "D", 10555, 0.2, "Grandmaster Vorpil" }, { "D", 555, 0.2, "Grandmaster Vorpil" } } },
	[27902] = { "Silent Slippers of Meditation", 8, 401, 115, 70, 3, 1503, 0, 0, { armor = 107, int = 25, sp = 26, spi = 21, sta = 24 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27903] = { "Sonic Spear", 17, 206, 115, 70, 3, 1031, 0, 0, { agi = 35, ap = 62, hit = 24, speed = 3.5, sta = 30, wdps = 93.3 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27904] = { "Resounding Ring of Glory", 11, 400, 115, 70, 3, 1503, 0, 0, { hit = 15, sta = 24, str = 24 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[27905] = { "Greatsword of Horrid Dreams", 21, 207, 115, 70, 3, 399, 0, 1, { int = 14, shit = 14, sp = 130, speed = 1.8, sta = 15, wdps = 41.4 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27906] = { "Crimsonforge Breastplate", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164, crit = 26, hit = 16, sta = 45, str = 36 }, { { "D", 10543, 0.167, "Omor the Unscarred" } } },
	[27907] = { "Mana-Etched Pantaloons", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 32, scrit = 21, sp = 33, spen = 18, sta = 34 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27908] = { "Leggings of Assassination", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 40, ap = 44, armor = 256, hit = 22, sta = 33 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27909] = { "Tidefury Kilt", 7, 403, 115, 70, 3, 71, 0, 0, { armor = 570, int = 31, scrit = 19, sp = 35, sta = 39 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27910] = { "Silvermoon Crest Shield", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, bv = 86, int = 20, mp5 = 6, sp = 23 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27911] = { "Epoch's Whispering Cinch", 6, 402, 115, 70, 3, 1103, 0, 0, { agi = 25, ap = 40, armor = 164, hit = 17, sta = 24 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[27912] = { "Harness of the Deep Currents", 5, 403, 115, 70, 3, 71, 0, 0, { armor = 652, int = 30, mp5 = 13, sp = 36, sta = 28 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27913] = { "Whispering Blade of Slaying", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 26, exp = 15, speed = 1.9, sta = 21, wdps = 71.8 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[27914] = { "Moonstrider Boots", 8, 402, 112, 68, 3, 1103, 0, 0, { armor = 196, int = 22, mp5 = 8, scrit = 20, sp = 25, sta = 21 }, { { "D", 556, 0.166, "Darkweaver Syth" }, { "D", 10556, 0.167, "Darkweaver Syth" } } },
	[27915] = { "Sky-Hunter Swift Boots", 8, 403, 112, 68, 3, 71, 0, 0, { agi = 25, ap = 26, armor = 437, int = 24, mp5 = 6, sta = 19 }, { { "D", 556, 0.166, "Darkweaver Syth" }, { "D", 10556, 0.167, "Darkweaver Syth" } } },
	[27916] = { "Sethekk Feather-Darts", 25, 216, 112, 68, 3, 13, 0, 0, { agi = 15, ap = 22, speed = 1.6, wdps = 62.5 }, { { "D", 556, 0.166, "Darkweaver Syth" }, { "D", 10556, 0.167, "Darkweaver Syth" } } },
	[27918] = { "Bands of Syth", 9, 404, 112, 68, 3, 3, 0, 0, { agi = 19, armor = 497, sta = 18, str = 21 }, { { "D", 556, 0.166, "Darkweaver Syth" }, { "D", 10556, 0.167, "Darkweaver Syth" } } },
	[27919] = { "Light-Woven Slippers", 8, 401, 112, 68, 3, 1503, 0, 0, { armor = 105, int = 24, mp5 = 13, sp = 15, spi = 13, sta = 19 }, { { "D", 556, 0.166, "Darkweaver Syth" }, { "D", 10556, 0.167, "Darkweaver Syth" } } },
	[27925] = { "Ravenclaw Band", 11, 400, 115, 68, 3, 1503, 0, 0, { agi = 20, ap = 30, hit = 13, sta = 15 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27936] = { "Greaves of Desolation", 7, 403, 115, 68, 3, 71, 0, 0, { ap = 66, armor = 570, crit = 22, hit = 12, int = 33, sta = 24 }, { { "D", 556, 0.2, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27937] = { "Sky Breaker", 21, 204, 115, 68, 3, 1115, 0, 0, { int = 20, sp = 132, speed = 1.8, sta = 13, wdps = 41.4 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[27938] = { "Savage Mask of the Lynx Lord", 1, 402, 115, 70, 3, 1103, 0, 0, { agi = 35, ap = 58, armor = 237, hit = 15, sta = 34 }, { { "D", 10546, 0.167, "The Black Stalker" } } },
	[27946] = { "Avian Cloak of Feathers", 16, 401, 115, 68, 3, 1503, 0, 0, { armor = 78, int = 18, mp5 = 6, sp = 22, spi = 12 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27948] = { "Trousers of Oblivion", 7, 401, 115, 68, 3, 1503, 0, 0, { armor = 136, int = 33, shit = 12, sp = 39, sta = 42 }, { { "D", 556, 0.2, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27977] = { "Legplates of the Bold", 7, 404, 115, 68, 3, 3, 0, 0, { agi = 19, armor = 1019, def = 26, sta = 45, str = 31 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[27980] = { "Terokk's Nightmace", 13, 204, 115, 68, 3, 1115, 0, 0, { exp = 19, speed = 2, sta = 25, wdps = 71.8 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27981] = { "Sethekk Oracle Cloak", 16, 401, 115, 68, 3, 1503, 0, 0, { armor = 78, int = 18, shit = 12, sp = 22, sta = 18 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27985] = { "Deathforge Girdle", 6, 404, 115, 68, 3, 3, 0, 0, { armor = 655, crit = 20, sta = 25, str = 22 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27986] = { "Crow Wing Reaper", 17, 201, 115, 68, 3, 71, 0, 0, { agi = 17, speed = 3.4, sta = 33, str = 28, wdps = 93.2 }, { { "D", 556, 0.167, "Talon King Ikiss" }, { "D", 10556, 0.091, "Talon King Ikiss" } } },
	[27987] = { "Melmorta's Twilight Longbow", 15, 202, 112, 68, 3, 13, 0, 0, { ap = 30, speed = 3, sta = 15, wdps = 64.5 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[27988] = { "Burnoose of Shifting Ages", 16, 401, 112, 68, 3, 1503, 0, 1, { armor = 216, bv = 29, def = 26, sta = 15 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[27993] = { "Mask of Inner Fire", 1, 403, 112, 68, 3, 71, 0, 0, { armor = 516, int = 33, scrit = 22, sp = 37, sta = 30 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[27994] = { "Mantle of Three Terrors", 3, 401, 112, 68, 3, 1503, 0, 0, { armor = 114, int = 25, shit = 12, sp = 29, sta = 29 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[27995] = { "Sun-Gilded Shouldercaps", 3, 402, 112, 68, 3, 1103, 0, 0, { agi = 25, ap = 48, armor = 214, hit = 15, sta = 26 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[27996] = { "Ring of Spiritual Precision", 11, 400, 112, 68, 3, 1503, 0, 0, { int = 18, mp5 = 9, spi = 15, sta = 13 }, { { "D", 10269, 0.167, "Chrono Lord Deja" }, { "D", 269, 0.167, "Chrono Lord Deja" } } },
	[28030] = { "Spell-slinger's Protector", 16, 401, 97, 0, 3, 1503, 0, 0, { armor = 66, int = 14, scrit = 13, sp = 16, spi = 9, sta = 15 }, { { "Q", 10111, "Bring Me The Egg!", 0, 8, 0, 66, 64, { 10109, "I Must Have Them!", 1, 0, 2 }, { 10109, "I Must Have Them!", 1, 0, 2 }, 0 } } },
	[28031] = { "Nomad's Woven Cloak", 16, 401, 97, 0, 3, 1503, 0, 0, { agi = 14, armor = 66, hit = 13, sta = 21, str = 14 }, { { "Q", 10111, "Bring Me The Egg!", 0, 8, 0, 66, 64, { 10109, "I Must Have Them!", 1, 0, 2 }, { 10109, "I Must Have Them!", 1, 0, 2 }, 0 } } },
	[28032] = { "Delicate Green Poncho", 16, 401, 97, 0, 3, 1503, 0, 0, { agi = 14, ap = 28, armor = 66, hit = 14, sta = 19 }, { { "Q", 10111, "Bring Me The Egg!", 0, 8, 0, 66, 64, { 10109, "I Must Have Them!", 1, 0, 2 }, { 10109, "I Must Have Them!", 1, 0, 2 }, 0 } } },
	[28033] = { "Epoch-Mender", 17, 210, 112, 68, 3, 1493, 0, 0, { int = 35, mp5 = 15, sp = 121, speed = 2.4, sta = 37, wdps = 59.9 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28034] = { "Hourglass of the Unraveller", 12, 400, 112, 68, 3, 1503, 0, 0, { crit = 32 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28041] = { "Bladefist's Breadth", 12, 400, 88, 0, 3, 1503, 0, 1, { crit = 26 }, { { "Q", 10136, "Cruel's Intentions", 0, 8, 690, 63, 58, { 10133, "Mission: Kill the Messenger", 0, 0, 3 }, { 9407, "Through the Dark Portal", 1, 0, 14 }, 0 }, { "Q", 10400, "Overlord", 0, 8, 1101, 63, 58, { 10395, "The Dark Missive", 0, 0, 2 }, { 10398, "Return to Honor Hold", 0, 0, 2 }, 0 } } },
	[28042] = { "Regal Protectorate", 12, 400, 88, 0, 3, 1503, 0, 1, { def = 26 }, { { "Q", 10136, "Cruel's Intentions", 0, 8, 690, 63, 58, { 10133, "Mission: Kill the Messenger", 0, 0, 3 }, { 9407, "Through the Dark Portal", 1, 0, 14 }, 0 }, { "Q", 10400, "Overlord", 0, 8, 1101, 63, 58, { 10395, "The Dark Missive", 0, 0, 2 }, { 10398, "Return to Honor Hold", 0, 0, 2 }, 0 } } },
	[28075] = { "Destroyers' Mantle", 3, 401, 91, 0, 3, 1503, 0, 0, { armor = 94, int = 12, scrit = 9, sp = 35, spi = 8, sta = 12 }, { { "Q", 10351, "Natural Remedies", 0, 8, 0, 63, 61, { 10134, "Crimson Crystal Clue", 0, 0, 3 }, { 10134, "Crimson Crystal Clue", 0, 0, 3 }, 0 } } },
	[28121] = { "Icon of Unyielding Courage", 12, 400, 115, 70, 3, 1503, 0, 0, { hit = 30 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[28124] = { "Liar's Cord", 6, 402, 115, 70, 3, 1103, 0, 0, { ap = 34, armor = 164, crit = 18, sta = 24 }, { { "D", 10547, 0.167, "Rokmar the Crackler" } } },
	[28126] = { "Gladiator's Dragonhide Gloves", 10, 402, 123, 70, 4, 1024, 0, 0, { agi = 19, armor = 283, int = 18, sp = 7, sta = 33, str = 30 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28127] = { "Gladiator's Dragonhide Helm", 1, 402, 123, 70, 4, 1024, 0, 0, { agi = 20, armor = 356, int = 19, sp = 25, sta = 45, str = 33 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28128] = { "Gladiator's Dragonhide Legguards", 7, 402, 123, 70, 4, 1024, 0, 0, { agi = 29, armor = 400, int = 25, sp = 12, sta = 45, str = 40 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28129] = { "Gladiator's Dragonhide Spaulders", 3, 402, 123, 70, 4, 1024, 0, 0, { agi = 17, armor = 331, int = 12, sp = 15, sta = 33, str = 28 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[28130] = { "Gladiator's Dragonhide Tunic", 5, 402, 123, 70, 4, 1024, 0, 0, { agi = 20, armor = 429, int = 18, sp = 15, sta = 42, str = 32 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28134] = { "Brooch of Heightened Potential", 2, 400, 112, 68, 3, 1503, 0, 0, { int = 14, scrit = 14, shit = 9, sp = 22, sta = 15 }, { { "D", 10555, 0.167, "Blackheart the Inciter" }, { "D", 555, 0.167, "Blackheart the Inciter" } } },
	[28136] = { "Gladiator's Wyrmhide Gloves", 10, 402, 123, 70, 4, 1024, 0, 0, { armor = 283, int = 21, mp5 = 8, sp = 37, sta = 33 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28137] = { "Gladiator's Wyrmhide Helm", 1, 402, 123, 70, 4, 1024, 0, 0, { armor = 356, int = 25, mp5 = 9, sp = 43, sta = 45 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28138] = { "Gladiator's Wyrmhide Legguards", 7, 402, 123, 70, 4, 1024, 0, 0, { armor = 400, int = 29, mp5 = 13, sp = 50, sta = 45 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28139] = { "Gladiator's Wyrmhide Spaulders", 3, 402, 123, 70, 4, 1024, 0, 0, { armor = 331, int = 14, mp5 = 5, sp = 28, sta = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[28140] = { "Gladiator's Wyrmhide Tunic", 5, 402, 123, 70, 4, 1024, 0, 0, { armor = 429, int = 22, mp5 = 8, sp = 46, sta = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28166] = { "Shield of the Void", 14, 406, 97, 64, 3, 67, 0, 0, { armor = 3234, bv = 116, def = 16, sta = 24 }, { { "D", 557, 0.166, "Pandemonius" } } },
	[28167] = { "Sha'tari Wrought Armguards", 9, 404, 115, 0, 3, 3, 0, 0, { armor = 509, def = 12, sta = 18, str = 20 }, { { "Q", 10091, "The Soul Devices", 0, 8, 0, 70, 68, { 10178, "Find Spy To'gun", 1, 0, 2 }, { 10178, "Find Spy To'gun", 1, 0, 2 }, 0 } } },
	[28168] = { "Insignia of the Mag'hari Hero", 2, 400, 103, 0, 3, 1503, 0, 0, { ap = 30, crit = 15, hit = 14, sta = 21 }, { { "Q", 10212, "Hero of the Mag'har", 0, 8, 690, 68, 66, { 10212, "Hero of the Mag'har", 1, 0, 1 }, { 9983, "He Called Himself Altruis...", 1, 0, 22 }, 0 } } },
	[28169] = { "Mag'hari Ritualist's Horns", 1, 401, 103, 0, 3, 1503, 0, 0, { armor = 114, int = 16, scrit = 15, shit = 12, sp = 50, sta = 18 }, { { "Q", 10212, "Hero of the Mag'har", 0, 8, 690, 68, 66, { 10212, "Hero of the Mag'har", 1, 0, 1 }, { 9983, "He Called Himself Altruis...", 1, 0, 22 }, 0 } } },
	[28171] = { "Spymistress's Wristguards", 9, 402, 115, 0, 3, 1103, 0, 0, { agi = 18, armor = 128, hit = 15, sta = 15 }, { { "Q", 10091, "The Soul Devices", 0, 8, 0, 70, 68, { 10178, "Find Spy To'gun", 1, 0, 2 }, { 10178, "Find Spy To'gun", 1, 0, 2 }, 0 } } },
	[28172] = { "Mag'hari Scout's Tunic", 5, 402, 103, 0, 3, 1103, 0, 0, { agi = 23, ap = 86, armor = 263, hit = 12, sta = 18 }, { { "Q", 10212, "Hero of the Mag'har", 0, 8, 690, 68, 66, { 10212, "Hero of the Mag'har", 1, 0, 1 }, { 9983, "He Called Himself Altruis...", 1, 0, 22 }, 0 } } },
	[28173] = { "Mag'hari Huntsman's Leggings", 7, 403, 103, 0, 3, 71, 0, 0, { agi = 16, ap = 86, armor = 513, hit = 15, int = 12, sta = 18 }, { { "Q", 10212, "Hero of the Mag'har", 0, 8, 690, 68, 66, { 10212, "Hero of the Mag'har", 1, 0, 1 }, { 9983, "He Called Himself Altruis...", 1, 0, 22 }, 0 } } },
	[28174] = { "Shattrath Wraps", 9, 401, 115, 0, 3, 1503, 0, 0, { armor = 68, int = 15, sp = 21, sta = 15 }, { { "Q", 10091, "The Soul Devices", 0, 8, 0, 70, 68, { 10178, "Find Spy To'gun", 1, 0, 2 }, { 10178, "Find Spy To'gun", 1, 0, 2 }, 0 } } },
	[28175] = { "Mag'hari Warlord's Legplates", 7, 404, 103, 0, 3, 3, 0, 0, { armor = 917, crit = 12, def = 16, hit = 15, sta = 64, str = 12 }, { { "Q", 10212, "Hero of the Mag'har", 0, 8, 690, 68, 66, { 10212, "Hero of the Mag'har", 1, 0, 1 }, { 9983, "He Called Himself Altruis...", 1, 0, 22 }, 0 } } },
	[28179] = { "Shattrath Jumpers", 8, 401, 115, 0, 3, 1503, 0, 0, { armor = 107, int = 17, sp = 29, sta = 25 }, { { "Q", 10095, "Into the Heart of the Labyrinth", 0, 8, 0, 70, 68, { 10177, "Trouble at Auchindoun", 1, 0, 3 }, { 10177, "Trouble at Auchindoun", 1, 0, 3 }, 0 } } },
	[28180] = { "Myrmidon's Headdress", 1, 404, 115, 0, 3, 3, 0, 0, { armor = 946, def = 33, sta = 37, str = 17 }, { { "Q", 9763, "The Warlord's Hideout", 545, 8, 0, 70, 67, { 9763, "The Warlord's Hideout", 1, 0, 1 }, { 9763, "The Warlord's Hideout", 1, 0, 1 }, 0 } } },
	[28181] = { "Earthwarden's Coif", 1, 403, 115, 0, 3, 71, 0, 0, { agi = 25, ap = 34, armor = 530, int = 18, mp5 = 9, sta = 25 }, { { "Q", 9763, "The Warlord's Hideout", 545, 8, 0, 70, 67, { 9763, "The Warlord's Hideout", 1, 0, 1 }, { 9763, "The Warlord's Hideout", 1, 0, 1 }, 0 } } },
	[28182] = { "Helm of the Claw", 1, 402, 115, 0, 3, 1103, 0, 0, { agi = 25, ap = 66, armor = 237, hit = 14, sta = 21 }, { { "Q", 9763, "The Warlord's Hideout", 545, 8, 0, 70, 67, { 9763, "The Warlord's Hideout", 1, 0, 1 }, { 9763, "The Warlord's Hideout", 1, 0, 1 }, 0 } } },
	[28183] = { "Hydromancer's Headwrap", 1, 401, 115, 0, 3, 1503, 0, 0, { armor = 127, int = 27, sp = 33, sta = 21 }, { { "Q", 9763, "The Warlord's Hideout", 545, 8, 0, 70, 67, { 9763, "The Warlord's Hideout", 1, 0, 1 }, { 9763, "The Warlord's Hideout", 1, 0, 1 }, 0 } } },
	[28184] = { "Millennium Blade", 13, 207, 112, 68, 3, 399, 0, 0, { speed = 2, sta = 19, wdps = 69.5 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28185] = { "Khadgar's Kilt of Abjuration", 7, 401, 112, 68, 3, 1503, 0, 0, { armor = 133, int = 22, sp = 36, spi = 15, sta = 20 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28186] = { "Laughing Skull Battle-Harness", 5, 403, 112, 68, 3, 71, 0, 0, { agi = 28, ap = 40, armor = 635, int = 20, sta = 29 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28187] = { "Star-Heart Lamp", 23, 400, 112, 68, 3, 1503, 0, 0, { int = 18, shit = 12, sp = 22, sta = 17 }, { { "D", 10269, 0.167, "Temporus" }, { "D", 269, 0.167, "Temporus" } } },
	[28188] = { "Bloodfire Greatstaff", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 42, scrit = 28, sp = 121, speed = 2.4, sta = 42, wdps = 63 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28189] = { "Latro's Shifting Sword", 13, 207, 115, 70, 3, 399, 0, 0, { agi = 15, ap = 26, exp = 14, speed = 1.4, wdps = 71.8 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28190] = { "Scarab of the Infinite Cycle", 12, 400, 115, 70, 3, 1503, 0, 0, { sp = 37 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28191] = { "Mana-Etched Vestments", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 25, scrit = 17, sp = 29, sta = 25 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28192] = { "Helm of Desolation", 1, 403, 115, 70, 3, 71, 0, 0, { ap = 66, armor = 530, crit = 14, int = 25, sta = 21 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28193] = { "Mana-Etched Crown", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 20, sp = 34, spen = 15, sta = 27 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28194] = { "Primal Surge Bracers", 9, 403, 115, 70, 3, 71, 0, 0, { armor = 285, int = 18, mp5 = 8, sp = 20, sta = 15 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28202] = { "Moonglade Robe", 20, 402, 115, 70, 3, 1103, 0, 0, { agi = 17, armor = 292, int = 17, sp = 29, spi = 14, sta = 16, str = 25 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28203] = { "Breastplate of the Righteous", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164, def = 20, int = 28, sp = 23, sta = 30 }, { { "D", 545, 0.167, "Warlord Kalithresh" }, { "D", 10545, 0.167, "Warlord Kalithresh" } } },
	[28204] = { "Tunic of Assassination", 5, 402, 115, 70, 3, 1103, 0, 0, { agi = 28, ap = 54, armor = 292, sta = 21 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28205] = { "Breastplate of the Bold", 5, 404, 115, 70, 3, 3, 0, 0, { agi = 21, armor = 1164, def = 19, sta = 33, str = 23 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28206] = { "Cowl of the Guiltless", 1, 402, 115, 70, 3, 1103, 0, 0, { ap = 52, armor = 237, dodge = 30, sta = 28 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28207] = { "Pauldrons of the Crimson Flight", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, sta = 28, str = 40 }, { { "D", 10269, 0.167, "Aeonus" }, { "D", 269, 0.167, "Aeonus" } } },
	[28210] = { "Bloodskull Destroyer", 13, 204, 115, 70, 3, 1115, 0, 0, { ap = 22, crit = 21, speed = 2.6, sta = 12, wdps = 71.7 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28211] = { "Lieutenant's Signet of Lordaeron", 11, 400, 115, 70, 3, 1503, 0, 0, { armor = 143, dodge = 21, sta = 30 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28212] = { "Aran's Sorcerous Slacks", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 28, scrit = 21, sp = 23, sta = 29 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28213] = { "Lordaeron Medical Guide", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 10, sp = 25, spi = 16, sta = 12 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28214] = { "Grips of the Lunar Eclipse", 10, 402, 115, 70, 3, 1103, 0, 0, { armor = 183, int = 25, sp = 28, spi = 18, sta = 23 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28215] = { "Mok'Nathal Mask of Battle", 1, 403, 115, 70, 3, 71, 0, 0, { agi = 23, ap = 30, armor = 530, hit = 19, int = 21, sta = 21 }, { { "D", 10560, 0.167, "Lieutenant Drake" } } },
	[28216] = { "Dathrohan's Ceremonial Hammer", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 14, sp = 121, speed = 1.8, spi = 18, sta = 13, wdps = 41.4 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28217] = { "Tarren Mill Vitality Locket", 2, 400, 115, 70, 3, 1503, 0, 0, { sta = 35 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28218] = { "Pontiff's Pantaloons of Prophecy", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 27, sp = 29, spi = 24, sta = 12 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28219] = { "Emerald-Scale Greaves", 7, 403, 115, 70, 3, 71, 0, 0, { agi = 28, ap = 56, armor = 570, int = 20, mp5 = 6 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28220] = { "Moon-Crown Antlers", 1, 402, 115, 70, 3, 1103, 0, 0, { armor = 237, int = 31, shit = 16, sp = 40, spi = 20, sta = 25 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28221] = { "Boots of the Watchful Heart", 8, 404, 115, 70, 3, 3, 0, 0, { armor = 800, int = 26, mp5 = 9, sp = 29, sta = 23 }, { { "D", 10560, 0.167, "Captain Skarloc" } } },
	[28222] = { "Reaver of the Infinites", 17, 201, 115, 70, 3, 71, 0, 0, { ap = 50, speed = 3.6, sta = 22, wdps = 93.2 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28223] = { "Arcanist's Stone", 12, 400, 115, 70, 3, 1503, 0, 0, { shit = 25 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28224] = { "Wastewalker Helm", 1, 402, 115, 70, 3, 1103, 0, 0, { ap = 56, armor = 237, crit = 22, hit = 18, sta = 30 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28225] = { "Doomplate Warhelm", 1, 404, 115, 70, 3, 3, 0, 0, { armor = 946, sta = 39, str = 34 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28226] = { "Timeslicer", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 30, exp = 15, speed = 1.4, sta = 13, wdps = 71.8 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28227] = { "Sparking Arcanite Ring", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 14, scrit = 14, shit = 10, sp = 22, sta = 13 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28228] = { "Beast Lord Cuirass", 5, 403, 115, 70, 3, 71, 0, 0, { agi = 20, ap = 40, armor = 652, int = 24, mp5 = 5, sta = 30 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28229] = { "Incanter's Robe", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 22, scrit = 8, sp = 29, spi = 22, sta = 24 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28230] = { "Hallowed Garments", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 26, sp = 30, spi = 26, sta = 12 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[28231] = { "Tidefury Chestpiece", 5, 403, 115, 70, 3, 71, 0, 0, { armor = 652, int = 22, mp5 = 5, shit = 10, sp = 36, sta = 28 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28232] = { "Robe of Oblivion", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 20, sp = 40, sta = 30 }, { { "D", 10555, 0.083, "Murmur" }, { "D", 555, 0.083, "Murmur" } } },
	[28233] = { "Necklace of Resplendent Hope", 2, 400, 115, 70, 3, 1503, 0, 0, { mp5 = 11, sp = 28 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28244] = { "Pendant of Triumph", 2, 400, 113, 70, 4, 1503, 0, 1, { ap = 36, crit = 10, sta = 28 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 23000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 23000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28245] = { "Pendant of Dominance", 2, 400, 113, 70, 4, 1503, 0, 1, { int = 12, sp = 26, sta = 31 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 23000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 23000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28246] = { "Band of Triumph", 11, 400, 100, 70, 3, 1503, 0, 1, { ap = 32, crit = 16, sta = 21 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 12000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 12000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28247] = { "Band of Dominance", 11, 400, 100, 70, 3, 1503, 0, 1, { sp = 25, sta = 27 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 12000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 12000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28249] = { "Capacitus' Cloak of Calibration", 16, 401, 115, 70, 3, 1503, 0, 0, { agi = 18, armor = 78, sta = 19, str = 22 }, { { "C", 554, 0.2, "Cache of the Legion" }, { "C", 10554, 0.2, "Cache of the Legion" } } },
	[28250] = { "Vestia's Pauldrons of Inner Grace", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 25, mp5 = 10, sp = 26, sta = 24 }, { { "C", 554, 0.2, "Cache of the Legion" }, { "C", 10554, 0.2, "Cache of the Legion" } } },
	[28251] = { "Boots of the Glade-Keeper", 8, 402, 115, 70, 3, 1103, 0, 0, { armor = 201, int = 24, sp = 28, spi = 20, sta = 21 }, { { "C", 554, 0.2, "Cache of the Legion" }, { "C", 10554, 0.2, "Cache of the Legion" } } },
	[28252] = { "Bloodfyre Robes of Annihilation", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 27, sp = 54, sta = 27 }, { { "C", 554, 0.2, "Cache of the Legion" }, { "C", 10554, 0.2, "Cache of the Legion" } } },
	[28253] = { "Plasma Rat's Hyper-Scythe", 17, 206, 115, 70, 3, 1031, 0, 0, { crit = 26, speed = 3.5, sta = 45, str = 42, wdps = 93.3 }, { { "D", 554, 0.2, "Mechano-Lord Capacitus" }, { "D", 10554, 0.2, "Mechano-Lord Capacitus" } } },
	[28254] = { "Warp Engineer's Prismatic Chain", 2, 400, 115, 70, 3, 1503, 0, 0, { int = 18, scrit = 16, sp = 19, sta = 17 }, { { "D", 554, 0.2, "Mechano-Lord Capacitus" }, { "D", 10554, 0.2, "Mechano-Lord Capacitus" } } },
	[28255] = { "Lunar-Claw Pauldrons", 3, 402, 115, 70, 3, 1103, 0, 0, { armor = 219, int = 26, sp = 29, spi = 17, sta = 23 }, { { "D", 554, 0.2, "Mechano-Lord Capacitus" }, { "D", 10554, 0.2, "Mechano-Lord Capacitus" } } },
	[28256] = { "Thoriumweave Cloak", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 390, sta = 35 }, { { "D", 554, 0.2, "Mechano-Lord Capacitus" }, { "D", 10554, 0.2, "Mechano-Lord Capacitus" } } },
	[28257] = { "Hammer of the Penitent", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 16, mp5 = 8, sp = 121, speed = 1.8, spi = 13, wdps = 41.4 }, { { "D", 554, 0.2, "Mechano-Lord Capacitus" }, { "D", 10554, 0.2, "Mechano-Lord Capacitus" } } },
	[28258] = { "Nethershrike", 25, 216, 115, 70, 3, 13, 0, 0, { crit = 16, speed = 1.6, sta = 15, wdps = 64.4 }, { { "D", 554, 0.2, "Nethermancer Sepethrea" }, { "D", 10554, 0.2, "Nethermancer Sepethrea" } } },
	[28259] = { "Cosmic Lifeband", 11, 400, 115, 70, 3, 1503, 0, 0, { mp5 = 9, sp = 30 }, { { "D", 554, 0.2, "Nethermancer Sepethrea" }, { "D", 10554, 0.2, "Nethermancer Sepethrea" } } },
	[28260] = { "Manual of the Nethermancer", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 15, scrit = 19, sp = 21, sta = 12 }, { { "D", 554, 0.2, "Nethermancer Sepethrea" }, { "D", 10554, 0.2, "Nethermancer Sepethrea" } } },
	[28262] = { "Jade-Skull Breastplate", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164, block = 23, def = 25, sta = 50, str = 30 }, { { "D", 554, 0.2, "Nethermancer Sepethrea" }, { "D", 10554, 0.2, "Nethermancer Sepethrea" } } },
	[28263] = { "Stellaris", 13, 200, 115, 70, 3, 71, 0, 0, { agi = 21, ap = 22, speed = 1.9, sta = 12, wdps = 71.6 }, { { "D", 554, 0.2, "Nethermancer Sepethrea" }, { "D", 10554, 0.2, "Nethermancer Sepethrea" } } },
	[28264] = { "Wastewalker Tunic", 5, 402, 115, 70, 3, 1103, 0, 0, { agi = 28, ap = 56, armor = 292, sta = 36 }, { { "D", 10542, 0.167, "Keli'dan the Breaker" } } },
	[28265] = { "Dath'Remar's Ring of Defense", 11, 400, 115, 70, 3, 1503, 0, 0, { block = 15, bv = 78, sta = 15 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28266] = { "Molten Earth Kilt", 7, 403, 115, 70, 3, 71, 0, 0, { armor = 570, int = 32, mp5 = 13, sp = 40, sta = 24 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28267] = { "Edge of the Cosmos", 13, 207, 115, 70, 3, 399, 0, 0, { ap = 30, crit = 16, speed = 2.6, sta = 13, wdps = 71.7 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28268] = { "Natural Mender's Wraps", 10, 402, 115, 70, 3, 1103, 0, 0, { armor = 183, int = 25, sp = 29, spi = 18, sta = 22 }, { { "D", 10558, 0.166, "Avatar of the Martyred" } } },
	[28269] = { "Baba's Cloak of Arcanistry", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, int = 15, scrit = 14, sp = 22, sta = 15 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28275] = { "Beast Lord Helm", 1, 403, 115, 70, 3, 71, 0, 0, { agi = 25, ap = 50, armor = 530, int = 22, sta = 21 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28278] = { "Incanter's Cowl", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 27, scrit = 19, sp = 29, spi = 17, sta = 15 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28285] = { "Helm of the Righteous", 1, 404, 115, 70, 3, 3, 0, 0, { armor = 946, def = 21, int = 20, mp5 = 8, sp = 23, sta = 30 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28286] = { "Telescopic Sharprifle", 26, 203, 115, 70, 3, 13, 0, 0, { agi = 13, ap = 28, speed = 3, wdps = 66.3 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28288] = { "Abacus of Violent Odds", 12, 400, 115, 70, 3, 1503, 0, 0, { ap = 64 }, { { "D", 554, 0.167, "Pathaleon the Calculator" }, { "D", 10554, 0.167, "Pathaleon the Calculator" } } },
	[28294] = { "Gladiator's Heavy Crossbow", 26, 218, 123, 70, 4, 13, 0, 0, { crit = 12, rap = 26, speed = 3.1, sta = 15, wdps = 82.4 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[28295] = { "Gladiator's Slicer", 13, 207, 123, 70, 4, 399, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 2.6, sta = 21, wdps = 91.2 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28297] = { "Gladiator's Spellblade", 21, 215, 123, 70, 4, 1501, 0, 0, { int = 18, sp = 199, speed = 1.6, sta = 28, wdps = 41.4 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 2 } } },
	[28298] = { "Gladiator's Decapitator", 17, 201, 123, 70, 4, 71, 0, 0, { ap = 64, crit = 35, hit = 20, speed = 3.6, sta = 48, wdps = 118.6 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[28299] = { "Gladiator's Bonegrinder", 17, 205, 123, 70, 4, 1091, 0, 0, { crit = 35, hit = 20, speed = 3.6, sta = 48, str = 32, wdps = 118.6 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[28300] = { "Gladiator's Painsaw", 17, 206, 123, 70, 4, 1031, 0, 0, { ap = 70, crit = 35, speed = 2.2, sta = 48, wdps = 118.4 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[28301] = { "Syrannis' Mystic Sheen", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 234 }, { { "D", 553, 0.2, "Commander Sarannis" }, { "D", 10553, 0.2, "Commander Sarannis" } } },
	[28302] = { "Gladiator's Bonecracker", 22, 204, 123, 70, 4, 1115, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.5, sta = 21, wdps = 91 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28304] = { "Prismatic Mittens of Mending", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 26, mp5 = 9, sp = 29, sta = 23 }, { { "D", 553, 0.2, "Commander Sarannis" }, { "D", 10553, 0.2, "Commander Sarannis" } } },
	[28305] = { "Gladiator's Pummeler", 13, 204, 123, 70, 4, 1115, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 2.6, sta = 21, wdps = 91.2 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28306] = { "Towering Mantle of the Hunt", 3, 403, 115, 70, 3, 71, 0, 0, { ap = 48, armor = 489, crit = 21, int = 23, sta = 21 }, { { "D", 553, 0.2, "Commander Sarannis" }, { "D", 10553, 0.2, "Commander Sarannis" } } },
	[28307] = { "Gladiator's Quickblade", 22, 207, 123, 70, 4, 399, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.5, sta = 21, wdps = 91 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28308] = { "Gladiator's Cleaver", 13, 200, 123, 70, 4, 71, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 2.6, sta = 21, wdps = 91.2 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28309] = { "Gladiator's Hacker", 22, 200, 123, 70, 4, 71, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.5, sta = 21, wdps = 91 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28310] = { "Gladiator's Shiv", 22, 215, 123, 70, 4, 1501, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.4, sta = 21, wdps = 91.1 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28311] = { "Revenger", 13, 207, 115, 70, 3, 399, 0, 0, { speed = 1.5, wdps = 71.7 }, { { "D", 553, 0.2, "Commander Sarannis" }, { "D", 10553, 0.2, "Commander Sarannis" } } },
	[28312] = { "Gladiator's Shanker", 13, 215, 123, 70, 4, 1501, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.8, sta = 21, wdps = 91.1 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28313] = { "Gladiator's Right Ripper", 21, 213, 123, 70, 4, 1101, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 2.6, sta = 21, wdps = 91.3 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28314] = { "Gladiator's Left Ripper", 22, 213, 123, 70, 4, 1101, 0, 0, { ap = 28, crit = 15, hit = 9, speed = 1.5, sta = 21, wdps = 91 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28315] = { "Stormreaver Warblades", 22, 213, 115, 70, 3, 1101, 0, 0, { ap = 22, crit = 21, speed = 1.6, sta = 13, wdps = 71.6 }, { { "D", 553, 0.2, "High Botanist Freywinn" }, { "D", 10553, 0.2, "High Botanist Freywinn" } } },
	[28316] = { "Aegis of the Sunbird", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, bv = 115, def = 19, sta = 27 }, { { "D", 553, 0.2, "High Botanist Freywinn" }, { "D", 10553, 0.2, "High Botanist Freywinn" } } },
	[28317] = { "Energis Armwraps", 10, 401, 115, 70, 3, 1503, 0, 0, { armor = 97, int = 26, sp = 34, sta = 27 }, { { "D", 553, 0.2, "High Botanist Freywinn" }, { "D", 10553, 0.2, "High Botanist Freywinn" } } },
	[28318] = { "Obsidian Clodstompers", 8, 404, 115, 70, 3, 3, 0, 0, { armor = 800, sta = 30, str = 34 }, { { "D", 553, 0.2, "High Botanist Freywinn" }, { "D", 10553, 0.2, "High Botanist Freywinn" } } },
	[28319] = { "Gladiator's War Edge", 25, 216, 123, 70, 4, 13, 0, 0, { ap = 24, crit = 11, speed = 1.9, sta = 15, wdps = 82.1 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 870, 0, 2 } } },
	[28320] = { "Gladiator's Touch of Defeat", 26, 219, 123, 70, 4, 400, 0, 0, { int = 11, sp = 14, speed = 1.9, sta = 15, wdps = 167.6 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 870, 0, 2 } } },
	[28321] = { "Enchanted Thorium Torque", 2, 400, 115, 70, 3, 1503, 0, 0, { dodge = 21, hit = 16, sta = 27 }, { { "D", 553, 0.2, "High Botanist Freywinn" }, { "D", 10553, 0.2, "High Botanist Freywinn" } } },
	[28322] = { "Runed Dagger of Solace", 21, 215, 115, 70, 3, 1501, 0, 1, { sp = 121, speed = 1.5, sta = 24, wdps = 41.4 }, { { "D", 553, 0.2, "Thorngrin the Tender" }, { "D", 10553, 0.2, "Thorngrin the Tender" } } },
	[28323] = { "Ring of Umbral Doom", 11, 400, 115, 70, 3, 1503, 0, 0, { ap = 40, crit = 20, sta = 18 }, { { "D", 553, 0.2, "Thorngrin the Tender" }, { "D", 10553, 0.2, "Thorngrin the Tender" } } },
	[28324] = { "Gauntlets of Cruel Intention", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, crit = 21, sta = 25, str = 30 }, { { "D", 553, 0.2, "Thorngrin the Tender" }, { "D", 10553, 0.2, "Thorngrin the Tender" } } },
	[28325] = { "Dreamer's Dragonstaff", 17, 210, 115, 70, 3, 1493, 0, 0, { agi = 27, fap = 539, speed = 2.4, sta = 28, str = 46, wdps = 63 }, { { "D", 553, 0.2, "Thorngrin the Tender" }, { "D", 10553, 0.2, "Thorngrin the Tender" } } },
	[28327] = { "Arcane Netherband", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 18, sp = 21, spen = 15, sta = 18 }, { { "D", 553, 0.2, "Thorngrin the Tender" }, { "D", 10553, 0.2, "Thorngrin the Tender" } } },
	[28328] = { "Mithril-Bark Cloak", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, sta = 32 }, { { "D", 553, 0.2, "Laj" }, { "D", 10553, 0.2, "Laj" } } },
	[28331] = { "Gladiator's Chain Helm", 1, 403, 123, 70, 4, 4, 0, 0, { agi = 34, ap = 36, armor = 703, crit = 20, int = 18, sta = 49 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28332] = { "Gladiator's Chain Leggings", 7, 403, 123, 70, 4, 4, 0, 0, { agi = 35, ap = 38, armor = 758, crit = 19, int = 14, sta = 53 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28333] = { "Gladiator's Chain Spaulders", 3, 403, 123, 70, 4, 4, 0, 0, { agi = 27, ap = 18, armor = 649, crit = 11, int = 8, sta = 39 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[28334] = { "Gladiator's Chain Armor", 5, 403, 123, 70, 4, 4, 0, 0, { agi = 27, ap = 26, armor = 866, crit = 18, int = 17, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28335] = { "Gladiator's Chain Gauntlets", 10, 403, 123, 70, 4, 4, 0, 0, { agi = 26, ap = 26, armor = 541, crit = 14, int = 10, sta = 41 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28337] = { "Breastplate of Righteous Fury", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164, int = 28, sta = 29, str = 31 }, { { "D", 10547, 0.167, "Quagmirran" } } },
	[28338] = { "Devil-Stitched Leggings", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 28, sp = 29, sta = 32 }, { { "D", 553, 0.2, "Laj" }, { "D", 10553, 0.2, "Laj" } } },
	[28339] = { "Boots of the Shifting Sands", 8, 402, 115, 70, 3, 1103, 0, 0, { ap = 40, armor = 201, crit = 19, sta = 30 }, { { "D", 553, 0.2, "Laj" }, { "D", 10553, 0.2, "Laj" } } },
	[28340] = { "Mantle of Autumn", 3, 402, 115, 70, 3, 1103, 0, 0, { armor = 219, int = 22, sp = 25, spi = 21, sta = 31 }, { { "D", 553, 0.2, "Laj" }, { "D", 10553, 0.2, "Laj" } } },
	[28341] = { "Warpstaff of Arcanum", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 38, scrit = 26, shit = 16, sp = 121, speed = 2.4, sta = 37, wdps = 63 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28342] = { "Warp Infused Drape", 20, 401, 115, 70, 3, 1503, 0, 0, { armor = 156, int = 28, shit = 12, sp = 30, sta = 27 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28343] = { "Jagged Bark Pendant", 2, 400, 115, 70, 3, 1503, 0, 0, { agi = 26, ap = 30, sta = 15 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28344] = { "Wyrmfury Pauldrons", 3, 403, 115, 70, 3, 71, 0, 0, { agi = 25, ap = 50, armor = 489, int = 20, sta = 18 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28345] = { "Warp Splinter's Thorn", 13, 215, 115, 70, 3, 1501, 0, 0, { agi = 16, hit = 15, speed = 1.3, sta = 13, wdps = 71.5 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28346] = { "Gladiator's Endgame", 23, 400, 123, 70, 4, 1503, 0, 0, { int = 14, sp = 19, sta = 21 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[28347] = { "Warpscale Leggings", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 32, ap = 56, armor = 256, dodge = 21, hit = 14, sta = 31 }, { { "D", 553, 0.143, "Warp Splinter" }, { "D", 10553, 0.143, "Warp Splinter" } } },
	[28348] = { "Moonglade Cowl", 1, 402, 115, 70, 3, 1103, 0, 0, { agi = 8, armor = 237, int = 25, sp = 28, spi = 13, sta = 18, str = 24 }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28349] = { "Tidefury Helm", 1, 403, 115, 70, 3, 71, 0, 0, { armor = 530, int = 26, mp5 = 8, sp = 32, sta = 31 }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28350] = { "Warhelm of the Bold", 1, 404, 115, 70, 3, 3, 0, 0, { agi = 22, armor = 946, def = 20, sta = 23, str = 24 }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28358] = { "Gladiator's Shield Wall", 14, 406, 123, 70, 4, 67, 0, 0, { armor = 5197, bv = 134, sta = 45 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[28367] = { "Greatsword of Forlorn Visions", 17, 208, 115, 70, 3, 7, 0, 0, { speed = 3.5, sta = 28, str = 26, wdps = 93.3 }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28370] = { "Bangle of Endless Blessings", 12, 400, 115, 70, 3, 1503, 0, 0, {  }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28371] = { "Netherfury Cape", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, crit = 21, sta = 19, str = 19 }, { { "D", 553, 0.167, "Warp Splinter" }, { "D", 10553, 0.167, "Warp Splinter" } } },
	[28373] = { "Cloak of Scintillating Auras", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, int = 16, sp = 22, spi = 18, sta = 12 }, { { "D", 552, 0.2, "Zereketh the Unbound" }, { "D", 10552, 0.2, "Zereketh the Unbound" } } },
	[28374] = { "Mana-Sphere Shoulderguards", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 26, sp = 29, spi = 17, sta = 23 }, { { "D", 552, 0.2, "Zereketh the Unbound" }, { "D", 10552, 0.2, "Zereketh the Unbound" } } },
	[28375] = { "Rubium War-Girdle", 6, 404, 115, 70, 3, 3, 0, 0, { armor = 655, crit = 18, sta = 29, str = 31 }, { { "D", 552, 0.2, "Zereketh the Unbound" }, { "D", 10552, 0.2, "Zereketh the Unbound" } } },
	[28377] = { "Sergeant's Heavy Cloak", 16, 401, 123, 70, 4, 1503, 0, 0, { ap = 38, armor = 104, crit = 19, sta = 27 }, { { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28378] = { "Sergeant's Heavy Cape", 16, 401, 123, 70, 4, 1503, 0, 0, { armor = 104, int = 12, sp = 26, sta = 33 }, { { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28379] = { "Sergeant's Heavy Cape", 16, 401, 123, 70, 4, 1503, 0, 0, { armor = 104, int = 12, sp = 26, sta = 33 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28380] = { "Sergeant's Heavy Cloak", 16, 401, 123, 70, 4, 1503, 0, 0, { ap = 38, armor = 104, crit = 19, sta = 27 }, { { "P", "Master Sergeant Biggins <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 1, 0, 0, 0 }, { "P", "Brave Stonehide <Officer Accessories Quartermaster>", 10000, 0, 0, 0, 8, 0, 2, 0, 0, 0 } } },
	[28381] = { "General's Plate Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 14, sta = 25, str = 19 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28383] = { "General's Plate Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 27, sta = 40, str = 27 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28384] = { "Outland Striders", 8, 403, 115, 70, 3, 71, 0, 0, { ap = 50, armor = 448, crit = 21, int = 24, sta = 18 }, { { "D", 552, 0.2, "Zereketh the Unbound" }, { "D", 10552, 0.2, "Zereketh the Unbound" } } },
	[28385] = { "General's Plate Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 27, sta = 40, str = 27 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28386] = { "Nether Core's Control Rod", 26, 219, 115, 70, 3, 400, 0, 0, { int = 10, shit = 8, sp = 13, speed = 1.8, sta = 9, wdps = 129.4 }, { { "D", 552, 0.2, "Dalliah the Doomsayer" }, { "D", 10552, 0.2, "Dalliah the Doomsayer" } } },
	[28387] = { "Lamp of Peaceful Repose", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 18, mp5 = 8, sp = 19, sta = 16 }, { { "D", 552, 0.2, "Dalliah the Doomsayer" }, { "D", 10552, 0.2, "Dalliah the Doomsayer" } } },
	[28390] = { "Thatia's Self-Correcting Gauntlets", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, bv = 78, def = 18, sta = 35, str = 16 }, { { "D", 552, 0.2, "Dalliah the Doomsayer" }, { "D", 10552, 0.2, "Dalliah the Doomsayer" } } },
	[28391] = { "Worldfire Chestguard", 5, 403, 115, 70, 3, 71, 0, 0, { armor = 652, int = 32, scrit = 22, sp = 40, sta = 33 }, { { "D", 552, 0.2, "Dalliah the Doomsayer" }, { "D", 10552, 0.2, "Dalliah the Doomsayer" } } },
	[28392] = { "Reflex Blades", 21, 213, 115, 70, 3, 1101, 0, 0, { ap = 32, hit = 16, speed = 2.7, sta = 13, wdps = 71.7 }, { { "D", 552, 0.2, "Dalliah the Doomsayer" }, { "D", 10552, 0.2, "Dalliah the Doomsayer" } } },
	[28393] = { "Warmaul of Infused Light", 17, 205, 115, 70, 3, 1091, 0, 0, { crit = 21, int = 28, speed = 3.5, sta = 30, str = 20, wdps = 93.3 }, { { "D", 552, 0.2, "Wrath-Scryer Soccothrates" }, { "D", 10552, 0.2, "Wrath-Scryer Soccothrates" } } },
	[28394] = { "Ryngo's Band of Ingenuity", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 14, scrit = 14, sp = 25, sta = 12 }, { { "D", 552, 0.2, "Wrath-Scryer Soccothrates" }, { "D", 10552, 0.2, "Wrath-Scryer Soccothrates" } } },
	[28396] = { "Gloves of the Unbound", 10, 402, 115, 70, 3, 1103, 0, 0, { agi = 27, ap = 38, armor = 183, sta = 20 }, { { "D", 552, 0.2, "Wrath-Scryer Soccothrates" }, { "D", 10552, 0.2, "Wrath-Scryer Soccothrates" } } },
	[28397] = { "Emberhawk Crossbow", 26, 218, 115, 70, 3, 13, 0, 0, { ap = 14, crit = 18, speed = 3, wdps = 66.3 }, { { "D", 552, 0.2, "Wrath-Scryer Soccothrates" }, { "D", 10552, 0.2, "Wrath-Scryer Soccothrates" } } },
	[28398] = { "The Sleeper's Cord", 6, 402, 115, 70, 3, 1103, 0, 0, { armor = 164, int = 24, sp = 28, spi = 21, sta = 18 }, { { "D", 552, 0.2, "Wrath-Scryer Soccothrates" }, { "D", 10552, 0.2, "Wrath-Scryer Soccothrates" } } },
	[28400] = { "Warp-Storm Warblade", 13, 207, 115, 70, 3, 399, 0, 0, { def = 13, hit = 15, speed = 1.7, sta = 21, wdps = 71.8 }, { { "D", 10557, 0.167, "Nexus-Prince Shaffar" } } },
	[28401] = { "Hauberk of Desolation", 5, 403, 115, 70, 3, 71, 0, 0, { ap = 50, armor = 652, crit = 16, int = 25, sta = 28 }, { { "D", 10560, 0.167, "Epoch Hunter" } } },
	[28402] = { "General's Dreadweave Stalkers", 8, 401, 123, 70, 4, 1503, 0, 0, { armor = 142, int = 27, sp = 32, sta = 40 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28403] = { "Doomplate Chestguard", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164, crit = 19, sta = 27, str = 30 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28404] = { "General's Dreadweave Belt", 6, 401, 123, 70, 4, 1503, 0, 0, { armor = 117, int = 27, sp = 32, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28405] = { "General's Dreadweave Cuffs", 9, 401, 113, 70, 4, 1503, 0, 0, { armor = 84, int = 14, sp = 22, sta = 25 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28406] = { "Sigil-Laced Boots", 8, 401, 115, 70, 3, 1503, 0, 0, { armor = 107, int = 18, scrit = 17, sp = 20, sta = 24 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28407] = { "Elementium Band of the Sentry", 11, 400, 115, 70, 3, 1503, 0, 0, { def = 20, dodge = 19, sta = 24 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28409] = { "General's Silk Belt", 6, 401, 123, 70, 4, 1503, 0, 0, { armor = 117, int = 23, scrit = 24, sp = 28, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28410] = { "General's Silk Footguards", 8, 401, 123, 70, 4, 1503, 0, 0, { armor = 142, int = 23, scrit = 24, sp = 28, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28411] = { "General's Silk Cuffs", 9, 401, 113, 70, 4, 1503, 0, 0, { armor = 84, int = 17, scrit = 12, sp = 20, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28412] = { "Lamp of Peaceful Radiance", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 14, scrit = 13, shit = 12, sp = 21, sta = 13 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28413] = { "Hallowed Crown", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 24, sp = 30, spi = 26, sta = 12 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28414] = { "Helm of Assassination", 1, 402, 115, 70, 3, 1103, 0, 0, { ap = 66, armor = 237, crit = 25, sta = 25 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28415] = { "Hood of Oblivion", 1, 401, 115, 70, 3, 1503, 0, 0, { armor = 127, int = 32, sp = 40, sta = 27 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28416] = { "Hungering Spineripper", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 30, crit = 16, speed = 1.8, sta = 13, wdps = 71.7 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28418] = { "Shiffar's Nexus-Horn", 12, 400, 115, 70, 3, 1503, 0, 0, { scrit = 30 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28419] = { "Choker of Fluid Thought", 2, 400, 115, 70, 3, 1503, 0, 0, { int = 17, sp = 19, spi = 17, sta = 15 }, { { "D", 552, 0.167, "Harbinger Skyriss" }, { "D", 10552, 0.167, "Harbinger Skyriss" } } },
	[28422] = { "General's Leather Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { agi = 27, ap = 30, armor = 267, crit = 15, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28423] = { "General's Leather Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { agi = 27, ap = 30, armor = 219, crit = 15, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28424] = { "General's Leather Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { agi = 19, ap = 16, armor = 157, crit = 7, sta = 25 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28425] = { "Fireguard", 13, 207, 107, 70, 4, 399, 0, 0, { agi = 16, hit = 16, speed = 1.6, sta = 23, wdps = 84.4 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28426] = { "Blazeguard", 13, 207, 123, 70, 4, 399, 0, 0, { agi = 17, hit = 17, speed = 1.6, sta = 25, wdps = 91.2 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28427] = { "Blazefury", 13, 207, 136, 70, 4, 399, 0, 0, { agi = 19, hit = 18, speed = 1.6, sta = 28, wdps = 97.5 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28428] = { "Lionheart Blade", 17, 208, 107, 70, 4, 7, 0, 1, { agi = 42, speed = 3.6, str = 47, wdps = 109.6 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28429] = { "Lionheart Champion", 17, 208, 123, 70, 4, 7, 0, 1, { agi = 44, speed = 3.6, str = 49, wdps = 118.6 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28430] = { "Lionheart Executioner", 17, 208, 136, 70, 4, 7, 0, 1, { agi = 44, speed = 3.6, str = 52, wdps = 126.9 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28431] = { "The Planar Edge", 13, 200, 107, 70, 4, 71, 0, 0, { ap = 42, crit = 20, speed = 2.7, wdps = 84.3 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28432] = { "Black Planar Edge", 13, 200, 123, 70, 4, 71, 0, 0, { ap = 44, crit = 21, speed = 2.7, wdps = 91.1 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28433] = { "Wicked Edge of the Planes", 13, 200, 136, 70, 4, 71, 0, 0, { ap = 48, crit = 23, speed = 2.7, wdps = 97.6 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28434] = { "Lunar Crescent", 17, 201, 107, 70, 4, 71, 0, 1, { ap = 96, crit = 47, speed = 3.7, wdps = 109.6 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28435] = { "Mooncleaver", 17, 201, 123, 70, 4, 71, 0, 1, { ap = 106, crit = 52, speed = 3.7, wdps = 118.6 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28436] = { "Bloodmoon", 17, 201, 136, 70, 4, 71, 0, 1, { ap = 112, crit = 56, speed = 3.7, wdps = 126.9 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28437] = { "Drakefist Hammer", 13, 204, 107, 70, 4, 1115, 0, 0, { speed = 2.7, wdps = 84.3 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28438] = { "Dragonmaw", 13, 204, 123, 70, 4, 1115, 0, 0, { speed = 2.7, sta = 9, wdps = 91.1 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28439] = { "Dragonstrike", 13, 204, 136, 70, 4, 1115, 0, 0, { speed = 2.7, sta = 19, wdps = 97.6 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28440] = { "Thunder", 17, 205, 107, 70, 4, 1091, 0, 1, { agi = 37, speed = 3.8, sta = 55, str = 37, wdps = 109.6 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0, 1 } } },
	[28441] = { "Deep Thunder", 17, 205, 123, 70, 4, 1091, 0, 1, { agi = 37, speed = 3.8, sta = 55, str = 37, wdps = 118.6 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28442] = { "Stormherald", 17, 205, 136, 70, 4, 1091, 0, 1, { agi = 42, speed = 3.8, sta = 61, str = 42, wdps = 127 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28443] = { "General's Dragonhide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { agi = 24, armor = 259, int = 15, sp = 20, sta = 33, str = 24 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28444] = { "General's Dragonhide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { agi = 24, armor = 307, int = 15, sp = 20, sta = 33, str = 24 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28445] = { "General's Dragonhide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { agi = 13, armor = 213, sp = 7, sta = 22, str = 16 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28446] = { "General's Wyrmhide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { armor = 259, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28447] = { "General's Wyrmhide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { armor = 307, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28448] = { "General's Wyrmhide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { armor = 187, int = 14, mp5 = 5, sp = 12, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28449] = { "General's Chain Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { agi = 27, ap = 30, armor = 595, crit = 14, int = 18, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28450] = { "General's Chain Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { agi = 27, ap = 30, armor = 487, crit = 14, int = 18, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28451] = { "General's Chain Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { agi = 18, ap = 16, armor = 349, crit = 7, int = 9, sta = 25 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28453] = { "Bracers of the White Stag", 9, 402, 115, 70, 4, 1103, 0, 0, { armor = 159, int = 18, sp = 26, spi = 22, sta = 16 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28454] = { "Stalker's War Bands", 9, 403, 115, 70, 4, 71, 0, 0, { agi = 21, ap = 44, armor = 355, int = 17, sta = 18 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28476] = { "Gladiator's Maul", 17, 205, 123, 70, 4, 1091, 0, 0, { crit = 35, fap = 894, hit = 20, speed = 2, sta = 48, str = 32, wdps = 68.7 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 2 } } },
	[28477] = { "Harbinger Bands", 9, 401, 115, 70, 4, 1503, 0, 0, { armor = 85, int = 21, sp = 26, spi = 14, sta = 21 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28484] = { "Bulwark of Kings", 5, 404, 127, 70, 4, 3, 0, 0, { armor = 1595, crit = 37, hit = 23, sta = 55, str = 35 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28485] = { "Bulwark of the Ancient Kings", 5, 404, 146, 70, 4, 3, 0, 0, { armor = 1825, crit = 41, hit = 25, sta = 56, str = 40 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0, 1 } } },
	[28502] = { "Vambraces of Courage", 9, 404, 115, 70, 4, 3, 0, 0, { armor = 634, bv = 66, def = 15, sta = 33 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28503] = { "Whirlwind Bracers", 9, 403, 115, 70, 4, 71, 0, 0, { armor = 355, int = 20, mp5 = 9, sp = 25, sta = 19 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28504] = { "Steelhawk Crossbow", 26, 218, 115, 70, 4, 13, 0, 0, { ap = 30, hit = 16, speed = 2.8, wdps = 79.1 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28505] = { "Gauntlets of Renewed Hope", 10, 404, 115, 70, 4, 3, 0, 0, { armor = 906, int = 29, mp5 = 6, sp = 33, sta = 19 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28506] = { "Gloves of Dexterous Manipulation", 10, 402, 115, 70, 4, 1103, 0, 0, { agi = 35, ap = 42, armor = 228, sta = 22 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28507] = { "Handwraps of Flowing Thought", 10, 401, 115, 70, 4, 1503, 0, 0, { armor = 121, int = 22, shit = 14, sp = 35, sta = 24 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28508] = { "Gloves of Saintly Blessings", 10, 401, 115, 70, 4, 1503, 0, 0, { armor = 121, int = 25, sp = 21, spi = 25, sta = 27 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28509] = { "Worgen Claw Necklace", 2, 400, 115, 70, 4, 1503, 0, 1, { agi = 20, ap = 42, hit = 17, sta = 21 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28510] = { "Spectral Band of Innervation", 11, 400, 115, 70, 4, 1503, 0, 1, { int = 24, sp = 29, sta = 22 }, { { "D", 532, 0.083, "Attumen the Huntsman" } } },
	[28511] = { "Bands of Indwelling", 9, 401, 115, 70, 4, 1503, 0, 0, { armor = 85, int = 18, sp = 25, spi = 20, sta = 22 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28512] = { "Bracers of Justice", 9, 404, 115, 70, 4, 3, 0, 0, { armor = 634, int = 22, scrit = 16, sp = 25, sta = 22 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28514] = { "Bracers of Maliciousness", 9, 402, 115, 70, 4, 1103, 0, 0, { ap = 50, armor = 159, crit = 22, sta = 25 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28515] = { "Bands of Nefarious Deeds", 9, 401, 115, 70, 4, 1503, 0, 0, { armor = 85, int = 22, sp = 32, sta = 27 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28516] = { "Barbed Choker of Discipline", 2, 400, 115, 70, 4, 1503, 0, 0, { def = 16, dodge = 21, sta = 39 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28517] = { "Boots of Foretelling", 8, 401, 115, 70, 4, 1503, 0, 0, { armor = 134, int = 23, scrit = 19, sp = 26, sta = 27 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28518] = { "Iron Gauntlets of the Maiden", 10, 404, 115, 70, 4, 3, 0, 0, { armor = 906, block = 17, bv = 75, def = 16, sta = 39 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28519] = { "Gloves of Quickening", 10, 403, 115, 70, 4, 71, 0, 0, { ap = 52, armor = 507, crit = 17, int = 24, mp5 = 5, sta = 22 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28520] = { "Gloves of Centering", 10, 403, 115, 70, 4, 71, 0, 0, { armor = 507, int = 20, mp5 = 8, sp = 33, sta = 25 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28521] = { "Mitts of the Treemender", 10, 402, 115, 70, 4, 1103, 0, 0, { armor = 228, int = 22, sp = 34, spi = 14, sta = 25 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28522] = { "Shard of the Virtuous", 21, 204, 115, 70, 4, 1115, 0, 1, { int = 20, mp5 = 8, sp = 185, speed = 1.9, sta = 22, wdps = 41.3 }, { { "D", 532, 0.083, "Maiden of Virtue" } } },
	[28524] = { "Emerald Ripper", 13, 215, 115, 70, 4, 1501, 0, 1, { agi = 19, ap = 36, speed = 1.8, sta = 18, wdps = 87.5 }, { { "D", 532, 0.083, "Moroes" } } },
	[28525] = { "Signet of Unshakable Faith", 23, 400, 115, 70, 4, 1503, 0, 0, { int = 21, sp = 20, spi = 22, sta = 19 }, { { "D", 532, 0.083, "Moroes" } } },
	[28528] = { "Moroes' Lucky Pocket Watch", 12, 400, 115, 70, 4, 1503, 0, 0, { dodge = 38 }, { { "D", 532, 0.083, "Moroes" } } },
	[28529] = { "Royal Cloak of Arathi Kings", 16, 401, 115, 70, 4, 1503, 0, 0, { armor = 97, hit = 16, sta = 31, str = 26 }, { { "D", 532, 0.083, "Moroes" } } },
	[28530] = { "Brooch of Unquenchable Fury", 2, 400, 115, 70, 4, 1503, 0, 0, { int = 21, shit = 15, sp = 26, sta = 24 }, { { "D", 532, 0.083, "Moroes" } } },
	[28545] = { "Edgewalker Longboots", 8, 402, 115, 70, 4, 1103, 0, 0, { agi = 29, ap = 44, armor = 250, hit = 13, sta = 28 }, { { "D", 532, 0.083, "Moroes" } } },
	[28565] = { "Nethershard Girdle", 6, 401, 115, 70, 4, 1503, 0, 0, { armor = 109, int = 30, sp = 35, spi = 22, sta = 22 }, { { "D", 532, 0.083, "Moroes" } } },
	[28566] = { "Crimson Girdle of the Indomitable", 6, 404, 115, 70, 4, 3, 0, 0, { armor = 816, block = 20, def = 24, sta = 36, str = 16 }, { { "D", 532, 0.083, "Moroes" } } },
	[28567] = { "Belt of Gale Force", 6, 403, 115, 70, 4, 71, 0, 0, { armor = 457, int = 28, mp5 = 13, sp = 32, sta = 27 }, { { "D", 532, 0.083, "Moroes" } } },
	[28569] = { "Boots of Valiance", 8, 404, 115, 70, 4, 3, 0, 0, { armor = 997, int = 28, scrit = 25, sp = 29, sta = 28 }, { { "D", 532, 0.083, "Moroes" } } },
	[28570] = { "Shadow-Cloak of Dalaran", 16, 401, 115, 70, 4, 1503, 0, 0, { armor = 97, int = 18, sp = 36, sta = 19 }, { { "D", 532, 0.083, "Moroes" } } },
	[28572] = { "Blade of the Unrequited", 13, 215, 115, 70, 4, 1501, 0, 1, { ap = 18, crit = 9, speed = 1.6, sta = 13, wdps = 87.5 }, { { "D", 532, 0.083, "Romulo and Julianne (Opera, one play in three)" } } },
	[28573] = { "Despair", 17, 208, 115, 70, 4, 7, 0, 0, { speed = 3.5, str = 52, wdps = 114 }, { { "D", 532, 0.083, "Romulo and Julianne (Opera, one play in three)" } } },
	[28578] = { "Masquerade Gown", 20, 401, 115, 70, 4, 1503, 0, 0, { armor = 194, int = 32, sp = 47, sta = 34 }, { { "D", 532, 0.083, "Romulo and Julianne (Opera, one play in three)" } } },
	[28579] = { "Romulo's Poison Vial", 12, 400, 115, 70, 4, 1503, 0, 1, { hit = 35 }, { { "D", 532, 0.083, "Romulo and Julianne (Opera, one play in three)" } } },
	[28581] = { "Wolfslayer Sniper Rifle", 26, 203, 115, 70, 4, 13, 0, 0, { agi = 15, ap = 32, speed = 2.7, wdps = 79.1 }, { { "D", 532, 0.083, "The Big Bad Wolf (Opera, one play in three)" } } },
	[28582] = { "Red Riding Hood's Cloak", 16, 401, 115, 70, 4, 1503, 0, 0, { armor = 97, int = 22, mp5 = 9, sp = 26, sta = 16 }, { { "D", 532, 0.083, "The Big Bad Wolf (Opera, one play in three)" } } },
	[28583] = { "Big Bad Wolf's Head", 1, 403, 115, 70, 4, 71, 0, 0, { armor = 659, int = 40, scrit = 28, sp = 47, sta = 42 }, { { "D", 532, 0.083, "The Big Bad Wolf (Opera, one play in three)" } } },
	[28584] = { "Big Bad Wolf's Paw", 21, 213, 115, 70, 4, 1101, 0, 1, { agi = 17, crit = 20, speed = 2.5, sta = 18, wdps = 87.6 }, { { "D", 532, 0.083, "The Big Bad Wolf (Opera, one play in three)" } } },
	[28585] = { "Ruby Slippers", 8, 401, 115, 70, 4, 1503, 0, 0, { armor = 134, int = 29, shit = 16, sp = 35, sta = 33 }, { { "D", 532, 0.083, "The Crone (Opera, one play in three)" } } },
	[28586] = { "Wicked Witch's Hat", 1, 401, 115, 70, 4, 1503, 0, 0, { armor = 158, int = 38, scrit = 32, sp = 43, sta = 37 }, { { "D", 532, 0.083, "The Crone (Opera, one play in three)" } } },
	[28587] = { "Legacy", 17, 201, 115, 70, 4, 71, 0, 0, { agi = 40, ap = 80, mp5 = 10, speed = 3.5, sta = 46, wdps = 114 }, { { "D", 532, 0.083, "The Crone (Opera, one play in three)" } } },
	[28588] = { "Blue Diamond Witchwand", 26, 219, 115, 70, 4, 400, 0, 0, { int = 13, sp = 15, speed = 1.5, spi = 11, wdps = 161 }, { { "D", 532, 0.083, "The Crone (Opera, one play in three)" } } },
	[28589] = { "Beastmaw Pauldrons", 3, 403, 115, 70, 4, 71, 0, 0, { agi = 24, ap = 46, armor = 609, int = 23, mp5 = 10, sta = 22 }, { { "D", 532, 0.158, "Romulo and Julianne (Opera, one play in three), The Big Bad Wolf (Opera, one play in three), The Crone (Opera, one play in three)" } } },
	[28590] = { "Ribbon of Sacrifice", 12, 400, 115, 70, 4, 1503, 0, 1, { sp = 39 }, { { "D", 532, 0.158, "Romulo and Julianne (Opera, one play in three), The Big Bad Wolf (Opera, one play in three), The Crone (Opera, one play in three)" } } },
	[28591] = { "Earthsoul Leggings", 7, 402, 115, 70, 4, 1103, 0, 0, { armor = 319, int = 30, sp = 43, spi = 24, sta = 25 }, { { "D", 532, 0.158, "Romulo and Julianne (Opera, one play in three), The Big Bad Wolf (Opera, one play in three), The Crone (Opera, one play in three)" } } },
	[28593] = { "Eternium Greathelm", 1, 404, 115, 70, 4, 3, 0, 0, { armor = 1178, def = 34, sta = 48, str = 31 }, { { "D", 532, 0.158, "Romulo and Julianne (Opera, one play in three), The Big Bad Wolf (Opera, one play in three), The Crone (Opera, one play in three)" } } },
	[28594] = { "Trial-Fire Trousers", 7, 401, 115, 70, 4, 1503, 0, 0, { armor = 170, int = 40, sp = 49, sta = 42 }, { { "D", 532, 0.158, "Romulo and Julianne (Opera, one play in three), The Big Bad Wolf (Opera, one play in three), The Crone (Opera, one play in three)" } } },
	[28597] = { "Panzar'Thar Breastplate", 5, 404, 115, 70, 4, 3, 0, 0, { armor = 1450, block = 24, bv = 78, def = 26, sta = 51 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28599] = { "Scaled Breastplate of Carnage", 5, 403, 115, 70, 4, 71, 0, 0, { ap = 80, armor = 812, crit = 24, int = 38, mp5 = 10, sta = 33 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28600] = { "Stonebough Jerkin", 5, 402, 115, 70, 4, 1103, 0, 0, { armor = 364, int = 35, mp5 = 11, sp = 41, spi = 31, sta = 34 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28601] = { "Chestguard of the Conniver", 5, 402, 115, 70, 4, 1103, 0, 0, { agi = 37, ap = 90, armor = 364, hit = 22, sta = 36 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28602] = { "Robe of the Elder Scribes", 20, 401, 115, 70, 4, 1503, 0, 0, { armor = 194, int = 29, scrit = 24, sp = 32, spi = 24, sta = 27 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28603] = { "Talisman of Nightbane", 23, 400, 115, 70, 4, 1503, 0, 0, { int = 19, scrit = 17, sp = 28, sta = 19 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28604] = { "Nightstaff of the Everliving", 17, 210, 115, 70, 4, 1493, 0, 0, { int = 34, sp = 185, speed = 3.2, spi = 55, sta = 33, wdps = 67.6 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28605] = { "General's Linked Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { armor = 349, crit = 15, int = 9, sta = 25, str = 19 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28606] = { "Shield of Impenetrable Darkness", 14, 406, 115, 70, 4, 67, 0, 0, { armor = 4872, bv = 188, def = 22, sta = 33 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28608] = { "Ironstriders of Urgency", 8, 404, 115, 70, 4, 3, 0, 0, { agi = 20, armor = 997, sta = 28, str = 33 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28609] = { "Emberspur Talisman", 2, 400, 115, 70, 4, 1503, 0, 0, { mp5 = 14, sp = 35 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28610] = { "Ferocious Swift-Kickers", 8, 403, 115, 70, 4, 71, 0, 0, { ap = 58, armor = 558, crit = 16, int = 21, sta = 22 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28611] = { "Dragonheart Flameshield", 14, 406, 115, 70, 4, 67, 0, 0, { armor = 4872, bv = 122, int = 21, mp5 = 9, sp = 23, sta = 19 }, { { "D", 532, 0.083, "Nightbane" } } },
	[28612] = { "Pauldrons of the Solace-Giver", 3, 401, 115, 70, 4, 1503, 0, 0, { armor = 146, int = 28, mp5 = 13, sp = 30, spi = 22 }, { { "D", 532, 0.167, "The Curator" } } },
	[28613] = { "Grand Marshal's Chain Armor", 5, 403, 115, 70, 3, 4, 0, 0, { agi = 20, ap = 12, armor = 652, crit = 12, int = 15, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28614] = { "Grand Marshal's Chain Gauntlets", 10, 403, 115, 70, 3, 4, 0, 0, { agi = 21, ap = 20, armor = 407, crit = 11, int = 6, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28615] = { "Grand Marshal's Chain Helm", 1, 403, 115, 70, 3, 4, 0, 0, { agi = 20, ap = 28, armor = 530, crit = 14, int = 14, sta = 30 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28616] = { "Grand Marshal's Chain Leggings", 7, 403, 115, 70, 3, 4, 0, 0, { agi = 28, ap = 28, armor = 570, crit = 14, int = 8, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28617] = { "Grand Marshal's Chain Spaulders", 3, 403, 115, 70, 3, 4, 0, 0, { agi = 14, ap = 22, armor = 489, crit = 17, int = 4, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28618] = { "Grand Marshal's Dragonhide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { agi = 17, armor = 213, int = 11, sp = 19, sta = 24, str = 17 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28619] = { "Grand Marshal's Dragonhide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { agi = 22, armor = 267, int = 15, sp = 16, sta = 21, str = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28620] = { "Grand Marshal's Dragonhide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { agi = 22, armor = 306, int = 22, sp = 26, sta = 30, str = 23 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28621] = { "Wrynn Dynasty Greaves", 7, 404, 115, 70, 4, 3, 0, 0, { armor = 1269, def = 27, dodge = 29, sta = 48, str = 24 }, { { "D", 532, 0.167, "The Curator" } } },
	[28622] = { "Grand Marshal's Dragonhide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { agi = 17, armor = 249, int = 13, sp = 9, sta = 24, str = 17 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28623] = { "Grand Marshal's Dragonhide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { agi = 18, armor = 322, int = 18, sp = 16, sta = 31, str = 18 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28624] = { "Grand Marshal's Dreadweave Gloves", 10, 401, 115, 70, 3, 256, 0, 0, { armor = 97, int = 21, sp = 26, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28625] = { "Grand Marshal's Dreadweave Hood", 1, 401, 115, 70, 3, 256, 0, 0, { armor = 127, int = 14, sp = 29, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28626] = { "Grand Marshal's Dreadweave Leggings", 7, 401, 115, 70, 3, 256, 0, 0, { armor = 136, int = 22, sp = 39, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28627] = { "Grand Marshal's Dreadweave Mantle", 3, 401, 115, 70, 3, 256, 0, 0, { armor = 117, int = 15, shit = 6, sp = 26, sta = 19 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28628] = { "Grand Marshal's Dreadweave Robe", 20, 401, 115, 70, 3, 256, 0, 0, { armor = 156, int = 14, sp = 29, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28629] = { "General's Linked Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { armor = 487, crit = 27, int = 18, sta = 39, str = 27 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28630] = { "General's Linked Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { agi = 27, armor = 595, crit = 27, int = 18, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28631] = { "Dragon-Quake Shoulderguards", 3, 403, 115, 70, 4, 71, 0, 0, { armor = 609, int = 28, mp5 = 10, sp = 34, sta = 28 }, { { "D", 532, 0.167, "The Curator" } } },
	[28633] = { "Staff of Infinite Mysteries", 17, 210, 115, 70, 4, 1493, 0, 0, { int = 51, shit = 23, sp = 185, speed = 3.2, sta = 61, wdps = 67.6 }, { { "D", 532, 0.167, "The Curator" } } },
	[28638] = { "General's Mail Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { armor = 349, int = 12, scrit = 14, sp = 20, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28639] = { "General's Mail Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { armor = 487, int = 23, scrit = 24, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28640] = { "General's Mail Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { armor = 595, int = 23, scrit = 24, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28641] = { "General's Lamellar Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, int = 23, scrit = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28642] = { "General's Lamellar Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, int = 23, scrit = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28643] = { "General's Lamellar Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, int = 12, scrit = 14, sp = 20, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28644] = { "General's Scaled Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 16, int = 23, sta = 33, str = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28645] = { "General's Scaled Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 16, int = 23, sta = 33, str = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28646] = { "General's Scaled Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 7, int = 11, sta = 22, str = 26 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[28647] = { "Forest Wind Shoulderpads", 3, 402, 115, 70, 4, 1103, 0, 0, { armor = 273, int = 28, sp = 35, spi = 24, sta = 22 }, { { "D", 532, 0.167, "The Curator" } } },
	[28649] = { "Garona's Signet Ring", 11, 400, 115, 70, 4, 1503, 0, 1, { agi = 20, ap = 40, hit = 18, sta = 25 }, { { "D", 532, 0.167, "The Curator" } } },
	[28652] = { "Cincture of Will", 6, 401, 115, 70, 4, 1503, 0, 0, { armor = 109, int = 28, sp = 32, spi = 25, sta = 24 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28653] = { "Shadowvine Cloak of Infusion", 16, 401, 115, 70, 4, 1503, 0, 0, { armor = 97, int = 21, mp5 = 11, spi = 22 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28654] = { "Malefic Girdle", 6, 401, 115, 70, 4, 1503, 0, 0, { armor = 109, int = 26, scrit = 21, sp = 37, sta = 27 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28655] = { "Cord of Nature's Sustenance", 6, 402, 115, 70, 4, 1103, 0, 0, { armor = 205, int = 30, mp5 = 8, sp = 34, spi = 16, sta = 24 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28656] = { "Girdle of the Prowler", 6, 403, 115, 70, 4, 71, 0, 0, { agi = 25, ap = 48, armor = 457, hit = 17, int = 22, mp5 = 8, sta = 21 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28657] = { "Fool's Bane", 13, 204, 115, 70, 4, 1115, 0, 0, { ap = 30, crit = 24, speed = 2.6, wdps = 87.5 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28658] = { "Terestian's Stranglestaff", 17, 210, 115, 70, 4, 1493, 0, 1, { agi = 37, fap = 829, hit = 25, speed = 3, sta = 48, str = 38, wdps = 67.2 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28659] = { "Xavian Stiletto", 25, 216, 115, 70, 4, 13, 0, 0, { crit = 20, hit = 12, speed = 1.4, wdps = 78.9 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28660] = { "Gilded Thorium Cloak", 16, 401, 115, 70, 4, 1503, 0, 0, { armor = 385, def = 24, sta = 30 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28661] = { "Mender's Heart-Ring", 11, 400, 115, 70, 4, 1503, 0, 1, { int = 21, sp = 23, spi = 19, sta = 18 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28662] = { "Breastplate of the Lightbinder", 5, 404, 115, 70, 4, 3, 0, 0, { armor = 1450, int = 40, mp5 = 16, sp = 47, sta = 28 }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28663] = { "Boots of the Incorrupt", 8, 401, 115, 70, 4, 1503, 0, 0, { armor = 134, int = 24, mp5 = 10, sp = 30, spi = 23, sta = 24 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28666] = { "Pauldrons of the Justice-Seeker", 3, 404, 115, 70, 4, 3, 0, 0, { armor = 1087, int = 26, mp5 = 9, scrit = 22, sp = 30, sta = 23 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28669] = { "Rapscallion Boots", 8, 402, 115, 70, 4, 1103, 0, 0, { ap = 82, armor = 250, crit = 24, sta = 26 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28670] = { "Boots of the Infernal Coven", 8, 401, 115, 70, 4, 1503, 0, 0, { armor = 134, int = 27, sp = 34, spi = 23, sta = 27 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28671] = { "Steelspine Faceguard", 1, 403, 115, 70, 4, 71, 0, 0, { agi = 36, ap = 62, armor = 659, int = 34, mp5 = 11, sta = 34 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28672] = { "Drape of the Dark Reavers", 16, 401, 115, 70, 4, 1503, 0, 0, { agi = 24, ap = 34, armor = 97, hit = 17, sta = 21 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28673] = { "Tirisfal Wand of Ascendancy", 26, 219, 115, 70, 4, 400, 0, 0, { int = 9, shit = 11, sp = 15, speed = 1.5, sta = 10, wdps = 161 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28674] = { "Saberclaw Talisman", 2, 400, 115, 70, 4, 1503, 0, 0, { agi = 21, ap = 46, sta = 33 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28675] = { "Shermanar Great-Ring", 11, 400, 115, 70, 4, 1503, 0, 1, { armor = 223, def = 23, sta = 36 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28679] = { "Grand Marshal's Lamellar Chestpiece", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, int = 12, scrit = 21, sp = 9, sta = 48 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28680] = { "Grand Marshal's Lamellar Gauntlets", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, int = 13, scrit = 19, sp = 21, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28681] = { "Grand Marshal's Lamellar Helm", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, int = 11, scrit = 20, sp = 19, sta = 44 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28683] = { "Grand Marshal's Lamellar Shoulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, int = 12, scrit = 15, sp = 12, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28684] = { "Grand Marshal's Leather Gloves", 10, 402, 115, 70, 3, 8, 0, 0, { agi = 21, ap = 22, armor = 183, crit = 11, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28685] = { "Grand Marshal's Leather Helm", 1, 402, 115, 70, 3, 8, 0, 0, { agi = 20, ap = 20, armor = 237, crit = 10, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28686] = { "Grand Marshal's Leather Legguards", 7, 402, 115, 70, 3, 8, 0, 0, { agi = 28, ap = 28, armor = 256, crit = 14, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28687] = { "Grand Marshal's Leather Spaulders", 3, 402, 115, 70, 3, 8, 0, 0, { agi = 13, ap = 22, armor = 219, crit = 11, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28688] = { "Grand Marshal's Leather Tunic", 5, 402, 115, 70, 3, 8, 0, 0, { agi = 20, ap = 12, armor = 292, crit = 10, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28689] = { "Grand Marshal's Linked Armor", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, crit = 14, mp5 = 11, sta = 42, str = 12 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28690] = { "Grand Marshal's Linked Gauntlets", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, crit = 18, sta = 33, str = 21 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28691] = { "Grand Marshal's Linked Helm", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, crit = 24, sta = 30, str = 20 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28692] = { "Grand Marshal's Linked Leggings", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, crit = 28, int = 22, sta = 42, str = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28693] = { "Grand Marshal's Linked Spaulders", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, crit = 17, mp5 = 4, sta = 33, str = 13 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28694] = { "Grand Marshal's Mail Armor", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, int = 14, mp5 = 6, scrit = 18, sp = 16, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28695] = { "Grand Marshal's Mail Gauntlets", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, int = 13, scrit = 14, sp = 25, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28696] = { "Grand Marshal's Mail Helm", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, int = 16, scrit = 16, sp = 23, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28697] = { "Grand Marshal's Mail Leggings", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, int = 18, mp5 = 5, scrit = 22, sp = 33, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28698] = { "Grand Marshal's Mail Spaulders", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, int = 13, mp5 = 5, scrit = 12, sp = 15, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28699] = { "Grand Marshal's Plate Chestpiece", 5, 404, 115, 70, 3, 1, 0, 0, { armor = 1164, crit = 24, sta = 46, str = 12 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28700] = { "Grand Marshal's Plate Gauntlets", 10, 404, 115, 70, 3, 1, 0, 0, { armor = 728, crit = 21, sta = 30, str = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28701] = { "Grand Marshal's Plate Helm", 1, 404, 115, 70, 3, 1, 0, 0, { armor = 946, crit = 24, sta = 34, str = 20 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28702] = { "Grand Marshal's Plate Legguards", 7, 404, 115, 70, 3, 1, 0, 0, { armor = 1019, crit = 28, sta = 46, str = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28703] = { "Grand Marshal's Plate Shoulders", 3, 404, 115, 70, 3, 1, 0, 0, { armor = 873, crit = 17, sta = 36, str = 14 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28704] = { "Grand Marshal's Satin Gloves", 10, 401, 115, 70, 3, 16, 0, 0, { armor = 97, int = 15, sp = 25, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28705] = { "Grand Marshal's Satin Hood", 1, 401, 115, 70, 3, 16, 0, 0, { armor = 127, int = 19, sp = 18, sta = 46 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28706] = { "Grand Marshal's Satin Leggings", 7, 401, 115, 70, 3, 16, 0, 0, { armor = 136, int = 23, sp = 36, sta = 46 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28707] = { "Grand Marshal's Satin Mantle", 3, 401, 115, 70, 3, 16, 0, 0, { armor = 117, int = 17, sp = 15, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28708] = { "Grand Marshal's Satin Robe", 20, 401, 115, 70, 3, 16, 0, 0, { armor = 156, int = 15, sp = 27, sta = 46 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28709] = { "Grand Marshal's Scaled Chestpiece", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, crit = 13, int = 12, sta = 42, str = 27 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28710] = { "Grand Marshal's Scaled Gauntlets", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, crit = 12, int = 12, sta = 25, str = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28711] = { "Grand Marshal's Scaled Helm", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, crit = 13, int = 16, sta = 30, str = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28712] = { "Grand Marshal's Scaled Legguards", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, crit = 16, int = 16, sta = 42, str = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28713] = { "Grand Marshal's Scaled Shoulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, crit = 9, int = 8, sta = 33, str = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28714] = { "Grand Marshal's Silk Amice", 3, 401, 115, 70, 3, 128, 0, 0, { armor = 117, int = 16, scrit = 8, sp = 25, sta = 21 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28715] = { "Grand Marshal's Silk Cowl", 1, 401, 115, 70, 3, 128, 0, 0, { armor = 127, int = 16, scrit = 17, sp = 23, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28716] = { "Grand Marshal's Silk Handguards", 10, 401, 115, 70, 3, 128, 0, 0, { armor = 97, int = 12, scrit = 17, sp = 19, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28717] = { "Grand Marshal's Silk Raiment", 20, 401, 115, 70, 3, 128, 0, 0, { armor = 156, int = 15, scrit = 17, sp = 23, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28718] = { "Grand Marshal's Silk Trousers", 7, 401, 115, 70, 3, 128, 0, 0, { armor = 136, int = 22, scrit = 22, sp = 33, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28719] = { "Grand Marshal's Wyrmhide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { armor = 213, int = 15, mp5 = 5, sp = 32, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28720] = { "Grand Marshal's Wyrmhide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { armor = 267, int = 18, mp5 = 8, sp = 34, sta = 21 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28721] = { "Grand Marshal's Wyrmhide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 22, mp5 = 10, sp = 39, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28722] = { "Grand Marshal's Wyrmhide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { armor = 249, int = 16, mp5 = 3, sp = 14, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28723] = { "Grand Marshal's Wyrmhide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { armor = 322, int = 17, mp5 = 6, sp = 22, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28724] = { "Grand Marshal's Lamellar Legguards", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, int = 15, scrit = 24, sp = 28, sta = 48 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[28726] = { "Mantle of the Mind Flayer", 3, 401, 115, 70, 4, 1503, 0, 0, { armor = 146, int = 29, sp = 35, spen = 23, sta = 33 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28727] = { "Pendant of the Violet Eye", 12, 400, 115, 70, 4, 1503, 0, 1, { int = 40 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28728] = { "Aran's Soothing Sapphire", 23, 400, 115, 70, 4, 1503, 0, 0, { int = 22, mp5 = 10, sp = 27 }, { { "D", 532, 0.083, "Shade of Aran" } } },
	[28729] = { "Spiteblade", 13, 207, 115, 70, 4, 399, 0, 0, { agi = 14, ap = 46, speed = 2.7, sta = 16, wdps = 87.6 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28730] = { "Mithril Band of the Unscarred", 11, 400, 115, 70, 4, 1503, 0, 1, { crit = 22, sta = 24, str = 26 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28731] = { "Shining Chain of the Afterworld", 2, 400, 115, 70, 4, 1503, 0, 0, { int = 21, sp = 25, spi = 19, sta = 18 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28732] = { "Cowl of Defiance", 1, 402, 115, 70, 4, 1103, 0, 0, { agi = 34, ap = 100, armor = 296, hit = 24, sta = 33 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28733] = { "Girdle of Truth", 6, 404, 115, 70, 4, 3, 0, 0, { armor = 816, int = 29, mp5 = 10, sp = 35, sta = 28 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28734] = { "Jewel of Infinite Possibilities", 23, 400, 115, 70, 4, 1503, 0, 0, { int = 18, shit = 21, sp = 23, sta = 19 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28735] = { "Earthblood Chestguard", 5, 403, 115, 70, 4, 71, 0, 0, { armor = 812, int = 41, mp5 = 14, sp = 46, sta = 40 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28740] = { "Rip-Flayer Leggings", 7, 403, 115, 70, 4, 71, 0, 0, { ap = 56, armor = 710, crit = 28, int = 30, mp5 = 10, sta = 18 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28741] = { "Skulker's Greaves", 7, 402, 115, 70, 4, 1103, 0, 0, { agi = 32, ap = 64, armor = 319, hit = 28, sta = 28 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28742] = { "Pantaloons of Repentance", 7, 401, 115, 70, 4, 1503, 0, 0, { armor = 170, int = 34, sp = 36, spi = 26, sta = 27 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28743] = { "Mantle of Abrahmis", 3, 404, 115, 70, 4, 3, 0, 0, { armor = 1087, def = 23, sta = 43, str = 21 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28744] = { "Uni-Mind Headdress", 1, 401, 115, 70, 4, 1503, 0, 0, { armor = 158, int = 40, scrit = 25, shit = 19, sp = 46, sta = 31 }, { { "D", 532, 0.083, "Netherspite" } } },
	[28745] = { "Mithril Chain of Heroism", 2, 400, 115, 70, 4, 1503, 0, 0, { agi = 22, sta = 22, str = 28 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28746] = { "Fiend Slayer Boots", 8, 403, 115, 70, 4, 71, 0, 0, { agi = 26, ap = 34, armor = 558, hit = 17, int = 16, sta = 24 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28747] = { "Battlescar Boots", 8, 404, 115, 70, 4, 3, 0, 0, { armor = 997, def = 23, parry = 21, sta = 28, str = 18 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28748] = { "Legplates of the Innocent", 7, 404, 115, 70, 4, 3, 0, 0, { armor = 1269, int = 32, mp5 = 10, scrit = 21, sp = 35, sta = 24 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28749] = { "King's Defender", 13, 207, 115, 70, 4, 399, 0, 1, { armor = 182, def = 13, hit = 17, speed = 1.6, sta = 28, wdps = 87.5 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28750] = { "Girdle of Treachery", 6, 402, 115, 70, 4, 1103, 0, 0, { agi = 18, ap = 58, armor = 205, sta = 37 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28751] = { "Heart-Flame Leggings", 7, 403, 115, 70, 4, 71, 0, 0, { armor = 710, int = 33, sp = 48, sta = 36 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28752] = { "Forestlord Striders", 8, 402, 115, 70, 4, 1103, 0, 0, { armor = 250, int = 27, sp = 29, spi = 16, sta = 24 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28753] = { "Ring of Recurrence", 11, 400, 115, 70, 4, 1503, 0, 1, { int = 15, scrit = 19, sp = 32, sta = 15 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28754] = { "Triptych Shield of the Ancients", 14, 406, 115, 70, 4, 67, 0, 0, { armor = 4872, bv = 122, int = 21, mp5 = 10, sp = 22, sta = 24 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28755] = { "Bladed Shoulderpads of the Merciless", 3, 402, 115, 70, 4, 1103, 0, 0, { ap = 58, armor = 273, crit = 21, hit = 13, sta = 30 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28756] = { "Headdress of the High Potentate", 1, 401, 115, 70, 4, 1503, 0, 0, { armor = 158, int = 38, sp = 43, spi = 32, sta = 37 }, { { "C", 532, 0.083, "Dust Covered Chest" } } },
	[28757] = { "Ring of a Thousand Marks", 11, 400, 125, 70, 4, 1503, 0, 1, { ap = 44, crit = 23, hit = 19, sta = 21 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28762] = { "Adornment of Stolen Souls", 2, 400, 125, 70, 4, 1503, 0, 0, { int = 20, scrit = 23, sp = 28, sta = 18 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28763] = { "Jade Ring of the Everliving", 11, 400, 125, 70, 4, 1503, 0, 1, { mp5 = 15, sp = 36 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28764] = { "Farstrider Wildercloak", 16, 401, 125, 70, 4, 1503, 0, 0, { ap = 70, armor = 105, sta = 36 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28765] = { "Stainless Cloak of the Pure Hearted", 16, 401, 125, 70, 4, 1503, 0, 0, { armor = 105, int = 23, mp5 = 9, sp = 28, sta = 22 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28766] = { "Ruby Drape of the Mysticant", 16, 401, 125, 70, 4, 1503, 0, 0, { armor = 105, int = 21, shit = 18, sp = 30, sta = 22 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28767] = { "The Decapitator", 13, 200, 125, 70, 4, 71, 0, 0, { crit = 27, speed = 2.6, wdps = 92.1 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28768] = { "Malchazeen", 13, 215, 125, 70, 4, 1501, 0, 1, { ap = 50, hit = 15, speed = 1.8, sta = 16, wdps = 91.9 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28770] = { "Nathrezim Mindblade", 21, 215, 125, 70, 4, 1501, 0, 1, { int = 18, scrit = 23, sp = 203, speed = 1.8, sta = 18, wdps = 41.4 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28771] = { "Light's Justice", 21, 204, 125, 70, 4, 1115, 0, 0, { int = 21, sp = 204, speed = 1.8, spi = 20, sta = 16, wdps = 41.4 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28772] = { "Sunfury Bow of the Phoenix", 15, 202, 125, 70, 4, 13, 0, 0, { agi = 19, ap = 34, speed = 2.9, wdps = 83.3 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28773] = { "Gorehowl", 17, 201, 125, 70, 4, 71, 0, 0, { agi = 43, speed = 3.6, sta = 51, str = 49, wdps = 119.9 }, { { "D", 532, 0.167, "Prince Malchezaar" } } },
	[28774] = { "Glaive of the Pit", 17, 206, 125, 70, 4, 1031, 0, 0, { speed = 3.7, wdps = 119.7 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28775] = { "Thundering Greathelm", 1, 404, 125, 70, 4, 3, 0, 0, { agi = 43, armor = 1276, sta = 49, str = 50 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28776] = { "Liar's Tongue Gloves", 10, 402, 125, 70, 4, 1103, 0, 0, { ap = 72, armor = 247, crit = 26, sta = 31 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28777] = { "Cloak of the Pit Stalker", 16, 401, 125, 70, 4, 1503, 0, 0, { ap = 56, armor = 105, crit = 24, sta = 28 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28778] = { "Terror Pit Girdle", 6, 403, 125, 70, 4, 71, 0, 0, { ap = 44, armor = 495, crit = 21, int = 22, mp5 = 10, sta = 18 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28779] = { "Girdle of the Endless Pit", 6, 404, 125, 70, 4, 3, 0, 0, { armor = 884, crit = 28, sta = 30, str = 34 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28780] = { "Soul-Eater's Handwraps", 10, 401, 125, 70, 4, 1503, 0, 0, { armor = 132, int = 24, scrit = 21, sp = 36, sta = 31 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28781] = { "Karaborian Talisman", 23, 400, 125, 70, 4, 1503, 0, 0, { int = 23, sp = 35, sta = 23 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28782] = { "Crystalheart Pulse-Staff", 17, 210, 125, 70, 4, 1493, 0, 0, { int = 50, mp5 = 20, sp = 204, speed = 3.2, sta = 51, wdps = 68.9 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28783] = { "Eredar Wand of Obliteration", 26, 219, 125, 70, 4, 400, 0, 0, { int = 11, scrit = 14, sp = 16, speed = 1.5, sta = 10, wdps = 169 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28785] = { "The Lightning Capacitor", 12, 400, 115, 70, 4, 1503, 0, 1, {  }, { { "D", 532, 0.083, "Terestian Illhoof" } } },
	[28789] = { "Eye of Magtheridon", 12, 400, 125, 70, 4, 1503, 0, 1, { sp = 54 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[28790] = { "Naaru Lightwarden's Band", 11, 400, 125, 0, 4, 1503, 0, 1, { int = 25, mp5 = 10, sp = 29, sta = 21 }, { { "Q", 11002, "The Fall of Magtheridon", 544, 8, 1101, 70, 70, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, 0 }, { "Q", 11003, "The Fall of Magtheridon", 544, 8, 690, 70, 70, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, 0 } } },
	[28791] = { "Ring of the Recalcitrant", 11, 400, 125, 0, 4, 1503, 0, 1, { agi = 24, ap = 54, sta = 27 }, { { "Q", 11002, "The Fall of Magtheridon", 544, 8, 1101, 70, 70, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, 0 }, { "Q", 11003, "The Fall of Magtheridon", 544, 8, 690, 70, 70, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, 0 } } },
	[28792] = { "A'dal's Signet of Defense", 11, 400, 125, 0, 4, 1503, 0, 1, { armor = 367, def = 20, sta = 34 }, { { "Q", 11002, "The Fall of Magtheridon", 544, 8, 1101, 70, 70, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, 0 }, { "Q", 11003, "The Fall of Magtheridon", 544, 8, 690, 70, 70, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, 0 } } },
	[28793] = { "Band of Crimson Fury", 11, 400, 125, 0, 4, 1503, 0, 1, { int = 22, shit = 16, sp = 28, sta = 22 }, { { "Q", 11002, "The Fall of Magtheridon", 544, 8, 1101, 70, 70, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, { 11002, "The Fall of Magtheridon", 0, 0, 1 }, 0 }, { "Q", 11003, "The Fall of Magtheridon", 544, 8, 690, 70, 70, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, { 11003, "The Fall of Magtheridon", 0, 0, 1 }, 0 } } },
	[28794] = { "Axe of the Gronn Lords", 17, 201, 125, 70, 4, 71, 0, 0, { ap = 124, speed = 3.6, sta = 66, wdps = 119.9 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28795] = { "Bladespire Warbands", 9, 404, 125, 70, 4, 3, 0, 0, { armor = 687, crit = 24, sta = 16, str = 20 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28796] = { "Malefic Mask of the Shadows", 1, 402, 125, 70, 4, 1103, 0, 0, { ap = 84, armor = 321, crit = 42, hit = 31, sta = 45 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28797] = { "Brute Cloak of the Ogre-Magi", 16, 401, 125, 70, 4, 1503, 0, 0, { armor = 105, int = 20, scrit = 23, sp = 28, sta = 18 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28799] = { "Belt of Divine Inspiration", 6, 401, 125, 70, 4, 1503, 0, 0, { armor = 118, int = 26, sp = 43, sta = 27 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28800] = { "Hammer of the Naaru", 17, 205, 125, 70, 4, 1091, 0, 0, { int = 37, speed = 3.6, sta = 41, str = 44, wdps = 119.9 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28801] = { "Maulgar's Warhelm", 1, 403, 125, 70, 4, 71, 0, 0, { ap = 86, armor = 715, crit = 42, int = 31, sta = 43 }, { { "D", 565, 0.166, "High King Maulgar" } } },
	[28802] = { "Bloodmaw Magus-Blade", 21, 207, 125, 70, 4, 399, 0, 1, { int = 15, scrit = 25, sp = 203, speed = 1.8, sta = 16, wdps = 47.7 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28803] = { "Cowl of Nature's Breath", 1, 402, 125, 70, 4, 1103, 0, 0, { armor = 321, int = 42, sp = 49, spi = 34, sta = 34 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28804] = { "Collar of Cho'gall", 1, 401, 125, 70, 4, 1503, 0, 0, { armor = 171, int = 36, sp = 68, sta = 42 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28805] = { "High Warlord's Chain Armor", 5, 403, 115, 70, 3, 4, 0, 0, { agi = 20, ap = 12, armor = 652, crit = 12, int = 15, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28806] = { "High Warlord's Chain Gauntlets", 10, 403, 115, 70, 3, 4, 0, 0, { agi = 21, ap = 20, armor = 407, crit = 11, int = 6, sta = 31 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28807] = { "High Warlord's Chain Helm", 1, 403, 115, 70, 3, 4, 0, 0, { agi = 20, ap = 28, armor = 530, crit = 14, int = 14, sta = 30 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28808] = { "High Warlord's Chain Leggings", 7, 403, 115, 70, 3, 4, 0, 0, { agi = 28, ap = 28, armor = 570, crit = 14, int = 8, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28809] = { "High Warlord's Chain Spaulders", 3, 403, 115, 70, 3, 4, 0, 0, { agi = 14, ap = 22, armor = 489, crit = 17, int = 4, sta = 31 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28810] = { "Windshear Boots", 8, 403, 125, 70, 4, 71, 0, 0, { armor = 605, int = 32, shit = 18, sp = 39, sta = 37 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28811] = { "High Warlord's Dragonhide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { agi = 17, armor = 213, int = 12, sp = 19, sta = 24, str = 17 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28812] = { "High Warlord's Dragonhide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { agi = 22, armor = 267, int = 15, sp = 16, sta = 21, str = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28813] = { "High Warlord's Dragonhide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { agi = 22, armor = 306, int = 22, sp = 26, sta = 30, str = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28814] = { "High Warlord's Dragonhide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { agi = 17, armor = 249, int = 14, sp = 9, sta = 24, str = 17 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28815] = { "High Warlord's Dragonhide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { agi = 18, armor = 322, int = 18, sp = 18, sta = 31, str = 18 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28817] = { "High Warlord's Dreadweave Gloves", 10, 401, 115, 70, 3, 256, 0, 0, { armor = 97, int = 21, sp = 26, sta = 31 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28818] = { "High Warlord's Dreadweave Hood", 1, 401, 115, 70, 3, 256, 0, 0, { armor = 127, int = 14, sp = 29, sta = 49 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28819] = { "High Warlord's Dreadweave Leggings", 7, 401, 115, 70, 3, 256, 0, 0, { armor = 136, int = 22, sp = 39, sta = 49 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28820] = { "High Warlord's Dreadweave Mantle", 3, 401, 115, 70, 3, 256, 0, 0, { armor = 117, int = 15, shit = 6, sp = 26, sta = 19 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28821] = { "High Warlord's Dreadweave Robe", 20, 401, 115, 70, 3, 256, 0, 0, { armor = 156, int = 14, sp = 29, sta = 49 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28822] = { "Teeth of Gruul", 2, 400, 125, 70, 4, 1503, 0, 0, { int = 21, mp5 = 10, sp = 25, spi = 19 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28823] = { "Eye of Gruul", 12, 400, 125, 70, 4, 1503, 0, 1, { sp = 23 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28824] = { "Gauntlets of Martial Perfection", 10, 404, 125, 70, 4, 3, 0, 0, { armor = 982, crit = 23, sta = 34, str = 36 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28825] = { "Aldori Legacy Defender", 14, 406, 125, 70, 4, 67, 0, 0, { armor = 5279, bv = 137, def = 19, hit = 15, sta = 39 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28826] = { "Shuriken of Negation", 25, 216, 125, 70, 4, 13, 0, 0, { ap = 42, speed = 1.2, sta = 19, wdps = 82.9 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28827] = { "Gauntlets of the Dragonslayer", 10, 403, 125, 70, 4, 71, 0, 0, { agi = 24, ap = 48, armor = 550, int = 27, sta = 27 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28828] = { "Gronn-Stitched Girdle", 6, 402, 125, 70, 4, 1103, 0, 0, { ap = 72, armor = 222, crit = 25, sta = 27 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28830] = { "Dragonspine Trophy", 12, 400, 125, 70, 4, 1503, 0, 1, { ap = 40 }, { { "D", 565, 0.154, "Gruul the Dragonkiller" } } },
	[28831] = { "High Warlord's Lamellar Chestpiece", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, int = 12, scrit = 21, sp = 9, sta = 48 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28832] = { "High Warlord's Lamellar Gauntlets", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, int = 13, scrit = 19, sp = 21, sta = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28833] = { "High Warlord's Lamellar Helm", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, int = 11, scrit = 20, sp = 19, sta = 44 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28834] = { "High Warlord's Lamellar Legguards", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, int = 15, scrit = 24, sp = 28, sta = 48 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28835] = { "High Warlord's Lamellar Shoulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, int = 12, scrit = 15, sp = 12, sta = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28836] = { "High Warlord's Leather Gloves", 10, 402, 115, 70, 3, 8, 0, 0, { agi = 21, ap = 22, armor = 183, crit = 11, sta = 31 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28837] = { "High Warlord's Leather Helm", 1, 402, 115, 70, 3, 8, 0, 0, { agi = 20, ap = 20, armor = 237, crit = 10, sta = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28838] = { "High Warlord's Leather Legguards", 7, 402, 115, 70, 3, 8, 0, 0, { agi = 28, ap = 28, armor = 256, crit = 14, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28839] = { "High Warlord's Leather Spaulders", 3, 402, 115, 70, 3, 8, 0, 0, { agi = 13, ap = 22, armor = 219, crit = 11, sta = 31 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28840] = { "High Warlord's Leather Tunic", 5, 402, 115, 70, 3, 8, 0, 0, { agi = 20, ap = 12, armor = 292, crit = 10, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28841] = { "High Warlord's Linked Armor", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, crit = 14, mp5 = 11, sta = 42, str = 12 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28842] = { "High Warlord's Linked Gauntlets", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, crit = 18, sta = 33, str = 21 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28843] = { "High Warlord's Linked Helm", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, crit = 24, sta = 30, str = 20 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28844] = { "High Warlord's Linked Leggings", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, crit = 28, int = 22, sta = 42, str = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28845] = { "High Warlord's Linked Spaulders", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, crit = 17, mp5 = 4, sta = 33, str = 13 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28846] = { "High Warlord's Mail Armor", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, int = 14, mp5 = 6, scrit = 18, sp = 16, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28847] = { "High Warlord's Mail Gauntlets", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, int = 13, scrit = 14, sp = 25, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28848] = { "High Warlord's Mail Helm", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, int = 16, scrit = 16, sp = 23, sta = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28849] = { "High Warlord's Mail Leggings", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, int = 18, mp5 = 5, scrit = 22, sp = 33, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28850] = { "High Warlord's Mail Spaulders", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, int = 13, mp5 = 5, scrit = 12, sp = 15, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28851] = { "High Warlord's Plate Chestpiece", 5, 404, 115, 70, 3, 1, 0, 0, { armor = 1164, crit = 24, sta = 46, str = 12 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28852] = { "High Warlord's Plate Gauntlets", 10, 404, 115, 70, 3, 1, 0, 0, { armor = 728, crit = 21, sta = 30, str = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28853] = { "High Warlord's Plate Helm", 1, 404, 115, 70, 3, 1, 0, 0, { armor = 946, crit = 24, sta = 34, str = 20 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28854] = { "High Warlord's Plate Legguards", 7, 404, 115, 70, 3, 1, 0, 0, { armor = 1019, crit = 28, sta = 46, str = 28 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28855] = { "High Warlord's Plate Shoulders", 3, 404, 115, 70, 3, 1, 0, 0, { armor = 873, crit = 17, sta = 36, str = 14 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28856] = { "High Warlord's Satin Gloves", 10, 401, 115, 70, 3, 16, 0, 0, { armor = 97, int = 15, sp = 25, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28857] = { "High Warlord's Satin Hood", 1, 401, 115, 70, 3, 16, 0, 0, { armor = 127, int = 19, sp = 18, sta = 46 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28858] = { "High Warlord's Satin Leggings", 7, 401, 115, 70, 3, 16, 0, 0, { armor = 136, int = 23, sp = 36, sta = 46 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28859] = { "High Warlord's Satin Mantle", 3, 401, 115, 70, 3, 16, 0, 0, { armor = 117, int = 17, sp = 15, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28860] = { "High Warlord's Satin Robe", 20, 401, 115, 70, 3, 16, 0, 0, { armor = 156, int = 15, sp = 27, sta = 46 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28861] = { "High Warlord's Scaled Chestpiece", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, crit = 13, int = 12, sta = 42, str = 27 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28862] = { "High Warlord's Scaled Gauntlets", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, crit = 12, int = 12, sta = 25, str = 28 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28863] = { "High Warlord's Scaled Helm", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, crit = 13, int = 16, sta = 30, str = 28 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28864] = { "High Warlord's Scaled Legguards", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, crit = 16, int = 16, sta = 42, str = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28865] = { "High Warlord's Scaled Shoulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, crit = 9, int = 8, sta = 33, str = 25 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28866] = { "High Warlord's Silk Amice", 3, 401, 115, 70, 3, 128, 0, 0, { armor = 117, int = 16, scrit = 8, sp = 25, sta = 21 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28867] = { "High Warlord's Silk Cowl", 1, 401, 115, 70, 3, 128, 0, 0, { armor = 127, int = 16, scrit = 17, sp = 23, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28868] = { "High Warlord's Silk Handguards", 10, 401, 115, 70, 3, 128, 0, 0, { armor = 97, int = 12, scrit = 17, sp = 19, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28869] = { "High Warlord's Silk Raiment", 20, 401, 115, 70, 3, 128, 0, 0, { armor = 156, int = 15, scrit = 17, sp = 23, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28870] = { "High Warlord's Silk Trousers", 7, 401, 115, 70, 3, 128, 0, 0, { armor = 136, int = 22, scrit = 22, sp = 33, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28871] = { "High Warlord's Wyrmhide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { armor = 213, int = 15, mp5 = 6, sp = 32, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28872] = { "High Warlord's Wyrmhide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { armor = 267, int = 18, mp5 = 6, sp = 34, sta = 21 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28873] = { "High Warlord's Wyrmhide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 22, mp5 = 10, sp = 39, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28874] = { "High Warlord's Wyrmhide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { armor = 249, int = 16, mp5 = 3, sp = 14, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28875] = { "High Warlord's Wyrmhide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { armor = 322, int = 17, mp5 = 6, sp = 22, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[28919] = { "High Warlord's Maul", 17, 205, 115, 70, 3, 1091, 0, 0, { crit = 28, fap = 539, hit = 18, speed = 3.6, sta = 42, str = 28, wdps = 62.9 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28929] = { "High Warlord's Shanker", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.8, sta = 18, wdps = 71.7 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28930] = { "High Warlord's Shiv", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.4, sta = 18, wdps = 71.8 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28931] = { "High Warlord's Spellblade", 21, 215, 115, 70, 3, 1501, 0, 0, { int = 13, shit = 13, sp = 121, speed = 1.6, sta = 18, wdps = 41.3 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28933] = { "High Warlord's Heavy Crossbow", 26, 218, 115, 70, 3, 13, 0, 0, { crit = 9, rap = 22, speed = 3.2, sta = 12, wdps = 66.4 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28935] = { "High Warlord's War Staff", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 30, scrit = 30, shit = 20, sp = 121, speed = 3, sta = 40, wdps = 63 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28938] = { "High Warlord's Battletome", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 12, sp = 14, sta = 18 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28939] = { "High Warlord's Barricade", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, bv = 86, sta = 36 }, { { "V", "Sergeant Thunderhorn <Weapons Quartermaster>", 0, 0, 0, 8 } } },
	[28940] = { "Grand Marshal's Barricade", 14, 406, 115, 70, 3, 67, 0, 0, { armor = 3806, bv = 86, sta = 36 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 15000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28941] = { "Grand Marshal's Battletome", 23, 400, 115, 70, 3, 1503, 0, 0, { int = 12, sp = 14, sta = 18 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 15000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28942] = { "Grand Marshal's Bonegrinder", 17, 205, 115, 70, 3, 1091, 0, 0, { crit = 28, hit = 18, speed = 3.6, sta = 42, str = 28, wdps = 93.2 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28943] = { "Grand Marshal's Warblade", 17, 208, 115, 70, 3, 7, 0, 0, { crit = 28, hit = 18, speed = 3.6, sta = 42, str = 28, wdps = 93.2 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28945] = { "Grand Marshal's Decapitator", 17, 201, 115, 70, 3, 71, 0, 0, { ap = 56, crit = 28, hit = 18, speed = 3.6, sta = 42, wdps = 93.2 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28946] = { "Grand Marshal's Hacker", 13, 200, 115, 70, 3, 71, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.8, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 9100, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28948] = { "Grand Marshal's Maul", 17, 205, 115, 70, 3, 1091, 0, 0, { crit = 28, fap = 539, hit = 18, speed = 3.6, sta = 42, str = 28, wdps = 62.9 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28949] = { "Grand Marshal's Painsaw", 17, 206, 115, 70, 3, 1031, 0, 0, { ap = 56, crit = 28, hit = 18, speed = 2.2, sta = 42, wdps = 93.2 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28950] = { "Grand Marshal's Bonecracker", 13, 204, 115, 70, 3, 1115, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.8, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 9100, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28951] = { "Grand Marshal's Pummeler", 13, 204, 115, 70, 3, 1115, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 2.6, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 19000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28952] = { "Grand Marshal's Quickblade", 13, 207, 115, 70, 3, 399, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.8, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 9100, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28953] = { "Grand Marshal's Right Ripper", 21, 213, 115, 70, 3, 1101, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 2.6, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 19000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28954] = { "Grand Marshal's Shanker", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.8, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 9100, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28955] = { "Grand Marshal's Shiv", 13, 215, 115, 70, 3, 1501, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 1.4, sta = 18, wdps = 71.8 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 9100, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28956] = { "Grand Marshal's Slicer", 13, 207, 115, 70, 3, 399, 0, 0, { ap = 26, crit = 13, hit = 8, speed = 2.6, sta = 18, wdps = 71.7 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 19000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28957] = { "Grand Marshal's Spellblade", 21, 215, 115, 70, 3, 1501, 0, 0, { int = 13, shit = 13, sp = 121, speed = 1.6, sta = 18, wdps = 41.3 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 26000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28959] = { "Grand Marshal's War Staff", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 30, scrit = 30, shit = 20, sp = 121, speed = 3, sta = 40, wdps = 63 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28960] = { "Grand Marshal's Heavy Crossbow", 26, 218, 115, 70, 3, 13, 0, 0, { crit = 9, rap = 22, speed = 3.2, sta = 12, wdps = 66.4 }, { { "P", "Captain O'Neal <Weapons Quartermaster>", 28000, 0, 0, 0, 8, 0, 1, 0, 0, 0 } } },
	[28963] = { "Voidheart Crown", 1, 401, 120, 70, 4, 256, 0, 0, { armor = 164, int = 36, scrit = 19, sp = 40, sta = 39 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" } } },
	[28964] = { "Voidheart Robe", 20, 401, 120, 70, 4, 256, 0, 0, { armor = 202, int = 33, shit = 13, sp = 42, sta = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" } } },
	[28966] = { "Voidheart Leggings", 7, 401, 120, 70, 4, 256, 0, 0, { armor = 177, int = 38, scrit = 25, shit = 17, sp = 49, sta = 42 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" } } },
	[28967] = { "Voidheart Mantle", 3, 401, 120, 70, 4, 256, 0, 0, { armor = 152, int = 22, shit = 14, sp = 37, sta = 26 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" } } },
	[28968] = { "Voidheart Gloves", 10, 401, 120, 70, 4, 256, 0, 0, { armor = 126, int = 28, scrit = 22, sp = 35, sta = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" } } },
	[28973] = { "Marshal's Chain Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { agi = 18, ap = 16, armor = 349, crit = 7, int = 9, sta = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28974] = { "Marshal's Chain Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { agi = 27, ap = 30, armor = 487, crit = 14, int = 18, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28975] = { "Marshal's Chain Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { agi = 27, ap = 30, armor = 595, crit = 14, int = 18, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28976] = { "Marshal's Dragonhide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { agi = 24, armor = 259, int = 15, sp = 20, sta = 33, str = 24 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28977] = { "Marshal's Dragonhide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { agi = 24, armor = 307, int = 15, sp = 20, sta = 33, str = 24 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28978] = { "Marshal's Dragonhide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { agi = 13, armor = 213, sp = 7, sta = 22, str = 16 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28980] = { "Marshal's Dreadweave Belt", 6, 401, 123, 70, 4, 1503, 0, 0, { armor = 117, int = 27, sp = 32, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28981] = { "Marshal's Dreadweave Cuffs", 9, 401, 113, 70, 4, 1503, 0, 0, { armor = 84, int = 14, sp = 22, sta = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28982] = { "Marshal's Dreadweave Stalkers", 8, 401, 123, 70, 4, 1503, 0, 0, { armor = 142, int = 27, sp = 32, sta = 40 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28983] = { "Marshal's Lamellar Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, int = 23, scrit = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28984] = { "Marshal's Lamellar Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, int = 12, scrit = 14, sp = 20, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28985] = { "Marshal's Lamellar Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, int = 23, scrit = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28986] = { "Marshal's Leather Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { agi = 27, ap = 30, armor = 219, crit = 15, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28987] = { "Marshal's Leather Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { agi = 27, ap = 30, armor = 267, crit = 15, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28988] = { "Marshal's Leather Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { agi = 19, ap = 16, armor = 157, crit = 7, sta = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28989] = { "Marshal's Linked Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { armor = 349, crit = 15, int = 9, sta = 25, str = 19 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28990] = { "Marshal's Linked Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { armor = 487, crit = 27, int = 18, sta = 39, str = 27 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28991] = { "Marshal's Linked Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { agi = 27, armor = 595, crit = 27, int = 18, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28992] = { "Marshal's Mail Bracers", 9, 403, 113, 70, 4, 71, 0, 0, { armor = 349, int = 12, scrit = 14, sp = 20, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28993] = { "Marshal's Mail Girdle", 6, 403, 123, 70, 4, 71, 0, 0, { armor = 487, int = 23, scrit = 24, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28994] = { "Marshal's Mail Sabatons", 8, 403, 123, 70, 4, 71, 0, 0, { armor = 595, int = 23, scrit = 24, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28995] = { "Marshal's Plate Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 27, sta = 40, str = 27 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28996] = { "Marshal's Plate Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 14, sta = 25, str = 19 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28997] = { "Marshal's Plate Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 27, sta = 40, str = 27 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28998] = { "Marshal's Scaled Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 16, int = 23, sta = 33, str = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[28999] = { "Marshal's Scaled Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 7, int = 11, sta = 22, str = 26 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29000] = { "Marshal's Scaled Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 16, int = 23, sta = 33, str = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29001] = { "Marshal's Silk Belt", 6, 401, 123, 70, 4, 1503, 0, 0, { armor = 117, int = 23, scrit = 24, sp = 28, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29002] = { "Marshal's Silk Cuffs", 9, 401, 113, 70, 4, 1503, 0, 0, { armor = 84, int = 17, scrit = 12, sp = 20, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29003] = { "Marshal's Silk Footguards", 8, 401, 123, 70, 4, 1503, 0, 0, { armor = 142, int = 23, scrit = 24, sp = 28, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29004] = { "Marshal's Wyrmhide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { armor = 259, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29005] = { "Marshal's Wyrmhide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { armor = 307, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29006] = { "Marshal's Wyrmhide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { armor = 187, int = 14, mp5 = 5, sp = 12, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[29011] = { "Warbringer Greathelm", 1, 404, 120, 70, 4, 1, 0, 0, { agi = 17, armor = 1227, block = 19, bv = 78, def = 24, sta = 53, str = 15 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29012] = { "Warbringer Chestguard", 5, 404, 120, 70, 4, 1, 0, 0, { agi = 17, armor = 1510, block = 23, bv = 90, def = 22, sta = 48, str = 16 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29015] = { "Warbringer Legguards", 7, 404, 120, 70, 4, 1, 0, 0, { agi = 24, armor = 1322, def = 33, dodge = 35, sta = 55, str = 24 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29016] = { "Warbringer Shoulderguards", 3, 404, 120, 70, 4, 1, 0, 0, { agi = 15, armor = 1133, def = 17, dodge = 26, sta = 38, str = 14 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29017] = { "Warbringer Handguards", 10, 404, 120, 70, 4, 1, 0, 0, { agi = 20, armor = 944, def = 23, parry = 29, sta = 38, str = 17 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29019] = { "Warbringer Breastplate", 5, 404, 120, 70, 4, 1, 0, 0, { armor = 1510, crit = 26, sta = 39, str = 44 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29020] = { "Warbringer Gauntlets", 10, 404, 120, 70, 4, 1, 0, 0, { agi = 23, armor = 944, hit = 18, sta = 33, str = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29021] = { "Warbringer Battle-Helm", 1, 404, 120, 70, 4, 1, 0, 0, { armor = 1227, crit = 24, hit = 14, sta = 45, str = 45 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29022] = { "Warbringer Greaves", 7, 404, 120, 70, 4, 1, 0, 0, { armor = 1322, crit = 37, sta = 54, str = 51 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29023] = { "Warbringer Shoulderplates", 3, 404, 120, 70, 4, 1, 0, 0, { agi = 22, armor = 1133, hit = 13, sta = 33, str = 32 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29028] = { "Cyclone Headdress", 1, 403, 120, 70, 4, 64, 0, 0, { armor = 687, int = 41, mp5 = 10, sp = 40, sta = 30 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29029] = { "Cyclone Hauberk", 5, 403, 120, 70, 4, 64, 0, 0, { armor = 846, int = 30, mp5 = 13, sp = 36, sta = 36 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29030] = { "Cyclone Kilt", 7, 403, 120, 70, 4, 64, 0, 0, { armor = 740, int = 40, mp5 = 14, sp = 50, sta = 42 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29031] = { "Cyclone Shoulderpads", 3, 403, 120, 70, 4, 64, 0, 0, { armor = 634, int = 32, sp = 36, sta = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29032] = { "Cyclone Gloves", 10, 403, 120, 70, 4, 64, 0, 0, { armor = 528, int = 28, mp5 = 13, sp = 36, sta = 28 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29033] = { "Cyclone Chestguard", 5, 403, 120, 70, 4, 64, 0, 0, { armor = 846, int = 32, mp5 = 10, scrit = 20, sp = 39, sta = 33 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29034] = { "Cyclone Handguards", 10, 403, 120, 70, 4, 64, 0, 0, { armor = 528, int = 29, mp5 = 8, shit = 19, sp = 34, sta = 26 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29035] = { "Cyclone Faceguard", 1, 403, 120, 70, 4, 64, 0, 0, { armor = 687, int = 31, mp5 = 10, scrit = 25, sp = 39, sta = 30 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29036] = { "Cyclone Legguards", 7, 403, 120, 70, 4, 64, 0, 0, { armor = 740, int = 40, mp5 = 10, shit = 20, sp = 49, sta = 40 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29037] = { "Cyclone Shoulderguards", 3, 403, 120, 70, 4, 64, 0, 0, { armor = 634, int = 26, scrit = 12, sp = 36, sta = 28 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29038] = { "Cyclone Breastplate", 5, 403, 120, 70, 4, 64, 0, 0, { armor = 846, crit = 25, int = 23, mp5 = 10, sta = 31, str = 33 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29039] = { "Cyclone Gauntlets", 10, 403, 120, 70, 4, 64, 0, 0, { agi = 21, armor = 528, hit = 19, int = 24, mp5 = 6, sta = 26, str = 27 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29040] = { "Cyclone Helm", 1, 403, 120, 70, 4, 64, 0, 0, { agi = 27, armor = 687, int = 27, sta = 40, str = 36 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29042] = { "Cyclone War-Kilt", 7, 403, 120, 70, 4, 64, 0, 0, { agi = 35, armor = 740, int = 24, mp5 = 13, sta = 52, str = 35 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29043] = { "Cyclone Shoulderplates", 3, 403, 120, 70, 4, 64, 0, 0, { agi = 18, armor = 634, hit = 14, int = 18, sta = 31, str = 26 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29044] = { "Netherblade Facemask", 1, 402, 120, 70, 4, 8, 0, 0, { agi = 28, ap = 78, armor = 308, hit = 14, sta = 39 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29045] = { "Netherblade Chestpiece", 5, 402, 120, 70, 4, 8, 0, 0, { agi = 35, ap = 74, armor = 379, hit = 11, sta = 39 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29046] = { "Netherblade Breeches", 7, 402, 120, 70, 4, 8, 0, 0, { agi = 43, ap = 84, armor = 332, hit = 26, sta = 40 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29047] = { "Netherblade Shoulderpads", 3, 402, 120, 70, 4, 8, 0, 0, { agi = 20, ap = 52, armor = 284, hit = 13, sta = 38 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29048] = { "Netherblade Gloves", 10, 402, 120, 70, 4, 8, 0, 0, { ap = 72, armor = 237, crit = 25, hit = 17, sta = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29049] = { "Light-Collar of the Incarnate", 1, 401, 120, 70, 4, 16, 0, 0, { armor = 164, int = 34, mp5 = 8, sp = 39, spi = 25, sta = 28 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29050] = { "Robes of the Incarnate", 20, 401, 120, 70, 4, 16, 0, 0, { armor = 202, int = 32, sp = 47, spi = 20, sta = 30 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29053] = { "Trousers of the Incarnate", 7, 401, 120, 70, 4, 16, 0, 0, { armor = 177, int = 37, sp = 47, spi = 36, sta = 39 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29054] = { "Light-Mantle of the Incarnate", 3, 401, 120, 70, 4, 16, 0, 0, { armor = 152, int = 30, sp = 28, spi = 22, sta = 19 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29055] = { "Handwraps of the Incarnate", 10, 401, 120, 70, 4, 16, 0, 0, { armor = 126, int = 26, mp5 = 13, sp = 30, spi = 18, sta = 28 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29056] = { "Shroud of the Incarnate", 20, 401, 120, 70, 4, 16, 0, 0, { armor = 202, int = 25, shit = 17, sp = 46, spi = 21, sta = 28 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29057] = { "Gloves of the Incarnate", 10, 401, 120, 70, 4, 16, 0, 0, { armor = 126, int = 26, scrit = 24, sp = 30, spi = 21, sta = 28 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29058] = { "Soul-Collar of the Incarnate", 1, 401, 120, 70, 4, 16, 0, 0, { armor = 164, int = 35, shit = 16, sp = 39, spi = 24, sta = 28 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29059] = { "Leggings of the Incarnate", 7, 401, 120, 70, 4, 16, 0, 0, { armor = 177, int = 38, scrit = 25, sp = 43, spi = 27, sta = 37 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29060] = { "Soul-Mantle of the Incarnate", 3, 401, 120, 70, 4, 16, 0, 0, { armor = 152, int = 28, sp = 29, spi = 18, sta = 22 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29061] = { "Justicar Diadem", 1, 404, 120, 70, 4, 2, 0, 0, { armor = 1227, int = 33, scrit = 28, sp = 40, sta = 32 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29062] = { "Justicar Chestpiece", 5, 404, 120, 70, 4, 2, 0, 0, { armor = 1510, int = 35, mp5 = 8, scrit = 17, sp = 48, sta = 28 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29063] = { "Justicar Leggings", 7, 404, 120, 70, 4, 2, 0, 0, { armor = 1322, int = 42, mp5 = 14, sp = 47, sta = 43 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29064] = { "Justicar Pauldrons", 3, 404, 120, 70, 4, 2, 0, 0, { armor = 1133, int = 24, mp5 = 6, sp = 36, sta = 31 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29065] = { "Justicar Gloves", 10, 404, 120, 70, 4, 2, 0, 0, { armor = 944, int = 30, scrit = 22, sp = 40, sta = 29 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29066] = { "Justicar Chestguard", 5, 404, 120, 70, 4, 2, 0, 0, { armor = 1510, block = 23, def = 23, int = 30, sp = 27, sta = 48 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29067] = { "Justicar Handguards", 10, 404, 120, 70, 4, 2, 0, 0, { armor = 944, bv = 69, def = 23, int = 24, sp = 27, sta = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29068] = { "Justicar Faceguard", 1, 404, 120, 70, 4, 2, 0, 0, { armor = 1227, def = 29, dodge = 24, int = 24, sp = 27, sta = 43 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29069] = { "Justicar Legguards", 7, 404, 120, 70, 4, 2, 0, 0, { armor = 1322, def = 31, int = 31, parry = 31, sp = 36, sta = 46 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29070] = { "Justicar Shoulderguards", 3, 404, 120, 70, 4, 2, 0, 0, { armor = 1133, block = 17, bv = 54, def = 15, int = 14, sp = 26, sta = 37 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29071] = { "Justicar Breastplate", 5, 404, 120, 70, 4, 2, 0, 0, { armor = 1510, crit = 25, int = 33, sta = 24, str = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" } } },
	[29072] = { "Justicar Gauntlets", 10, 404, 120, 70, 4, 2, 0, 0, { armor = 944, crit = 24, int = 24, sta = 29, str = 38 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" } } },
	[29073] = { "Justicar Crown", 1, 404, 120, 70, 4, 2, 0, 0, { agi = 22, armor = 1227, int = 31, sta = 33, str = 43 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" } } },
	[29074] = { "Justicar Greaves", 7, 404, 120, 70, 4, 2, 0, 0, { agi = 24, armor = 1322, hit = 23, int = 24, sta = 34, str = 53 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" } } },
	[29075] = { "Justicar Shoulderplates", 3, 404, 120, 70, 4, 2, 0, 0, { agi = 13, armor = 1133, hit = 16, int = 15, sta = 24, str = 36 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" } } },
	[29076] = { "Collar of the Aldor", 1, 401, 120, 70, 4, 128, 0, 0, { armor = 164, int = 35, scrit = 27, sp = 41, spi = 17, sta = 24 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" } } },
	[29077] = { "Vestments of the Aldor", 20, 401, 120, 70, 4, 128, 0, 0, { armor = 202, int = 32, sp = 49, spen = 20, spi = 14, sta = 34 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" } } },
	[29078] = { "Legwraps of the Aldor", 7, 401, 120, 70, 4, 128, 0, 0, { armor = 177, int = 40, shit = 24, sp = 49, spi = 23, sta = 31 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" } } },
	[29079] = { "Pauldrons of the Aldor", 3, 401, 120, 70, 4, 128, 0, 0, { armor = 152, int = 26, scrit = 15, sp = 27, spi = 16, sta = 25 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" } } },
	[29080] = { "Gloves of the Aldor", 10, 401, 120, 70, 4, 128, 0, 0, { armor = 126, int = 22, scrit = 19, shit = 17, sp = 35, spi = 19, sta = 19 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" } } },
	[29081] = { "Demon Stalker Greathelm", 1, 403, 120, 70, 4, 4, 0, 0, { agi = 35, ap = 66, armor = 687, int = 27, sta = 28 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" } } },
	[29082] = { "Demon Stalker Harness", 5, 403, 120, 70, 4, 4, 0, 0, { agi = 26, ap = 70, armor = 846, int = 35, mp5 = 8, sta = 24 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" } } },
	[29083] = { "Demon Stalker Greaves", 7, 403, 120, 70, 4, 4, 0, 0, { agi = 40, ap = 82, armor = 740, hit = 15, int = 30, sta = 30 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" } } },
	[29084] = { "Demon Stalker Shoulderguards", 3, 403, 120, 70, 4, 4, 0, 0, { ap = 44, armor = 634, crit = 19, int = 23, mp5 = 6, sta = 23 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" } } },
	[29085] = { "Demon Stalker Gauntlets", 10, 403, 120, 70, 4, 4, 0, 0, { agi = 28, ap = 58, armor = 528, int = 24, mp5 = 8, sta = 24 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" } } },
	[29086] = { "Crown of Malorne", 1, 402, 120, 70, 4, 1024, 0, 0, { armor = 308, int = 27, mp5 = 13, sp = 36, spi = 25, sta = 28 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29087] = { "Chestguard of Malorne", 5, 402, 120, 70, 4, 1024, 0, 0, { armor = 379, int = 29, sp = 47, spi = 25, sta = 28 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29088] = { "Legguards of Malorne", 7, 402, 120, 70, 4, 1024, 0, 0, { armor = 332, int = 38, mp5 = 13, sp = 44, spi = 26, sta = 30 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29089] = { "Shoulderguards of Malorne", 3, 402, 120, 70, 4, 1024, 0, 0, { armor = 284, int = 23, mp5 = 6, sp = 36, spi = 19, sta = 19 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29090] = { "Handguards of Malorne", 10, 402, 120, 70, 4, 1024, 0, 0, { armor = 237, int = 25, mp5 = 9, sp = 33, spi = 24, sta = 22 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29091] = { "Chestpiece of Malorne", 5, 402, 120, 70, 4, 1024, 0, 0, { armor = 379, int = 27, shit = 19, sp = 46, spi = 19, sta = 28 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29092] = { "Gloves of Malorne", 10, 402, 120, 70, 4, 1024, 0, 0, { armor = 237, int = 27, scrit = 18, sp = 33, spi = 21, sta = 24 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29093] = { "Antlers of Malorne", 1, 402, 120, 70, 4, 1024, 0, 0, { armor = 308, int = 29, scrit = 24, sp = 36, spi = 22, sta = 28 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29094] = { "Britches of Malorne", 7, 402, 120, 70, 4, 1024, 0, 0, { armor = 332, int = 35, mp5 = 8, scrit = 25, sp = 44, spi = 18, sta = 32 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29095] = { "Pauldrons of Malorne", 3, 402, 120, 70, 4, 1024, 0, 0, { armor = 284, int = 24, mp5 = 6, sp = 36, spi = 17, sta = 21 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29096] = { "Breastplate of Malorne", 5, 402, 120, 70, 4, 1024, 0, 0, { agi = 34, armor = 659, int = 13, sta = 36, str = 33 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" } } },
	[29097] = { "Gauntlets of Malorne", 10, 402, 120, 70, 4, 1024, 0, 0, { agi = 24, armor = 475, int = 12, sta = 28, str = 32 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" } } },
	[29098] = { "Stag-Helm of Malorne", 1, 402, 120, 70, 4, 1024, 0, 0, { agi = 33, armor = 490, int = 19, sta = 30, str = 41 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" } } },
	[29099] = { "Greaves of Malorne", 7, 402, 120, 70, 4, 1024, 0, 0, { agi = 32, armor = 640, int = 26, sta = 39, str = 42 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" } } },
	[29100] = { "Mantle of Malorne", 3, 402, 120, 70, 4, 1024, 0, 0, { agi = 27, armor = 410, int = 9, sta = 25, str = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" } } },
	[29115] = { "Consortium Blaster", 26, 203, 115, 70, 3, 13, 0, 1, { ap = 28, crit = 7, speed = 2.4, sta = 15, wdps = 66.2 }, { { "V", "Karaaz <Consortium Quartermaster>", 344063, 933, 6, 8 }, { "V", "Paulsta'ats <Consortium Quartermaster>", 344063, 933, 6, 8 } } },
	[29116] = { "Nomad's Leggings", 7, 402, 115, 70, 3, 1103, 0, 1, { agi = 33, ap = 66, armor = 256, sta = 49 }, { { "V", "Karaaz <Consortium Quartermaster>", 230189, 933, 6, 8 }, { "V", "Paulsta'ats <Consortium Quartermaster>", 230189, 933, 6, 8 } } },
	[29119] = { "Haramad's Bargain", 2, 400, 105, 70, 4, 1503, 0, 1, { agi = 25, str = 26 }, { { "V", "Karaaz <Consortium Quartermaster>", 790112, 933, 7, 8 }, { "V", "Paulsta'ats <Consortium Quartermaster>", 790112, 933, 7, 8 } } },
	[29121] = { "Guile of Khoraazi", 13, 215, 100, 70, 4, 1501, 0, 1, { agi = 19, ap = 38, speed = 1.6, wdps = 81.2 }, { { "V", "Karaaz <Consortium Quartermaster>", 1995172, 933, 7, 8 }, { "V", "Paulsta'ats <Consortium Quartermaster>", 1995172, 933, 7, 8 } } },
	[29124] = { "Vindicator's Brand", 13, 207, 100, 70, 4, 399, 0, 1, { ap = 38, hit = 19, speed = 2.6, wdps = 81.2 }, { { "V", "Quartermaster Endarin <Aldor: Quartermaster>", 2072720, 932, 7, 8 } } },
	[29125] = { "Retainer's Blade", 13, 215, 100, 70, 4, 1501, 0, 1, { agi = 22, speed = 1.5, sta = 21, wdps = 81 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 2080372, 934, 7, 8 } } },
	[29126] = { "Seer's Signet", 11, 400, 105, 70, 4, 1503, 0, 1, { scrit = 12, sp = 34, sta = 24 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 790112, 934, 7, 8 } } },
	[29127] = { "Vindicator's Hauberk", 5, 404, 115, 70, 3, 3, 0, 1, { armor = 1164, def = 46, dodge = 19, sta = 39 }, { { "V", "Quartermaster Endarin <Aldor: Quartermaster>", 312042, 932, 6, 8 } } },
	[29128] = { "Lightwarden's Band", 11, 400, 115, 70, 3, 1503, 0, 1, { agi = 18, ap = 38, sta = 27 }, { { "V", "Quartermaster Endarin <Aldor: Quartermaster>", 28410, 932, 6, 8 } } },
	[29130] = { "Auchenai Staff", 17, 210, 115, 70, 3, 1493, 0, 1, { int = 46, scrit = 26, shit = 19, sp = 121, speed = 2.1, wdps = 62.8 }, { { "V", "Quartermaster Endarin <Aldor: Quartermaster>", 563267, 932, 6, 8 } } },
	[29131] = { "Retainer's Leggings", 7, 402, 115, 70, 3, 1103, 0, 1, { ap = 92, armor = 256, hit = 26, sta = 28 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 226120, 934, 6, 8 } } },
	[29132] = { "Scryer's Bloodgem", 12, 400, 115, 70, 3, 1503, 0, 1, { shit = 32 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 175952, 934, 6, 8 } } },
	[29133] = { "Seer's Cane", 17, 210, 115, 70, 3, 1493, 0, 1, { int = 46, mp5 = 13, sp = 122, speed = 2.1, sta = 28, wdps = 62.8 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 569315, 934, 6, 8 } } },
	[29134] = { "Gauntlets of the Chosen", 10, 404, 115, 70, 3, 3, 0, 1, { agi = 15, armor = 728, def = 35, sta = 30 }, { { "V", "Quartermaster Enuril <Scryers: Quartermaster>", 160892, 934, 6, 8 } } },
	[29137] = { "Hellscream's Will", 17, 201, 115, 70, 3, 71, 0, 1, { ap = 84, hit = 42, speed = 3.5, wdps = 93.3 }, { { "V", "Provisioner Nasela <Mag'har Quartermaster>", 522358, 941, 7, 8 } } },
	[29138] = { "Arechron's Gift", 17, 205, 115, 70, 3, 1091, 0, 1, { ap = 84, hit = 42, speed = 3.5, wdps = 93.3 }, { { "V", "Trader Narasu <Kurenai Quartermaster>", 524392, 978, 7, 8 } } },
	[29141] = { "Tempest Leggings", 7, 402, 115, 70, 3, 1103, 0, 1, { armor = 256, int = 11, scrit = 18, sp = 44 }, { { "V", "Provisioner Nasela <Mag'har Quartermaster>", 218004, 941, 6, 8 } } },
	[29142] = { "Kurenai Kilt", 7, 402, 115, 70, 3, 1103, 0, 1, { armor = 256, int = 11, scrit = 18, sp = 44 }, { { "V", "Trader Narasu <Kurenai Quartermaster>", 218818, 978, 6, 8 } } },
	[29147] = { "Talbuk Hide Spaulders", 3, 402, 115, 70, 3, 1103, 0, 1, { agi = 20, ap = 70, armor = 219, hit = 15 }, { { "V", "Provisioner Nasela <Mag'har Quartermaster>", 167132, 941, 6, 8 } } },
	[29148] = { "Blackened Leather Spaulders", 3, 402, 115, 70, 3, 1103, 0, 1, { agi = 20, ap = 70, armor = 219, hit = 15 }, { { "V", "Trader Narasu <Kurenai Quartermaster>", 167743, 978, 6, 8 } } },
	[29151] = { "Veteran's Musket", 26, 203, 100, 70, 4, 13, 0, 1, { agi = 12, ap = 22, hit = 11, speed = 2.7, wdps = 73.7 }, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 1594245, 946, 7, 8 } } },
	[29152] = { "Marksman's Bow", 15, 202, 100, 70, 4, 13, 0, 1, { agi = 12, ap = 22, hit = 11, speed = 2.8, wdps = 73.8 }, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 1599984, 947, 7, 8 } } },
	[29153] = { "Blade of the Archmage", 21, 207, 100, 70, 4, 399, 0, 1, { int = 11, scrit = 21, sp = 159, speed = 1.8, sta = 13, wdps = 41.3 }, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 2140963, 946, 7, 8 } } },
	[29155] = { "Stormcaller", 21, 207, 100, 70, 4, 399, 0, 1, { int = 12, scrit = 21, sp = 159, speed = 1.8, sta = 12, wdps = 41.3 }, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 2156059, 947, 7, 8 } } },
	[29156] = { "Honor's Call", 13, 207, 100, 70, 4, 399, 0, 1, { def = 16, hit = 8, speed = 1.8, sta = 13, wdps = 81.1 }, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 2011508, 946, 7, 8 } } },
	[29165] = { "Warbringer", 13, 200, 100, 70, 4, 71, 0, 1, { def = 16, hit = 7, speed = 1.8, sta = 12, wdps = 81.1 }, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 2079958, 947, 7, 8 } } },
	[29166] = { "Hellforged Halberd", 17, 206, 115, 70, 3, 1031, 0, 1, { agi = 26, ap = 92, hit = 19, speed = 3.5, wdps = 93.3 }, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 555019, 946, 6, 8 } } },
	[29167] = { "Blackened Spear", 17, 206, 115, 70, 3, 1031, 0, 1, { agi = 26, ap = 92, hit = 19, speed = 3.5, wdps = 93.3 }, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 557054, 947, 6, 8 } } },
	[29168] = { "Ancestral Band", 11, 400, 115, 70, 3, 1503, 0, 1, { int = 15, mp5 = 5, sp = 30 }, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 175952, 947, 6, 8 } } },
	[29169] = { "Ring of Convalescence", 11, 400, 115, 70, 3, 1503, 0, 1, { int = 15, mp5 = 5, sp = 30 }, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 175952, 946, 6, 8 } } },
	[29170] = { "Windcaller's Orb", 23, 400, 105, 70, 4, 1503, 0, 1, { int = 16, sp = 34, spi = 12 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 790112, 942, 7, 8 } } },
	[29171] = { "Earthwarden", 17, 205, 100, 70, 4, 1091, 0, 1, { armor = 500, def = 27, exp = 24, fap = 712, speed = 3.2, sta = 39, wdps = 65.8 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 2656817, 942, 7, 8 } } },
	[29172] = { "Ashyen's Gift", 11, 400, 105, 70, 4, 1503, 0, 1, { shit = 21, sp = 23, sta = 30 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 790112, 942, 7, 8 } } },
	[29173] = { "Strength of the Untamed", 2, 400, 115, 70, 3, 1503, 0, 1, { def = 19, dodge = 18, sta = 27 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 175952, 942, 6, 8 } } },
	[29174] = { "Watcher's Cowl", 1, 401, 115, 70, 3, 1503, 0, 1, { armor = 127, int = 36, sp = 42, spi = 14, sta = 21 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 127371, 942, 6, 8 } } },
	[29175] = { "Gavel of Pure Light", 21, 204, 100, 70, 4, 1115, 0, 1, { int = 12, mp5 = 10, sp = 159, speed = 1.9, sta = 12, wdps = 41.5 }, { { "V", "Almaador <Sha'tari Quartermaster>", 2003650, 935, 7, 8 } } },
	[29176] = { "Crest of the Sha'tar", 14, 406, 105, 70, 4, 67, 0, 1, { armor = 4465, bv = 156, def = 13, sta = 19 }, { { "V", "Almaador <Sha'tari Quartermaster>", 1344928, 935, 7, 8 } } },
	[29177] = { "A'dal's Command", 11, 400, 105, 70, 4, 1503, 0, 1, { agi = 16, sta = 18, str = 29 }, { { "V", "Almaador <Sha'tari Quartermaster>", 790112, 935, 7, 8 } } },
	[29179] = { "Xi'ri's Gift", 12, 400, 115, 70, 3, 1503, 0, 0, { scrit = 32 }, { { "V", "Almaador <Sha'tari Quartermaster>", 175952, 935, 6, 8 } } },
	[29180] = { "Blessed Scale Girdle", 6, 403, 115, 70, 3, 71, 0, 1, { agi = 20, ap = 70, armor = 367, int = 15 }, { { "V", "Almaador <Sha'tari Quartermaster>", 130288, 935, 6, 8 } } },
	[29181] = { "Timelapse Shard", 12, 400, 105, 70, 4, 1503, 0, 1, { sta = 27 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 790112, 989, 7, 8 } } },
	[29182] = { "Riftmaker", 13, 215, 100, 70, 4, 1501, 0, 1, { agi = 21, ap = 22, speed = 1.8, wdps = 81.4 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 2056797, 989, 7, 8 } } },
	[29183] = { "Bindings of the Timewalker", 9, 401, 105, 70, 4, 1503, 0, 1, { armor = 78, int = 12, sp = 34, sta = 24 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 431396, 989, 7, 8 } } },
	[29184] = { "Timewarden's Leggings", 7, 404, 115, 70, 3, 3, 0, 1, { armor = 1019, def = 18, dodge = 11, sta = 57 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 308501, 989, 6, 8 } } },
	[29185] = { "Continuum Blade", 21, 207, 115, 70, 3, 399, 0, 1, { int = 11, shit = 8, sp = 121, speed = 1.8, sta = 30, wdps = 41.4 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 442344, 989, 6, 8 } } },
	[29204] = { "Felsteel Whisper Knives", 25, 216, 110, 70, 3, 13, 0, 0, { ap = 20, crit = 10, hit = 10, speed = 2.2, wdps = 61.1 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0 } } },
	[29238] = { "Lion's Heart Girdle", 6, 404, 110, 70, 4, 3, 0, 0, { agi = 22, armor = 782, def = 23, sta = 31, str = 26 }, { { "C", 10543, 0.25, "Reinforced Fel Iron Chest" }, { "C", 543, 0.25, "Reinforced Fel Iron Chest" } } },
	[29239] = { "Eaglecrest Warboots", 8, 404, 110, 70, 4, 3, 0, 0, { agi = 21, armor = 955, def = 24, sta = 33, str = 29 }, { { "D", 10542, 0.25, "Keli'dan the Breaker" } } },
	[29240] = { "Bands of Negation", 9, 401, 110, 70, 4, 1503, 0, 0, { armor = 81, int = 22, sp = 29, sta = 25 }, { { "D", 10557, 0.25, "Nexus-Prince Shaffar" } } },
	[29241] = { "Belt of Depravity", 6, 401, 110, 70, 4, 1503, 0, 0, { armor = 105, int = 27, shit = 17, sp = 34, sta = 31 }, { { "D", 10552, 0.25, "Harbinger Skyriss" } } },
	[29242] = { "Boots of Blasphemy", 8, 401, 110, 70, 4, 1503, 0, 0, { armor = 128, int = 29, sp = 36, sta = 36 }, { { "D", 10547, 0.25, "Quagmirran" } } },
	[29243] = { "Wave-Fury Vambraces", 9, 403, 110, 70, 4, 71, 0, 0, { armor = 340, int = 18, mp5 = 6, sp = 22, sta = 19 }, { { "D", 10545, 0.25, "Warlord Kalithresh" } } },
	[29244] = { "Wave-Song Girdle", 6, 403, 110, 70, 4, 71, 0, 0, { armor = 438, int = 25, scrit = 23, sp = 32, sta = 25 }, { { "D", 10558, 0.333, "Exarch Maladaar" } } },
	[29245] = { "Wave-Crest Striders", 8, 403, 110, 70, 4, 71, 0, 0, { armor = 535, int = 26, mp5 = 10, sp = 33, sta = 28 }, { { "D", 10542, 0.25, "Keli'dan the Breaker" } } },
	[29246] = { "Nightfall Wristguards", 9, 402, 110, 70, 4, 1103, 0, 0, { agi = 24, ap = 46, armor = 153, sta = 22 }, { { "D", 10560, 0.25, "Epoch Hunter" } } },
	[29247] = { "Girdle of the Deathdealer", 6, 402, 110, 70, 4, 1103, 0, 0, { agi = 28, ap = 56, armor = 196, hit = 20, sta = 28 }, { { "D", 10269, 0.25, "Aeonus" } } },
	[29248] = { "Shadowstep Striders", 8, 402, 110, 70, 4, 1103, 0, 0, { agi = 31, ap = 54, armor = 240, sta = 30 }, { { "D", 10552, 0.25, "Harbinger Skyriss" } } },
	[29249] = { "Bands of the Benevolent", 9, 401, 110, 70, 4, 1503, 0, 0, { armor = 81, int = 20, sp = 25, spi = 18, sta = 18 }, { { "D", 10556, 0.25, "Talon King Ikiss" } } },
	[29250] = { "Cord of Sanctification", 6, 401, 110, 70, 4, 1503, 0, 0, { armor = 105, int = 24, mp5 = 9, sp = 33, sta = 25 }, { { "D", 10560, 0.25, "Epoch Hunter" } } },
	[29251] = { "Boots of the Pious", 8, 401, 110, 70, 4, 1503, 0, 0, { armor = 128, int = 26, sp = 33, spi = 23, sta = 24 }, { { "D", 10554, 0.25, "Pathaleon the Calculator" } } },
	[29252] = { "Bracers of Dignity", 9, 404, 110, 70, 4, 3, 0, 0, { armor = 608, def = 21, int = 12, sp = 19, sta = 30 }, { { "D", 10552, 0.25, "Harbinger Skyriss" } } },
	[29253] = { "Girdle of Valorous Deeds", 6, 404, 110, 70, 4, 3, 0, 0, { armor = 782, block = 16, def = 24, int = 22, sp = 20, sta = 37 }, { { "D", 10269, 0.25, "Aeonus" } } },
	[29254] = { "Boots of the Righteous Path", 8, 404, 110, 70, 4, 3, 0, 0, { armor = 955, def = 23, int = 26, sp = 28, sta = 34 }, { { "D", 10540, 0.25, "Warchief Kargath Bladefist" } } },
	[29255] = { "Bands of Rarefied Magic", 9, 401, 110, 70, 4, 1503, 0, 0, { armor = 81, int = 21, sp = 25, spi = 16, sta = 22 }, { { "D", 10540, 0.25, "Warchief Kargath Bladefist" } } },
	[29257] = { "Sash of Arcane Visions", 6, 401, 110, 70, 4, 1503, 0, 0, { armor = 105, int = 23, scrit = 22, sp = 28, spi = 19, sta = 18 }, { { "D", 10558, 0.333, "Exarch Maladaar" } } },
	[29258] = { "Boots of Ethereal Manipulation", 8, 401, 110, 70, 4, 1503, 0, 0, { armor = 128, int = 27, sp = 33, spi = 21, sta = 27 }, { { "D", 10553, 0.25, "Warp Splinter" } } },
	[29259] = { "Bracers of the Hunt", 9, 403, 110, 70, 4, 71, 0, 0, { agi = 19, ap = 36, armor = 340, int = 17, mp5 = 5, sta = 16 }, { { "D", 10556, 0.25, "Talon King Ikiss" } } },
	[29261] = { "Girdle of Ferocity", 6, 403, 110, 70, 4, 71, 0, 0, { agi = 28, ap = 44, armor = 438, hit = 14, int = 22, sta = 21 }, { { "D", 10555, 0.25, "Murmur" } } },
	[29262] = { "Boots of the Endless Hunt", 8, 403, 110, 70, 4, 71, 0, 0, { agi = 26, ap = 48, armor = 535, int = 23, mp5 = 8, sta = 19 }, { { "D", 10553, 0.25, "Warp Splinter" } } },
	[29263] = { "Forestheart Bracers", 9, 402, 110, 70, 4, 1103, 0, 0, { agi = 18, armor = 237, int = 16, sta = 27, str = 18 }, { { "D", 10540, 0.25, "Warchief Kargath Bladefist" } } },
	[29264] = { "Tree-Mender's Belt", 6, 402, 110, 70, 4, 1103, 0, 0, { agi = 27, armor = 406, int = 21, sta = 22, str = 27 }, { { "C", 10543, 0.25, "Reinforced Fel Iron Chest" }, { "C", 543, 0.25, "Reinforced Fel Iron Chest" } } },
	[29265] = { "Barkchip Boots", 8, 402, 110, 70, 4, 1103, 0, 0, { agi = 24, armor = 352, int = 21, sta = 36, str = 24 }, { { "D", 10546, 0.25, "The Black Stalker" } } },
	[29266] = { "Azure-Shield of Coldarra", 14, 406, 110, 70, 4, 67, 0, 0, { armor = 4668, bv = 181, def = 22, sta = 31 }, { { "V", "G'eras", 0, 0, 0, 8, 33 } } },
	[29267] = { "Light-Bearer's Faith Shield", 14, 406, 110, 70, 4, 67, 0, 0, { armor = 4668, bv = 115, int = 22, sp = 29, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 8, 33 } } },
	[29268] = { "Mazthoril Honor Shield", 14, 406, 110, 70, 4, 67, 0, 0, { armor = 4668, bv = 115, int = 17, scrit = 21, sp = 23, sta = 16 }, { { "V", "G'eras", 0, 0, 0, 8, 33 } } },
	[29269] = { "Sapphiron's Wing Bone", 23, 400, 110, 70, 4, 1503, 0, 0, { frost = 51, shit = 12 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29270] = { "Flametongue Seal", 23, 400, 110, 70, 4, 1503, 0, 0, { fire = 49, scrit = 17 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29271] = { "Talisman of Kalecgos", 23, 400, 110, 70, 4, 1503, 0, 0, { arcane = 50, int = 14 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29272] = { "Orb of the Soul-Eater", 23, 400, 110, 70, 4, 1503, 0, 0, { shadow = 51, sta = 18 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29273] = { "Khadgar's Knapsack", 23, 400, 110, 70, 4, 1503, 0, 0, { sp = 49 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29274] = { "Tears of Heaven", 23, 400, 110, 70, 4, 1503, 0, 0, { mp5 = 8, sp = 40 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29275] = { "Searing Sunblade", 22, 215, 110, 70, 4, 1501, 0, 0, { agi = 24, speed = 1.3, sta = 22, wdps = 85.4 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[29276] = { "Violet Signet", 11, 400, 115, 0, 3, 1503, 0, 1, { armor = 294, def = 13, sta = 27 }, { { "Q", 10732, "Path of the Violet Protector", 532, 8, 0, 70, 70, { 10732, "Path of the Violet Protector", 1, 0, 1 }, { 10732, "Path of the Violet Protector", 1, 0, 1 }, 0, 0, 0, 0, 967, 5 } } },
	[29277] = { "Violet Signet", 11, 400, 110, 0, 4, 1503, 0, 1, { armor = 350, def = 16, sta = 33 }, { { "Q", 10736, "Down the Violet Path", 532, 8, 0, 70, 70, { 10732, "Path of the Violet Protector", 1, 0, 2 }, { 10732, "Path of the Violet Protector", 1, 0, 2 }, 0, 0, 0, 0, 967, 5 } } },
	[29278] = { "Violet Signet", 11, 400, 120, 0, 4, 1503, 0, 1, { armor = 371, def = 18, sta = 36 }, { { "Q", 10741, "Distinguished Service", 532, 8, 0, 70, 70, { 10732, "Path of the Violet Protector", 1, 0, 3 }, { 10732, "Path of the Violet Protector", 1, 0, 3 }, 0, 0, 0, 0, 967, 6 } } },
	[29279] = { "Violet Signet of the Great Protector", 11, 400, 130, 0, 4, 1503, 0, 1, { armor = 392, def = 19, sta = 37 }, { { "Q", 10728, "Eminence Among the Violet Eye", 532, 8, 0, 70, 70, { 10732, "Path of the Violet Protector", 1, 0, 4 }, { 10732, "Path of the Violet Protector", 1, 0, 4 }, 0, 0, 0, 0, 967, 7 } } },
	[29280] = { "Violet Signet", 11, 400, 115, 0, 3, 1503, 0, 1, { ap = 42, hit = 18, sta = 19 }, { { "Q", 10731, "Path of the Violet Assassin", 532, 8, 0, 70, 70, { 10731, "Path of the Violet Assassin", 1, 0, 1 }, { 10731, "Path of the Violet Assassin", 1, 0, 1 }, 0, 0, 0, 0, 967, 5 } } },
	[29281] = { "Violet Signet", 11, 400, 110, 0, 4, 1503, 0, 1, { ap = 50, hit = 22, sta = 24 }, { { "Q", 10735, "Down the Violet Path", 532, 8, 0, 70, 70, { 10731, "Path of the Violet Assassin", 1, 0, 2 }, { 10731, "Path of the Violet Assassin", 1, 0, 2 }, 0, 0, 0, 0, 967, 5 } } },
	[29282] = { "Violet Signet", 11, 400, 120, 0, 4, 1503, 0, 1, { ap = 52, hit = 24, sta = 27 }, { { "Q", 10740, "Distinguished Service", 532, 8, 0, 70, 70, { 10731, "Path of the Violet Assassin", 1, 0, 3 }, { 10731, "Path of the Violet Assassin", 1, 0, 3 }, 0, 0, 0, 0, 967, 6 } } },
	[29283] = { "Violet Signet of the Master Assassin", 11, 400, 130, 0, 4, 1503, 0, 1, { ap = 56, hit = 25, sta = 28 }, { { "Q", 10727, "Eminence Among the Violet Eye", 532, 8, 0, 70, 70, { 10731, "Path of the Violet Assassin", 1, 0, 4 }, { 10731, "Path of the Violet Assassin", 1, 0, 4 }, 0, 0, 0, 0, 967, 7 } } },
	[29284] = { "Violet Signet", 11, 400, 115, 0, 3, 1503, 0, 1, { int = 18, scrit = 12, sp = 22, sta = 18 }, { { "Q", 10729, "Path of the Violet Mage", 532, 8, 0, 70, 70, { 10729, "Path of the Violet Mage", 1, 0, 1 }, { 10729, "Path of the Violet Mage", 1, 0, 1 }, 0, 0, 0, 0, 967, 5 } } },
	[29285] = { "Violet Signet", 11, 400, 110, 0, 4, 1503, 0, 1, { int = 21, scrit = 15, sp = 26, sta = 19 }, { { "Q", 10733, "Down the Violet Path", 532, 8, 0, 70, 70, { 10729, "Path of the Violet Mage", 1, 0, 2 }, { 10729, "Path of the Violet Mage", 1, 0, 2 }, 0, 0, 0, 0, 967, 5 } } },
	[29286] = { "Violet Signet", 11, 400, 120, 0, 4, 1503, 0, 1, { int = 22, scrit = 17, sp = 28, sta = 22 }, { { "Q", 10738, "Distinguished Service", 532, 8, 0, 70, 70, { 10729, "Path of the Violet Mage", 1, 0, 3 }, { 10729, "Path of the Violet Mage", 1, 0, 3 }, 0, 0, 0, 0, 967, 6 } } },
	[29287] = { "Violet Signet of the Archmage", 11, 400, 130, 0, 4, 1503, 0, 1, { int = 23, scrit = 17, sp = 29, sta = 24 }, { { "Q", 10725, "Eminence Among the Violet Eye", 532, 8, 0, 70, 70, { 10729, "Path of the Violet Mage", 1, 0, 4 }, { 10729, "Path of the Violet Mage", 1, 0, 4 }, 0, 0, 0, 0, 967, 7 } } },
	[29289] = { "Violet Signet", 11, 400, 110, 0, 4, 1503, 0, 1, { int = 21, sp = 25, spi = 15, sta = 21 }, { { "Q", 10734, "Down the Violet Path", 532, 8, 0, 70, 70, { 10730, "Path of the Violet Restorer", 1, 0, 2 }, { 10730, "Path of the Violet Restorer", 1, 0, 2 }, 0, 0, 0, 0, 967, 5 } } },
	[29290] = { "Violet Signet of the Grand Restorer", 11, 400, 130, 0, 4, 1503, 0, 1, { int = 23, sp = 29, spi = 17, sta = 24 }, { { "Q", 10726, "Eminence Among the Violet Eye", 532, 8, 0, 70, 70, { 10730, "Path of the Violet Restorer", 1, 0, 4 }, { 10730, "Path of the Violet Restorer", 1, 0, 4 }, 0, 0, 0, 0, 967, 7 } } },
	[29291] = { "Violet Signet", 11, 400, 120, 0, 4, 1503, 0, 1, { int = 22, sp = 27, spi = 17, sta = 24 }, { { "Q", 10739, "Distinguished Service", 532, 8, 0, 70, 70, { 10730, "Path of the Violet Restorer", 1, 0, 3 }, { 10730, "Path of the Violet Restorer", 1, 0, 3 }, 0, 0, 0, 0, 967, 6 } } },
	[29294] = { "Band of Eternity", 11, 400, 128, 0, 4, 1503, 0, 1, { bv = 75, def = 25, sta = 37 }, { { "Q", 10460, "Defender's Pledge", 0, 10, 0, 70, 70, { 10460, "Defender's Pledge", 1, 0, 1 }, { 10460, "Defender's Pledge", 1, 0, 1 }, 0, 0, 0, 0, 990, 5 } } },
	[29295] = { "Band of Eternity", 11, 400, 136, 0, 4, 1503, 0, 1, { bv = 81, def = 28, sta = 40 }, { { "Q", 10467, "Defender's Vow", 0, 10, 0, 70, 70, { 10460, "Defender's Pledge", 1, 0, 2 }, { 10460, "Defender's Pledge", 1, 0, 2 }, 0, 0, 0, 0, 990, 5 } } },
	[29296] = { "Band of Eternity", 11, 400, 144, 0, 4, 1503, 0, 1, { bv = 87, def = 30, sta = 43 }, { { "Q", 10471, "Defender's Oath", 0, 10, 0, 70, 70, { 10460, "Defender's Pledge", 1, 0, 3 }, { 10460, "Defender's Pledge", 1, 0, 3 }, 0, 0, 0, 0, 990, 6 } } },
	[29297] = { "Band of the Eternal Defender", 11, 400, 152, 0, 4, 1503, 0, 1, { bv = 87, def = 30, sta = 43 }, { { "Q", 10475, "Defender's Covenant", 0, 10, 0, 70, 70, { 10460, "Defender's Pledge", 1, 0, 4 }, { 10460, "Defender's Pledge", 1, 0, 4 }, 0, 0, 0, 0, 990, 7 } } },
	[29298] = { "Band of Eternity", 11, 400, 128, 0, 4, 1503, 0, 1, { agi = 25, ap = 50, sta = 37 }, { { "Q", 10462, "Champion's Pledge", 0, 10, 0, 70, 70, { 10462, "Champion's Pledge", 1, 0, 1 }, { 10462, "Champion's Pledge", 1, 0, 1 }, 0, 0, 0, 0, 990, 5 } } },
	[29299] = { "Band of Eternity", 11, 400, 136, 0, 4, 1503, 0, 1, { agi = 27, ap = 56, sta = 40 }, { { "Q", 10466, "Champion's Vow", 0, 10, 0, 70, 70, { 10462, "Champion's Pledge", 1, 0, 2 }, { 10462, "Champion's Pledge", 1, 0, 2 }, 0, 0, 0, 0, 990, 5 } } },
	[29300] = { "Band of Eternity", 11, 400, 135, 0, 4, 1503, 0, 1, { agi = 29, ap = 60, sta = 43 }, { { "Q", 10470, "Champion's Oath", 0, 10, 0, 70, 70, { 10462, "Champion's Pledge", 1, 0, 3 }, { 10462, "Champion's Pledge", 1, 0, 3 }, 0, 0, 0, 0, 990, 6 } } },
	[29301] = { "Band of the Eternal Champion", 11, 400, 152, 0, 4, 1503, 0, 1, { agi = 29, ap = 60, sta = 43 }, { { "Q", 10474, "Champion's Covenant", 0, 10, 0, 70, 70, { 10462, "Champion's Pledge", 1, 0, 4 }, { 10462, "Champion's Pledge", 1, 0, 4 }, 0, 0, 0, 0, 990, 7 } } },
	[29302] = { "Band of Eternity", 11, 400, 128, 0, 4, 1503, 0, 1, { int = 22, scrit = 21, sp = 29, sta = 24 }, { { "Q", 10463, "Sage's Pledge", 0, 10, 0, 70, 70, { 10463, "Sage's Pledge", 1, 0, 1 }, { 10463, "Sage's Pledge", 1, 0, 1 }, 0, 0, 0, 0, 990, 5 } } },
	[29303] = { "Band of Eternity", 11, 400, 136, 0, 4, 1503, 0, 1, { int = 23, scrit = 22, sp = 32, sta = 25 }, { { "Q", 10464, "Sage's Vow", 0, 10, 0, 70, 70, { 10463, "Sage's Pledge", 1, 0, 2 }, { 10463, "Sage's Pledge", 1, 0, 2 }, 0, 0, 0, 0, 990, 5 } } },
	[29304] = { "Band of Eternity", 11, 400, 135, 0, 4, 1503, 0, 1, { int = 25, scrit = 24, sp = 34, sta = 28 }, { { "Q", 10468, "Sage's Oath", 0, 10, 0, 70, 70, { 10463, "Sage's Pledge", 1, 0, 3 }, { 10463, "Sage's Pledge", 1, 0, 3 }, 0, 0, 0, 0, 990, 6 } } },
	[29305] = { "Band of the Eternal Sage", 11, 400, 152, 0, 4, 1503, 0, 1, { int = 25, scrit = 24, sp = 34, sta = 28 }, { { "Q", 10472, "Sage's Covenant", 0, 10, 0, 70, 70, { 10463, "Sage's Pledge", 1, 0, 4 }, { 10463, "Sage's Pledge", 1, 0, 4 }, 0, 0, 0, 0, 990, 7 } } },
	[29306] = { "Band of Eternity", 11, 400, 136, 0, 4, 1503, 0, 1, { int = 23, mp5 = 11, sp = 32, sta = 25 }, { { "Q", 10465, "Restorer's Vow", 0, 10, 0, 70, 70, { 10461, "Restorer's Pledge", 1, 0, 2 }, { 10461, "Restorer's Pledge", 1, 0, 2 }, 0, 0, 0, 0, 990, 5 } } },
	[29307] = { "Band of Eternity", 11, 400, 128, 0, 4, 1503, 0, 1, { int = 22, mp5 = 10, sp = 29, sta = 24 }, { { "Q", 10461, "Restorer's Pledge", 0, 10, 0, 70, 70, { 10461, "Restorer's Pledge", 1, 0, 1 }, { 10461, "Restorer's Pledge", 1, 0, 1 }, 0, 0, 0, 0, 990, 5 } } },
	[29308] = { "Band of Eternity", 11, 400, 144, 0, 4, 1503, 0, 1, { int = 25, mp5 = 13, sp = 34, sta = 28 }, { { "Q", 10469, "Restorer's Oath", 0, 10, 0, 70, 70, { 10461, "Restorer's Pledge", 1, 0, 3 }, { 10461, "Restorer's Pledge", 1, 0, 3 }, 0, 0, 0, 0, 990, 6 } } },
	[29309] = { "Band of the Eternal Restorer", 11, 400, 152, 0, 4, 1503, 0, 1, { int = 25, mp5 = 13, sp = 34, sta = 28 }, { { "Q", 10473, "Restorer's Covenant", 0, 10, 0, 70, 70, { 10461, "Restorer's Pledge", 1, 0, 4 }, { 10461, "Restorer's Pledge", 1, 0, 4 }, 0, 0, 0, 0, 990, 7 } } },
	[29315] = { "Gloves of Penitence", 10, 401, 97, 0, 3, 1503, 0, 0, { armor = 83, int = 20, sp = 25, spi = 18, sta = 18 }, { { "Q", 10253, "Levixus the Soul Caller", 0, 8, 0, 67, 64, { 10227, "I See Dead Draenei", 1, 0, 6 }, { 10227, "I See Dead Draenei", 1, 0, 6 }, 0 } } },
	[29316] = { "Warchief's Mantle", 3, 404, 103, 0, 3, 3, 0, 0, { armor = 786, parry = 18, sta = 27, str = 23 }, { { "Q", 10285, "Return to Andormu", 0, 8, 0, 68, 66, { 10279, "To The Master's Lair", 1, 0, 6 }, { 10279, "To The Master's Lair", 1, 0, 6 }, 0 } } },
	[29317] = { "Tempest's Touch", 10, 401, 103, 0, 3, 1503, 0, 0, { armor = 88, int = 20, sp = 27, spen = 10, spi = 6, sta = 10 }, { { "Q", 10285, "Return to Andormu", 0, 8, 0, 68, 66, { 10279, "To The Master's Lair", 1, 0, 6 }, { 10279, "To The Master's Lair", 1, 0, 6 }, 0 } } },
	[29325] = { "Flesh Beast's Metal Greaves", 8, 404, 97, 0, 3, 3, 0, 0, { armor = 680, def = 18, dodge = 28, sta = 25 }, { { "Q", 10218, "Someone Else's Hard Work Pays Off", 557, 8, 0, 66, 64, { 10216, "Safety Is Job One", 1, 0, 2 }, { 10216, "Safety Is Job One", 1, 0, 2 }, 0 } } },
	[29326] = { "Consortium Mantle of Phasing", 3, 403, 97, 0, 3, 71, 0, 0, { ap = 46, armor = 416, crit = 21, mp5 = 11 }, { { "Q", 10218, "Someone Else's Hard Work Pays Off", 557, 8, 0, 66, 64, { 10216, "Safety Is Job One", 1, 0, 2 }, { 10216, "Safety Is Job One", 1, 0, 2 }, 0 } } },
	[29327] = { "Cryo-mitts", 10, 402, 97, 0, 3, 1103, 0, 0, { armor = 156, int = 22, sp = 30, spi = 16 }, { { "Q", 10218, "Someone Else's Hard Work Pays Off", 557, 8, 0, 66, 64, { 10216, "Safety Is Job One", 1, 0, 2 }, { 10216, "Safety Is Job One", 1, 0, 2 }, 0 } } },
	[29328] = { "Consortium Prince's Wrap", 6, 401, 97, 0, 3, 1503, 0, 0, { armor = 75, scrit = 22, sp = 30, spen = 20 }, { { "Q", 10218, "Someone Else's Hard Work Pays Off", 557, 8, 0, 66, 64, { 10216, "Safety Is Job One", 1, 0, 2 }, { 10216, "Safety Is Job One", 1, 0, 2 }, 0 } } },
	[29329] = { "Terokk's Quill", 17, 206, 115, 0, 3, 1031, 0, 0, { agi = 54, speed = 3.3, sta = 33, wdps = 93.3 }, { { "Q", 10098, "Terokk's Legacy", 0, 8, 0, 69, 65, { 10098, "Terokk's Legacy", 1, 0, 1 }, { 10098, "Terokk's Legacy", 1, 0, 1 }, 0 } } },
	[29330] = { "The Saga of Terokk", 23, 400, 115, 0, 3, 1503, 0, 0, { int = 23, sp = 28 }, { { "Q", 10098, "Terokk's Legacy", 0, 8, 0, 69, 65, { 10098, "Terokk's Legacy", 1, 0, 1 }, { 10098, "Terokk's Legacy", 1, 0, 1 }, 0 } } },
	[29333] = { "Torc of the Sethekk Prophet", 2, 400, 115, 0, 3, 1503, 0, 0, { int = 18, scrit = 21, sp = 19 }, { { "Q", 10097, "Brother Against Brother", 0, 8, 0, 69, 65, { 10097, "Brother Against Brother", 1, 0, 1 }, { 10097, "Brother Against Brother", 1, 0, 1 }, 0 } } },
	[29334] = { "Sethekk Oracle's Focus", 2, 400, 115, 0, 3, 1503, 0, 0, { int = 19, mp5 = 10, sp = 19 }, { { "Q", 10097, "Brother Against Brother", 0, 8, 0, 69, 65, { 10097, "Brother Against Brother", 1, 0, 1 }, { 10097, "Brother Against Brother", 1, 0, 1 }, 0 } } },
	[29335] = { "Talon Lord's Collar", 2, 400, 115, 0, 3, 1503, 0, 0, { ap = 38, hit = 21, sta = 19 }, { { "Q", 10097, "Brother Against Brother", 0, 8, 0, 69, 65, { 10097, "Brother Against Brother", 1, 0, 1 }, { 10097, "Brother Against Brother", 1, 0, 1 }, 0 } } },
	[29336] = { "Mark of the Ravenguard", 2, 400, 115, 0, 3, 1503, 0, 0, { def = 17, sta = 40 }, { { "Q", 10097, "Brother Against Brother", 0, 8, 0, 69, 65, { 10097, "Brother Against Brother", 1, 0, 1 }, { 10097, "Brother Against Brother", 1, 0, 1 }, 0 } } },
	[29337] = { "The Exarch's Protector", 5, 404, 100, 0, 3, 3, 0, 0, { armor = 1018, crit = 18, def = 23, str = 30 }, { { "Q", 10164, "Everything Will Be Alright", 558, 8, 0, 67, 64, { 10164, "Everything Will Be Alright", 1, 0, 1 }, { 10164, "Everything Will Be Alright", 1, 0, 1 }, 0 } } },
	[29339] = { "Auchenai Tracker's Hauberk", 5, 403, 100, 0, 3, 71, 0, 0, { ap = 60, armor = 570, int = 29, mp5 = 6 }, { { "Q", 10164, "Everything Will Be Alright", 558, 8, 0, 67, 64, { 10164, "Everything Will Be Alright", 1, 0, 1 }, { 10164, "Everything Will Be Alright", 1, 0, 1 }, 0 } } },
	[29340] = { "Auchenai Monk's Tunic", 5, 402, 100, 0, 3, 1103, 0, 0, { agi = 24, ap = 18, armor = 255, dodge = 24, hit = 19 }, { { "Q", 10164, "Everything Will Be Alright", 558, 8, 0, 67, 64, { 10164, "Everything Will Be Alright", 1, 0, 1 }, { 10164, "Everything Will Be Alright", 1, 0, 1 }, 0 } } },
	[29341] = { "Auchenai Anchorite's Robe", 20, 401, 100, 0, 3, 1503, 0, 0, { armor = 136, int = 24, shit = 23, sp = 28 }, { { "Q", 10164, "Everything Will Be Alright", 558, 8, 0, 67, 64, { 10164, "Everything Will Be Alright", 1, 0, 1 }, { 10164, "Everything Will Be Alright", 1, 0, 1 }, 0 } } },
	[29342] = { "Consortium Plated Legguards", 7, 404, 97, 0, 3, 3, 0, 0, { armor = 866, int = 23, mp5 = 11, sp = 27 }, { { "Q", 10165, "Undercutting the Competition", 557, 8, 0, 66, 64, { 10165, "Undercutting the Competition", 1, 0, 1 }, { 10165, "Undercutting the Competition", 1, 0, 1 }, 0 } } },
	[29343] = { "Haramad's Leggings of the Third Coin", 7, 402, 97, 0, 3, 1103, 0, 0, { armor = 219, int = 29, scrit = 16, sp = 27 }, { { "Q", 10165, "Undercutting the Competition", 557, 8, 0, 66, 64, { 10165, "Undercutting the Competition", 1, 0, 1 }, { 10165, "Undercutting the Competition", 1, 0, 1 }, 0 } } },
	[29344] = { "Haramad's Linked Chain Pantaloons", 7, 403, 97, 0, 3, 71, 0, 0, { armor = 485, mp5 = 15, scrit = 10, sp = 34 }, { { "Q", 10165, "Undercutting the Competition", 557, 8, 0, 66, 64, { 10165, "Undercutting the Competition", 1, 0, 1 }, { 10165, "Undercutting the Competition", 1, 0, 1 }, 0 } } },
	[29345] = { "Haramad's Leg Wraps", 7, 401, 97, 0, 3, 1503, 0, 0, { armor = 116, mp5 = 14, sp = 13, spi = 29 }, { { "Q", 10165, "Undercutting the Competition", 557, 8, 0, 66, 64, { 10165, "Undercutting the Competition", 1, 0, 1 }, { 10165, "Undercutting the Competition", 1, 0, 1 }, 0 } } },
	[29346] = { "Feltooth Eviscerator", 13, 215, 110, 70, 4, 1501, 0, 1, { ap = 34, crit = 22, speed = 1.4, wdps = 85.4 }, { { "C", 10543, 0.25, "Reinforced Fel Iron Chest" }, { "C", 543, 0.25, "Reinforced Fel Iron Chest" } } },
	[29347] = { "Talisman of the Breaker", 2, 400, 110, 70, 4, 1503, 0, 1, { int = 17, sp = 23, sta = 18 }, { { "D", 10542, 0.25, "Keli'dan the Breaker" } } },
	[29348] = { "The Bladefist", 21, 213, 105, 70, 4, 1101, 0, 1, { speed = 2.6, wdps = 83.7 }, { { "D", 10540, 0.25, "Warchief Kargath Bladefist" } } },
	[29349] = { "Adamantine Chain of the Unbroken", 2, 400, 110, 70, 4, 1503, 0, 1, { ap = 34, crit = 30, sta = 19 }, { { "D", 10547, 0.25, "Quagmirran" } } },
	[29350] = { "The Black Stalk", 26, 219, 110, 70, 4, 400, 0, 0, { scrit = 11, sp = 20, speed = 1.5, sta = 10, wdps = 157.3 }, { { "D", 10546, 0.25, "The Black Stalker" } } },
	[29351] = { "Wrathtide Longbow", 15, 202, 105, 70, 4, 13, 0, 0, { agi = 14, ap = 28, speed = 3, wdps = 75.5 }, { { "D", 10545, 0.25, "Warlord Kalithresh" } } },
	[29352] = { "Cobalt Band of Tyrigosa", 11, 400, 110, 70, 4, 1503, 0, 1, { int = 17, sp = 35, sta = 19 }, { { "D", 10557, 0.25, "Nexus-Prince Shaffar" } } },
	[29353] = { "Shockwave Truncheon", 21, 204, 105, 70, 4, 1115, 0, 1, { mp5 = 8, scrit = 16, sp = 168, speed = 1.9, sta = 24, wdps = 41.7 }, { { "D", 10555, 0.25, "Murmur" } } },
	[29354] = { "Light-Touched Stole of Altruism", 16, 401, 110, 70, 4, 1503, 0, 0, { armor = 93, int = 21, sp = 29, sta = 22 }, { { "D", 10558, 0.333, "Exarch Maladaar" } } },
	[29355] = { "Terokk's Shadowstaff", 17, 210, 105, 70, 4, 1493, 0, 0, { int = 42, scrit = 37, sp = 168, speed = 3.2, sta = 40, wdps = 66.6 }, { { "D", 10556, 0.25, "Talon King Ikiss" } } },
	[29356] = { "Quantum Blade", 17, 208, 105, 70, 4, 7, 0, 0, { ap = 102, crit = 30, speed = 3.5, sta = 31, wdps = 108.6 }, { { "D", 10269, 0.25, "Aeonus" } } },
	[29357] = { "Master Thief's Gloves", 10, 402, 110, 70, 4, 1103, 0, 0, { agi = 23, ap = 58, armor = 218, sta = 25 }, { { "D", 10555, 0.25, "Murmur" } } },
	[29359] = { "Feral Staff of Lashing", 17, 210, 105, 70, 4, 1493, 0, 1, { agi = 35, armor = 300, fap = 754, speed = 3, sta = 34, str = 36, wdps = 71 }, { { "D", 10553, 0.25, "Warp Splinter" } } },
	[29360] = { "Vileblade of the Betrayer", 13, 215, 105, 70, 4, 1501, 0, 1, { ap = 60, speed = 1.8, wdps = 83.6 }, { { "D", 10552, 0.25, "Harbinger Skyriss" } } },
	[29362] = { "The Sun Eater", 13, 207, 105, 70, 4, 399, 0, 1, { def = 13, dodge = 19, speed = 1.6, sta = 22, wdps = 83.4 }, { { "D", 10554, 0.25, "Pathaleon the Calculator" } } },
	[29367] = { "Ring of Cryptic Dreams", 11, 400, 110, 70, 4, 1503, 0, 1, { int = 17, scrit = 20, sp = 23, sta = 16 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29368] = { "Manasurge Pendant", 2, 400, 110, 70, 4, 1503, 0, 1, { int = 22, sp = 28, sta = 24 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29369] = { "Shawl of Shifting Probabilities", 16, 401, 110, 70, 4, 1503, 0, 0, { armor = 93, int = 16, scrit = 22, sp = 21, sta = 18 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29370] = { "Icon of the Silver Crescent", 12, 400, 110, 70, 4, 1503, 0, 1, { sp = 43 }, { { "V", "G'eras", 0, 0, 0, 8, 41 } } },
	[29373] = { "Band of Halos", 11, 400, 110, 70, 4, 1503, 0, 1, { int = 21, mp5 = 8, sp = 25, sta = 22 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29374] = { "Necklace of Eternal Hope", 2, 400, 110, 70, 4, 1503, 0, 1, { int = 21, mp5 = 5, sp = 26, sta = 22 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29375] = { "Bishop's Cloak", 16, 401, 110, 70, 4, 1503, 0, 0, { armor = 93, int = 17, mp5 = 10, sp = 25, sta = 16 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29376] = { "Essence of the Martyr", 12, 400, 110, 70, 4, 1503, 0, 1, { sp = 44 }, { { "V", "G'eras", 0, 0, 0, 8, 41 } } },
	[29378] = { "Starheart Baton", 26, 219, 108, 66, 2, 400, 0, 0, { arcane = 23, speed = 1.9, wdps = 102.4 }, { { "V", "Dealer Jadyan <Exotic Weapons>", 267925, 0, 0, 8 } } },
	[29379] = { "Ring of Arathi Warlords", 11, 400, 110, 70, 4, 1503, 0, 1, { ap = 46, crit = 23, sta = 24 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29381] = { "Choker of Vile Intent", 2, 400, 110, 70, 4, 1503, 0, 0, { agi = 20, ap = 42, hit = 18, sta = 18 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29382] = { "Blood Knight War Cloak", 16, 401, 110, 70, 4, 1503, 0, 0, { agi = 23, ap = 48, armor = 93, sta = 22 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29383] = { "Bloodlust Brooch", 12, 400, 110, 70, 4, 1503, 0, 1, { ap = 72 }, { { "V", "G'eras", 0, 0, 0, 8, 41 } } },
	[29384] = { "Ring of Unyielding Force", 11, 400, 110, 70, 4, 1503, 0, 1, { armor = 294, def = 22, sta = 31 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29385] = { "Farstrider Defender's Cloak", 16, 401, 110, 70, 4, 1503, 0, 0, { armor = 267, bv = 75, sta = 30 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29386] = { "Necklace of the Juggernaut", 2, 400, 110, 70, 4, 1503, 0, 0, { agi = 19, def = 22, sta = 33 }, { { "V", "G'eras", 0, 0, 0, 8, 25 } } },
	[29387] = { "Gnomeregan Auto-Blocker 600", 12, 400, 110, 70, 4, 1503, 0, 1, { bv = 117 }, { { "V", "G'eras", 0, 0, 0, 8, 41 } } },
	[29458] = { "Aegis of the Vindicator", 14, 406, 125, 70, 4, 67, 0, 0, { armor = 5279, bv = 137, int = 21, mp5 = 14, sp = 28 }, { { "D", 544, 0.167, "Magtheridon" } } },
	[29463] = { "Amber Bands of the Aggressor", 9, 404, 110, 70, 4, 3, 0, 0, { agi = 18, armor = 608, def = 15, sta = 25, str = 22 }, { { "D", 10545, 0.25, "Warlord Kalithresh" } } },
	[29502] = { "Cobrascale Hood", 1, 402, 105, 70, 4, 1103, 0, 0, { agi = 37, ap = 74, armor = 271, hit = 18, sta = 42 }, { { "X", "Crafted: Leatherworking", 165, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[29503] = { "Cobrascale Gloves", 10, 402, 105, 70, 4, 1103, 0, 0, { ap = 50, armor = 208, crit = 25, hit = 20, sta = 33 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[29506] = { "Gloves of the Living Touch", 10, 402, 105, 70, 4, 1103, 0, 0, { armor = 208, int = 18, sp = 41, spi = 22, sta = 16 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[29507] = { "Windslayer Wraps", 10, 402, 105, 70, 4, 1103, 0, 0, { agi = 18, armor = 208, hit = 17, sta = 25, str = 36 }, { { "X", "Crafted: Leatherworking", 165, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[29509] = { "Windstrike Gloves", 10, 403, 105, 70, 4, 71, 0, 0, { agi = 18, armor = 465, hit = 17, sta = 25, str = 36 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[29511] = { "Netherdrake Gloves", 10, 403, 105, 70, 4, 71, 0, 0, { agi = 26, ap = 50, armor = 465, int = 23, sta = 24 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[29514] = { "Thick Netherscale Breastplate", 5, 403, 105, 70, 4, 71, 0, 0, { agi = 36, ap = 76, armor = 744, int = 25, sta = 36 }, { { "X", "Crafted: Leatherworking", 165, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[29520] = { "Netherstrike Belt", 6, 403, 115, 70, 4, 71, 0, 0, { armor = 457, int = 17, mp5 = 11, scrit = 16, sp = 30, sta = 10 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29521] = { "Netherstrike Bracers", 9, 403, 115, 70, 4, 71, 0, 0, { armor = 355, int = 13, mp5 = 8, scrit = 17, sp = 20, sta = 13 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29522] = { "Windhawk Hauberk", 5, 402, 120, 70, 4, 1103, 0, 0, { armor = 379, int = 29, scrit = 19, sp = 54, spi = 29, sta = 28 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29523] = { "Windhawk Bracers", 9, 402, 115, 70, 4, 1103, 0, 0, { armor = 159, int = 17, scrit = 16, sp = 32, spi = 7, sta = 22 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29524] = { "Windhawk Belt", 6, 402, 115, 70, 4, 1103, 0, 0, { armor = 205, int = 19, scrit = 12, sp = 45, spi = 20, sta = 17 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29525] = { "Primalstrike Vest", 5, 402, 120, 70, 4, 1103, 0, 0, { agi = 38, ap = 108, armor = 379, hit = 12, sta = 39 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29526] = { "Primalstrike Belt", 6, 402, 115, 70, 4, 1103, 0, 0, { agi = 20, ap = 84, armor = 205, sta = 32 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29527] = { "Primalstrike Bracers", 9, 402, 115, 70, 4, 1103, 0, 0, { agi = 15, ap = 64, armor = 159, sta = 21 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0, 1 } } },
	[29772] = { "Kirin'Var Scout's Belt", 6, 402, 111, 0, 2, 1103, 0, 0, { agi = 20, armor = 144, hit = 12, sta = 19, str = 20 }, { { "Q", 10188, "The Sigil of Krasus", 0, 8, 0, 69, 67, { 10173, "The Archmage's Staff", 1, 0, 4 }, { 10173, "The Archmage's Staff", 1, 0, 4 }, 0 } } },
	[29776] = { "Core of Ar'kelos", 12, 400, 108, 0, 2, 1503, 0, 1, { ap = 52 }, { { "Q", 10176, "Ar'kelos the Guardian", 0, 8, 0, 68, 67, { 10173, "The Archmage's Staff", 1, 0, 8 }, { 10173, "The Archmage's Staff", 1, 0, 8 }, 0 } } },
	[29777] = { "Cloak of the Valiant Defender", 16, 401, 108, 0, 2, 1503, 0, 0, { armor = 262, def = 15, sta = 21 }, { { "Q", 10176, "Ar'kelos the Guardian", 0, 8, 0, 68, 67, { 10173, "The Archmage's Staff", 1, 0, 8 }, { 10173, "The Archmage's Staff", 1, 0, 8 }, 0 } } },
	[29779] = { "Rejuvenating Scepter", 26, 219, 108, 0, 2, 400, 0, 0, { mp5 = 3, sp = 16, speed = 1.4, wdps = 102.1 }, { { "Q", 10176, "Ar'kelos the Guardian", 0, 8, 0, 68, 67, { 10173, "The Archmage's Staff", 1, 0, 8 }, { 10173, "The Archmage's Staff", 1, 0, 8 }, 0 } } },
	[29780] = { "Kirin Tor Apprentice's Robes", 20, 401, 109, 0, 3, 1503, 0, 0, { armor = 148, int = 26, shit = 14, sp = 40, spi = 17, sta = 19 }, { { "Q", 10320, "Destroy Naberius!", 0, 8, 0, 69, 67, { 10173, "The Archmage's Staff", 1, 0, 9 }, { 10173, "The Archmage's Staff", 1, 0, 9 }, 0 } } },
	[29783] = { "Legguards of the Resolute Defender", 7, 404, 106, 0, 3, 3, 0, 0, { agi = 23, armor = 942, def = 31, parry = 20, sta = 42 }, { { "Q", 10320, "Destroy Naberius!", 0, 8, 0, 69, 67, { 10173, "The Archmage's Staff", 1, 0, 9 }, { 10173, "The Archmage's Staff", 1, 0, 9 }, 0 } } },
	[29792] = { "Dawnstrike's Cloak", 16, 401, 111, 0, 2, 1503, 0, 0, { agi = 12, ap = 42, armor = 69, hit = 9 }, { { "Q", 10223, "Down With Daellis", 0, 8, 0, 69, 67, { 10222, "The Sunfury Garrison", 1, 0, 2 }, { 10222, "The Sunfury Garrison", 1, 0, 2 }, 0 } } },
	[29794] = { "Strength of the Violet Tower", 2, 400, 111, 0, 2, 1503, 0, 0, { def = 21, sta = 18, str = 9 }, { { "Q", 10223, "Down With Daellis", 0, 8, 0, 69, 67, { 10222, "The Sunfury Garrison", 1, 0, 2 }, { 10222, "The Sunfury Garrison", 1, 0, 2 }, 0 } } },
	[29808] = { "Shimmering Azure Boots", 8, 401, 111, 0, 2, 1503, 0, 0, { armor = 94, int = 19, mp5 = 6, shit = 16, sp = 23 }, { { "Q", 10274, "Securing the Celestial Ridge", 0, 8, 0, 70, 68, { 10270, "A Not-So-Modest Proposal", 1, 0, 6 }, { 10270, "A Not-So-Modest Proposal", 1, 0, 6 }, 0 } } },
	[29810] = { "Dragon Crested Epaulets", 3, 402, 111, 0, 2, 1103, 0, 0, { agi = 13, ap = 68, armor = 193 }, { { "Q", 10274, "Securing the Celestial Ridge", 0, 8, 0, 70, 68, { 10270, "A Not-So-Modest Proposal", 1, 0, 6 }, { 10270, "A Not-So-Modest Proposal", 1, 0, 6 }, 0 } } },
	[29813] = { "Cloak of Woven Energy", 16, 401, 106, 0, 3, 1503, 0, 0, { armor = 72, int = 13, scrit = 6, sp = 29, spi = 3, sta = 6 }, { { "Q", 10293, "Hitting the Motherlode", 0, 8, 0, 69, 68, { 10290, "In Search of Farahlite", 1, 0, 2 }, { 10290, "In Search of Farahlite", 1, 0, 2 }, 0 } } },
	[29814] = { "Celestial Jewel Ring", 11, 400, 106, 0, 3, 1503, 0, 1, { int = 13, mp5 = 5, sp = 29 }, { { "Q", 10293, "Hitting the Motherlode", 0, 8, 0, 69, 68, { 10290, "In Search of Farahlite", 1, 0, 2 }, { 10290, "In Search of Farahlite", 1, 0, 2 }, 0 } } },
	[29815] = { "Chain of Glowing Tendrils", 2, 400, 106, 0, 3, 1503, 0, 0, { agi = 17, sta = 25, str = 18 }, { { "Q", 10293, "Hitting the Motherlode", 0, 8, 0, 69, 68, { 10290, "In Search of Farahlite", 1, 0, 2 }, { 10290, "In Search of Farahlite", 1, 0, 2 }, 0 } } },
	[29917] = { "Landslide Buckler", 14, 406, 81, 0, 2, 67, 0, 0, { armor = 2428, bv = 49, int = 11, mp5 = 4, sp = 13, sta = 12 }, { { "Q", 10450, "Bonechewer Blood", 0, 8, 690, 60, 58, { 10450, "Bonechewer Blood", 1, 0, 1 }, { 10450, "Bonechewer Blood", 1, 0, 1 }, 0 }, { "Q", 10482, "Fel Orc Scavengers", 0, 8, 1101, 58, 58, { 10160, "Know your Enemy", 1, 0, 2 }, { 10482, "Fel Orc Scavengers", 1, 0, 1 }, 0 } } },
	[29918] = { "Mindstorm Wristbands", 9, 401, 128, 70, 4, 1503, 0, 0, { armor = 94, int = 13, scrit = 23, sp = 36, sta = 13 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29920] = { "Phoenix-Ring of Rebirth", 11, 400, 128, 70, 4, 1503, 0, 1, { int = 24, mp5 = 13, sp = 29 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29921] = { "Fire Crest Breastplate", 5, 403, 128, 70, 4, 71, 0, 0, { armor = 900, int = 34, mp5 = 13, scrit = 34, sp = 43, sta = 36 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29922] = { "Band of Al'ar", 11, 400, 128, 70, 4, 1503, 0, 1, { int = 23, sp = 37, sta = 24 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29923] = { "Talisman of the Sun King", 23, 400, 128, 70, 4, 1503, 0, 0, { int = 24, mp5 = 8, sp = 32, sta = 27 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29924] = { "Netherbane", 13, 200, 134, 70, 4, 71, 0, 0, { agi = 25, ap = 40, speed = 2.6, sta = 21, wdps = 96.5 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29925] = { "Phoenix-Wing Cloak", 16, 401, 128, 70, 4, 1503, 0, 0, { armor = 108, def = 22, dodge = 27, sta = 37 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29947] = { "Gloves of the Searing Grip", 10, 402, 128, 70, 4, 1103, 0, 0, { agi = 33, ap = 66, armor = 252, exp = 18, sta = 37 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29948] = { "Claw of the Phoenix", 22, 213, 134, 70, 4, 1101, 0, 0, { agi = 21, ap = 40, speed = 1.5, sta = 30, wdps = 96.7 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29949] = { "Arcanite Steam-Pistol", 26, 203, 134, 70, 4, 13, 0, 0, { agi = 20, hit = 19, speed = 2.9, wdps = 87.2 }, { { "D", 550, 0.231, "Al'ar" } } },
	[29950] = { "Greaves of the Bloodwarder", 7, 404, 128, 70, 4, 3, 0, 0, { armor = 1406, crit = 31, sta = 46, str = 49 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29951] = { "Star-Strider Boots", 8, 403, 128, 70, 4, 71, 0, 0, { agi = 33, ap = 66, armor = 619, int = 18, mp5 = 5, sta = 13 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29962] = { "Heartrazor", 13, 215, 134, 70, 4, 1501, 0, 1, { agi = 20, speed = 1.8, sta = 30, wdps = 96.4 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29965] = { "Girdle of the Righteous Path", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, int = 33, scrit = 27, sp = 41, sta = 27 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29966] = { "Vambraces of Ending", 9, 402, 128, 70, 4, 1103, 0, 0, { agi = 24, ap = 52, armor = 177, sta = 24 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29968] = { "Nether Leggings", 7, 403, 108, 0, 2, 71, 0, 0, { agi = 28, ap = 58, armor = 488, hit = 17 }, { { "Q", 10221, "Dr. Boom!", 0, 8, 0, 68, 67, { 10260, "Netherologist Coppernickels", 0, 0, 5 }, { 10260, "Netherologist Coppernickels", 0, 0, 5 }, 0 } } },
	[29972] = { "Trousers of the Astromancer", 7, 401, 128, 70, 4, 1503, 0, 0, { armor = 188, int = 36, sp = 54, spi = 22, sta = 33 }, { { "D", 550, 0.2, "High Astromancer Solarian" } } },
	[29973] = { "Primalstorm Breastplate", 5, 402, 100, 65, 3, 1103, 0, 0, { agi = 30, ap = 60, armor = 255, hit = 17, sta = 27 }, { { "X", "Crafted: Leatherworking", 165, 330, 8, "from a trainer", 0, 1 } } },
	[29974] = { "Living Crystal Breastplate", 5, 402, 100, 65, 3, 1103, 0, 0, { armor = 255, int = 23, sp = 58, spi = 17, sta = 25 }, { { "X", "Crafted: Leatherworking", 165, 330, 8, "from a trainer", 0, 1 } } },
	[29976] = { "Worldstorm Gauntlets", 10, 403, 128, 70, 4, 71, 0, 0, { armor = 562, int = 22, mp5 = 11, scrit = 15, sp = 39, sta = 21 }, { { "D", 550, 0.2, "High Astromancer Solarian" } } },
	[29977] = { "Star-Soul Breeches", 7, 401, 128, 70, 4, 1503, 0, 0, { armor = 188, int = 27, sp = 54, spi = 52, sta = 27 }, { { "D", 550, 0.2, "High Astromancer Solarian" } } },
	[29981] = { "Ethereum Life-Staff", 17, 210, 134, 70, 4, 1493, 0, 0, { int = 44, sp = 221, speed = 3.2, spi = 62, sta = 52, wdps = 70.3 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[29982] = { "Wand of the Forgotten Star", 26, 219, 134, 70, 4, 400, 0, 0, { scrit = 14, shit = 11, sp = 23, speed = 1.5, wdps = 177.3 }, { { "D", 550, 0.2, "High Astromancer Solarian" } } },
	[29983] = { "Fel-Steel Warhelm", 1, 404, 128, 70, 4, 3, 0, 0, { armor = 1306, crit = 44, hit = 30, sta = 46, str = 46 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[29984] = { "Girdle of Zaetar", 6, 402, 128, 70, 4, 1103, 0, 0, { armor = 227, int = 23, sp = 39, spi = 24, sta = 22 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[29985] = { "Void Reaver Greaves", 7, 403, 128, 70, 4, 71, 0, 0, { agi = 37, ap = 88, armor = 787, int = 24, sta = 33 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[29986] = { "Cowl of the Grand Engineer", 1, 401, 128, 70, 4, 1503, 0, 0, { armor = 175, int = 27, scrit = 35, shit = 16, sp = 53, sta = 22 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[29987] = { "Gauntlets of the Sun King", 10, 401, 138, 70, 4, 1503, 0, 0, { armor = 145, int = 29, scrit = 28, sp = 42, spi = 20, sta = 28 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29988] = { "The Nexus Key", 17, 210, 141, 70, 4, 1493, 0, 0, { int = 52, scrit = 51, sp = 236, speed = 3.2, sta = 76, wdps = 71.5 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29989] = { "Sunshower Light Cloak", 16, 401, 138, 70, 4, 1503, 0, 0, { armor = 116, int = 24, sp = 41, spi = 20, sta = 18 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29990] = { "Crown of the Sun", 1, 401, 138, 70, 4, 1503, 0, 0, { armor = 188, int = 38, sp = 57, spi = 49, sta = 39 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29991] = { "Sunhawk Leggings", 7, 403, 138, 70, 4, 71, 0, 0, { armor = 847, int = 31, mp5 = 16, sp = 57, sta = 39 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29992] = { "Royal Cloak of the Sunstriders", 16, 401, 138, 70, 4, 1503, 0, 0, { armor = 116, int = 22, sp = 44, sta = 27 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29993] = { "Twinblade of the Phoenix", 17, 208, 141, 70, 4, 7, 0, 0, { ap = 110, crit = 37, speed = 3.6, sta = 53, wdps = 130.4 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29994] = { "Thalassian Wildercloak", 16, 401, 138, 70, 4, 1503, 0, 0, { agi = 28, ap = 68, armor = 116, sta = 28 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29995] = { "Leggings of Murderous Intent", 7, 402, 138, 70, 4, 1103, 0, 0, { agi = 45, ap = 92, armor = 380, crit = 37, sta = 31 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29996] = { "Rod of the Sun King", 13, 204, 141, 70, 4, 1115, 0, 1, { ap = 52, speed = 2.7, wdps = 100.2 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29997] = { "Band of the Ranger-General", 11, 400, 138, 70, 4, 1503, 0, 1, { ap = 56, crit = 28, hit = 18, sta = 27 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29998] = { "Royal Gauntlets of Silvermoon", 10, 404, 138, 70, 4, 3, 0, 0, { armor = 1080, def = 24, dodge = 32, sta = 57 }, { { "D", 550, 0.167, "Kael'thas Sunstrider" } } },
	[29999] = { "After Hours Pauldrons", 3, 402, 108, 0, 2, 1103, 0, 0, { agi = 16, armor = 188, hit = 7, sta = 12, str = 28 }, { { "Q", 10199, "That Little Extra Kick", 0, 8, 0, 68, 67, { 10342, "Securing the Shaleskin Shale", 1, 0, 2 }, { 10342, "Securing the Shaleskin Shale", 1, 0, 2 }, 0 } } },
	[30003] = { "Gloves of the Nether-Stalker", 10, 402, 114, 0, 2, 1103, 0, 0, { agi = 16, ap = 60, armor = 165, hit = 8, sta = 12 }, { { "Q", 10318, "Dealing with the Overmaster", 0, 8, 0, 70, 68, { 10317, "Dealing with the Foreman", 1, 0, 2 }, { 10317, "Dealing with the Foreman", 1, 0, 2 }, 0 } } },
	[30006] = { "Wind Trader's Band", 11, 400, 114, 0, 2, 1503, 0, 0, { agi = 6, def = 12, hit = 6, sta = 34 }, { { "Q", 10318, "Dealing with the Overmaster", 0, 8, 0, 70, 68, { 10317, "Dealing with the Foreman", 1, 0, 2 }, { 10317, "Dealing with the Foreman", 1, 0, 2 }, 0 } } },
	[30007] = { "The Darkener's Grasp", 2, 400, 138, 0, 4, 1503, 0, 0, { block = 14, def = 27, dodge = 23, sta = 40 }, { { "Q", 11007, "Kael'thas and the Verdant Sphere", 550, 9, 0, 70, 70, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, 0 } } },
	[30008] = { "Pendant of the Lost Ages", 2, 400, 128, 70, 4, 1503, 0, 0, { int = 17, sp = 36, sta = 27 }, { { "D", 548, 0.2, "Morogrim Tidewalker" } } },
	[30009] = { "The Burning Crusader", 17, 201, 109, 0, 3, 71, 0, 0, { agi = 27, exp = 17, hit = 26, speed = 3.6, sta = 27, str = 27, wdps = 87.4 }, { { "Q", 10408, "Nexus-King Salhadaar", 0, 8, 0, 70, 70, { 10339, "The Ethereum", 1, 0, 6 }, { 10339, "The Ethereum", 1, 0, 6 }, 0 } } },
	[30010] = { "Fleshling Simulation Staff", 17, 210, 109, 0, 3, 1493, 0, 0, { agi = 27, exp = 17, fap = 457, hit = 26, speed = 2.4, sta = 27, str = 27, wdps = 61.5 }, { { "Q", 10408, "Nexus-King Salhadaar", 0, 8, 0, 70, 70, { 10339, "The Ethereum", 1, 0, 6 }, { 10339, "The Ethereum", 1, 0, 6 }, 0 } } },
	[30011] = { "Ameer's Impulse Taser", 17, 210, 109, 0, 3, 1493, 0, 0, { int = 27, scrit = 27, shit = 17, sp = 103, speed = 2.4, spi = 26, sta = 27, wdps = 61.5 }, { { "Q", 10408, "Nexus-King Salhadaar", 0, 8, 0, 70, 70, { 10339, "The Ethereum", 1, 0, 6 }, { 10339, "The Ethereum", 1, 0, 6 }, 0 } } },
	[30012] = { "Ameer's Judgement", 17, 210, 109, 0, 3, 1493, 0, 0, { int = 40, scrit = 17, sp = 103, speed = 2.4, spi = 27, sta = 27, wdps = 61.5 }, { { "Q", 10408, "Nexus-King Salhadaar", 0, 8, 0, 70, 70, { 10339, "The Ethereum", 1, 0, 6 }, { 10339, "The Ethereum", 1, 0, 6 }, 0 } } },
	[30013] = { "Twin-Bladed Ripper", 13, 215, 109, 0, 3, 1501, 0, 1, { agi = 12, ap = 24, exp = 7, hit = 11, speed = 1.8, sta = 12, wdps = 66.9 }, { { "Q", 10408, "Nexus-King Salhadaar", 0, 8, 0, 70, 70, { 10339, "The Ethereum", 1, 0, 6 }, { 10339, "The Ethereum", 1, 0, 6 }, 0 } } },
	[30014] = { "X-52 Pilot's Leggings", 7, 402, 106, 0, 3, 1103, 0, 0, { agi = 31, ap = 62, armor = 236, sta = 46 }, { { "Q", 10249, "Back to the Chief!", 0, 8, 0, 69, 67, { 10263, "Assisting the Consortium", 1, 0, 10 }, { 10263, "Assisting the Consortium", 1, 0, 10 }, 0 } } },
	[30015] = { "The Sun King's Talisman", 2, 400, 138, 0, 4, 1503, 0, 0, { int = 16, scrit = 24, sp = 41, sta = 22 }, { { "Q", 11007, "Kael'thas and the Verdant Sphere", 550, 9, 0, 70, 70, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, 0 } } },
	[30017] = { "Telonicus's Pendant of Mayhem", 2, 400, 138, 0, 4, 1503, 0, 0, { agi = 27, ap = 70, sta = 26 }, { { "Q", 11007, "Kael'thas and the Verdant Sphere", 550, 9, 0, 70, 70, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, 0 } } },
	[30018] = { "Lord Sanguinar's Claim", 2, 400, 138, 0, 4, 1503, 0, 0, { int = 19, mp5 = 9, sp = 42, sta = 25 }, { { "Q", 11007, "Kael'thas and the Verdant Sphere", 550, 9, 0, 70, 70, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, { 11007, "Kael'thas and the Verdant Sphere", 0, 0, 1 }, 0 } } },
	[30019] = { "Area 52 Defender's Pants", 7, 403, 106, 0, 3, 71, 0, 0, { armor = 527, int = 24, mp5 = 8, scrit = 21, sp = 36, sta = 30 }, { { "Q", 10249, "Back to the Chief!", 0, 8, 0, 69, 67, { 10263, "Assisting the Consortium", 1, 0, 10 }, { 10263, "Assisting the Consortium", 1, 0, 10 }, 0 } } },
	[30020] = { "Fire-Cord of the Magus", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, fire = 60, int = 23, scrit = 30, sta = 21 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30021] = { "Wildfury Greatstaff", 17, 210, 134, 70, 4, 1493, 0, 1, { armor = 500, dodge = 54, fap = 992, speed = 3, sta = 75, wdps = 70.2 }, { { "D", 548, 0.06, "Serpentshrine Sporebat, Underbog Colossus, Greyheart Shield-Bearer and others" } } },
	[30022] = { "Pendant of the Perilous", 2, 400, 128, 70, 4, 1503, 0, 0, { crit = 23, sta = 24, str = 32 }, { { "D", 548, 0.06, "Serpentshrine Sporebat, Underbog Colossus, Greyheart Shield-Bearer and others" } } },
	[30024] = { "Mantle of the Elven Kings", 3, 401, 128, 70, 4, 1503, 0, 0, { armor = 161, int = 18, scrit = 25, shit = 18, sp = 39, spi = 17, sta = 27 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30025] = { "Serpentshrine Shuriken", 25, 216, 134, 70, 4, 13, 0, 0, { crit = 20, hit = 12, speed = 1.4, sta = 14, wdps = 86.8 }, { { "D", 548, 0.091, "Serpentshrine Lurker, Serpentshrine Sporebat, Underbog Colossus and others" } } },
	[30026] = { "Bands of the Celestial Archer", 9, 403, 128, 70, 4, 71, 0, 0, { agi = 17, ap = 48, armor = 394, crit = 17, int = 24 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30027] = { "Boots of Courage Unending", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, int = 20, scrit = 31, sp = 48, sta = 19 }, { { "D", 548, 0.06, "Serpentshrine Sporebat, Underbog Colossus, Greyheart Shield-Bearer and others" } } },
	[30028] = { "Seventh Ring of the Tirisfalen", 11, 400, 128, 70, 4, 1503, 0, 1, { block = 24, bv = 48, def = 17, sta = 37 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30029] = { "Bark-Gloves of Ancient Wisdom", 10, 402, 128, 70, 4, 1103, 0, 0, { armor = 252, int = 25, sp = 39, spi = 33, sta = 28 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30030] = { "Girdle of Fallen Stars", 6, 403, 128, 70, 4, 71, 0, 0, { armor = 506, int = 18, mp5 = 13, sp = 39, sta = 26 }, { { "D", 550, 0.017, "Phoenix-Hawk, Crystalcore Devastator" } } },
	[30031] = { "Red Havoc Boots", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, block = 25, bv = 30, def = 32, sta = 49 }, { { "X", "Crafted: Blacksmithing", 164, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30032] = { "Red Belt of Battle", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, crit = 24, hit = 14, sta = 21, str = 41 }, { { "X", "Crafted: Blacksmithing", 164, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30033] = { "Boots of the Protector", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, block = 17, def = 26, int = 22, sp = 27, sta = 48 }, { { "X", "Crafted: Blacksmithing", 164, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30034] = { "Belt of the Guardian", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, bv = 66, def = 19, int = 13, sp = 21, sta = 48 }, { { "X", "Crafted: Blacksmithing", 164, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30035] = { "Boots of the Long Road", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 26, mp5 = 11, sp = 39, spi = 22, sta = 25 }, { { "X", "Crafted: Tailoring", 197, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30036] = { "Belt of the Long Road", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, int = 18, sp = 39, spi = 33, sta = 13 }, { { "X", "Crafted: Tailoring", 197, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30037] = { "Boots of Blasting", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 25, scrit = 25, shit = 18, sp = 39, sta = 25 }, { { "X", "Crafted: Tailoring", 197, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30038] = { "Belt of Blasting", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, scrit = 30, shit = 23, sp = 50 }, { { "X", "Crafted: Tailoring", 197, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30039] = { "Boots of Utter Darkness", 8, 402, 128, 70, 4, 1103, 0, 0, { ap = 66, armor = 278, crit = 32, hit = 23, sta = 34 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30040] = { "Belt of Deep Shadow", 6, 402, 128, 70, 4, 1103, 0, 0, { agi = 32, ap = 66, armor = 227, hit = 18, sta = 14 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30041] = { "Boots of Natural Grace", 8, 402, 128, 70, 4, 1103, 0, 0, { agi = 26, armor = 474, hit = 14, int = 13, sta = 37, str = 33 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30042] = { "Belt of Natural Power", 6, 402, 128, 70, 4, 1103, 0, 0, { agi = 20, armor = 423, int = 12, sta = 38, str = 29 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30043] = { "Hurricane Boots", 8, 403, 128, 70, 4, 71, 0, 0, { armor = 619, int = 26, mp5 = 8, scrit = 26, sp = 39, sta = 25 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30044] = { "Monsoon Belt", 6, 403, 128, 70, 4, 71, 0, 0, { armor = 506, int = 24, shit = 21, sp = 39, sta = 23 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30045] = { "Boots of the Crimson Hawk", 8, 403, 128, 70, 4, 71, 0, 0, { agi = 28, ap = 58, armor = 619, crit = 19, int = 27, sta = 28 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern or Al'ar in Tempest Keep", 548, 1 } } },
	[30046] = { "Belt of the Black Eagle", 6, 403, 128, 70, 4, 71, 0, 0, { agi = 17, ap = 66, armor = 506, crit = 17, int = 23, sta = 20 }, { { "X", "Crafted: Leatherworking", 165, 375, 9, "recipe drops from Serpentshrine Sporebat in Serpentshrine Cavern", 548 } } },
	[30047] = { "Blackfathom Warbands", 9, 403, 128, 70, 4, 71, 0, 0, { armor = 394, int = 23, sp = 33, sta = 21 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30048] = { "Brighthelm of Justice", 1, 404, 128, 70, 4, 3, 0, 0, { armor = 1306, int = 44, mp5 = 18, sp = 54, sta = 36 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30049] = { "Fathomstone", 23, 400, 128, 70, 4, 1503, 0, 0, { int = 12, scrit = 23, sp = 36, sta = 16 }, { { "D", 548, 0.167, "Hydross the Unstable" } } },
	[30050] = { "Boots of the Shifting Nightmare", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 22, shadow = 59, shit = 18, sta = 41 }, { { "D", 548, 0.167, "Hydross the Unstable" } } },
	[30052] = { "Ring of Lethality", 11, 400, 128, 70, 4, 1503, 0, 1, { agi = 24, ap = 50, hit = 19, sta = 19 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30053] = { "Pauldrons of the Wardancer", 3, 404, 128, 70, 4, 3, 0, 0, { armor = 1206, crit = 29, sta = 21, str = 38 }, { { "D", 548, 0.167, "Hydross the Unstable" } } },
	[30054] = { "Ranger-General's Chestguard", 5, 403, 128, 70, 4, 71, 0, 0, { agi = 36, ap = 88, armor = 900, crit = 14, int = 30, sta = 19 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30055] = { "Shoulderpads of the Stranger", 3, 402, 128, 70, 4, 1103, 0, 0, { agi = 33, ap = 60, armor = 303, crit = 16, exp = 10, sta = 28 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30056] = { "Robe of Hateful Echoes", 20, 401, 128, 70, 4, 1503, 0, 0, { armor = 215, int = 36, scrit = 25, sp = 50, sta = 34 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30057] = { "Bracers of Eradication", 9, 404, 128, 70, 4, 3, 0, 0, { armor = 703, crit = 24, hit = 17, sta = 12, str = 25 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30058] = { "Mallet of the Tides", 13, 204, 134, 70, 4, 1115, 0, 1, { def = 16, exp = 14, speed = 1.7, sta = 34, wdps = 96.8 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30059] = { "Choker of Animalistic Fury", 2, 400, 128, 70, 4, 1503, 0, 0, { ap = 64, crit = 23, sta = 24 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30060] = { "Boots of Effortless Striking", 8, 402, 128, 70, 4, 1103, 0, 0, { agi = 42, ap = 58, armor = 278, sta = 41 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30061] = { "Ancestral Ring of Conquest", 11, 400, 128, 70, 4, 1503, 0, 1, { agi = 21, sta = 30, str = 32 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30062] = { "Grove-Bands of Remulos", 9, 402, 128, 70, 4, 1103, 0, 0, { armor = 177, int = 14, sp = 36, spi = 21, sta = 21 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30064] = { "Cord of Screaming Terrors", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, int = 15, shit = 24, sp = 50, sta = 34 }, { { "D", 548, 0.2, "The Lurker Below" } } },
	[30065] = { "Glowing Breastplate of Truth", 5, 404, 128, 70, 4, 3, 0, 0, { armor = 1607, int = 40, mp5 = 13, scrit = 42, sp = 28, sta = 39 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30066] = { "Tempest-Strider Boots", 8, 403, 128, 70, 4, 71, 0, 0, { armor = 619, int = 26, mp5 = 20, sp = 27, sta = 25 }, { { "D", 548, 0.25, "The Lurker Below" } } },
	[30067] = { "Velvet Boots of the Guardian", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 21, scrit = 24, sp = 49, spi = 15, sta = 21 }, { { "D", 548, 0.2, "The Lurker Below" } } },
	[30068] = { "Girdle of the Tidal Call", 6, 403, 128, 70, 4, 71, 0, 0, { armor = 506, crit = 33, int = 20, sta = 30, str = 35 }, { { "D", 548, 0.2, "Morogrim Tidewalker" } } },
	[30075] = { "Gnarled Chestpiece of the Ancients", 5, 402, 128, 70, 4, 1103, 0, 0, { armor = 404, int = 32, sp = 59, spi = 34, sta = 48 }, { { "D", 548, 0.2, "Morogrim Tidewalker" } } },
	[30079] = { "Illidari Shoulderpads", 3, 401, 128, 70, 4, 1503, 0, 0, { armor = 161, int = 23, scrit = 16, sp = 39, sta = 34 }, { { "D", 548, 0.2, "Morogrim Tidewalker" } } },
	[30080] = { "Luminescent Rod of the Naaru", 26, 219, 134, 70, 4, 400, 0, 0, { int = 14, mp5 = 8, sp = 19, speed = 1.5, wdps = 177.3 }, { { "D", 548, 0.2, "Morogrim Tidewalker" } } },
	[30081] = { "Warboots of Obliteration", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, crit = 31, sta = 29, str = 44 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30082] = { "Talon of Azshara", 13, 207, 134, 70, 4, 399, 0, 1, { agi = 15, ap = 40, armor = 168, hit = 20, speed = 2.7, wdps = 96.5 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30083] = { "Ring of Sundered Souls", 11, 400, 128, 70, 4, 1503, 0, 1, { def = 18, dodge = 25, sta = 45 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30084] = { "Pauldrons of the Argent Sentinel", 3, 404, 128, 70, 4, 3, 0, 0, { armor = 1206, int = 34, scrit = 32, sp = 40 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30085] = { "Mantle of the Tireless Tracker", 3, 403, 128, 70, 4, 71, 0, 0, { agi = 22, ap = 64, armor = 675, crit = 33, int = 23 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30090] = { "World Breaker", 17, 205, 134, 70, 4, 1091, 0, 0, { speed = 3.7, sta = 51, str = 50, wdps = 125.5 }, { { "D", 548, 0.167, "Fathom-Lord Karathress" } } },
	[30091] = { "True-Aim Stalker Bands", 9, 403, 128, 70, 4, 71, 0, 0, { ap = 50, armor = 394, crit = 24, int = 12, sta = 18 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30092] = { "Orca-Hide Boots", 8, 402, 128, 70, 4, 1103, 0, 0, { armor = 278, int = 27, sp = 39, spi = 19, sta = 19 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30095] = { "Fang of the Leviathan", 21, 207, 134, 70, 4, 399, 0, 1, { int = 20, scrit = 21, sp = 221, speed = 1.8, sta = 28, wdps = 41.1 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30096] = { "Girdle of the Invulnerable", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, def = 22, dodge = 19, parry = 29, sta = 37 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30097] = { "Coral-Barbed Shoulderpads", 3, 403, 128, 70, 4, 71, 0, 0, { armor = 675, int = 33, mp5 = 8, sp = 39, sta = 22 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30098] = { "Razor-Scale Battlecloak", 16, 401, 128, 70, 4, 1503, 0, 0, { agi = 23, armor = 108, sta = 22, str = 33 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30099] = { "Frayed Tether of the Drowned", 2, 400, 128, 70, 4, 1503, 0, 0, { def = 24, hit = 18, sta = 45 }, { { "D", 548, 0.167, "Fathom-Lord Karathress" } } },
	[30100] = { "Soul-Strider Boots", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 19, sp = 34, spi = 33, sta = 20 }, { { "D", 548, 0.167, "Fathom-Lord Karathress" } } },
	[30101] = { "Bloodsea Brigand's Vest", 5, 402, 128, 70, 4, 1103, 0, 0, { ap = 92, armor = 404, crit = 36, hit = 27, sta = 24 }, { { "D", 548, 0.167, "Fathom-Lord Karathress" } } },
	[30102] = { "Krakken-Heart Breastplate", 5, 404, 138, 70, 4, 3, 0, 0, { agi = 43, armor = 1728, hit = 30, sta = 42, str = 61 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30103] = { "Fang of Vashj", 13, 215, 141, 70, 4, 1501, 0, 1, { ap = 56, exp = 21, speed = 1.8, sta = 19, wdps = 100.3 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30104] = { "Cobra-Lash Boots", 8, 403, 138, 70, 4, 71, 0, 0, { agi = 33, ap = 66, armor = 665, int = 25, sta = 25 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30105] = { "Serpent Spine Longbow", 15, 202, 141, 70, 4, 13, 0, 0, { ap = 38, crit = 16, speed = 3, sta = 17, wdps = 90.7 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30106] = { "Belt of One-Hundred Deaths", 6, 402, 138, 70, 4, 1103, 0, 0, { agi = 29, ap = 74, armor = 244, exp = 25, sta = 25 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30107] = { "Vestments of the Sea-Witch", 20, 401, 138, 70, 4, 1503, 0, 0, { armor = 231, int = 28, scrit = 31, shit = 27, sp = 57, sta = 28 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30108] = { "Lightfathom Scepter", 21, 204, 141, 70, 4, 1115, 0, 1, { int = 20, mp5 = 14, sp = 236, speed = 1.9, sta = 28, wdps = 41.3 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30109] = { "Ring of Endless Coils", 11, 400, 138, 70, 4, 1503, 0, 1, { scrit = 22, sp = 37, sta = 31 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30110] = { "Coral Band of the Revived", 11, 400, 138, 70, 4, 1503, 0, 1, { int = 14, sp = 40, spi = 27, sta = 21 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30111] = { "Runetotem's Mantle", 3, 402, 138, 70, 4, 1103, 0, 0, { armor = 326, int = 22, sp = 54, spi = 32, sta = 31 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30112] = { "Glorious Gauntlets of Crestfall", 10, 404, 138, 70, 4, 3, 0, 0, { armor = 1080, int = 26, scrit = 28, sp = 43, sta = 25 }, { { "D", 548, 0.167, "Lady Vashj" } } },
	[30113] = { "Destroyer Chestguard", 5, 404, 133, 70, 4, 1, 0, 0, { agi = 26, armor = 1668, def = 27, dodge = 24, hit = 24, sta = 57, str = 25 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30114] = { "Destroyer Handguards", 10, 404, 133, 70, 4, 1, 0, 0, { agi = 16, armor = 1042, block = 23, bv = 87, def = 25, sta = 44, str = 16 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30115] = { "Destroyer Greathelm", 1, 404, 133, 70, 4, 1, 0, 0, { agi = 28, armor = 1355, def = 30, dodge = 33, sta = 48, str = 28 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30116] = { "Destroyer Legguards", 7, 404, 133, 70, 4, 1, 0, 0, { agi = 28, armor = 1459, block = 32, bv = 66, def = 39, sta = 60, str = 18 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30117] = { "Destroyer Shoulderguards", 3, 404, 133, 70, 4, 1, 0, 0, { agi = 21, armor = 1251, bv = 63, def = 29, sta = 44, str = 13 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30118] = { "Destroyer Breastplate", 5, 404, 133, 70, 4, 1, 0, 0, { armor = 1668, crit = 33, hit = 15, sta = 48, str = 50 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30119] = { "Destroyer Gauntlets", 10, 404, 133, 70, 4, 1, 0, 0, { armor = 1042, crit = 30, sta = 46, str = 44 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30120] = { "Destroyer Battle-Helm", 1, 404, 133, 70, 4, 1, 0, 0, { armor = 1355, crit = 36, hit = 21, sta = 45, str = 47 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30121] = { "Destroyer Greaves", 7, 404, 133, 70, 4, 1, 0, 0, { armor = 1459, crit = 32, hit = 22, sta = 57, str = 52 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30122] = { "Destroyer Shoulderblades", 3, 404, 133, 70, 4, 1, 0, 0, { armor = 1251, crit = 20, hit = 18, sta = 38, str = 36 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30123] = { "Crystalforge Chestguard", 5, 404, 133, 70, 4, 2, 0, 0, { armor = 1668, bv = 102, def = 28, int = 27, sp = 32, sta = 55 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30124] = { "Crystalforge Handguards", 10, 404, 133, 70, 4, 2, 0, 0, { armor = 1042, block = 22, bv = 30, def = 27, int = 21, sp = 29, sta = 40 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30125] = { "Crystalforge Faceguard", 1, 404, 133, 70, 4, 2, 0, 0, { armor = 1355, block = 19, bv = 81, def = 28, int = 28, sp = 36, sta = 48 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30126] = { "Crystalforge Legguards", 7, 404, 133, 70, 4, 2, 0, 0, { armor = 1459, block = 25, bv = 69, def = 35, int = 27, sp = 41, sta = 54 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30127] = { "Crystalforge Shoulderguards", 3, 404, 133, 70, 4, 2, 0, 0, { armor = 1251, def = 26, int = 26, parry = 19, sp = 22, sta = 38 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30129] = { "Crystalforge Breastplate", 5, 404, 133, 70, 4, 2, 0, 0, { armor = 1668, crit = 21, hit = 23, int = 20, sta = 40, str = 56 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30130] = { "Crystalforge Gauntlets", 10, 404, 133, 70, 4, 2, 0, 0, { agi = 25, armor = 1042, int = 23, sta = 35, str = 44 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30131] = { "Crystalforge War-Helm", 1, 404, 133, 70, 4, 2, 0, 0, { agi = 24, armor = 1355, int = 23, sta = 46, str = 56 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30132] = { "Crystalforge Greaves", 7, 404, 133, 70, 4, 2, 0, 0, { agi = 27, armor = 1459, hit = 21, int = 23, sta = 42, str = 59 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30133] = { "Crystalforge Shoulderbraces", 3, 404, 133, 70, 4, 2, 0, 0, { armor = 1251, crit = 16, int = 15, sta = 34, str = 45 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30134] = { "Crystalforge Chestpiece", 5, 404, 133, 70, 4, 2, 0, 0, { armor = 1668, int = 36, scrit = 31, sp = 55, sta = 30 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30135] = { "Crystalforge Gloves", 10, 404, 133, 70, 4, 2, 0, 0, { armor = 1042, int = 25, mp5 = 11, scrit = 24, sp = 41, sta = 31 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30136] = { "Crystalforge Greathelm", 1, 404, 133, 70, 4, 2, 0, 0, { armor = 1355, int = 28, mp5 = 13, scrit = 24, sp = 55, sta = 37 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30137] = { "Crystalforge Leggings", 7, 404, 133, 70, 4, 2, 0, 0, { armor = 1459, int = 36, mp5 = 13, scrit = 32, sp = 54, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30138] = { "Crystalforge Pauldrons", 3, 404, 133, 70, 4, 2, 0, 0, { armor = 1251, int = 26, scrit = 16, sp = 41, sta = 34 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30139] = { "Rift Stalker Hauberk", 5, 403, 133, 70, 4, 4, 0, 0, { agi = 40, ap = 80, armor = 934, hit = 19, int = 19, mp5 = 9, sta = 40 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" } } },
	[30140] = { "Rift Stalker Gauntlets", 10, 403, 133, 70, 4, 4, 0, 0, { agi = 34, ap = 68, armor = 583, hit = 19, int = 20, sta = 29 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" } } },
	[30141] = { "Rift Stalker Helm", 1, 403, 133, 70, 4, 4, 0, 0, { agi = 40, ap = 82, armor = 759, int = 25, mp5 = 13, sta = 36 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" } } },
	[30142] = { "Rift Stalker Leggings", 7, 403, 133, 70, 4, 4, 0, 0, { agi = 40, ap = 92, armor = 817, hit = 18, int = 26, mp5 = 9, sta = 39 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" } } },
	[30143] = { "Rift Stalker Mantle", 3, 403, 133, 70, 4, 4, 0, 0, { agi = 26, ap = 52, armor = 700, hit = 13, int = 24, sta = 26 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" } } },
	[30144] = { "Deathmantle Chestguard", 5, 402, 133, 70, 4, 8, 0, 0, { agi = 33, ap = 94, armor = 419, crit = 17, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30145] = { "Deathmantle Handguards", 10, 402, 133, 70, 4, 8, 0, 0, { agi = 36, ap = 70, armor = 262, hit = 24, sta = 34 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30146] = { "Deathmantle Helm", 1, 402, 133, 70, 4, 8, 0, 0, { agi = 39, ap = 78, armor = 341, crit = 25, sta = 48 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30148] = { "Deathmantle Legguards", 7, 402, 133, 70, 4, 8, 0, 0, { agi = 47, ap = 86, armor = 367, crit = 26, sta = 49 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30149] = { "Deathmantle Shoulderpads", 3, 402, 133, 70, 4, 8, 0, 0, { agi = 34, ap = 54, armor = 314, crit = 13, sta = 37 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30150] = { "Vestments of the Avatar", 20, 401, 133, 70, 4, 16, 0, 0, { armor = 223, int = 25, sp = 55, spi = 39, sta = 36 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30151] = { "Gloves of the Avatar", 10, 401, 133, 70, 4, 16, 0, 0, { armor = 140, int = 27, mp5 = 8, sp = 41, spi = 29, sta = 26 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30152] = { "Cowl of the Avatar", 1, 401, 133, 70, 4, 16, 0, 0, { armor = 181, int = 28, mp5 = 10, sp = 55, spi = 31, sta = 40 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30153] = { "Breeches of the Avatar", 7, 401, 133, 70, 4, 16, 0, 0, { armor = 195, int = 36, mp5 = 15, sp = 54, spi = 27, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30154] = { "Mantle of the Avatar", 3, 401, 133, 70, 4, 16, 0, 0, { armor = 168, int = 26, sp = 41, spi = 20, sta = 26 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30159] = { "Shroud of the Avatar", 20, 401, 133, 70, 4, 16, 0, 0, { armor = 223, int = 35, shit = 19, sp = 55, spi = 20, sta = 30 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30160] = { "Handguards of the Avatar", 10, 401, 133, 70, 4, 16, 0, 0, { armor = 140, int = 27, shit = 18, sp = 41, spi = 25, sta = 31 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30161] = { "Hood of the Avatar", 1, 401, 133, 70, 4, 16, 0, 0, { armor = 181, int = 36, shit = 24, sp = 55, spi = 24, sta = 30 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30162] = { "Leggings of the Avatar", 7, 401, 133, 70, 4, 16, 0, 0, { armor = 195, int = 36, scrit = 18, shit = 25, sp = 54, spi = 26, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30163] = { "Wings of the Avatar", 3, 401, 133, 70, 4, 16, 0, 0, { armor = 168, int = 24, scrit = 17, sp = 41, spi = 24, sta = 22 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30164] = { "Cataclysm Chestguard", 5, 403, 133, 70, 4, 64, 0, 0, { armor = 934, int = 33, mp5 = 15, scrit = 24, sp = 48, sta = 36 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30165] = { "Cataclysm Gloves", 10, 403, 133, 70, 4, 64, 0, 0, { armor = 583, int = 34, mp5 = 8, scrit = 17, sp = 41, sta = 35 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30166] = { "Cataclysm Headguard", 1, 403, 133, 70, 4, 64, 0, 0, { armor = 759, int = 37, scrit = 21, sp = 55, sta = 40 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30167] = { "Cataclysm Legguards", 7, 403, 133, 70, 4, 64, 0, 0, { armor = 817, int = 47, mp5 = 13, sp = 55, sta = 48 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30168] = { "Cataclysm Shoulderguards", 3, 403, 133, 70, 4, 64, 0, 0, { armor = 700, int = 28, mp5 = 10, sp = 42, sta = 28 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30169] = { "Cataclysm Chestpiece", 5, 403, 133, 70, 4, 64, 0, 0, { armor = 934, int = 28, mp5 = 13, scrit = 24, sp = 55, sta = 37 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30170] = { "Cataclysm Handgrips", 10, 403, 133, 70, 4, 64, 0, 0, { armor = 583, int = 27, mp5 = 9, scrit = 19, shit = 19, sp = 41, sta = 25 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30171] = { "Cataclysm Headpiece", 1, 403, 133, 70, 4, 64, 0, 0, { armor = 759, int = 28, mp5 = 9, scrit = 26, shit = 18, sp = 54, sta = 35 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30172] = { "Cataclysm Leggings", 7, 403, 133, 70, 4, 64, 0, 0, { armor = 817, int = 46, scrit = 24, shit = 14, sp = 54, sta = 48 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30173] = { "Cataclysm Shoulderpads", 3, 403, 133, 70, 4, 64, 0, 0, { armor = 700, int = 19, mp5 = 8, scrit = 24, sp = 41, sta = 26 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30185] = { "Cataclysm Chestplate", 5, 403, 133, 70, 4, 64, 0, 0, { agi = 32, armor = 934, hit = 19, int = 28, sta = 46, str = 41 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" } } },
	[30186] = { "Gladiator's Felweave Amice", 3, 401, 123, 70, 4, 256, 0, 0, { armor = 155, int = 14, scrit = 12, sp = 32, sta = 42 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[30187] = { "Gladiator's Felweave Cowl", 1, 401, 123, 70, 4, 256, 0, 0, { armor = 168, int = 15, scrit = 18, sp = 37, sta = 54 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[30188] = { "Gladiator's Felweave Handguards", 10, 401, 123, 70, 4, 256, 0, 0, { armor = 129, int = 14, scrit = 21, sp = 32, sta = 39 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[30189] = { "Cataclysm Gauntlets", 10, 403, 133, 70, 4, 64, 0, 0, { agi = 24, armor = 583, hit = 24, int = 23, sta = 34, str = 35 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" } } },
	[30190] = { "Cataclysm Helm", 1, 403, 133, 70, 4, 64, 0, 0, { agi = 32, armor = 759, hit = 21, int = 23, sta = 46, str = 41 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" } } },
	[30192] = { "Cataclysm Legplates", 7, 403, 133, 70, 4, 64, 0, 0, { agi = 32, armor = 817, hit = 21, int = 31, sta = 58, str = 41 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" } } },
	[30194] = { "Cataclysm Shoulderplates", 3, 403, 133, 70, 4, 64, 0, 0, { armor = 700, crit = 22, int = 21, mp5 = 8, sta = 37, str = 30 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" } } },
	[30196] = { "Robes of Tirisfal", 20, 401, 133, 70, 4, 128, 0, 0, { armor = 223, int = 35, scrit = 19, sp = 55, spi = 20, sta = 30 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" } } },
	[30200] = { "Gladiator's Felweave Raiment", 20, 401, 123, 70, 4, 256, 0, 0, { armor = 207, int = 16, scrit = 27, sp = 32, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[30201] = { "Gladiator's Felweave Trousers", 7, 401, 123, 70, 4, 256, 0, 0, { armor = 181, int = 25, scrit = 28, sp = 42, sta = 54 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Hero)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[30205] = { "Gloves of Tirisfal", 10, 401, 133, 70, 4, 128, 0, 0, { armor = 140, int = 27, scrit = 27, sp = 41, spi = 18, sta = 26 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" } } },
	[30206] = { "Cowl of Tirisfal", 1, 401, 133, 70, 4, 128, 0, 0, { armor = 181, int = 36, scrit = 24, sp = 55, spi = 24, sta = 30 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" } } },
	[30207] = { "Leggings of Tirisfal", 7, 401, 133, 70, 4, 128, 0, 0, { armor = 195, int = 36, scrit = 17, shit = 26, sp = 54, spi = 26, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" } } },
	[30210] = { "Mantle of Tirisfal", 3, 401, 133, 70, 4, 128, 0, 0, { armor = 168, int = 24, scrit = 17, sp = 40, spi = 24, sta = 22 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" } } },
	[30211] = { "Gloves of the Corruptor", 10, 401, 133, 70, 4, 256, 0, 0, { armor = 140, int = 24, scrit = 25, sp = 42, sta = 50 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" } } },
	[30212] = { "Hood of the Corruptor", 1, 401, 133, 70, 4, 256, 0, 0, { armor = 181, int = 33, scrit = 31, sp = 55, sta = 57 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" } } },
	[30213] = { "Leggings of the Corruptor", 7, 401, 133, 70, 4, 256, 0, 0, { armor = 195, int = 32, scrit = 32, shit = 24, sp = 55, sta = 48 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" } } },
	[30214] = { "Robe of the Corruptor", 20, 401, 133, 70, 4, 256, 0, 0, { armor = 223, int = 33, shit = 23, sp = 55, sta = 48 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" } } },
	[30215] = { "Mantle of the Corruptor", 3, 401, 133, 70, 4, 256, 0, 0, { armor = 168, int = 24, shit = 18, sp = 41, sta = 37 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" } } },
	[30216] = { "Nordrassil Chestguard", 5, 402, 133, 70, 4, 1024, 0, 0, { armor = 419, int = 33, sp = 55, spi = 31, sta = 36 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30217] = { "Nordrassil Gloves", 10, 402, 133, 70, 4, 1024, 0, 0, { armor = 262, int = 27, mp5 = 11, sp = 41, spi = 24, sta = 26 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30218] = { "Junior Technician 3rd Grade Shoulders", 3, 402, 108, 0, 2, 1103, 0, 0, { agi = 11, ap = 56, armor = 188, hit = 10, sta = 16 }, { { "Q", 10186, "You're Hired!", 0, 8, 0, 68, 67, { 10260, "Netherologist Coppernickels", 0, 0, 3 }, { 10260, "Netherologist Coppernickels", 0, 0, 3 }, 0 } } },
	[30219] = { "Nordrassil Headguard", 1, 402, 133, 70, 4, 1024, 0, 0, { armor = 341, int = 28, mp5 = 10, sp = 55, spi = 31, sta = 40 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30220] = { "Nordrassil Life-Kilt", 7, 402, 133, 70, 4, 1024, 0, 0, { armor = 367, int = 36, mp5 = 14, sp = 54, spi = 27, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30221] = { "Nordrassil Life-Mantle", 3, 402, 133, 70, 4, 1024, 0, 0, { armor = 314, int = 27, mp5 = 8, sp = 41, spi = 16, sta = 26 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30222] = { "Nordrassil Chestplate", 5, 402, 133, 70, 4, 1024, 0, 0, { agi = 30, armor = 727, int = 17, sta = 43, str = 46 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30223] = { "Nordrassil Handgrips", 10, 402, 133, 70, 4, 1024, 0, 0, { agi = 27, armor = 514, int = 18, sta = 40, str = 35 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30225] = { "Junior Technician 3rd Grade Bracers", 9, 404, 108, 0, 2, 3, 0, 0, { agi = 10, armor = 436, def = 11, hit = 11, sta = 24 }, { { "Q", 10186, "You're Hired!", 0, 8, 0, 68, 67, { 10260, "Netherologist Coppernickels", 0, 0, 3 }, { 10260, "Netherologist Coppernickels", 0, 0, 3 }, 0 } } },
	[30226] = { "Alley's Recurve", 15, 202, 108, 0, 2, 13, 0, 0, { agi = 7, ap = 14, hit = 7, speed = 2.5, sta = 10, wdps = 55.6 }, { { "Q", 10191, "Mark V is Alive!", 0, 8, 0, 68, 67, { 10191, "Mark V is Alive!", 1, 0, 1 }, { 10191, "Mark V is Alive!", 1, 0, 1 }, 0 } } },
	[30228] = { "Nordrassil Headdress", 1, 402, 133, 70, 4, 1024, 0, 0, { agi = 33, armor = 565, int = 17, sta = 43, str = 46 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30229] = { "Nordrassil Feral-Kilt", 7, 402, 133, 70, 4, 1024, 0, 0, { agi = 37, armor = 703, hit = 18, int = 17, sta = 42, str = 46 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30230] = { "Nordrassil Feral-Mantle", 3, 402, 133, 70, 4, 1024, 0, 0, { agi = 34, armor = 468, int = 11, sta = 28, str = 35 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30231] = { "Nordrassil Chestpiece", 5, 402, 133, 70, 4, 1024, 0, 0, { armor = 419, int = 32, scrit = 17, shit = 19, sp = 54, spi = 25, sta = 36 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" } } },
	[30232] = { "Nordrassil Gauntlets", 10, 402, 133, 70, 4, 1024, 0, 0, { armor = 262, int = 27, scrit = 24, sp = 41, spi = 23, sta = 26 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" } } },
	[30233] = { "Nordrassil Headpiece", 1, 402, 133, 70, 4, 1024, 0, 0, { armor = 341, int = 28, scrit = 25, shit = 10, sp = 54, spi = 24, sta = 35 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" } } },
	[30234] = { "Nordrassil Wrath-Kilt", 7, 402, 133, 70, 4, 1024, 0, 0, { armor = 367, int = 36, mp5 = 9, scrit = 26, sp = 54, spi = 26, sta = 37 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" } } },
	[30235] = { "Nordrassil Wrath-Mantle", 3, 402, 133, 70, 4, 1024, 0, 0, { armor = 314, int = 27, shit = 15, sp = 41, spi = 16, sta = 26 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" } } },
	[30268] = { "Heap Leggings", 7, 401, 108, 0, 2, 1503, 0, 0, { armor = 117, int = 14, shit = 15, sp = 28, spi = 25, sta = 21 }, { { "Q", 10309, "It's a Fel Reaver, But with Heart", 0, 8, 0, 68, 67, { 10309, "It's a Fel Reaver, But with Heart", 1, 0, 1 }, { 10309, "It's a Fel Reaver, But with Heart", 1, 0, 1 }, 0 } } },
	[30269] = { "Warp-Raider's Eyepatch", 1, 402, 108, 0, 2, 1103, 0, 0, { agi = 24, armor = 203, dodge = 14, hit = 15, sta = 21, str = 25 }, { { "Q", 10309, "It's a Fel Reaver, But with Heart", 0, 8, 0, 68, 67, { 10309, "It's a Fel Reaver, But with Heart", 1, 0, 1 }, { 10309, "It's a Fel Reaver, But with Heart", 1, 0, 1 }, 0 } } },
	[30272] = { "Eco-Dome Leggings", 7, 402, 111, 0, 2, 1103, 0, 0, { agi = 23, ap = 46, armor = 225, hit = 18, sta = 34 }, { { "Q", 10267, "Rightful Repossession", 0, 8, 0, 69, 67, { 10263, "Assisting the Consortium", 1, 0, 6 }, { 10263, "Assisting the Consortium", 1, 0, 6 }, 0 } } },
	[30279] = { "Mama's Insurance", 26, 203, 111, 0, 2, 13, 0, 0, { agi = 10, ap = 32, crit = 6, speed = 2.2, wdps = 56.8 }, { { "Q", 10235, "Declawing Doomclaw", 0, 8, 0, 69, 67, { 10263, "Assisting the Consortium", 1, 0, 6 }, { 10263, "Assisting the Consortium", 1, 0, 6 }, 0 } } },
	[30285] = { "B.O.O.M. Operative's Belt", 6, 402, 111, 0, 2, 1103, 0, 0, { agi = 22, ap = 46, armor = 144, dodge = 9, sta = 12 }, { { "Q", 10435, "Retrieving the Goods", 0, 8, 0, 69, 67, { 10433, "Keeping Up Appearances", 1, 0, 3 }, { 10433, "Keeping Up Appearances", 1, 0, 3 }, 0 } } },
	[30291] = { "Nexus-Guard's Pauldrons", 3, 404, 111, 0, 2, 3, 0, 0, { agi = 17, armor = 767, block = 17, bv = 51, sta = 27 }, { { "Q", 10440, "Success!", 0, 8, 0, 69, 67, { 10417, "Run a Diagnostic!", 1, 0, 7 }, { 10417, "Run a Diagnostic!", 1, 0, 7 }, 0 } } },
	[30293] = { "Heavenly Inspiration", 12, 400, 111, 0, 2, 1503, 0, 1, { mp5 = 13 }, { { "Q", 10440, "Success!", 0, 8, 0, 69, 67, { 10417, "Run a Diagnostic!", 1, 0, 7 }, { 10417, "Run a Diagnostic!", 1, 0, 7 }, 0 } } },
	[30295] = { "Exotic Spiked Shoulders", 3, 403, 108, 0, 2, 71, 0, 0, { agi = 28, ap = 32, armor = 418, sta = 16 }, { { "Q", 10261, "Wanted: Annihilator Servo!", 0, 8, 0, 68, 67, { 10261, "Wanted: Annihilator Servo!", 1, 0, 1 }, { 10261, "Wanted: Annihilator Servo!", 1, 0, 1 }, 0 } } },
	[30299] = { "Starcaller's Plated Legguards", 7, 404, 109, 0, 3, 3, 0, 0, { armor = 968, int = 18, mp5 = 9, scrit = 17, sp = 47, sta = 27 }, { { "Q", 10439, "Dimensius the All-Devouring", 0, 8, 0, 70, 68, { 10437, "Recipe for Destruction", 1, 0, 3 }, { 10437, "Recipe for Destruction", 1, 0, 3 }, 0 } } },
	[30300] = { "Dabiri's Enigma", 12, 400, 109, 0, 3, 1503, 0, 1, { def = 30 }, { { "Q", 10439, "Dimensius the All-Devouring", 0, 8, 0, 70, 68, { 10437, "Recipe for Destruction", 1, 0, 3 }, { 10437, "Recipe for Destruction", 1, 0, 3 }, 0 } } },
	[30332] = { "Ferocious Bands", 9, 402, 114, 0, 2, 1103, 0, 0, { agi = 15, armor = 115, hit = 10, sta = 15, str = 16 }, { { "Q", 10425, "Escape from the Staging Grounds", 0, 8, 0, 70, 68, { 10425, "Escape from the Staging Grounds", 1, 0, 1 }, { 10425, "Escape from the Staging Grounds", 1, 0, 1 }, 0 } } },
	[30340] = { "Starkiller's Bauble", 12, 400, 114, 0, 2, 1503, 0, 1, { shit = 26 }, { { "Q", 10413, "The Horrors of Pollution", 0, 8, 0, 70, 68, { 10413, "The Horrors of Pollution", 0, 0, 1 }, { 10413, "The Horrors of Pollution", 0, 0, 1 }, 0 } } },
	[30341] = { "Flesh Handler's Gauntlets", 10, 402, 114, 0, 2, 1103, 0, 0, { agi = 17, armor = 165, exp = 18, sta = 27, str = 18 }, { { "Q", 10345, "The Flesh Lies...", 0, 8, 0, 70, 68, { 10345, "The Flesh Lies...", 1, 0, 1 }, { 10345, "The Flesh Lies...", 1, 0, 1 }, 0 } } },
	[30352] = { "Demolisher's Bracers", 9, 404, 114, 0, 2, 3, 0, 0, { armor = 459, crit = 14, hit = 13, sta = 21, str = 14 }, { { "Q", 10345, "The Flesh Lies...", 0, 8, 0, 70, 68, { 10345, "The Flesh Lies...", 1, 0, 1 }, { 10345, "The Flesh Lies...", 1, 0, 1 }, 0 } } },
	[30362] = { "Energized Helm", 1, 402, 108, 0, 2, 1103, 0, 0, { agi = 26, ap = 52, armor = 203, hit = 18, sta = 25 }, { { "Q", 10313, "Measuring Warp Energies", 0, 8, 0, 68, 67, { 11038, "Assist Exarch Orelis", 2, 0, 3 }, { 11038, "Assist Exarch Orelis", 2, 0, 3 }, 0, 0, 0, 0, 932, 5 } } },
	[30365] = { "Overseer's Signet", 11, 400, 109, 0, 3, 1503, 0, 0, { agi = 15, hit = 10, str = 25 }, { { "Q", 10323, "Shutting Down Manaforge Ara", 0, 8, 0, 70, 67, { 10243, "Naaru Technology", 1, 0, 6 }, { 10243, "Naaru Technology", 1, 0, 6 }, 0, 0, 0, 0, 932, 5 } } },
	[30368] = { "Slippers of the High Priestess", 8, 401, 109, 0, 3, 1503, 0, 0, { armor = 102, int = 23, sp = 28, spi = 20, sta = 21 }, { { "Q", 10409, "Deathblow to the Legion", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, 0, 0, 0, 0, 932, 5 } } },
	[30369] = { "Cleansed Fel Pauldrons", 3, 402, 109, 0, 3, 1103, 0, 0, { agi = 18, armor = 208, sta = 21, str = 34 }, { { "Q", 10409, "Deathblow to the Legion", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, 0, 0, 0, 0, 932, 5 } } },
	[30370] = { "Gauntlets of the Redeemed Vindicator", 10, 403, 109, 0, 3, 71, 0, 0, { agi = 23, ap = 48, armor = 387, int = 20, sta = 21 }, { { "Q", 10409, "Deathblow to the Legion", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, 0, 0, 0, 0, 932, 5 } } },
	[30371] = { "Lightwarden's Girdle", 6, 404, 109, 0, 3, 3, 0, 0, { armor = 622, def = 23, int = 14, sp = 28, sta = 30 }, { { "Q", 10409, "Deathblow to the Legion", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, 0, 0, 0, 0, 932, 5 } } },
	[30372] = { "Socrethar's Girdle", 6, 402, 109, 0, 3, 1103, 0, 0, { agi = 23, ap = 48, armor = 156, hit = 20, sta = 21 }, { { "Q", 10507, "Turning Point", 0, 8, 0, 70, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, 0, 0, 0, 0, 934, 5 } } },
	[30374] = { "Greaves of Spellpower", 8, 403, 109, 0, 3, 71, 0, 0, { armor = 426, int = 23, mp5 = 10, sp = 28, sta = 21 }, { { "Q", 10507, "Turning Point", 0, 8, 0, 70, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, 0, 0, 0, 0, 934, 5 } } },
	[30377] = { "Karja's Medallion", 2, 400, 109, 0, 3, 1503, 0, 0, { int = 15, sp = 29, spi = 10 }, { { "Q", 10323, "Shutting Down Manaforge Ara", 0, 8, 0, 70, 67, { 10243, "Naaru Technology", 1, 0, 6 }, { 10243, "Naaru Technology", 1, 0, 6 }, 0, 0, 0, 0, 932, 5 } } },
	[30378] = { "Thalodien's Charm", 2, 400, 109, 0, 3, 1503, 0, 0, { bv = 30, def = 15, sta = 37 }, { { "Q", 10365, "Shutting Down Manaforge Ara", 0, 8, 0, 70, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 12 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 12 }, 0, 0, 0, 0, 934, 5 } } },
	[30380] = { "Girdle of the Lost Vindicator", 6, 404, 114, 0, 2, 3, 0, 0, { armor = 590, def = 18, sta = 39, str = 18 }, { { "Q", 10381, "Aldor No More", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, 0, 0, 0, 0, 932, 5 } } },
	[30381] = { "Kaylaan's Spaulders", 3, 404, 114, 0, 2, 3, 0, 0, { armor = 787, def = 18, sp = 30, sta = 27 }, { { "Q", 10381, "Aldor No More", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, 0, 0, 0, 0, 932, 5 } } },
	[30382] = { "Aldor Ceremonial Wraps", 9, 401, 114, 0, 2, 1503, 0, 0, { armor = 61, int = 14, sp = 23, spi = 13 }, { { "Q", 10381, "Aldor No More", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, { 11038, "Assist Exarch Orelis", 2, 0, 7 }, 0, 0, 0, 0, 932, 5 } } },
	[30384] = { "Brightdawn Bracers", 9, 402, 108, 0, 2, 1103, 0, 0, { agi = 13, ap = 36, armor = 109, sta = 18 }, { { "Q", 10198, "Information Gathering", 0, 8, 0, 68, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 8 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 8 }, 0, 0, 0, 0, 934, 5 } } },
	[30386] = { "Bloodguard's Greaves", 8, 404, 108, 0, 2, 3, 0, 0, { armor = 685, def = 16, sta = 42, str = 11 }, { { "Q", 10198, "Information Gathering", 0, 8, 0, 68, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 8 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 8 }, 0, 0, 0, 0, 934, 5 } } },
	[30399] = { "Nightstalker's Wristguards", 9, 402, 111, 0, 2, 1103, 0, 0, { agi = 12, ap = 42, armor = 112, hit = 9 }, { { "Q", 10223, "Down With Daellis", 0, 8, 0, 69, 67, { 10222, "The Sunfury Garrison", 1, 0, 2 }, { 10222, "The Sunfury Garrison", 1, 0, 2 }, 0 } } },
	[30401] = { "Farahlite Studded Boots", 8, 402, 108, 0, 2, 1103, 0, 0, { agi = 16, ap = 56, armor = 172, crit = 16 }, { { "Q", 10185, "A Fate Worse Than Death", 0, 8, 0, 68, 67, { 10173, "The Archmage's Staff", 1, 0, 4 }, { 10173, "The Archmage's Staff", 1, 0, 4 }, 0 } } },
	[30446] = { "Solarian's Sapphire", 12, 400, 128, 70, 4, 1, 0, 1, { sta = 30 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[30449] = { "Void Star Talisman", 12, 400, 128, 70, 4, 256, 0, 1, { dmg = 48 }, { { "D", 550, 0.25, "High Astromancer Solarian" } } },
	[30450] = { "Warp-Spring Coil", 12, 400, 128, 70, 4, 8, 0, 1, { hit = 21 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[30486] = { "Merciless Gladiator's Plate Chestpiece", 5, 404, 136, 70, 4, 1, 0, 0, { armor = 1704, crit = 35, hit = 14, sta = 60, str = 35 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[30487] = { "Merciless Gladiator's Plate Gauntlets", 10, 404, 136, 70, 4, 1, 0, 0, { armor = 1065, crit = 29, sta = 46, str = 33 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[30488] = { "Merciless Gladiator's Plate Helm", 1, 404, 136, 70, 4, 1, 0, 0, { armor = 1385, crit = 31, hit = 14, sta = 54, str = 35 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[30489] = { "Merciless Gladiator's Plate Legguards", 7, 404, 136, 70, 4, 1, 0, 0, { armor = 1491, crit = 43, hit = 14, sta = 63, str = 47 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[30490] = { "Merciless Gladiator's Plate Shoulders", 3, 404, 136, 70, 4, 1, 0, 0, { armor = 1278, crit = 27, sta = 51, str = 29 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[30517] = { "Netherfarer's Leggings", 7, 401, 114, 0, 2, 1503, 0, 0, { armor = 123, int = 16, scrit = 21, sp = 30, sta = 39 }, { { "Q", 10353, "Arconus the Insatiable", 0, 8, 0, 70, 68, { 10353, "Arconus the Insatiable", 1, 0, 1 }, { 10353, "Arconus the Insatiable", 1, 0, 1 }, 0 } } },
	[30519] = { "Boots of the Nexus Warden", 8, 401, 114, 0, 2, 1503, 0, 0, { armor = 97, int = 17, shit = 18, sp = 21, sta = 27 }, { { "Q", 10345, "The Flesh Lies...", 0, 8, 0, 70, 68, { 10345, "The Flesh Lies...", 1, 0, 1 }, { 10345, "The Flesh Lies...", 1, 0, 1 }, 0 } } },
	[30520] = { "Gold-Trimmed Cuffs", 9, 401, 111, 0, 2, 1503, 0, 0, { armor = 60, int = 9, sp = 25, sta = 18 }, { { "Q", 10440, "Success!", 0, 8, 0, 69, 67, { 10417, "Run a Diagnostic!", 1, 0, 7 }, { 10417, "Run a Diagnostic!", 1, 0, 7 }, 0 } } },
	[30523] = { "Hotshot Cattle Prod", 26, 219, 111, 0, 2, 400, 0, 0, { int = 5, sp = 14, speed = 1.7, sta = 10, wdps = 105.6 }, { { "Q", 10337, "When the Cows Come Home", 0, 8, 0, 69, 67, { 10334, "Needs More Cowbell", 1, 0, 2 }, { 10334, "Needs More Cowbell", 1, 0, 2 }, 0 } } },
	[30531] = { "Breeches of the Occultist", 7, 401, 110, 70, 4, 1503, 0, 0, { armor = 163, int = 22, scrit = 23, sp = 36, sta = 37 }, { { "D", 10269, 0.25, "Aeonus" } } },
	[30532] = { "Kirin Tor Master's Trousers", 7, 401, 110, 70, 4, 1503, 0, 0, { armor = 163, int = 29, sp = 36, spi = 25, sta = 27 }, { { "D", 10555, 0.25, "Murmur" } } },
	[30533] = { "Vanquisher's Legplates", 7, 404, 110, 70, 4, 3, 0, 0, { armor = 1216, crit = 23, sta = 36, str = 36 }, { { "D", 10554, 0.25, "Pathaleon the Calculator" } } },
	[30534] = { "Wyrmscale Greaves", 7, 403, 110, 70, 4, 71, 0, 0, { ap = 64, armor = 681, crit = 26, int = 32, mp5 = 8 }, { { "D", 10560, 0.25, "Epoch Hunter" } } },
	[30535] = { "Forestwalker Kilt", 7, 402, 110, 70, 4, 1103, 0, 0, { agi = 26, armor = 459, int = 27, sta = 24, str = 33 }, { { "D", 10557, 0.25, "Nexus-Prince Shaffar" } } },
	[30536] = { "Greaves of the Martyr", 7, 404, 110, 70, 4, 3, 0, 0, { armor = 1216, int = 27, mp5 = 10, sta = 30, str = 38 }, { { "D", 10560, 0.25, "Epoch Hunter" } } },
	[30538] = { "Midnight Legguards", 7, 402, 110, 70, 4, 1103, 0, 0, { ap = 64, armor = 305, crit = 27, hit = 17, sta = 30 }, { { "D", 10547, 0.25, "Quagmirran" } } },
	[30541] = { "Stormsong Kilt", 7, 403, 110, 70, 4, 71, 0, 0, { armor = 681, int = 30, scrit = 26, sp = 35, sta = 25 }, { { "D", 10546, 0.25, "The Black Stalker" } } },
	[30543] = { "Pontifex Kilt", 7, 401, 110, 70, 4, 1503, 0, 0, { armor = 163, int = 29, sp = 35, spi = 27, sta = 25 }, { { "D", 10545, 0.25, "Warlord Kalithresh" } } },
	[30619] = { "Fel Reaver's Piston", 12, 400, 128, 70, 4, 1503, 0, 1, { mp5 = 20 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[30620] = { "Spyglass of the Hidden Fleet", 12, 400, 128, 70, 4, 1503, 0, 1, { sta = 40 }, { { "D", 548, 0.06, "Serpentshrine Sporebat, Underbog Colossus, Greyheart Shield-Bearer and others" } } },
	[30626] = { "Sextant of Unstable Currents", 12, 400, 128, 70, 4, 1503, 0, 1, { scrit = 40 }, { { "D", 548, 0.167, "Fathom-Lord Karathress" } } },
	[30627] = { "Tsunami Talisman", 12, 400, 128, 70, 4, 1503, 0, 1, { crit = 38, hit = 10 }, { { "D", 548, 0.167, "Leotheras the Blind" } } },
	[30629] = { "Scarab of Displacement", 12, 400, 128, 70, 4, 1503, 0, 1, { def = 42 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[30665] = { "Earring of Soulful Meditation", 12, 400, 128, 70, 4, 16, 0, 1, { sp = 35 }, { { "D", 548, 0.2, "The Lurker Below" } } },
	[30666] = { "Ritssyn's Lost Pendant", 2, 400, 115, 70, 4, 1503, 0, 0, { shadow = 51, sta = 24 }, { { "T", 532, 0.002, 0 } } },
	[30673] = { "Inferno Waist Cord", 6, 401, 115, 70, 4, 1503, 0, 0, { armor = 109, fire = 59, int = 18, scrit = 24 }, { { "T", 532, 0.002, 0 } } },
	[30705] = { "Spaulders of Slaughter", 3, 404, 115, 70, 3, 3, 0, 0, { armor = 873, crit = 27, sta = 22, str = 30 }, { { "D", 540, 0.2, "Blood Guard Porung" }, { "D", 10540, 0.2, "Blood Guard Porung" } } },
	[30707] = { "Nimble-foot Treads", 8, 402, 115, 70, 3, 1103, 0, 0, { agi = 32, armor = 201, dodge = 25, sta = 24 }, { { "D", 540, 0.2, "Blood Guard Porung" }, { "D", 10540, 0.2, "Blood Guard Porung" } } },
	[30708] = { "Belt of Flowing Thought", 6, 403, 115, 70, 3, 71, 0, 0, { armor = 367, int = 32, mp5 = 16 }, { { "D", 540, 0.2, "Blood Guard Porung" }, { "D", 10540, 0.2, "Blood Guard Porung" } } },
	[30709] = { "Pantaloons of Flaming Wrath", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 28, scrit = 42, sp = 33 }, { { "D", 540, 0.2, "Blood Guard Porung" }, { "D", 10540, 0.2, "Blood Guard Porung" } } },
	[30710] = { "Blood Guard's Necklace of Ferocity", 2, 400, 115, 70, 3, 1503, 0, 0, { ap = 54, crit = 17 }, { { "D", 540, 0.2, "Blood Guard Porung" }, { "D", 10540, 0.2, "Blood Guard Porung" } } },
	[30720] = { "Serpent-Coil Braid", 12, 400, 128, 70, 4, 128, 0, 1, { scrit = 30, shit = 12 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[30722] = { "Ethereum Nexus-Reaver", 17, 201, 120, 70, 4, 71, 0, 0, { crit = 30, speed = 3.7, str = 50, wdps = 116.9 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30723] = { "Talon of the Tempest", 21, 215, 120, 70, 4, 1501, 0, 1, { int = 10, scrit = 19, shit = 9, sp = 194, speed = 1.8, wdps = 41.2 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30724] = { "Barrel-Blade Longrifle", 26, 203, 120, 70, 4, 13, 0, 0, { agi = 16, speed = 2.6, wdps = 81.2 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30725] = { "Anger-Spark Gloves", 10, 401, 120, 70, 4, 1503, 0, 0, { armor = 126, scrit = 25, shit = 20, sp = 30 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30726] = { "Archaic Charm of Presence", 2, 400, 120, 70, 4, 1503, 0, 0, { int = 23, sp = 40 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30727] = { "Gilded Trousers of Benediction", 7, 401, 120, 70, 4, 1503, 0, 0, { armor = 177, int = 16, mp5 = 15, sp = 62, sta = 15 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30728] = { "Fathom-Helm of the Deeps", 1, 403, 120, 70, 4, 71, 0, 0, { armor = 687, int = 29, mp5 = 11, sp = 56 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30729] = { "Black-Iron Battlecloak", 16, 401, 120, 70, 4, 1503, 0, 0, { ap = 60, armor = 101, crit = 30 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30730] = { "Terrorweave Tunic", 5, 402, 120, 70, 4, 1103, 0, 0, { ap = 96, armor = 379, crit = 25, hit = 21 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30731] = { "Faceguard of the Endless Watch", 1, 404, 120, 70, 4, 3, 0, 0, { armor = 1227, def = 30, dodge = 37, sta = 49 }, { { "B", "Doomwalker", "Shadowmoon Valley", 0.1, 8 } } },
	[30732] = { "Exodar Life-Staff", 17, 210, 120, 70, 4, 1493, 0, 0, { int = 34, mp5 = 23, sp = 194, speed = 3.2, wdps = 68.4 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30733] = { "Hope Ender", 13, 207, 120, 70, 4, 399, 0, 0, { ap = 70, speed = 2.6, wdps = 89.8 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30734] = { "Leggings of the Seventh Circle", 7, 401, 120, 70, 4, 1503, 0, 0, { armor = 177, int = 22, scrit = 25, shit = 18, sp = 50 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30735] = { "Ancient Spellcloak of the Highborne", 16, 401, 120, 70, 4, 1503, 0, 0, { armor = 101, int = 15, scrit = 19, sp = 36 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30736] = { "Ring of Flowing Light", 11, 400, 120, 70, 4, 1503, 0, 1, { scrit = 23, sp = 40 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30737] = { "Gold-Leaf Wildboots", 8, 402, 120, 70, 4, 1103, 0, 0, { armor = 261, int = 19, sp = 46, spi = 18 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30738] = { "Ring of Reciprocity", 11, 400, 120, 70, 4, 1503, 0, 1, { ap = 62, crit = 19, hit = 15 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30739] = { "Scaled Greaves of the Marksman", 7, 403, 120, 70, 4, 71, 0, 0, { agi = 37, ap = 76, armor = 740, hit = 16 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30740] = { "Ripfiend Shoulderplates", 3, 404, 120, 70, 4, 3, 0, 0, { armor = 1133, crit = 22, hit = 13, str = 39 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30741] = { "Topaz-Studded Battlegrips", 10, 404, 120, 70, 4, 3, 0, 0, { armor = 944, def = 31, sta = 49 }, { { "B", "Doom Lord Kazzak", "Hellfire Peninsula", 0.2, 8 } } },
	[30761] = { "Infernoweave Leggings", 7, 401, 115, 70, 4, 1503, 0, 0, { armor = 170, sta = 69 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30762] = { "Infernoweave Robe", 20, 401, 115, 70, 4, 1503, 0, 0, { armor = 194, sta = 54 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30763] = { "Infernoweave Boots", 8, 401, 115, 70, 4, 1503, 0, 0, { armor = 134, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 8, 20 } } },
	[30764] = { "Infernoweave Gloves", 10, 401, 115, 70, 4, 1503, 0, 0, { armor = 121, sta = 52 }, { { "V", "G'eras", 0, 0, 0, 8, 20 } } },
	[30766] = { "Inferno Tempered Leggings", 7, 404, 115, 70, 4, 3, 0, 0, { armor = 1269, sta = 69 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30767] = { "Inferno Tempered Gauntlets", 10, 404, 115, 70, 4, 3, 0, 0, { armor = 906, sta = 52 }, { { "V", "G'eras", 0, 0, 0, 8, 20 } } },
	[30769] = { "Inferno Tempered Chestguard", 5, 404, 115, 70, 4, 3, 0, 0, { armor = 1450, sta = 54 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30776] = { "Inferno Hardened Chestguard", 5, 402, 115, 70, 4, 1103, 0, 0, { armor = 364, sta = 54 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30778] = { "Inferno Hardened Leggings", 7, 402, 115, 70, 4, 1103, 0, 0, { armor = 319, sta = 69 }, { { "V", "G'eras", 0, 0, 0, 8, 30 } } },
	[30780] = { "Inferno Hardened Gloves", 10, 402, 115, 70, 4, 1103, 0, 0, { armor = 228, sta = 52 }, { { "V", "G'eras", 0, 0, 0, 8, 20 } } },
	[30830] = { "Trident of the Outcast Tribe", 17, 206, 100, 70, 4, 1031, 0, 0, { hit = 36, speed = 3.2, sta = 54, str = 37, wdps = 105.6 }, { { "V", "Nakodu <Lower City Quartermaster>", 2505080, 1011, 7, 8 } } },
	[30832] = { "Gavel of Unearthed Secrets", 21, 204, 100, 70, 4, 1115, 0, 0, { int = 16, scrit = 15, sp = 159, speed = 2.7, sta = 24, wdps = 41.3 }, { { "V", "Nakodu <Lower City Quartermaster>", 504841, 1011, 7, 8 } } },
	[30834] = { "Shapeshifter's Signet", 11, 400, 100, 70, 4, 1503, 0, 1, { agi = 25, exp = 20, sta = 18 }, { { "V", "Nakodu <Lower City Quartermaster>", 197528, 1011, 7, 8 } } },
	[30836] = { "Leggings of the Skettis Exile", 7, 401, 115, 70, 3, 1503, 0, 0, { armor = 136, int = 33, sp = 39, spi = 33 }, { { "V", "Nakodu <Lower City Quartermaster>", 174403, 1011, 6, 8 } } },
	[30841] = { "Lower City Prayerbook", 12, 400, 115, 70, 3, 1503, 0, 0, { sp = 37 }, { { "V", "Nakodu <Lower City Quartermaster>", 175952, 1011, 6, 8 } } },
	[30857] = { "Deep Core Lantern", 23, 400, 84, 0, 2, 1503, 0, 1, { int = 8, sp = 19, sta = 9 }, { { "Q", 10630, "Beneath Thrallmar", 0, 8, 0, 61, 58, { 10236, "Outland Sucks!", 1, 0, 4 }, { 10236, "Outland Sucks!", 1, 0, 4 }, 0 } } },
	[30859] = { "Wand of the Seer", 26, 219, 109, 0, 3, 400, 0, 0, { int = 8, sp = 18, speed = 1.3, spi = 5, wdps = 121.2 }, { { "Q", 10507, "Turning Point", 0, 8, 0, 70, 67, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, { 11039, "Report to Spymaster Thalodien", 2, 0, 15 }, 0, 0, 0, 0, 934, 5 } } },
	[30860] = { "Kaylaan's Signet", 11, 400, 109, 0, 3, 1503, 0, 0, { agi = 15, ap = 50, hit = 10 }, { { "Q", 10409, "Deathblow to the Legion", 0, 8, 0, 70, 67, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, { 11038, "Assist Exarch Orelis", 2, 0, 10 }, 0, 0, 0, 0, 932, 5 } } },
	[30861] = { "Furious Shackles", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, crit = 19, sta = 28, str = 35 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30862] = { "Blessed Adamantite Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, int = 22, scrit = 21, sp = 33, sta = 22 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30863] = { "Deadly Cuffs", 9, 402, 141, 70, 4, 1103, 0, 0, { ap = 58, armor = 194, crit = 28, hit = 12, sta = 28 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30864] = { "Bracers of the Pathfinder", 9, 403, 141, 70, 4, 71, 0, 0, { agi = 25, ap = 48, armor = 432, int = 24, sta = 24 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30865] = { "Tracker's Blade", 13, 215, 141, 70, 4, 1501, 0, 1, { ap = 44, crit = 23, hit = 20, speed = 1.5, wdps = 100.3 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30866] = { "Blood-stained Pauldrons", 3, 404, 141, 70, 4, 3, 0, 0, { armor = 1324, crit = 32, hit = 23, sta = 34, str = 47 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30868] = { "Rejuvenating Bracers", 9, 402, 141, 70, 4, 1103, 0, 0, { armor = 194, int = 20, sp = 34, spi = 28, sta = 16 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30869] = { "Howling Wind Bracers", 9, 403, 141, 70, 4, 71, 0, 0, { armor = 432, int = 21, mp5 = 10, sp = 33, sta = 29 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30870] = { "Cuffs of Devastation", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 20, scrit = 14, sp = 34, spi = 19, sta = 22 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30871] = { "Bracers of Martyrdom", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 20, sp = 34, spi = 28, sta = 15 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30872] = { "Chronicle of Dark Secrets", 23, 400, 141, 70, 4, 1503, 0, 0, { int = 12, scrit = 23, shit = 17, sp = 42, sta = 16 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30873] = { "Stillwater Boots", 8, 403, 141, 70, 4, 71, 0, 0, { armor = 679, int = 36, mp5 = 13, sp = 44, sta = 39 }, { { "D", 534, 0.167, "Rage Winterchill" } } },
	[30874] = { "The Unbreakable Will", 13, 207, 141, 70, 4, 399, 0, 0, { armor = 308, def = 21, speed = 1.6, sta = 33, wdps = 100.3 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30878] = { "Glimmering Steel Mantle", 3, 404, 141, 70, 4, 3, 0, 0, { armor = 1324, int = 27, scrit = 29, sp = 44, sta = 26 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30879] = { "Don Alejandro's Money Belt", 6, 402, 141, 70, 4, 1103, 0, 0, { agi = 29, ap = 76, armor = 249, crit = 19, sta = 37 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30880] = { "Quickstrider Moccasins", 8, 403, 141, 70, 4, 71, 0, 0, { agi = 28, ap = 58, armor = 679, hit = 15, int = 31, sta = 30 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30881] = { "Blade of Infamy", 13, 207, 141, 70, 4, 399, 0, 0, { agi = 28, ap = 56, speed = 2.6, wdps = 100.2 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30882] = { "Bastion of Light", 14, 406, 141, 70, 4, 67, 0, 0, { armor = 5930, bv = 160, int = 28, sp = 33, sta = 28 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30883] = { "Pillar of Ferocity", 17, 210, 141, 70, 4, 1493, 0, 0, { armor = 550, fap = 1059, speed = 3, sta = 96, str = 47, wdps = 71.5 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30884] = { "Hatefury Mantle", 3, 401, 141, 70, 4, 1503, 0, 0, { armor = 177, int = 18, scrit = 24, sp = 55, spen = 23, sta = 15 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30885] = { "Archbishop's Slippers", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 30, sp = 44, spi = 37, sta = 29 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30886] = { "Enchanted Leather Sandals", 8, 402, 141, 70, 4, 1103, 0, 0, { armor = 305, int = 29, sp = 44, spi = 37, sta = 34 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30887] = { "Golden Links of Restoration", 5, 403, 141, 70, 4, 71, 0, 0, { armor = 988, int = 35, mp5 = 24, sp = 62, sta = 51 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30888] = { "Anetheron's Noose", 6, 401, 141, 70, 4, 1503, 0, 0, { armor = 133, int = 23, scrit = 24, sp = 55, sta = 22 }, { { "D", 534, 0.167, "Anetheron" } } },
	[30889] = { "Kaz'rogal's Hardened Heart", 14, 406, 141, 70, 4, 67, 0, 0, { armor = 5930, bv = 160, def = 28, hit = 21, sta = 43 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30891] = { "Black Featherlight Boots", 8, 402, 141, 70, 4, 1103, 0, 0, { ap = 98, armor = 305, hit = 34, sta = 41 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30892] = { "Beast-tamer's Shoulders", 3, 403, 141, 70, 4, 71, 0, 0, { agi = 39, ap = 78, armor = 741, sta = 38 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30893] = { "Sun-touched Chain Leggings", 7, 403, 141, 70, 4, 71, 0, 0, { armor = 864, int = 28, mp5 = 20, sp = 59, sta = 39 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30894] = { "Blue Suede Shoes", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 32, shit = 18, sp = 56, sta = 37 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30895] = { "Angelista's Sash", 6, 401, 141, 70, 4, 1503, 0, 0, { armor = 133, int = 30, shaste = 37, sp = 44, sta = 29 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30896] = { "Glory of the Defender", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, def = 35, dodge = 51, hit = 34, sta = 75 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30897] = { "Girdle of Hope", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, int = 27, scrit = 21, sp = 44, sta = 38 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30898] = { "Shady Dealer's Pantaloons", 7, 402, 141, 70, 4, 1103, 0, 0, { agi = 50, ap = 102, armor = 388, arp = 25, sta = 61 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30899] = { "Don Rodrigo's Poncho", 5, 402, 141, 70, 4, 1103, 0, 0, { armor = 444, int = 31, sp = 62, spi = 52, sta = 39 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30900] = { "Bow-stitched Leggings", 7, 403, 141, 70, 4, 71, 0, 0, { agi = 42, ap = 100, armor = 864, crit = 20, int = 28, sta = 28 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30901] = { "Boundless Agony", 13, 215, 141, 70, 4, 1501, 0, 1, { arp = 30, crit = 24, speed = 1.8, wdps = 100.3 }, { { "D", 534, 0.167, "Azgalor" } } },
	[30902] = { "Cataclysm's Edge", 17, 208, 151, 70, 4, 7, 0, 0, { arp = 48, speed = 3.5, sta = 49, str = 75, wdps = 138 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30903] = { "Legguards of Endless Rage", 7, 404, 151, 70, 4, 3, 0, 0, { armor = 1650, crit = 46, hit = 19, sta = 61, str = 70 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30904] = { "Savior's Grasp", 5, 404, 151, 70, 4, 3, 0, 0, { armor = 1886, int = 48, scrit = 46, sp = 56, sta = 69 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30905] = { "Midnight Chestguard", 5, 402, 151, 70, 4, 1103, 0, 0, { ap = 106, armor = 474, crit = 46, hit = 29, sta = 64 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30906] = { "Bristleblitz Striker", 15, 202, 151, 70, 4, 13, 0, 0, { crit = 25, speed = 3, sta = 28, wdps = 95.8 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30907] = { "Mail of Fevered Pursuit", 5, 403, 151, 70, 4, 71, 0, 0, { agi = 49, ap = 108, armor = 1055, crit = 29, mp5 = 10, sta = 66 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30908] = { "Apostle of Argus", 17, 210, 151, 70, 4, 1493, 0, 0, { int = 59, mp5 = 29, sp = 259, speed = 3.2, sta = 62, wdps = 73.2 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30909] = { "Antonidas's Aegis of Rapt Concentration", 14, 406, 151, 70, 4, 67, 0, 0, { armor = 6336, bv = 174, int = 20, scrit = 20, sp = 42, sta = 28 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30910] = { "Tempest of Chaos", 21, 207, 151, 70, 4, 399, 0, 1, { int = 22, scrit = 24, shit = 17, sp = 259, speed = 1.8, sta = 30, wdps = 41 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30911] = { "Scepter of Purification", 23, 400, 151, 70, 4, 1503, 0, 0, { int = 17, sp = 41, spi = 25, sta = 24 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30912] = { "Leggings of Eternity", 7, 401, 151, 70, 4, 1503, 0, 0, { armor = 221, int = 38, mp5 = 20, sp = 64, sta = 45 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30913] = { "Robes of Rhonin", 20, 401, 151, 70, 4, 1503, 0, 0, { armor = 253, int = 38, scrit = 24, shit = 27, sp = 81, sta = 55 }, { { "D", 534, 0.167, "Archimonde" } } },
	[30914] = { "Belt of the Crescent Moon", 6, 402, 141, 70, 4, 1103, 0, 0, { armor = 249, int = 27, shaste = 36, sp = 44, spi = 19, sta = 25 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30915] = { "Belt of Seething Fury", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, haste = 38, sta = 37, str = 48 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30916] = { "Leggings of Channeled Elements", 7, 401, 141, 70, 4, 1503, 0, 0, { armor = 207, int = 28, scrit = 34, shit = 18, sp = 59, spi = 28, sta = 25 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30917] = { "Razorfury Mantle", 3, 402, 141, 70, 4, 1103, 0, 0, { agi = 28, ap = 76, armor = 333, crit = 23, sta = 55 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30918] = { "Hammer of Atonement", 21, 204, 141, 70, 4, 1115, 0, 0, { int = 21, scrit = 23, sp = 236, speed = 1.8, sta = 31, wdps = 41.3 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30919] = { "Valestalker Girdle", 6, 403, 141, 70, 4, 71, 0, 0, { agi = 27, ap = 76, armor = 556, haste = 36, int = 18, sta = 25 }, { { "D", 534, 0.167, "Kaz'rogal" } } },
	[30924] = { "Gloves of the High Magus", 10, 401, 106, 0, 3, 1503, 0, 0, { armor = 90, int = 18, scrit = 22, sp = 26, spi = 10, sta = 13 }, { { "Q", 10744, "News of Victory", 0, 8, 1101, 70, 67, { 11044, "Visions of Destruction", 1, 0, 14 }, { 10744, "News of Victory", 1, 0, 1 }, 0 }, { "Q", 10745, "News of Victory", 0, 8, 690, 70, 67, { 10745, "News of Victory", 1, 0, 1 }, { 11048, "Kroghan's Report", 1, 0, 14 }, 0 } } },
	[30925] = { "Spaulders of the Torn-heart", 3, 401, 109, 0, 3, 1503, 0, 0, { armor = 111, int = 7, scrit = 18, sp = 40, spi = 8, sta = 10 }, { { "Q", 10579, "The Cipher of Damnation - The Third Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 16 }, { 10681, "The Hand of Gul'dan", 1, 0, 16 }, 0 } } },
	[30927] = { "Earthmender's Bracer of Shattering", 9, 401, 114, 0, 2, 1503, 0, 0, { armor = 61, int = 12, sp = 27, spi = 9 }, { { "Q", 10451, "Escape from Coilskar Cistern", 0, 8, 0, 70, 68, { 10451, "Escape from Coilskar Cistern", 1, 0, 1 }, { 10451, "Escape from Coilskar Cistern", 1, 0, 1 }, 0 } } },
	[30929] = { "Soothsayer's Kilt", 7, 401, 111, 0, 2, 1503, 0, 0, { armor = 120, int = 16, scrit = 25, sp = 30, sta = 31 }, { { "Q", 10564, "Blast the Infernals!", 0, 8, 1101, 69, 67, { 11044, "Visions of Destruction", 1, 0, 5 }, { 10564, "Blast the Infernals!", 1, 0, 1 }, 0 }, { "Q", 10598, "Blast the Infernals!", 0, 8, 690, 69, 67, { 10598, "Blast the Infernals!", 1, 0, 1 }, { 11048, "Kroghan's Report", 1, 0, 5 }, 0 } } },
	[30930] = { "Grips of the Void", 10, 401, 114, 0, 2, 1503, 0, 0, { armor = 88, int = 11, scrit = 10, sp = 35, sta = 18 }, { { "Q", 10481, "Enraged Spirits of Air", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 4 }, { 10681, "The Hand of Gul'dan", 1, 0, 4 }, 0 } } },
	[30932] = { "Akama's Sash", 6, 401, 109, 0, 3, 1503, 0, 0, { armor = 195, int = 7, sp = 40, spi = 18, sta = 10 }, { { "Q", 10708, "Akama's Promise", 0, 8, 0, 70, 68, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, 0 }, { "Q", 11052, "Akama's Promise", 0, 8, 0, 70, 68, { 11052, "Akama's Promise", 0, 0, 1 }, { 11052, "Akama's Promise", 0, 0, 1 }, 0 } } },
	[30933] = { "Hauberk of Karabor", 5, 402, 109, 0, 3, 1103, 0, 0, { agi = 25, ap = 90, armor = 278, hit = 12, sta = 18 }, { { "Q", 10651, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 932, 5 }, { "Q", 10692, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 934, 5 } } },
	[30936] = { "Eva's Strap", 6, 402, 114, 0, 2, 1103, 0, 0, { ap = 60, armor = 148, crit = 16, hit = 12 }, { { "Q", 10541, "The Cipher of Damnation - The Second Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 13 }, { 10681, "The Hand of Gul'dan", 1, 0, 13 }, 0 } } },
	[30938] = { "Azurestrike Shoulders", 3, 402, 111, 0, 2, 1103, 0, 0, { ap = 44, armor = 193, crit = 21, hit = 10, sta = 11 }, { { "Q", 10626, "Capture the Weapons", 0, 8, 1101, 69, 67, { 10621, "Illidari-Bane Shard", 0, 0, 2 }, { 10626, "Capture the Weapons", 1, 0, 1 }, 0 }, { "Q", 10627, "Capture the Weapons", 0, 8, 690, 69, 67, { 10627, "Capture the Weapons", 1, 0, 1 }, { 10623, "Illidari-Bane Shard", 0, 0, 2 }, 0 } } },
	[30939] = { "Felboar Hide Shoes", 8, 402, 109, 0, 3, 1103, 0, 0, { agi = 18, ap = 68, armor = 191, hit = 9, sta = 15 }, { { "Q", 10579, "The Cipher of Damnation - The Third Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 16 }, { 10681, "The Hand of Gul'dan", 1, 0, 16 }, 0 } } },
	[30940] = { "Aged Leather Bindings", 9, 402, 114, 0, 2, 1103, 0, 0, { ap = 40, armor = 115, crit = 20 }, { { "Q", 10816, "Reclaiming Holy Grounds", 0, 8, 0, 70, 68, { 10619, "The Ashtongue Tribe", 1, 0, 2 }, { 10619, "The Ashtongue Tribe", 1, 0, 2 }, 0, 0, 0, 0, 932, 5 }, { "Q", 10817, "The Great Retribution", 0, 8, 0, 70, 68, { 10807, "The Ashtongue Broken", 1, 0, 2 }, { 10807, "The Ashtongue Broken", 1, 0, 2 }, 0, 0, 0, 0, 934, 5 } } },
	[30941] = { "Ash Tempered Legguards", 7, 402, 111, 0, 2, 1103, 0, 0, { agi = 16, armor = 475, sta = 31, str = 29 }, { { "Q", 10808, "Thwart the Dark Conclave", 0, 8, 0, 69, 67, { 10569, "The Sketh'lon Wreckage", 1, 0, 7 }, { 10760, "The Sketh'lon Wreckage", 1, 0, 7 }, 0 } } },
	[30942] = { "Manimal's Cinch", 6, 402, 114, 0, 2, 1103, 0, 0, { agi = 12, armor = 348, sta = 24, str = 23 }, { { "Q", 10481, "Enraged Spirits of Air", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 4 }, { 10681, "The Hand of Gul'dan", 1, 0, 4 }, 0 } } },
	[30943] = { "Verdant Gloves", 10, 402, 109, 0, 3, 1103, 0, 0, { agi = 14, armor = 393, sta = 27, str = 26 }, { { "Q", 10708, "Akama's Promise", 0, 8, 0, 70, 68, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, 0 }, { "Q", 11052, "Akama's Promise", 0, 8, 0, 70, 68, { 11052, "Akama's Promise", 0, 0, 1 }, { 11052, "Akama's Promise", 0, 0, 1 }, 0 } } },
	[30944] = { "Umberhowl's Collar", 9, 402, 109, 0, 3, 1103, 0, 0, { agi = 10, armor = 281, sta = 22, str = 20 }, { { "Q", 10579, "The Cipher of Damnation - The Third Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 16 }, { 10681, "The Hand of Gul'dan", 1, 0, 16 }, 0 } } },
	[30948] = { "Sunfury Legguards", 7, 403, 109, 0, 3, 71, 0, 0, { agi = 25, ap = 90, armor = 542, int = 12, mp5 = 6 }, { { "Q", 10651, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 932, 5 }, { "Q", 10692, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 934, 5 } } },
	[30957] = { "Oronok's Old Leggings", 7, 403, 114, 0, 2, 71, 0, 0, { armor = 514, int = 16, scrit = 21, sp = 46 }, { { "Q", 10541, "The Cipher of Damnation - The Second Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 13 }, { 10681, "The Hand of Gul'dan", 1, 0, 13 }, 0 } } },
	[30964] = { "Skybreaker's Pauldrons", 3, 404, 114, 0, 2, 3, 0, 0, { agi = 21, armor = 787, sta = 31, str = 21 }, { { "Q", 10481, "Enraged Spirits of Air", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 4 }, { 10681, "The Hand of Gul'dan", 1, 0, 4 }, 0 } } },
	[30969] = { "Onslaught Gauntlets", 10, 404, 146, 70, 4, 1, 0, 0, { agi = 30, armor = 1141, arp = 13, sta = 49, str = 41 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[30970] = { "Onslaught Handguards", 10, 404, 146, 70, 4, 1, 0, 0, { armor = 1141, block = 27, def = 32, dodge = 27, sta = 50, str = 18 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[30971] = { "Torn-heart Cloak", 16, 401, 114, 0, 2, 1503, 0, 0, { armor = 70, int = 12, sp = 27, sta = 13 }, { { "Q", 10541, "The Cipher of Damnation - The Second Fragment Recovered", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 13 }, { 10681, "The Hand of Gul'dan", 1, 0, 13 }, 0 } } },
	[30972] = { "Onslaught Battle-Helm", 1, 404, 146, 70, 4, 1, 0, 0, { agi = 41, armor = 1483, arp = 15, sta = 54, str = 54 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[30973] = { "Band of Anguish", 11, 400, 106, 0, 3, 1503, 0, 0, { agi = 13, ap = 50, hit = 10 }, { { "Q", 10744, "News of Victory", 0, 8, 1101, 70, 67, { 11044, "Visions of Destruction", 1, 0, 14 }, { 10744, "News of Victory", 1, 0, 1 }, 0 }, { "Q", 10745, "News of Victory", 0, 8, 690, 70, 67, { 10745, "News of Victory", 1, 0, 1 }, { 11048, "Kroghan's Report", 1, 0, 14 }, 0 } } },
	[30974] = { "Onslaught Greathelm", 1, 404, 146, 70, 4, 1, 0, 0, { agi = 28, armor = 1483, block = 30, bv = 69, def = 36, sta = 48, str = 23 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[30975] = { "Onslaught Breastplate", 5, 404, 146, 70, 4, 1, 0, 0, { agi = 34, armor = 1825, arp = 18, hit = 16, sta = 54, str = 53 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[30976] = { "Onslaught Chestguard", 5, 404, 146, 70, 4, 1, 0, 0, { agi = 37, armor = 1825, block = 23, def = 37, parry = 28, sta = 69 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[30977] = { "Onslaught Greaves", 7, 404, 146, 70, 4, 1, 0, 0, { agi = 41, armor = 1597, arp = 15, hit = 14, sta = 55, str = 62 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[30978] = { "Onslaught Legguards", 7, 404, 146, 70, 4, 1, 0, 0, { agi = 24, armor = 1597, bv = 84, def = 40, parry = 41, sta = 78 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[30979] = { "Onslaught Shoulderblades", 3, 404, 146, 70, 4, 1, 0, 0, { agi = 39, armor = 1369, arp = 13, sta = 34, str = 39 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[30980] = { "Onslaught Shoulderguards", 3, 404, 146, 70, 4, 1, 0, 0, { armor = 1369, block = 17, def = 25, parry = 31, sta = 53 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[30982] = { "Lightbringer Gauntlets", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, crit = 19, int = 25, sta = 37, str = 51 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[30983] = { "Lightbringer Gloves", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, int = 29, mp5 = 15, sp = 46, sta = 35 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[30984] = { "Spellbreaker's Buckler", 14, 406, 109, 0, 3, 67, 0, 0, { armor = 3615, bv = 80, int = 10, sp = 29, sta = 22 }, { { "Q", 10708, "Akama's Promise", 0, 8, 0, 70, 68, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, 0 }, { "Q", 11052, "Akama's Promise", 0, 8, 0, 70, 68, { 11052, "Akama's Promise", 0, 0, 1 }, { 11052, "Akama's Promise", 0, 0, 1 }, 0 } } },
	[30985] = { "Lightbringer Handguards", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, def = 30, dodge = 22, int = 28, parry = 30, sp = 34, sta = 44 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[30986] = { "Bloodforged Guard", 14, 406, 111, 0, 2, 67, 0, 0, { agi = 12, armor = 3278, bv = 77, sta = 31, str = 9 }, { { "Q", 10564, "Blast the Infernals!", 0, 8, 1101, 69, 67, { 11044, "Visions of Destruction", 1, 0, 5 }, { 10564, "Blast the Infernals!", 1, 0, 1 }, 0 }, { "Q", 10598, "Blast the Infernals!", 0, 8, 690, 69, 67, { 10598, "Blast the Infernals!", 1, 0, 1 }, { 11048, "Kroghan's Report", 1, 0, 5 }, 0 } } },
	[30987] = { "Lightbringer Faceguard", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, def = 28, dodge = 37, int = 27, sp = 43, sta = 67 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[30988] = { "Lightbringer Greathelm", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, int = 37, scrit = 36, sp = 63, sta = 42 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[30989] = { "Lightbringer War-Helm", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, crit = 23, int = 32, sta = 60, str = 61 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[30990] = { "Lightbringer Breastplate", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, crit = 31, hit = 21, int = 31, sta = 48, str = 56 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[30991] = { "Lightbringer Chestguard", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, block = 23, bv = 93, def = 31, int = 22, sp = 39, sta = 69 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[30992] = { "Lightbringer Chestpiece", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, int = 33, mp5 = 14, scrit = 28, sp = 62, sta = 42 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[30993] = { "Lightbringer Greaves", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, crit = 38, int = 22, mp5 = 11, sta = 48, str = 68 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[30994] = { "Lightbringer Leggings", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, int = 45, mp5 = 14, scrit = 34, sp = 61, sta = 40 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[30995] = { "Lightbringer Legguards", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, def = 37, dodge = 37, int = 31, sp = 46, sta = 69 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[30996] = { "Lightbringer Pauldrons", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, int = 29, mp5 = 10, scrit = 18, sp = 46, sta = 34 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[30997] = { "Lightbringer Shoulderbraces", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, crit = 19, int = 17, sta = 37, str = 50 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[30998] = { "Lightbringer Shoulderguards", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, def = 25, dodge = 23, int = 24, sp = 27, sta = 50 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[31000] = { "Bloodwarder's Rifle", 26, 203, 109, 0, 3, 13, 0, 0, { agi = 8, ap = 30, speed = 2.6, sta = 7, wdps = 62.9 }, { { "Q", 10708, "Akama's Promise", 0, 8, 0, 70, 68, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, { 10568, "Tablets of Baa'ri", 1, 0, 10 }, 0 }, { "Q", 11052, "Akama's Promise", 0, 8, 0, 70, 68, { 11052, "Akama's Promise", 0, 0, 1 }, { 11052, "Akama's Promise", 0, 0, 1 }, 0 } } },
	[31001] = { "Gronnstalker's Gloves", 10, 403, 146, 70, 4, 4, 0, 0, { agi = 35, ap = 62, armor = 639, arp = 20, crit = 13, int = 21, sta = 31 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[31002] = { "Summoner's Blade", 21, 207, 109, 0, 3, 399, 0, 0, { int = 20, scrit = 11, sp = 103, speed = 2.6, sta = 10, wdps = 41.3 }, { { "Q", 10651, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 932, 5 }, { "Q", 10692, "Varedis Must Be Stopped", 0, 8, 0, 70, 68, { 10641, "Against the Legion", 1, 0, 5 }, { 10641, "Against the Legion", 1, 0, 5 }, 0, 0, 0, 0, 934, 5 } } },
	[31003] = { "Gronnstalker's Helmet", 1, 403, 146, 70, 4, 4, 0, 0, { agi = 45, ap = 90, armor = 830, int = 29, mp5 = 10, sta = 45 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[31004] = { "Gronnstalker's Chestguard", 5, 403, 146, 70, 4, 4, 0, 0, { agi = 40, ap = 90, armor = 1022, crit = 19, int = 37, sta = 52 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[31005] = { "Gronnstalker's Leggings", 7, 403, 146, 70, 4, 4, 0, 0, { agi = 37, ap = 106, armor = 894, crit = 19, int = 28, mp5 = 14, sta = 43 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[31006] = { "Gronnstalker's Spaulders", 3, 403, 146, 70, 4, 4, 0, 0, { agi = 34, ap = 68, armor = 766, arp = 18, int = 17, sta = 39 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[31007] = { "Skyshatter Gloves", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, int = 39, mp5 = 10, sp = 46, sta = 40 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[31008] = { "Skyshatter Gauntlets", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, int = 31, scrit = 26, shit = 19, sp = 46, sta = 30 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[31011] = { "Skyshatter Grips", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, crit = 21, hit = 13, int = 30, sta = 45, str = 39 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" } } },
	[31012] = { "Skyshatter Helmet", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, int = 34, mp5 = 18, sp = 63, sta = 42 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[31014] = { "Skyshatter Headguard", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, int = 37, mp5 = 10, scrit = 36, sp = 62, sta = 42 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[31015] = { "Skyshatter Cover", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, crit = 28, hit = 20, int = 27, mp5 = 10, sta = 55, str = 53 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" } } },
	[31016] = { "Skyshatter Chestguard", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, int = 32, mp5 = 18, sp = 63, sta = 48 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[31017] = { "Skyshatter Breastplate", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, int = 41, mp5 = 9, scrit = 27, shit = 17, sp = 62, sta = 42 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[31018] = { "Skyshatter Tunic", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, crit = 27, hit = 15, int = 23, mp5 = 14, sta = 67, str = 46 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" } } },
	[31019] = { "Skyshatter Leggings", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, int = 44, mp5 = 18, sp = 63, sta = 55 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[31020] = { "Skyshatter Legguards", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, int = 42, mp5 = 14, scrit = 29, shit = 20, sp = 62, sta = 40 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[31021] = { "Skyshatter Pants", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, crit = 39, hit = 21, int = 31, mp5 = 11, sta = 67, str = 46 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" } } },
	[31022] = { "Skyshatter Shoulderpads", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, int = 31, mp5 = 14, sp = 46, sta = 28 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[31023] = { "Skyshatter Mantle", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, int = 31, mp5 = 5, scrit = 27, shit = 11, sp = 46, sta = 30 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[31024] = { "Skyshatter Pauldrons", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, crit = 26, hit = 11, int = 19, mp5 = 9, sta = 48, str = 34 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" } } },
	[31026] = { "Slayer's Handguards", 10, 402, 146, 70, 4, 8, 0, 0, { agi = 34, ap = 68, armor = 287, arp = 25, hit = 18, sta = 36 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" } } },
	[31027] = { "Slayer's Helm", 1, 402, 146, 70, 4, 8, 0, 0, { agi = 45, ap = 92, armor = 373, crit = 28, hit = 15, sta = 55 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" } } },
	[31028] = { "Slayer's Chestguard", 5, 402, 146, 70, 4, 8, 0, 0, { agi = 45, ap = 92, armor = 459, crit = 28, hit = 15, sta = 55 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" } } },
	[31029] = { "Slayer's Legguards", 7, 402, 146, 70, 4, 8, 0, 0, { agi = 46, ap = 94, armor = 401, crit = 45, sta = 54 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" } } },
	[31030] = { "Slayer's Shoulderpads", 3, 402, 146, 70, 4, 8, 0, 0, { agi = 34, ap = 68, armor = 344, arp = 25, sta = 37 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" } } },
	[31032] = { "Thunderheart Gloves", 10, 402, 146, 70, 4, 1024, 0, 0, { armor = 287, int = 31, mp5 = 9, sp = 46, spi = 27, sta = 30 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" } } },
	[31034] = { "Thunderheart Gauntlets", 10, 402, 146, 70, 4, 1024, 0, 0, { agi = 32, armor = 539, int = 20, sta = 34, str = 39 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" } } },
	[31035] = { "Thunderheart Handguards", 10, 402, 146, 70, 4, 1024, 0, 0, { armor = 287, int = 30, scrit = 21, shit = 12, sp = 46, spi = 22, sta = 30 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" } } },
	[31036] = { "Oronok's Ancient Scepter", 17, 210, 108, 0, 3, 1493, 0, 1, { int = 45, scrit = 25, sp = 103, speed = 3.5, sta = 27, wdps = 60.6 }, { { "Q", 10588, "The Cipher of Damnation", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 12 }, { 10681, "The Hand of Gul'dan", 1, 0, 12 }, 0 } } },
	[31037] = { "Thunderheart Helmet", 1, 402, 146, 70, 4, 1024, 0, 0, { armor = 373, int = 42, mp5 = 10, sp = 62, spi = 28, sta = 42 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" } } },
	[31038] = { "Staff of the Redeemer", 17, 210, 108, 0, 3, 1493, 0, 1, { int = 45, mp5 = 13, sp = 103, speed = 3.5, sta = 27, wdps = 60.6 }, { { "Q", 10588, "The Cipher of Damnation", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 12 }, { 10681, "The Hand of Gul'dan", 1, 0, 12 }, 0 } } },
	[31039] = { "Thunderheart Cover", 1, 402, 146, 70, 4, 1024, 0, 0, { agi = 39, armor = 611, int = 20, sta = 49, str = 53 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" } } },
	[31040] = { "Thunderheart Headguard", 1, 402, 146, 70, 4, 1024, 0, 0, { armor = 373, int = 32, scrit = 29, shit = 13, sp = 62, spi = 28, sta = 30 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" } } },
	[31041] = { "Thunderheart Tunic", 20, 402, 146, 70, 4, 1024, 0, 0, { armor = 459, int = 34, mp5 = 10, sp = 62, spi = 33, sta = 42 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" } } },
	[31042] = { "Thunderheart Chestguard", 20, 402, 146, 70, 4, 1024, 0, 0, { agi = 36, armor = 781, int = 18, sta = 51, str = 53 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" } } },
	[31043] = { "Thunderheart Vest", 20, 402, 146, 70, 4, 1024, 0, 0, { armor = 459, int = 40, scrit = 25, shit = 17, sp = 62, spi = 27, sta = 42 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" } } },
	[31044] = { "Thunderheart Leggings", 7, 402, 146, 70, 4, 1024, 0, 0, { agi = 41, armor = 737, hit = 27, int = 12, sta = 49, str = 53 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" } } },
	[31045] = { "Thunderheart Legguards", 7, 402, 146, 70, 4, 1024, 0, 0, { armor = 401, int = 40, mp5 = 14, sp = 62, spi = 36, sta = 34 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" } } },
	[31046] = { "Thunderheart Pants", 7, 402, 146, 70, 4, 1024, 0, 0, { armor = 401, int = 48, scrit = 21, shit = 20, sp = 62, spi = 27, sta = 39 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" } } },
	[31047] = { "Thunderheart Spaulders", 3, 402, 146, 70, 4, 1024, 0, 0, { armor = 344, int = 31, mp5 = 9, sp = 46, spi = 19, sta = 30 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" } } },
	[31048] = { "Thunderheart Pauldrons", 3, 402, 146, 70, 4, 1024, 0, 0, { agi = 36, armor = 484, int = 12, sta = 34, str = 39 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" } } },
	[31049] = { "Thunderheart Shoulderpads", 3, 402, 146, 70, 4, 1024, 0, 0, { armor = 344, int = 31, scrit = 13, shit = 14, sp = 46, spi = 19, sta = 30 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" } } },
	[31050] = { "Gloves of the Malefic", 10, 401, 146, 70, 4, 256, 0, 0, { armor = 153, int = 27, scrit = 19, shit = 11, sp = 46, sta = 57 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[31051] = { "Hood of the Malefic", 1, 401, 146, 70, 4, 256, 0, 0, { armor = 199, int = 36, scrit = 32, shit = 16, sp = 63, sta = 55 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[31052] = { "Robe of the Malefic", 20, 401, 146, 70, 4, 256, 0, 0, { armor = 244, int = 29, shit = 28, sp = 63, sta = 66 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[31053] = { "Leggings of the Malefic", 7, 401, 146, 70, 4, 256, 0, 0, { armor = 214, int = 44, scrit = 37, shit = 19, sp = 62, sta = 55 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[31054] = { "Mantle of the Malefic", 3, 401, 146, 70, 4, 256, 0, 0, { armor = 183, int = 22, scrit = 13, shit = 21, sp = 46, sta = 45 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[31055] = { "Gloves of the Tempest", 10, 401, 146, 70, 4, 128, 0, 0, { armor = 153, int = 26, scrit = 19, shit = 20, sp = 46, spi = 21, sta = 30 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" } } },
	[31056] = { "Cowl of the Tempest", 1, 401, 146, 70, 4, 128, 0, 0, { armor = 199, int = 40, scrit = 29, shit = 13, sp = 62, spi = 28, sta = 30 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" } } },
	[31057] = { "Robes of the Tempest", 20, 401, 146, 70, 4, 128, 0, 0, { armor = 244, int = 39, scrit = 23, shit = 13, sp = 62, spi = 31, sta = 36 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" } } },
	[31058] = { "Leggings of the Tempest", 7, 401, 146, 70, 4, 128, 0, 0, { armor = 214, int = 47, scrit = 29, shit = 20, sp = 62, spi = 29, sta = 36 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" } } },
	[31059] = { "Mantle of the Tempest", 3, 401, 146, 70, 4, 128, 0, 0, { armor = 183, int = 27, scrit = 21, sp = 46, spen = 18, spi = 21, sta = 27 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" } } },
	[31060] = { "Gloves of Absolution", 10, 401, 146, 70, 4, 16, 0, 0, { armor = 153, int = 31, mp5 = 6, sp = 46, spi = 27, sta = 39 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[31061] = { "Handguards of Absolution", 10, 401, 146, 70, 4, 16, 0, 0, { armor = 153, int = 31, mp5 = 13, shit = 19, sp = 46, sta = 30 }, { { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" } } },
	[31063] = { "Cowl of Absolution", 1, 401, 146, 70, 4, 16, 0, 0, { armor = 199, int = 32, mp5 = 10, sp = 62, spi = 33, sta = 36 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[31064] = { "Hood of Absolution", 1, 401, 146, 70, 4, 16, 0, 0, { armor = 199, int = 39, mp5 = 13, scrit = 17, sp = 62, spi = 27, sta = 36 }, { { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" } } },
	[31065] = { "Shroud of Absolution", 20, 401, 146, 70, 4, 16, 0, 0, { armor = 244, int = 39, mp5 = 15, scrit = 21, shit = 20, sp = 61, sta = 36 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[31066] = { "Vestments of Absolution", 20, 401, 146, 70, 4, 16, 0, 0, { armor = 244, int = 32, mp5 = 10, sp = 62, spi = 36, sta = 48 }, { { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" } } },
	[31067] = { "Leggings of Absolution", 7, 401, 146, 70, 4, 16, 0, 0, { armor = 214, int = 41, mp5 = 10, scrit = 28, sp = 62, spi = 28, sta = 42 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[31068] = { "Breeches of Absolution", 7, 401, 146, 70, 4, 16, 0, 0, { armor = 214, int = 33, mp5 = 10, sp = 62, spi = 34, sta = 42 }, { { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" } } },
	[31069] = { "Mantle of Absolution", 3, 401, 146, 70, 4, 16, 0, 0, { armor = 183, int = 30, mp5 = 10, sp = 46, spi = 19, sta = 30 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[31070] = { "Shoulderpads of Absolution", 3, 401, 146, 70, 4, 16, 0, 0, { armor = 183, int = 27, mp5 = 13, scrit = 17, shit = 12, sp = 46, sta = 27 }, { { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" } } },
	[31072] = { "Lohn'goron, Bow of the Torn-heart", 15, 202, 109, 0, 3, 13, 0, 1, { agi = 12, ap = 26, speed = 2.6, wdps = 62.9 }, { { "Q", 10588, "The Cipher of Damnation", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 12 }, { 10681, "The Hand of Gul'dan", 1, 0, 12 }, 0 } } },
	[31073] = { "Borak's Reminder", 13, 215, 109, 0, 3, 1501, 0, 0, { agi = 11, ap = 40, hit = 7, speed = 1.8, wdps = 66.9 }, { { "Q", 10588, "The Cipher of Damnation", 0, 8, 0, 70, 68, { 10680, "The Hand of Gul'dan", 1, 0, 12 }, { 10681, "The Hand of Gul'dan", 1, 0, 12 }, 0 } } },
	[31075] = { "Evoker's Mark of the Redemption", 11, 400, 109, 0, 3, 1503, 0, 0, { int = 15, scrit = 10, sp = 29 }, { { "Q", 10769, "Dissension Amongst the Ranks...", 0, 8, 690, 70, 68, { 10769, "Dissension Amongst the Ranks...", 1, 0, 1 }, { 10750, "The Path of Conquest", 1, 0, 5 }, 0 }, { "Q", 10776, "Dissension Amongst the Ranks...", 0, 8, 1101, 70, 68, { 10772, "The Path of Conquest", 1, 0, 5 }, { 10776, "Dissension Amongst the Ranks...", 1, 0, 1 }, 0 } } },
	[31077] = { "Slayer's Mark of the Redemption", 11, 400, 109, 0, 3, 1503, 0, 0, { agi = 15, ap = 50, hit = 10 }, { { "Q", 10769, "Dissension Amongst the Ranks...", 0, 8, 690, 70, 68, { 10769, "Dissension Amongst the Ranks...", 1, 0, 1 }, { 10750, "The Path of Conquest", 1, 0, 5 }, 0 }, { "Q", 10776, "Dissension Amongst the Ranks...", 0, 8, 1101, 70, 68, { 10772, "The Path of Conquest", 1, 0, 5 }, { 10776, "Dissension Amongst the Ranks...", 1, 0, 1 }, 0 } } },
	[31078] = { "Protector's Mark of the Redemption", 11, 400, 109, 0, 3, 1503, 0, 0, { bv = 30, def = 25, sta = 22 }, { { "Q", 10769, "Dissension Amongst the Ranks...", 0, 8, 690, 70, 68, { 10769, "Dissension Amongst the Ranks...", 1, 0, 1 }, { 10750, "The Path of Conquest", 1, 0, 5 }, 0 }, { "Q", 10776, "Dissension Amongst the Ranks...", 0, 8, 1101, 70, 68, { 10772, "The Path of Conquest", 1, 0, 5 }, { 10776, "Dissension Amongst the Ranks...", 1, 0, 1 }, 0 } } },
	[31080] = { "Mercurial Stone", 12, 400, 105, 65, 2, 1503, 0, 0, { hit = 27, sta = 27 }, { { "X", "Crafted: Alchemy", 171, 325, 8, "from a trainer", 0 } } },
	[31104] = { "Evoker's Helmet of Second Sight", 1, 401, 109, 0, 3, 1503, 0, 0, { armor = 120, int = 15, scrit = 24, sp = 35, spi = 8, sta = 12 }, { { "Q", 10639, "Teron Gorefiend, I am...", 0, 8, 690, 70, 67, { 10639, "Teron Gorefiend, I am...", 1, 0, 1 }, { 10639, "Teron Gorefiend, I am...", 1, 0, 1 }, 0 }, { "Q", 10645, "Teron Gorefiend, I am...", 0, 8, 1101, 70, 67, { 10645, "Teron Gorefiend, I am...", 1, 0, 1 }, { 10645, "Teron Gorefiend, I am...", 1, 0, 1 }, 0 } } },
	[31109] = { "Stealther's Helmet of Second Sight", 1, 402, 109, 0, 3, 1103, 0, 0, { agi = 24, ap = 60, armor = 226, hit = 13, sta = 18 }, { { "Q", 10639, "Teron Gorefiend, I am...", 0, 8, 690, 70, 67, { 10639, "Teron Gorefiend, I am...", 1, 0, 1 }, { 10639, "Teron Gorefiend, I am...", 1, 0, 1 }, 0 }, { "Q", 10645, "Teron Gorefiend, I am...", 0, 8, 1101, 70, 67, { 10645, "Teron Gorefiend, I am...", 1, 0, 1 }, { 10645, "Teron Gorefiend, I am...", 1, 0, 1 }, 0 } } },
	[31111] = { "Uvuros Hide Gloves", 10, 401, 114, 0, 2, 1503, 0, 0, { armor = 88, int = 12, sp = 35, spi = 11, sta = 16 }, { { "Q", 10647, "Wanted: Uvuros, Scourge of Shadowmoon", 0, 8, 690, 70, 67, { 10647, "Wanted: Uvuros, Scourge of Shadowmoon", 1, 0, 1 }, { 10647, "Wanted: Uvuros, Scourge of Shadowmoon", 1, 0, 1 }, 0 }, { "Q", 10648, "Wanted: Uvuros, Scourge of Shadowmoon", 0, 8, 1101, 70, 67, { 10648, "Wanted: Uvuros, Scourge of Shadowmoon", 1, 0, 1 }, { 10648, "Wanted: Uvuros, Scourge of Shadowmoon", 1, 0, 1 }, 0 } } },
	[31282] = { "Shroud of Spiritual Purity", 20, 401, 106, 67, 3, 1503, 0, 0, { armor = 144, int = 30, sp = 36, spi = 32 }, { { "W", 7.1e-05, 64, 71, 1 } } },
	[31290] = { "Band of Dominion", 11, 400, 109, 70, 3, 1503, 0, 0, { scrit = 21, sp = 28 }, { { "W", 9.5e-05, 64, 71, 1 } } },
	[31297] = { "Robe of the Crimson Order", 20, 401, 112, 69, 3, 1503, 0, 0, { armor = 152, int = 23, shit = 30, sp = 50 }, { { "W", 0.000833, 66, 72, 1 } } },
	[31329] = { "Lifegiving Cloak", 16, 401, 100, 70, 4, 1503, 0, 0, { armor = 85, int = 13, mp5 = 6, sp = 34 }, { { "W", 4.8e-05, 66, 72, 1 } } },
	[31331] = { "The Night Blade", 13, 215, 100, 70, 4, 1501, 0, 0, { speed = 1.8, wdps = 81.4 }, { { "W", 4.8e-05, 66, 72, 1 } } },
	[31332] = { "Blinkstrike", 13, 207, 100, 70, 4, 399, 0, 0, { speed = 2.6, wdps = 81.2 }, { { "W", 4.8e-05, 66, 72, 1 } } },
	[31343] = { "Kamaei's Cerulean Skirt", 7, 401, 100, 70, 4, 1503, 0, 0, { armor = 149, int = 25, sp = 62, spi = 21 }, { { "W", 4.8e-05, 66, 72, 1 } } },
	[31368] = { "Wildguard Helm", 1, 404, 115, 70, 4, 3, 0, 0, { armor = 1178, def = 28, sta = 58 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "recipe sold by Fedryen Swiftspear (Revered)", 0 } } },
	[31375] = { "Gladiator's Kodohide Gloves", 10, 402, 123, 70, 4, 1024, 0, 0, { armor = 283, int = 27, mp5 = 8, sp = 33, sta = 33 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[31376] = { "Gladiator's Kodohide Helm", 1, 402, 123, 70, 4, 1024, 0, 0, { armor = 356, int = 33, mp5 = 8, sp = 40, sta = 46 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31377] = { "Gladiator's Kodohide Legguards", 7, 402, 123, 70, 4, 1024, 0, 0, { armor = 400, int = 37, mp5 = 13, sp = 44, sta = 45 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31378] = { "Gladiator's Kodohide Spaulders", 3, 402, 123, 70, 4, 1024, 0, 0, { armor = 331, int = 21, mp5 = 5, sp = 25, sta = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[31379] = { "Gladiator's Kodohide Tunic", 5, 402, 123, 70, 4, 1024, 0, 0, { armor = 429, int = 30, mp5 = 8, sp = 40, sta = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31383] = { "Spiritualist's Mark of the Sha'tar", 11, 400, 109, 0, 3, 1503, 0, 0, { sp = 34, spi = 12 }, { { "Q", 10781, "Battle of the Crimson Watch", 0, 8, 0, 70, 68, { 10793, "The Journal of Val'zareq: Portends of War", 0, 0, 2 }, { 10793, "The Journal of Val'zareq: Portends of War", 0, 0, 2 }, 0 } } },
	[31396] = { "Gladiator's Ringmail Armor", 5, 403, 123, 70, 4, 64, 0, 0, { armor = 866, int = 23, mp5 = 9, scrit = 23, sp = 32, sta = 42 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31397] = { "Gladiator's Ringmail Gauntlets", 10, 403, 123, 70, 4, 64, 0, 0, { armor = 541, int = 18, scrit = 21, sp = 32, sta = 36 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[31400] = { "Gladiator's Ringmail Helm", 1, 403, 123, 70, 4, 64, 0, 0, { armor = 703, int = 20, scrit = 17, sp = 33, sta = 54 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31406] = { "Gladiator's Ringmail Leggings", 7, 403, 123, 70, 4, 64, 0, 0, { armor = 758, int = 26, mp5 = 8, scrit = 21, sp = 42, sta = 54 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31407] = { "Gladiator's Ringmail Spaulders", 3, 403, 123, 70, 4, 64, 0, 0, { armor = 649, int = 19, mp5 = 8, scrit = 18, sp = 22, sta = 33 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[31409] = { "Gladiator's Mooncloth Gloves", 10, 401, 123, 70, 4, 16, 0, 0, { armor = 129, int = 20, sp = 28, sta = 40 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[31410] = { "Gladiator's Mooncloth Hood", 1, 401, 123, 70, 4, 16, 0, 0, { armor = 168, int = 22, sp = 29, sta = 60 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31411] = { "Gladiator's Mooncloth Leggings", 7, 401, 123, 70, 4, 16, 0, 0, { armor = 181, int = 30, mp5 = 14, sp = 33, sta = 60 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31412] = { "Gladiator's Mooncloth Mantle", 3, 401, 123, 70, 4, 16, 0, 0, { armor = 155, int = 22, sp = 22, sta = 40 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[31413] = { "Gladiator's Mooncloth Robe", 20, 401, 123, 70, 4, 16, 0, 0, { armor = 207, int = 28, mp5 = 8, sp = 25, sta = 51 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Defender)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31415] = { "Iron Oak Shield", 14, 406, 111, 0, 2, 67, 0, 0, { armor = 3278, bv = 101, sta = 16, str = 21 }, { { "Q", 10771, "From the Ashes", 0, 8, 0, 67, 65, { 10771, "From the Ashes", 1, 0, 1 }, { 10771, "From the Ashes", 1, 0, 1 }, 0 } } },
	[31419] = { "Living Grove Shoulderpads", 3, 402, 102, 0, 2, 1103, 0, 0, { agi = 26, ap = 30, armor = 178, sta = 15 }, { { "Q", 10457, "Protecting Our Own", 0, 8, 1101, 66, 65, { 10455, "The Encroaching Wilderness", 1, 0, 3 }, { 10457, "Protecting Our Own", 1, 0, 1 }, 0 } } },
	[31424] = { "Arcane Wand of Sylvanaar", 26, 219, 102, 0, 2, 400, 0, 0, { int = 5, sp = 15, speed = 1.6, wdps = 95.3 }, { { "Q", 10690, "The Den Mother", 0, 8, 1101, 66, 65, { 10690, "The Den Mother", 1, 0, 1 }, { 10690, "The Den Mother", 1, 0, 1 }, 0 } } },
	[31426] = { "Agile Mountain Bracers", 9, 402, 102, 0, 2, 1103, 0, 0, { agi = 20, armor = 104, hit = 11, sta = 12 }, { { "Q", 10504, "The Bladespire Ogres", 0, 8, 1101, 66, 65, { 10502, "The Bloodmaul Ogres", 1, 0, 2 }, { 10504, "The Bladespire Ogres", 1, 0, 1 }, 0 } } },
	[31439] = { "Precise Gloves of Alacrity", 10, 402, 105, 0, 2, 1103, 0, 0, { agi = 15, ap = 54, armor = 152, hit = 11 }, { { "Q", 10609, "What Came First, the Drake or the Egg?", 0, 8, 1101, 67, 65, { 10609, "What Came First, the Drake or the Egg?", 1, 0, 1 }, { 10609, "What Came First, the Drake or the Egg?", 1, 0, 1 }, 0 } } },
	[31443] = { "Nickwinkle's Harness Experiment", 5, 402, 105, 0, 2, 1103, 0, 0, { agi = 12, armor = 343, sta = 54, str = 20 }, { { "Q", 10594, "Gauging the Resonant Frequency", 0, 8, 1101, 67, 65, { 10608, "Crystal Clear", 1, 0, 2 }, { 10594, "Gauging the Resonant Frequency", 1, 0, 1 }, 0 } } },
	[31456] = { "Gnomish Casting Boots", 8, 401, 108, 0, 2, 1503, 0, 0, { armor = 92, int = 8, scrit = 28, sp = 19, spi = 7 }, { { "Q", 10675, "Show Them Gnome Mercy!", 0, 8, 1101, 68, 65, { 10516, "The Trappings of a Vindicator", 1, 0, 9 }, { 10675, "Show Them Gnome Mercy!", 1, 0, 1 }, 0 } } },
	[31460] = { "Sha'tari Vindicator's Waistguard", 6, 404, 115, 0, 3, 3, 0, 0, { armor = 655, block = 24, bv = 29, def = 20, sta = 33 }, { { "Q", 10704, "How to Break Into the Arcatraz", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 12 }, { 10263, "Assisting the Consortium", 1, 0, 12 }, 0 } } },
	[31461] = { "A'dal's Gift", 6, 401, 115, 0, 3, 1503, 0, 0, { armor = 88, int = 25, scrit = 21, sp = 34 }, { { "Q", 10704, "How to Break Into the Arcatraz", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 12 }, { 10263, "Assisting the Consortium", 1, 0, 12 }, 0 } } },
	[31462] = { "Shattrath's Champion Belt", 6, 403, 115, 0, 3, 71, 0, 1, { ap = 50, armor = 367, crit = 21, hit = 15, int = 22 }, { { "Q", 10704, "How to Break Into the Arcatraz", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 12 }, { 10263, "Assisting the Consortium", 1, 0, 12 }, 0 } } },
	[31464] = { "Naaru Belt of Precision", 6, 402, 115, 0, 3, 1103, 0, 0, { agi = 25, ap = 44, armor = 164, dodge = 21, hit = 15 }, { { "Q", 10704, "How to Break Into the Arcatraz", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 12 }, { 10263, "Assisting the Consortium", 1, 0, 12 }, 0 } } },
	[31465] = { "Sha'tari Anchorite's Cloak", 16, 401, 115, 0, 3, 1503, 0, 0, { armor = 78, int = 27, sp = 20 }, { { "Q", 10704, "How to Break Into the Arcatraz", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 12 }, { 10263, "Assisting the Consortium", 1, 0, 12 }, 0 } } },
	[31474] = { "Wand of the Ancestors", 26, 219, 105, 0, 2, 400, 0, 0, { int = 5, sp = 15, speed = 1.6, wdps = 98.8 }, { { "Q", 10526, "The Thunderspike", 0, 8, 690, 67, 65, { 10526, "The Thunderspike", 1, 0, 1 }, { 10524, "Thunderlord Clan Artifacts", 0, 0, 3 }, 0 } } },
	[31482] = { "Dire Wolf Handler Gloves", 10, 402, 102, 0, 2, 1103, 0, 0, { agi = 15, ap = 52, armor = 148, hit = 10 }, { { "Q", 10488, "Protecting Our Own", 0, 8, 690, 66, 65, { 10488, "Protecting Our Own", 1, 0, 1 }, { 10486, "The Encroaching Wilderness", 1, 0, 3 }, 0 } } },
	[31486] = { "Bear-Strength Harness", 5, 402, 102, 0, 2, 1103, 0, 0, { agi = 11, armor = 337, sta = 52, str = 20 }, { { "Q", 10489, "Felling an Ancient Tree", 0, 8, 690, 66, 65, { 10489, "Felling an Ancient Tree", 1, 0, 1 }, { 10489, "Felling an Ancient Tree", 1, 0, 1 }, 0 } } },
	[31490] = { "Netherwing Protector's Shield", 14, 406, 109, 0, 3, 67, 0, 0, { agi = 15, armor = 3615, bv = 125, def = 15, sta = 22 }, { { "Q", 10870, "Ally of the Netherwing", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 9 }, { 10804, "Kindness", 1, 0, 9 }, 0 } } },
	[31491] = { "Netherwing Defender's Shield", 14, 406, 109, 0, 3, 67, 0, 0, { armor = 3615, bv = 119, def = 13, int = 13, sp = 15, sta = 21 }, { { "Q", 10870, "Ally of the Netherwing", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 9 }, { 10804, "Kindness", 1, 0, 9 }, 0 } } },
	[31492] = { "Claw of the Netherwing Flight", 13, 215, 108, 0, 3, 1501, 0, 0, { agi = 15, ap = 30, exp = 15, hit = 15, speed = 1.8, wdps = 66.4 }, { { "Q", 10870, "Ally of the Netherwing", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 9 }, { 10804, "Kindness", 1, 0, 9 }, 0 } } },
	[31493] = { "Netherwing Spiritualist's Charm", 23, 400, 108, 0, 3, 1503, 0, 0, { int = 15, mp5 = 8, sp = 18, spi = 15 }, { { "Q", 10870, "Ally of the Netherwing", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 9 }, { 10804, "Kindness", 1, 0, 9 }, 0 } } },
	[31494] = { "Netherwing Sorceror's Charm", 23, 400, 108, 0, 3, 1503, 0, 0, { int = 15, mp5 = 8, scrit = 15, sp = 18 }, { { "Q", 10870, "Ally of the Netherwing", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 9 }, { 10804, "Kindness", 1, 0, 9 }, 0 } } },
	[31527] = { "Leafbeard Ring", 11, 400, 108, 0, 2, 1503, 0, 1, { agi = 12, ap = 38, hit = 12 }, { { "Q", 10830, "Exorcising the Trees", 0, 8, 0, 68, 65, { 10825, "The Truth Unorbed", 0, 0, 3 }, { 10825, "The Truth Unorbed", 0, 0, 3 }, 0 } } },
	[31532] = { "Supple Leather Boots", 8, 402, 108, 0, 2, 1103, 0, 0, { agi = 11, armor = 352, sta = 24, str = 22 }, { { "Q", 10607, "Whispers of the Raven God", 0, 8, 0, 68, 66, { 10567, "Creating the Pendant", 1, 0, 2 }, { 10567, "Creating the Pendant", 1, 0, 2 }, 0 } } },
	[31544] = { "Clefthoof Hide Leggings", 7, 402, 109, 0, 3, 1103, 0, 0, { agi = 30, armor = 243, exp = 18, hit = 17, sta = 24, str = 30 }, { { "Q", 10742, "Showdown", 0, 8, 690, 70, 65, { 10742, "Showdown", 1, 0, 1 }, { 10524, "Thunderlord Clan Artifacts", 0, 0, 16 }, 0 }, { "Q", 10806, "Showdown", 0, 8, 1101, 70, 65, { 10795, "A Date with Dorgok", 1, 0, 10 }, { 10806, "Showdown", 1, 0, 1 }, 0 } } },
	[31545] = { "Oilcloth Breeches", 7, 402, 109, 0, 3, 1103, 0, 0, { ap = 60, armor = 243, crit = 30, hit = 25, sta = 24 }, { { "Q", 10742, "Showdown", 0, 8, 690, 70, 65, { 10742, "Showdown", 1, 0, 1 }, { 10524, "Thunderlord Clan Artifacts", 0, 0, 16 }, 0 }, { "Q", 10806, "Showdown", 0, 8, 1101, 70, 65, { 10795, "A Date with Dorgok", 1, 0, 10 }, { 10806, "Showdown", 1, 0, 1 }, 0 } } },
	[31554] = { "Windchanneller's Tunic", 5, 401, 115, 70, 3, 1503, 0, 0, { armor = 156 }, { { "D", 10557, 0.25, "Yor" } } },
	[31562] = { "Skystalker's Tunic", 5, 402, 115, 70, 3, 1103, 0, 0, { armor = 292 }, { { "D", 10557, 0.25, "Yor" } } },
	[31570] = { "Mistshroud Tunic", 5, 403, 115, 70, 3, 71, 0, 0, { armor = 652 }, { { "D", 10557, 0.25, "Yor" } } },
	[31578] = { "Slatesteel Breastplate", 5, 404, 115, 70, 3, 3, 0, 0, { armor = 1164 }, { { "D", 10557, 0.25, "Yor" } } },
	[31584] = { "High Warlord's Kodohide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { armor = 213, int = 22, mp5 = 5, sp = 27, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31585] = { "High Warlord's Kodohide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { armor = 267, int = 18, mp5 = 8, sp = 23, sta = 30 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31586] = { "High Warlord's Kodohide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 28, mp5 = 10, sp = 34, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31587] = { "High Warlord's Kodohide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { armor = 249, int = 16, mp5 = 3, sp = 14, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31588] = { "High Warlord's Kodohide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { armor = 322, int = 17, mp5 = 6, sp = 22, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31589] = { "Grand Marshal's Kodohide Gloves", 10, 402, 115, 70, 3, 1024, 0, 0, { armor = 213, int = 22, mp5 = 5, sp = 27, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31590] = { "Grand Marshal's Kodohide Helm", 1, 402, 115, 70, 3, 1024, 0, 0, { armor = 267, int = 18, mp5 = 8, sp = 23, sta = 30 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31591] = { "Grand Marshal's Kodohide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 28, mp5 = 10, sp = 34, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31592] = { "Grand Marshal's Kodohide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { armor = 249, int = 16, mp5 = 3, sp = 14, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31593] = { "Grand Marshal's Kodohide Tunic", 5, 402, 115, 70, 3, 1024, 0, 0, { armor = 322, int = 17, mp5 = 6, sp = 22, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31594] = { "General's Kodohide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { armor = 259, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[31595] = { "General's Kodohide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { armor = 307, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[31596] = { "Marshal's Kodohide Belt", 6, 402, 123, 70, 4, 1103, 0, 0, { armor = 259, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[31597] = { "Marshal's Kodohide Boots", 8, 402, 123, 70, 4, 1103, 0, 0, { armor = 307, int = 23, mp5 = 9, sp = 33, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[31598] = { "General's Kodohide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { armor = 187, int = 13, mp5 = 5, sp = 12, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[31599] = { "Marshal's Kodohide Bracers", 9, 402, 113, 70, 4, 1103, 0, 0, { armor = 187, int = 13, mp5 = 5, sp = 12, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[31613] = { "Gladiator's Ornamented Chestguard", 5, 404, 123, 70, 4, 2, 0, 0, { armor = 1547, int = 31, scrit = 30, sp = 22, sta = 45 }, { { "D", 544, 1, "Magtheridon (Chestguard of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31614] = { "Gladiator's Ornamented Gloves", 10, 404, 123, 70, 4, 2, 0, 0, { armor = 967, int = 24, scrit = 24, sp = 28, sta = 34 }, { { "D", 532, 0.333, "The Curator (Gloves of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[31616] = { "Gladiator's Ornamented Headcover", 1, 404, 123, 70, 4, 2, 0, 0, { armor = 1257, int = 30, scrit = 21, sp = 30, sta = 52 }, { { "D", 532, 0.333, "Prince Malchezaar (Helm of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31617] = { "Ancient Draenei War Talisman", 12, 400, 102, 0, 2, 1503, 0, 0, { crit = 21 }, { { "Q", 10842, "Vengeful Souls", 0, 8, 0, 65, 63, { 10863, "Secrets of the Arakkoa", 1, 0, 4 }, { 10862, "Surrender to the Horde", 1, 0, 4 }, 0 } } },
	[31618] = { "Gladiator's Ornamented Legplates", 7, 404, 123, 70, 4, 2, 0, 0, { armor = 1353, int = 32, scrit = 32, sp = 37, sta = 48 }, { { "D", 565, 1, "Gruul the Dragonkiller (Leggings of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 2 } } },
	[31619] = { "Gladiator's Ornamented Spaulders", 3, 404, 123, 70, 4, 2, 0, 0, { armor = 1160, int = 24, scrit = 23, sp = 19, sta = 30 }, { { "D", 565, 1, "High King Maulgar (Pauldrons of the Fallen Champion)" }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 2 } } },
	[31620] = { "Grand Marshal's Mooncloth Mitts", 10, 401, 115, 70, 3, 16, 0, 0, { armor = 97, int = 15, sp = 25, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31621] = { "High Warlord's Mooncloth Mitts", 10, 401, 115, 70, 3, 16, 0, 0, { armor = 97, int = 15, sp = 25, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31622] = { "Grand Marshal's Mooncloth Cowl", 1, 401, 115, 70, 3, 16, 0, 0, { armor = 127, int = 26, sp = 18, sta = 40 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31623] = { "Grand Marshal's Mooncloth Legguards", 7, 401, 115, 70, 3, 16, 0, 0, { armor = 136, int = 28, sp = 36, sta = 42 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31624] = { "Grand Marshal's Mooncloth Shoulderpads", 3, 401, 115, 70, 3, 16, 0, 0, { armor = 117, int = 20, sp = 15, sta = 30 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31625] = { "Grand Marshal's Mooncloth Vestments", 20, 401, 115, 70, 3, 16, 0, 0, { armor = 156, int = 25, sp = 27, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31626] = { "High Warlord's Mooncloth Cowl", 1, 401, 115, 70, 3, 16, 0, 0, { armor = 127, int = 27, sp = 18, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31627] = { "High Warlord's Mooncloth Legguards", 7, 401, 115, 70, 3, 16, 0, 0, { armor = 136, int = 28, sp = 36, sta = 42 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31628] = { "High Warlord's Mooncloth Shoulderpads", 3, 401, 115, 70, 3, 16, 0, 0, { armor = 117, int = 20, sp = 15, sta = 30 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31629] = { "High Warlord's Mooncloth Vestments", 20, 401, 115, 70, 3, 16, 0, 0, { armor = 156, int = 25, sp = 27, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31630] = { "Grand Marshal's Ornamented Chestplate", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, int = 24, scrit = 21, sp = 9, sta = 37 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31631] = { "Grand Marshal's Ornamented Gloves", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, int = 20, scrit = 19, sp = 21, sta = 30 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31632] = { "Grand Marshal's Ornamented Headguard", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, int = 22, scrit = 20, sp = 19, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31633] = { "Grand Marshal's Ornamented Leggings", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, int = 26, scrit = 24, sp = 28, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31634] = { "Grand Marshal's Ornamented Spaulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, int = 19, scrit = 15, sp = 12, sta = 30 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31635] = { "High Warlord's Ornamented Chestplate", 5, 404, 115, 70, 3, 2, 0, 0, { armor = 1164, int = 24, scrit = 21, sp = 9, sta = 37 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31636] = { "High Warlord's Ornamented Gloves", 10, 404, 115, 70, 3, 2, 0, 0, { armor = 728, int = 20, scrit = 19, sp = 21, sta = 30 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31637] = { "High Warlord's Ornamented Headguard", 1, 404, 115, 70, 3, 2, 0, 0, { armor = 946, int = 22, scrit = 20, sp = 19, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31638] = { "High Warlord's Ornamented Leggings", 7, 404, 115, 70, 3, 2, 0, 0, { armor = 1019, int = 26, scrit = 24, sp = 28, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31639] = { "High Warlord's Ornamented Spaulders", 3, 404, 115, 70, 3, 2, 0, 0, { armor = 873, int = 19, scrit = 15, sp = 12, sta = 30 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31640] = { "Grand Marshal's Ringmail Chestguard", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, int = 22, mp5 = 6, scrit = 18, sp = 16, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31641] = { "Grand Marshal's Ringmail Gloves", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, int = 18, scrit = 14, sp = 25, sta = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31642] = { "Grand Marshal's Ringmail Headpiece", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, int = 21, scrit = 16, sp = 23, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31643] = { "Grand Marshal's Ringmail Legguards", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, int = 24, mp5 = 5, scrit = 22, sp = 33, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31644] = { "Grand Marshal's Ringmail Shoulders", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, int = 18, mp5 = 5, scrit = 12, sp = 15, sta = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 1 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 1, 0, 0, 4 } } },
	[31646] = { "High Warlord's Ringmail Chestguard", 5, 403, 115, 70, 3, 64, 0, 0, { armor = 652, int = 22, mp5 = 6, scrit = 18, sp = 16, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 15000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31647] = { "High Warlord's Ringmail Gloves", 10, 403, 115, 70, 3, 64, 0, 0, { armor = 407, int = 18, scrit = 14, sp = 25, sta = 28 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31648] = { "High Warlord's Ringmail Headpiece", 1, 403, 115, 70, 3, 64, 0, 0, { armor = 530, int = 21, scrit = 16, sp = 23, sta = 33 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31649] = { "High Warlord's Ringmail Legguards", 7, 403, 115, 70, 3, 64, 0, 0, { armor = 570, int = 24, mp5 = 5, scrit = 22, sp = 33, sta = 36 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 14000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31650] = { "High Warlord's Ringmail Shoulderpads", 3, 403, 115, 70, 3, 64, 0, 0, { armor = 489, int = 18, mp5 = 5, scrit = 12, sp = 15, sta = 28 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 1 }, { "P", "Sergeant Kien <Armor Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 2 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 9000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[31660] = { "Feralfen Skulker's Belt", 6, 402, 102, 0, 2, 1103, 0, 0, { agi = 19, ap = 36, armor = 133, sta = 27 }, { { "Q", 9803, "Messenger to the Feralfen", 0, 8, 0, 62, 60, { 9786, "The Boha'mu Ruins", 1, 0, 4 }, { 9786, "The Boha'mu Ruins", 1, 0, 4 }, 0 } } },
	[31691] = { "Natasha's Guardian Cord", 2, 400, 103, 0, 3, 1503, 0, 0, { int = 10, mp5 = 8, sp = 29 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31692] = { "Natasha's Ember Necklace", 2, 400, 103, 0, 3, 1503, 0, 0, { int = 15, scrit = 10, sp = 29 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31693] = { "Natasha's Arcane Filament", 2, 400, 103, 0, 3, 1503, 0, 0, { int = 10, sp = 29, sta = 22 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31694] = { "Natasha's Pack Collar", 2, 400, 103, 0, 3, 1503, 0, 0, { agi = 15, sta = 15, str = 25 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31695] = { "Natasha's Choker", 2, 400, 103, 0, 3, 1503, 0, 0, { ap = 50, crit = 15, hit = 10 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31696] = { "Natasha's Battle Chain", 2, 400, 103, 0, 3, 1503, 0, 0, { bv = 30, def = 13, sta = 37 }, { { "Q", 10912, "The Hound-Master", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 9 }, { 10810, "Damaged Mask", 0, 0, 9 }, 0 } } },
	[31699] = { "Imbued Draenethyst Crystal", 23, 400, 108, 0, 2, 1503, 0, 0, { int = 11, scrit = 8, sp = 25 }, { { "Q", 10857, "Teleport This!", 0, 8, 0, 69, 67, { 10855, "Fel Reavers, No Thanks!", 1, 0, 3 }, { 10855, "Fel Reavers, No Thanks!", 1, 0, 3 }, 0 } } },
	[31712] = { "Mok'Nathal Champion's Shoulderguards", 3, 402, 105, 0, 2, 1103, 0, 0, { agi = 27, ap = 30, armor = 183, sta = 16 }, { { "Q", 10853, "Spirit Calling", 0, 8, 690, 67, 65, { 10853, "Spirit Calling", 1, 0, 1 }, { 10565, "The Stones of Vekh'nir", 1, 0, 4 }, 0 } } },
	[31715] = { "Demoniac Soul Prison", 23, 400, 87, 0, 2, 1503, 0, 0, { int = 6, scrit = 10, sp = 19 }, { { "Q", 10838, "The Demoniac Scryer", 0, 8, 690, 61, 58, { 10838, "The Demoniac Scryer", 1, 1, 1 }, { 10450, "Bonechewer Blood", 1, 0, 7 }, 0 } } },
	[31727] = { "Choker of Bloodied Feathers", 2, 400, 94, 0, 3, 1503, 0, 0, { agi = 15, ap = 32, sta = 24 }, { { "Q", 10879, "The Skettis Offensive", 0, 8, 0, 65, 62, { 10863, "Secrets of the Arakkoa", 1, 0, 9 }, { 10862, "Surrender to the Horde", 1, 0, 9 }, 0 } } },
	[31731] = { "Mekeda's Gift", 23, 400, 99, 0, 2, 1503, 0, 0, { int = 13, mp5 = 6, sp = 15 }, { { "Q", 10887, "Escaping the Tomb", 0, 8, 0, 64, 62, { 10887, "Escaping the Tomb", 1, 0, 1 }, { 10887, "Escaping the Tomb", 1, 0, 1 }, 0 } } },
	[31732] = { "Unearthed Orb", 23, 400, 99, 0, 2, 1503, 0, 0, { int = 13, mp5 = 6, sp = 15 }, { { "Q", 10887, "Escaping the Tomb", 0, 8, 0, 64, 62, { 10887, "Escaping the Tomb", 1, 0, 1 }, { 10887, "Escaping the Tomb", 1, 0, 1 }, 0 } } },
	[31746] = { "Phoenix-fire Band", 11, 400, 115, 0, 4, 1503, 0, 1, { sta = 34 }, { { "Q", 10888, "Trial of the Naaru: Magtheridon", 544, 8, 0, 70, 70, { 10680, "The Hand of Gul'dan", 1, 0, 15 }, { 10681, "The Hand of Gul'dan", 1, 0, 15 }, 0 }, { "Q", 11116, "Trial of the Naaru: (QUEST FLAG)", 544, 8, 0, 70, 70, { 11116, "Trial of the Naaru: (QUEST FLAG)", 0, 0, 1 }, { 11116, "Trial of the Naaru: (QUEST FLAG)", 0, 0, 1 }, 0 }, { "Q", 13430, "Trial of the Naaru: Magtheridon", 544, 8, 0, 70, 70, { 13430, "Trial of the Naaru: Magtheridon", 0, 0, 1 }, { 13430, "Trial of the Naaru: Magtheridon", 0, 0, 1 }, 0 } } },
	[31747] = { "Potent Sha'tari Pendant", 2, 400, 115, 0, 3, 1503, 0, 0, { sp = 27 }, { { "Q", 10882, "Harbinger of Doom", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 13 }, { 10263, "Assisting the Consortium", 1, 0, 13 }, 0 } } },
	[31748] = { "Shattrath Choker of Power", 2, 400, 115, 0, 3, 1503, 0, 0, { ap = 46 }, { { "Q", 10882, "Harbinger of Doom", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 13 }, { 10263, "Assisting the Consortium", 1, 0, 13 }, 0 } } },
	[31749] = { "A'dal's Recovery Necklace", 2, 400, 115, 0, 3, 1503, 0, 0, { sp = 27 }, { { "Q", 10882, "Harbinger of Doom", 550, 9, 0, 70, 67, { 10263, "Assisting the Consortium", 1, 0, 13 }, { 10263, "Assisting the Consortium", 1, 0, 13 }, 0 } } },
	[31793] = { "Ruuan Weald Wristguards", 9, 402, 108, 0, 2, 1103, 0, 0, { agi = 11, armor = 109, sta = 12, str = 21 }, { { "Q", 10821, "You're Fired!", 0, 8, 0, 68, 65, { 10810, "Damaged Mask", 0, 0, 5 }, { 10810, "Damaged Mask", 0, 0, 5 }, 0 } } },
	[31797] = { "Elekk Hide Spaulders", 3, 402, 99, 0, 2, 1103, 0, 0, { armor = 173, int = 12, scrit = 28, sp = 25, spi = 16 }, { { "Q", 10915, "The Fallen Exarch", 0, 8, 0, 65, 63, { 10913, "An Improper Burial", 1, 0, 3 }, { 10913, "An Improper Burial", 1, 0, 3 }, 0 } } },
	[31823] = { "Book of Many Blessings", 23, 400, 102, 0, 2, 1503, 0, 0, { int = 18, mp5 = 9 }, { { "Q", 10921, "Terokkarantula", 0, 8, 0, 65, 63, { 10920, "For the Fallen", 1, 0, 2 }, { 10920, "For the Fallen", 1, 0, 2 }, 0 } } },
	[31919] = { "Nexus-Prince's Ring of Balance", 11, 400, 100, 70, 4, 1503, 0, 0, { agi = 19, sta = 30, str = 20 }, { { "D", 10557, 0.167, "Yor" } } },
	[31920] = { "Shaffar's Band of Brutality", 11, 400, 100, 70, 4, 1503, 0, 0, { ap = 40, crit = 20, hit = 19 }, { { "D", 10557, 0.167, "Yor" } } },
	[31921] = { "Yor's Collapsing Band", 11, 400, 100, 70, 4, 1503, 0, 0, { int = 20, sp = 23, spi = 19 }, { { "D", 10557, 0.167, "Yor" } } },
	[31922] = { "Ring of Conflict Survival", 11, 400, 100, 70, 4, 1503, 0, 0, { scrit = 20, sp = 23, sta = 28 }, { { "D", 10557, 0.167, "Yor" } } },
	[31923] = { "Band of the Crystalline Void", 11, 400, 100, 70, 4, 1503, 0, 0, { int = 20, mp5 = 10, sp = 23 }, { { "D", 10557, 0.167, "Yor" } } },
	[31924] = { "Yor's Revenge", 11, 400, 100, 70, 4, 1503, 0, 0, { armor = 190, def = 20, sta = 30 }, { { "D", 10557, 0.167, "Yor" } } },
	[31958] = { "Merciless Gladiator's Bonecracker", 22, 204, 136, 70, 4, 1115, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.5, sta = 27, wdps = 97.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31959] = { "Merciless Gladiator's Bonegrinder", 17, 205, 136, 70, 4, 1091, 0, 0, { crit = 42, hit = 18, speed = 3.6, sta = 55, str = 42, wdps = 126.9 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[31960] = { "Merciless Gladiator's Chain Armor", 5, 403, 136, 70, 4, 4, 0, 0, { agi = 31, ap = 32, armor = 954, crit = 21, int = 17, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31961] = { "Merciless Gladiator's Chain Gauntlets", 10, 403, 136, 70, 4, 4, 0, 0, { agi = 30, ap = 34, armor = 596, crit = 17, int = 13, sta = 48 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31962] = { "Merciless Gladiator's Chain Helm", 1, 403, 136, 70, 4, 4, 0, 0, { agi = 37, ap = 50, armor = 775, crit = 22, int = 19, sta = 55 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31963] = { "Merciless Gladiator's Chain Leggings", 7, 403, 136, 70, 4, 4, 0, 0, { agi = 38, ap = 52, armor = 835, crit = 21, int = 15, sta = 58 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31964] = { "Merciless Gladiator's Chain Spaulders", 3, 403, 136, 70, 4, 4, 0, 0, { agi = 32, ap = 24, armor = 715, crit = 14, int = 10, sta = 45 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31965] = { "Merciless Gladiator's Cleaver", 13, 200, 136, 70, 4, 71, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 2.6, sta = 27, wdps = 97.5 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2283, 0, 3 } } },
	[31966] = { "Merciless Gladiator's Decapitator", 17, 201, 136, 70, 4, 71, 0, 0, { ap = 84, crit = 42, hit = 18, speed = 3.6, sta = 55, wdps = 126.9 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[31967] = { "Merciless Gladiator's Dragonhide Gloves", 10, 402, 136, 70, 4, 1024, 0, 0, { agi = 19, armor = 324, int = 19, sp = 8, sta = 40, str = 34 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31968] = { "Merciless Gladiator's Dragonhide Helm", 1, 402, 136, 70, 4, 1024, 0, 0, { agi = 27, armor = 404, int = 20, sp = 27, sta = 52, str = 36 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31969] = { "Merciless Gladiator's Dragonhide Legguards", 7, 402, 136, 70, 4, 1024, 0, 0, { agi = 29, armor = 417, int = 26, sp = 12, sta = 49, str = 43 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31971] = { "Merciless Gladiator's Dragonhide Spaulders", 3, 402, 136, 70, 4, 1024, 0, 0, { agi = 21, armor = 377, int = 14, sp = 16, sta = 39, str = 30 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31972] = { "Merciless Gladiator's Dragonhide Tunic", 5, 402, 136, 70, 4, 1024, 0, 0, { agi = 22, armor = 498, int = 19, sp = 18, sta = 48, str = 37 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31973] = { "Merciless Gladiator's Dreadweave Gloves", 10, 401, 136, 70, 4, 256, 0, 0, { armor = 283, int = 25, sp = 36, sta = 45 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31974] = { "Merciless Gladiator's Dreadweave Hood", 1, 401, 136, 70, 4, 256, 0, 0, { armor = 395, int = 20, sp = 36, sta = 66 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31975] = { "Merciless Gladiator's Dreadweave Leggings", 7, 401, 136, 70, 4, 256, 0, 0, { armor = 410, int = 27, sp = 53, sta = 69 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31976] = { "Merciless Gladiator's Dreadweave Mantle", 3, 401, 136, 70, 4, 256, 0, 0, { armor = 311, int = 10, shit = 13, sp = 36, sta = 45 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31977] = { "Merciless Gladiator's Dreadweave Robe", 20, 401, 136, 70, 4, 256, 0, 0, { armor = 438, int = 18, sp = 44, sta = 69 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31978] = { "Merciless Gladiator's Endgame", 23, 400, 136, 70, 4, 1503, 0, 0, { int = 19, sp = 33, sta = 27 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31979] = { "Merciless Gladiator's Felweave Amice", 3, 401, 136, 70, 4, 256, 0, 0, { armor = 311, int = 10, scrit = 14, sp = 36, sta = 46 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31980] = { "Merciless Gladiator's Felweave Cowl", 1, 401, 136, 70, 4, 256, 0, 0, { armor = 395, int = 11, scrit = 18, sp = 42, sta = 60 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31981] = { "Merciless Gladiator's Felweave Handguards", 10, 401, 136, 70, 4, 256, 0, 0, { armor = 283, int = 15, scrit = 19, sp = 36, sta = 46 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31982] = { "Merciless Gladiator's Felweave Raiment", 20, 401, 136, 70, 4, 256, 0, 0, { armor = 438, int = 12, scrit = 30, sp = 35, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31983] = { "Merciless Gladiator's Felweave Trousers", 7, 401, 136, 70, 4, 256, 0, 0, { armor = 410, int = 20, scrit = 29, sp = 49, sta = 60 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31984] = { "Merciless Gladiator's Greatsword", 17, 208, 136, 70, 4, 7, 0, 0, { crit = 42, hit = 18, speed = 3.6, sta = 55, str = 42, wdps = 126.9 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[31985] = { "Merciless Gladiator's Hacker", 22, 200, 136, 70, 4, 71, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.5, sta = 27, wdps = 97.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31986] = { "Merciless Gladiator's Crossbow of the Phoenix", 26, 218, 136, 70, 4, 13, 0, 0, { crit = 15, rap = 26, speed = 3, sta = 21, wdps = 88.2 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[31987] = { "Merciless Gladiator's Kodohide Gloves", 10, 402, 136, 70, 4, 1024, 0, 0, { armor = 310, int = 31, mp5 = 9, sp = 39, sta = 39 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31988] = { "Merciless Gladiator's Kodohide Helm", 1, 402, 136, 70, 4, 1024, 0, 0, { armor = 390, int = 35, mp5 = 9, sp = 43, sta = 51 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31989] = { "Merciless Gladiator's Kodohide Legguards", 7, 402, 136, 70, 4, 1024, 0, 0, { armor = 417, int = 40, mp5 = 15, sp = 49, sta = 51 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31990] = { "Merciless Gladiator's Kodohide Spaulders", 3, 402, 136, 70, 4, 1024, 0, 0, { armor = 377, int = 21, mp5 = 5, sp = 27, sta = 39 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31991] = { "Merciless Gladiator's Kodohide Tunic", 5, 402, 136, 70, 4, 1024, 0, 0, { armor = 470, int = 31, mp5 = 9, sp = 42, sta = 48 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31992] = { "Merciless Gladiator's Lamellar Chestpiece", 5, 404, 136, 70, 4, 2, 0, 0, { armor = 1704, int = 27, scrit = 34, sp = 26, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31993] = { "Merciless Gladiator's Lamellar Gauntlets", 10, 404, 136, 70, 4, 2, 0, 0, { armor = 1065, int = 27, scrit = 26, sp = 32, sta = 40 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31995] = { "Merciless Gladiator's Lamellar Legguards", 7, 404, 136, 70, 4, 2, 0, 0, { armor = 1491, int = 25, scrit = 35, sp = 42, sta = 63 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31996] = { "Merciless Gladiator's Lamellar Shoulders", 3, 404, 136, 70, 4, 2, 0, 0, { armor = 1278, int = 20, scrit = 25, sp = 25, sta = 40 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[31997] = { "Merciless Gladiator's Lamellar Helm", 1, 404, 136, 70, 4, 2, 0, 0, { armor = 1385, int = 24, scrit = 24, sp = 39, sta = 63 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[31998] = { "Merciless Gladiator's Leather Gloves", 10, 402, 136, 70, 4, 8, 0, 0, { agi = 31, ap = 34, armor = 268, crit = 16, sta = 45 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[31999] = { "Merciless Gladiator's Leather Helm", 1, 402, 136, 70, 4, 8, 0, 0, { agi = 37, ap = 44, armor = 348, crit = 17, sta = 58 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32000] = { "Merciless Gladiator's Leather Legguards", 7, 402, 136, 70, 4, 8, 0, 0, { agi = 41, ap = 42, armor = 375, crit = 21, sta = 60 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32001] = { "Merciless Gladiator's Leather Spaulders", 3, 402, 136, 70, 4, 8, 0, 0, { agi = 32, ap = 24, armor = 321, crit = 24, sta = 45 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32002] = { "Merciless Gladiator's Leather Tunic", 5, 402, 136, 70, 4, 8, 0, 0, { agi = 37, ap = 40, armor = 428, crit = 13, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32003] = { "Merciless Gladiator's Left Ripper", 22, 213, 136, 70, 4, 1101, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.5, sta = 27, wdps = 97.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32004] = { "Merciless Gladiator's Linked Armor", 5, 403, 136, 70, 4, 64, 0, 0, { armor = 954, crit = 30, mp5 = 10, sta = 57, str = 31 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32005] = { "Merciless Gladiator's Linked Gauntlets", 10, 403, 136, 70, 4, 64, 0, 0, { armor = 596, crit = 29, sta = 45, str = 29 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32006] = { "Merciless Gladiator's Linked Helm", 1, 403, 136, 70, 4, 64, 0, 0, { armor = 775, crit = 28, sta = 60, str = 37 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32007] = { "Merciless Gladiator's Linked Leggings", 7, 403, 136, 70, 4, 64, 0, 0, { armor = 835, crit = 40, int = 29, sta = 60, str = 34 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32008] = { "Merciless Gladiator's Linked Spaulders", 3, 403, 136, 70, 4, 64, 0, 0, { armor = 715, crit = 24, mp5 = 8, sta = 48, str = 22 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32009] = { "Merciless Gladiator's Mail Armor", 5, 403, 136, 70, 4, 64, 0, 0, { armor = 954, int = 24, mp5 = 10, scrit = 25, sp = 37, sta = 48 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32010] = { "Merciless Gladiator's Mail Gauntlets", 10, 403, 136, 70, 4, 64, 0, 0, { armor = 596, int = 20, scrit = 25, sp = 35, sta = 42 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32011] = { "Merciless Gladiator's Mail Helm", 1, 403, 136, 70, 4, 64, 0, 0, { armor = 775, int = 19, scrit = 22, sp = 43, sta = 60 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32012] = { "Merciless Gladiator's Mail Leggings", 7, 403, 136, 70, 4, 64, 0, 0, { armor = 835, int = 29, mp5 = 10, scrit = 25, sp = 49, sta = 58 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32013] = { "Merciless Gladiator's Mail Spaulders", 3, 403, 136, 70, 4, 64, 0, 0, { armor = 715, int = 19, mp5 = 8, scrit = 20, sp = 26, sta = 39 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32014] = { "Merciless Gladiator's Maul", 17, 205, 136, 70, 4, 1091, 0, 0, { crit = 42, fap = 1010, hit = 18, speed = 2, sta = 55, str = 42, wdps = 70.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[32015] = { "Merciless Gladiator's Mooncloth Gloves", 10, 401, 136, 70, 4, 16, 0, 0, { armor = 283, int = 20, sp = 30, sta = 43 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32016] = { "Merciless Gladiator's Mooncloth Hood", 1, 401, 136, 70, 4, 16, 0, 0, { armor = 395, int = 18, sp = 32, sta = 66 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32017] = { "Merciless Gladiator's Mooncloth Leggings", 7, 401, 136, 70, 4, 16, 0, 0, { armor = 410, int = 20, mp5 = 15, sp = 39, sta = 63 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32018] = { "Merciless Gladiator's Mooncloth Mantle", 3, 401, 136, 70, 4, 16, 0, 0, { armor = 311, int = 18, sp = 26, sta = 43 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32019] = { "Merciless Gladiator's Mooncloth Robe", 20, 401, 136, 70, 4, 16, 0, 0, { armor = 438, int = 24, mp5 = 10, sp = 28, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32020] = { "Merciless Gladiator's Ornamented Chestguard", 5, 404, 136, 70, 4, 2, 0, 0, { armor = 1704, int = 33, scrit = 32, sp = 25, sta = 51 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32021] = { "Merciless Gladiator's Ornamented Gloves", 10, 404, 136, 70, 4, 2, 0, 0, { armor = 1065, int = 26, scrit = 25, sp = 34, sta = 40 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32022] = { "Merciless Gladiator's Ornamented Headcover", 1, 404, 136, 70, 4, 2, 0, 0, { armor = 1385, int = 30, scrit = 22, sp = 35, sta = 57 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32023] = { "Merciless Gladiator's Ornamented Legplates", 7, 404, 136, 70, 4, 2, 0, 0, { armor = 1491, int = 35, scrit = 36, sp = 43, sta = 55 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32024] = { "Merciless Gladiator's Ornamented Spaulders", 3, 404, 136, 70, 4, 2, 0, 0, { armor = 1278, int = 24, scrit = 25, sp = 23, sta = 36 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32025] = { "Merciless Gladiator's Painsaw", 17, 206, 136, 70, 4, 1031, 0, 0, { ap = 82, crit = 42, speed = 2.2, sta = 55, wdps = 126.8 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[32026] = { "Merciless Gladiator's Pummeler", 13, 204, 136, 70, 4, 1115, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 2.6, sta = 27, wdps = 97.5 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2283, 0, 3 } } },
	[32027] = { "Merciless Gladiator's Quickblade", 22, 207, 136, 70, 4, 399, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.5, sta = 27, wdps = 97.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32028] = { "Merciless Gladiator's Right Ripper", 21, 213, 136, 70, 4, 1101, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 2.6, sta = 27, wdps = 97.5 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2283, 0, 3 } } },
	[32029] = { "Merciless Gladiator's Ringmail Armor", 5, 403, 136, 70, 4, 64, 0, 0, { armor = 954, int = 26, mp5 = 9, scrit = 26, sp = 37, sta = 48 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32030] = { "Merciless Gladiator's Ringmail Gauntlets", 10, 403, 136, 70, 4, 64, 0, 0, { armor = 596, int = 20, scrit = 22, sp = 37, sta = 43 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32031] = { "Merciless Gladiator's Ringmail Helm", 1, 403, 136, 70, 4, 64, 0, 0, { armor = 775, int = 24, scrit = 21, sp = 40, sta = 60 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32032] = { "Merciless Gladiator's Ringmail Leggings", 7, 403, 136, 70, 4, 64, 0, 0, { armor = 835, int = 29, mp5 = 10, scrit = 25, sp = 48, sta = 58 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32033] = { "Merciless Gladiator's Ringmail Spaulders", 3, 403, 136, 70, 4, 64, 0, 0, { armor = 715, int = 20, mp5 = 8, scrit = 18, sp = 26, sta = 39 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Protector)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32034] = { "Merciless Gladiator's Satin Gloves", 10, 401, 136, 70, 4, 16, 0, 0, { armor = 283, int = 19, sp = 30, sta = 42 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32035] = { "Merciless Gladiator's Satin Hood", 1, 401, 136, 70, 4, 16, 0, 0, { armor = 395, int = 16, sp = 36, sta = 66 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32036] = { "Merciless Gladiator's Satin Leggings", 7, 401, 136, 70, 4, 16, 0, 0, { armor = 410, int = 27, sp = 51, sta = 66 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32037] = { "Merciless Gladiator's Satin Mantle", 3, 401, 136, 70, 4, 16, 0, 0, { armor = 311, int = 19, sp = 27, sta = 43 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32038] = { "Merciless Gladiator's Satin Robe", 20, 401, 136, 70, 4, 16, 0, 0, { armor = 438, int = 24, sp = 35, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32039] = { "Merciless Gladiator's Scaled Chestpiece", 5, 404, 136, 70, 4, 2, 0, 0, { armor = 1704, crit = 24, int = 27, sta = 54, str = 45 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Champion)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32040] = { "Merciless Gladiator's Scaled Gauntlets", 10, 404, 136, 70, 4, 2, 0, 0, { armor = 1065, crit = 17, int = 19, sta = 39, str = 41 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Champion)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32041] = { "Merciless Gladiator's Scaled Helm", 1, 404, 136, 70, 4, 2, 0, 0, { armor = 1385, crit = 18, int = 26, sta = 54, str = 51 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Champion)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32042] = { "Merciless Gladiator's Scaled Legguards", 7, 404, 136, 70, 4, 2, 0, 0, { armor = 1491, crit = 23, int = 23, sta = 60, str = 53 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Champion)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32043] = { "Merciless Gladiator's Scaled Shoulders", 3, 404, 136, 70, 4, 2, 0, 0, { armor = 1278, crit = 18, int = 18, sta = 39, str = 36 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Champion)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Conqueror)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32044] = { "Merciless Gladiator's Shanker", 13, 215, 136, 70, 4, 1501, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.8, sta = 27, wdps = 97.5 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2283, 0, 3 } } },
	[32045] = { "Merciless Gladiator's Shield Wall", 14, 406, 136, 70, 4, 67, 0, 0, { armor = 5727, bv = 152, sta = 48 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32046] = { "Merciless Gladiator's Shiv", 22, 215, 136, 70, 4, 1501, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 1.4, sta = 27, wdps = 97.5 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32047] = { "Merciless Gladiator's Silk Amice", 3, 401, 136, 70, 4, 128, 0, 0, { armor = 171, int = 15, scrit = 14, sp = 36, sta = 46 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Hero)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32048] = { "Merciless Gladiator's Silk Cowl", 1, 401, 136, 70, 4, 128, 0, 0, { armor = 185, int = 26, scrit = 20, sp = 42, sta = 52 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Hero)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32049] = { "Merciless Gladiator's Silk Handguards", 10, 401, 136, 70, 4, 128, 0, 0, { armor = 143, int = 20, scrit = 19, sp = 36, sta = 46 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Hero)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32050] = { "Merciless Gladiator's Silk Raiment", 20, 401, 136, 70, 4, 128, 0, 0, { armor = 228, int = 21, scrit = 30, sp = 35, sta = 57 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Hero)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32051] = { "Merciless Gladiator's Silk Trousers", 7, 401, 136, 70, 4, 128, 0, 0, { armor = 200, int = 36, scrit = 29, sp = 49, sta = 52 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Hero)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32052] = { "Merciless Gladiator's Slicer", 13, 207, 136, 70, 4, 399, 0, 0, { ap = 30, crit = 19, hit = 10, speed = 2.6, sta = 27, wdps = 97.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2283, 0, 3 } } },
	[32053] = { "Merciless Gladiator's Spellblade", 21, 215, 136, 70, 4, 1501, 0, 0, { int = 18, shit = 15, sp = 225, speed = 1.6, sta = 27, wdps = 41.2 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 3 } } },
	[32054] = { "Merciless Gladiator's War Edge", 25, 216, 136, 70, 4, 13, 0, 0, { ap = 28, crit = 16, speed = 1.3, sta = 21, wdps = 87.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 870, 0, 3 } } },
	[32055] = { "Merciless Gladiator's War Staff", 17, 210, 136, 70, 4, 1493, 0, 0, { int = 42, scrit = 42, shit = 24, sp = 225, speed = 2, sta = 55, wdps = 70.7 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3261, 0, 3 } } },
	[32056] = { "Merciless Gladiator's Wyrmhide Gloves", 10, 402, 136, 70, 4, 1024, 0, 0, { armor = 310, int = 21, mp5 = 8, sp = 40, sta = 39 }, { { "D", 548, 0.667, "Leotheras the Blind (Gloves of the Vanquished Defender)" }, { "D", 534, 0.667, "Azgalor (Gloves of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32057] = { "Merciless Gladiator's Wyrmhide Helm", 1, 402, 136, 70, 4, 1024, 0, 0, { armor = 390, int = 26, mp5 = 10, sp = 49, sta = 51 }, { { "D", 548, 0.667, "Lady Vashj (Helm of the Vanquished Defender)" }, { "D", 534, 0.667, "Archimonde (Helm of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32058] = { "Merciless Gladiator's Wyrmhide Legguards", 7, 402, 136, 70, 4, 1024, 0, 0, { armor = 431, int = 31, mp5 = 15, sp = 56, sta = 51 }, { { "D", 548, 0.667, "Fathom-Lord Karathress (Leggings of the Vanquished Defender)" }, { "D", 564, 0.333, "Veras Darkshadow (Leggings of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32059] = { "Merciless Gladiator's Wyrmhide Spaulders", 3, 402, 136, 70, 4, 1024, 0, 0, { armor = 363, int = 17, mp5 = 5, sp = 33, sta = 39 }, { { "D", 550, 0.667, "Void Reaver (Pauldrons of the Vanquished Defender)" }, { "D", 564, 0.667, "Mother Shahraz (Pauldrons of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1304, 0, 3 } } },
	[32060] = { "Merciless Gladiator's Wyrmhide Tunic", 5, 402, 136, 70, 4, 1024, 0, 0, { armor = 470, int = 24, mp5 = 8, sp = 49, sta = 48 }, { { "D", 550, 0.667, "Kael'thas Sunstrider (Chestguard of the Vanquished Defender)" }, { "D", 564, 0.667, "Illidan Stormrage (Chestguard of the Forgotten Vanquisher)" }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[32072] = { "Gauntlets of Dissension", 10, 404, 110, 70, 4, 3, 0, 0, { agi = 23, armor = 868, def = 24, sta = 36, str = 24 }, { { "D", 10553, 0.25, "Warp Splinter" } } },
	[32073] = { "Spaulders of Dementia", 3, 404, 110, 70, 4, 3, 0, 0, { agi = 24, armor = 1042, def = 23, sta = 34, str = 25 }, { { "D", 10556, 0.25, "Talon King Ikiss" } } },
	[32076] = { "Handguards of the Steady", 10, 403, 110, 70, 4, 71, 0, 0, { agi = 29, ap = 54, armor = 486, int = 21, sta = 22 }, { { "D", 10554, 0.25, "Pathaleon the Calculator" } } },
	[32077] = { "Wrath Infused Gauntlets", 10, 403, 110, 70, 4, 71, 0, 0, { armor = 486, int = 28, mp5 = 6, sp = 33, sta = 34 }, { { "C", 10543, 0.25, "Reinforced Fel Iron Chest" }, { "C", 543, 0.25, "Reinforced Fel Iron Chest" } } },
	[32078] = { "Pauldrons of Wild Magic", 3, 403, 110, 70, 4, 71, 0, 0, { armor = 583, int = 28, scrit = 23, sp = 33, sta = 21 }, { { "D", 10547, 0.25, "Quagmirran" } } },
	[32080] = { "Mantle of Shadowy Embrace", 3, 402, 110, 70, 4, 1103, 0, 0, { agi = 39, ap = 34, armor = 262, sta = 33 }, { { "D", 10542, 0.25, "Keli'dan the Breaker" } } },
	[32081] = { "Eye of the Stalker", 11, 400, 110, 70, 4, 1503, 0, 1, { ap = 60, sta = 31 }, { { "D", 10546, 0.25, "The Black Stalker" } } },
	[32082] = { "The Fel Barrier", 14, 406, 110, 70, 4, 67, 0, 0, { armor = 4668, bv = 115, sta = 30 }, { { "D", 10557, 0.25, "Nexus-Prince Shaffar" } } },
	[32083] = { "Faceguard of Determination", 1, 404, 110, 70, 4, 3, 0, 0, { armor = 1129, block = 24, def = 32, dodge = 24, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32084] = { "Helmet of the Steadfast Champion", 1, 404, 110, 70, 4, 3, 0, 0, { armor = 1129, int = 24, mp5 = 13, sp = 37, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32085] = { "Warpstalker Helm", 1, 403, 110, 70, 4, 71, 0, 0, { agi = 24, ap = 48, armor = 632, int = 32, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32086] = { "Storm Master's Helmet", 1, 403, 110, 70, 4, 71, 0, 0, { armor = 632, int = 32, scrit = 24, sp = 37, sta = 24 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32087] = { "Mask of the Deceiver", 1, 402, 110, 70, 4, 1103, 0, 0, { agi = 32, ap = 64, armor = 283, hit = 16, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32088] = { "Cowl of Beastly Rage", 1, 402, 110, 70, 4, 1103, 0, 0, { agi = 26, armor = 423, int = 20, sta = 27, str = 29 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32089] = { "Mana-Binders Cowl", 1, 401, 110, 70, 4, 1503, 0, 1, { armor = 151, int = 29, scrit = 15, sp = 34, sta = 38 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32090] = { "Cowl of Naaru Blessings", 1, 401, 110, 70, 4, 1503, 0, 1, { armor = 151, int = 29, sp = 35, spi = 23, sta = 28 }, { { "V", "G'eras", 0, 0, 0, 8, 50 } } },
	[32232] = { "Eternium Shell Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, def = 24, dodge = 26, sta = 52 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32234] = { "Fists of Mukoa", 10, 403, 141, 70, 4, 71, 0, 0, { agi = 25, ap = 76, armor = 617, haste = 37, int = 17, sta = 24 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32235] = { "Cursed Vision of Sargeras", 1, 402, 151, 70, 4, 1103, 0, 0, { agi = 39, ap = 108, armor = 385, crit = 38, hit = 21, sta = 46 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32236] = { "Rising Tide", 13, 200, 141, 70, 4, 71, 0, 1, { ap = 44, hit = 21, speed = 2.6, sta = 33, wdps = 100.2 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32237] = { "The Maelstrom's Fury", 21, 215, 141, 70, 4, 1501, 0, 0, { int = 21, scrit = 22, sp = 236, speed = 1.8, sta = 33, wdps = 41.3 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32238] = { "Ring of Calming Waves", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 27, scrit = 24, sp = 34, sta = 19 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32239] = { "Slippers of the Seacaller", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 18, scrit = 29, sp = 44, spi = 18, sta = 25 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32240] = { "Guise of the Tidal Lurker", 1, 402, 141, 70, 4, 1103, 0, 0, { armor = 360, int = 35, mp5 = 19, sp = 55, sta = 39 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32241] = { "Helm of Soothing Currents", 1, 403, 141, 70, 4, 71, 0, 0, { armor = 803, int = 42, mp5 = 13, sp = 62, sta = 40 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32242] = { "Boots of Oceanic Fury", 8, 403, 141, 70, 4, 71, 0, 0, { armor = 679, int = 36, scrit = 26, sp = 55, sta = 28 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32243] = { "Pearl Inlaid Boots", 8, 404, 141, 70, 4, 3, 0, 0, { armor = 1213, int = 27, mp5 = 10, scrit = 28, sp = 44, sta = 37 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32245] = { "Tide-stomper's Greaves", 8, 404, 141, 70, 4, 3, 0, 0, { armor = 1213, def = 19, dodge = 29, sp = 30, sta = 56 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32247] = { "Ring of Captured Storms", 11, 400, 141, 70, 4, 1503, 0, 1, { scrit = 29, shit = 19, sp = 42 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32248] = { "Halberd of Desolation", 17, 206, 141, 70, 4, 1031, 0, 0, { agi = 51, ap = 100, hit = 30, speed = 3.5, sta = 57, wdps = 130.4 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32250] = { "Pauldrons of Abyssal Fury", 3, 404, 141, 70, 4, 3, 0, 0, { armor = 1324, def = 28, dodge = 36, sta = 72 }, { { "D", 564, 0.167, "Supremus" } } },
	[32251] = { "Wraps of Precise Flight", 9, 403, 141, 70, 4, 71, 0, 0, { agi = 18, ap = 58, armor = 432, crit = 19, int = 20, sta = 28 }, { { "D", 564, 0.167, "Supremus" } } },
	[32252] = { "Nether Shadow Tunic", 5, 402, 141, 70, 4, 1103, 0, 0, { agi = 36, ap = 86, armor = 444, hit = 35, sta = 52 }, { { "D", 564, 0.167, "Supremus" } } },
	[32253] = { "Legionkiller", 26, 218, 141, 70, 4, 13, 0, 0, { agi = 21, speed = 2.9, sta = 30, wdps = 90.7 }, { { "D", 564, 0.167, "Supremus" } } },
	[32254] = { "The Brutalizer", 13, 200, 141, 70, 4, 71, 0, 0, { def = 22, exp = 21, speed = 1.6, sta = 33, wdps = 100.3 }, { { "D", 564, 0.167, "Supremus" } } },
	[32255] = { "Felstone Bulwark", 14, 406, 141, 70, 4, 67, 0, 0, { armor = 5930, bv = 160, int = 21, scrit = 27, sp = 34, sta = 28 }, { { "D", 564, 0.167, "Supremus" } } },
	[32256] = { "Waistwrap of Infinity", 6, 401, 141, 70, 4, 1503, 0, 0, { armor = 133, int = 22, shaste = 32, sp = 56, sta = 31 }, { { "D", 564, 0.143, "Supremus" } } },
	[32258] = { "Naturalist's Preserving Cinch", 6, 403, 141, 70, 4, 71, 0, 0, { armor = 556, int = 30, shaste = 37, sp = 44, sta = 29 }, { { "D", 564, 0.143, "Supremus" } } },
	[32259] = { "Bands of the Coming Storm", 9, 403, 141, 70, 4, 71, 0, 0, { armor = 432, int = 28, scrit = 21, sp = 34, sta = 28 }, { { "D", 564, 0.143, "Supremus" } } },
	[32260] = { "Choker of Endless Nightmares", 2, 400, 141, 70, 4, 1503, 0, 0, { ap = 72, crit = 27, hit = 21 }, { { "D", 564, 0.143, "Supremus" } } },
	[32261] = { "Band of the Abyssal Lord", 11, 400, 141, 70, 4, 1503, 0, 1, { def = 27, hit = 21, sta = 53 }, { { "D", 564, 0.143, "Supremus" } } },
	[32262] = { "Syphon of the Nathrezim", 13, 204, 141, 70, 4, 1115, 0, 0, { ap = 50, speed = 2.8, wdps = 100.2 }, { { "D", 564, 0.143, "Supremus" } } },
	[32263] = { "Praetorian's Legguards", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, dodge = 35, hit = 18, parry = 43, sta = 75 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32264] = { "Shoulders of the Hidden Predator", 3, 403, 141, 70, 4, 71, 0, 0, { agi = 38, ap = 76, armor = 741, crit = 26, sta = 37 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32265] = { "Shadow-walker's Cord", 6, 402, 141, 70, 4, 1103, 0, 0, { agi = 27, ap = 76, armor = 249, haste = 37, sta = 38 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32266] = { "Ring of Deceitful Intent", 11, 400, 141, 70, 4, 1503, 0, 1, { agi = 21, ap = 58, hit = 19, sta = 42 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32267] = { "Boots of the Resilient", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, block = 25, def = 25, sta = 51 }, { { "D", 550, 0.2, "High Astromancer Solarian" } } },
	[32268] = { "Myrmidon's Treads", 8, 404, 141, 70, 4, 3, 0, 0, { armor = 1213, def = 30, dodge = 26, hit = 17, sta = 56 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32269] = { "Messenger of Fate", 13, 215, 141, 70, 4, 1501, 0, 0, { agi = 22, ap = 44, speed = 1.4, sta = 31, wdps = 100.4 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32270] = { "Focused Mana Bindings", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 20, shit = 19, sp = 42, sta = 27 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32271] = { "Kilt of Immortal Nature", 7, 402, 141, 70, 4, 1103, 0, 0, { armor = 388, int = 42, mp5 = 13, sp = 62, sta = 40 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32273] = { "Amice of Brilliant Light", 3, 401, 141, 70, 4, 1503, 0, 0, { armor = 177, int = 27, sp = 44, spi = 37, sta = 38 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32275] = { "Spiritwalker Gauntlets", 10, 403, 141, 70, 4, 71, 0, 0, { armor = 617, int = 27, shaste = 37, sp = 44, sta = 38 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32276] = { "Flashfire Girdle", 6, 403, 141, 70, 4, 71, 0, 0, { armor = 556, int = 26, scrit = 18, shaste = 37, sp = 44, sta = 27 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32278] = { "Grips of Silent Justice", 10, 404, 141, 70, 4, 3, 0, 0, { armor = 1103, arp = 25, hit = 15, sta = 37, str = 40 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32279] = { "The Seeker's Wristguards", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, block = 28, def = 21, sp = 22, sta = 43 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32280] = { "Gauntlets of Enforcement", 10, 404, 141, 70, 4, 3, 0, 0, { armor = 1103, bv = 72, def = 32, exp = 21, sta = 70 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32323] = { "Shadowmoon Destroyer's Drape", 16, 401, 141, 70, 4, 1503, 0, 0, { ap = 72, armor = 118, crit = 24, hit = 17, sta = 24 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32324] = { "Insidious Bands", 9, 402, 141, 70, 4, 1103, 0, 0, { agi = 28, ap = 58, armor = 194, hit = 12, sta = 28 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32325] = { "Rifle of the Stoic Guardian", 26, 203, 141, 70, 4, 13, 0, 0, { dodge = 20, speed = 1.9, sta = 31, wdps = 90.5 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32326] = { "Twisted Blades of Zarak", 25, 216, 141, 70, 4, 13, 0, 0, { agi = 23, crit = 16, speed = 1.4, wdps = 90.4 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32327] = { "Robe of the Shadow Council", 20, 401, 141, 70, 4, 1503, 0, 0, { armor = 236, int = 36, scrit = 28, sp = 73, spi = 26, sta = 37 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32328] = { "Botanist's Gloves of Growth", 10, 402, 141, 70, 4, 1103, 0, 0, { armor = 277, int = 21, shaste = 37, sp = 44, sta = 22 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32329] = { "Cowl of Benevolence", 1, 401, 141, 70, 4, 1503, 0, 0, { armor = 192, int = 27, sp = 62, spi = 42, sta = 39 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32331] = { "Cloak of the Illidari Council", 16, 401, 141, 70, 4, 1503, 0, 0, { armor = 118, int = 16, scrit = 25, sp = 42, sta = 24 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32332] = { "Torch of the Damned", 17, 205, 141, 70, 4, 1091, 0, 0, { crit = 38, haste = 50, speed = 3.8, sta = 45, str = 51, wdps = 130.4 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32333] = { "Girdle of Stability", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, bv = 112, def = 19, dodge = 18, sta = 56 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32334] = { "Vest of Mounting Assault", 5, 403, 141, 70, 4, 71, 0, 0, { agi = 58, ap = 116, armor = 988, int = 18, sta = 27 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32335] = { "Unstoppable Aggressor's Ring", 11, 400, 141, 70, 4, 1503, 0, 1, { crit = 30, sta = 28, str = 36 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32336] = { "Black Bow of the Betrayer", 15, 202, 151, 70, 4, 13, 0, 0, { ap = 26, speed = 3, wdps = 95.8 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32337] = { "Shroud of Forgiveness", 16, 401, 141, 70, 4, 1503, 0, 0, { armor = 118, int = 19, sp = 42, spi = 20, sta = 27 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32338] = { "Blood-cursed Shoulderpads", 3, 401, 141, 70, 4, 1503, 0, 0, { armor = 177, int = 19, scrit = 25, shit = 18, sp = 55, sta = 25 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32339] = { "Belt of Primal Majesty", 6, 402, 141, 70, 4, 1103, 0, 0, { armor = 249, int = 29, shaste = 37, sp = 44, sta = 34 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32340] = { "Garments of Temperance", 20, 401, 141, 70, 4, 1503, 0, 0, { armor = 236, int = 34, mp5 = 25, sp = 62, sta = 51 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32341] = { "Leggings of Divine Retribution", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, arp = 50, crit = 35, sta = 51, str = 51 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32342] = { "Girdle of Mighty Resolve", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, block = 25, bv = 75, def = 26, sp = 30, sta = 56 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32343] = { "Wand of Prismatic Focus", 26, 219, 141, 70, 4, 400, 0, 0, { shit = 13, sp = 25, speed = 1.5, sta = 21, wdps = 184.3 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32344] = { "Staff of Immaculate Recovery", 17, 210, 141, 70, 4, 1493, 0, 0, { int = 51, mp5 = 18, sp = 236, speed = 3.2, spi = 35, sta = 73, wdps = 71.5 }, { { "D", 564, 0.143, "Gurtogg Bloodboil" } } },
	[32345] = { "Dreadboots of the Legion", 8, 404, 141, 70, 4, 3, 0, 0, { armor = 1213, crit = 30, hit = 18, sta = 40, str = 38 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32346] = { "Boneweave Girdle", 6, 403, 141, 70, 4, 71, 0, 0, { agi = 38, ap = 76, armor = 556, crit = 24, hit = 17, int = 26 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32347] = { "Grips of Damnation", 10, 402, 141, 70, 4, 1103, 0, 0, { agi = 27, ap = 76, armor = 277, haste = 37, sta = 38 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32348] = { "Soul Cleaver", 17, 201, 141, 70, 4, 71, 0, 0, { arp = 45, speed = 3.7, sta = 63, str = 65, wdps = 130.4 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32349] = { "Translucent Spellthread Necklace", 2, 400, 141, 70, 4, 1503, 0, 0, { scrit = 24, shit = 15, sp = 46 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32350] = { "Touch of Inspiration", 23, 400, 141, 70, 4, 1503, 0, 0, { int = 21, mp5 = 15, sp = 34, sta = 24 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32351] = { "Elunite Empowered Bracers", 9, 402, 141, 70, 4, 1103, 0, 0, { armor = 194, int = 22, mp5 = 8, shit = 19, sp = 34, sta = 27 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32352] = { "Naturewarden's Treads", 8, 402, 141, 70, 4, 1103, 0, 0, { armor = 305, int = 18, mp5 = 9, scrit = 26, sp = 44, sta = 39 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32353] = { "Gloves of Unfailing Faith", 10, 401, 141, 70, 4, 1503, 0, 0, { armor = 148, int = 33, mp5 = 14, sp = 40, sta = 25 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32354] = { "Crown of Empowered Fate", 1, 404, 141, 70, 4, 3, 0, 0, { armor = 1434, int = 27, scrit = 42, sp = 62, sta = 39 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32361] = { "Blind-Seers Icon", 23, 400, 141, 70, 4, 1503, 0, 0, { int = 16, shit = 24, sp = 42, sta = 25 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32362] = { "Pendant of Titans", 2, 400, 141, 70, 4, 1503, 0, 0, { def = 21, dodge = 25, hit = 20, sta = 43 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32363] = { "Naaru-Blessed Life Rod", 26, 219, 141, 70, 4, 400, 0, 0, { int = 12, sp = 20, speed = 1.5, spi = 16, sta = 12, wdps = 184.3 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32365] = { "Heartshatter Breastplate", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, crit = 44, hit = 30, sta = 45, str = 63 }, { { "D", 564, 0.167, "Mother Shahraz" } } },
	[32366] = { "Shadowmaster's Boots", 8, 402, 141, 70, 4, 1103, 0, 0, { agi = 30, ap = 76, armor = 305, crit = 17, sta = 38 }, { { "D", 564, 0.167, "Mother Shahraz" } } },
	[32367] = { "Leggings of Devastation", 7, 401, 141, 70, 4, 1503, 0, 0, { armor = 207, int = 42, shit = 26, sp = 60, sta = 40 }, { { "D", 564, 0.167, "Mother Shahraz" } } },
	[32369] = { "Blade of Savagery", 13, 207, 141, 70, 4, 399, 0, 0, { ap = 44, crit = 22, hit = 15, speed = 1.4, sta = 19, wdps = 100.4 }, { { "D", 564, 0.167, "Mother Shahraz" } } },
	[32370] = { "Nadina's Pendant of Purity", 2, 400, 141, 70, 4, 1503, 0, 0, { int = 14, mp5 = 10, scrit = 19, sp = 42, sta = 16 }, { { "D", 564, 0.167, "Mother Shahraz" } } },
	[32373] = { "Helm of the Illidari Shatterer", 1, 404, 141, 70, 4, 3, 0, 0, { armor = 1434, crit = 42, hit = 34, sta = 29, str = 51 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32374] = { "Zhar'doom, Greatstaff of the Devourer", 17, 210, 151, 70, 4, 1493, 0, 0, { int = 47, scrit = 36, shaste = 55, sp = 259, speed = 3.2, sta = 70, wdps = 73.2 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32375] = { "Bulwark of Azzinoth", 14, 406, 151, 70, 4, 67, 0, 0, { armor = 6336, bv = 174, def = 29, sta = 60 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32376] = { "Forest Prowler's Helm", 1, 403, 141, 70, 4, 71, 0, 0, { agi = 42, ap = 100, armor = 803, crit = 20, int = 28, sta = 29 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32377] = { "Mantle of Darkness", 3, 402, 141, 70, 4, 1103, 0, 0, { ap = 94, armor = 333, crit = 33, hit = 22, sta = 34 }, { { "D", 564, 0.143, "High Warlord Naj'entus" } } },
	[32401] = { "Shadesteel Girdle", 6, 404, 130, 70, 4, 3, 0, 0, { armor = 918, sta = 40 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe sold by Okuno (Friendly)", 0 } } },
	[32402] = { "Shadesteel Sabots", 8, 404, 130, 70, 4, 3, 0, 0, { armor = 1122, sta = 40 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe sold by Okuno (Honored)", 0 } } },
	[32403] = { "Shadesteel Bracers", 9, 404, 130, 70, 4, 3, 0, 0, { armor = 714, sta = 30 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe sold by Okuno (Friendly)", 0 } } },
	[32404] = { "Shadesteel Greaves", 7, 404, 130, 70, 4, 3, 0, 0, { armor = 1428, sta = 54 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe sold by Okuno (Honored)", 0 } } },
	[32420] = { "Night's End", 16, 401, 130, 70, 4, 1503, 0, 0, { armor = 109, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 375, 10, "recipe sold by Okuno (Honored)", 0 } } },
	[32450] = { "Gladiator's Gavel", 21, 204, 123, 70, 4, 1115, 0, 0, { int = 18, sp = 199, speed = 1.6, sta = 28, wdps = 41.4 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 2 } } },
	[32451] = { "Gladiator's Salvation", 21, 204, 123, 70, 4, 1115, 0, 0, { int = 18, sp = 199, speed = 1.6, sta = 28, wdps = 41.4 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 2 } } },
	[32452] = { "Gladiator's Reprieve", 23, 400, 123, 70, 4, 1503, 0, 0, { int = 14, sp = 19, sta = 21 }, { { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 1 }, { "P", "Vixton Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 2 } } },
	[32461] = { "Furious Gizmatic Goggles", 1, 404, 127, 62, 4, 3, 0, 0, { armor = 1296, crit = 38, hit = 13, sta = 28, str = 48 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32471] = { "Shard of Azzinoth", 13, 215, 151, 70, 4, 1501, 0, 1, { ap = 64, speed = 1.9, wdps = 106.1 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32473] = { "Tankatronic Goggles", 1, 404, 127, 62, 4, 3, 0, 0, { armor = 1296, def = 38, dodge = 22, hit = 13, sta = 67 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32474] = { "Surestrike Goggles v2.0", 1, 403, 127, 62, 4, 71, 0, 0, { ap = 96, armor = 726, crit = 38, hit = 13, sta = 28 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32475] = { "Living Replicator Specs", 1, 403, 127, 62, 4, 71, 0, 0, { armor = 726, int = 38, mp5 = 11, sp = 56, sta = 14 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32476] = { "Gadgetstorm Goggles", 1, 403, 127, 62, 4, 71, 0, 0, { armor = 726, scrit = 40, shit = 12, sp = 55, sta = 28 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32478] = { "Deathblow X11 Goggles", 1, 402, 127, 62, 4, 1103, 0, 0, { agi = 48, ap = 76, armor = 326, hit = 11, sta = 28 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32479] = { "Wonderheal XT40 Shades", 1, 402, 127, 62, 4, 1103, 0, 0, { armor = 326, int = 38, sp = 56, spi = 22, sta = 15 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32480] = { "Magnified Moon Specs", 1, 402, 127, 62, 4, 1103, 0, 0, { armor = 326, int = 24, scrit = 41, sp = 50, sta = 22 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32483] = { "The Skull of Gul'dan", 12, 400, 151, 70, 4, 1503, 0, 1, { shit = 25, sp = 55 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32488] = { "Ashtongue Talisman of Insight", 12, 400, 141, 0, 4, 128, 0, 1, {  }, { { "V", "Okuno <Ashtongue Deathsworn Quartermaster>", 288156, 1012, 7, 10 } } },
	[32494] = { "Destruction Holo-gogs", 1, 401, 127, 62, 4, 1503, 0, 0, { armor = 174, int = 24, scrit = 29, sp = 64, sta = 22 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32495] = { "Powerheal 4000 Lens", 1, 401, 127, 62, 4, 1503, 0, 0, { armor = 174, int = 38, sp = 54, spi = 28, sta = 14 }, { { "X", "Crafted: Engineering", 202, 350, 8, "from a trainer", 0, 1 } }, 202, 350 },
	[32496] = { "Memento of Tyrande", 12, 400, 151, 70, 4, 1503, 0, 1, { sp = 62 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32497] = { "Stormrage Signet Ring", 11, 400, 151, 70, 4, 1503, 0, 1, { ap = 66, arp = 18, hit = 30, sta = 33 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32500] = { "Crystal Spire of Karabor", 21, 204, 151, 70, 4, 1115, 0, 0, { int = 15, mp5 = 8, sp = 259, speed = 1.8, sta = 22, wdps = 41 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32501] = { "Shadowmoon Insignia", 12, 400, 141, 70, 4, 1503, 0, 1, { def = 36, dodge = 32 }, { { "D", 564, 0.167, "Gurtogg Bloodboil" } } },
	[32505] = { "Madness of the Betrayer", 12, 400, 141, 70, 4, 1503, 0, 1, { ap = 84, hit = 20 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32510] = { "Softstep Boots of Tracking", 8, 403, 141, 70, 4, 71, 0, 0, { agi = 27, ap = 76, armor = 679, crit = 26, hit = 17, int = 29 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32512] = { "Girdle of Lordaeron's Fallen", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, int = 32, shaste = 38, sp = 37, sta = 32 }, { { "D", 564, 0.167, "Teron Gorefiend" } } },
	[32513] = { "Wristbands of Divine Influence", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 21, sp = 33, spi = 28, sta = 24 }, { { "D", 564, 0.143, "Shade of Akama" } } },
	[32515] = { "Wristguards of Determination", 9, 404, 128, 70, 4, 3, 0, 0, { armor = 703, block = 13, def = 24, dodge = 19, sta = 37 }, { { "D", 550, 0.143, "Void Reaver" } } },
	[32516] = { "Wraps of Purification", 9, 401, 128, 70, 4, 1503, 0, 0, { armor = 94, int = 25, mp5 = 9, sp = 28, sta = 24 }, { { "D", 548, 0.167, "Hydross the Unstable" } } },
	[32517] = { "The Wavemender's Mantle", 3, 403, 141, 70, 4, 71, 0, 0, { armor = 741, int = 26, mp5 = 19, sp = 44, sta = 37 }, { { "D", 564, 0.154, "Essence of Anger" } } },
	[32518] = { "Veil of Turning Leaves", 3, 402, 141, 70, 4, 1103, 0, 0, { armor = 333, int = 29, sp = 44, spi = 38, sta = 29 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32519] = { "Belt of Divine Guidance", 6, 401, 141, 70, 4, 1503, 0, 0, { armor = 133, int = 24, sp = 39, spi = 32, sta = 35 }, { { "D", 564, 0.167, "High Nethermancer Zerevor" } } },
	[32521] = { "Faceplate of the Impenetrable", 1, 404, 151, 70, 4, 3, 0, 0, { armor = 1532, block = 29, bv = 90, def = 30, dodge = 38, sta = 82 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32524] = { "Shroud of the Highborne", 16, 401, 151, 70, 4, 1503, 0, 0, { armor = 126, int = 23, shaste = 32, sp = 36, sta = 24 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32525] = { "Cowl of the Illidari High Lord", 1, 401, 151, 70, 4, 1503, 0, 0, { armor = 205, int = 31, scrit = 47, shit = 21, sp = 64, sta = 33 }, { { "D", 564, 0.167, "Illidan Stormrage" } } },
	[32526] = { "Band of Devastation", 11, 400, 151, 70, 4, 1503, 0, 0, { ap = 66, haste = 31, sta = 44 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32527] = { "Ring of Ancient Knowledge", 11, 400, 151, 70, 4, 1503, 0, 0, { int = 20, shaste = 31, sp = 39, sta = 30 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32528] = { "Blessed Band of Karabor", 11, 400, 151, 70, 4, 1503, 0, 0, { int = 20, mp5 = 8, shaste = 30, sp = 39, sta = 20 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32538] = { "Skywitch's Drape", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, int = 15, sp = 30 }, { { "V", "Grella <Skyguard Quartermaster>", 137691, 1031, 6, 8 } } },
	[32539] = { "Skyguard's Drape", 16, 401, 115, 70, 3, 1503, 0, 0, { agi = 15, ap = 52, armor = 78 }, { { "V", "Grella <Skyguard Quartermaster>", 138166, 1031, 6, 8 } } },
	[32568] = { "Swiftsteel Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, haste = 27, sta = 32, str = 35 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32570] = { "Swiftsteel Shoulders", 3, 404, 141, 70, 4, 3, 0, 0, { armor = 1324, haste = 35, hit = 19, sta = 29, str = 47 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32571] = { "Dawnsteel Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, int = 23, shaste = 28, sp = 34, sta = 21 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32573] = { "Dawnsteel Shoulders", 3, 404, 141, 70, 4, 3, 0, 0, { armor = 1324, int = 28, shaste = 38, sp = 43, sta = 31 }, { { "X", "Crafted: Blacksmithing", 164, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32574] = { "Bindings of Lightning Reflexes", 9, 403, 141, 70, 4, 71, 0, 0, { agi = 21, ap = 56, armor = 432, haste = 27, int = 16, sta = 15 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32575] = { "Shoulders of Lightning Reflexes", 3, 403, 141, 70, 4, 71, 0, 0, { agi = 27, ap = 74, armor = 741, haste = 37, int = 21, sta = 19 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32577] = { "Living Earth Bindings", 9, 403, 141, 70, 4, 71, 0, 0, { armor = 432, int = 20, shaste = 28, sp = 34, sta = 27 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32579] = { "Living Earth Shoulders", 3, 403, 141, 70, 4, 71, 0, 0, { armor = 741, int = 28, shaste = 37, sp = 46, sta = 32 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32580] = { "Swiftstrike Bracers", 9, 402, 141, 70, 4, 1103, 0, 0, { agi = 20, ap = 50, armor = 194, haste = 27, sta = 34 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32581] = { "Swiftstrike Shoulders", 3, 402, 141, 70, 4, 1103, 0, 0, { agi = 29, ap = 74, armor = 333, haste = 38, sta = 34 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32582] = { "Bracers of Renewed Life", 9, 402, 141, 70, 4, 1103, 0, 0, { armor = 194, int = 20, shaste = 28, sp = 34, sta = 26 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32583] = { "Shoulderpads of Renewed Life", 3, 402, 141, 70, 4, 1103, 0, 0, { armor = 333, int = 29, shaste = 38, sp = 43, sta = 34 }, { { "X", "Crafted: Leatherworking", 165, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32584] = { "Swiftheal Wraps", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 22, shaste = 28, sp = 34, sta = 24 }, { { "X", "Crafted: Tailoring", 197, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32585] = { "Swiftheal Mantle", 3, 401, 141, 70, 4, 1503, 0, 0, { armor = 177, int = 16, shaste = 27, sp = 44, spi = 28, sta = 21 }, { { "X", "Crafted: Tailoring", 197, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32586] = { "Bracers of Nimble Thought", 9, 401, 141, 70, 4, 1503, 0, 0, { armor = 103, int = 20, shaste = 28, sp = 34, sta = 27 }, { { "X", "Crafted: Tailoring", 197, 375, 10, "recipe drops in Black Temple", 564 } } },
	[32587] = { "Mantle of Nimble Thought", 3, 401, 141, 70, 4, 1503, 0, 0, { armor = 177, int = 26, shaste = 38, sp = 44, sta = 37 }, { { "X", "Crafted: Tailoring", 197, 375, 10, "recipe drops in Black Temple", 564, 1 } } },
	[32589] = { "Hellfire-Encased Pendant", 2, 400, 141, 70, 4, 1503, 0, 1, { fire = 51, int = 17, scrit = 24, spi = 12, sta = 16 }, { { "D", 564, 0.013, "Leviathan, Coilskar Wrangler" } } },
	[32590] = { "Nethervoid Cloak", 16, 401, 141, 70, 4, 1503, 0, 0, { armor = 118, int = 18, shadow = 53, shit = 18, sta = 27 }, { { "D", 564, 0.072, "Coilskar General, Aqueous Surger, Coilskar Sea-Caller and others" } } },
	[32591] = { "Choker of Serrated Blades", 2, 400, 141, 70, 4, 1503, 0, 0, { ap = 70, arp = 25, sta = 37 }, { { "D", 564, 0.074, "Coilskar General, Coilskar Harpooner, Coilskar Soothsayer" } } },
	[32592] = { "Chestguard of Relentless Storms", 5, 403, 141, 70, 4, 71, 0, 0, { armor = 988, int = 30, scrit = 46, sp = 74, sta = 36 }, { { "D", 564, 0.065, "Coilskar Harpooner, Coilskar Sea-Caller, Leviathan" } } },
	[32593] = { "Treads of the Den Mother", 8, 402, 141, 70, 4, 1103, 0, 0, { agi = 32, armor = 516, int = 14, sta = 47, str = 38 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32606] = { "Girdle of the Lightbearer", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, haste = 32, int = 21, sta = 33, str = 49 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32608] = { "Pillager's Gauntlets", 10, 404, 141, 70, 4, 3, 0, 0, { armor = 1103, haste = 38, hit = 18, sta = 45, str = 38 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32609] = { "Boots of the Divine Light", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 24, sp = 39, spi = 24, sta = 47 }, { { "D", 564, 0.013, "Leviathan, Coilskar Wrangler" } } },
	[32649] = { "Medallion of Karabor", 2, 1200, 141, 0, 4, 1503, 0, 1, { sta = 49 }, { { "Q", 10985, "A Distraction for Akama", 534, 10, 0, 70, 70, { 10568, "Tablets of Baa'ri", 1, 0, 16 }, { 10568, "Tablets of Baa'ri", 1, 0, 16 }, 0 }, { "Q", 13429, "A Distraction for Akama", 534, 10, 0, 70, 70, { 10568, "Tablets of Baa'ri", 1, 0, 16 }, { 10568, "Tablets of Baa'ri", 1, 0, 16 }, 0 } } },
	[32756] = { "Gyro-Balanced Khorium Destroyer", 26, 203, 105, 70, 4, 13, 0, 0, { speed = 2.8, sta = 27, wdps = 75.5 }, { { "X", "Crafted: Engineering", 202, 375, 8, "from a trainer", 0 } } },
	[32757] = { "Blessed Medallion of Karabor", 2, 1200, 141, 0, 4, 1503, 0, 1, { sta = 49 }, { { "Q", 10959, "The Fall of the Betrayer", 534, 10, 0, 70, 70, { 10568, "Tablets of Baa'ri", 1, 0, 19 }, { 10568, "Tablets of Baa'ri", 1, 0, 19 }, 0 } } },
	[32770] = { "Skyguard Silver Cross", 12, 400, 105, 70, 4, 1503, 0, 1, { crit = 34 }, { { "V", "Grella <Skyguard Quartermaster>", 41230, 1031, 7, 8 } } },
	[32771] = { "Airman's Ribbon of Gallantry", 12, 400, 105, 70, 4, 1503, 0, 1, { scrit = 34 }, { { "V", "Grella <Skyguard Quartermaster>", 41230, 1031, 7, 8 } } },
	[32785] = { "Veteran's Chain Sabatons", 8, 403, 136, 70, 4, 71, 0, 0, { agi = 30, ap = 32, armor = 656, crit = 16, int = 20, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32786] = { "Veteran's Dragonhide Boots", 8, 402, 136, 70, 4, 1103, 0, 0, { agi = 26, armor = 336, int = 17, sp = 22, sta = 39, str = 27 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32787] = { "Veteran's Dreadweave Stalkers", 8, 401, 136, 70, 4, 1503, 0, 0, { armor = 157, int = 30, sp = 36, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32788] = { "Veteran's Kodohide Boots", 8, 402, 136, 70, 4, 1103, 0, 0, { armor = 336, int = 26, mp5 = 10, sp = 37, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32789] = { "Veteran's Lamellar Greaves", 8, 404, 136, 70, 4, 3, 0, 0, { armor = 1172, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32790] = { "Veteran's Leather Boots", 8, 402, 136, 70, 4, 1103, 0, 0, { agi = 30, ap = 34, armor = 294, crit = 16, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32791] = { "Veteran's Linked Sabatons", 8, 403, 136, 70, 4, 71, 0, 0, { armor = 656, crit = 31, int = 20, sta = 45, str = 30 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32792] = { "Veteran's Mail Sabatons", 8, 403, 136, 70, 4, 71, 0, 0, { armor = 656, int = 27, scrit = 26, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32793] = { "Veteran's Plate Greaves", 8, 404, 136, 70, 4, 3, 0, 0, { armor = 1172, crit = 31, sta = 45, str = 31 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32794] = { "Veteran's Scaled Greaves", 8, 404, 136, 70, 4, 3, 0, 0, { armor = 1172, crit = 18, int = 27, sta = 39, str = 41 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32795] = { "Veteran's Silk Footguards", 8, 401, 136, 70, 4, 1503, 0, 0, { armor = 157, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32796] = { "Veteran's Wyrmhide Boots", 8, 402, 136, 70, 4, 1103, 0, 0, { armor = 336, int = 27, mp5 = 10, sp = 36, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32797] = { "Veteran's Chain Girdle", 6, 403, 136, 70, 4, 71, 0, 0, { agi = 30, ap = 32, armor = 537, crit = 16, int = 20, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32798] = { "Veteran's Dragonhide Belt", 6, 402, 136, 70, 4, 1103, 0, 0, { agi = 26, armor = 283, int = 17, sp = 22, sta = 39, str = 27 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32799] = { "Veteran's Dreadweave Belt", 6, 401, 136, 70, 4, 1503, 0, 0, { armor = 128, int = 30, sp = 36, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32800] = { "Veteran's Kodohide Belt", 6, 402, 136, 70, 4, 1103, 0, 0, { armor = 283, int = 27, mp5 = 10, sp = 36, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32801] = { "Veteran's Lamellar Belt", 6, 404, 136, 70, 4, 3, 0, 0, { armor = 959, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32802] = { "Veteran's Leather Belt", 6, 402, 136, 70, 4, 1103, 0, 0, { agi = 30, ap = 34, armor = 241, crit = 16, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32803] = { "Veteran's Linked Girdle", 6, 403, 136, 70, 4, 71, 0, 0, { armor = 537, crit = 30, int = 20, sta = 45, str = 31 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32804] = { "Veteran's Mail Girdle", 6, 403, 136, 70, 4, 71, 0, 0, { armor = 537, int = 27, scrit = 26, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32805] = { "Veteran's Plate Belt", 6, 404, 136, 70, 4, 3, 0, 0, { armor = 959, crit = 31, sta = 45, str = 31 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32806] = { "Veteran's Scaled Belt", 6, 404, 136, 70, 4, 3, 0, 0, { armor = 959, crit = 18, int = 27, sta = 39, str = 41 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32807] = { "Veteran's Silk Belt", 6, 401, 136, 70, 4, 1503, 0, 0, { armor = 128, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32808] = { "Veteran's Wyrmhide Belt", 6, 402, 136, 70, 4, 1103, 0, 0, { armor = 283, int = 27, mp5 = 10, sp = 36, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32809] = { "Veteran's Chain Bracers", 9, 403, 126, 70, 4, 71, 0, 0, { agi = 20, ap = 18, armor = 388, crit = 8, int = 10, sta = 29 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32810] = { "Veteran's Dragonhide Bracers", 9, 402, 126, 70, 4, 1103, 0, 0, { agi = 18, armor = 216, sp = 11, sta = 25, str = 19 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32811] = { "Veteran's Dreadweave Cuffs", 9, 401, 126, 70, 4, 1503, 0, 0, { armor = 93, int = 16, sp = 25, sta = 31 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32812] = { "Veteran's Kodohide Bracers", 9, 402, 126, 70, 4, 1103, 0, 0, { armor = 216, int = 18, mp5 = 8, sp = 16, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32813] = { "Veteran's Lamellar Bracers", 9, 404, 126, 70, 4, 3, 0, 0, { armor = 693, int = 14, scrit = 16, sp = 22, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32814] = { "Veteran's Leather Bracers", 9, 402, 126, 70, 4, 1103, 0, 0, { agi = 21, ap = 20, armor = 174, crit = 9, sta = 29 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32816] = { "Veteran's Linked Bracers", 9, 403, 126, 70, 4, 71, 0, 0, { armor = 388, crit = 17, int = 11, sta = 29, str = 21 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32817] = { "Veteran's Mail Bracers", 9, 403, 126, 70, 4, 71, 0, 0, { armor = 388, int = 14, scrit = 17, sp = 22, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32818] = { "Veteran's Plate Bracers", 9, 404, 126, 70, 4, 3, 0, 0, { armor = 693, crit = 17, sta = 30, str = 21 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32819] = { "Veteran's Scaled Bracers", 9, 404, 126, 70, 4, 3, 0, 0, { armor = 693, crit = 8, int = 13, sta = 25, str = 29 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32820] = { "Veteran's Silk Cuffs", 9, 401, 126, 70, 4, 1503, 0, 0, { armor = 93, int = 18, scrit = 14, sp = 22, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32821] = { "Veteran's Wyrmhide Bracers", 9, 402, 126, 70, 4, 1103, 0, 0, { armor = 216, int = 16, mp5 = 8, sp = 19, sta = 27 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32831] = { "Jeweled Rod", 26, 219, 109, 0, 3, 400, 0, 0, { sp = 15, speed = 1.8, sta = 18, wdps = 121.1 }, { { "Q", 11073, "Terokk's Downfall", 0, 8, 0, 70, 70, { 11021, "Ishaal's Almanac", 0, 0, 7 }, { 11021, "Ishaal's Almanac", 0, 0, 7 }, 0 } } },
	[32832] = { "Scout's Throwing Knives", 25, 216, 109, 0, 3, 13, 0, 0, { crit = 13, speed = 2.2, sta = 18, wdps = 60.5 }, { { "Q", 11073, "Terokk's Downfall", 0, 8, 0, 70, 70, { 11021, "Ishaal's Almanac", 0, 0, 7 }, { 11021, "Ishaal's Almanac", 0, 0, 7 }, 0 } } },
	[32837] = { "Warglaive of Azzinoth", 21, 207, 156, 70, 5, 9, 0, 1, { agi = 22, ap = 44, hit = 21, speed = 2.8, sta = 29, wdps = 109.3 }, { { "D", 564, 0.04, "Illidan Stormrage" } } },
	[32838] = { "Warglaive of Azzinoth", 22, 207, 156, 70, 5, 9, 0, 1, { agi = 21, ap = 44, crit = 23, speed = 1.4, sta = 28, wdps = 109.3 }, { { "D", 564, 0.04, "Illidan Stormrage" } } },
	[32854] = { "Hammer of Righteous Might", 17, 205, 105, 70, 4, 1091, 0, 0, { int = 37, mp5 = 19, sp = 168, speed = 2.1, sta = 55, wdps = 66.6 }, { { "X", "Crafted: Blacksmithing", 164, 365, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[32864] = { "Commander's Badge", 12, 400, 109, 0, 3, 1503, 0, 0, { sta = 45 }, { { "Q", 11092, "Hail, Commander!", 0, 8, 1791, 70, 70, { 10804, "Kindness", 1, 0, 16 }, { 10804, "Kindness", 1, 0, 16 }, 0, 0, 0, 0, 1015, 7 } } },
	[32866] = { "Ascendant's Boots", 8, 404, 114, 0, 2, 3, 0, 0, { armor = 722, bv = 45, def = 21, sta = 22 }, { { "Q", 11041, "A Job Unfinished...", 0, 8, 0, 70, 70, { 10804, "Kindness", 1, 0, 13 }, { 10804, "Kindness", 1, 0, 13 }, 0 } } },
	[32943] = { "Swiftsteel Bludgeon", 13, 204, 141, 70, 4, 1115, 0, 0, { ap = 40, haste = 27, hit = 19, speed = 1.5, wdps = 100.3 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[32944] = { "Talon of the Phoenix", 21, 213, 134, 70, 4, 1101, 0, 0, { ap = 52, crit = 19, hit = 15, speed = 2.7, wdps = 96.5 }, { { "D", 550, 0.231, "Al'ar" } } },
	[32961] = { "Merciless Gladiator's Reprieve", 23, 400, 136, 70, 4, 1503, 0, 0, { int = 19, sp = 33, sta = 27 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 978, 0, 3 } } },
	[32962] = { "Merciless Gladiator's Touch of Defeat", 26, 219, 136, 70, 4, 400, 0, 0, { int = 13, sp = 16, speed = 1.9, sta = 15, wdps = 179.2 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 870, 0, 3 } } },
	[32963] = { "Merciless Gladiator's Gavel", 21, 204, 136, 70, 4, 1115, 0, 0, { int = 18, shit = 15, sp = 225, speed = 1.6, sta = 27, wdps = 41.2 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 3 } } },
	[32964] = { "Merciless Gladiator's Salvation", 21, 204, 136, 70, 4, 1115, 0, 0, { int = 21, sp = 225, speed = 1.6, sta = 31, wdps = 41.2 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2739, 0, 3 } } },
	[32973] = { "General's Mooncloth Cuffs", 9, 401, 113, 70, 4, 400, 0, 0, { armor = 84, int = 14, sp = 22, sta = 25 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32974] = { "General's Mooncloth Belt", 6, 401, 123, 70, 4, 400, 0, 0, { armor = 117, int = 27, sp = 32, sta = 39 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 2, 0, 0, 1 } } },
	[32975] = { "General's Mooncloth Slippers", 8, 401, 123, 70, 4, 400, 0, 0, { armor = 142, int = 27, sp = 32, sta = 40 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32976] = { "Marshal's Mooncloth Belt", 6, 401, 123, 70, 4, 400, 0, 0, { armor = 117, int = 27, sp = 32, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 1, 0, 0, 1 } } },
	[32977] = { "Marshal's Mooncloth Cuffs", 9, 401, 113, 70, 4, 400, 0, 0, { armor = 84, int = 14, sp = 22, sta = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32978] = { "Marshal's Mooncloth Slippers", 8, 401, 123, 70, 4, 400, 0, 0, { armor = 142, int = 27, sp = 32, sta = 40 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32979] = { "Veteran's Mooncloth Belt", 6, 401, 136, 70, 4, 1503, 0, 0, { armor = 128, int = 30, sp = 36, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32980] = { "Veteran's Mooncloth Cuffs", 9, 401, 126, 70, 4, 1503, 0, 0, { armor = 93, int = 16, sp = 25, sta = 31 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32981] = { "Veteran's Mooncloth Slippers", 8, 401, 136, 70, 4, 1503, 0, 0, { armor = 157, int = 30, sp = 36, sta = 45 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32982] = { "General's Ornamented Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 23, int = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 2, 0, 0, 1 } } },
	[32983] = { "General's Ornamented Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 14, int = 12, sp = 20, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32984] = { "General's Ornamented Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 23, int = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32985] = { "Marshal's Ornamented Belt", 6, 404, 123, 70, 4, 3, 0, 0, { armor = 870, crit = 23, int = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 1, 0, 0, 1 } } },
	[32986] = { "Marshal's Ornamented Bracers", 9, 404, 113, 70, 4, 3, 0, 0, { armor = 624, crit = 14, int = 12, sp = 20, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32987] = { "Marshal's Ornamented Greaves", 8, 404, 123, 70, 4, 3, 0, 0, { armor = 1063, crit = 23, int = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32988] = { "Veteran's Ornamented Belt", 6, 404, 136, 70, 4, 3, 0, 0, { armor = 959, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32989] = { "Veteran's Ornamented Bracers", 9, 404, 126, 70, 4, 3, 0, 0, { armor = 693, int = 14, scrit = 16, sp = 22, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32990] = { "Veteran's Ornamented Greaves", 8, 404, 136, 70, 4, 3, 0, 0, { armor = 1172, int = 27, scrit = 27, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32991] = { "General's Ringmail Bracers", 9, 403, 113, 70, 4, 68, 0, 0, { armor = 349, crit = 14, int = 12, sp = 20, sta = 22 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32992] = { "General's Ringmail Girdle", 6, 403, 123, 70, 4, 68, 0, 0, { armor = 487, crit = 24, int = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 2, 0, 0, 1 } } },
	[32993] = { "General's Ringmail Sabatons", 8, 403, 123, 70, 4, 68, 0, 0, { armor = 595, crit = 24, int = 23, sp = 28, sta = 34 }, { { "P", "Lady Palanseer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 1 } } },
	[32994] = { "Marshal's Ringmail Bracers", 9, 403, 113, 70, 4, 68, 0, 0, { armor = 349, crit = 14, int = 12, sp = 20, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32995] = { "Marshal's Ringmail Girdle", 6, 403, 123, 70, 4, 68, 0, 0, { armor = 487, crit = 24, int = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 5, 8, 13, 1, 0, 0, 1 } } },
	[32996] = { "Marshal's Ringmail Sabatons", 8, 403, 123, 70, 4, 68, 0, 0, { armor = 595, crit = 24, int = 23, sp = 28, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 1 } } },
	[32997] = { "Veteran's Ringmail Bracers", 9, 403, 126, 70, 4, 71, 0, 0, { armor = 388, int = 14, scrit = 17, sp = 22, sta = 25 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 25 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32998] = { "Veteran's Ringmail Girdle", 6, 403, 136, 70, 4, 71, 0, 0, { armor = 537, int = 27, scrit = 26, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[32999] = { "Veteran's Ringmail Sabatons", 8, 403, 136, 70, 4, 71, 0, 0, { armor = 656, int = 27, scrit = 26, sp = 32, sta = 39 }, { { "V", "Kayri <Exotic Gear Purveyor>", 0, 0, 0, 12, 40 }, { "P", "Lieutenant Tristia <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33006] = { "Vengeful Gladiator's Heavy Crossbow", 26, 218, 146, 70, 4, 13, 0, 0, { crit = 16, rap = 34, speed = 3, sta = 24, wdps = 93.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33054] = { "The Seal of Danzalar", 11, 400, 128, 70, 4, 1503, 0, 1, { armor = 295, sp = 25, sta = 33 }, { { "D", 548, 0.2, "The Lurker Below" } } },
	[33055] = { "Band of Vile Aggression", 11, 400, 128, 70, 4, 1503, 0, 1, { ap = 50, sta = 37 }, { { "D", 548, 0.25, "Hydross the Unstable" } } },
	[33056] = { "Veteran's Band of Dominance", 11, 400, 128, 70, 4, 1503, 0, 1, { int = 12, sp = 29, spen = 10, sta = 27 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33057] = { "Veteran's Band of Triumph", 11, 400, 128, 70, 4, 1503, 0, 1, { ap = 42, crit = 22, sta = 30 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33058] = { "Band of the Vigilant", 11, 400, 128, 70, 4, 1503, 0, 1, { scrit = 21, sp = 25, sta = 33 }, { { "D", 548, 0.25, "Morogrim Tidewalker" } } },
	[33064] = { "Veteran's Band of Salvation", 11, 400, 128, 70, 4, 1503, 0, 1, { int = 17, mp5 = 6, sp = 23, sta = 30 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33065] = { "Veteran's Pendant of Dominance", 2, 400, 128, 70, 4, 1503, 0, 1, { int = 16, sp = 26, sta = 31 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33066] = { "Veteran's Pendant of Triumph", 2, 400, 128, 70, 4, 1503, 0, 1, { ap = 42, crit = 18, sta = 31 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33067] = { "Veteran's Pendant of Conquest", 2, 400, 128, 70, 4, 1503, 0, 1, { int = 12, scrit = 18, sp = 21, sta = 27 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33068] = { "Veteran's Pendant of Salvation", 2, 400, 128, 70, 4, 1503, 0, 1, { int = 13, mp5 = 6, sp = 23, sta = 30 }, { { "P", "Lieutenant Tristia <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 2 }, { "P", "Sergeant Kien <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 2 } } },
	[33122] = { "Cloak of Darkness", 16, 401, 120, 70, 4, 1503, 0, 0, { armor = 101, mcrit = 24, sta = 25, str = 23 }, { { "X", "Crafted: Leatherworking", 165, 360, 8, "recipe sold by Apprentice Darius (Exalted)", 0 } } },
	[33191] = { "Jungle Stompers", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, block = 28, bv = 84, def = 20, sta = 43 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33192] = { "Carved Witch Doctor's Stick", 26, 219, 132, 70, 4, 400, 0, 0, { int = 15, sp = 18, speed = 1.5, sta = 9, wdps = 175.7 }, { { "V", "G'eras", 0, 0, 0, 11, 25 } } },
	[33203] = { "Robes of Heavenly Purpose", 20, 401, 128, 70, 4, 1503, 0, 0, { armor = 215, int = 23, sp = 54, spi = 45, sta = 21 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33204] = { "Shadowprowler's Chestguard", 5, 402, 105, 70, 4, 1103, 0, 0, { agi = 40, armor = 333, hit = 8, sta = 12, str = 32 }, { { "X", "Crafted: Leatherworking", 165, 365, 8, "recipe sold by Apprentice Darius (Revered)", 0 } } },
	[33206] = { "Pauldrons of Primal Fury", 3, 403, 128, 70, 4, 71, 0, 0, { agi = 28, ap = 58, armor = 675, hit = 20, sta = 30 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33207] = { "Implacable Guardian Sabatons", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, int = 22, mp5 = 13, sp = 40, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33211] = { "Bladeangel's Money Belt", 6, 402, 128, 70, 4, 1103, 0, 0, { agi = 25, ap = 58, armor = 227, arp = 11, crit = 21, sta = 27 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33214] = { "Akil'zon's Talonblade", 13, 207, 132, 70, 4, 399, 0, 0, { ap = 52, haste = 18, speed = 1.5, sta = 25, wdps = 95.7 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33215] = { "Bloodstained Elven Battlevest", 5, 404, 128, 70, 4, 3, 0, 0, { armor = 1607, arp = 23, crit = 35, sta = 69, str = 46 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33216] = { "Chestguard of Hidden Purpose", 5, 404, 128, 70, 4, 3, 0, 0, { armor = 1607, int = 31, mp5 = 19, sp = 46, sta = 33 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33222] = { "Nyn'jah's Tabi Boots", 8, 402, 128, 70, 4, 1103, 0, 0, { agi = 29, ap = 60, armor = 278, hit = 22, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33279] = { "Iron-tusk Girdle", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, def = 21, dodge = 33, sta = 45 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33280] = { "War-Feathered Loop", 6, 403, 128, 70, 4, 71, 0, 0, { agi = 29, ap = 56, armor = 506, arp = 10, int = 28, sta = 36 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33281] = { "Brooch of Nature's Mercy", 2, 400, 128, 70, 4, 1503, 0, 0, { int = 24, shaste = 33, sp = 40, spi = 19 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33283] = { "Amani Punisher", 21, 204, 132, 70, 4, 1115, 0, 0, { int = 21, shit = 20, sp = 217, speed = 1.6, sta = 30, wdps = 41.3 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33285] = { "Fury of the Ursine", 9, 401, 128, 70, 4, 1503, 0, 0, { armor = 94, int = 17, scrit = 17, sp = 29, spi = 16, sta = 12 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33286] = { "Mojo-mender's Mask", 1, 403, 128, 70, 4, 71, 0, 0, { armor = 731, int = 38, mp5 = 11, sp = 53, sta = 34 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33287] = { "Gnarled Ironwood Pauldrons", 3, 402, 128, 70, 4, 1103, 0, 0, { armor = 303, int = 23, sp = 39, spi = 26, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33291] = { "Voodoo-woven Belt", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, int = 22, scrit = 33, shit = 17, sp = 40, sta = 19 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33293] = { "Signet of Ancient Magics", 11, 400, 128, 70, 4, 1503, 0, 1, { int = 17, mp5 = 13, sp = 29, sta = 12 }, { { "D", 568, 0.143, "Akil'zon" } } },
	[33296] = { "Brooch of Deftness", 2, 400, 128, 70, 4, 1503, 0, 0, { exp = 21, hit = 22, sta = 48 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33297] = { "The Savage's Choker", 2, 400, 128, 70, 4, 1503, 0, 0, { ap = 50, haste = 25, sta = 37 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33298] = { "Prowler's Strikeblade", 13, 215, 132, 70, 4, 1501, 0, 1, { ap = 42, arp = 20, speed = 1.5, sta = 30, wdps = 95.7 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33299] = { "Spaulders of the Advocate", 3, 404, 128, 70, 4, 3, 0, 0, { armor = 1206, int = 28, mp5 = 14, scrit = 21, sp = 34, sta = 21 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33300] = { "Shoulderpads of Dancing Blades", 3, 402, 128, 70, 4, 1103, 0, 0, { agi = 33, ap = 68, armor = 303, hit = 16, sta = 39 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33303] = { "Skullshatter Warboots", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, crit = 29, sta = 37, str = 30 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33304] = { "Cloak of Subjugated Power", 16, 401, 136, 70, 4, 1503, 0, 0, { armor = 114, int = 15, scrit = 16, sp = 27, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33309] = { "Merciless Gladiator's Redoubt", 14, 406, 136, 70, 4, 67, 0, 0, { armor = 5727, bv = 152, int = 19, sp = 33, sta = 27 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[33313] = { "Merciless Gladiator's Barrier", 14, 406, 136, 70, 4, 67, 0, 0, { armor = 5727, bv = 152, int = 19, sp = 33, sta = 27 }, { { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 2 }, { "P", "Krixel Pinchwhistle <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1630, 0, 3 } } },
	[33317] = { "Robe of Departed Spirits", 20, 401, 128, 70, 4, 1503, 0, 0, { armor = 215, int = 31, shaste = 35, sp = 54, spi = 30, sta = 34 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33322] = { "Shimmer-pelt Vest", 5, 402, 128, 70, 4, 1103, 0, 0, { armor = 404, int = 35, mp5 = 15, sp = 54, spi = 30, sta = 34 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33324] = { "Treads of the Life Path", 8, 403, 128, 70, 4, 71, 0, 0, { armor = 619, int = 33, mp5 = 8, sp = 40, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33325] = { "Voodoo Shaker", 23, 400, 128, 70, 4, 1503, 0, 0, { int = 20, sp = 29, spi = 25, sta = 18 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33326] = { "Bulwark of the Amani Empire", 14, 406, 128, 70, 4, 67, 0, 0, { armor = 5400, block = 19, bv = 225, sta = 42 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33327] = { "Mask of Introspection", 1, 404, 128, 70, 4, 3, 0, 0, { armor = 1306, int = 39, scrit = 31, sp = 46, sta = 33 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33328] = { "Arrow-fall Chestguard", 5, 403, 128, 70, 4, 71, 0, 0, { agi = 39, ap = 78, armor = 900, haste = 30, int = 38, sta = 25 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33329] = { "Shadowtooth Trollskin Cuirass", 5, 402, 128, 70, 4, 1103, 0, 0, { agi = 45, ap = 92, armor = 404, arp = 30, sta = 46 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33332] = { "Enamelled Disc of Mojo", 14, 406, 128, 70, 4, 67, 0, 0, { armor = 5400, bv = 141, int = 17, mp5 = 9, sp = 29, sta = 24 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33333] = { "Kharmaa's Shroud of Hope", 16, 401, 136, 70, 4, 1503, 0, 0, { armor = 114, int = 15, mp5 = 8, sp = 27, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33334] = { "Fetish of the Primal Gods", 23, 400, 128, 70, 4, 1503, 0, 0, { int = 17, shaste = 17, sp = 37, sta = 24 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33354] = { "Wub's Cursed Hexblade", 21, 215, 132, 70, 4, 1501, 0, 1, { int = 21, mp5 = 8, scrit = 20, shit = 13, sp = 217, speed = 1.8, wdps = 41.3 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33356] = { "Helm of Natural Regeneration", 1, 402, 128, 70, 4, 1103, 0, 0, { armor = 328, int = 39, sp = 46, spi = 30, sta = 33 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33357] = { "Footpads of Madness", 8, 401, 128, 70, 4, 1503, 0, 0, { armor = 148, int = 22, shaste = 25, sp = 50, sta = 25 }, { { "D", 568, 0.143, "Jan'alai" } } },
	[33386] = { "Man'kin'do's Belt", 6, 403, 128, 70, 4, 71, 0, 0, { armor = 506, int = 26, mp5 = 10, shaste = 30, sp = 34, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33388] = { "Heartless", 13, 207, 132, 70, 4, 399, 0, 0, { ap = 42, haste = 20, speed = 2.6, sta = 30, wdps = 95.6 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33389] = { "Dagger of Bad Mojo", 13, 215, 132, 70, 4, 1501, 0, 0, { agi = 21, ap = 40, arp = 20, speed = 1.8, wdps = 95.6 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33421] = { "Battleworn Tuskguard", 1, 404, 133, 70, 4, 3, 0, 0, { armor = 1355, bv = 102, def = 40, dodge = 23, sta = 60 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33432] = { "Coif of the Jungle Stalker", 1, 403, 133, 70, 4, 71, 0, 0, { agi = 36, ap = 72, armor = 759, arp = 20, int = 35, sta = 40 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33446] = { "Girdle of Stromgarde's Hope", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, int = 26, mp5 = 8, scrit = 16, sp = 42, sta = 23 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33453] = { "Hood of Hexing", 1, 401, 133, 70, 4, 1503, 0, 0, { armor = 181, int = 33, scrit = 24, shit = 31, sp = 56, sta = 24 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33463] = { "Hood of the Third Eye", 1, 401, 133, 70, 4, 1503, 0, 0, { armor = 181, int = 40, mp5 = 16, sp = 48, sta = 36 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33464] = { "Hex Lord's Voodoo Pauldrons", 3, 403, 133, 70, 4, 71, 0, 0, { armor = 700, int = 30, mp5 = 11, shaste = 30, sp = 35, sta = 17 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33465] = { "Staff of Primal Fury", 17, 210, 132, 70, 4, 1493, 0, 0, { agi = 49, arp = 45, fap = 973, speed = 3, sta = 70, wdps = 70 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33466] = { "Loop of Cursed Bones", 2, 400, 133, 70, 4, 1503, 0, 0, { int = 20, shaste = 27, sp = 32, sta = 19 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33467] = { "Blade of Twisted Visions", 21, 207, 138, 70, 4, 399, 0, 1, { int = 21, shaste = 21, sp = 229, speed = 1.8, sta = 33, wdps = 41.3 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33468] = { "Dark Blessing", 21, 204, 138, 70, 4, 1115, 0, 1, { int = 19, shaste = 30, sp = 230, speed = 1.9, wdps = 41.4 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33469] = { "Hauberk of the Empire's Champion", 5, 403, 133, 70, 4, 71, 0, 0, { armor = 934, int = 40, mp5 = 15, shaste = 40, sp = 56, sta = 30 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33471] = { "Two-toed Sandals", 8, 401, 133, 70, 4, 1503, 0, 0, { armor = 154, int = 30, mp5 = 11, sp = 35, sta = 33 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33473] = { "Chestguard of the Warlord", 5, 404, 133, 70, 4, 3, 0, 0, { armor = 1668, def = 27, dodge = 40, hit = 26, sta = 60 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33474] = { "Ancient Amani Longbow", 15, 202, 132, 70, 4, 13, 0, 0, { ap = 38, arp = 18, speed = 3, wdps = 86.3 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33476] = { "Cleaver of the Unforgiving", 13, 200, 138, 70, 4, 71, 0, 0, { hit = 12, parry = 20, speed = 1.6, sta = 31, wdps = 98.4 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33478] = { "Jin'rohk, The Great Apocalypse", 17, 208, 138, 70, 4, 7, 0, 0, { ap = 120, haste = 45, speed = 3.7, sta = 49, wdps = 128.4 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33479] = { "Grimgrin Faceguard", 1, 402, 133, 70, 4, 1103, 0, 0, { agi = 40, ap = 82, armor = 341, hit = 24, sta = 48 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33480] = { "Cord of Braided Troll Hair", 6, 401, 128, 70, 4, 1503, 0, 0, { armor = 121, int = 34, mp5 = 8, sp = 39, sta = 17 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33481] = { "Pauldrons of Stone Resolve", 3, 404, 128, 70, 4, 3, 0, 0, { armor = 1206, block = 28, bv = 30, def = 20, sta = 43 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33483] = { "Life-step Belt", 6, 402, 128, 70, 4, 1103, 0, 0, { armor = 227, int = 23, mp5 = 8, sp = 40, spi = 22, sta = 20 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33484] = { "Dory's Embrace", 16, 401, 136, 70, 4, 1503, 0, 0, { ap = 46, armor = 114, arp = 17, crit = 20, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33489] = { "Mantle of Ill Intent", 3, 401, 128, 70, 4, 1503, 0, 0, { armor = 161, int = 24, shaste = 33, sp = 40, sta = 28 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33490] = { "Staff of Dark Mending", 17, 210, 132, 70, 4, 1493, 0, 0, { int = 47, mp5 = 20, sp = 216, speed = 3.2, sta = 46, wdps = 69.9 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33491] = { "Tuskbreaker", 26, 203, 132, 70, 4, 13, 0, 0, { ap = 38, haste = 18, speed = 2.9, wdps = 86.4 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33492] = { "Trollbane", 17, 201, 132, 70, 4, 71, 0, 0, { agi = 39, ap = 94, speed = 3.6, sta = 58, wdps = 124.3 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33493] = { "Umbral Shiv", 13, 215, 132, 70, 4, 1501, 0, 0, { agi = 12, hit = 13, speed = 1.8, sta = 30, wdps = 95.6 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33494] = { "Amani Divining Staff", 17, 210, 132, 70, 4, 1493, 0, 0, { int = 47, scrit = 31, sp = 217, speed = 3.2, sta = 58, wdps = 69.9 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33495] = { "Rage", 21, 213, 132, 70, 4, 1101, 0, 0, { agi = 20, crit = 13, speed = 2.6, sta = 18, wdps = 95.6 }, { { "C", 568, 0.167, "Tanzar's Trunk" } } },
	[33496] = { "Signet of Primal Wrath", 11, 400, 141, 70, 4, 1503, 0, 1, { agi = 28, ap = 58, arp = 18, sta = 30 }, { { "C", 568, 0.2, "Tanzar's Trunk" } } },
	[33497] = { "Mana Attuned Band", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 19, shaste = 29, shit = 18, sp = 34 }, { { "C", 568, 0.2, "Tanzar's Trunk" } } },
	[33498] = { "Signet of the Quiet Forest", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 17, mp5 = 10, shaste = 30, sp = 33 }, { { "C", 568, 0.2, "Tanzar's Trunk" } } },
	[33499] = { "Signet of the Last Defender", 11, 400, 141, 70, 4, 1503, 0, 1, { block = 28, bv = 84, sta = 45 }, { { "C", 568, 0.2, "Tanzar's Trunk" } } },
	[33500] = { "Signet of Eternal Life", 11, 400, 141, 70, 4, 1503, 0, 1, { sta = 54 }, { { "C", 568, 0.2, "Tanzar's Trunk" } } },
	[33501] = { "Bloodthirster's Wargreaves", 7, 404, 128, 70, 4, 3, 0, 0, { armor = 1406, hit = 38, sta = 43, str = 46 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33512] = { "Furious Deathgrips", 10, 404, 128, 70, 4, 3, 0, 0, { armor = 1005, hit = 25, sta = 37, str = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33513] = { "Eternium Rage-shackles", 9, 404, 128, 70, 4, 3, 0, 0, { armor = 703, arp = 22, sta = 32, str = 32 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33514] = { "Pauldrons of Gruesome Fate", 3, 404, 128, 70, 4, 3, 0, 0, { armor = 1206, arp = 22, hit = 23, sta = 33, str = 42 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33515] = { "Unwavering Legguards", 7, 404, 128, 70, 4, 3, 0, 0, { armor = 1406, block = 30, bv = 117, def = 22, sta = 73 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33516] = { "Bracers of the Ancient Phalanx", 9, 404, 128, 70, 4, 3, 0, 0, { armor = 703, def = 23, exp = 22, sta = 45 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33517] = { "Bonefist Gauntlets", 10, 404, 128, 70, 4, 3, 0, 0, { armor = 1005, hit = 21, parry = 30, sta = 51 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33519] = { "Handguards of the Templar", 10, 404, 128, 70, 4, 3, 0, 0, { armor = 1005, int = 28, mp5 = 5, shaste = 25, sp = 40, sta = 25 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33520] = { "Vambraces of the Naaru", 9, 404, 128, 70, 4, 3, 0, 0, { armor = 703, int = 25, mp5 = 9, sp = 29, sta = 12 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33522] = { "Chestguard of the Stoic Guardian", 5, 404, 128, 70, 4, 3, 0, 0, { armor = 1607, def = 22, dodge = 38, sp = 35, sta = 60 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33523] = { "Sabatons of the Righteous Defender", 8, 404, 128, 70, 4, 3, 0, 0, { armor = 1105, bv = 30, def = 18, shit = 18, sp = 23, sta = 45 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33524] = { "Girdle of the Protector", 6, 404, 128, 70, 4, 3, 0, 0, { armor = 904, def = 11, dodge = 27, shit = 18, sp = 23, sta = 40 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33527] = { "Shifting Camouflage Pants", 7, 403, 128, 70, 4, 71, 0, 0, { agi = 34, ap = 90, armor = 787, arp = 25, int = 30, sta = 45 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33528] = { "Gauntlets of Sniping", 10, 403, 128, 70, 4, 71, 0, 0, { agi = 20, ap = 58, armor = 562, hit = 19, int = 20, sta = 27 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33529] = { "Steadying Bracers", 9, 403, 128, 70, 4, 71, 0, 0, { agi = 18, ap = 50, armor = 394, arp = 15, int = 19, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33531] = { "Polished Waterscale Gloves", 10, 403, 128, 70, 4, 71, 0, 0, { armor = 562, int = 22, mp5 = 16, sp = 40, sta = 33 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33532] = { "Gleaming Earthen Bracers", 9, 403, 128, 70, 4, 71, 0, 0, { armor = 394, int = 20, mp5 = 13, sp = 29, sta = 18 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33533] = { "Avalanche Leggings", 7, 403, 128, 70, 4, 71, 0, 0, { armor = 787, int = 40, scrit = 30, sp = 46, sta = 31 }, { { "D", 568, 0.143, "Halazzi" } } },
	[33534] = { "Grips of Nature's Wrath", 10, 403, 128, 70, 4, 71, 0, 0, { armor = 562, int = 27, scrit = 21, sp = 34, sta = 30 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33535] = { "Earthquake Bracers", 9, 403, 128, 70, 4, 71, 0, 0, { armor = 394, int = 21, mp5 = 10, sp = 26, sta = 19 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33536] = { "Stormwrap", 6, 403, 128, 70, 4, 71, 0, 0, { armor = 506, int = 26, scrit = 22, shit = 13, sp = 34, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33537] = { "Treads of Booming Thunder", 8, 403, 128, 70, 4, 71, 0, 0, { armor = 619, int = 33, scrit = 14, sp = 40, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33538] = { "Shallow-grave Trousers", 7, 402, 128, 70, 4, 1103, 0, 0, { agi = 45, ap = 92, armor = 353, haste = 30, sta = 46 }, { { "V", "G'eras", 0, 0, 0, 10, 75 } } },
	[33539] = { "Trickster's Stickyfingers", 10, 402, 128, 70, 4, 1103, 0, 0, { agi = 30, ap = 68, armor = 252, haste = 25, sta = 28 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33540] = { "Master Assassin Wristwraps", 9, 402, 128, 70, 4, 1103, 0, 0, { agi = 17, ap = 50, armor = 177, crit = 18, sta = 22 }, { { "V", "G'eras", 0, 0, 0, 10, 35 } } },
	[33557] = { "Gargon's Bracers of Peaceful Slumber", 9, 402, 128, 70, 4, 1103, 0, 0, { armor = 177, int = 25, sp = 29, spi = 17, sta = 12 }, { { "V", "G'eras", 0, 0, 0, 10, 35 } } },
	[33559] = { "Starfire Waistband", 6, 402, 128, 70, 4, 1103, 0, 0, { armor = 227, int = 23, mp5 = 8, scrit = 22, sp = 40, sta = 20 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33566] = { "Blessed Elunite Coverings", 5, 402, 128, 70, 4, 1103, 0, 0, { armor = 404, int = 34, mp5 = 9, scrit = 22, sp = 54, sta = 33 }, { { "V", "G'eras", 0, 0, 0, 10, 75 } } },
	[33577] = { "Moon-walkers", 8, 402, 128, 70, 4, 1103, 0, 0, { armor = 278, int = 28, shit = 20, sp = 34, sta = 30 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33578] = { "Armwraps of the Kaldorei Protector", 9, 402, 128, 70, 4, 1103, 0, 0, { armor = 177, int = 22, scrit = 20, sp = 26, sta = 19 }, { { "V", "G'eras", 0, 0, 0, 10, 35 } } },
	[33579] = { "Vestments of Hibernation", 5, 402, 128, 70, 4, 1103, 0, 0, { agi = 45, armor = 684, arp = 22, int = 13, sta = 36, str = 46 }, { { "V", "G'eras", 0, 0, 0, 10, 75 } } },
	[33580] = { "Band of the Swift Paw", 9, 402, 128, 70, 4, 1103, 0, 0, { agi = 22, armor = 317, int = 10, sta = 31, str = 21 }, { { "V", "G'eras", 0, 0, 0, 10, 35 } } },
	[33582] = { "Footwraps of Wild Encroachment", 8, 402, 128, 70, 4, 1103, 0, 0, { agi = 29, armor = 418, int = 19, sta = 28, str = 29 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33583] = { "Waistguard of the Great Beast", 6, 402, 128, 70, 4, 1103, 0, 0, { agi = 28, armor = 367, hit = 18, sta = 30, str = 29 }, { { "V", "G'eras", 0, 0, 0, 10, 60 } } },
	[33584] = { "Pantaloons of Arcane Annihilation", 7, 401, 128, 70, 4, 1503, 0, 0, { armor = 188, int = 35, shaste = 45, sp = 54, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33585] = { "Achromic Trousers of the Naaru", 7, 401, 128, 70, 4, 1503, 0, 0, { armor = 188, int = 35, shaste = 45, sp = 54, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33586] = { "Studious Wraps", 10, 401, 128, 70, 4, 1503, 0, 0, { armor = 135, int = 22, scrit = 25, sp = 40, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33587] = { "Light-Blessed Bonds", 10, 401, 128, 70, 4, 1503, 0, 0, { armor = 135, int = 22, sp = 40, spi = 25, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33588] = { "Runed Spell-cuffs", 9, 401, 128, 70, 4, 1503, 0, 0, { armor = 94, int = 18, shaste = 25, sp = 29, sta = 20 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33589] = { "Wristguards of Tranquil Thought", 9, 401, 128, 70, 4, 1503, 0, 0, { armor = 94, int = 17, scrit = 17, sp = 29, spi = 16, sta = 12 }, { { "V", "G'eras", 0, 0, 0, 10, 35 } } },
	[33590] = { "Cloak of Fiends", 16, 401, 128, 70, 4, 1503, 0, 0, { agi = 20, ap = 46, armor = 108, haste = 25, sta = 22 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33591] = { "Shadowcaster's Drape", 16, 401, 128, 70, 4, 1503, 0, 0, { armor = 108, int = 20, shaste = 25, sp = 27, sta = 22 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33592] = { "Cloak of Ancient Rituals", 16, 401, 128, 70, 4, 1503, 0, 0, { armor = 108, int = 20, shaste = 25, sp = 27, sta = 22 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33593] = { "Slikk's Cloak of Placation", 16, 401, 128, 70, 4, 1503, 0, 0, { armor = 346, def = 16, dodge = 25, sta = 37 }, { { "V", "G'eras", 0, 0, 0, 11, 35 } } },
	[33640] = { "Fury", 22, 213, 132, 70, 4, 1101, 0, 0, { ap = 26, hit = 20, speed = 2.6, sta = 20, wdps = 95.6 }, { { "D", 568, 0.143, "Nalorakk" } } },
	[33661] = { "Vengeful Gladiator's Barrier", 14, 406, 146, 70, 4, 67, 0, 0, { armor = 6132, bv = 167, int = 21, sp = 35, sta = 31 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 4 } } },
	[33662] = { "Vengeful Gladiator's Bonecracker", 22, 204, 146, 70, 4, 1115, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.5, sta = 30, wdps = 103 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33663] = { "Vengeful Gladiator's Bonegrinder", 17, 205, 146, 70, 4, 1091, 0, 0, { arp = 14, crit = 46, hit = 15, speed = 3.6, sta = 62, str = 46, wdps = 134.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33664] = { "Vengeful Gladiator's Chain Armor", 5, 403, 146, 70, 4, 4, 0, 0, { agi = 27, ap = 38, armor = 1022, arp = 12, crit = 25, hit = 12, int = 21, sta = 63 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33665] = { "Vengeful Gladiator's Chain Gauntlets", 10, 403, 146, 70, 4, 4, 0, 0, { agi = 33, ap = 40, armor = 639, crit = 19, int = 15, sta = 52 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33666] = { "Vengeful Gladiator's Chain Helm", 1, 403, 146, 70, 4, 4, 0, 0, { agi = 33, ap = 58, armor = 830, arp = 12, crit = 26, hit = 12, int = 22, sta = 61 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33667] = { "Vengeful Gladiator's Chain Leggings", 7, 403, 146, 70, 4, 4, 0, 0, { agi = 34, ap = 60, armor = 894, arp = 12, crit = 25, hit = 12, int = 18, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33668] = { "Vengeful Gladiator's Chain Spaulders", 3, 403, 146, 70, 4, 4, 0, 0, { agi = 35, ap = 30, armor = 766, crit = 16, int = 12, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33669] = { "Vengeful Gladiator's Cleaver", 13, 200, 146, 70, 4, 71, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 4 } } },
	[33670] = { "Vengeful Gladiator's Decapitator", 17, 201, 146, 70, 4, 71, 0, 0, { ap = 92, arp = 14, crit = 46, hit = 15, speed = 3.6, sta = 62, wdps = 134.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33671] = { "Vengeful Gladiator's Dragonhide Gloves", 10, 402, 146, 70, 4, 1024, 0, 0, { agi = 32, armor = 343, hit = 9, int = 21, sta = 44, str = 31 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33672] = { "Vengeful Gladiator's Dragonhide Helm", 1, 402, 146, 70, 4, 1024, 0, 0, { agi = 31, armor = 429, arp = 12, crit = 27, hit = 12, int = 23, sta = 58, str = 32 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33673] = { "Vengeful Gladiator's Dragonhide Legguards", 7, 402, 146, 70, 4, 1024, 0, 0, { agi = 37, armor = 443, arp = 12, crit = 13, hit = 12, int = 30, sta = 55, str = 36 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33674] = { "Vengeful Gladiator's Dragonhide Spaulders", 3, 402, 146, 70, 4, 1024, 0, 0, { agi = 30, armor = 400, crit = 17, int = 16, sta = 43, str = 30 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33675] = { "Vengeful Gladiator's Dragonhide Tunic", 5, 402, 146, 70, 4, 1024, 0, 0, { agi = 31, armor = 529, arp = 12, crit = 19, hit = 12, int = 22, sta = 54, str = 30 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33676] = { "Vengeful Gladiator's Dreadweave Gloves", 10, 401, 146, 70, 4, 256, 0, 0, { armor = 293, int = 28, sp = 41, sta = 51 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33677] = { "Vengeful Gladiator's Dreadweave Hood", 1, 401, 146, 70, 4, 256, 0, 0, { armor = 409, int = 25, sp = 42, sta = 73 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33678] = { "Vengeful Gladiator's Dreadweave Leggings", 7, 401, 146, 70, 4, 256, 0, 0, { armor = 424, int = 32, sp = 59, sta = 76 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33679] = { "Vengeful Gladiator's Dreadweave Mantle", 3, 401, 146, 70, 4, 256, 0, 0, { armor = 323, int = 13, shit = 16, sp = 40, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33680] = { "Vengeful Gladiator's Dreadweave Robe", 20, 401, 146, 70, 4, 256, 0, 0, { armor = 454, int = 21, sp = 50, sta = 75 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33681] = { "Vengeful Gladiator's Endgame", 23, 400, 146, 70, 4, 1503, 0, 0, { int = 21, sp = 35, sta = 31 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33682] = { "Vengeful Gladiator's Felweave Amice", 3, 401, 146, 70, 4, 256, 0, 0, { armor = 323, int = 13, scrit = 17, sp = 40, sta = 50 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33683] = { "Vengeful Gladiator's Felweave Cowl", 1, 401, 146, 70, 4, 256, 0, 0, { armor = 409, int = 15, scrit = 22, sp = 47, sta = 67 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33684] = { "Vengeful Gladiator's Felweave Handguards", 10, 401, 146, 70, 4, 256, 0, 0, { armor = 293, int = 18, scrit = 22, sp = 40, sta = 50 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33685] = { "Vengeful Gladiator's Felweave Raiment", 20, 401, 146, 70, 4, 256, 0, 0, { armor = 454, int = 15, scrit = 33, sp = 39, sta = 61 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33686] = { "Vengeful Gladiator's Felweave Trousers", 7, 401, 146, 70, 4, 256, 0, 0, { armor = 424, int = 24, scrit = 33, sp = 53, sta = 67 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33687] = { "Vengeful Gladiator's Gavel", 21, 204, 146, 70, 4, 1115, 0, 0, { int = 20, shit = 17, sp = 247, speed = 1.6, sta = 30, wdps = 41.3 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 4 } } },
	[33688] = { "Vengeful Gladiator's Greatsword", 17, 208, 146, 70, 4, 7, 0, 0, { arp = 14, crit = 46, hit = 15, speed = 3.6, sta = 62, str = 46, wdps = 134.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33689] = { "Vengeful Gladiator's Hacker", 22, 200, 146, 70, 4, 71, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.5, sta = 30, wdps = 103 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33690] = { "Vengeful Gladiator's Kodohide Gloves", 10, 402, 146, 70, 4, 1024, 0, 0, { armor = 329, int = 34, mp5 = 10, sp = 42, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33691] = { "Vengeful Gladiator's Kodohide Helm", 1, 402, 146, 70, 4, 1024, 0, 0, { armor = 415, int = 39, mp5 = 10, sp = 48, sta = 58 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33692] = { "Vengeful Gladiator's Kodohide Legguards", 7, 402, 146, 70, 4, 1024, 0, 0, { armor = 443, int = 44, mp5 = 18, sp = 54, sta = 58 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33693] = { "Vengeful Gladiator's Kodohide Spaulders", 3, 402, 146, 70, 4, 1024, 0, 0, { armor = 400, int = 24, mp5 = 6, sp = 30, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33694] = { "Vengeful Gladiator's Kodohide Tunic", 5, 402, 146, 70, 4, 1024, 0, 0, { armor = 501, int = 35, mp5 = 11, sp = 47, sta = 55 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33695] = { "Vengeful Gladiator's Lamellar Chestpiece", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, int = 31, scrit = 38, sp = 30, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33696] = { "Vengeful Gladiator's Lamellar Gauntlets", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, int = 30, scrit = 29, sp = 35, sta = 44 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33697] = { "Vengeful Gladiator's Lamellar Helm", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, int = 28, scrit = 28, sp = 43, sta = 70 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33698] = { "Vengeful Gladiator's Lamellar Legguards", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, int = 29, scrit = 39, sp = 47, sta = 70 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33699] = { "Vengeful Gladiator's Lamellar Shoulders", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, int = 23, scrit = 28, sp = 28, sta = 44 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33700] = { "Vengeful Gladiator's Leather Gloves", 10, 402, 146, 70, 4, 8, 0, 0, { agi = 33, ap = 40, armor = 343, crit = 19, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33701] = { "Vengeful Gladiator's Leather Helm", 1, 402, 146, 70, 4, 8, 0, 0, { agi = 31, ap = 52, armor = 443, arp = 12, crit = 21, hit = 12, sta = 65 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33702] = { "Vengeful Gladiator's Leather Legguards", 7, 402, 146, 70, 4, 8, 0, 0, { agi = 35, ap = 50, armor = 471, arp = 12, crit = 25, hit = 12, sta = 67 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33703] = { "Vengeful Gladiator's Leather Spaulders", 3, 402, 146, 70, 4, 8, 0, 0, { agi = 34, ap = 30, armor = 400, crit = 27, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33704] = { "Vengeful Gladiator's Leather Tunic", 5, 402, 146, 70, 4, 8, 0, 0, { agi = 31, ap = 48, armor = 529, arp = 12, crit = 17, hit = 12, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33705] = { "Vengeful Gladiator's Left Ripper", 22, 213, 146, 70, 4, 1101, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.5, sta = 30, wdps = 103 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33706] = { "Vengeful Gladiator's Linked Armor", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, arp = 12, crit = 30, hit = 12, mp5 = 13, sta = 64, str = 27 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33707] = { "Vengeful Gladiator's Linked Gauntlets", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, crit = 32, sta = 51, str = 33 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33708] = { "Vengeful Gladiator's Linked Helm", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, arp = 12, crit = 33, hit = 12, sta = 67, str = 34 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33709] = { "Vengeful Gladiator's Linked Leggings", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, arp = 12, crit = 36, hit = 12, int = 33, sta = 67, str = 38 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33710] = { "Vengeful Gladiator's Linked Spaulders", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, crit = 27, mp5 = 9, sta = 52, str = 25 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33711] = { "Vengeful Gladiator's Mail Armor", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, int = 28, mp5 = 11, scrit = 29, sp = 42, sta = 54 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33712] = { "Vengeful Gladiator's Mail Gauntlets", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, int = 23, scrit = 28, sp = 39, sta = 46 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33713] = { "Vengeful Gladiator's Mail Helm", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, int = 23, scrit = 26, sp = 49, sta = 67 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33714] = { "Vengeful Gladiator's Mail Leggings", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, int = 33, mp5 = 11, scrit = 29, sp = 53, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33715] = { "Vengeful Gladiator's Mail Spaulders", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, int = 22, mp5 = 8, scrit = 22, sp = 29, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33716] = { "Vengeful Gladiator's Staff", 17, 210, 146, 70, 4, 1493, 0, 0, { crit = 46, fap = 1110, hit = 22, speed = 2, sta = 62, str = 46, wdps = 72.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33717] = { "Vengeful Gladiator's Mooncloth Gloves", 10, 401, 146, 70, 4, 16, 0, 0, { armor = 293, int = 23, sp = 35, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33718] = { "Vengeful Gladiator's Mooncloth Hood", 1, 401, 146, 70, 4, 16, 0, 0, { armor = 409, int = 23, sp = 37, sta = 73 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33719] = { "Vengeful Gladiator's Mooncloth Leggings", 7, 401, 146, 70, 4, 16, 0, 0, { armor = 424, int = 28, mp5 = 18, sp = 43, sta = 70 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33720] = { "Vengeful Gladiator's Mooncloth Mantle", 3, 401, 146, 70, 4, 16, 0, 0, { armor = 323, int = 21, sp = 30, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33721] = { "Vengeful Gladiator's Mooncloth Robe", 20, 401, 146, 70, 4, 16, 0, 0, { armor = 454, int = 27, mp5 = 11, sp = 32, sta = 61 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33722] = { "Vengeful Gladiator's Ornamented Chestguard", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, int = 37, scrit = 36, sp = 29, sta = 58 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33723] = { "Vengeful Gladiator's Ornamented Gloves", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, int = 29, scrit = 28, sp = 37, sta = 44 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33724] = { "Vengeful Gladiator's Ornamented Headcover", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, int = 34, scrit = 26, sp = 40, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33725] = { "Vengeful Gladiator's Ornamented Legplates", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, int = 39, scrit = 40, sp = 48, sta = 62 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33726] = { "Vengeful Gladiator's Ornamented Spaulders", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, int = 27, scrit = 28, sp = 27, sta = 40 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33727] = { "Vengeful Gladiator's Painsaw", 17, 206, 146, 70, 4, 1031, 0, 0, { ap = 92, crit = 47, speed = 2.2, sta = 62, wdps = 134.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33728] = { "Vengeful Gladiator's Plate Chestpiece", 5, 404, 146, 70, 4, 1, 0, 0, { armor = 1825, arp = 12, crit = 39, hit = 12, sta = 67, str = 39 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33729] = { "Vengeful Gladiator's Plate Gauntlets", 10, 404, 146, 70, 4, 1, 0, 0, { armor = 1141, crit = 32, sta = 52, str = 37 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33730] = { "Vengeful Gladiator's Plate Helm", 1, 404, 146, 70, 4, 1, 0, 0, { armor = 1483, arp = 12, crit = 35, hit = 12, sta = 61, str = 39 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33731] = { "Vengeful Gladiator's Plate Legguards", 7, 404, 146, 70, 4, 1, 0, 0, { armor = 1597, arp = 12, crit = 47, hit = 12, sta = 70, str = 51 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33732] = { "Vengeful Gladiator's Plate Shoulders", 3, 404, 146, 70, 4, 1, 0, 0, { armor = 1369, crit = 30, sta = 57, str = 33 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33733] = { "Vengeful Gladiator's Pummeler", 13, 204, 146, 70, 4, 1115, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 4 } } },
	[33734] = { "Vengeful Gladiator's Quickblade", 22, 207, 146, 70, 4, 399, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.5, sta = 30, wdps = 103 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33735] = { "Vengeful Gladiator's Redoubt", 14, 406, 146, 70, 4, 67, 0, 0, { armor = 6132, bv = 167, int = 21, sp = 35, sta = 31 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 4 } } },
	[33736] = { "Vengeful Gladiator's Reprieve", 23, 400, 146, 70, 4, 1503, 0, 0, { int = 21, sp = 35, sta = 31 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33737] = { "Vengeful Gladiator's Right Ripper", 21, 213, 146, 70, 4, 1101, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 4 } } },
	[33738] = { "Vengeful Gladiator's Ringmail Armor", 20, 403, 146, 70, 4, 64, 0, 0, { armor = 1022, int = 30, mp5 = 10, scrit = 30, sp = 42, sta = 54 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33739] = { "Vengeful Gladiator's Ringmail Gauntlets", 10, 403, 146, 70, 4, 64, 0, 0, { armor = 639, int = 23, scrit = 25, sp = 41, sta = 47 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33740] = { "Vengeful Gladiator's Ringmail Helm", 1, 403, 146, 70, 4, 64, 0, 0, { armor = 830, int = 28, scrit = 25, sp = 44, sta = 67 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33741] = { "Vengeful Gladiator's Ringmail Leggings", 7, 403, 146, 70, 4, 64, 0, 0, { armor = 894, int = 33, mp5 = 11, scrit = 29, sp = 53, sta = 64 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33742] = { "Vengeful Gladiator's Ringmail Spaulders", 3, 403, 146, 70, 4, 64, 0, 0, { armor = 766, int = 23, mp5 = 9, scrit = 20, sp = 29, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33743] = { "Vengeful Gladiator's Salvation", 21, 204, 146, 70, 4, 1115, 0, 0, { int = 23, sp = 247, speed = 1.6, sta = 35, wdps = 41.3 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 4 } } },
	[33744] = { "Vengeful Gladiator's Satin Gloves", 10, 401, 146, 70, 4, 16, 0, 0, { armor = 293, int = 22, sp = 35, sta = 48 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33745] = { "Vengeful Gladiator's Satin Hood", 1, 401, 146, 70, 4, 16, 0, 0, { armor = 409, int = 21, sp = 42, sta = 73 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33746] = { "Vengeful Gladiator's Satin Leggings", 7, 401, 146, 70, 4, 16, 0, 0, { armor = 424, int = 32, sp = 57, sta = 73 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33747] = { "Vengeful Gladiator's Satin Mantle", 3, 401, 146, 70, 4, 16, 0, 0, { armor = 323, int = 22, sp = 32, sta = 49 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33748] = { "Vengeful Gladiator's Satin Robe", 20, 401, 146, 70, 4, 16, 0, 0, { armor = 454, int = 27, sp = 40, sta = 63 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33749] = { "Vengeful Gladiator's Scaled Chestpiece", 5, 404, 146, 70, 4, 2, 0, 0, { armor = 1825, crit = 36, hit = 12, int = 27, sta = 54, str = 41 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33750] = { "Vengeful Gladiator's Scaled Gauntlets", 10, 404, 146, 70, 4, 2, 0, 0, { armor = 1141, crit = 26, int = 22, sta = 40, str = 40 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33751] = { "Vengeful Gladiator's Scaled Helm", 1, 404, 146, 70, 4, 2, 0, 0, { armor = 1483, crit = 28, hit = 12, int = 27, sta = 54, str = 47 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33752] = { "Vengeful Gladiator's Scaled Legguards", 7, 404, 146, 70, 4, 2, 0, 0, { armor = 1597, crit = 36, hit = 12, int = 23, sta = 66, str = 54 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33753] = { "Vengeful Gladiator's Scaled Shoulders", 3, 404, 146, 70, 4, 2, 0, 0, { armor = 1369, crit = 26, int = 20, sta = 39, str = 33 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33754] = { "Vengeful Gladiator's Shanker", 13, 215, 146, 70, 4, 1501, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.8, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 4 } } },
	[33755] = { "Vengeful Gladiator's Shield Wall", 14, 406, 146, 70, 4, 67, 0, 0, { armor = 6132, bv = 167, sta = 55 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1850, 4 } } },
	[33756] = { "Vengeful Gladiator's Shiv", 22, 215, 146, 70, 4, 1501, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.4, sta = 30, wdps = 103.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33757] = { "Vengeful Gladiator's Silk Amice", 3, 401, 146, 70, 4, 128, 0, 0, { armor = 323, int = 13, scrit = 17, sp = 40, sta = 50 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33758] = { "Vengeful Gladiator's Silk Cowl", 1, 401, 146, 70, 4, 128, 0, 0, { armor = 409, int = 23, scrit = 24, sp = 47, sta = 59 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33759] = { "Vengeful Gladiator's Silk Handguards", 10, 401, 146, 70, 4, 128, 0, 0, { armor = 293, int = 18, scrit = 22, sp = 40, sta = 50 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33760] = { "Vengeful Gladiator's Silk Raiment", 20, 401, 146, 70, 4, 128, 0, 0, { armor = 454, int = 15, scrit = 33, sp = 39, sta = 61 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33761] = { "Vengeful Gladiator's Silk Trousers", 7, 401, 146, 70, 4, 128, 0, 0, { armor = 424, int = 34, scrit = 33, sp = 53, sta = 59 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33762] = { "Vengeful Gladiator's Slicer", 13, 207, 146, 70, 4, 399, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 1850, 4 } } },
	[33763] = { "Vengeful Gladiator's Spellblade", 21, 215, 146, 70, 4, 1501, 0, 0, { int = 20, shit = 17, sp = 247, speed = 1.6, sta = 30, wdps = 41.3 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 1850, 4 } } },
	[33764] = { "Vengeful Gladiator's Touch of Defeat", 26, 219, 146, 70, 4, 400, 0, 0, { int = 14, sp = 18, speed = 1.9, sta = 18, wdps = 189.5 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33765] = { "Vengeful Gladiator's War Edge", 25, 216, 146, 70, 4, 13, 0, 0, { ap = 30, crit = 17, speed = 1.9, sta = 24, wdps = 92.9 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 4 } } },
	[33766] = { "Vengeful Gladiator's War Staff", 17, 210, 146, 70, 4, 1493, 0, 0, { int = 46, scrit = 46, sp = 247, speed = 2, spen = 35, sta = 62, wdps = 72.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[33767] = { "Vengeful Gladiator's Wyrmhide Gloves", 10, 402, 146, 70, 4, 1024, 0, 0, { armor = 329, int = 24, mp5 = 5, scrit = 12, sp = 43, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[33768] = { "Vengeful Gladiator's Wyrmhide Helm", 1, 402, 146, 70, 4, 1024, 0, 0, { armor = 415, int = 30, mp5 = 8, scrit = 17, sp = 53, sta = 58 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33769] = { "Vengeful Gladiator's Wyrmhide Legguards", 7, 402, 146, 70, 4, 1024, 0, 0, { armor = 457, int = 35, mp5 = 11, scrit = 22, sp = 61, sta = 58 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33770] = { "Vengeful Gladiator's Wyrmhide Spaulders", 3, 402, 146, 70, 4, 1024, 0, 0, { armor = 386, int = 20, mp5 = 4, scrit = 8, sp = 36, sta = 43 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2000, 4 } } },
	[33771] = { "Vengeful Gladiator's Wyrmhide Tunic", 5, 402, 146, 70, 4, 1024, 0, 0, { armor = 501, int = 28, mp5 = 6, scrit = 13, sp = 53, sta = 55 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 0, 4 } } },
	[33801] = { "Vengeful Gladiator's Mutilator", 22, 215, 146, 70, 4, 1501, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 1.8, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[33805] = { "Shadowhunter's Treads", 8, 403, 128, 70, 4, 71, 0, 0, { agi = 26, ap = 66, armor = 619, arp = 15, int = 25, sta = 26 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33810] = { "Amani Mask of Death", 1, 404, 128, 70, 4, 3, 0, 0, { armor = 1306, hit = 33, sta = 51, str = 46 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33811] = { "Vindicator's Plate Belt", 6, 404, 146, 70, 4, 3, 0, 0, { armor = 1027, crit = 35, sta = 49, str = 35 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33812] = { "Vindicator's Plate Greaves", 8, 404, 146, 70, 4, 3, 0, 0, { armor = 1255, crit = 35, sta = 49, str = 35 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33813] = { "Vindicator's Plate Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, crit = 21, sta = 36, str = 25 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33828] = { "Tome of Diabolic Remedy", 12, 400, 133, 70, 4, 1503, 0, 1, { mp5 = 23 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33829] = { "Hex Shrunken Head", 12, 400, 133, 70, 4, 1503, 0, 1, { sp = 53 }, { { "D", 568, 0.077, "Hex Lord Malacrass" } } },
	[33830] = { "Ancient Aqir Artifact", 12, 400, 133, 70, 4, 1503, 0, 1, { parry = 45 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33831] = { "Berserker's Call", 12, 400, 133, 70, 4, 1503, 0, 1, { ap = 90 }, { { "D", 568, 0.083, "Zul'jin" } } },
	[33832] = { "Battlemaster's Determination", 12, 400, 133, 70, 4, 1503, 0, 0, { ap = 80 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33853] = { "Vindicator's Band of Dominance", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 15, sp = 33, spen = 14, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33876] = { "Vindicator's Chain Bracers", 9, 403, 141, 70, 4, 68, 0, 0, { agi = 23, ap = 24, armor = 432, crit = 11, int = 13, sta = 33 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33877] = { "Vindicator's Chain Girdle", 6, 403, 146, 70, 4, 68, 0, 0, { agi = 33, ap = 38, armor = 575, crit = 18, int = 23, sta = 48 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33878] = { "Vindicator's Chain Sabatons", 8, 403, 146, 70, 4, 68, 0, 0, { agi = 33, ap = 38, armor = 702, crit = 18, int = 23, sta = 48 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33879] = { "Vindicator's Dragonhide Belt", 6, 402, 146, 70, 4, 1032, 0, 0, { agi = 29, armor = 300, crit = 21, int = 20, sta = 42, str = 30 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33880] = { "Vindicator's Dragonhide Boots", 8, 402, 146, 70, 4, 1032, 0, 0, { agi = 29, armor = 357, crit = 21, int = 20, sta = 42, str = 30 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33881] = { "Vindicator's Dragonhide Bracers", 9, 402, 141, 70, 4, 1032, 0, 0, { agi = 22, armor = 236, crit = 21, sta = 29, str = 22 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33882] = { "Vindicator's Dreadweave Belt", 6, 401, 146, 70, 4, 400, 0, 0, { armor = 208, int = 32, sp = 41, sta = 49 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33883] = { "Vindicator's Dreadweave Cuffs", 9, 401, 141, 70, 4, 400, 0, 0, { armor = 173, int = 20, sp = 29, sta = 34 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33884] = { "Vindicator's Dreadweave Stalkers", 8, 401, 146, 70, 4, 400, 0, 0, { armor = 238, int = 32, sp = 41, sta = 49 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33885] = { "Vindicator's Kodohide Belt", 6, 402, 146, 70, 4, 1032, 0, 0, { armor = 300, int = 30, mp5 = 11, sp = 40, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33886] = { "Vindicator's Kodohide Boots", 8, 402, 146, 70, 4, 1032, 0, 0, { armor = 357, int = 30, mp5 = 11, sp = 40, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33887] = { "Vindicator's Kodohide Bracers", 9, 402, 141, 70, 4, 1032, 0, 0, { armor = 236, int = 22, mp5 = 9, sp = 21, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33888] = { "Vindicator's Lamellar Belt", 6, 404, 146, 70, 4, 3, 0, 0, { armor = 1027, int = 30, scrit = 30, sp = 35, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33889] = { "Vindicator's Lamellar Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, int = 17, scrit = 20, sp = 27, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33890] = { "Vindicator's Lamellar Greaves", 8, 404, 146, 70, 4, 3, 0, 0, { armor = 1255, int = 30, scrit = 30, sp = 35, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33891] = { "Vindicator's Leather Belt", 6, 402, 146, 70, 4, 1032, 0, 0, { agi = 33, ap = 40, armor = 258, crit = 19, sta = 49 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33892] = { "Vindicator's Leather Boots", 8, 402, 146, 70, 4, 1032, 0, 0, { agi = 33, ap = 40, armor = 315, crit = 19, sta = 49 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33893] = { "Vindicator's Leather Bracers", 9, 402, 141, 70, 4, 1032, 0, 0, { agi = 25, ap = 26, armor = 194, crit = 12, sta = 33 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33894] = { "Vindicator's Linked Bracers", 9, 403, 141, 70, 4, 68, 0, 0, { armor = 432, crit = 21, int = 14, sta = 33, str = 25 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33895] = { "Vindicator's Linked Girdle", 6, 403, 146, 70, 4, 68, 0, 0, { armor = 575, crit = 33, int = 23, sta = 49, str = 34 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33896] = { "Vindicator's Linked Sabatons", 8, 403, 146, 70, 4, 68, 0, 0, { armor = 702, crit = 34, int = 23, sta = 49, str = 33 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33897] = { "Vindicator's Mail Bracers", 9, 403, 141, 70, 4, 68, 0, 0, { armor = 432, int = 17, scrit = 21, sp = 27, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33898] = { "Vindicator's Mail Girdle", 6, 403, 146, 70, 4, 68, 0, 0, { armor = 575, int = 30, scrit = 29, sp = 35, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33899] = { "Vindicator's Mail Sabatons", 8, 403, 146, 70, 4, 68, 0, 0, { armor = 702, int = 30, scrit = 29, sp = 35, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33900] = { "Vindicator's Mooncloth Belt", 6, 401, 146, 70, 4, 400, 0, 0, { armor = 208, int = 31, sp = 41, sta = 49 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33901] = { "Vindicator's Mooncloth Cuffs", 9, 401, 141, 70, 4, 400, 0, 0, { armor = 173, int = 20, sp = 29, sta = 34 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33902] = { "Vindicator's Mooncloth Slippers", 8, 401, 146, 70, 4, 400, 0, 0, { armor = 238, int = 31, sp = 41, sta = 49 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33903] = { "Vindicator's Ornamented Belt", 6, 404, 146, 70, 4, 3, 0, 0, { armor = 1027, int = 30, scrit = 30, sp = 35, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33904] = { "Vindicator's Ornamented Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, int = 17, scrit = 20, sp = 27, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33905] = { "Vindicator's Ornamented Greaves", 8, 404, 146, 70, 4, 3, 0, 0, { armor = 1255, int = 30, scrit = 30, sp = 35, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33906] = { "Vindicator's Ringmail Bracers", 9, 403, 141, 70, 4, 68, 0, 0, { armor = 432, int = 17, scrit = 21, sp = 27, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33907] = { "Vindicator's Ringmail Girdle", 6, 403, 146, 70, 4, 68, 0, 0, { armor = 575, int = 30, scrit = 29, sp = 35, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33908] = { "Vindicator's Ringmail Sabatons", 8, 403, 146, 70, 4, 68, 0, 0, { armor = 702, int = 30, scrit = 29, sp = 35, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33909] = { "Vindicator's Scaled Belt", 6, 404, 146, 70, 4, 3, 0, 0, { armor = 1027, crit = 27, int = 26, sta = 39, str = 40 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33910] = { "Vindicator's Scaled Bracers", 9, 404, 141, 70, 4, 3, 0, 0, { armor = 772, crit = 15, int = 15, sta = 28, str = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33911] = { "Vindicator's Scaled Greaves", 8, 404, 146, 70, 4, 3, 0, 0, { armor = 1255, crit = 27, int = 26, sta = 39, str = 40 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33912] = { "Vindicator's Silk Belt", 6, 401, 146, 70, 4, 400, 0, 0, { armor = 208, int = 30, scrit = 28, sp = 35, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33913] = { "Vindicator's Silk Cuffs", 9, 401, 141, 70, 4, 400, 0, 0, { armor = 173, int = 22, scrit = 15, sp = 27, sta = 29 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33914] = { "Vindicator's Silk Footguards", 8, 401, 146, 70, 4, 400, 0, 0, { armor = 238, int = 30, scrit = 28, sp = 35, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33915] = { "Vindicator's Wyrmhide Belt", 6, 402, 146, 70, 4, 1032, 0, 0, { armor = 300, int = 30, mp5 = 11, sp = 40, sta = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33916] = { "Vindicator's Wyrmhide Boots", 8, 402, 146, 70, 4, 1032, 0, 0, { armor = 357, int = 30, mp5 = 11, sp = 40, sta = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33917] = { "Vindicator's Wyrmhide Bracers", 9, 402, 141, 70, 4, 1032, 0, 0, { armor = 236, int = 20, mp5 = 9, sp = 23, sta = 31 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" }, { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33918] = { "Vindicator's Band of Salvation", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 20, mp5 = 8, sp = 27, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33919] = { "Vindicator's Band of Triumph", 11, 400, 141, 70, 4, 1503, 0, 1, { ap = 44, arp = 8, crit = 26, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33920] = { "Vindicator's Pendant of Conquest", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 15, scrit = 21, sp = 25, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33921] = { "Vindicator's Pendant of Dominance", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 20, sp = 30, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33922] = { "Vindicator's Pendant of Salvation", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 16, mp5 = 8, sp = 27, sta = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33923] = { "Vindicator's Pendant of Triumph", 2, 400, 141, 70, 4, 1503, 0, 1, { ap = 50, crit = 22, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[33965] = { "Hauberk of the Furious Elements", 5, 403, 128, 70, 4, 71, 0, 0, { armor = 900, int = 34, scrit = 23, shaste = 35, sp = 54, sta = 39 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33970] = { "Pauldrons of the Furious Elements", 3, 403, 128, 70, 4, 71, 0, 0, { armor = 675, int = 24, shaste = 33, sp = 40, sta = 28 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33971] = { "Elunite Imbued Leggings", 7, 402, 128, 70, 4, 1103, 0, 0, { armor = 353, int = 40, scrit = 31, sp = 46, sta = 30 }, { { "C", 568, 0.125, "Tanzar's Trunk" } } },
	[33972] = { "Mask of Primal Power", 1, 402, 128, 70, 4, 1103, 0, 0, { armor = 328, int = 39, scrit = 30, sp = 46, sta = 33 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[33973] = { "Pauldrons of Tribal Fury", 3, 402, 128, 70, 4, 1103, 0, 0, { armor = 303, int = 23, shit = 26, sp = 39, sta = 21 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[33974] = { "Grasp of the Moonkin", 10, 402, 128, 70, 4, 1103, 0, 0, { armor = 252, int = 30, shaste = 25, sp = 40, sta = 28 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[34009] = { "Hammer of Judgement", 21, 204, 141, 70, 4, 1115, 0, 0, { int = 22, shit = 22, sp = 236, speed = 1.8, sta = 33, wdps = 41.3 }, { { "T", 534, 0.001, 0 } } },
	[34011] = { "Illidari Runeshield", 14, 406, 141, 70, 4, 67, 0, 0, { armor = 5930, bv = 160, int = 27, sp = 34, sta = 45 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[34012] = { "Shroud of the Final Stand", 16, 401, 141, 70, 4, 1503, 0, 0, { armor = 118, int = 22, mp5 = 14, sp = 34, sta = 24 }, { { "D", 564, 0.006, "Promenade Sentinel" } } },
	[34014] = { "Vengeful Gladiator's Waraxe", 17, 201, 146, 70, 4, 4, 0, 0, { ap = 92, arp = 14, crit = 46, hit = 15, speed = 3, sta = 62, wdps = 134 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 4 } } },
	[34015] = { "Vengeful Gladiator's Chopper", 22, 200, 146, 70, 4, 71, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[34016] = { "Vengeful Gladiator's Left Render", 22, 213, 146, 70, 4, 1101, 0, 0, { ap = 34, arp = 7, crit = 21, hit = 8, speed = 2.6, sta = 30, wdps = 103.1 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[34033] = { "Vengeful Gladiator's Grimoire", 23, 400, 146, 70, 4, 1503, 0, 0, { sp = 28, spen = 35, sta = 34 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 1850, 4 } } },
	[34049] = { "Battlemaster's Audacity", 12, 400, 133, 70, 4, 1503, 0, 0, { sp = 47 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[34050] = { "Battlemaster's Perseverance", 12, 400, 133, 70, 4, 1503, 0, 0, { sp = 47 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[34059] = { "Vengeful Gladiator's Baton of Light", 26, 219, 146, 70, 4, 400, 0, 0, { int = 14, sp = 18, speed = 1.9, sta = 18, wdps = 189.5 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 4 } } },
	[34066] = { "Vengeful Gladiator's Piercing Touch", 26, 219, 146, 70, 4, 400, 0, 0, { sp = 14, speed = 1.9, spen = 20, sta = 18, wdps = 189.5 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 0, 4 } } },
	[34162] = { "Battlemaster's Depravity", 12, 400, 133, 70, 4, 1503, 0, 0, { scrit = 40 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[34163] = { "Battlemaster's Cruelty", 12, 400, 133, 70, 4, 1503, 0, 0, { crit = 40 }, { { "V", "G'eras", 0, 0, 0, 11, 75 } } },
	[34164] = { "Dragonscale-Encrusted Longblade", 13, 207, 154, 70, 4, 399, 0, 0, { exp = 25, haste = 25, speed = 1.5, sta = 36, wdps = 108 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34165] = { "Fang of Kalecgos", 13, 215, 154, 70, 4, 1501, 0, 0, { agi = 25, ap = 48, haste = 25, speed = 1.5, wdps = 108 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34166] = { "Band of Lucent Beams", 11, 400, 154, 70, 4, 1503, 0, 1, { int = 25, mp5 = 10, shaste = 22, sp = 39, sta = 24 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34167] = { "Legplates of the Holy Juggernaut", 7, 404, 159, 70, 4, 3, 0, 0, { armor = 1735, int = 41, mp5 = 23, scrit = 37, sp = 53, sta = 49 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34168] = { "Starstalker Legguards", 7, 403, 159, 70, 4, 71, 0, 0, { agi = 57, ap = 120, armor = 971, hit = 20, int = 24, sta = 49 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34169] = { "Breeches of Natural Aggression", 7, 402, 159, 70, 4, 1103, 0, 0, { armor = 436, int = 41, scrit = 49, sp = 71, sta = 42 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34170] = { "Pantaloons of Calming Strife", 7, 401, 159, 70, 4, 1503, 0, 0, { armor = 232, int = 36, scrit = 25, sp = 71, spi = 42, sta = 29 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor" } } },
	[34176] = { "Reign of Misery", 21, 204, 154, 70, 4, 1115, 0, 0, { int = 25, shaste = 30, sp = 266, speed = 1.6, sta = 24, wdps = 41.3 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34177] = { "Clutch of Demise", 2, 400, 154, 70, 4, 1503, 0, 0, { agi = 25, ap = 64, haste = 30, sta = 33 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34178] = { "Collar of the Pit Lord", 2, 400, 154, 70, 4, 1503, 0, 0, { def = 25, exp = 29, sta = 63 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34179] = { "Heart of the Pit", 23, 400, 154, 70, 4, 1503, 0, 0, { int = 21, shaste = 32, sp = 39, sta = 33 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34180] = { "Felfury Legplates", 7, 404, 159, 70, 4, 3, 0, 0, { armor = 1735, crit = 34, haste = 50, sta = 48, str = 61 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34181] = { "Leggings of Calamity", 7, 401, 159, 70, 4, 1503, 0, 0, { armor = 232, int = 41, scrit = 33, shaste = 32, sp = 71, sta = 48 }, { { "D", 580, 0.166, "Brutallus" } } },
	[34182] = { "Grand Magister's Staff of Torrents", 17, 210, 154, 70, 4, 1493, 0, 0, { int = 52, scrit = 49, shit = 50, sp = 266, speed = 3.2, sta = 57, wdps = 73.8 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34184] = { "Brooch of the Highborne", 2, 400, 154, 70, 4, 1503, 0, 0, { int = 22, mp5 = 11, shaste = 20, sp = 37, sta = 33 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34185] = { "Sword Breaker's Bulwark", 14, 406, 154, 70, 4, 67, 0, 0, { armor = 6459, block = 16, bv = 271, def = 20, sta = 49 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34186] = { "Chain Links of the Tumultuous Storm", 7, 403, 159, 70, 4, 71, 0, 0, { armor = 971, int = 41, scrit = 35, shaste = 30, sp = 71, sta = 48 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34188] = { "Leggings of the Immortal Night", 7, 402, 159, 70, 4, 1103, 0, 0, { agi = 41, ap = 124, armor = 436, arp = 32, hit = 32, sta = 48 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34189] = { "Band of Ruinous Delight", 11, 400, 154, 70, 4, 1503, 0, 1, { ap = 66, arp = 23, crit = 32, sta = 30 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34190] = { "Crimson Paragon's Cover", 16, 401, 154, 70, 4, 1503, 0, 0, { armor = 129, dodge = 28, exp = 28, sta = 61 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34192] = { "Pauldrons of Perseverance", 3, 404, 159, 70, 4, 3, 0, 0, { armor = 1487, block = 32, bv = 135, def = 27, sta = 60 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34193] = { "Spaulders of the Thalassian Savior", 3, 404, 159, 70, 4, 3, 0, 0, { armor = 1487, int = 25, mp5 = 18, scrit = 22, sp = 53, sta = 28 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34194] = { "Mantle of the Golden Forest", 3, 403, 159, 70, 4, 71, 0, 0, { agi = 40, ap = 90, armor = 832, arp = 22, sta = 40 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34195] = { "Shoulderpads of Vehemence", 3, 402, 159, 70, 4, 1103, 0, 0, { agi = 33, ap = 90, armor = 374, haste = 30, hit = 26, sta = 45 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34196] = { "Golden Bow of Quel'Thalas", 15, 202, 154, 70, 4, 13, 0, 0, { agi = 18, ap = 34, arp = 25, speed = 3, wdps = 97.3 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34197] = { "Shiv of Exsanguination", 13, 215, 154, 70, 4, 1501, 0, 0, { agi = 25, ap = 42, arp = 28, speed = 1.8, wdps = 108.1 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34198] = { "Stanchion of Primal Instinct", 17, 210, 154, 70, 4, 1493, 0, 0, { agi = 75, arp = 50, fap = 1197, speed = 3, sta = 50, str = 47, wdps = 73.7 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34199] = { "Archon's Gavel", 21, 204, 154, 70, 4, 1115, 0, 0, { int = 25, mp5 = 13, sp = 266, speed = 1.8, sta = 24, wdps = 41.6 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34202] = { "Shawl of Wonderment", 3, 401, 159, 70, 4, 1503, 0, 0, { armor = 199, int = 26, mp5 = 11, shaste = 33, sp = 53, sta = 33 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34203] = { "Grip of Mannoroth", 22, 213, 154, 70, 4, 1101, 0, 0, { ap = 46, haste = 31, hit = 20, speed = 1.5, wdps = 108 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34204] = { "Amulet of Unfettered Magics", 2, 400, 154, 70, 4, 1503, 0, 0, { int = 17, shaste = 32, shit = 15, sp = 39, sta = 24 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34205] = { "Shroud of Redeemed Souls", 16, 401, 154, 70, 4, 1503, 0, 0, { armor = 129, int = 24, mp5 = 16, sp = 39, sta = 27 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34206] = { "Book of Highborne Hymns", 23, 400, 154, 70, 4, 1503, 0, 0, { int = 20, mp5 = 11, shaste = 22, sp = 37, sta = 33 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34208] = { "Equilibrium Epaulets", 3, 403, 159, 70, 4, 71, 0, 0, { armor = 832, int = 30, mp5 = 15, shaste = 24, sp = 53, sta = 30 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34209] = { "Spaulders of Reclamation", 3, 402, 159, 70, 4, 1103, 0, 0, { armor = 374, int = 26, shaste = 30, sp = 53, spi = 30, sta = 27 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34210] = { "Amice of the Convoker", 3, 401, 159, 70, 4, 1503, 0, 0, { armor = 199, int = 28, scrit = 22, shaste = 30, sp = 53, sta = 36 }, { { "D", 580, 0.395, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[34211] = { "Harness of Carnal Instinct", 5, 402, 159, 70, 4, 1103, 0, 0, { agi = 44, armor = 807, arp = 28, int = 22, sta = 64, str = 52 }, { { "D", 580, 0.167, "Entropius" } } },
	[34212] = { "Sunglow Vest", 5, 402, 159, 70, 4, 1103, 0, 0, { armor = 499, int = 41, mp5 = 16, shaste = 33, sp = 71, sta = 48 }, { { "D", 580, 0.167, "Entropius" } } },
	[34213] = { "Ring of Hardened Resolve", 11, 400, 154, 70, 4, 1503, 0, 1, { armor = 308, bv = 84, def = 32, exp = 22, sta = 48 }, { { "D", 580, 0.167, "Entropius" } } },
	[34214] = { "Muramasa", 13, 207, 154, 70, 4, 399, 0, 0, { haste = 35, hit = 17, speed = 2.6, sta = 27, wdps = 107.9 }, { { "D", 580, 0.167, "Entropius" } } },
	[34215] = { "Warharness of Reckless Fury", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, crit = 41, haste = 32, sta = 67, str = 61 }, { { "D", 580, 0.167, "Entropius" } } },
	[34216] = { "Heroic Judicator's Chestguard", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, def = 29, dodge = 44, int = 22, sp = 60, sta = 78 }, { { "D", 580, 0.167, "Entropius" } } },
	[34228] = { "Vicious Hawkstrider Hauberk", 5, 403, 159, 70, 4, 71, 0, 0, { agi = 47, ap = 104, armor = 1110, arp = 26, int = 30, sta = 64 }, { { "D", 580, 0.167, "Entropius" } } },
	[34229] = { "Garments of Serene Shores", 5, 403, 159, 70, 4, 71, 0, 0, { armor = 1110, int = 41, mp5 = 20, scrit = 25, sp = 71, sta = 48 }, { { "D", 580, 0.167, "Entropius" } } },
	[34230] = { "Ring of Omnipotence", 11, 400, 154, 70, 4, 1503, 0, 0, { int = 14, scrit = 22, shaste = 31, sp = 40, sta = 21 }, { { "D", 580, 0.167, "Entropius" } } },
	[34231] = { "Aegis of Angelic Fortune", 14, 406, 154, 70, 4, 67, 0, 0, { armor = 6459, bv = 178, int = 21, mp5 = 16, sp = 39, sta = 33 }, { { "D", 580, 0.167, "Entropius" } } },
	[34232] = { "Fel Conquerer Raiments", 20, 401, 159, 70, 4, 1503, 0, 0, { armor = 266, int = 41, scrit = 24, shaste = 33, sp = 71, sta = 60 }, { { "D", 580, 0.167, "Entropius" } } },
	[34233] = { "Robes of Faltered Light", 20, 401, 154, 70, 4, 1503, 0, 0, { armor = 257, int = 40, shaste = 32, sp = 71, spi = 40, sta = 39 }, { { "D", 580, 0.167, "Entropius" } } },
	[34234] = { "Shadowed Gauntlets of Paroxysm", 10, 402, 159, 70, 4, 1103, 0, 0, { agi = 41, ap = 82, armor = 312, haste = 30, sta = 33 }, { { "D", 580, 0.167, "Entropius" } } },
	[34240] = { "Gauntlets of the Soothed Soul", 10, 404, 159, 70, 4, 3, 0, 0, { armor = 1239, int = 33, mp5 = 11, shaste = 30, sp = 53, sta = 27 }, { { "D", 580, 0.167, "Entropius" } } },
	[34241] = { "Cloak of Unforgivable Sin", 16, 401, 164, 70, 4, 1503, 0, 0, { agi = 26, ap = 72, armor = 137, haste = 32, sta = 25 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34242] = { "Tattered Cape of Antonidas", 16, 401, 164, 70, 4, 1503, 0, 0, { armor = 137, int = 26, shaste = 32, sp = 42, sta = 25 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34243] = { "Helm of Burning Righteousness", 1, 404, 164, 70, 4, 3, 0, 0, { armor = 1660, int = 43, mp5 = 18, scrit = 34, sp = 74, sta = 51 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34244] = { "Duplicitous Guise", 1, 402, 164, 70, 4, 1103, 0, 0, { agi = 43, ap = 126, armor = 418, haste = 34, hit = 30, sta = 57 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34245] = { "Cover of Ursol the Wise", 1, 402, 164, 70, 4, 1103, 0, 0, { armor = 418, int = 42, mp5 = 14, sp = 75, spi = 40, sta = 48 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34247] = { "Apolyon, the Soul-Render", 17, 208, 164, 70, 4, 7, 0, 0, { ap = 126, crit = 42, haste = 32, speed = 3.4, sta = 75, wdps = 148.7 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34329] = { "Crux of the Apocalypse", 13, 215, 164, 70, 4, 1501, 0, 0, { agi = 18, ap = 56, haste = 27, speed = 1.8, sta = 15, wdps = 114.2 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34331] = { "Hand of the Deceiver", 21, 213, 164, 70, 4, 1101, 0, 0, { ap = 54, arp = 28, speed = 2.6, sta = 28, wdps = 114.4 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34332] = { "Cowl of Gul'dan", 1, 403, 164, 70, 4, 71, 0, 0, { armor = 929, int = 43, scrit = 36, shaste = 32, sp = 74, sta = 51 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34333] = { "Coif of Alleria", 1, 403, 164, 70, 4, 71, 0, 0, { agi = 43, ap = 126, armor = 929, arp = 26, crit = 34, int = 25, sta = 45 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34334] = { "Thori'dal, the Stars' Fury", 15, 202, 164, 70, 5, 13, 0, 1, { agi = 17, ap = 34, arp = 17, crit = 16, speed = 2.7, wdps = 162.8 }, { { "D", 580, 0.06, "Kil'jaeden" } } },
	[34335] = { "Hammer of Sanctification", 21, 204, 164, 70, 4, 1115, 0, 0, { int = 25, mp5 = 11, shaste = 23, sp = 293, speed = 1.8, sta = 19, wdps = 41.4 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34336] = { "Sunflare", 21, 215, 164, 70, 4, 1501, 0, 0, { int = 20, scrit = 30, shaste = 23, sp = 292, speed = 1.8, sta = 17, wdps = 41.4 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34337] = { "Golden Staff of the Sin'dorei", 17, 210, 164, 70, 4, 1493, 0, 0, { int = 54, shaste = 32, sp = 293, speed = 3.2, spi = 57, sta = 60, wdps = 75.6 }, { { "D", 580, 0.167, "Kil'jaeden" } } },
	[34339] = { "Cowl of Light's Purity", 1, 401, 164, 70, 4, 1503, 0, 0, { armor = 222, int = 42, shaste = 30, sp = 75, spi = 38, sta = 51 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34340] = { "Dark Conjuror's Collar", 1, 401, 164, 70, 4, 1503, 0, 0, { armor = 222, int = 42, scrit = 38, shaste = 30, sp = 75, sta = 51 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34341] = { "Borderland Paingrips", 10, 404, 164, 70, 4, 3, 0, 0, { armor = 1277, arp = 23, crit = 39, sta = 48, str = 47 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34342] = { "Handguards of the Dawn", 10, 401, 164, 70, 4, 1503, 0, 0, { armor = 171, int = 32, shaste = 27, sp = 47, spi = 36, sta = 33 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34343] = { "Thalassian Ranger Gauntlets", 10, 403, 164, 70, 4, 71, 0, 0, { agi = 40, ap = 80, armor = 715, arp = 26, crit = 23, int = 27, sta = 43 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34344] = { "Handguards of Defiled Worlds", 10, 401, 164, 70, 4, 1503, 0, 0, { armor = 171, int = 32, shaste = 36, shit = 27, sp = 47, sta = 33 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34345] = { "Crown of Anasterian", 1, 404, 164, 70, 4, 3, 0, 0, { armor = 1660, arp = 33, crit = 40, sta = 67, str = 61 }, { { "D", 580, 0.214, "Kil'jaeden" } } },
	[34347] = { "Wand of the Demonsoul", 26, 219, 154, 70, 4, 400, 0, 0, { int = 10, shaste = 18, sp = 22, speed = 1.5, sta = 9, wdps = 198.3 }, { { "T", 580, 0.003, 0 } } },
	[34348] = { "Wand of Cleansing Light", 26, 219, 154, 70, 4, 400, 0, 0, { int = 8, shaste = 8, sp = 22, speed = 1.5, spi = 18, wdps = 198.3 }, { { "T", 580, 0.003, 0 } } },
	[34352] = { "Borderland Fortress Grips", 10, 404, 156, 70, 4, 3, 0, 0, { armor = 1217, def = 22, dodge = 36, parry = 29, sta = 66 }, { { "D", 580, 0.166, "Felmyst" } } },
	[34353] = { "Quad Deathblow X44 Goggles", 1, 402, 159, 70, 4, 1103, 0, 0, { agi = 61, ap = 104, armor = 405, hit = 24, sta = 47 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34354] = { "Mayhem Projection Goggles", 1, 404, 159, 70, 4, 3, 0, 0, { armor = 1611, crit = 51, hit = 26, sta = 47, str = 62 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34355] = { "Lightning Etched Specs", 1, 403, 159, 70, 4, 71, 0, 0, { armor = 902, scrit = 53, shit = 25, sp = 71, sta = 47 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34356] = { "Surestrike Goggles v3.0", 1, 403, 159, 70, 4, 71, 0, 0, { ap = 124, armor = 902, crit = 51, hit = 26, sta = 47 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34357] = { "Hard Khorium Goggles", 1, 404, 159, 70, 4, 3, 0, 0, { armor = 1611, def = 51, dodge = 35, hit = 27, sta = 86 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34358] = { "Hard Khorium Choker", 2, 400, 159, 70, 4, 1503, 0, 0, { ap = 58, arp = 22, haste = 29, sta = 42 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 755, 350 },
	[34359] = { "Pendant of Sunfire", 2, 400, 159, 70, 4, 1503, 0, 0, { int = 19, scrit = 25, shaste = 25, sp = 34, sta = 27 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 755, 350 },
	[34360] = { "Amulet of Flowing Life", 2, 400, 159, 70, 4, 1503, 0, 0, { int = 19, mp5 = 13, shaste = 25, sp = 34, sta = 27 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 8, "from a recipe", 0, 1 } }, 755, 350 },
	[34361] = { "Hard Khorium Band", 11, 400, 159, 70, 4, 1503, 0, 0, { agi = 30, ap = 58, haste = 28, sta = 42 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34362] = { "Loop of Forged Power", 11, 400, 159, 70, 4, 1503, 0, 0, { int = 28, shaste = 30, shit = 19, sp = 34, sta = 27 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34363] = { "Ring of Flowing Life", 11, 400, 159, 70, 4, 1503, 0, 0, { int = 28, mp5 = 10, shaste = 30, sp = 34, sta = 27 }, { { "X", "Crafted: Jewelcrafting", 755, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34364] = { "Sunfire Robe", 20, 401, 159, 70, 4, 1503, 0, 0, { armor = 266, int = 34, scrit = 40, shaste = 40, sp = 71, sta = 36 }, { { "X", "Crafted: Tailoring", 197, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 197, 350 },
	[34365] = { "Robe of Eternal Light", 20, 401, 159, 70, 4, 1503, 0, 0, { armor = 266, int = 34, mp5 = 20, shaste = 40, sp = 71, sta = 36 }, { { "X", "Crafted: Tailoring", 197, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 197, 350 },
	[34366] = { "Sunfire Handwraps", 10, 401, 159, 70, 4, 1503, 0, 0, { armor = 166, int = 30, scrit = 37, sp = 53, sta = 33 }, { { "X", "Crafted: Tailoring", 197, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34367] = { "Hands of Eternal Light", 10, 401, 159, 70, 4, 1503, 0, 0, { armor = 166, int = 30, sp = 53, spi = 37, sta = 33 }, { { "X", "Crafted: Tailoring", 197, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34369] = { "Carapace of Sun and Shadow", 5, 402, 159, 70, 4, 1103, 0, 0, { agi = 42, ap = 120, armor = 499, haste = 38, hit = 30, sta = 45 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 165, 350 },
	[34370] = { "Gloves of Immortal Dusk", 10, 402, 159, 70, 4, 1103, 0, 0, { agi = 30, ap = 90, armor = 312, arp = 22, crit = 30, sta = 33 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34371] = { "Leather Chestguard of the Sun", 5, 402, 159, 70, 4, 1103, 0, 0, { armor = 499, int = 41, mp5 = 16, sp = 71, spi = 33, sta = 48 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 165, 350 },
	[34372] = { "Leather Gauntlets of the Sun", 10, 402, 159, 70, 4, 1103, 0, 0, { armor = 312, int = 26, shaste = 38, sp = 44, spi = 30, sta = 25 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34373] = { "Embrace of the Phoenix", 5, 403, 159, 70, 4, 71, 0, 0, { agi = 44, ap = 104, armor = 1110, haste = 44, int = 30, sta = 43 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 165, 350 },
	[34374] = { "Fletcher's Gloves of the Phoenix", 10, 403, 159, 70, 4, 71, 0, 0, { agi = 30, ap = 76, armor = 694, haste = 34, int = 25, sta = 33 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34375] = { "Sun-Drenched Scale Chestguard", 5, 403, 159, 70, 4, 71, 0, 0, { armor = 1110, int = 41, mp5 = 13, shaste = 40, sp = 71, sta = 48 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 165, 350 },
	[34376] = { "Sun-Drenched Scale Gloves", 10, 403, 159, 70, 4, 71, 0, 0, { armor = 694, int = 36, shaste = 32, sp = 44, sta = 45 }, { { "X", "Crafted: Leatherworking", 165, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34377] = { "Hard Khorium Battleplate", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, arp = 40, crit = 41, sta = 55, str = 61 }, { { "X", "Crafted: Blacksmithing", 164, 365, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 164, 350 },
	[34378] = { "Hard Khorium Battlefists", 10, 404, 159, 70, 4, 3, 0, 0, { armor = 1239, haste = 36, hit = 23, sta = 45, str = 45 }, { { "X", "Crafted: Blacksmithing", 164, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34379] = { "Sunblessed Breastplate", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, int = 51, mp5 = 18, scrit = 34, sp = 61, sta = 40 }, { { "X", "Crafted: Blacksmithing", 164, 365, 8, "from a recipe", 0, 1 } }, 164, 350 },
	[34380] = { "Sunblessed Gauntlets", 10, 404, 159, 70, 4, 3, 0, 0, { armor = 1239, int = 31, mp5 = 10, scrit = 36, sp = 44, sta = 33 }, { { "X", "Crafted: Blacksmithing", 164, 365, 12, "recipe drops from trash in Sunwell Plateau", 580 } } },
	[34381] = { "Felstrength Legplates", 7, 404, 159, 70, 4, 3, 0, 0, { armor = 1735, def = 40, dodge = 50, exp = 40, sta = 78 }, { { "D", 580, 0.166, "Brutallus (Felfury Legplates)" } } },
	[34382] = { "Judicator's Legguards", 7, 404, 159, 70, 4, 3, 0, 0, { armor = 1735, bv = 66, def = 40, dodge = 34, int = 22, sp = 47, sta = 78 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor (Legplates of the Holy Juggernaut)" } } },
	[34383] = { "Kilt of Spiritual Reconstruction", 7, 403, 159, 70, 4, 71, 0, 0, { armor = 971, int = 41, mp5 = 18, shaste = 30, sp = 71, sta = 48 }, { { "D", 580, 0.166, "Felmyst (Chain Links of the Tumultuous Storm)" } } },
	[34384] = { "Breeches of Natural Splendor", 7, 402, 159, 70, 4, 1103, 0, 0, { armor = 436, int = 41, sp = 71, spi = 49, sta = 42 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor (Breeches of Natural Aggression)" } } },
	[34385] = { "Leggings of the Immortal Beast", 7, 402, 159, 70, 4, 1103, 0, 0, { agi = 46, armor = 800, arp = 27, int = 25, sta = 66, str = 44 }, { { "D", 580, 0.166, "Felmyst (Leggings of the Immortal Night)" } } },
	[34386] = { "Pantaloons of Growing Strife", 7, 401, 159, 70, 4, 1503, 0, 0, { armor = 232, int = 36, shaste = 42, sp = 71, spi = 25, sta = 29 }, { { "D", 580, 0.143, "Sathrovarr the Corruptor (Pantaloons of Calming Strife)" } } },
	[34388] = { "Pauldrons of Berserking", 3, 404, 159, 70, 4, 3, 0, 0, { armor = 1487, crit = 30, haste = 27, sta = 48, str = 45 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Pauldrons of Perseverance)" } } },
	[34389] = { "Spaulders of the Thalassian Defender", 3, 404, 159, 70, 4, 3, 0, 0, { armor = 1487, bv = 102, def = 27, int = 24, sp = 37, sta = 60 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Spaulders of the Thalassian Savior)" } } },
	[34390] = { "Erupting Epaulets", 3, 403, 159, 70, 4, 71, 0, 0, { armor = 832, int = 30, scrit = 30, shaste = 24, sp = 53, sta = 30 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Equilibrium Epaulets)" } } },
	[34391] = { "Spaulders of Devastation", 3, 402, 159, 70, 4, 1103, 0, 0, { armor = 374, int = 30, shaste = 30, sp = 53, spi = 26, sta = 27 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Spaulders of Reclamation)" } } },
	[34392] = { "Demontooth Shoulderpads", 3, 402, 159, 70, 4, 1103, 0, 0, { agi = 38, armor = 514, arp = 15, crit = 20, int = 19, sta = 38, str = 38 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Shoulderpads of Vehemence)" } } },
	[34393] = { "Shoulderpads of Knowledge's Pursuit", 3, 401, 159, 70, 4, 1503, 0, 0, { armor = 199, int = 33, scrit = 26, sp = 53, spi = 22, sta = 33 }, { { "D", 580, 0.222, "Grand Warlock Alythess (Shawl of Wonderment)" } } },
	[34394] = { "Breastplate of Agony's Aversion", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, def = 36, dodge = 52, haste = 40, sta = 78 }, { { "D", 580, 0.167, "Entropius (Warharness of Reckless Fury)" } } },
	[34395] = { "Noble Judicator's Chestguard", 5, 404, 159, 70, 4, 3, 0, 0, { armor = 1983, int = 52, mp5 = 13, shaste = 34, sp = 61, sta = 52 }, { { "D", 580, 0.167, "Entropius (Heroic Judicator's Chestguard)" } } },
	[34396] = { "Garments of Crashing Shores", 5, 403, 159, 70, 4, 71, 0, 0, { armor = 1110, int = 41, scrit = 25, shaste = 40, sp = 71, sta = 48 }, { { "D", 580, 0.167, "Entropius (Garments of Serene Shores)" } } },
	[34397] = { "Bladed Chaos Tunic", 5, 402, 159, 70, 4, 1103, 0, 0, { agi = 42, ap = 120, armor = 499, arp = 30, crit = 38, sta = 45 }, { { "D", 580, 0.167, "Entropius (Harness of Carnal Instinct)" } } },
	[34398] = { "Utopian Tunic of Elune", 5, 402, 159, 70, 4, 1103, 0, 0, { armor = 499, int = 41, shaste = 33, sp = 71, spi = 32, sta = 48 }, { { "D", 580, 0.167, "Entropius (Sunglow Vest)" } } },
	[34399] = { "Robes of Ghostly Hatred", 20, 401, 159, 70, 4, 1503, 0, 0, { armor = 266, int = 40, scrit = 26, shaste = 27, sp = 71, spi = 32, sta = 39 }, { { "D", 580, 0.167, "Entropius (Robes of Faltered Light)" } } },
	[34400] = { "Crown of Dath'Remar", 1, 404, 159, 70, 4, 3, 0, 0, { armor = 1611, def = 32, dodge = 53, parry = 33, sta = 91 }, { { "D", 580, 0.214, "Kil'jaeden (Crown of Anasterian)" } } },
	[34401] = { "Helm of Uther's Resolve", 1, 404, 159, 70, 4, 3, 0, 0, { armor = 1611, bv = 75, def = 32, dodge = 41, int = 20, sp = 39, sta = 91 }, { { "D", 580, 0.214, "Kil'jaeden (Helm of Burning Righteousness)" } } },
	[34402] = { "Shroud of Chieftain Ner'zhul", 1, 403, 159, 70, 4, 71, 0, 0, { armor = 902, int = 41, mp5 = 16, shaste = 33, sp = 71, sta = 48 }, { { "D", 580, 0.214, "Kil'jaeden (Cowl of Gul'dan)" } } },
	[34403] = { "Cover of Ursoc the Mighty", 1, 402, 159, 70, 4, 1103, 0, 0, { armor = 405, int = 41, scrit = 37, sp = 71, spi = 30, sta = 45 }, { { "D", 580, 0.214, "Kil'jaeden (Cover of Ursol the Wise)" } } },
	[34404] = { "Mask of the Fury Hunter", 1, 402, 159, 70, 4, 1103, 0, 0, { agi = 50, armor = 643, crit = 30, int = 20, sta = 58, str = 50 }, { { "D", 580, 0.214, "Kil'jaeden (Duplicitous Guise)" } } },
	[34405] = { "Helm of Arcane Purity", 1, 401, 164, 70, 4, 1503, 0, 0, { armor = 222, int = 42, scrit = 30, sp = 75, spi = 38, sta = 51 }, { { "D", 580, 0.214, "Kil'jaeden (Cowl of Light's Purity)" } } },
	[34406] = { "Gloves of Tyri's Power", 10, 401, 164, 70, 4, 1503, 0, 0, { armor = 171, int = 32, shaste = 36, sp = 47, spi = 27, sta = 33 }, { { "D", 580, 0.214, "Kil'jaeden (Handguards of the Dawn)" } } },
	[34407] = { "Tranquil Moonlight Wraps", 10, 402, 154, 70, 4, 1103, 0, 0, { armor = 302, int = 28, scrit = 30, sp = 50, spi = 20, sta = 30 }, { { "D", 580, 1, "Grand Warlock Alythess (Sunmote)" } } },
	[34408] = { "Gloves of the Forest Drifter", 10, 402, 159, 70, 4, 1103, 0, 0, { agi = 34, armor = 564, arp = 20, int = 20, sta = 45, str = 34 }, { { "D", 580, 0.167, "Entropius (Shadowed Gauntlets of Paroxysm)" } } },
	[34409] = { "Gauntlets of the Ancient Frostwolf", 10, 403, 159, 70, 4, 71, 0, 0, { armor = 694, int = 32, mp5 = 13, shaste = 28, sp = 43, sta = 30 }, { { "D", 580, 1, "Grand Warlock Alythess (Sunmote)" } } },
	[34427] = { "Blackened Naaru Sliver", 12, 400, 154, 70, 4, 1503, 0, 1, { haste = 54 }, { { "D", 580, 0.167, "Entropius" } } },
	[34428] = { "Steely Naaru Sliver", 12, 400, 154, 70, 4, 1503, 0, 1, { exp = 54 }, { { "D", 580, 0.167, "Entropius" } } },
	[34429] = { "Shifting Naaru Sliver", 12, 400, 154, 70, 4, 1503, 0, 1, { shaste = 54 }, { { "D", 580, 0.167, "Entropius" } } },
	[34430] = { "Glimmering Naaru Sliver", 12, 400, 154, 70, 4, 1503, 0, 1, { sp = 63 }, { { "D", 580, 0.167, "Entropius" } } },
	[34431] = { "Lightbringer Bands", 9, 404, 154, 70, 4, 2, 0, 0, { armor = 841, crit = 30, exp = 16, haste = 17, sta = 15, str = 33 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34432] = { "Lightbringer Bracers", 9, 404, 154, 70, 4, 2, 0, 0, { armor = 841, int = 22, mp5 = 13, scrit = 15, sp = 39, sta = 16 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34433] = { "Lightbringer Wristguards", 9, 404, 154, 70, 4, 2, 0, 0, { armor = 841, block = 15, def = 20, dodge = 22, sp = 25, sta = 49 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34434] = { "Bracers of Absolution", 9, 401, 154, 70, 4, 16, 0, 0, { armor = 113, int = 23, mp5 = 6, shaste = 20, sp = 39, spi = 16, sta = 18 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34435] = { "Cuffs of Absolution", 9, 401, 154, 70, 4, 16, 0, 0, { armor = 113, int = 22, scrit = 15, shaste = 16, sp = 39, spi = 20, sta = 19 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34436] = { "Bracers of the Malefic", 9, 401, 154, 70, 4, 256, 0, 0, { armor = 113, int = 22, scrit = 18, shaste = 21, sp = 39, sta = 18 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Conqueror)" } } },
	[34437] = { "Skyshatter Bands", 9, 403, 154, 70, 4, 64, 0, 0, { armor = 471, int = 23, scrit = 28, shaste = 11, sp = 39, sta = 15 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34438] = { "Skyshatter Bracers", 9, 403, 154, 70, 4, 64, 0, 0, { armor = 471, int = 23, mp5 = 14, shaste = 11, sp = 39, sta = 15 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34439] = { "Skyshatter Wristguards", 9, 403, 154, 70, 4, 64, 0, 0, { armor = 471, crit = 22, exp = 17, hit = 17, int = 17, sta = 16, str = 32 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34441] = { "Onslaught Bracers", 9, 404, 154, 70, 4, 1, 0, 0, { armor = 841, arp = 20, crit = 30, hit = 16, str = 33 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34442] = { "Onslaught Wristguards", 9, 404, 154, 70, 4, 1, 0, 0, { armor = 841, def = 21, dodge = 24, parry = 22, sta = 49 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34443] = { "Gronnstalker's Bracers", 9, 403, 154, 70, 4, 4, 0, 0, { agi = 23, ap = 64, armor = 471, arp = 17, crit = 17, int = 16, sta = 16 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Protector)" } } },
	[34444] = { "Thunderheart Wristguards", 9, 402, 154, 70, 4, 1024, 0, 0, { agi = 28, armor = 281, arp = 13, int = 13, sta = 39, str = 28 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" } } },
	[34445] = { "Thunderheart Bracers", 9, 402, 154, 70, 4, 1024, 0, 0, { armor = 211, int = 22, mp5 = 6, shaste = 12, sp = 39, spi = 25, sta = 16 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" } } },
	[34446] = { "Thunderheart Bands", 9, 402, 154, 70, 4, 1024, 0, 0, { armor = 211, int = 23, mp5 = 9, scrit = 13, shaste = 21, sp = 39, sta = 15 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" } } },
	[34447] = { "Bracers of the Tempest", 9, 401, 154, 70, 4, 128, 0, 0, { armor = 113, int = 17, scrit = 11, shaste = 26, sp = 39, spi = 14, sta = 18 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" } } },
	[34448] = { "Slayer's Bracers", 9, 402, 154, 70, 4, 8, 0, 0, { agi = 27, ap = 64, armor = 211, haste = 17, hit = 18, sta = 16 }, { { "D", 580, 1, "Sathrovarr the Corruptor (Bracers of the Forgotten Vanquisher)" } } },
	[34470] = { "Timbal's Focusing Crystal", 12, 400, 115, 70, 4, 1503, 0, 1, { sp = 44 }, { { "D", 10585, 0.25, "Priestess Delrissa" } } },
	[34471] = { "Vial of the Sunwell", 12, 400, 115, 70, 4, 1503, 0, 1, { mp5 = 19 }, { { "D", 10585, 0.25, "Priestess Delrissa" } } },
	[34472] = { "Shard of Contempt", 12, 400, 115, 70, 4, 1503, 0, 1, { exp = 44 }, { { "D", 10585, 0.25, "Priestess Delrissa" } } },
	[34473] = { "Commendation of Kael'thas", 12, 400, 115, 70, 4, 1503, 0, 1, { sta = 57 }, { { "D", 10585, 0.25, "Priestess Delrissa" } } },
	[34485] = { "Lightbringer Girdle", 6, 404, 154, 70, 4, 2, 0, 0, { armor = 1081, crit = 42, exp = 25, haste = 29, sta = 24, str = 44 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34487] = { "Lightbringer Belt", 6, 404, 154, 70, 4, 2, 0, 0, { armor = 1081, int = 29, mp5 = 15, scrit = 17, shaste = 24, sp = 50, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34488] = { "Lightbringer Waistguard", 6, 404, 154, 70, 4, 2, 0, 0, { armor = 1081, block = 20, def = 28, dodge = 30, sp = 33, sta = 64 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34527] = { "Belt of Absolution", 6, 401, 154, 70, 4, 16, 0, 0, { armor = 145, int = 29, mp5 = 10, shaste = 14, sp = 50, spi = 33, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34528] = { "Cord of Absolution", 6, 401, 154, 70, 4, 16, 0, 0, { armor = 145, int = 33, shaste = 29, shit = 14, sp = 50, spi = 21, sta = 19 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34529] = { "Vengeful Gladiator's Longbow", 15, 202, 146, 70, 4, 13, 0, 0, { crit = 16, rap = 34, speed = 3, sta = 24, wdps = 93.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[34530] = { "Vengeful Gladiator's Rifle", 26, 203, 146, 70, 4, 13, 0, 0, { crit = 16, rap = 34, speed = 3, sta = 24, wdps = 93.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[34540] = { "Vengeful Gladiator's Battle Staff", 17, 210, 146, 70, 4, 1493, 0, 0, { int = 46, scrit = 46, shit = 28, sp = 247, speed = 2, sta = 62, wdps = 72.2 }, { { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 3 }, { "P", "Leeni \"Smiley\" Smalls <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 1850, 4 } } },
	[34541] = { "Belt of the Malefic", 6, 401, 154, 70, 4, 256, 0, 0, { armor = 145, int = 29, scrit = 20, shaste = 29, shit = 20, sp = 50, sta = 25 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Conqueror)" } } },
	[34542] = { "Skyshatter Cord", 6, 403, 154, 70, 4, 64, 0, 0, { armor = 605, int = 30, mp5 = 8, scrit = 29, shaste = 27, sp = 50, sta = 19 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34543] = { "Skyshatter Belt", 6, 403, 154, 70, 4, 64, 0, 0, { armor = 605, int = 30, mp5 = 14, scrit = 20, shaste = 23, sp = 50, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34545] = { "Skyshatter Girdle", 6, 403, 154, 70, 4, 64, 0, 0, { armor = 605, crit = 28, exp = 22, haste = 29, int = 15, sta = 24, str = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34546] = { "Onslaught Belt", 6, 404, 154, 70, 4, 1, 0, 0, { armor = 1081, crit = 40, exp = 26, haste = 26, str = 43 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34547] = { "Onslaught Waistguard", 6, 404, 154, 70, 4, 1, 0, 0, { armor = 1081, bv = 112, def = 24, dodge = 40, exp = 28, sta = 64 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34549] = { "Gronnstalker's Belt", 6, 403, 154, 70, 4, 4, 0, 0, { agi = 29, ap = 86, armor = 605, arp = 20, crit = 19, hit = 24, int = 17, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Protector)" } } },
	[34554] = { "Thunderheart Belt", 6, 402, 154, 70, 4, 1024, 0, 0, { armor = 272, int = 30, mp5 = 14, shaste = 13, sp = 50, spi = 29, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" } } },
	[34555] = { "Thunderheart Cord", 6, 402, 154, 70, 4, 1024, 0, 0, { armor = 272, int = 30, scrit = 29, shaste = 27, shit = 13, sp = 50, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" } } },
	[34556] = { "Thunderheart Waistguard", 6, 402, 154, 70, 4, 1024, 0, 0, { agi = 40, armor = 342, hit = 23, int = 20, sta = 33, str = 38 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" } } },
	[34557] = { "Belt of the Tempest", 6, 401, 154, 70, 4, 128, 0, 0, { armor = 145, int = 29, scrit = 17, shaste = 29, shit = 14, sp = 50, spi = 20, sta = 19 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" } } },
	[34558] = { "Slayer's Belt", 6, 402, 154, 70, 4, 8, 0, 0, { agi = 29, ap = 86, armor = 272, crit = 13, haste = 27, hit = 30, sta = 21 }, { { "D", 580, 1, "Brutallus (Belt of the Forgotten Vanquisher)" } } },
	[34559] = { "Lightbringer Treads", 8, 404, 154, 70, 4, 2, 0, 0, { armor = 1322, int = 30, mp5 = 11, scrit = 30, shaste = 17, sp = 50, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34560] = { "Lightbringer Stompers", 8, 404, 154, 70, 4, 2, 0, 0, { armor = 1322, bv = 63, def = 23, dodge = 30, sp = 22, sta = 58 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34561] = { "Lightbringer Boots", 8, 404, 154, 70, 4, 2, 0, 0, { armor = 1322, crit = 40, exp = 19, haste = 27, sta = 22, str = 42 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34562] = { "Boots of Absolution", 8, 401, 154, 70, 4, 16, 0, 0, { armor = 177, int = 30, mp5 = 10, shaste = 19, sp = 50, spi = 29, sta = 27 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34563] = { "Treads of Absolution", 8, 401, 154, 70, 4, 16, 0, 0, { armor = 177, int = 30, scrit = 16, shaste = 30, sp = 50, spi = 22, sta = 24 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34564] = { "Boots of the Malefic", 8, 401, 154, 70, 4, 256, 0, 0, { armor = 177, int = 26, scrit = 16, shaste = 29, shit = 28, sp = 50, sta = 24 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Conqueror)" } } },
	[34565] = { "Skyshatter Boots", 8, 403, 154, 70, 4, 64, 0, 0, { armor = 740, int = 30, mp5 = 15, scrit = 16, shaste = 24, sp = 50, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34566] = { "Skyshatter Treads", 8, 403, 154, 70, 4, 64, 0, 0, { armor = 740, int = 30, mp5 = 9, scrit = 23, shaste = 30, sp = 50, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34567] = { "Skyshatter Greaves", 8, 403, 154, 70, 4, 64, 0, 0, { armor = 740, crit = 30, exp = 29, haste = 20, int = 20, sta = 22, str = 43 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34568] = { "Onslaught Boots", 8, 404, 154, 70, 4, 1, 0, 0, { armor = 1322, def = 25, dodge = 30, exp = 26, parry = 25, sta = 64 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34569] = { "Onslaught Treads", 8, 404, 154, 70, 4, 1, 0, 0, { armor = 1322, crit = 36, haste = 30, hit = 25, str = 44 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34570] = { "Gronnstalker's Boots", 8, 403, 154, 70, 4, 4, 0, 0, { agi = 30, ap = 86, armor = 740, arp = 20, crit = 21, hit = 14, int = 21, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Protector)" } } },
	[34571] = { "Thunderheart Boots", 8, 402, 154, 70, 4, 1024, 0, 0, { armor = 332, int = 32, mp5 = 13, shaste = 19, sp = 50, spi = 24, sta = 22 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" } } },
	[34572] = { "Thunderheart Footwraps", 8, 402, 154, 70, 4, 1024, 0, 0, { armor = 332, int = 30, mp5 = 14, scrit = 28, shaste = 13, sp = 50, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" } } },
	[34573] = { "Thunderheart Treads", 8, 402, 154, 70, 4, 1024, 0, 0, { agi = 35, armor = 542, exp = 20, int = 18, sta = 54, str = 35 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" } } },
	[34574] = { "Boots of the Tempest", 8, 401, 154, 70, 4, 128, 0, 0, { armor = 177, int = 29, scrit = 20, shaste = 25, shit = 15, sp = 50, spi = 20, sta = 21 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" } } },
	[34575] = { "Slayer's Boots", 8, 402, 154, 70, 4, 8, 0, 0, { agi = 30, ap = 86, armor = 332, crit = 16, exp = 24, hit = 28, sta = 24 }, { { "D", 580, 1, "Felmyst (Boots of the Forgotten Vanquisher)" } } },
	[34601] = { "Shoulderplates of Everlasting Pain", 3, 404, 115, 70, 4, 3, 0, 0, { armor = 1087, haste = 21, sta = 33, str = 30 }, { { "D", 10585, 0.25, "Selin Fireheart" } } },
	[34602] = { "Eversong Cuffs", 9, 402, 115, 70, 4, 1103, 0, 0, { armor = 159, int = 20, sp = 27, spi = 15, sta = 12 }, { { "D", 10585, 0.25, "Selin Fireheart" } } },
	[34603] = { "Distracting Blades", 25, 216, 115, 70, 4, 13, 0, 0, { agi = 14, ap = 26, haste = 10, speed = 2, wdps = 78.8 }, { { "D", 10585, 0.25, "Selin Fireheart" } } },
	[34604] = { "Jaded Crystal Dagger", 21, 215, 115, 70, 4, 1501, 0, 1, { int = 19, shaste = 18, sp = 185, speed = 1.8, sta = 22, wdps = 41.2 }, { { "D", 10585, 0.25, "Selin Fireheart" } } },
	[34605] = { "Breastplate of Fierce Survival", 5, 404, 115, 70, 4, 3, 0, 0, { armor = 1450, int = 32, scrit = 22, sp = 47, sta = 22 }, { { "D", 10585, 0.25, "Vexallus" } } },
	[34606] = { "Edge of Oppression", 13, 215, 115, 70, 4, 1501, 0, 0, { ap = 36, haste = 17, speed = 1.3, sta = 25, wdps = 87.3 }, { { "D", 10585, 0.25, "Vexallus" } } },
	[34607] = { "Fel-tinged Mantle", 3, 401, 115, 70, 4, 1503, 0, 0, { armor = 146, int = 20, scrit = 21, sp = 35, sta = 18 }, { { "D", 10585, 0.25, "Vexallus" } } },
	[34608] = { "Rod of the Blazing Light", 17, 210, 115, 70, 4, 1493, 0, 0, { int = 32, sp = 185, speed = 3.2, spi = 41, sta = 36, wdps = 67.6 }, { { "D", 10585, 0.25, "Vexallus" } } },
	[34609] = { "Quickening Blade of the Prince", 13, 207, 125, 70, 4, 399, 0, 0, { ap = 38, arp = 18, speed = 1.5, sta = 27, wdps = 92 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34610] = { "Scarlet Sin'dorei Robes", 20, 401, 125, 70, 4, 1503, 0, 0, { armor = 210, int = 22, scrit = 36, sp = 51, sta = 31 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34611] = { "Cudgel of Consecration", 21, 204, 125, 70, 4, 1115, 0, 0, { int = 20, shit = 18, sp = 203, speed = 1.9, sta = 15, wdps = 41.3 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34612] = { "Greaves of the Penitent Knight", 8, 404, 125, 70, 4, 3, 0, 0, { armor = 1080, int = 25, mp5 = 11, sp = 29, sta = 21 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34613] = { "Shoulderpads of the Silvermoon Retainer", 3, 402, 125, 70, 4, 1103, 0, 0, { agi = 35, ap = 62, armor = 296, hit = 23, sta = 32 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34614] = { "Tunic of the Ranger Lord", 5, 403, 125, 70, 4, 71, 0, 0, { agi = 45, ap = 88, armor = 879, crit = 23, int = 23, sta = 34 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34615] = { "Netherforce Chestplate", 5, 404, 125, 70, 4, 3, 0, 0, { armor = 1571, crit = 30, hit = 18, sta = 42, str = 44 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34616] = { "Breeching Comet", 13, 200, 125, 70, 4, 71, 0, 0, { agi = 18, ap = 40, speed = 2.6, sta = 15, wdps = 92.1 }, { { "D", 10585, 0.25, "Kael'thas Sunstrider" } } },
	[34625] = { "Kharmaa's Ring of Fate", 11, 400, 110, 70, 4, 1503, 0, 0, { int = 14, shaste = 14, sp = 26, sta = 19 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34665] = { "Bombardier's Blade", 13, 215, 115, 70, 3, 1501, 0, 0, { agi = 14, ap = 26, hit = 11, speed = 1.8, sta = 12, wdps = 71.7 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 459015, 1077, 6, 12 } } },
	[34666] = { "The Sunbreaker", 13, 207, 115, 70, 3, 399, 0, 0, { agi = 14, ap = 26, hit = 11, speed = 2.7, sta = 12, wdps = 71.9 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 460643, 1077, 6, 12 } } },
	[34667] = { "Archmage's Guile", 21, 207, 115, 70, 3, 399, 0, 0, { int = 11, scrit = 20, sp = 130, speed = 2.3, sta = 12, wdps = 41.4 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 418194, 1077, 6, 12 } } },
	[34670] = { "Seeker's Gavel", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 8, shit = 11, sp = 130, speed = 2.3, sta = 30, wdps = 41.4 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 434690, 1077, 6, 12 } } },
	[34671] = { "K'iru's Presage", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 13, mp5 = 8, sp = 122, speed = 2.3, spi = 8, sta = 16, wdps = 41.4 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 436317, 1077, 6, 12 } } },
	[34672] = { "Inuuro's Blade", 13, 207, 115, 0, 3, 399, 0, 0, { def = 13, exp = 11, hit = 8, speed = 1.4, sta = 21, wdps = 71.8 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 437945, 1077, 6, 12 } } },
	[34674] = { "Truestrike Crossbow", 26, 218, 115, 70, 3, 13, 0, 0, { agi = 10, ap = 20, int = 6, speed = 2.6, sta = 12, wdps = 66.3 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 330867, 1077, 6, 12 } } },
	[34675] = { "Sunward Crest", 14, 406, 115, 70, 4, 67, 0, 0, { armor = 4872, block = 18, bv = 122, shit = 13, sp = 26, sta = 31 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 377842, 1077, 7, 12 } } },
	[34676] = { "Dawnforged Defender", 14, 406, 115, 70, 4, 67, 0, 0, { armor = 4872, bv = 188, dodge = 18, hit = 13, sta = 31 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 379231, 1077, 7, 12 } } },
	[34677] = { "Shattered Sun Pendant of Restoration", 2, 400, 115, 70, 4, 1503, 0, 0, { mp5 = 9, sp = 37, sta = 19 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 232752, 1077, 7, 12 } } },
	[34678] = { "Shattered Sun Pendant of Acumen", 2, 400, 115, 70, 4, 1503, 0, 0, { int = 18, sp = 37, sta = 19 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 232752, 1077, 7, 12 } } },
	[34679] = { "Shattered Sun Pendant of Might", 2, 400, 115, 70, 4, 1503, 0, 0, { agi = 18, ap = 64, sta = 19 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 232752, 1077, 7, 12 } } },
	[34680] = { "Shattered Sun Pendant of Resolve", 2, 400, 115, 70, 4, 1503, 0, 0, { exp = 18, hit = 13, sta = 48 }, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 232752, 1077, 7, 12 } } },
	[34697] = { "Bindings of Raging Fire", 9, 401, 115, 70, 3, 1503, 0, 0, { armor = 68, int = 10, shaste = 18, sp = 22, sta = 9 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34698] = { "Bracers of the Forest Stalker", 9, 403, 115, 70, 3, 71, 0, 0, { agi = 16, ap = 32, armor = 285, arp = 10, int = 10, sta = 10 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34699] = { "Sun-forged Cleaver", 13, 200, 115, 70, 3, 71, 0, 0, { ap = 28, crit = 13, haste = 15, speed = 2.6, wdps = 71.7 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34700] = { "Gauntlets of Divine Blessings", 10, 404, 115, 70, 3, 3, 0, 0, { armor = 728, int = 17, shaste = 16, sp = 29, sta = 15 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34701] = { "Leggings of the Betrayed", 7, 402, 115, 70, 3, 1103, 0, 0, { agi = 26, ap = 66, armor = 256, haste = 18, sta = 25 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34702] = { "Cloak of Swift Mending", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 74, int = 12, mp5 = 6, shaste = 18, sp = 22 }, { { "D", 585, 0.167, "Selin Fireheart" } } },
	[34703] = { "Latro's Dancing Blade", 13, 207, 115, 70, 3, 399, 0, 1, { ap = 28, arp = 14, speed = 2.6, sta = 21, wdps = 71.7 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34704] = { "Band of Arcane Alacrity", 11, 400, 115, 70, 3, 1503, 0, 0, { int = 12, shaste = 18, sp = 22, sta = 18 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34705] = { "Bracers of Divine Infusion", 9, 401, 115, 70, 3, 1503, 0, 0, { armor = 68, int = 12, mp5 = 6, sp = 22, sta = 15 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34706] = { "Band of Determination", 11, 400, 115, 70, 3, 1503, 0, 0, { armor = 252, exp = 17, sta = 35 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34707] = { "Boots of Resuscitation", 8, 402, 115, 70, 3, 1103, 0, 0, { armor = 201, int = 15, mp5 = 9, sp = 29, sta = 15 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34708] = { "Cloak of the Coming Night", 16, 401, 115, 70, 3, 1503, 0, 0, { ap = 38, armor = 78, haste = 18, hit = 12, sta = 18 }, { { "D", 585, 0.167, "Vexallus" } } },
	[34783] = { "Nightstrike", 25, 216, 115, 70, 3, 13, 0, 0, { exp = 10, hit = 10, speed = 2.2, sta = 16, wdps = 64.5 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34788] = { "Duskhallow Mantle", 3, 401, 115, 70, 3, 1503, 0, 0, { armor = 117, int = 10, scrit = 24, sp = 29, sta = 12 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34789] = { "Bracers of Slaughter", 9, 404, 115, 70, 3, 3, 0, 0, { armor = 509, crit = 18, sta = 15, str = 19 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34790] = { "Battle-mace of the High Priestess", 21, 204, 115, 70, 3, 1115, 0, 0, { int = 13, shaste = 15, sp = 122, speed = 2.3, sta = 9, wdps = 41.4 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34791] = { "Gauntlets of the Tranquil Waves", 10, 403, 115, 70, 3, 71, 0, 0, { armor = 407, int = 10, shaste = 24, sp = 29, sta = 12 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34792] = { "Cloak of the Betrayed", 16, 401, 115, 70, 3, 1503, 0, 0, { armor = 78, int = 12, shit = 13, sp = 23, sta = 12 }, { { "D", 585, 0.167, "Priestess Delrissa" } } },
	[34793] = { "Cord of Reconstruction", 6, 401, 115, 70, 3, 1503, 0, 0, { armor = 88, int = 16, sp = 29, spi = 18, sta = 12 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34794] = { "Axe of Shattered Dreams", 17, 201, 115, 70, 3, 71, 0, 0, { ap = 70, arp = 32, speed = 3.8, sta = 48, wdps = 93.3 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34795] = { "Helm of Sanctification", 1, 404, 115, 70, 3, 3, 0, 0, { armor = 946, int = 16, mp5 = 13, sp = 39, sta = 18 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34796] = { "Robes of Summer Flame", 20, 402, 115, 70, 3, 1103, 0, 0, { armor = 292, int = 18, sp = 39, spi = 26, sta = 15 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34797] = { "Sun-infused Focus Staff", 17, 210, 115, 70, 3, 1493, 0, 0, { int = 27, shit = 23, sp = 121, speed = 2.4, sta = 37, wdps = 63 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34798] = { "Band of Celerity", 11, 400, 115, 70, 3, 1503, 0, 0, { ap = 40, haste = 18, sta = 25 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34799] = { "Hauberk of the War Bringer", 5, 403, 110, 70, 4, 71, 0, 0, { agi = 24, ap = 76, armor = 778, haste = 20, int = 17, sta = 25 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34807] = { "Sunstrider Warboots", 8, 404, 110, 70, 4, 3, 0, 0, { armor = 955, arp = 20, sta = 30, str = 29 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34808] = { "Gloves of Arcane Acuity", 10, 401, 110, 70, 4, 1503, 0, 0, { armor = 116, int = 20, shit = 18, sp = 34, sta = 16 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34809] = { "Sunrage Treads", 8, 402, 110, 70, 4, 1103, 0, 0, { agi = 28, ap = 58, armor = 240, arp = 18, sta = 28 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34810] = { "Cloak of Blade Turning", 16, 401, 110, 70, 4, 1503, 0, 0, { armor = 387, sta = 31 }, { { "D", 585, 0.167, "Kael'thas Sunstrider" } } },
	[34847] = { "Annihilator Holo-Gogs", 1, 401, 159, 70, 4, 1503, 0, 0, { armor = 216, int = 37, scrit = 42, sp = 81, sta = 41 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[34887] = { "Angelista's Revenge", 11, 400, 141, 70, 4, 1503, 0, 1, { agi = 29, ap = 58, arp = 18, sta = 28 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 60 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 60 } } },
	[34888] = { "Ring of the Stalwart Protector", 11, 400, 141, 70, 4, 1503, 0, 1, { armor = 392, dodge = 28, sta = 45 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 60 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 60 } } },
	[34889] = { "Fused Nethergon Band", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 19, shit = 28, sp = 35, sta = 27 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 60 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 60 } } },
	[34890] = { "Anveena's Touch", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 19, mp5 = 14, sp = 35, sta = 27 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 60 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 60 } } },
	[34891] = { "The Blade of Harbingers", 17, 201, 146, 70, 4, 71, 0, 0, { ap = 108, crit = 55, haste = 53, speed = 3.5, wdps = 134 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 150 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 150 } } },
	[34892] = { "Crossbow of Relentless Strikes", 26, 218, 146, 70, 4, 13, 0, 0, { ap = 32, crit = 18, hit = 14, speed = 2.8, wdps = 93 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 150 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 150 } } },
	[34893] = { "Vanir's Right Fist of Brutality", 21, 213, 146, 70, 4, 1101, 0, 0, { agi = 23, ap = 44, haste = 21, speed = 2.5, wdps = 103 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 105 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 105 } } },
	[34894] = { "Blade of Serration", 13, 215, 146, 70, 4, 1501, 0, 0, { ap = 44, crit = 24, speed = 1.8, sta = 30, wdps = 103.1 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 105 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 105 } } },
	[34895] = { "Scryer's Blade of Focus", 21, 215, 146, 70, 4, 1501, 0, 1, { int = 28, sp = 247, speed = 1.8, sta = 42, wdps = 41.3 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 150 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 150 } } },
	[34896] = { "Gavel of Naaru Blessings", 21, 204, 146, 70, 4, 1115, 0, 0, { int = 28, sp = 247, speed = 1.6, sta = 42, wdps = 41.3 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 150 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 150 } } },
	[34898] = { "Staff of the Forest Lord", 17, 210, 146, 70, 4, 1493, 0, 0, { agi = 52, fap = 1110, speed = 3, sta = 78, str = 50, wdps = 72.2 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 150 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 150 } } },
	[34900] = { "Shroud of Nature's Harmony", 5, 402, 141, 70, 4, 1103, 0, 0, { armor = 444, int = 40, sp = 62, spi = 46, sta = 34 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34901] = { "Grovewalker's Leggings", 7, 402, 141, 70, 4, 1103, 0, 0, { armor = 388, int = 42, sp = 61, spi = 44, sta = 36 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34902] = { "Oakleaf-Spun Handguards", 10, 402, 141, 70, 4, 1103, 0, 0, { armor = 277, int = 30, sp = 44, spi = 30, sta = 28 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34903] = { "Embrace of Starlight", 5, 402, 141, 70, 4, 1103, 0, 0, { armor = 444, int = 38, scrit = 36, sp = 60, spi = 26, sta = 34 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34904] = { "Barbed Gloves of the Sage", 10, 402, 141, 70, 4, 1103, 0, 0, { armor = 277, int = 30, shit = 15, sp = 44, spi = 25, sta = 28 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34905] = { "Crystalwind Leggings", 7, 402, 141, 70, 4, 1103, 0, 0, { armor = 388, int = 40, scrit = 28, sp = 61, spi = 32, sta = 36 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34906] = { "Embrace of Everlasting Prowess", 5, 402, 141, 70, 4, 1103, 0, 0, { agi = 49, armor = 696, haste = 20, int = 23, sta = 52, str = 40 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34910] = { "Tameless Breeches", 7, 402, 141, 70, 4, 1103, 0, 0, { agi = 45, armor = 654, haste = 17, int = 20, sta = 52, str = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34911] = { "Handwraps of the Aggressor", 10, 402, 141, 70, 4, 1103, 0, 0, { agi = 35, armor = 473, haste = 13, int = 19, sta = 36, str = 30 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34912] = { "Scaled Drakeskin Chestguard", 5, 403, 141, 70, 4, 71, 0, 0, { agi = 47, ap = 102, armor = 988, haste = 25, int = 26, sta = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34914] = { "Leggings of the Pursuit", 7, 403, 141, 70, 4, 71, 0, 0, { agi = 44, ap = 104, armor = 864, hit = 15, int = 30, sta = 36 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34916] = { "Gauntlets of Rapidity", 10, 403, 141, 70, 4, 71, 0, 0, { agi = 34, ap = 78, armor = 617, crit = 16, int = 19, sta = 30 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34917] = { "Shroud of the Lore`nial", 20, 401, 141, 70, 4, 1503, 0, 0, { armor = 236, int = 35, shit = 29, sp = 61, spi = 33, sta = 34 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34918] = { "Legwraps of Sweltering Flame", 7, 401, 141, 70, 4, 1503, 0, 0, { armor = 207, int = 36, shit = 25, sp = 62, spi = 30, sta = 37 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34919] = { "Boots of Incantations", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 26, shit = 17, sp = 47, spi = 23, sta = 37 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34921] = { "Ecclesiastical Cuirass", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, int = 44, scrit = 43, sp = 51, sta = 52 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34922] = { "Greaves of Pacification", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, int = 43, mp5 = 18, sp = 51, sta = 52 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34923] = { "Waistguard of Reparation", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, int = 34, scrit = 28, sp = 39, sta = 36 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34924] = { "Gown of Spiritual Wonder", 20, 401, 141, 70, 4, 1503, 0, 0, { armor = 236, int = 35, sp = 62, spi = 50, sta = 36 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34925] = { "Adorned Supernal Legwraps", 7, 401, 141, 70, 4, 1503, 0, 0, { armor = 207, int = 40, sp = 61, spi = 42, sta = 27 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34926] = { "Slippers of Dutiful Mending", 8, 401, 141, 70, 4, 1503, 0, 0, { armor = 162, int = 25, sp = 46, spi = 34, sta = 28 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34927] = { "Tunic of the Dark Hour", 5, 402, 141, 70, 4, 1103, 0, 0, { agi = 44, ap = 102, armor = 444, hit = 34, sta = 51 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34928] = { "Trousers of the Scryers' Retainer", 7, 402, 141, 70, 4, 1103, 0, 0, { agi = 43, ap = 104, armor = 388, hit = 30, sta = 45 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34929] = { "Belt of the Silent Path", 6, 402, 141, 70, 4, 1103, 0, 0, { agi = 34, ap = 78, armor = 249, hit = 23, sta = 33 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34930] = { "Wave of Life Chestguard", 5, 403, 141, 70, 4, 71, 0, 0, { armor = 988, int = 51, mp5 = 18, sp = 62, sta = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34931] = { "Runed Scales of Antiquity", 7, 403, 141, 70, 4, 71, 0, 0, { armor = 864, int = 38, mp5 = 18, sp = 61, sta = 45 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34932] = { "Clutch of the Soothing Breeze", 6, 403, 141, 70, 4, 71, 0, 0, { armor = 556, int = 34, mp5 = 13, sp = 46, sta = 31 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34933] = { "Hauberk of Whirling Fury", 5, 403, 141, 70, 4, 71, 0, 0, { armor = 988, int = 34, shaste = 51, sp = 61, sta = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34934] = { "Rushing Storm Kilt", 7, 403, 141, 70, 4, 71, 0, 0, { armor = 864, int = 38, shaste = 38, sp = 61, sta = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34935] = { "Aftershock Waistguard", 6, 403, 141, 70, 4, 71, 0, 0, { armor = 556, int = 27, shaste = 34, sp = 46, sta = 27 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34936] = { "Tormented Demonsoul Robes", 20, 401, 141, 70, 4, 1503, 0, 0, { armor = 236, int = 38, scrit = 50, sp = 62, sta = 39 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34937] = { "Corrupted Soulcloth Pantaloons", 7, 401, 141, 70, 4, 1503, 0, 0, { armor = 207, int = 33, scrit = 43, sp = 61, sta = 37 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34938] = { "Enslaved Doomguard Soulgrips", 10, 401, 141, 70, 4, 1503, 0, 0, { armor = 148, int = 27, scrit = 30, sp = 46, sta = 33 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34939] = { "Chestplate of Stoicism", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, bv = 78, def = 51, dodge = 34, sta = 78 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34940] = { "Sunguard Legplates", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, def = 43, dodge = 35, exp = 23, sta = 78 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34941] = { "Girdle of the Fearless", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, def = 34, exp = 22, hit = 23, sta = 58 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34942] = { "Breastplate of Ire", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, haste = 51, sta = 64, str = 52 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34943] = { "Legplates of Unending Fury", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, haste = 43, hit = 25, sta = 48, str = 52 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34944] = { "Girdle of Seething Rage", 6, 404, 141, 70, 4, 3, 0, 0, { armor = 993, haste = 30, sta = 55, str = 40 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34945] = { "Shattrath Protectorate's Breastplate", 5, 404, 141, 70, 4, 3, 0, 0, { armor = 1765, def = 26, shit = 34, sp = 60, sta = 78 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34946] = { "Inscribed Legplates of the Aldor", 7, 404, 141, 70, 4, 3, 0, 0, { armor = 1544, def = 25, dodge = 43, sp = 37, sta = 78 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 100 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 100 } } },
	[34947] = { "Blue's Greaves of the Righteous Guardian", 8, 404, 141, 70, 4, 3, 0, 0, { armor = 1213, block = 34, shit = 23, sp = 26, sta = 58 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 75 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 75 } } },
	[34949] = { "Swift Blade of Uncertainty", 22, 215, 146, 70, 4, 1501, 0, 0, { ap = 44, hit = 24, speed = 1.5, sta = 30, wdps = 103 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 45 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 45 } } },
	[34950] = { "Vanir's Left Fist of Savagery", 22, 213, 146, 70, 4, 1101, 0, 0, { ap = 44, haste = 23, hit = 21, speed = 1.5, wdps = 103 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 45 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 45 } } },
	[34951] = { "Vanir's Left Fist of Brutality", 22, 213, 146, 70, 4, 1101, 0, 0, { ap = 44, haste = 23, hit = 21, speed = 2.5, wdps = 103 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 45 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 45 } } },
	[34952] = { "The Mutilator", 22, 215, 146, 70, 4, 1501, 0, 0, { ap = 44, hit = 24, speed = 1.8, sta = 30, wdps = 103.1 }, { { "V", "Anwehu <Weapons & Armorsmith>", 0, 0, 0, 12, 45 }, { "V", "Smith Hauthaa <Weapons & Armorsmith>", 0, 0, 0, 12, 45 } } },
	[34985] = { "Brutal Gladiator's Baton of Light", 26, 219, 154, 70, 4, 400, 0, 0, { int = 15, sp = 20, speed = 1.9, sta = 20, wdps = 198.2 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1000, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 1750, 4 } } },
	[34986] = { "Brutal Gladiator's Barrier", 14, 406, 159, 70, 4, 67, 0, 0, { armor = 6662, bv = 185, int = 25, sp = 40, sta = 37 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 2050, 4 } } },
	[34987] = { "Brutal Gladiator's Battle Staff", 17, 210, 154, 70, 4, 1493, 0, 0, { int = 50, scrit = 50, shit = 32, sp = 266, speed = 2, sta = 66, wdps = 71.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[34988] = { "Brutal Gladiator's Bonecracker", 22, 204, 154, 70, 4, 1115, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.5, sta = 31, wdps = 108 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[34989] = { "Brutal Gladiator's Bonegrinder", 17, 205, 154, 70, 4, 1091, 0, 0, { arp = 14, crit = 50, hit = 19, speed = 3.6, sta = 66, str = 50, wdps = 140.3 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[34990] = { "Brutal Gladiator's Chain Armor", 5, 403, 159, 70, 4, 4, 0, 0, { agi = 32, ap = 46, armor = 1110, arp = 12, crit = 29, hit = 16, int = 25, sta = 70 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[34991] = { "Brutal Gladiator's Chain Gauntlets", 10, 403, 159, 70, 4, 4, 0, 0, { agi = 37, ap = 48, armor = 694, crit = 23, int = 19, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[34992] = { "Brutal Gladiator's Chain Helm", 1, 403, 159, 70, 4, 4, 0, 0, { agi = 37, ap = 66, armor = 902, arp = 12, crit = 30, hit = 17, int = 27, sta = 67 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[34993] = { "Brutal Gladiator's Chain Leggings", 7, 403, 159, 70, 4, 4, 0, 0, { agi = 38, ap = 68, armor = 971, arp = 12, crit = 29, hit = 17, int = 23, sta = 70 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[34994] = { "Brutal Gladiator's Chain Spaulders", 3, 403, 159, 70, 4, 4, 0, 0, { agi = 39, ap = 38, armor = 832, crit = 20, int = 16, sta = 53 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[34995] = { "Brutal Gladiator's Chopper", 22, 200, 154, 70, 4, 71, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[34996] = { "Brutal Gladiator's Cleaver", 13, 200, 154, 70, 4, 71, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 2625, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 2050, 4 } } },
	[34997] = { "Brutal Gladiator's Decapitator", 17, 201, 154, 70, 4, 71, 0, 0, { ap = 100, arp = 14, crit = 50, hit = 19, speed = 3.6, sta = 66, wdps = 140.3 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[34998] = { "Brutal Gladiator's Dragonhide Gloves", 10, 402, 159, 70, 4, 1024, 0, 0, { agi = 36, armor = 368, hit = 13, int = 25, sta = 48, str = 35 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[34999] = { "Brutal Gladiator's Dragonhide Helm", 1, 402, 159, 70, 4, 1024, 0, 0, { agi = 35, armor = 461, arp = 12, crit = 31, hit = 17, int = 28, sta = 64, str = 36 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35000] = { "Brutal Gladiator's Dragonhide Legguards", 7, 402, 159, 70, 4, 1024, 0, 0, { agi = 41, armor = 478, arp = 12, crit = 18, hit = 17, int = 34, sta = 61, str = 40 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35001] = { "Brutal Gladiator's Dragonhide Spaulders", 3, 402, 159, 70, 4, 1024, 0, 0, { agi = 34, armor = 430, crit = 21, int = 20, sta = 47, str = 34 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35002] = { "Brutal Gladiator's Dragonhide Tunic", 5, 402, 159, 70, 4, 1024, 0, 0, { agi = 36, armor = 569, arp = 12, crit = 23, hit = 16, int = 26, sta = 61, str = 34 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35003] = { "Brutal Gladiator's Dreadweave Gloves", 10, 401, 159, 70, 4, 256, 0, 0, { armor = 306, int = 33, sp = 47, sta = 58 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35004] = { "Brutal Gladiator's Dreadweave Hood", 1, 401, 159, 70, 4, 256, 0, 0, { armor = 426, int = 32, sp = 50, sta = 82 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35005] = { "Brutal Gladiator's Dreadweave Leggings", 7, 401, 159, 70, 4, 256, 0, 0, { armor = 442, int = 39, sp = 67, sta = 85 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35006] = { "Brutal Gladiator's Dreadweave Mantle", 3, 401, 159, 70, 4, 256, 0, 0, { armor = 339, int = 18, shit = 20, sp = 44, sta = 55 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35007] = { "Brutal Gladiator's Dreadweave Robe", 20, 401, 159, 70, 4, 256, 0, 0, { armor = 476, int = 28, sp = 57, sta = 84 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35008] = { "Brutal Gladiator's Endgame", 23, 400, 159, 70, 4, 1503, 0, 0, { int = 25, sp = 40, sta = 37 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35009] = { "Brutal Gladiator's Felweave Amice", 3, 401, 159, 70, 4, 256, 0, 0, { armor = 339, int = 18, scrit = 21, sp = 44, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35010] = { "Brutal Gladiator's Felweave Cowl", 1, 401, 159, 70, 4, 256, 0, 0, { armor = 426, int = 21, scrit = 28, sp = 54, sta = 74 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35011] = { "Brutal Gladiator's Felweave Handguards", 10, 401, 159, 70, 4, 256, 0, 0, { armor = 306, int = 23, scrit = 26, sp = 44, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35012] = { "Brutal Gladiator's Felweave Raiment", 20, 401, 159, 70, 4, 256, 0, 0, { armor = 476, int = 21, scrit = 39, sp = 46, sta = 68 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35013] = { "Brutal Gladiator's Felweave Trousers", 7, 401, 159, 70, 4, 256, 0, 0, { armor = 442, int = 30, scrit = 39, sp = 60, sta = 74 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35014] = { "Brutal Gladiator's Gavel", 21, 204, 154, 70, 4, 1115, 0, 0, { int = 21, shit = 19, sp = 266, speed = 1.6, sta = 33, wdps = 39 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3150, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 2050, 4 } } },
	[35015] = { "Brutal Gladiator's Greatsword", 17, 208, 154, 70, 4, 7, 0, 0, { arp = 14, crit = 50, hit = 19, speed = 3.6, sta = 66, str = 50, wdps = 140.3 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35016] = { "Brutal Gladiator's Grimoire", 23, 400, 159, 70, 4, 1503, 0, 0, { sp = 33, spen = 40, sta = 40 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35017] = { "Brutal Gladiator's Hacker", 22, 200, 154, 70, 4, 71, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.5, sta = 31, wdps = 108 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35018] = { "Brutal Gladiator's Heavy Crossbow", 26, 218, 154, 70, 4, 13, 0, 0, { crit = 17, rap = 38, speed = 3, sta = 27, wdps = 97.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35022] = { "Brutal Gladiator's Kodohide Gloves", 10, 402, 159, 70, 4, 1024, 0, 0, { armor = 354, int = 39, mp5 = 13, sp = 47, sta = 49 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35023] = { "Brutal Gladiator's Kodohide Helm", 1, 402, 159, 70, 4, 1024, 0, 0, { armor = 447, int = 45, mp5 = 14, sp = 55, sta = 65 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35024] = { "Brutal Gladiator's Kodohide Legguards", 7, 402, 159, 70, 4, 1024, 0, 0, { armor = 478, int = 50, mp5 = 20, sp = 61, sta = 65 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35025] = { "Brutal Gladiator's Kodohide Spaulders", 3, 402, 159, 70, 4, 1024, 0, 0, { armor = 430, int = 29, mp5 = 9, sp = 35, sta = 49 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35026] = { "Brutal Gladiator's Kodohide Tunic", 5, 402, 159, 70, 4, 1024, 0, 0, { armor = 541, int = 40, mp5 = 14, sp = 54, sta = 69 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35027] = { "Brutal Gladiator's Lamellar Chestpiece", 5, 404, 159, 70, 4, 2, 0, 0, { armor = 1983, int = 36, scrit = 44, sp = 37, sta = 73 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35028] = { "Brutal Gladiator's Lamellar Gauntlets", 10, 404, 159, 70, 4, 2, 0, 0, { armor = 1239, int = 34, scrit = 34, sp = 40, sta = 50 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35029] = { "Brutal Gladiator's Lamellar Helm", 1, 404, 159, 70, 4, 2, 0, 0, { armor = 1611, int = 34, scrit = 34, sp = 50, sta = 77 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35030] = { "Brutal Gladiator's Lamellar Legguards", 7, 404, 159, 70, 4, 2, 0, 0, { armor = 1735, int = 35, scrit = 45, sp = 54, sta = 77 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35031] = { "Brutal Gladiator's Lamellar Shoulders", 3, 404, 159, 70, 4, 2, 0, 0, { armor = 1487, int = 28, scrit = 32, sp = 33, sta = 50 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35032] = { "Brutal Gladiator's Leather Gloves", 10, 402, 159, 70, 4, 8, 0, 0, { agi = 37, ap = 48, armor = 368, crit = 24, sta = 55 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35033] = { "Brutal Gladiator's Leather Helm", 1, 402, 159, 70, 4, 8, 0, 0, { agi = 36, ap = 62, armor = 475, arp = 12, crit = 26, hit = 17, sta = 72 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35034] = { "Brutal Gladiator's Leather Legguards", 7, 402, 159, 70, 4, 8, 0, 0, { agi = 40, ap = 60, armor = 506, arp = 12, crit = 30, hit = 17, sta = 74 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35035] = { "Brutal Gladiator's Leather Spaulders", 3, 402, 159, 70, 4, 8, 0, 0, { agi = 39, ap = 38, armor = 430, crit = 31, sta = 55 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35036] = { "Brutal Gladiator's Leather Tunic", 5, 402, 159, 70, 4, 8, 0, 0, { agi = 36, ap = 58, armor = 569, arp = 12, crit = 22, hit = 17, sta = 71 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35037] = { "Brutal Gladiator's Left Render", 22, 213, 154, 70, 4, 1101, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35038] = { "Brutal Gladiator's Left Ripper", 22, 213, 154, 70, 4, 1101, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.5, sta = 31, wdps = 108 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35042] = { "Brutal Gladiator's Linked Armor", 20, 403, 159, 70, 4, 64, 0, 0, { armor = 1110, arp = 12, crit = 35, hit = 17, mp5 = 15, sta = 71, str = 32 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35043] = { "Brutal Gladiator's Linked Gauntlets", 10, 403, 159, 70, 4, 64, 0, 0, { armor = 694, crit = 37, sta = 58, str = 38 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35044] = { "Brutal Gladiator's Linked Helm", 1, 403, 159, 70, 4, 64, 0, 0, { armor = 902, arp = 12, crit = 39, hit = 18, sta = 74, str = 40 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35045] = { "Brutal Gladiator's Linked Leggings", 7, 403, 159, 70, 4, 64, 0, 0, { armor = 971, arp = 12, crit = 41, hit = 17, int = 38, sta = 74, str = 43 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35046] = { "Brutal Gladiator's Linked Spaulders", 3, 403, 159, 70, 4, 64, 0, 0, { armor = 832, crit = 31, mp5 = 10, sta = 58, str = 30 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35047] = { "Brutal Gladiator's Longbow", 15, 202, 154, 70, 4, 13, 0, 0, { crit = 17, rap = 38, speed = 3, sta = 27, wdps = 97.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35048] = { "Brutal Gladiator's Mail Armor", 20, 403, 159, 70, 4, 64, 0, 0, { armor = 1110, int = 33, mp5 = 14, scrit = 34, sp = 49, sta = 61 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35049] = { "Brutal Gladiator's Mail Gauntlets", 10, 403, 159, 70, 4, 64, 0, 0, { armor = 694, int = 28, scrit = 32, sp = 43, sta = 52 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35050] = { "Brutal Gladiator's Mail Helm", 1, 403, 159, 70, 4, 64, 0, 0, { armor = 902, int = 29, scrit = 32, sp = 55, sta = 74 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35051] = { "Brutal Gladiator's Mail Leggings", 7, 403, 159, 70, 4, 64, 0, 0, { armor = 971, int = 38, mp5 = 14, scrit = 34, sp = 59, sta = 71 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35052] = { "Brutal Gladiator's Mail Spaulders", 3, 403, 159, 70, 4, 64, 0, 0, { armor = 832, int = 26, mp5 = 10, scrit = 26, sp = 34, sta = 47 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35053] = { "Brutal Gladiator's Mooncloth Gloves", 10, 401, 159, 70, 4, 16, 0, 0, { armor = 306, int = 28, sp = 41, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35054] = { "Brutal Gladiator's Mooncloth Hood", 1, 401, 159, 70, 4, 16, 0, 0, { armor = 426, int = 30, sp = 46, sta = 82 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35055] = { "Brutal Gladiator's Mooncloth Leggings", 7, 401, 159, 70, 4, 16, 0, 0, { armor = 442, int = 34, mp5 = 20, sp = 50, sta = 77 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35056] = { "Brutal Gladiator's Mooncloth Mantle", 3, 401, 159, 70, 4, 16, 0, 0, { armor = 339, int = 26, sp = 36, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35057] = { "Brutal Gladiator's Mooncloth Robe", 20, 401, 159, 70, 4, 16, 0, 0, { armor = 476, int = 33, mp5 = 14, sp = 39, sta = 68 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35058] = { "Brutal Gladiator's Mutilator", 22, 215, 154, 70, 4, 1501, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.8, sta = 31, wdps = 108.1 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35059] = { "Brutal Gladiator's Ornamented Chestguard", 5, 404, 159, 70, 4, 2, 0, 0, { armor = 1983, int = 42, scrit = 42, sp = 36, sta = 67 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35060] = { "Brutal Gladiator's Ornamented Gloves", 10, 404, 159, 70, 4, 2, 0, 0, { armor = 1239, int = 33, scrit = 33, sp = 42, sta = 60 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35061] = { "Brutal Gladiator's Ornamented Headcover", 1, 404, 159, 70, 4, 2, 0, 0, { armor = 1611, int = 40, scrit = 32, sp = 47, sta = 71 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35062] = { "Brutal Gladiator's Ornamented Legplates", 7, 404, 159, 70, 4, 2, 0, 0, { armor = 1735, int = 45, scrit = 46, sp = 55, sta = 69 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35063] = { "Brutal Gladiator's Ornamented Spaulders", 3, 404, 159, 70, 4, 2, 0, 0, { armor = 1487, int = 32, scrit = 32, sp = 32, sta = 46 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35064] = { "Brutal Gladiator's Painsaw", 17, 206, 154, 70, 4, 1031, 0, 0, { ap = 102, crit = 51, speed = 2.2, sta = 68, wdps = 140.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35065] = { "Brutal Gladiator's Piercing Touch", 26, 219, 154, 70, 4, 400, 0, 0, { sp = 16, speed = 1.9, spen = 23, sta = 19, wdps = 198.2 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1000, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 1750, 4 } } },
	[35066] = { "Brutal Gladiator's Plate Chestpiece", 5, 404, 159, 70, 4, 1, 0, 0, { armor = 1983, arp = 12, crit = 45, hit = 18, sta = 76, str = 45 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35067] = { "Brutal Gladiator's Plate Gauntlets", 10, 404, 159, 70, 4, 1, 0, 0, { armor = 1239, crit = 37, sta = 59, str = 42 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35068] = { "Brutal Gladiator's Plate Helm", 1, 404, 159, 70, 4, 1, 0, 0, { armor = 1611, arp = 12, crit = 41, hit = 18, sta = 68, str = 45 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35069] = { "Brutal Gladiator's Plate Legguards", 7, 404, 159, 70, 4, 1, 0, 0, { armor = 1735, arp = 12, crit = 53, hit = 18, sta = 77, str = 57 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35070] = { "Brutal Gladiator's Plate Shoulders", 3, 404, 159, 70, 4, 1, 0, 0, { armor = 1487, crit = 35, sta = 64, str = 38 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35071] = { "Brutal Gladiator's Pummeler", 13, 204, 154, 70, 4, 1115, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 2625, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 2050, 4 } } },
	[35072] = { "Brutal Gladiator's Quickblade", 22, 207, 154, 70, 4, 399, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.5, sta = 31, wdps = 108 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35073] = { "Brutal Gladiator's Redoubt", 14, 406, 159, 70, 4, 67, 0, 0, { armor = 6662, bv = 185, int = 25, sp = 40, sta = 37 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 2050, 4 } } },
	[35074] = { "Brutal Gladiator's Reprieve", 23, 400, 159, 70, 4, 1503, 0, 0, { int = 25, sp = 40, sta = 37 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35075] = { "Brutal Gladiator's Rifle", 26, 203, 154, 70, 4, 13, 0, 0, { crit = 17, rap = 38, speed = 3, sta = 27, wdps = 97.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35076] = { "Brutal Gladiator's Right Ripper", 21, 213, 154, 70, 4, 1101, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 2625, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 2050, 4 } } },
	[35077] = { "Brutal Gladiator's Ringmail Armor", 20, 403, 159, 70, 4, 64, 0, 0, { armor = 1110, int = 36, mp5 = 14, scrit = 36, sp = 49, sta = 61 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35078] = { "Brutal Gladiator's Ringmail Gauntlets", 10, 403, 159, 70, 4, 64, 0, 0, { armor = 694, int = 28, scrit = 29, sp = 46, sta = 53 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35079] = { "Brutal Gladiator's Ringmail Helm", 1, 403, 159, 70, 4, 64, 0, 0, { armor = 902, int = 34, scrit = 31, sp = 51, sta = 74 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35080] = { "Brutal Gladiator's Ringmail Leggings", 7, 403, 159, 70, 4, 64, 0, 0, { armor = 971, int = 38, mp5 = 14, scrit = 34, sp = 59, sta = 71 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35081] = { "Brutal Gladiator's Ringmail Spaulders", 3, 403, 159, 70, 4, 64, 0, 0, { armor = 832, int = 27, mp5 = 10, scrit = 24, sp = 34, sta = 47 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35082] = { "Brutal Gladiator's Salvation", 21, 204, 154, 70, 4, 1115, 0, 0, { int = 25, sp = 266, speed = 1.6, sta = 38, wdps = 39 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3150, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 2050, 4 } } },
	[35083] = { "Brutal Gladiator's Satin Gloves", 10, 401, 159, 70, 4, 16, 0, 0, { armor = 306, int = 27, sp = 41, sta = 55 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35084] = { "Brutal Gladiator's Satin Hood", 1, 401, 159, 70, 4, 16, 0, 0, { armor = 426, int = 28, sp = 50, sta = 79 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35085] = { "Brutal Gladiator's Satin Leggings", 7, 401, 159, 70, 4, 16, 0, 0, { armor = 442, int = 39, sp = 66, sta = 82 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35086] = { "Brutal Gladiator's Satin Mantle", 3, 401, 159, 70, 4, 16, 0, 0, { armor = 339, int = 27, sp = 37, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35087] = { "Brutal Gladiator's Satin Robe", 20, 401, 159, 70, 4, 16, 0, 0, { armor = 476, int = 34, sp = 49, sta = 72 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35088] = { "Brutal Gladiator's Scaled Chestpiece", 5, 404, 159, 70, 4, 2, 0, 0, { armor = 1983, crit = 41, hit = 17, int = 32, sta = 61, str = 46 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35089] = { "Brutal Gladiator's Scaled Gauntlets", 10, 404, 159, 70, 4, 2, 0, 0, { armor = 1239, crit = 30, int = 27, sta = 46, str = 44 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35090] = { "Brutal Gladiator's Scaled Helm", 1, 404, 159, 70, 4, 2, 0, 0, { armor = 1611, crit = 33, hit = 17, int = 32, sta = 61, str = 52 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35091] = { "Brutal Gladiator's Scaled Legguards", 7, 404, 159, 70, 4, 2, 0, 0, { armor = 1735, crit = 41, hit = 17, int = 28, sta = 73, str = 59 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35092] = { "Brutal Gladiator's Scaled Shoulders", 3, 404, 159, 70, 4, 2, 0, 0, { armor = 1487, crit = 30, int = 25, sta = 45, str = 37 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35093] = { "Brutal Gladiator's Shanker", 13, 215, 154, 70, 4, 1501, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.8, sta = 31, wdps = 107.8 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 2625, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 2050, 4 } } },
	[35094] = { "Brutal Gladiator's Shield Wall", 14, 406, 159, 70, 4, 67, 0, 0, { armor = 6662, bv = 185, sta = 67 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 2050, 4 } } },
	[35095] = { "Brutal Gladiator's Shiv", 22, 215, 154, 70, 4, 1501, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 1.4, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 2050, 4 } } },
	[35096] = { "Brutal Gladiator's Silk Amice", 3, 401, 159, 70, 4, 128, 0, 0, { armor = 339, int = 18, scrit = 21, sp = 44, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35097] = { "Brutal Gladiator's Silk Cowl", 1, 401, 159, 70, 4, 128, 0, 0, { armor = 426, int = 29, scrit = 30, sp = 54, sta = 66 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35098] = { "Brutal Gladiator's Silk Handguards", 10, 401, 159, 70, 4, 128, 0, 0, { armor = 306, int = 23, scrit = 26, sp = 44, sta = 56 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35099] = { "Brutal Gladiator's Silk Raiment", 20, 401, 159, 70, 4, 128, 0, 0, { armor = 476, int = 21, scrit = 39, sp = 46, sta = 68 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35100] = { "Brutal Gladiator's Silk Trousers", 7, 401, 159, 70, 4, 128, 0, 0, { armor = 442, int = 40, scrit = 39, sp = 60, sta = 66 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35101] = { "Brutal Gladiator's Slicer", 13, 207, 154, 70, 4, 399, 0, 0, { ap = 38, arp = 7, crit = 22, hit = 9, speed = 2.6, sta = 31, wdps = 107.9 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 2625, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 2625, 2050, 4 } } },
	[35102] = { "Brutal Gladiator's Spellblade", 21, 215, 154, 70, 4, 1501, 0, 0, { int = 21, shit = 19, sp = 266, speed = 1.6, sta = 33, wdps = 39 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3150, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3150, 2050, 4 } } },
	[35103] = { "Brutal Gladiator's Staff", 17, 210, 154, 70, 4, 1493, 0, 0, { crit = 50, fap = 1197, hit = 26, speed = 2, sta = 66, str = 50, wdps = 71.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35107] = { "Brutal Gladiator's Touch of Defeat", 26, 219, 154, 70, 4, 400, 0, 0, { int = 15, sp = 20, speed = 1.9, sta = 21, wdps = 198.2 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1000, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 1750, 4 } } },
	[35108] = { "Brutal Gladiator's War Edge", 25, 216, 154, 70, 4, 13, 0, 0, { ap = 34, crit = 18, speed = 1.9, sta = 27, wdps = 97.1 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1000, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1000, 1750, 4 } } },
	[35109] = { "Brutal Gladiator's War Staff", 17, 210, 154, 70, 4, 1493, 0, 0, { int = 50, scrit = 50, sp = 266, speed = 2, spen = 40, sta = 66, wdps = 71.5 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 3750, 2050, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 3750, 2050, 4 } } },
	[35111] = { "Brutal Gladiator's Wyrmhide Gloves", 10, 402, 159, 70, 4, 1024, 0, 0, { armor = 354, int = 28, mp5 = 8, scrit = 16, sp = 49, sta = 47 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1125, 0, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1125, 0, 4 } } },
	[35112] = { "Brutal Gladiator's Wyrmhide Helm", 1, 402, 159, 70, 4, 1024, 0, 0, { armor = 447, int = 35, mp5 = 10, scrit = 22, sp = 59, sta = 65 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1700, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1700, 4 } } },
	[35113] = { "Brutal Gladiator's Wyrmhide Legguards", 7, 402, 159, 70, 4, 1024, 0, 0, { armor = 492, int = 40, mp5 = 14, scrit = 27, sp = 67, sta = 65 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1550, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1550, 4 } } },
	[35114] = { "Brutal Gladiator's Wyrmhide Spaulders", 3, 402, 159, 70, 4, 1024, 0, 0, { armor = 416, int = 24, mp5 = 6, scrit = 13, sp = 41, sta = 49 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1500, 2200, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1500, 2200, 4 } } },
	[35115] = { "Brutal Gladiator's Wyrmhide Tunic", 5, 402, 159, 70, 4, 1024, 0, 0, { armor = 541, int = 33, mp5 = 9, scrit = 18, sp = 59, sta = 62 }, { { "P", "Grikkin Copperspring <Arena Vendor>", 0, 0, 0, 0, 8, 0, 0, 1875, 1600, 0 }, { "P", "Big Zokk Torquewrench <Arena Vendor>", 0, 0, 0, 0, 8, 13, 0, 1875, 1600, 4 } } },
	[35129] = { "Guardian's Band of Dominance", 11, 400, 154, 70, 4, 1503, 0, 1, { int = 18, shaste = 14, sp = 30, spen = 14, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35130] = { "Guardian's Band of Salvation", 11, 400, 154, 70, 4, 1503, 0, 1, { int = 23, mp5 = 9, sp = 30, sta = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35131] = { "Guardian's Band of Triumph", 11, 400, 154, 70, 4, 1503, 0, 1, { ap = 52, arp = 8, crit = 30, sta = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35132] = { "Guardian's Pendant of Conquest", 2, 400, 154, 70, 4, 1503, 0, 1, { int = 18, scrit = 24, sp = 28, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35133] = { "Guardian's Pendant of Dominance", 2, 400, 154, 70, 4, 1503, 0, 1, { int = 24, sp = 35, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35134] = { "Guardian's Pendant of Salvation", 2, 400, 154, 70, 4, 1503, 0, 1, { int = 19, mp5 = 9, sp = 30, sta = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35135] = { "Guardian's Pendant of Triumph", 2, 400, 154, 70, 4, 1503, 0, 1, { ap = 58, crit = 26, sta = 39 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35136] = { "Guardian's Chain Sabatons", 8, 403, 159, 70, 4, 68, 0, 0, { agi = 37, ap = 46, armor = 763, crit = 22, int = 27, sta = 52 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35137] = { "Guardian's Dragonhide Boots", 8, 402, 159, 70, 4, 1032, 0, 0, { agi = 33, armor = 385, crit = 25, int = 24, sta = 46, str = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35138] = { "Guardian's Dreadweave Stalkers", 8, 401, 159, 70, 4, 400, 0, 0, { armor = 253, int = 37, sp = 47, sta = 56 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35139] = { "Guardian's Kodohide Boots", 8, 402, 159, 70, 4, 1032, 0, 0, { armor = 385, int = 35, mp5 = 14, sp = 44, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35140] = { "Guardian's Lamellar Greaves", 8, 404, 159, 70, 4, 3, 0, 0, { armor = 1363, int = 35, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35141] = { "Guardian's Leather Boots", 8, 402, 159, 70, 4, 1032, 0, 0, { agi = 37, ap = 48, armor = 343, crit = 24, sta = 55 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35142] = { "Guardian's Linked Sabatons", 8, 403, 159, 70, 4, 68, 0, 0, { armor = 763, crit = 38, int = 27, sta = 55, str = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35143] = { "Guardian's Mail Sabatons", 8, 403, 159, 70, 4, 68, 0, 0, { armor = 763, int = 34, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35144] = { "Guardian's Mooncloth Slippers", 8, 401, 159, 70, 4, 400, 0, 0, { armor = 253, int = 36, sp = 47, sta = 56 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35145] = { "Guardian's Ornamented Greaves", 8, 404, 159, 70, 4, 3, 0, 0, { armor = 1363, int = 35, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35146] = { "Guardian's Plate Greaves", 8, 404, 159, 70, 4, 3, 0, 0, { armor = 1363, crit = 40, sta = 56, str = 40 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35147] = { "Guardian's Ringmail Sabatons", 8, 403, 159, 70, 4, 68, 0, 0, { armor = 763, int = 34, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35148] = { "Guardian's Scaled Greaves", 8, 404, 159, 70, 4, 3, 0, 0, { armor = 1363, crit = 31, int = 30, sta = 45, str = 44 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35149] = { "Guardian's Silk Footguards", 8, 401, 159, 70, 4, 400, 0, 0, { armor = 253, int = 35, scrit = 32, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35150] = { "Guardian's Wyrmhide Boots", 8, 402, 159, 70, 4, 1032, 0, 0, { armor = 385, int = 35, mp5 = 14, sp = 44, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35151] = { "Guardian's Chain Girdle", 6, 403, 159, 70, 4, 68, 0, 0, { agi = 37, ap = 46, armor = 624, crit = 22, int = 27, sta = 52 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35152] = { "Guardian's Dragonhide Belt", 6, 402, 159, 70, 4, 1032, 0, 0, { agi = 33, armor = 322, crit = 25, int = 24, sta = 46, str = 34 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35153] = { "Guardian's Dreadweave Belt", 6, 401, 159, 70, 4, 400, 0, 0, { armor = 219, int = 37, sp = 47, sta = 56 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35154] = { "Guardian's Kodohide Belt", 6, 402, 159, 70, 4, 1032, 0, 0, { armor = 322, int = 35, mp5 = 14, sp = 44, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35155] = { "Guardian's Lamellar Belt", 6, 404, 159, 70, 4, 3, 0, 0, { armor = 1115, int = 35, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35156] = { "Guardian's Leather Belt", 6, 402, 159, 70, 4, 1032, 0, 0, { agi = 37, ap = 48, armor = 280, crit = 24, sta = 55 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35157] = { "Guardian's Linked Girdle", 6, 403, 159, 70, 4, 68, 0, 0, { armor = 624, crit = 37, int = 28, sta = 55, str = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35158] = { "Guardian's Mail Girdle", 6, 403, 159, 70, 4, 68, 0, 0, { armor = 624, int = 34, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35159] = { "Guardian's Mooncloth Belt", 6, 401, 159, 70, 4, 400, 0, 0, { armor = 219, int = 36, sp = 47, sta = 56 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35160] = { "Guardian's Ornamented Belt", 6, 404, 159, 70, 4, 3, 0, 0, { armor = 1115, int = 35, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35161] = { "Guardian's Plate Belt", 6, 404, 159, 70, 4, 3, 0, 0, { armor = 1115, crit = 40, sta = 56, str = 40 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35162] = { "Guardian's Ringmail Girdle", 6, 403, 159, 70, 4, 68, 0, 0, { armor = 624, int = 34, scrit = 34, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35163] = { "Guardian's Scaled Belt", 6, 404, 159, 70, 4, 3, 0, 0, { armor = 1115, crit = 31, int = 31, sta = 45, str = 44 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35164] = { "Guardian's Silk Belt", 6, 401, 159, 70, 4, 400, 0, 0, { armor = 219, int = 35, scrit = 32, sp = 40, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35165] = { "Guardian's Wyrmhide Belt", 6, 402, 159, 70, 4, 1032, 0, 0, { armor = 322, int = 35, mp5 = 14, sp = 44, sta = 49 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 18000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 18000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35166] = { "Guardian's Chain Bracers", 9, 403, 154, 70, 4, 68, 0, 0, { agi = 26, ap = 30, armor = 471, crit = 14, int = 15, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35167] = { "Guardian's Dragonhide Bracers", 9, 402, 154, 70, 4, 1032, 0, 0, { agi = 25, armor = 253, crit = 24, sta = 33, str = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35168] = { "Guardian's Dreadweave Cuffs", 9, 401, 154, 70, 4, 400, 0, 0, { armor = 183, int = 24, sp = 34, sta = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35169] = { "Guardian's Kodohide Bracers", 9, 402, 154, 70, 4, 1032, 0, 0, { armor = 253, int = 25, mp5 = 10, sp = 25, sta = 43 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35170] = { "Guardian's Lamellar Bracers", 9, 404, 154, 70, 4, 3, 0, 0, { armor = 841, int = 20, scrit = 23, sp = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35171] = { "Guardian's Leather Bracers", 9, 402, 154, 70, 4, 1032, 0, 0, { agi = 28, ap = 32, armor = 211, crit = 15, sta = 37 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35172] = { "Guardian's Linked Bracers", 9, 403, 154, 70, 4, 68, 0, 0, { armor = 471, crit = 24, int = 17, sta = 37, str = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35173] = { "Guardian's Mail Bracers", 9, 403, 154, 70, 4, 68, 0, 0, { armor = 471, int = 20, scrit = 24, sp = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35174] = { "Guardian's Mooncloth Cuffs", 9, 401, 154, 70, 4, 400, 0, 0, { armor = 183, int = 24, sp = 34, sta = 38 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35175] = { "Guardian's Ornamented Bracers", 9, 404, 154, 70, 4, 3, 0, 0, { armor = 841, int = 20, scrit = 23, sp = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35176] = { "Guardian's Plate Bracers", 9, 404, 154, 70, 4, 3, 0, 0, { armor = 841, crit = 24, sta = 40, str = 28 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35177] = { "Guardian's Ringmail Bracers", 9, 403, 154, 70, 4, 68, 0, 0, { armor = 471, int = 20, scrit = 24, sp = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35178] = { "Guardian's Scaled Bracers", 9, 404, 154, 70, 4, 3, 0, 0, { armor = 841, crit = 18, int = 18, sta = 32, str = 32 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35179] = { "Guardian's Silk Cuffs", 9, 401, 154, 70, 4, 400, 0, 0, { armor = 183, int = 25, scrit = 18, sp = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35180] = { "Guardian's Wyrmhide Bracers", 9, 402, 154, 70, 4, 1032, 0, 0, { armor = 253, int = 23, mp5 = 10, sp = 27, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 13000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 13000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[35181] = { "Powerheal 9000 Lens", 1, 401, 159, 70, 4, 1503, 0, 0, { armor = 216, int = 51, sp = 68, spi = 41, sta = 33 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[35182] = { "Hyper-Magnified Moon Specs", 1, 402, 159, 70, 4, 1103, 0, 0, { armor = 405, int = 37, scrit = 54, sp = 64, sta = 40 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[35183] = { "Wonderheal XT68 Shades", 1, 402, 159, 70, 4, 1103, 0, 0, { armor = 405, int = 51, sp = 71, spi = 35, sta = 33 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[35184] = { "Primal-Attuned Goggles", 1, 403, 159, 70, 4, 71, 0, 0, { armor = 902, int = 51, mp5 = 18, sp = 71, sta = 32 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[35185] = { "Justicebringer 3000 Specs", 1, 404, 159, 70, 4, 3, 0, 0, { armor = 1611, int = 26, scrit = 52, sp = 68, sta = 48 }, { { "X", "Crafted: Engineering", 202, 375, 12, "recipe drops from trash in Sunwell Plateau", 580, 1 } }, 202, 350 },
	[35282] = { "Sin'dorei Band of Dominance", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 15, scrit = 28, sp = 34, sta = 22 }, { { "D", 580, 0.333, "Entropius" } } },
	[35283] = { "Sin'dorei Band of Salvation", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 19, mp5 = 9, sp = 34, sta = 30 }, { { "D", 580, 0.333, "Entropius" } } },
	[35284] = { "Sin'dorei Band of Triumph", 11, 400, 141, 70, 4, 1503, 0, 1, { ap = 58, crit = 28, sta = 30 }, { { "D", 580, 0.333, "Entropius" } } },
	[35290] = { "Sin'dorei Pendant of Conquest", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 19, scrit = 19, sp = 34, sta = 18 }, { { "D", 580, 0.556, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[35291] = { "Sin'dorei Pendant of Salvation", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 19, mp5 = 10, sp = 34, sta = 16 }, { { "D", 580, 0.556, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[35292] = { "Sin'dorei Pendant of Triumph", 2, 400, 141, 70, 4, 1503, 0, 1, { ap = 58, crit = 28, sta = 18 }, { { "D", 580, 0.556, "Grand Warlock Alythess, Lady Sacrolash" } } },
	[35317] = { "Vindicator's Pendant of Reprieve", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 16, shaste = 23, sp = 27, sta = 22 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[35319] = { "Vindicator's Pendant of Subjugation", 2, 400, 141, 70, 4, 1503, 0, 1, { int = 15, shaste = 21, sp = 25, sta = 31 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[35320] = { "Vindicator's Band of Subjugation", 11, 400, 141, 70, 4, 1503, 0, 1, { int = 22, shaste = 30, sta = 33 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 3 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 3 } } },
	[35321] = { "Cloak of Arcane Alacrity", 16, 401, 136, 70, 4, 1503, 0, 0, { armor = 114, int = 15, shaste = 16, sp = 27, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 11, 60 } } },
	[35324] = { "Cloak of Swift Reprieve", 16, 401, 136, 70, 4, 1503, 0, 0, { armor = 114, int = 15, shaste = 16, sp = 27, sta = 34 }, { { "V", "G'eras", 0, 0, 0, 12, 60 } } },
	[35326] = { "Battlemaster's Alacrity", 12, 400, 133, 70, 4, 1503, 0, 0, { shaste = 40 }, { { "V", "G'eras", 0, 0, 0, 12, 75 } } },
	[35330] = { "Dreadweave Leggings", 7, 401, 115, 70, 3, 256, 0, 0, { armor = 136, int = 22, sp = 39, sta = 49 }, { { "V", "Almaador <Sha'tari Quartermaster>", 175195, 935, 5, 8 } } },
	[35347] = { "Evoker's Silk Trousers", 7, 401, 115, 70, 3, 128, 0, 0, { armor = 136, int = 22, scrit = 22, sp = 33, sta = 42 }, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 173242, 942, 5, 8 } } },
	[35359] = { "Dragonhide Spaulders", 3, 402, 115, 70, 3, 1024, 0, 0, { agi = 17, armor = 249, int = 14, sp = 9, sta = 24, str = 17 }, { { "V", "Almaador <Sha'tari Quartermaster>", 169689, 935, 5, 8 } } },
	[35363] = { "Kodohide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 28, mp5 = 10, sp = 34, sta = 33 }, { { "V", "Alurmi <Keepers of Time Quartermaster>", 213276, 989, 5, 8 } } },
	[35373] = { "Wyrmhide Legguards", 7, 402, 115, 70, 3, 1024, 0, 0, { armor = 306, int = 22, mp5 = 10, sp = 39, sta = 33 }, { { "V", "Nakodu <Lower City Quartermaster>", 221369, 1011, 5, 8 } } },
	[35581] = { "Rocket Boots Xtreme Lite", 8, 401, 112, 0, 3, 1503, 0, 0, { armor = 105, sp = 47 }, { { "X", "Crafted: Engineering", 202, 355, 8, "recipe drops from Mechano-Lord Capacitus in The Mechanar or Mechano-Lord Capacitus in The Mechanar (Heroic)", 554 } }, 202, 330 },
	[35693] = { "Figurine - Empyrean Tortoise", 12, 400, 125, 70, 4, 1503, 0, 1, { def = 42 }, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Eldara Dawnrunner (Revered)", 0, 1 } } },
	[35694] = { "Figurine - Khorium Boar", 12, 400, 125, 70, 4, 1503, 0, 1, { ap = 84 }, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Eldara Dawnrunner (Revered)", 0, 1 } } },
	[35700] = { "Figurine - Crimson Serpent", 12, 400, 125, 70, 4, 1503, 0, 1, { int = 33, sta = 49 }, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Eldara Dawnrunner (Revered)", 0, 1 } } },
	[35702] = { "Figurine - Shadowsong Panther", 12, 400, 125, 70, 4, 1503, 0, 1, { ap = 80 }, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Eldara Dawnrunner (Revered)", 0, 1 } } },
	[35703] = { "Figurine - Seaspray Albatross", 12, 400, 125, 70, 4, 1503, 0, 1, { mp5 = 23 }, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Eldara Dawnrunner (Revered)", 0, 1 } } },
	[35733] = { "Ring of Harmonic Beauty", 11, 400, 154, 70, 4, 1503, 0, 0, { int = 22, sp = 39, spi = 32, sta = 31 }, { { "T", 580, 0.003, 0 } } },
	[35748] = { "Guardian's Alchemist Stone", 12, 711, 125, 0, 4, 1503, 0, 1, { def = 54 }, { { "X", "Crafted: Alchemy", 171, 375, 12, "recipe sold by Eldara Dawnrunner (Exalted)", 0, 1 } }, 171, 350 },
	[35749] = { "Sorcerer's Alchemist Stone", 12, 711, 125, 0, 4, 1503, 0, 1, { sp = 63 }, { { "X", "Crafted: Alchemy", 171, 375, 12, "recipe sold by Eldara Dawnrunner (Exalted)", 0, 1 } }, 171, 350 },
	[35750] = { "Redeemer's Alchemist Stone", 12, 711, 125, 0, 4, 1503, 0, 1, { sp = 63 }, { { "X", "Crafted: Alchemy", 171, 375, 12, "recipe sold by Eldara Dawnrunner (Exalted)", 0, 1 } }, 171, 350 },
	[35751] = { "Assassin's Alchemist Stone", 12, 711, 125, 0, 4, 1503, 0, 1, { ap = 108 }, { { "X", "Crafted: Alchemy", 171, 375, 12, "recipe sold by Eldara Dawnrunner (Exalted)", 0, 1 } }, 171, 350 },
	[37927] = { "Guardian's Band of Subjugation", 11, 400, 154, 70, 4, 1503, 0, 1, { int = 24, shaste = 34, sta = 36 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 12000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 12000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[37928] = { "Guardian's Pendant of Subjugation", 2, 400, 154, 70, 4, 1503, 0, 1, { int = 18, shaste = 24, sp = 28, sta = 35 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[37929] = { "Guardian's Pendant of Reprieve", 2, 400, 154, 70, 4, 1503, 0, 1, { int = 19, shaste = 26, sp = 30, sta = 25 }, { { "P", "Captain Dirgehammer <Armor Quartermaster>", 16000, 0, 0, 0, 8, 13, 1, 0, 0, 4 }, { "P", "Lady Palanseer <Jewelcrafting Quartermaster>", 16000, 0, 0, 0, 8, 13, 2, 0, 0, 4 } } },
	[38400] = { "Arctic Chestpiece", 5, 402, 142, 70, 2, 1103, 0, 0, { agi = 37, ap = 100, armor = 326, sta = 42 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38404] = { "Arctic Boots", 8, 402, 142, 70, 2, 1103, 0, 0, { agi = 29, ap = 74, armor = 224, sta = 28 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38407] = { "Iceborne Boots", 8, 402, 138, 70, 2, 1103, 0, 0, { armor = 218, int = 27, sp = 42, sta = 25 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0 } } },
	[38408] = { "Iceborne Chestguard", 5, 402, 138, 70, 2, 1103, 0, 0, { armor = 317, crit = 37, sp = 56, sta = 36 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0 } } },
	[38409] = { "Iceborne Gloves", 10, 402, 142, 70, 2, 1103, 0, 0, { armor = 204, int = 25, sp = 44, sta = 36 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38410] = { "Iceborne Leggings", 7, 402, 142, 70, 2, 1103, 0, 0, { armor = 285, int = 38, sp = 59, sta = 37 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38412] = { "Frostscale Belt", 6, 403, 138, 68, 2, 71, 0, 0, { agi = 28, ap = 56, armor = 397, int = 18, sta = 24 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38416] = { "Frostscale Leggings", 7, 403, 142, 70, 2, 71, 0, 0, { agi = 50, ap = 68, armor = 635, crit = 33 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38418] = { "Nerubian Belt", 6, 403, 138, 68, 2, 71, 0, 0, { armor = 397, int = 24, sp = 42, sta = 35 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0 } } },
	[38420] = { "Nerubian Chestguard", 5, 403, 138, 68, 2, 71, 0, 0, { armor = 706, int = 32, mp5 = 16, sp = 56 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0 } } },
	[38421] = { "Nerubian Gloves", 10, 403, 134, 70, 2, 71, 0, 0, { armor = 429, crit = 23, int = 22, sp = 41 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38422] = { "Nerubian Legguards", 7, 403, 138, 68, 2, 71, 0, 0, { armor = 618, crit = 30, int = 34, sp = 56 }, { { "X", "Crafted: Leatherworking", 165, 370, 8, "from a trainer", 0 } } },
	[38424] = { "Frostscale Shoulders", 3, 403, 142, 70, 2, 71, 0, 0, { agi = 38, ap = 63, armor = 544, sta = 19 }, { { "X", "Crafted: Leatherworking", 165, 375, 8, "from a trainer", 0 } } },
	[38506] = { "Don Carlos' Famous Hat", 1, 401, 115, 0, 3, 1503, 0, 0, { armor = 127 }, { { "D", 10560, 1, "Don Carlos" } } },
	[39083] = { "Cobalt Shoulders", 3, 404, 142, 70, 2, 3, 0, 0, { armor = 973, def = 30, sta = 36, str = 33 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "from a trainer", 0 } } },
	[39084] = { "Cobalt Helm", 1, 404, 142, 70, 2, 3, 0, 0, { armor = 1054, def = 50, sta = 51, str = 33 }, { { "X", "Crafted: Blacksmithing", 164, 370, 8, "from a trainer", 0 } } },
	[39085] = { "Cobalt Chestpiece", 5, 404, 142, 70, 2, 3, 0, 0, { armor = 1297, def = 39, sta = 60, str = 39 }, { { "X", "Crafted: Blacksmithing", 164, 375, 8, "from a trainer", 0 } } },
	[39086] = { "Cobalt Legplates", 7, 404, 142, 70, 2, 3, 0, 0, { armor = 1135, def = 32, sta = 66, str = 40 }, { { "X", "Crafted: Blacksmithing", 164, 370, 8, "from a trainer", 0 } } },
	[39087] = { "Cobalt Belt", 6, 404, 142, 70, 2, 3, 0, 0, { armor = 730, def = 37, sta = 39, str = 25 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0 } } },
	[39088] = { "Cobalt Boots", 8, 404, 142, 70, 2, 3, 0, 0, { armor = 892, def = 30, sta = 44, str = 29 }, { { "X", "Crafted: Blacksmithing", 164, 350, 8, "from a trainer", 0 } } },
	[40668] = { "Cobalt Triangle Shield", 14, 406, 142, 70, 2, 67, 0, 0, { armor = 4358, bv = 133, def = 22, sta = 33, str = 22 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "from a trainer", 0 } } },
	[41512] = { "Frostwoven Wristwraps", 9, 401, 134, 70, 2, 1503, 0, 0, { armor = 72, sp = 30, spi = 19, sta = 22 }, { { "X", "Crafted: Tailoring", 197, 350, 8, "from a trainer", 0 } } },
	[41513] = { "Frostwoven Shoulders", 3, 401, 134, 70, 2, 1503, 0, 0, { armor = 123, sp = 41, spi = 25, sta = 28 }, { { "X", "Crafted: Tailoring", 197, 350, 8, "from a trainer", 0 } } },
	[41515] = { "Frostwoven Robe", 20, 401, 134, 70, 2, 1503, 0, 0, { armor = 164, sp = 54, spi = 34, sta = 39 }, { { "X", "Crafted: Tailoring", 197, 360, 8, "from a trainer", 0 } } },
	[41520] = { "Frostwoven Boots", 8, 401, 138, 68, 2, 1503, 0, 0, { armor = 116, sp = 42, spi = 26, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 375, 8, "from a trainer", 0 } } },
	[41522] = { "Frostwoven Belt", 6, 401, 138, 68, 2, 1503, 0, 0, { armor = 95, sp = 42, spi = 26, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 370, 8, "from a trainer", 0 } } },
	[41974] = { "Cobalt Bracers", 9, 404, 142, 70, 2, 3, 0, 0, { armor = 567, def = 45, sta = 27, str = 25 }, { { "X", "Crafted: Blacksmithing", 164, 360, 8, "from a trainer", 0 } } },
	[41975] = { "Cobalt Gauntlets", 10, 404, 142, 70, 2, 3, 0, 0, { armor = 811, def = 25, sta = 39, str = 37 }, { { "X", "Crafted: Blacksmithing", 164, 370, 8, "from a trainer", 0 } } },
	[44211] = { "Frostwoven Gloves", 10, 401, 138, 68, 2, 1503, 0, 0, { armor = 106, sp = 42, spi = 26, sta = 30 }, { { "X", "Crafted: Tailoring", 197, 360, 8, "from a trainer", 0 } } },
	[45849] = { "Twilight Tome", 23, 400, 159, 70, 3, 1503, 0, 0, { haste = 25, sp = 41, sta = 25 }, { { "X", "Crafted: Inscription", 773, 350, 8, "from a trainer", 0 } } },
}

G.sockets = {
	[21846] = { 4, 8, bonus = 2895 },
	[21847] = { 4, 8, bonus = 2895 },
	[21848] = { 4, 8, bonus = 2895 },
	[21869] = { 4, 8, bonus = 2880 },
	[21870] = { 4, 8, bonus = 2880 },
	[21871] = { 4, 8, bonus = 2880 },
	[21873] = { 4, 8, bonus = 2863 },
	[21875] = { 4, 8, bonus = 2863 },
	[23517] = { 8, 2, bonus = 2870 },
	[23518] = { 4, 2, 8, bonus = 2871 },
	[23532] = { 8, 4, bonus = 2879 },
	[23535] = { 2, 4, 8, bonus = 2892 },
	[23542] = { 2, bonus = 2925 },
	[23565] = { 2, 4, 8, bonus = 90 },
	[24021] = { 2, 4, 8, bonus = 2889 },
	[24022] = { 2, 8, 4, bonus = 2865 },
	[24046] = { 2, 2, 4, bonus = 2864 },
	[24063] = { 2, 2, bonus = 2876 },
	[24064] = { 2, 8, bonus = 2861 },
	[24083] = { 2, 8, 8, bonus = 2865 },
	[24090] = { 2, 2, bonus = 2863 },
	[24091] = { 2, 2, bonus = 2862 },
	[24250] = { 4, bonus = 2884 },
	[24256] = { 2, 4, bonus = 2883 },
	[24259] = { 2, bonus = 2941 },
	[24261] = { 8, 4, 2, bonus = 94 },
	[24262] = { 8, 4, 2, bonus = 2882 },
	[24263] = { 2, 8, bonus = 2875 },
	[24264] = { 8, 4, 2, bonus = 94 },
	[24266] = { 8, 4, 2, bonus = 2868 },
	[24357] = { 2, 8, 4, bonus = 2872 },
	[24363] = { 2, 2, 8, bonus = 113 },
	[24365] = { 8, 4, bonus = 2860 },
	[24366] = { 2, 8, bonus = 2863 },
	[24387] = { 2, 4, bonus = 2870 },
	[24388] = { 2, 8, bonus = 2863 },
	[24391] = { 2, 2, 8, bonus = 2890 },
	[24393] = { 2, 8, bonus = 2866 },
	[24395] = { 4, 8, bonus = 2880 },
	[24396] = { 2, 4, 8, bonus = 2871 },
	[24397] = { 2, 4, 8, bonus = 2868 },
	[24450] = { 2, 4, bonus = 2875 },
	[24452] = { 8, 8, bonus = 2889 },
	[24455] = { 2, 4, 8, bonus = 2865 },
	[24456] = { 4, 4, 8, bonus = 2873 },
	[24457] = { 2, 2, bonus = 2875 },
	[24458] = { 2, 4, bonus = 2874 },
	[24461] = { 2, 4, 8, bonus = 106 },
	[24463] = { 4, 8, bonus = 2876 },
	[24465] = { 4, 8, 2, bonus = 2877 },
	[24466] = { 2, 2, 8, bonus = 2871 },
	[24481] = { 2, 4, 8, bonus = 2864 },
	[24544] = { 2, 2, 4, bonus = 2874 },
	[24545] = { 1, 4, bonus = 2927 },
	[24546] = { 2, 4, bonus = 2879 },
	[24552] = { 2, 4, 4, bonus = 2856 },
	[24553] = { 1, 2, bonus = 2878 },
	[24554] = { 8, 4, bonus = 2859 },
	[25685] = { 4, 2, bonus = 1584 },
	[25686] = { 4, 2, bonus = 1584 },
	[25687] = { 2, 4, 4, bonus = 1585 },
	[25691] = { 4, 8, bonus = 2876 },
	[25697] = { 8, bonus = 2925 },
	[25830] = { 1, 2, bonus = 2878 },
	[25831] = { 2, 2, 4, bonus = 2874 },
	[25832] = { 2, 4, bonus = 2859 },
	[25854] = { 8, 4, bonus = 2859 },
	[25855] = { 1, 2, bonus = 2878 },
	[25856] = { 2, 4, 4, bonus = 2951 },
	[25942] = { 2, 8, bonus = 2860 },
	[25955] = { 2, 2, 4, bonus = 2865 },
	[25968] = { 2, 4, bonus = 2883 },
	[25969] = { 2, 4, bonus = 2882 },
	[25997] = { 2, 2, 4, bonus = 2874 },
	[25998] = { 1, 2, bonus = 2878 },
	[25999] = { 2, 4, bonus = 2859 },
	[27408] = { 2, 4, 8, bonus = 2865 },
	[27409] = { 2, 8, 8, bonus = 2865 },
	[27411] = { 2, 8, bonus = 2859 },
	[27414] = { 2, 2, 4, bonus = 2865 },
	[27417] = { 2, 4, bonus = 2863 },
	[27427] = { 8, 4, 4, bonus = 2878 },
	[27428] = { 2, 4, bonus = 2879 },
	[27430] = { 4, 2, 8, bonus = 2871 },
	[27433] = { 8, 4, bonus = 2859 },
	[27434] = { 2, 2, bonus = 2876 },
	[27465] = { 2, 4, bonus = 2859 },
	[27469] = { 2, 4, 4, bonus = 2951 },
	[27471] = { 1, 2, bonus = 2878 },
	[27473] = { 2, 4, bonus = 2859 },
	[27474] = { 2, 8, bonus = 2860 },
	[27475] = { 2, 4, bonus = 2870 },
	[27478] = { 2, 2, bonus = 2863 },
	[27487] = { 2, 4, 8, bonus = 2882 },
	[27492] = { 2, 4, 4, bonus = 2865 },
	[27497] = { 4, 4, 8, bonus = 2860 },
	[27514] = { 2, 4, 8, bonus = 2877 },
	[27527] = { 2, 4, 8, bonus = 2888 },
	[27528] = { 2, 2, bonus = 2859 },
	[27531] = { 2, 4, bonus = 2876 },
	[27545] = { 2, 2, 8, bonus = 2871 },
	[27672] = { 2, 4, bonus = 2876 },
	[27702] = { 2, 2, 4, bonus = 2951 },
	[27704] = { 1, 2, bonus = 2878 },
	[27706] = { 2, 4, bonus = 2859 },
	[27708] = { 1, 2, bonus = 2878 },
	[27710] = { 2, 4, bonus = 2859 },
	[27711] = { 2, 4, 4, bonus = 2856 },
	[27713] = { 2, 2, bonus = 2860 },
	[27737] = { 2, 2, bonus = 2863 },
	[27738] = { 4, 2, bonus = 2875 },
	[27739] = { 2, 8, bonus = 2861 },
	[27743] = { 4, 8, bonus = 2875 },
	[27755] = { 2, 4, bonus = 2859 },
	[27760] = { 2, 8, bonus = 2893 },
	[27771] = { 2, 2, bonus = 2870 },
	[27773] = { 2, 2, 8, bonus = 2869 },
	[27775] = { 2, 8, bonus = 2863 },
	[27776] = { 4, 4, bonus = 2895 },
	[27778] = { 4, 8, bonus = 2880 },
	[27793] = { 2, 4, bonus = 2863 },
	[27796] = { 4, 2, bonus = 2859 },
	[27797] = { 2, 8, bonus = 2887 },
	[27798] = { 2, 2, bonus = 2859 },
	[27801] = { 4, 2, bonus = 2895 },
	[27802] = { 2, 8, bonus = 2900 },
	[27803] = { 4, 8, bonus = 2876 },
	[27813] = { 4, 8, bonus = 2861 },
	[27837] = { 2, 2, 8, bonus = 2878 },
	[27843] = { 4, 4, bonus = 2900 },
	[27846] = { 8, 2, bonus = 2887 },
	[27847] = { 2, 8, bonus = 2870 },
	[27879] = { 2, 2, 4, bonus = 2874 },
	[27881] = { 1, 2, bonus = 2878 },
	[27883] = { 2, 4, bonus = 2859 },
	[27893] = { 2, 4, 8, bonus = 2865 },
	[27901] = { 2, 4, bonus = 1584 },
	[27985] = { 2, 8, bonus = 2893 },
	[27986] = { 2, 2, 2, bonus = 2868 },
	[28124] = { 2, 4, bonus = 2876 },
	[28127] = { 1, 4, bonus = 2878 },
	[28129] = { 2, 4, bonus = 2859 },
	[28130] = { 2, 2, 4, bonus = 2874 },
	[28137] = { 1, 4, bonus = 2878 },
	[28139] = { 2, 4, bonus = 2859 },
	[28140] = { 2, 2, 4, bonus = 2856 },
	[28167] = { 4, bonus = 2925 },
	[28171] = { 2, bonus = 2926 },
	[28174] = { 2, bonus = 2925 },
	[28179] = { 8, 4, bonus = 2863 },
	[28180] = { 2, 1, bonus = 2927 },
	[28181] = { 2, 1, bonus = 2877 },
	[28182] = { 4, 1, bonus = 2878 },
	[28183] = { 8, 1, bonus = 2889 },
	[28185] = { 4, 8, 8, bonus = 2889 },
	[28186] = { 2, 4, 8, bonus = 2865 },
	[28191] = { 2, 8, 4, bonus = 2889 },
	[28192] = { 4, 1, bonus = 2873 },
	[28193] = { 2, 1, bonus = 2878 },
	[28202] = { 2, 4, 8, bonus = 2874 },
	[28203] = { 2, 4, 8, bonus = 2865 },
	[28204] = { 2, 2, 8, bonus = 2871 },
	[28205] = { 2, 2, 8, bonus = 2932 },
	[28212] = { 2, 4, 8, bonus = 2889 },
	[28218] = { 2, 8, 8, bonus = 2868 },
	[28219] = { 8, 8, 4, bonus = 2936 },
	[28222] = { 2, 4, 8, bonus = 2878 },
	[28224] = { 8, 1, bonus = 2936 },
	[28225] = { 2, 1, bonus = 2873 },
	[28228] = { 2, 2, 8, bonus = 2877 },
	[28229] = { 4, 4, 2, bonus = 2869 },
	[28230] = { 2, 4, 8, bonus = 2868 },
	[28231] = { 8, 4, 4, bonus = 2889 },
	[28232] = { 2, 4, 8, bonus = 2868 },
	[28244] = { 4, bonus = 2886 },
	[28245] = { 4, bonus = 2884 },
	[28264] = { 4, 4, 4, bonus = 2877 },
	[28275] = { 2, 1, bonus = 2865 },
	[28278] = { 4, 1, bonus = 2890 },
	[28285] = { 4, 1, bonus = 2869 },
	[28318] = { 4, 4, bonus = 2879 },
	[28331] = { 1, 2, bonus = 2878 },
	[28333] = { 2, 4, bonus = 2859 },
	[28334] = { 2, 2, 4, bonus = 2874 },
	[28337] = { 2, 2, 8, bonus = 2865 },
	[28338] = { 2, 4, 8, bonus = 2889 },
	[28339] = { 2, 4, bonus = 2860 },
	[28342] = { 2, 8, 4, bonus = 2864 },
	[28348] = { 8, 1, bonus = 2890 },
	[28349] = { 4, 1, bonus = 2869 },
	[28350] = { 8, 1, bonus = 2927 },
	[28381] = { 4, bonus = 2867 },
	[28393] = { 2, 4, 8, bonus = 2889 },
	[28396] = { 2, 8, bonus = 2862 },
	[28401] = { 4, 4, 2, bonus = 2952 },
	[28403] = { 2, 2, 8, bonus = 2952 },
	[28405] = { 4, bonus = 2953 },
	[28406] = { 2, 4, bonus = 2863 },
	[28411] = { 4, bonus = 2953 },
	[28413] = { 8, 1, bonus = 2890 },
	[28414] = { 4, 1, bonus = 2871 },
	[28415] = { 8, 1, bonus = 2889 },
	[28424] = { 4, bonus = 2867 },
	[28445] = { 2, bonus = 2867 },
	[28448] = { 2, bonus = 2867 },
	[28451] = { 4, bonus = 2867 },
	[28484] = { 8, 4, 4, bonus = 2874 },
	[28485] = { 8, 4, 4, bonus = 2874 },
	[28502] = { 4, bonus = 2926 },
	[28505] = { 8, 8, bonus = 2863 },
	[28506] = { 2, 8, bonus = 3092 },
	[28507] = { 4, 8, bonus = 2880 },
	[28508] = { 2, 8, bonus = 2974 },
	[28517] = { 2, 4, bonus = 2863 },
	[28518] = { 2, 4, bonus = 2972 },
	[28519] = { 8, 2, bonus = 2893 },
	[28520] = { 8, 2, bonus = 2863 },
	[28521] = { 8, 4, bonus = 2866 },
	[28545] = { 2, 4, bonus = 2860 },
	[28566] = { 2, 4, bonus = 2870 },
	[28572] = { 2, 4, 8, bonus = 2936 },
	[28591] = { 4, 8, 8, bonus = 2890 },
	[28593] = { 2, 4, 8, bonus = 2871 },
	[28594] = { 4, 4, 4, bonus = 2889 },
	[28597] = { 4, 8, 8, bonus = 2972 },
	[28605] = { 4, bonus = 2867 },
	[28608] = { 2, 4, bonus = 2879 },
	[28610] = { 4, 8, bonus = 2973 },
	[28613] = { 2, 2, 4, bonus = 2874 },
	[28615] = { 1, 2, bonus = 2878 },
	[28617] = { 2, 4, bonus = 2859 },
	[28619] = { 1, 4, bonus = 2878 },
	[28621] = { 2, 4, 4, bonus = 2868 },
	[28622] = { 2, 4, bonus = 2859 },
	[28623] = { 2, 2, 4, bonus = 2874 },
	[28625] = { 1, 2, bonus = 2878 },
	[28627] = { 8, 4, bonus = 2859 },
	[28628] = { 2, 4, 4, bonus = 2856 },
	[28638] = { 4, bonus = 2867 },
	[28643] = { 4, bonus = 2867 },
	[28646] = { 4, bonus = 2867 },
	[28657] = { 4, bonus = 2925 },
	[28679] = { 2, 2, 4, bonus = 2951 },
	[28681] = { 1, 2, bonus = 2878 },
	[28683] = { 2, 4, bonus = 2859 },
	[28685] = { 1, 2, bonus = 2878 },
	[28687] = { 2, 4, bonus = 2859 },
	[28688] = { 2, 2, 4, bonus = 2874 },
	[28689] = { 2, 2, 4, bonus = 2874 },
	[28691] = { 1, 2, bonus = 2878 },
	[28693] = { 2, 4, bonus = 2859 },
	[28694] = { 2, 4, 4, bonus = 2951 },
	[28696] = { 1, 2, bonus = 2878 },
	[28698] = { 2, 4, bonus = 2859 },
	[28699] = { 2, 2, 4, bonus = 2874 },
	[28701] = { 1, 4, bonus = 2878 },
	[28703] = { 2, 4, bonus = 2859 },
	[28705] = { 1, 2, bonus = 2878 },
	[28707] = { 2, 4, bonus = 2859 },
	[28708] = { 2, 4, 4, bonus = 2856 },
	[28709] = { 2, 2, 4, bonus = 2874 },
	[28711] = { 1, 2, bonus = 2878 },
	[28713] = { 2, 4, bonus = 2859 },
	[28714] = { 8, 4, bonus = 2859 },
	[28715] = { 1, 2, bonus = 2878 },
	[28717] = { 2, 4, 4, bonus = 2951 },
	[28720] = { 1, 4, bonus = 2878 },
	[28722] = { 2, 4, bonus = 2859 },
	[28723] = { 2, 2, 4, bonus = 2856 },
	[28740] = { 2, 4, 8, bonus = 2868 },
	[28741] = { 2, 2, 8, bonus = 2871 },
	[28742] = { 2, 8, 8, bonus = 2890 },
	[28743] = { 2, 4, bonus = 2876 },
	[28746] = { 2, 8, bonus = 2893 },
	[28747] = { 2, 8, bonus = 2870 },
	[28748] = { 4, 8, 8, bonus = 2869 },
	[28750] = { 2, 2, bonus = 2893 },
	[28751] = { 8, 8, 4, bonus = 2869 },
	[28752] = { 8, 8, bonus = 2974 },
	[28755] = { 4, 4, bonus = 2860 },
	[28774] = { 2, 2, 2, bonus = 2952 },
	[28776] = { 8, 8, bonus = 2887 },
	[28778] = { 8, 2, bonus = 2895 },
	[28779] = { 2, 8, bonus = 2887 },
	[28780] = { 4, 8, bonus = 2900 },
	[28795] = { 8, 2, bonus = 2879 },
	[28799] = { 4, 8, bonus = 2900 },
	[28800] = { 2, 2, 8, bonus = 2869 },
	[28805] = { 2, 2, 4, bonus = 2874 },
	[28807] = { 1, 2, bonus = 2878 },
	[28809] = { 2, 4, bonus = 2859 },
	[28812] = { 1, 4, bonus = 2878 },
	[28814] = { 2, 4, bonus = 2859 },
	[28815] = { 2, 2, 4, bonus = 2874 },
	[28818] = { 1, 2, bonus = 2878 },
	[28820] = { 8, 4, bonus = 2859 },
	[28821] = { 2, 4, 4, bonus = 2856 },
	[28824] = { 8, 4, bonus = 2879 },
	[28825] = { 8, bonus = 2976 },
	[28827] = { 2, 2, bonus = 2863 },
	[28828] = { 8, 4, bonus = 2887 },
	[28831] = { 2, 2, 4, bonus = 2951 },
	[28833] = { 1, 2, bonus = 2878 },
	[28835] = { 2, 4, bonus = 2859 },
	[28837] = { 1, 2, bonus = 2878 },
	[28839] = { 2, 4, bonus = 2859 },
	[28840] = { 2, 2, 4, bonus = 2874 },
	[28841] = { 2, 2, 4, bonus = 2874 },
	[28843] = { 1, 2, bonus = 2878 },
	[28845] = { 2, 4, bonus = 2859 },
	[28846] = { 2, 4, 4, bonus = 2951 },
	[28848] = { 1, 2, bonus = 2878 },
	[28850] = { 2, 4, bonus = 2859 },
	[28851] = { 2, 2, 4, bonus = 2874 },
	[28853] = { 1, 4, bonus = 2878 },
	[28855] = { 2, 4, bonus = 2859 },
	[28857] = { 1, 2, bonus = 2878 },
	[28859] = { 2, 4, bonus = 2859 },
	[28860] = { 2, 4, 4, bonus = 2856 },
	[28861] = { 2, 2, 4, bonus = 2874 },
	[28863] = { 1, 2, bonus = 2878 },
	[28865] = { 2, 4, bonus = 2859 },
	[28866] = { 8, 4, bonus = 2859 },
	[28867] = { 1, 2, bonus = 2878 },
	[28869] = { 2, 4, 4, bonus = 2951 },
	[28872] = { 1, 4, bonus = 2878 },
	[28874] = { 2, 4, bonus = 2859 },
	[28875] = { 2, 2, 4, bonus = 2856 },
	[28963] = { 1, 2, bonus = 2908 },
	[28964] = { 4, 4, 2, bonus = 2868 },
	[28967] = { 8, 4, bonus = 2900 },
	[28973] = { 4, bonus = 2867 },
	[28978] = { 2, bonus = 2867 },
	[28981] = { 4, bonus = 2953 },
	[28984] = { 4, bonus = 2867 },
	[28988] = { 4, bonus = 2867 },
	[28989] = { 4, bonus = 2867 },
	[28992] = { 4, bonus = 2867 },
	[28996] = { 4, bonus = 2867 },
	[28999] = { 4, bonus = 2867 },
	[29002] = { 4, bonus = 2953 },
	[29006] = { 2, bonus = 2867 },
	[29011] = { 1, 4, bonus = 2972 },
	[29012] = { 4, 4, 2, bonus = 2871 },
	[29016] = { 2, 4, bonus = 2861 },
	[29019] = { 4, 8, 8, bonus = 2952 },
	[29021] = { 1, 4, bonus = 2873 },
	[29023] = { 4, 8, bonus = 2879 },
	[29028] = { 1, 8, bonus = 2872 },
	[29029] = { 2, 4, 8, bonus = 2869 },
	[29031] = { 8, 8, bonus = 2881 },
	[29033] = { 2, 4, 8, bonus = 2908 },
	[29035] = { 1, 4, bonus = 2889 },
	[29037] = { 4, 4, bonus = 2900 },
	[29038] = { 2, 2, 4, bonus = 2927 },
	[29040] = { 1, 2, bonus = 2873 },
	[29043] = { 2, 4, bonus = 2860 },
	[29044] = { 1, 2, bonus = 2877 },
	[29045] = { 2, 4, 8, bonus = 2877 },
	[29047] = { 2, 2, bonus = 2895 },
	[29049] = { 1, 8, bonus = 2872 },
	[29050] = { 2, 8, 8, bonus = 2869 },
	[29054] = { 2, 8, bonus = 2895 },
	[29056] = { 2, 8, 8, bonus = 2864 },
	[29058] = { 1, 4, bonus = 2889 },
	[29060] = { 2, 8, bonus = 2880 },
	[29061] = { 2, 1, bonus = 2865 },
	[29062] = { 8, 8, 4, bonus = 2868 },
	[29064] = { 8, 4, bonus = 2863 },
	[29066] = { 2, 8, 4, bonus = 2932 },
	[29068] = { 4, 1, bonus = 2871 },
	[29070] = { 8, 4, bonus = 2895 },
	[29071] = { 2, 2, 8, bonus = 2868 },
	[29073] = { 2, 1, bonus = 2873 },
	[29075] = { 4, 2, bonus = 2860 },
	[29076] = { 1, 8, bonus = 2889 },
	[29077] = { 4, 8, 8, bonus = 2889 },
	[29079] = { 4, 2, bonus = 2900 },
	[29081] = { 4, 1, bonus = 2877 },
	[29082] = { 2, 8, 8, bonus = 2936 },
	[29084] = { 2, 4, bonus = 2863 },
	[29086] = { 2, 1, bonus = 2869 },
	[29087] = { 4, 8, 8, bonus = 2872 },
	[29089] = { 8, 8, bonus = 2866 },
	[29091] = { 4, 4, 8, bonus = 2908 },
	[29093] = { 2, 1, bonus = 2908 },
	[29095] = { 8, 4, bonus = 2900 },
	[29096] = { 4, 8, 2, bonus = 2873 },
	[29098] = { 4, 1, bonus = 2877 },
	[29100] = { 8, 8, bonus = 2887 },
	[29141] = { 2, 4, 4, bonus = 2865 },
	[29142] = { 2, 4, 4, bonus = 2865 },
	[29176] = { 8, 8, bonus = 2876 },
	[29184] = { 2, 4, 8, bonus = 2888 },
	[29316] = { 2, 4, bonus = 2887 },
	[29317] = { 8, 8, bonus = 2875 },
	[29337] = { 4, 4, 4, bonus = 2868 },
	[29339] = { 8, 8, 8, bonus = 2952 },
	[29340] = { 2, 2, 4, bonus = 2973 },
	[29341] = { 4, 4, 2, bonus = 2864 },
	[29342] = { 2, 4, 8, bonus = 2872 },
	[29343] = { 4, 4, 2, bonus = 2889 },
	[29344] = { 4, 4, 4, bonus = 2869 },
	[29345] = { 2, 2, 2, bonus = 2890 },
	[29520] = { 8, 4, bonus = 2875 },
	[29521] = { 4, bonus = 3153 },
	[29522] = { 8, 4, 8, bonus = 2889 },
	[29523] = { 4, bonus = 3016 },
	[29524] = { 8, 4, bonus = 2900 },
	[29950] = { 2, 4, 8, bonus = 2927 },
	[29951] = { 8, 8, bonus = 2973 },
	[29966] = { 8, bonus = 3114 },
	[29972] = { 8, 4, 8, bonus = 2889 },
	[29976] = { 8, 4, bonus = 2895 },
	[29984] = { 8, 8, bonus = 2974 },
	[29985] = { 2, 4, 8, bonus = 2877 },
	[29986] = { 4, 4, 8, bonus = 2889 },
	[29991] = { 8, 8, 4, bonus = 2872 },
	[29993] = { 2, 4, 8, bonus = 2936 },
	[29998] = { 4, 8, bonus = 2876 },
	[30030] = { 4, 4, bonus = 2974 },
	[30032] = { 8, 4, bonus = 2887 },
	[30034] = { 2, 4, bonus = 2895 },
	[30036] = { 8, 4, bonus = 2974 },
	[30038] = { 8, 4, bonus = 2900 },
	[30040] = { 8, 8, bonus = 2893 },
	[30042] = { 2, 2, bonus = 2895 },
	[30044] = { 8, 4, bonus = 2900 },
	[30046] = { 8, 4, bonus = 2893 },
	[30047] = { 8, bonus = 2881 },
	[30053] = { 2, 8, bonus = 2887 },
	[30054] = { 8, 2, 4, bonus = 2877 },
	[30055] = { 2, bonus = 3149 },
	[30056] = { 2, 4, 4, bonus = 2868 },
	[30057] = { 8, bonus = 3015 },
	[30064] = { 4, 4, bonus = 2895 },
	[30079] = { 4, 4, bonus = 2900 },
	[30091] = { 4, bonus = 2925 },
	[30092] = { 8, 8, bonus = 2866 },
	[30096] = { 2, 8, bonus = 2895 },
	[30097] = { 8, 8, bonus = 2974 },
	[30100] = { 2, 8, bonus = 2974 },
	[30101] = { 4, 4, 8, bonus = 2936 },
	[30104] = { 8, 2, bonus = 2893 },
	[30106] = { 2, 8, bonus = 2893 },
	[30107] = { 4, 4, 8, bonus = 2889 },
	[30112] = { 4, 8, bonus = 2974 },
	[30113] = { 8, 4, 2, bonus = 2868 },
	[30115] = { 1, 2, bonus = 2871 },
	[30116] = { 2, bonus = 2925 },
	[30117] = { 2, 8, bonus = 3017 },
	[30118] = { 4, 8, 2, bonus = 2927 },
	[30120] = { 1, 8, bonus = 2927 },
	[30121] = { 2, bonus = 2885 },
	[30122] = { 4, 8, bonus = 2879 },
	[30123] = { 2, 4, 4, bonus = 2932 },
	[30125] = { 2, 1, bonus = 2868 },
	[30126] = { 4, bonus = 2925 },
	[30127] = { 2, 2, bonus = 2895 },
	[30129] = { 2, 4, 4, bonus = 2927 },
	[30131] = { 2, 1, bonus = 2877 },
	[30132] = { 4, bonus = 3015 },
	[30133] = { 4, 4, bonus = 2895 },
	[30134] = { 8, 4, 4, bonus = 2872 },
	[30136] = { 4, 1, bonus = 2865 },
	[30137] = { 8, bonus = 3152 },
	[30138] = { 4, 4, bonus = 2895 },
	[30139] = { 8, 4, 4, bonus = 2877 },
	[30141] = { 4, 1, bonus = 2868 },
	[30142] = { 2, bonus = 2902 },
	[30143] = { 2, 2, bonus = 2895 },
	[30144] = { 4, 4, 8, bonus = 2877 },
	[30146] = { 1, 2, bonus = 2936 },
	[30148] = { 8, bonus = 3114 },
	[30149] = { 2, 8, bonus = 2887 },
	[30150] = { 8, 4, 8, bonus = 2872 },
	[30152] = { 1, 4, bonus = 2865 },
	[30153] = { 8, bonus = 3151 },
	[30154] = { 8, 8, bonus = 2974 },
	[30159] = { 4, 4, 8, bonus = 2889 },
	[30161] = { 1, 4, bonus = 2889 },
	[30162] = { 4, bonus = 3153 },
	[30163] = { 4, 8, bonus = 2900 },
	[30164] = { 8, 8, 4, bonus = 2872 },
	[30166] = { 1, 4, bonus = 2865 },
	[30167] = { 8, bonus = 3151 },
	[30168] = { 8, 8, bonus = 2974 },
	[30169] = { 8, 4, 4, bonus = 2889 },
	[30171] = { 1, 4, bonus = 2908 },
	[30172] = { 4, bonus = 3153 },
	[30173] = { 8, 4, bonus = 2875 },
	[30185] = { 2, 8, 4, bonus = 2952 },
	[30186] = { 8, 4, bonus = 2859 },
	[30187] = { 1, 2, bonus = 2878 },
	[30190] = { 1, 4, bonus = 2877 },
	[30192] = { 2, bonus = 3149 },
	[30194] = { 8, 4, bonus = 2887 },
	[30196] = { 4, 4, 8, bonus = 2889 },
	[30200] = { 2, 4, 4, bonus = 2951 },
	[30206] = { 1, 4, bonus = 2908 },
	[30207] = { 4, bonus = 2909 },
	[30210] = { 4, 8, bonus = 2900 },
	[30212] = { 1, 8, bonus = 2889 },
	[30213] = { 4, bonus = 2925 },
	[30214] = { 4, 4, 4, bonus = 2889 },
	[30215] = { 4, 4, bonus = 2900 },
	[30216] = { 8, 8, 8, bonus = 2872 },
	[30219] = { 4, 1, bonus = 2865 },
	[30220] = { 8, bonus = 3151 },
	[30221] = { 8, 8, bonus = 2974 },
	[30222] = { 8, 4, 2, bonus = 2927 },
	[30228] = { 2, 1, bonus = 2868 },
	[30229] = { 8, bonus = 3149 },
	[30230] = { 4, 8, bonus = 2879 },
	[30231] = { 8, 8, 4, bonus = 2864 },
	[30233] = { 4, 1, bonus = 2889 },
	[30234] = { 8, bonus = 3153 },
	[30235] = { 8, 4, bonus = 2900 },
	[30486] = { 2, 2, 4, bonus = 2874 },
	[30488] = { 1, 4, bonus = 2892 },
	[30490] = { 2, 4, bonus = 2879 },
	[30531] = { 8, 4, 4, bonus = 2889 },
	[30532] = { 2, 4, 8, bonus = 2908 },
	[30533] = { 2, 2, 8, bonus = 2873 },
	[30534] = { 8, 8, 4, bonus = 2936 },
	[30535] = { 2, 8, 8, bonus = 2927 },
	[30536] = { 2, 8, 8, bonus = 2927 },
	[30538] = { 2, 2, 8, bonus = 2873 },
	[30541] = { 2, 4, 8, bonus = 2889 },
	[30543] = { 2, 4, 8, bonus = 2872 },
	[30722] = { 2, 4, 4, bonus = 3094 },
	[30723] = { 4, 4, bonus = 2863 },
	[30724] = { 2, 2, bonus = 2887 },
	[30725] = { 2, 2, bonus = 2875 },
	[30727] = { 4, 8, 8, bonus = 2872 },
	[30728] = { 4, 8, 8, bonus = 2872 },
	[30730] = { 2, 4, 4, bonus = 2952 },
	[30731] = { 8, 4, 4, bonus = 2868 },
	[30732] = { 8, 8, 4, bonus = 2865 },
	[30734] = { 2, 4, 4, bonus = 2889 },
	[30737] = { 4, 8, bonus = 2974 },
	[30739] = { 2, 2, 2, bonus = 2877 },
	[30740] = { 4, 4, bonus = 2879 },
	[30741] = { 4, 8, bonus = 2975 },
	[30861] = { 4, bonus = 2925 },
	[30862] = { 4, bonus = 2925 },
	[30863] = { 4, bonus = 2925 },
	[30864] = { 8, bonus = 2902 },
	[30868] = { 8, bonus = 3151 },
	[30869] = { 8, bonus = 2881 },
	[30870] = { 4, bonus = 2925 },
	[30871] = { 8, bonus = 3098 },
	[30878] = { 8, 4, bonus = 2875 },
	[30879] = { 2, 4, bonus = 2895 },
	[30880] = { 2, 4, bonus = 2893 },
	[30882] = { 2, bonus = 2881 },
	[30884] = { 8, 4, bonus = 2875 },
	[30888] = { 4, 8, bonus = 2900 },
	[30889] = { 4, bonus = 2925 },
	[30893] = { 4, 8, 8, bonus = 2872 },
	[30897] = { 4, 4, bonus = 2863 },
	[30900] = { 2, 4, 8, bonus = 2952 },
	[30905] = { 8, 2, 4, bonus = 2936 },
	[30912] = { 8, 8, 8, bonus = 2872 },
	[30916] = { 4, 4, 8, bonus = 2889 },
	[30969] = { 2, bonus = 2902 },
	[30970] = { 2, bonus = 2925 },
	[30972] = { 1, 2, bonus = 2927 },
	[30974] = { 1, 2, bonus = 2868 },
	[30975] = { 2, 8, 8, bonus = 2952 },
	[30976] = { 2, 2, 4, bonus = 2868 },
	[30977] = { 8, bonus = 3015 },
	[30978] = { 2, bonus = 2925 },
	[30979] = { 4, 8, bonus = 2887 },
	[30980] = { 2, 4, bonus = 2876 },
	[30982] = { 4, bonus = 2941 },
	[30983] = { 8, bonus = 3152 },
	[30985] = { 2, bonus = 2925 },
	[30987] = { 4, 1, bonus = 2871 },
	[30988] = { 4, 1, bonus = 2865 },
	[30989] = { 4, 1, bonus = 2873 },
	[30990] = { 2, 4, 8, bonus = 2889 },
	[30991] = { 2, 2, 4, bonus = 2868 },
	[30992] = { 8, 4, 4, bonus = 2872 },
	[30993] = { 2, bonus = 2941 },
	[30994] = { 8, bonus = 3151 },
	[30995] = { 4, bonus = 2976 },
	[30996] = { 4, 8, bonus = 2974 },
	[30997] = { 4, 4, bonus = 2900 },
	[30998] = { 4, 4, bonus = 2876 },
	[31001] = { 2, bonus = 2902 },
	[31003] = { 2, 1, bonus = 2952 },
	[31004] = { 2, 4, 4, bonus = 2877 },
	[31005] = { 2, bonus = 3149 },
	[31006] = { 4, 8, bonus = 2887 },
	[31007] = { 8, bonus = 3151 },
	[31008] = { 4, bonus = 3153 },
	[31011] = { 4, bonus = 3015 },
	[31012] = { 1, 4, bonus = 2872 },
	[31014] = { 1, 8, bonus = 2889 },
	[31015] = { 1, 4, bonus = 2868 },
	[31016] = { 8, 8, 4, bonus = 2865 },
	[31017] = { 8, 4, 4, bonus = 2889 },
	[31018] = { 8, 4, 4, bonus = 2927 },
	[31019] = { 2, bonus = 2881 },
	[31020] = { 4, bonus = 3153 },
	[31021] = { 8, bonus = 3015 },
	[31022] = { 8, 4, bonus = 2974 },
	[31023] = { 8, 4, bonus = 2900 },
	[31024] = { 4, 4, bonus = 2879 },
	[31026] = { 8, bonus = 3114 },
	[31027] = { 1, 4, bonus = 2873 },
	[31028] = { 4, 4, 8, bonus = 2936 },
	[31029] = { 8, bonus = 3114 },
	[31030] = { 4, 8, bonus = 2973 },
	[31032] = { 8, bonus = 3151 },
	[31034] = { 8, bonus = 3015 },
	[31035] = { 4, bonus = 3153 },
	[31037] = { 8, 1, bonus = 2872 },
	[31039] = { 8, 1, bonus = 2927 },
	[31040] = { 4, 1, bonus = 2889 },
	[31041] = { 4, 8, 8, bonus = 2872 },
	[31042] = { 8, 4, 2, bonus = 2927 },
	[31043] = { 8, 8, 4, bonus = 2889 },
	[31044] = { 8, bonus = 3015 },
	[31045] = { 8, bonus = 3098 },
	[31046] = { 8, bonus = 3153 },
	[31047] = { 8, 8, bonus = 2974 },
	[31048] = { 4, 8, bonus = 2879 },
	[31049] = { 8, 4, bonus = 2900 },
	[31050] = { 4, bonus = 2909 },
	[31051] = { 1, 4, bonus = 2889 },
	[31052] = { 4, 4, 8, bonus = 2889 },
	[31053] = { 4, bonus = 2909 },
	[31054] = { 8, 4, bonus = 2900 },
	[31055] = { 4, bonus = 3153 },
	[31056] = { 1, 4, bonus = 2868 },
	[31057] = { 4, 4, 8, bonus = 2889 },
	[31058] = { 8, bonus = 3153 },
	[31059] = { 4, 8, bonus = 2900 },
	[31060] = { 8, bonus = 2881 },
	[31061] = { 4, bonus = 3153 },
	[31063] = { 1, 8, bonus = 2872 },
	[31064] = { 1, 8, bonus = 2889 },
	[31065] = { 4, 4, 8, bonus = 2889 },
	[31066] = { 8, 4, 8, bonus = 2872 },
	[31067] = { 4, bonus = 3153 },
	[31068] = { 4, bonus = 3151 },
	[31069] = { 8, 8, bonus = 2974 },
	[31070] = { 4, 8, bonus = 2900 },
	[31104] = { 8, 8, 4, bonus = 2889 },
	[31109] = { 2, 8, 4, bonus = 2936 },
	[31376] = { 1, 4, bonus = 2878 },
	[31378] = { 2, 4, bonus = 2859 },
	[31379] = { 2, 2, 4, bonus = 2856 },
	[31396] = { 2, 4, 4, bonus = 2951 },
	[31400] = { 1, 2, bonus = 2878 },
	[31407] = { 2, 4, bonus = 2859 },
	[31410] = { 1, 2, bonus = 2878 },
	[31412] = { 2, 4, bonus = 2859 },
	[31413] = { 2, 4, 4, bonus = 2856 },
	[31585] = { 1, 4, bonus = 2878 },
	[31587] = { 2, 4, bonus = 2859 },
	[31588] = { 2, 2, 4, bonus = 2856 },
	[31590] = { 1, 4, bonus = 2878 },
	[31592] = { 2, 4, bonus = 2859 },
	[31593] = { 2, 2, 4, bonus = 2856 },
	[31598] = { 2, bonus = 2867 },
	[31599] = { 2, bonus = 2867 },
	[31613] = { 2, 2, 4, bonus = 2951 },
	[31616] = { 1, 2, bonus = 2878 },
	[31619] = { 2, 4, bonus = 2859 },
	[31622] = { 1, 2, bonus = 2878 },
	[31624] = { 2, 4, bonus = 2859 },
	[31625] = { 2, 4, 4, bonus = 2856 },
	[31626] = { 1, 2, bonus = 2878 },
	[31628] = { 2, 4, bonus = 2859 },
	[31629] = { 2, 4, 4, bonus = 2856 },
	[31630] = { 2, 2, 4, bonus = 2951 },
	[31632] = { 1, 2, bonus = 2878 },
	[31634] = { 2, 4, bonus = 2859 },
	[31635] = { 2, 2, 4, bonus = 2951 },
	[31637] = { 1, 2, bonus = 2878 },
	[31639] = { 2, 4, bonus = 2859 },
	[31640] = { 2, 4, 4, bonus = 2951 },
	[31642] = { 1, 2, bonus = 2878 },
	[31644] = { 2, 4, bonus = 2859 },
	[31646] = { 2, 4, 4, bonus = 2951 },
	[31648] = { 1, 2, bonus = 2878 },
	[31650] = { 2, 4, bonus = 2859 },
	[31960] = { 2, 2, 4, bonus = 2874 },
	[31962] = { 1, 2, bonus = 2878 },
	[31964] = { 2, 4, bonus = 2859 },
	[31968] = { 1, 4, bonus = 2878 },
	[31971] = { 2, 4, bonus = 2859 },
	[31972] = { 2, 2, 4, bonus = 2874 },
	[31974] = { 1, 2, bonus = 2878 },
	[31976] = { 8, 4, bonus = 2859 },
	[31977] = { 2, 4, 4, bonus = 2856 },
	[31979] = { 8, 4, bonus = 2859 },
	[31980] = { 1, 2, bonus = 2878 },
	[31982] = { 2, 4, 4, bonus = 2951 },
	[31988] = { 1, 4, bonus = 2878 },
	[31990] = { 2, 4, bonus = 2859 },
	[31991] = { 2, 2, 4, bonus = 2856 },
	[31992] = { 2, 2, 4, bonus = 2951 },
	[31996] = { 2, 4, bonus = 2859 },
	[31997] = { 1, 2, bonus = 2878 },
	[31999] = { 1, 2, bonus = 2878 },
	[32001] = { 2, 4, bonus = 2859 },
	[32002] = { 2, 2, 4, bonus = 2874 },
	[32004] = { 2, 2, 4, bonus = 2874 },
	[32006] = { 1, 2, bonus = 2878 },
	[32008] = { 2, 4, bonus = 2859 },
	[32009] = { 2, 4, 4, bonus = 2951 },
	[32011] = { 1, 2, bonus = 2878 },
	[32013] = { 2, 4, bonus = 2859 },
	[32016] = { 1, 2, bonus = 2878 },
	[32018] = { 2, 4, bonus = 2859 },
	[32019] = { 2, 4, 4, bonus = 2856 },
	[32020] = { 2, 2, 4, bonus = 2951 },
	[32022] = { 1, 2, bonus = 2878 },
	[32024] = { 2, 4, bonus = 2859 },
	[32029] = { 2, 4, 4, bonus = 2951 },
	[32031] = { 1, 2, bonus = 2878 },
	[32033] = { 2, 4, bonus = 2859 },
	[32035] = { 1, 2, bonus = 2878 },
	[32037] = { 2, 4, bonus = 2859 },
	[32038] = { 2, 4, 4, bonus = 2856 },
	[32039] = { 2, 2, 4, bonus = 2874 },
	[32041] = { 1, 2, bonus = 2878 },
	[32043] = { 2, 4, bonus = 2859 },
	[32047] = { 8, 4, bonus = 2859 },
	[32048] = { 1, 2, bonus = 2878 },
	[32050] = { 2, 4, 4, bonus = 2951 },
	[32057] = { 1, 4, bonus = 2878 },
	[32059] = { 2, 4, bonus = 2859 },
	[32060] = { 2, 2, 4, bonus = 2856 },
	[32083] = { 8, 1, bonus = 2868 },
	[32084] = { 1, 4, bonus = 2865 },
	[32085] = { 2, 1, bonus = 2865 },
	[32086] = { 1, 8, bonus = 2864 },
	[32087] = { 4, 1, bonus = 2877 },
	[32088] = { 4, 1, bonus = 2927 },
	[32089] = { 4, 1, bonus = 2889 },
	[32090] = { 8, 1, bonus = 2872 },
	[32235] = { 1, 4, bonus = 2868 },
	[32239] = { 4, 8, bonus = 2900 },
	[32240] = { 1, 2, bonus = 2865 },
	[32241] = { 8, 1, bonus = 2872 },
	[32245] = { 2, 4, bonus = 2895 },
	[32252] = { 2, 4, 8, bonus = 2936 },
	[32263] = { 4, 4, 2, bonus = 2868 },
	[32267] = { 2, 4, bonus = 2895 },
	[32268] = { 4, 2, bonus = 2876 },
	[32271] = { 8, 4, 8, bonus = 2872 },
	[32278] = { 2, 2, bonus = 2895 },
	[32324] = { 4, bonus = 3149 },
	[32328] = { 4, 8, bonus = 2974 },
	[32329] = { 1, 8, bonus = 2872 },
	[32333] = { 2, 4, bonus = 2895 },
	[32342] = { 4, 8, bonus = 2876 },
	[32345] = { 4, 4, bonus = 2879 },
	[32352] = { 4, 8, bonus = 2900 },
	[32353] = { 2, 8, bonus = 2881 },
	[32354] = { 1, 8, bonus = 2864 },
	[32366] = { 2, 4, bonus = 2887 },
	[32367] = { 4, 4, 8, bonus = 2889 },
	[32373] = { 1, 4, bonus = 2868 },
	[32376] = { 2, 1, bonus = 2865 },
	[32461] = { 1, 8, bonus = 2874 },
	[32473] = { 1, 4, bonus = 2882 },
	[32474] = { 1, 8, bonus = 2877 },
	[32475] = { 1, 8, bonus = 2872 },
	[32476] = { 1, 8, bonus = 2889 },
	[32478] = { 1, 8, bonus = 2877 },
	[32479] = { 1, 8, bonus = 2872 },
	[32480] = { 1, 8, bonus = 2889 },
	[32494] = { 1, 8, bonus = 2889 },
	[32495] = { 1, 8, bonus = 2872 },
	[32519] = { 4, 8, bonus = 2974 },
	[32521] = { 1, 2, bonus = 2868 },
	[32525] = { 1, 8, bonus = 2889 },
	[32609] = { 4, 8, bonus = 2974 },
	[32756] = { 4, bonus = 3164 },
	[32809] = { 4, bonus = 2867 },
	[32810] = { 2, bonus = 2867 },
	[32811] = { 4, bonus = 2953 },
	[32812] = { 2, bonus = 2867 },
	[32813] = { 4, bonus = 2867 },
	[32814] = { 4, bonus = 2867 },
	[32816] = { 4, bonus = 2867 },
	[32817] = { 4, bonus = 2867 },
	[32818] = { 4, bonus = 2867 },
	[32819] = { 4, bonus = 2867 },
	[32820] = { 4, bonus = 2953 },
	[32821] = { 2, bonus = 2867 },
	[32866] = { 8, 4, bonus = 2883 },
	[32973] = { 4, bonus = 2953 },
	[32977] = { 4, bonus = 2953 },
	[32980] = { 4, bonus = 2953 },
	[32983] = { 4, bonus = 2867 },
	[32986] = { 4, bonus = 2867 },
	[32989] = { 4, bonus = 2867 },
	[32991] = { 4, bonus = 2867 },
	[32994] = { 4, bonus = 2867 },
	[32997] = { 4, bonus = 2867 },
	[33065] = { 4, bonus = 3164 },
	[33066] = { 4, bonus = 2925 },
	[33067] = { 4, bonus = 3164 },
	[33068] = { 4, bonus = 3164 },
	[33122] = { 8, bonus = 2885 },
	[33191] = { 8, bonus = 2975 },
	[33192] = { 8, bonus = 3153 },
	[33203] = { 4, 8, 8, bonus = 2872 },
	[33204] = { 2, 8, 4, bonus = 2877 },
	[33206] = { 4, 2, bonus = 2895 },
	[33207] = { 8, 8, bonus = 2863 },
	[33211] = { 8, bonus = 3114 },
	[33216] = { 2, 8, 4, bonus = 2865 },
	[33222] = { 8, 2, bonus = 2860 },
	[33279] = { 8, 4, bonus = 2876 },
	[33285] = { 4, bonus = 3153 },
	[33286] = { 2, 4, 8, bonus = 2865 },
	[33287] = { 2, 4, bonus = 2974 },
	[33293] = { 8, bonus = 3153 },
	[33303] = { 2, 8, bonus = 2857 },
	[33324] = { 8, 4, bonus = 2974 },
	[33326] = { 2, bonus = 2925 },
	[33327] = { 2, 4, 8, bonus = 2872 },
	[33332] = { 4, bonus = 2881 },
	[33356] = { 2, 4, 8, bonus = 2872 },
	[33421] = { 2, 4, 8, bonus = 2868 },
	[33432] = { 2, 4, 8, bonus = 2936 },
	[33446] = { 2, 8, bonus = 2974 },
	[33453] = { 2, 4, 8, bonus = 2889 },
	[33463] = { 2, 4, 8, bonus = 2865 },
	[33471] = { 2, 8, bonus = 2974 },
	[33473] = { 4, 2, 8, bonus = 2868 },
	[33476] = { 4, bonus = 2925 },
	[33479] = { 2, 4, 8, bonus = 2936 },
	[33480] = { 2, 8, bonus = 2881 },
	[33481] = { 8, 8, bonus = 3017 },
	[33483] = { 2, 8, bonus = 2974 },
	[33490] = { 2, 4, 8, bonus = 2872 },
	[33492] = { 2, 8, bonus = 2973 },
	[33493] = { 2, 4, bonus = 2973 },
	[33494] = { 2, 4, 8, bonus = 2889 },
	[33495] = { 4, bonus = 3114 },
	[33501] = { 2, 4, 8, bonus = 2927 },
	[33512] = { 2, 4, bonus = 2879 },
	[33515] = { 2, 4, 8, bonus = 2868 },
	[33517] = { 2, 8, bonus = 2895 },
	[33520] = { 4, bonus = 2881 },
	[33522] = { 2, 4, 8, bonus = 2868 },
	[33523] = { 2, 8, bonus = 2895 },
	[33524] = { 8, 4, bonus = 2895 },
	[33528] = { 4, 2, bonus = 2973 },
	[33533] = { 2, 4, 8, bonus = 2889 },
	[33534] = { 2, 4, bonus = 2900 },
	[33535] = { 4, bonus = 3153 },
	[33536] = { 4, 8, bonus = 2900 },
	[33537] = { 2, 4, bonus = 2875 },
	[33540] = { 4, bonus = 2902 },
	[33557] = { 8, bonus = 3151 },
	[33559] = { 2, 4, bonus = 2900 },
	[33566] = { 4, 2, 8, bonus = 2889 },
	[33577] = { 2, 2, bonus = 2880 },
	[33578] = { 4, bonus = 3153 },
	[33580] = { 4, bonus = 3015 },
	[33582] = { 2, 4, bonus = 2879 },
	[33583] = { 8, 2, bonus = 2879 },
	[33586] = { 2, 8, bonus = 2900 },
	[33587] = { 4, 8, bonus = 2974 },
	[33589] = { 4, bonus = 3153 },
	[33640] = { 2, bonus = 3114 },
	[33664] = { 2, 2, 4, bonus = 2874 },
	[33666] = { 1, 2, bonus = 2878 },
	[33668] = { 2, 4, bonus = 2859 },
	[33672] = { 1, 4, bonus = 2878 },
	[33674] = { 2, 4, bonus = 2859 },
	[33675] = { 2, 2, 4, bonus = 2874 },
	[33677] = { 1, 2, bonus = 2878 },
	[33679] = { 8, 4, bonus = 2859 },
	[33680] = { 2, 4, 4, bonus = 2856 },
	[33682] = { 8, 4, bonus = 2859 },
	[33683] = { 1, 2, bonus = 2878 },
	[33685] = { 2, 4, 4, bonus = 2951 },
	[33691] = { 1, 4, bonus = 2878 },
	[33693] = { 2, 4, bonus = 2859 },
	[33694] = { 2, 2, 4, bonus = 2856 },
	[33695] = { 2, 2, 4, bonus = 2951 },
	[33697] = { 1, 2, bonus = 2878 },
	[33699] = { 2, 4, bonus = 2859 },
	[33701] = { 1, 2, bonus = 2878 },
	[33703] = { 2, 4, bonus = 2859 },
	[33704] = { 2, 2, 4, bonus = 2874 },
	[33706] = { 2, 2, 4, bonus = 2874 },
	[33708] = { 1, 2, bonus = 2878 },
	[33710] = { 2, 4, bonus = 2859 },
	[33711] = { 2, 4, 4, bonus = 2951 },
	[33713] = { 1, 2, bonus = 2878 },
	[33715] = { 2, 4, bonus = 2859 },
	[33718] = { 1, 2, bonus = 2878 },
	[33720] = { 2, 4, bonus = 2859 },
	[33721] = { 2, 4, 4, bonus = 2856 },
	[33722] = { 2, 2, 4, bonus = 2951 },
	[33724] = { 1, 2, bonus = 2878 },
	[33726] = { 2, 4, bonus = 2859 },
	[33728] = { 2, 2, 4, bonus = 2874 },
	[33730] = { 1, 4, bonus = 2874 },
	[33732] = { 2, 4, bonus = 3205 },
	[33738] = { 2, 4, 4, bonus = 2951 },
	[33740] = { 1, 2, bonus = 2878 },
	[33742] = { 2, 4, bonus = 2859 },
	[33745] = { 1, 2, bonus = 2878 },
	[33747] = { 2, 4, bonus = 2859 },
	[33748] = { 2, 4, 4, bonus = 2856 },
	[33749] = { 2, 2, 4, bonus = 2874 },
	[33751] = { 1, 2, bonus = 2878 },
	[33753] = { 2, 4, bonus = 2859 },
	[33757] = { 8, 4, bonus = 2859 },
	[33758] = { 1, 2, bonus = 2878 },
	[33760] = { 2, 4, 4, bonus = 2951 },
	[33768] = { 1, 4, bonus = 2878 },
	[33770] = { 2, 4, bonus = 2859 },
	[33771] = { 2, 2, 4, bonus = 2856 },
	[33810] = { 2, 4, 8, bonus = 2868 },
	[33813] = { 4, bonus = 3015 },
	[33876] = { 4, bonus = 2867 },
	[33881] = { 2, bonus = 2867 },
	[33883] = { 4, bonus = 2953 },
	[33887] = { 2, bonus = 2867 },
	[33889] = { 4, bonus = 2867 },
	[33893] = { 4, bonus = 2867 },
	[33894] = { 4, bonus = 2867 },
	[33897] = { 4, bonus = 2867 },
	[33901] = { 4, bonus = 2925 },
	[33904] = { 4, bonus = 2867 },
	[33906] = { 4, bonus = 2867 },
	[33910] = { 4, bonus = 2867 },
	[33913] = { 4, bonus = 2953 },
	[33917] = { 2, bonus = 2867 },
	[33920] = { 4, bonus = 3164 },
	[33921] = { 4, bonus = 3164 },
	[33922] = { 4, bonus = 3164 },
	[33923] = { 4, bonus = 2925 },
	[33971] = { 2, 4, 8, bonus = 2865 },
	[33972] = { 2, 4, 8, bonus = 2889 },
	[33973] = { 2, 4, bonus = 2900 },
	[34167] = { 2, 4, 8, bonus = 2865 },
	[34168] = { 4, 8, 8, bonus = 2936 },
	[34169] = { 2, 2, 4, bonus = 2889 },
	[34170] = { 2, 4, 8, bonus = 2890 },
	[34180] = { 8, 2, 4, bonus = 2927 },
	[34181] = { 2, 2, 4, bonus = 2889 },
	[34182] = { 4, 4, 4, bonus = 2889 },
	[34185] = { 2, bonus = 2925 },
	[34186] = { 4, 2, 2, bonus = 2864 },
	[34188] = { 2, 2, 2, bonus = 2877 },
	[34192] = { 4, 8, bonus = 2895 },
	[34193] = { 8, 4, bonus = 2875 },
	[34194] = { 2, 2, bonus = 2893 },
	[34199] = { 2, bonus = 2881 },
	[34202] = { 2, 8, bonus = 2881 },
	[34208] = { 4, 2, bonus = 2881 },
	[34209] = { 8, 2, bonus = 2881 },
	[34210] = { 2, 4, bonus = 2900 },
	[34211] = { 2, 4, 8, bonus = 2877 },
	[34212] = { 2, 8, 8, bonus = 2865 },
	[34215] = { 2, 4, 4, bonus = 2927 },
	[34216] = { 8, 4, 4, bonus = 2868 },
	[34228] = { 2, 4, 8, bonus = 2936 },
	[34229] = { 2, 2, 2, bonus = 2865 },
	[34232] = { 2, 4, 4, bonus = 2889 },
	[34233] = { 8, 8, 4, bonus = 2890 },
	[34234] = { 2, 8, bonus = 2893 },
	[34240] = { 4, 2, bonus = 2881 },
	[34241] = { 4, bonus = 3114 },
	[34242] = { 2, bonus = 3153 },
	[34243] = { 1, 2, bonus = 2864 },
	[34244] = { 1, 2, bonus = 2873 },
	[34245] = { 1, 2, bonus = 2865 },
	[34247] = { 2, 2, 2, bonus = 2868 },
	[34329] = { 2, bonus = 3114 },
	[34331] = { 4, 4, bonus = 2973 },
	[34332] = { 4, 1, bonus = 2889 },
	[34333] = { 2, 1, bonus = 2877 },
	[34335] = { 8, bonus = 2881 },
	[34337] = { 2, 8, 8, bonus = 2890 },
	[34339] = { 1, 2, bonus = 2865 },
	[34340] = { 1, 8, bonus = 2889 },
	[34341] = { 2, 8, bonus = 2879 },
	[34342] = { 2, 8, bonus = 2881 },
	[34343] = { 2, 4, bonus = 2893 },
	[34344] = { 4, 2, bonus = 2900 },
	[34345] = { 1, 2, bonus = 3263 },
	[34347] = { 4, bonus = 3153 },
	[34348] = { 2, bonus = 3097 },
	[34352] = { 2, 4, bonus = 2895 },
	[34353] = { 1, 8, bonus = 2877 },
	[34354] = { 1, 8, bonus = 2874 },
	[34355] = { 1, 8, bonus = 2889 },
	[34356] = { 1, 8, bonus = 2877 },
	[34357] = { 1, 4, bonus = 2882 },
	[34358] = { 4, bonus = 3114 },
	[34359] = { 4, bonus = 3153 },
	[34360] = { 2, bonus = 2881 },
	[34364] = { 2, 2, 2, bonus = 2889 },
	[34365] = { 8, 8, 8, bonus = 2865 },
	[34366] = { 2, 2, bonus = 2900 },
	[34367] = { 8, 2, bonus = 2866 },
	[34369] = { 4, 2, 2, bonus = 2936 },
	[34370] = { 2, 2, bonus = 3092 },
	[34371] = { 2, 2, 2, bonus = 2865 },
	[34372] = { 8, 2, bonus = 2866 },
	[34373] = { 2, 2, 2, bonus = 2936 },
	[34374] = { 4, 4, bonus = 2973 },
	[34375] = { 2, 2, 2, bonus = 2865 },
	[34376] = { 2, 2, bonus = 2881 },
	[34377] = { 2, 2, 2, bonus = 3263 },
	[34378] = { 2, 4, bonus = 2879 },
	[34379] = { 2, 4, 8, bonus = 2865 },
	[34380] = { 8, 2, bonus = 2881 },
	[34381] = { 8, 8, 2, bonus = 2868 },
	[34382] = { 8, 8, 2, bonus = 2868 },
	[34383] = { 8, 2, 2, bonus = 2865 },
	[34384] = { 2, 2, 8, bonus = 2866 },
	[34385] = { 2, 2, 8, bonus = 2877 },
	[34386] = { 2, 4, 4, bonus = 2889 },
	[34388] = { 2, 4, bonus = 2879 },
	[34389] = { 2, 8, bonus = 2895 },
	[34390] = { 4, 2, bonus = 2900 },
	[34391] = { 4, 2, bonus = 2900 },
	[34392] = { 2, 8, bonus = 2893 },
	[34393] = { 2, 4, bonus = 2900 },
	[34394] = { 8, 8, 2, bonus = 2868 },
	[34395] = { 2, 2, 8, bonus = 2865 },
	[34396] = { 2, 4, 4, bonus = 2889 },
	[34397] = { 8, 4, 2, bonus = 2936 },
	[34398] = { 2, 8, 8, bonus = 2865 },
	[34399] = { 2, 2, 4, bonus = 2889 },
	[34400] = { 1, 8, bonus = 2868 },
	[34401] = { 1, 8, bonus = 2868 },
	[34402] = { 4, 1, bonus = 2865 },
	[34403] = { 1, 2, bonus = 2889 },
	[34404] = { 2, 1, bonus = 2868 },
	[34405] = { 1, 2, bonus = 2889 },
	[34406] = { 2, 4, bonus = 2900 },
	[34407] = { 2, 4, bonus = 2900 },
	[34408] = { 2, 8, bonus = 2893 },
	[34409] = { 2, 8, bonus = 2881 },
	[34431] = { 4, bonus = 2925 },
	[34432] = { 2, bonus = 2881 },
	[34433] = { 8, bonus = 3153 },
	[34434] = { 2, bonus = 3153 },
	[34435] = { 2, bonus = 3097 },
	[34436] = { 4, bonus = 3153 },
	[34437] = { 4, bonus = 3153 },
	[34438] = { 2, bonus = 2881 },
	[34439] = { 4, bonus = 2925 },
	[34441] = { 2, bonus = 2925 },
	[34442] = { 8, bonus = 2926 },
	[34443] = { 2, bonus = 3149 },
	[34444] = { 2, bonus = 2925 },
	[34445] = { 8, bonus = 3151 },
	[34446] = { 4, bonus = 3153 },
	[34447] = { 2, bonus = 3152 },
	[34448] = { 2, bonus = 2925 },
	[34485] = { 2, bonus = 2857 },
	[34487] = { 2, bonus = 2881 },
	[34488] = { 8, bonus = 2926 },
	[34527] = { 8, bonus = 3098 },
	[34528] = { 4, bonus = 3153 },
	[34541] = { 4, bonus = 3153 },
	[34542] = { 4, bonus = 3153 },
	[34543] = { 2, bonus = 2881 },
	[34545] = { 2, bonus = 2857 },
	[34546] = { 4, bonus = 3015 },
	[34547] = { 2, bonus = 2925 },
	[34549] = { 2, bonus = 2902 },
	[34554] = { 2, bonus = 3097 },
	[34555] = { 2, bonus = 3152 },
	[34556] = { 2, bonus = 2925 },
	[34557] = { 4, bonus = 3153 },
	[34558] = { 2, bonus = 2902 },
	[34559] = { 8, bonus = 2884 },
	[34560] = { 8, bonus = 2925 },
	[34561] = { 2, bonus = 2902 },
	[34562] = { 4, bonus = 3098 },
	[34563] = { 8, bonus = 3153 },
	[34564] = { 4, bonus = 3153 },
	[34565] = { 2, bonus = 2881 },
	[34566] = { 4, bonus = 3153 },
	[34567] = { 4, bonus = 3015 },
	[34568] = { 2, bonus = 2925 },
	[34569] = { 4, bonus = 3015 },
	[34570] = { 4, bonus = 3149 },
	[34571] = { 2, bonus = 3097 },
	[34572] = { 2, bonus = 2884 },
	[34573] = { 2, bonus = 2925 },
	[34574] = { 4, bonus = 3153 },
	[34575] = { 2, bonus = 2941 },
	[34601] = { 4, 8, bonus = 2879 },
	[34602] = { 2, bonus = 3097 },
	[34605] = { 2, 4, 8, bonus = 2864 },
	[34607] = { 4, 8, bonus = 2900 },
	[34608] = { 2, 4, 8, bonus = 2890 },
	[34610] = { 2, 4, 8, bonus = 2889 },
	[34611] = { 8, bonus = 3153 },
	[34612] = { 8, 4, bonus = 2881 },
	[34615] = { 2, 4, 8, bonus = 2927 },
	[34616] = { 4, bonus = 3114 },
	[34625] = { 2, bonus = 2925 },
	[34697] = { 4, bonus = 3153 },
	[34698] = { 8, bonus = 3114 },
	[34700] = { 8, 4, bonus = 2881 },
	[34701] = { 2, 4, 8, bonus = 3267 },
	[34705] = { 2, bonus = 2881 },
	[34707] = { 2, 8, bonus = 2881 },
	[34788] = { 2, 4, bonus = 2900 },
	[34789] = { 4, bonus = 3015 },
	[34790] = { 2, bonus = 2881 },
	[34791] = { 2, 2, bonus = 2881 },
	[34792] = { 4, bonus = 3153 },
	[34793] = { 2, 8, bonus = 2866 },
	[34795] = { 4, 2, 2, bonus = 2865 },
	[34796] = { 2, 4, 8, bonus = 2865 },
	[34797] = { 2, 4, 4, bonus = 2889 },
	[34799] = { 2, 4, 4, bonus = 2936 },
	[34807] = { 2, 8, bonus = 2879 },
	[34808] = { 8, 2, bonus = 2900 },
	[34809] = { 2, bonus = 3164 },
	[34847] = { 1, 8, bonus = 2889 },
	[34900] = { 2, bonus = 3097 },
	[34901] = { 8, 2, bonus = 2866 },
	[34902] = { 8, bonus = 3097 },
	[34903] = { 2, bonus = 2925 },
	[34904] = { 4, bonus = 3153 },
	[34905] = { 4, 8, bonus = 2900 },
	[34906] = { 2, bonus = 2925 },
	[34910] = { 2, 4, bonus = 2895 },
	[34911] = { 4, bonus = 3149 },
	[34912] = { 4, bonus = 3114 },
	[34914] = { 4, 8, bonus = 2893 },
	[34916] = { 4, bonus = 3149 },
	[34917] = { 4, bonus = 3153 },
	[34918] = { 4, 8, bonus = 2900 },
	[34919] = { 4, bonus = 3153 },
	[34921] = { 8, bonus = 3152 },
	[34922] = { 8, 4, bonus = 2881 },
	[34923] = { 8, bonus = 3152 },
	[34924] = { 2, bonus = 3097 },
	[34925] = { 8, 2, bonus = 2895 },
	[34926] = { 2, bonus = 3097 },
	[34927] = { 2, bonus = 2925 },
	[34928] = { 4, 8, bonus = 2860 },
	[34929] = { 4, bonus = 3149 },
	[34930] = { 2, bonus = 2881 },
	[34931] = { 2, 8, bonus = 2881 },
	[34932] = { 2, bonus = 2925 },
	[34933] = { 4, bonus = 3153 },
	[34934] = { 4, 8, bonus = 2900 },
	[34935] = { 4, bonus = 2925 },
	[34936] = { 4, bonus = 3153 },
	[34937] = { 4, 8, bonus = 2900 },
	[34938] = { 4, bonus = 3153 },
	[34939] = { 2, bonus = 2925 },
	[34940] = { 2, 8, bonus = 2876 },
	[34941] = { 2, bonus = 2925 },
	[34942] = { 2, bonus = 2925 },
	[34943] = { 4, 8, bonus = 2879 },
	[34944] = { 8, bonus = 3015 },
	[34945] = { 8, bonus = 2926 },
	[34946] = { 2, 4, bonus = 2895 },
	[34947] = { 2, bonus = 2925 },
	[34990] = { 2, 2, 4, bonus = 2874 },
	[34992] = { 1, 2, bonus = 2878 },
	[34994] = { 2, 4, bonus = 2859 },
	[34999] = { 1, 4, bonus = 2878 },
	[35001] = { 2, 4, bonus = 2859 },
	[35002] = { 2, 2, 4, bonus = 2874 },
	[35004] = { 1, 2, bonus = 2878 },
	[35006] = { 8, 4, bonus = 2859 },
	[35007] = { 2, 4, 4, bonus = 2856 },
	[35009] = { 8, 4, bonus = 2859 },
	[35010] = { 1, 2, bonus = 2878 },
	[35012] = { 2, 4, 4, bonus = 2951 },
	[35023] = { 1, 4, bonus = 2878 },
	[35025] = { 2, 4, bonus = 2859 },
	[35026] = { 2, 2, 4, bonus = 2856 },
	[35027] = { 2, 2, 4, bonus = 2951 },
	[35029] = { 1, 2, bonus = 2878 },
	[35031] = { 2, 4, bonus = 2859 },
	[35033] = { 1, 2, bonus = 2878 },
	[35035] = { 2, 4, bonus = 2859 },
	[35036] = { 2, 2, 4, bonus = 2874 },
	[35042] = { 2, 2, 4, bonus = 2874 },
	[35044] = { 1, 2, bonus = 2878 },
	[35046] = { 2, 4, bonus = 2859 },
	[35048] = { 2, 4, 4, bonus = 2951 },
	[35050] = { 1, 2, bonus = 2878 },
	[35052] = { 2, 4, bonus = 2859 },
	[35054] = { 1, 2, bonus = 2878 },
	[35056] = { 2, 4, bonus = 2859 },
	[35057] = { 2, 4, 4, bonus = 2856 },
	[35059] = { 2, 2, 4, bonus = 2951 },
	[35061] = { 1, 2, bonus = 2878 },
	[35063] = { 2, 4, bonus = 2859 },
	[35066] = { 2, 2, 4, bonus = 2874 },
	[35068] = { 1, 4, bonus = 2874 },
	[35070] = { 2, 4, bonus = 3205 },
	[35077] = { 2, 4, 4, bonus = 2951 },
	[35079] = { 1, 2, bonus = 2878 },
	[35081] = { 2, 4, bonus = 2859 },
	[35084] = { 1, 2, bonus = 2878 },
	[35086] = { 2, 4, bonus = 2859 },
	[35087] = { 2, 4, 4, bonus = 2856 },
	[35088] = { 2, 2, 4, bonus = 2874 },
	[35090] = { 1, 2, bonus = 2878 },
	[35092] = { 2, 4, bonus = 2859 },
	[35096] = { 8, 4, bonus = 2859 },
	[35097] = { 1, 2, bonus = 2878 },
	[35099] = { 2, 4, 4, bonus = 2951 },
	[35112] = { 1, 4, bonus = 2878 },
	[35114] = { 2, 4, bonus = 2859 },
	[35115] = { 2, 2, 4, bonus = 2856 },
	[35132] = { 4, bonus = 3164 },
	[35133] = { 4, bonus = 3164 },
	[35134] = { 4, bonus = 3164 },
	[35135] = { 4, bonus = 2925 },
	[35166] = { 4, bonus = 2867 },
	[35167] = { 2, bonus = 2867 },
	[35168] = { 4, bonus = 2953 },
	[35169] = { 2, bonus = 2867 },
	[35170] = { 4, bonus = 2867 },
	[35171] = { 4, bonus = 2867 },
	[35172] = { 4, bonus = 2867 },
	[35173] = { 4, bonus = 2867 },
	[35174] = { 4, bonus = 2925 },
	[35175] = { 4, bonus = 2867 },
	[35176] = { 4, bonus = 3015 },
	[35177] = { 4, bonus = 2867 },
	[35178] = { 4, bonus = 2867 },
	[35179] = { 4, bonus = 2953 },
	[35180] = { 2, bonus = 2867 },
	[35181] = { 1, 8, bonus = 2872 },
	[35182] = { 1, 8, bonus = 2889 },
	[35183] = { 1, 8, bonus = 2872 },
	[35184] = { 1, 8, bonus = 2872 },
	[35185] = { 1, 8, bonus = 2951 },
	[35290] = { 8, bonus = 3153 },
	[35291] = { 8, bonus = 3098 },
	[35292] = { 8, bonus = 3114 },
	[35317] = { 4, bonus = 3164 },
	[35319] = { 4, bonus = 3164 },
	[35359] = { 2, 4, bonus = 2859 },
	[37928] = { 4, bonus = 3164 },
	[37929] = { 4, bonus = 3164 },
}

-- A boss to know about: sourceNotes[name] = { short tag for the source line, a sentence for the tooltip }.
for k, v in pairs({
	["The Lurker Below"] = { "summoned", "Fished up from the Strange Pool on the platforms in Serpentshrine Cavern's middle: someone with Fishing casts into it until he bites." },
	["Yor"] = { "summoned", "Heroic Mana-Tombs only: freed from Nexus-Prince Shaffar's stasis chamber with Shaffar's Stasis Chamber Key (a Consortium quest at Revered, from Image of Commander Ameer) or The Eye of Haramad (at Exalted)." },
}) do if G.sourceNotes[k] == nil then G.sourceNotes[k] = v end end

-- Gear with only so many uses: charges[id] = uses.
-- npcs[name] = { creature, zone, x, y }: vendors and world bosses, flagged on the zone's world map when clicked
for k, v in pairs({
	["\"Slim\""] = { 19679, "Terokkar Forest", 0.392, 0.588 },
	["Aaron Hollman"] = { 19662, "Shattrath City", 0.641, 0.721 },
	["Aged Dalaran Wizard"] = { 18664, "Old Hillsbrad Foothills", 0, 0 },
	["Alchemist Gribble"] = { 18802, "Hellfire Peninsula", 0.538, 0.658 },
	["Aldraan"] = { 21485, "Nagrand", 0.429, 0.425 },
	["Almaador"] = { 21432, "Shattrath City", 0.51, 0.417 },
	["Alurmi"] = { 21643, "Tanaris", 0.636, 0.576 },
	["Andrion Darkspinner"] = { 22212, "Shattrath City", 0.668, 0.681 },
	["Anwehu"] = { 27667, "Shattrath City", 0.481, 0.43 },
	["Apothecary Antonivich"] = { 16588, "Hellfire Peninsula", 0.523, 0.365 },
	["Apprentice Darius"] = { 18255, "Deadwind Pass", 0.469, 0.754 },
	["Argent Quartermaster Hasana"] = { 10856, "Western Plaguelands", 0.266, 0.552 },
	["Argent Quartermaster Lightspark"] = { 10857, "Alterac Mountains", 0.789, 0.286 },
	["Arras"] = { 16713, "The Exodar", 0.613, 0.893 },
	["Arrond"] = { 19521, "Shadowmoon Valley", 0.559, 0.582 },
	["Banalash"] = { 989, "Swamp of Sorrows", 0.448, 0.566 },
	["Big Zokk Torquewrench"] = { 26352, "Blade's Edge Mountains", 0.961, 0.369 },
	["Bortega"] = { 20081, "Tanaris", 0.639, 0.575 },
	["Borto"] = { 19017, "Nagrand", 0.533, 0.719 },
	["Brave Stonehide"] = { 12793, "Orgrimmar", 0.375, 0.643 },
	["Captain Dirgehammer"] = { 12777, "Stormwind City", 0.76, 0.667 },
	["Captain O'Neal"] = { 24671, "Stormwind City", 0.743, 0.676 },
	["Captured Gnome"] = { 19383, "Zangarmarsh", 0.325, 0.481 },
	["Coreiel"] = { 21474, "Nagrand", 0.429, 0.424 },
	["Daga Ramba"] = { 19837, "Blade's Edge Mountains", 0.511, 0.578 },
	["Daggle Ironshaper"] = { 19351, "Terokkar Forest", 0.904, 0.816 },
	["Dalria"] = { 3954, "Stonetalon Mountains", 0.731, 0.076 },
	["Daniel Bartlett"] = { 4561, "Undercity", 0.64, 0.374 },
	["Darlia"] = { 16683, "Silvermoon City", 0.804, 0.51 },
	["Dealer Dunar"] = { 20194, "Netherstorm", 0.467, 0.566 },
	["Dealer Jadyan"] = { 19536, "Netherstorm", 0.44, 0.367 },
	["Dealer Sadaqat"] = { 20989, "Netherstorm", 0.432, 0.35 },
	["Dealer Senzik"] = { 19538, "Netherstorm", 0.446, 0.337 },
	["Dealer Tariq"] = { 20986, "Terokkar Forest", 0.395, 0.701 },
	["Deynna"] = { 16638, "Silvermoon City", 0.556, 0.51 },
	["Doom Lord Kazzak"] = { 18728, "Hellfire Peninsula", 0.633, 0.156 },
	["Doomwalker"] = { 17711, "Shadowmoon Valley", 0.726, 0.441 },
	["Egomis"] = { 16722, "The Exodar", 0.399, 0.402 },
	["Eiin"] = { 19213, "Shattrath City", 0.662, 0.693 },
	["Eldara Dawnrunner"] = { 25032, "Isle of Quel'Danas", 0.473, 0.308 },
	["Eralan"] = { 16268, "Ghostlands", 0.472, 0.343 },
	["Eriden"] = { 16670, "Silvermoon City", 0.803, 0.361 },
	["Ezekiel Graves"] = { 4585, "Undercity", 0.752, 0.512 },
	["Fahran Silentblade"] = { 3969, "Stonetalon Mountains", 0.747, 0.044 },
	["Fedryen Swiftspear"] = { 17904, "Zangarmarsh", 0.793, 0.637 },
	["Feera"] = { 16657, "The Exodar", 0.536, 0.908 },
	["G'eras"] = { 18525, "Shattrath City", 0.508, 0.423 },
	["Gerald Crawley"] = { 3090, "Redridge Mountains", 0.251, 0.411 },
	["Gidge Spellweaver"] = { 22213, "Shattrath City", 0.668, 0.688 },
	["Grella"] = { 23367, "Terokkar Forest", 0.643, 0.662 },
	["Grikkin Copperspring"] = { 25176, "Terokkar Forest", 0.082, 0.322 },
	["Haalrun"] = { 18005, "Zangarmarsh", 0.678, 0.479 },
	["Hula'mahi"] = { 3490, "Mulgore", 0.902, 0.045 },
	["Innkeeper Biribi"] = { 19296, "Terokkar Forest", 0.567, 0.533 },
	["Innkeeper Grilka"] = { 18957, "Terokkar Forest", 0.488, 0.45 },
	["Jasper Fel"] = { 1325, "Stormwind City", 0.803, 0.701 },
	["Jaysin Lanyda"] = { 3542, "Hillsbrad Foothills", 0.508, 0.59 },
	["Jessara Cordell"] = { 1318, "Stormwind City", 0.528, 0.743 },
	["Kalaen"] = { 18751, "Hellfire Peninsula", 0.568, 0.378 },
	["Kania"] = { 15419, "Silithus", 0.52, 0.397 },
	["Karaaz"] = { 20242, "Netherstorm", 0.436, 0.343 },
	["Karokka"] = { 19049, "Shattrath City", 0.451, 0.192 },
	["Kayri"] = { 26089, "Isle of Quel'Danas", 0.502, 0.398 },
	["Keena"] = { 2821, "Arathi Highlands", 0.741, 0.327 },
	["Khur Hornstriker"] = { 15175, "Silithus", 0.487, 0.37 },
	["Kithas"] = { 3346, "Orgrimmar", 0.539, 0.38 },
	["Koren"] = { 16388, "Karazhan", 0, 0 },
	["Krek Cragcrush"] = { 19342, "Terokkar Forest", 0.828, 0.578 },
	["Krixel Pinchwhistle"] = { 23396, "Blade's Edge Mountains", 0.961, 0.369 },
	["Kulwia"] = { 12043, "Stonetalon Mountains", 0.454, 0.593 },
	["Kyrai"] = { 3561, "Darnassus", 0.325, 0.197 },
	["Lady Palanseer"] = { 12792, "Orgrimmar", 0.37, 0.646 },
	["Lebowski"] = { 18775, "Hellfire Peninsula", 0.557, 0.656 },
	["Leeni \"Smiley\" Smalls"] = { 24392, "Blade's Edge Mountains", 0.961, 0.37 },
	["Leo Sarn"] = { 5758, "Silverpine Forest", 0.539, 0.822 },
	["Lieutenant Tristia"] = { 23446, "Stormwind City", 0.75, 0.682 },
	["Lilly"] = { 5757, "Silverpine Forest", 0.43, 0.508 },
	["Logistics Officer Ulrike"] = { 17657, "Hellfire Peninsula", 0.567, 0.626 },
	["Loolruna"] = { 19694, "Zangarmarsh", 0.685, 0.502 },
	["Lorelae Wintersong"] = { 12022, "Moonglade", 0.482, 0.401 },
	["Lyna"] = { 16635, "Silvermoon City", 0.702, 0.248 },
	["Madame Ruby"] = { 19663, "Shattrath City", 0.633, 0.71 },
	["Magus Zabraxis"] = { 16829, "Hellfire Peninsula", 0.539, 0.657 },
	["Mahir Redstroke"] = { 19239, "Shattrath City", 0.546, 0.829 },
	["Malissa"] = { 3135, "Deadwind Pass", 0.192, 0.389 },
	["Master Sergeant Biggins"] = { 12781, "Stormwind City", 0.752, 0.675 },
	["Mathar G'ochar"] = { 19015, "Nagrand", 0.57, 0.403 },
	["Meilosh"] = { 11557, "Moonglade", 0.327, 0.952 },
	["Micha Yance"] = { 2381, "Hillsbrad Foothills", 0.489, 0.55 },
	["Miles Sidney"] = { 28347, "Stormwind City", 0.744, 0.584 },
	["Mixie Farshot"] = { 19836, "Hellfire Peninsula", 0.611, 0.814 },
	["Mortog Steamhead"] = { 23373, "Zangarmarsh", 0.516, 0.354 },
	["Muheru the Weaver"] = { 19722, "Zangarmarsh", 0.405, 0.283 },
	["Mythrin'dir"] = { 4229, "Darnassus", 0.61, 0.177 },
	["Nakodu"] = { 21655, "Shattrath City", 0.62, 0.688 },
	["Nasmara Moonsong"] = { 22208, "Shattrath City", 0.665, 0.693 },
	["Nata Dawnstrider"] = { 3012, "Thunder Bluff", 0.45, 0.388 },
	["Neii"] = { 16767, "The Exodar", 0.647, 0.685 },
	["Noko Moonwhisper"] = { 20915, "Blade's Edge Mountains", 0.623, 0.404 },
	["Noraani"] = { 18006, "Zangarmarsh", 0.676, 0.479 },
	["Ogir"] = { 19014, "Nagrand", 0.553, 0.695 },
	["Okuno"] = { 23159, "Black Temple", 0, 0 },
	["Ontuvo"] = { 27666, "Shattrath City", 0.486, 0.409 },
	["Patrice Dwyer"] = { 3551, "Silverpine Forest", 0.429, 0.418 },
	["Paulsta'ats"] = { 23007, "Nagrand", 0.302, 0.571 },
	["Provisioner Nasela"] = { 20241, "Zangarmarsh", 0.424, 0.972 },
	["Qia"] = { 11189, "Winterspring", 0.612, 0.372 },
	["Quartermaster Endarin"] = { 19321, "Shattrath City", 0.477, 0.257 },
	["Quartermaster Enuril"] = { 19331, "Shattrath City", 0.605, 0.644 },
	["Quartermaster Miranda Breechlock"] = { 11536, "Eastern Plaguelands", 0.758, 0.541 },
	["Quartermaster Urgronn"] = { 17585, "Hellfire Peninsula", 0.549, 0.378 },
	["Rekkul"] = { 3334, "Orgrimmar", 0.421, 0.495 },
	["Rumpus"] = { 23145, "Shadowmoon Valley", 0.658, 0.856 },
	["Rungor"] = { 18960, "Terokkar Forest", 0.487, 0.46 },
	["Sab'aoth"] = { 22479, "Netherstorm", 0.664, 0.673 },
	["Samor Festivus"] = { 1457, "Wetlands", 0.105, 0.602 },
	["Sassa Weldwell"] = { 21113, "Zangarmarsh", 0.786, 0.006 },
	["Seer Janidi"] = { 18017, "Zangarmarsh", 0.324, 0.52 },
	["Sereth Duskbringer"] = { 25043, "Isle of Quel'Danas", 0.52, 0.344 },
	["Sergeant Kien"] = { 23447, "Orgrimmar", 0.367, 0.673 },
	["Sergeant Thunderhorn"] = { 14581, "Orgrimmar", 0.367, 0.673 },
	["Shaani"] = { 25950, "Isle of Quel'Danas", 0.515, 0.325 },
	["Sloan McCoy"] = { 1326, "Stormwind City", 0.786, 0.709 },
	["Sly Garrett"] = { 2622, "Stranglethorn Vale", 0.284, 0.768 },
	["Smith Hauthaa"] = { 25046, "Isle of Quel'Danas", 0.506, 0.408 },
	["Smudge Thunderwood"] = { 6779, "Alterac Mountains", 0.861, 0.796 },
	["Supply Officer Mills"] = { 19038, "Terokkar Forest", 0.557, 0.53 },
	["Tatiana"] = { 18774, "Hellfire Peninsula", 0.546, 0.637 },
	["Thaddeus Webb"] = { 4617, "Undercity", 0.624, 0.61 },
	["Tilli Thistlefuzz"] = { 5158, "Ironforge", 0.61, 0.44 },
	["Timothy Daniels"] = { 18019, "Zangarmarsh", 0.412, 0.287 },
	["Trader Narasu"] = { 20240, "Nagrand", 0.545, 0.751 },
	["Tynnus Venomsprout"] = { 5169, "Ironforge", 0.53, 0.137 },
	["Vaean"] = { 4228, "Darnassus", 0.586, 0.147 },
	["Vanteg"] = { 19013, "Zangarmarsh", 0.441, 0.958 },
	["Viggz Shinesparked"] = { 19661, "Shattrath City", 0.65, 0.698 },
	["Vixton Pinchwhistle"] = { 20278, "Tanaris", 0.516, 0.27 },
	["Xerintha Ravenoak"] = { 20916, "Blade's Edge Mountains", 0.625, 0.403 },
	["Yatheon"] = { 16782, "Silvermoon City", 0.756, 0.407 },
	["Ythyar"] = { 17518, "Karazhan", 0, 0 },
	["Zixil"] = { 3537, "Alterac Mountains", 0.533, 0.985 },
	["Zurai"] = { 18011, "Zangarmarsh", 0.853, 0.548 },
}) do if G.npcs[k] == nil then G.npcs[k] = v end end

for k, v in pairs({
}) do if G.charges[k] == nil then G.charges[k] = v end end

-- Raid drops you hand in for an item (tier tokens, Head of Onyxia): token = { items it can become }.
for k, v in pairs({
	[29753] = { 24544, 27711, 28130, 28140, 29012, 29019, 29050, 29056, 29087, 29091, 29096, 31379, 31413 }, -- Chestguard of the Fallen Defender
	[29754] = { 25831, 25997, 27469, 27702, 27879, 29029, 29033, 29038, 29045, 29062, 29066, 29071, 31396, 31613 }, -- Chestguard of the Fallen Champion
	[29755] = { 24552, 25856, 28334, 28964, 29077, 29082, 30200 }, -- Chestguard of the Fallen Hero
	[29756] = { 24556, 25857, 28335, 28968, 29080, 29085, 30188 }, -- Gloves of the Fallen Hero
	[29757] = { 25834, 26000, 27470, 27703, 27880, 29032, 29034, 29039, 29048, 29065, 29067, 29072, 31397, 31614 }, -- Gloves of the Fallen Champion
	[29758] = { 24549, 27707, 28126, 28136, 29017, 29020, 29055, 29057, 29090, 29092, 29097, 31375, 31409 }, -- Gloves of the Fallen Defender
	[29759] = { 24553, 25855, 28331, 28963, 29076, 29081, 30187 }, -- Helm of the Fallen Hero
	[29760] = { 25830, 25998, 27471, 27704, 27881, 29028, 29035, 29040, 29044, 29061, 29068, 29073, 31400, 31616 }, -- Helm of the Fallen Champion
	[29761] = { 24545, 27708, 28127, 28137, 29011, 29021, 29049, 29058, 29086, 29093, 29098, 31376, 31410 }, -- Helm of the Fallen Defender
	[29762] = { 24554, 25854, 28333, 28967, 29079, 29084, 30186 }, -- Pauldrons of the Fallen Hero
	[29763] = { 25832, 25999, 27473, 27706, 27883, 29031, 29037, 29043, 29047, 29064, 29070, 29075, 31407, 31619 }, -- Pauldrons of the Fallen Champion
	[29764] = { 24546, 27710, 28129, 28139, 29016, 29023, 29054, 29060, 29089, 29095, 29100, 31378, 31412 }, -- Pauldrons of the Fallen Defender
	[29765] = { 24555, 25858, 28332, 28966, 29078, 29083, 30201 }, -- Leggings of the Fallen Hero
	[29766] = { 25833, 26001, 27472, 27705, 27882, 29030, 29036, 29042, 29046, 29063, 29069, 29074, 31406, 31618 }, -- Leggings of the Fallen Champion
	[29767] = { 24547, 27709, 28128, 28138, 29015, 29022, 29053, 29059, 29088, 29094, 29099, 31377, 31411 }, -- Leggings of the Fallen Defender
	[30236] = { 30123, 30129, 30134, 30144, 30164, 30169, 30185, 31992, 32002, 32004, 32009, 32020, 32029, 32039 }, -- Chestguard of the Vanquished Champion
	[30237] = { 30113, 30118, 30150, 30159, 30216, 30222, 30231, 30486, 31972, 31991, 32019, 32038, 32060 }, -- Chestguard of the Vanquished Defender
	[30238] = { 30139, 30196, 30214, 31960, 31977, 31982, 32050 }, -- Chestguard of the Vanquished Hero
	[30239] = { 30124, 30130, 30135, 30145, 30165, 30170, 30189, 31993, 31998, 32005, 32010, 32021, 32030, 32040 }, -- Gloves of the Vanquished Champion
	[30240] = { 30114, 30119, 30151, 30160, 30217, 30223, 30232, 30487, 31967, 31987, 32015, 32034, 32056 }, -- Gloves of the Vanquished Defender
	[30241] = { 30140, 30205, 30211, 31961, 31973, 31981, 32049 }, -- Gloves of the Vanquished Hero
	[30242] = { 30125, 30131, 30136, 30146, 30166, 30171, 30190, 31997, 31999, 32006, 32011, 32022, 32031, 32041 }, -- Helm of the Vanquished Champion
	[30243] = { 30115, 30120, 30152, 30161, 30219, 30228, 30233, 30488, 31968, 31988, 32016, 32035, 32057 }, -- Helm of the Vanquished Defender
	[30244] = { 30141, 30206, 30212, 31962, 31974, 31980, 32048 }, -- Helm of the Vanquished Hero
	[30245] = { 30126, 30132, 30137, 30148, 30167, 30172, 30192, 31995, 32000, 32007, 32012, 32023, 32032, 32042 }, -- Leggings of the Vanquished Champion
	[30246] = { 30116, 30121, 30153, 30162, 30220, 30229, 30234, 30489, 31969, 31989, 32017, 32036, 32058 }, -- Leggings of the Vanquished Defender
	[30247] = { 30142, 30207, 30213, 31963, 31975, 31983, 32051 }, -- Leggings of the Vanquished Hero
	[30248] = { 30127, 30133, 30138, 30149, 30168, 30173, 30194, 31996, 32001, 32008, 32013, 32024, 32033, 32043 }, -- Pauldrons of the Vanquished Champion
	[30249] = { 30117, 30122, 30154, 30163, 30221, 30230, 30235, 30490, 31971, 31990, 32018, 32037, 32059 }, -- Pauldrons of the Vanquished Defender
	[30250] = { 30143, 30210, 30215, 31964, 31976, 31979, 32047 }, -- Pauldrons of the Vanquished Hero
	[31089] = { 30990, 30991, 30992, 31052, 31065, 31066, 31977, 31982, 31992, 32019, 32020, 32038, 32039 }, -- Chestguard of the Forgotten Conqueror
	[31090] = { 31028, 31041, 31042, 31043, 31057, 31972, 31991, 32002, 32050, 32060 }, -- Chestguard of the Forgotten Vanquisher
	[31091] = { 30486, 30975, 30976, 31004, 31016, 31017, 31018, 31960, 32004, 32009, 32029 }, -- Chestguard of the Forgotten Protector
	[31092] = { 30982, 30983, 30985, 31050, 31060, 31061, 31973, 31981, 31993, 32015, 32021, 32034, 32040 }, -- Gloves of the Forgotten Conqueror
	[31093] = { 31026, 31032, 31034, 31035, 31055, 31967, 31987, 31998, 32049, 32056 }, -- Gloves of the Forgotten Vanquisher
	[31094] = { 30487, 30969, 30970, 31001, 31007, 31008, 31011, 31961, 32005, 32010, 32030 }, -- Gloves of the Forgotten Protector
	[31095] = { 30488, 30972, 30974, 31003, 31012, 31014, 31015, 31962, 32006, 32011, 32031 }, -- Helm of the Forgotten Protector
	[31096] = { 31027, 31037, 31039, 31040, 31056, 31968, 31988, 31999, 32048, 32057 }, -- Helm of the Forgotten Vanquisher
	[31097] = { 30987, 30988, 30989, 31051, 31063, 31064, 31974, 31980, 31997, 32016, 32022, 32035, 32041 }, -- Helm of the Forgotten Conqueror
	[31098] = { 30993, 30994, 30995, 31053, 31067, 31068, 31975, 31983, 31995, 32017, 32023, 32036, 32042 }, -- Leggings of the Forgotten Conqueror
	[31099] = { 31029, 31044, 31045, 31046, 31058, 31969, 31989, 32000, 32051, 32058 }, -- Leggings of the Forgotten Vanquisher
	[31100] = { 30489, 30977, 30978, 31005, 31019, 31020, 31021, 31963, 32007, 32012, 32032 }, -- Leggings of the Forgotten Protector
	[31101] = { 30996, 30997, 30998, 31054, 31069, 31070, 31976, 31979, 31996, 32018, 32024, 32037, 32043 }, -- Pauldrons of the Forgotten Conqueror
	[31102] = { 31030, 31047, 31048, 31049, 31059, 31971, 31990, 32001, 32047, 32059 }, -- Pauldrons of the Forgotten Vanquisher
	[31103] = { 30490, 30979, 30980, 31006, 31022, 31023, 31024, 31964, 32008, 32013, 32033 }, -- Pauldrons of the Forgotten Protector
	[32385] = { 28790, 28791, 28792, 28793 }, -- Magtheridon's Head
	[32386] = { 28790, 28791, 28792, 28793 }, -- Magtheridon's Head
	[32405] = { 30007, 30015, 30017, 30018 }, -- Verdant Sphere
	[32459] = { 32649, 32757 }, -- Time-Phased Phylactery
	[34167] = { 34382 }, -- Legplates of the Holy Juggernaut
	[34169] = { 34384 }, -- Breeches of Natural Aggression
	[34170] = { 34386 }, -- Pantaloons of Calming Strife
	[34180] = { 34381 }, -- Felfury Legplates
	[34186] = { 34383 }, -- Chain Links of the Tumultuous Storm
	[34188] = { 34385 }, -- Leggings of the Immortal Night
	[34192] = { 34388 }, -- Pauldrons of Perseverance
	[34193] = { 34389 }, -- Spaulders of the Thalassian Savior
	[34195] = { 34392 }, -- Shoulderpads of Vehemence
	[34202] = { 34393 }, -- Shawl of Wonderment
	[34208] = { 34390 }, -- Equilibrium Epaulets
	[34209] = { 34391 }, -- Spaulders of Reclamation
	[34211] = { 34397 }, -- Harness of Carnal Instinct
	[34212] = { 34398 }, -- Sunglow Vest
	[34215] = { 34394 }, -- Warharness of Reckless Fury
	[34216] = { 34395 }, -- Heroic Judicator's Chestguard
	[34229] = { 34396 }, -- Garments of Serene Shores
	[34233] = { 34399 }, -- Robes of Faltered Light
	[34234] = { 34408 }, -- Shadowed Gauntlets of Paroxysm
	[34243] = { 34401 }, -- Helm of Burning Righteousness
	[34244] = { 34404 }, -- Duplicitous Guise
	[34245] = { 34403 }, -- Cover of Ursol the Wise
	[34332] = { 34402 }, -- Cowl of Gul'dan
	[34339] = { 34405 }, -- Cowl of Light's Purity
	[34342] = { 34406 }, -- Handguards of the Dawn
	[34345] = { 34400 }, -- Crown of Anasterian
	[34664] = { 34407, 34409 }, -- Sunmote
	[34848] = { 33883, 33889, 33901, 33904, 33910, 34431, 34432, 34433, 34434, 34435, 34436 }, -- Bracers of the Forgotten Conqueror
	[34851] = { 33813, 33876, 33894, 33897, 33906, 34437, 34438, 34439, 34441, 34442, 34443 }, -- Bracers of the Forgotten Protector
	[34852] = { 33881, 33887, 33893, 33913, 33917, 34444, 34445, 34446, 34447, 34448 }, -- Bracers of the Forgotten Vanquisher
	[34853] = { 33882, 33888, 33900, 33903, 33909, 34485, 34487, 34488, 34527, 34528, 34541 }, -- Belt of the Forgotten Conqueror
	[34854] = { 33811, 33877, 33895, 33898, 33907, 34542, 34543, 34545, 34546, 34547, 34549 }, -- Belt of the Forgotten Protector
	[34855] = { 33879, 33885, 33891, 33912, 33915, 34554, 34555, 34556, 34557, 34558 }, -- Belt of the Forgotten Vanquisher
	[34856] = { 33884, 33890, 33902, 33905, 33911, 34559, 34560, 34561, 34562, 34563, 34564 }, -- Boots of the Forgotten Conqueror
	[34857] = { 33812, 33878, 33896, 33899, 33908, 34565, 34566, 34567, 34568, 34569, 34570 }, -- Boots of the Forgotten Protector
	[34858] = { 33880, 33886, 33892, 33914, 33916, 34571, 34572, 34573, 34574, 34575 }, -- Boots of the Forgotten Vanquisher
}) do if G.tokens[k] == nil then G.tokens[k] = v end end
G.curatedTBC = {
	MAGE_ARCANE = {
		{ 24266 }, -- Spellstrike Hood
		{ 31104 }, -- Evoker's Helmet of Second Sight
		{ 28415 }, -- Hood of Oblivion
		{ 28193 }, -- Mana-Etched Crown
		{ 28804 }, -- Collar of Cho'gall
		{ 29986 }, -- Cowl of the Grand Engineer
		{ 33453 }, -- Hood of Hexing
		{ 32525 }, -- Cowl of the Illidari High Lord
		{ 34405 }, -- Helm of Arcane Purity
		{ 34340, 170 }, -- Dark Conjuror's Collar
		{ 27778 }, -- Spaulders of Oblivion
		{ 21869 }, -- Frozen Shadoweave Shoulders
		{ 30079 }, -- Illidari Shoulderpads
		{ 33489 }, -- Mantle of Ill Intent
		{ 32338 }, -- Blood-cursed Shoulderpads
		{ 30884 }, -- Hatefury Mantle
		{ 32587 }, -- Mantle of Nimble Thought
		{ 34393 }, -- Shoulderpads of Knowledge's Pursuit
		{ 34210 }, -- Amice of the Convoker
		{ 29341 }, -- Auchenai Anchorite's Robe
		{ 28232 }, -- Robe of Oblivion
		{ 31297 }, -- Robe of the Crimson Order
		{ 21871 }, -- Frozen Shadoweave Robe
		{ 30056 }, -- Robe of Hateful Echoes
		{ 30107 }, -- Vestments of the Sea-Witch
		{ 33317 }, -- Robe of Departed Spirits
		{ 32327 }, -- Robe of the Shadow Council
		{ 30913 }, -- Robes of Rhonin
		{ 34364 }, -- Sunfire Robe
		{ 34399 }, -- Robes of Ghostly Hatred
		{ 24250 }, -- Bracers of Havok
		{ 29918 }, -- Mindstorm Wristbands
		{ 32270 }, -- Focused Mana Bindings
		{ 30870 }, -- Cuffs of Devastation
		{ 32586 }, -- Bracers of Nimble Thought
		{ 29317 }, -- Tempest's Touch
		{ 30725 }, -- Anger-Spark Gloves
		{ 28780 }, -- Soul-Eater's Handwraps
		{ 28507 }, -- Handwraps of Flowing Thought
		{ 33586 }, -- Studious Wraps
		{ 34366 }, -- Sunfire Handwraps
		{ 34406 }, -- Gloves of Tyri's Power
		{ 34344 }, -- Handguards of Defiled Worlds
		{ 27843 }, -- Glyph-Lined Sash
		{ 24256 }, -- Girdle of Ruination
		{ 28799 }, -- Belt of Divine Inspiration
		{ 30064 }, -- Cord of Screaming Terrors
		{ 30038 }, -- Belt of Blasting
		{ 30888 }, -- Anetheron's Noose
		{ 32256, 124 }, -- Waistwrap of Infinity
		{ 30531 }, -- Breeches of the Occultist
		{ 30532 }, -- Kirin Tor Master's Trousers
		{ 24262 }, -- Spellstrike Pants
		{ 28594 }, -- Trial-Fire Trousers
		{ 30734 }, -- Leggings of the Seventh Circle
		{ 29972 }, -- Trousers of the Astromancer
		{ 33584 }, -- Pantaloons of Arcane Annihilation
		{ 32367 }, -- Leggings of Devastation
		{ 30916 }, -- Leggings of Channeled Elements
		{ 34386 }, -- Pantaloons of Growing Strife
		{ 34181 }, -- Leggings of Calamity
		{ 28406 }, -- Sigil-Laced Boots
		{ 28179 }, -- Shattrath Jumpers
		{ 21870 }, -- Frozen Shadoweave Boots
		{ 28585 }, -- Ruby Slippers
		{ 28517 }, -- Boots of Foretelling
		{ 30067 }, -- Velvet Boots of the Guardian
		{ 30050 }, -- Boots of the Shifting Nightmare
		{ 33357 }, -- Footpads of Madness
		{ 32239 }, -- Slippers of the Seacaller
		{ 31692 }, -- Natasha's Ember Necklace
		{ 28134 }, -- Brooch of Heightened Potential
		{ 28245 }, -- Pendant of Dominance
		{ 24116 }, -- Eye of the Night
		{ 30666 }, -- Ritssyn's Lost Pendant
		{ 30015 }, -- The Sun King's Talisman
		{ 32349 }, -- Translucent Spellthread Necklace
		{ 33466 }, -- Loop of Cursed Bones
		{ 34359 }, -- Pendant of Sunfire
		{ 34204 }, -- Amulet of Unfettered Magics
		{ 24252 }, -- Cloak of the Black Void
		{ 28570 }, -- Shadow-Cloak of Dalaran
		{ 28766 }, -- Ruby Drape of the Mysticant
		{ 29992 }, -- Royal Cloak of the Sunstriders
		{ 32331 }, -- Cloak of the Illidari Council
		{ 33591 }, -- Shadowcaster's Drape
		{ 32524 }, -- Shroud of the Highborne
		{ 32590 }, -- Nethervoid Cloak
		{ 34242 }, -- Tattered Cape of Antonidas
		{ 31075 }, -- Evoker's Mark of the Redemption
		{ 29126 }, -- Seer's Signet
		{ 29352 }, -- Cobalt Band of Tyrigosa
		{ 31290 }, -- Band of Dominion
		{ 28753 }, -- Ring of Recurrence
		{ 28793 }, -- Band of Crimson Fury
		{ 29287 }, -- Violet Signet of the Archmage
		{ 29922 }, -- Band of Al'ar
		{ 30109 }, -- Ring of Endless Coils
		{ 29305 }, -- Band of the Eternal Sage
		{ 33497 }, -- Mana Attuned Band
		{ 32247 }, -- Ring of Captured Storms
		{ 32528 }, -- Blessed Band of Karabor
		{ 34362 }, -- Loop of Forged Power
		{ 29370, 72 }, -- Icon of the Silver Crescent
		{ 27683, 66 }, -- Quagmirran's Eye
		{ 28789 }, -- Eye of Magtheridon
		{ 34470, 75 }, -- Timbal's Focusing Crystal
		{ 32483, 104 }, -- The Skull of Gul'dan
		{ 33829, 106 }, -- Hex Shrunken Head
		{ 34429, 112 }, -- Shifting Naaru Sliver
		{ 27543 }, -- Starlight Dagger
		{ 23554 }, -- Eternium Runed Blade
		{ 28770 }, -- Nathrezim Mindblade
		{ 30723 }, -- Talon of the Tempest
		{ 33354 }, -- Wub's Cursed Hexblade
		{ 33494 }, -- Amani Divining Staff
		{ 32237 }, -- The Maelstrom's Fury
		{ 32374, 380 }, -- Zhar'doom, Greatstaff of the Devourer
		{ 34895 }, -- Scryer's Blade of Focus
		{ 34182 }, -- Grand Magister's Staff of Torrents
		{ 34336, 360 }, -- Sunflare
		{ 29330 }, -- The Saga of Terokk
		{ 29272 }, -- Orb of the Soul-Eater
		{ 33334 }, -- Fetish of the Primal Gods
		{ 32361 }, -- Blind-Seers Icon
		{ 30872 }, -- Chronicle of Dark Secrets
		{ 34179, 100 }, -- Heart of the Pit
		{ 30859 }, -- Wand of the Seer
		{ 29350 }, -- The Black Stalk
		{ 29982 }, -- Wand of the Forgotten Star
		{ 33192 }, -- Carved Witch Doctor's Stick
		{ 32343 }, -- Wand of Prismatic Focus
		{ 34347 }, -- Wand of the Demonsoul
		{ 28278 }, -- Incanter's Cowl
		{ 29076 }, -- Collar of the Aldor
		{ 27796 }, -- Mana-Etched Spaulders
		{ 27994 }, -- Mantle of Three Terrors
		{ 29079 }, -- Pauldrons of the Aldor
		{ 28602 }, -- Robe of the Elder Scribes
		{ 21848 }, -- Spellfire Robe
		{ 29077 }, -- Vestments of the Aldor
		{ 30196 }, -- Robes of Tirisfal
		{ 29240 }, -- Bands of Negation
		{ 27462 }, -- Crimson Bracers of Gloom
		{ 28515 }, -- Bands of Nefarious Deeds
		{ 34447 }, -- Bracers of the Tempest
		{ 21847 }, -- Spellfire Gloves
		{ 29080 }, -- Gloves of the Aldor
		{ 30205 }, -- Gloves of Tirisfal
		{ 31055 }, -- Gloves of the Tempest
		{ 30673 }, -- Inferno Waist Cord
		{ 21846 }, -- Spellfire Belt
		{ 29078 }, -- Legwraps of the Aldor
		{ 30207 }, -- Leggings of Tirisfal
		{ 31058 }, -- Leggings of the Tempest
		{ 30037 }, -- Boots of Blasting
		{ 34574 }, -- Boots of the Tempest
		{ 28530 }, -- Brooch of Unquenchable Fury
		{ 28762 }, -- Adornment of Stolen Souls
		{ 28785, 70 }, -- The Lightning Capacitor
		{ 30626, 85 }, -- Sextant of Unstable Currents
		{ 30720, 90 }, -- Serpent-Coil Braid
		{ 32488, 95 }, -- Ashtongue Talisman of Insight
		{ 28802 }, -- Bloodmaw Magus-Blade
		{ 29988 }, -- The Nexus Key
		{ 30095 }, -- Fang of the Leviathan
		{ 30910 }, -- Tempest of Chaos
		{ 29270 }, -- Flametongue Seal
		{ 28734 }, -- Jewel of Infinite Possibilities
		{ 29271 }, -- Talisman of Kalecgos
		{ 30049 }, -- Fathomstone
		{ 28673 }, -- Tirisfal Wand of Ascendancy
		{ 28783 }, -- Eredar Wand of Obliteration
		{ 30206, 175 }, -- Cowl of Tirisfal
		{ 30210, 140 }, -- Mantle of Tirisfal
		{ 34557, 128 }, -- Belt of the Tempest
		{ 31056 }, -- Cowl of the Tempest
		{ 31059 }, -- Mantle of the Tempest
		{ 31057 }, -- Robes of the Tempest
		{ 34232 }, -- Fel Conquerer Raiments
		{ 32527 }, -- Ring of Ancient Knowledge
		{ 34230 }, -- Ring of Omnipotence
	},
	MAGE_FIRE = {
		{ 24266 }, -- Spellstrike Hood
		{ 31104 }, -- Evoker's Helmet of Second Sight
		{ 28415 }, -- Hood of Oblivion
		{ 28193 }, -- Mana-Etched Crown
		{ 28804 }, -- Collar of Cho'gall
		{ 29986 }, -- Cowl of the Grand Engineer
		{ 33453 }, -- Hood of Hexing
		{ 32525 }, -- Cowl of the Illidari High Lord
		{ 34405 }, -- Helm of Arcane Purity
		{ 34340, 170 }, -- Dark Conjuror's Collar
		{ 27778 }, -- Spaulders of Oblivion
		{ 21869 }, -- Frozen Shadoweave Shoulders
		{ 30079 }, -- Illidari Shoulderpads
		{ 33489 }, -- Mantle of Ill Intent
		{ 32338 }, -- Blood-cursed Shoulderpads
		{ 30884 }, -- Hatefury Mantle
		{ 32587 }, -- Mantle of Nimble Thought
		{ 34393 }, -- Shoulderpads of Knowledge's Pursuit
		{ 34210 }, -- Amice of the Convoker
		{ 29341 }, -- Auchenai Anchorite's Robe
		{ 28232 }, -- Robe of Oblivion
		{ 31297 }, -- Robe of the Crimson Order
		{ 21871 }, -- Frozen Shadoweave Robe
		{ 30056 }, -- Robe of Hateful Echoes
		{ 30107 }, -- Vestments of the Sea-Witch
		{ 33317 }, -- Robe of Departed Spirits
		{ 32327 }, -- Robe of the Shadow Council
		{ 30913 }, -- Robes of Rhonin
		{ 34364 }, -- Sunfire Robe
		{ 34399 }, -- Robes of Ghostly Hatred
		{ 24250 }, -- Bracers of Havok
		{ 29918 }, -- Mindstorm Wristbands
		{ 32270 }, -- Focused Mana Bindings
		{ 30870 }, -- Cuffs of Devastation
		{ 32586 }, -- Bracers of Nimble Thought
		{ 29317 }, -- Tempest's Touch
		{ 30725 }, -- Anger-Spark Gloves
		{ 28780 }, -- Soul-Eater's Handwraps
		{ 28507 }, -- Handwraps of Flowing Thought
		{ 33586 }, -- Studious Wraps
		{ 34366 }, -- Sunfire Handwraps
		{ 34406 }, -- Gloves of Tyri's Power
		{ 34344 }, -- Handguards of Defiled Worlds
		{ 27843 }, -- Glyph-Lined Sash
		{ 24256 }, -- Girdle of Ruination
		{ 28799 }, -- Belt of Divine Inspiration
		{ 30064 }, -- Cord of Screaming Terrors
		{ 30038 }, -- Belt of Blasting
		{ 30888 }, -- Anetheron's Noose
		{ 32256, 124 }, -- Waistwrap of Infinity
		{ 30531 }, -- Breeches of the Occultist
		{ 30532 }, -- Kirin Tor Master's Trousers
		{ 24262 }, -- Spellstrike Pants
		{ 28594 }, -- Trial-Fire Trousers
		{ 30734 }, -- Leggings of the Seventh Circle
		{ 29972 }, -- Trousers of the Astromancer
		{ 33584 }, -- Pantaloons of Arcane Annihilation
		{ 32367 }, -- Leggings of Devastation
		{ 30916 }, -- Leggings of Channeled Elements
		{ 34386 }, -- Pantaloons of Growing Strife
		{ 34181 }, -- Leggings of Calamity
		{ 28406 }, -- Sigil-Laced Boots
		{ 28179 }, -- Shattrath Jumpers
		{ 21870 }, -- Frozen Shadoweave Boots
		{ 28585 }, -- Ruby Slippers
		{ 28517 }, -- Boots of Foretelling
		{ 30067 }, -- Velvet Boots of the Guardian
		{ 30050 }, -- Boots of the Shifting Nightmare
		{ 33357 }, -- Footpads of Madness
		{ 32239 }, -- Slippers of the Seacaller
		{ 31692 }, -- Natasha's Ember Necklace
		{ 28134 }, -- Brooch of Heightened Potential
		{ 28245 }, -- Pendant of Dominance
		{ 24116 }, -- Eye of the Night
		{ 30666 }, -- Ritssyn's Lost Pendant
		{ 30015 }, -- The Sun King's Talisman
		{ 32349 }, -- Translucent Spellthread Necklace
		{ 33466 }, -- Loop of Cursed Bones
		{ 34359 }, -- Pendant of Sunfire
		{ 34204 }, -- Amulet of Unfettered Magics
		{ 24252 }, -- Cloak of the Black Void
		{ 28570 }, -- Shadow-Cloak of Dalaran
		{ 28766 }, -- Ruby Drape of the Mysticant
		{ 29992 }, -- Royal Cloak of the Sunstriders
		{ 32331 }, -- Cloak of the Illidari Council
		{ 33591 }, -- Shadowcaster's Drape
		{ 32524 }, -- Shroud of the Highborne
		{ 32590 }, -- Nethervoid Cloak
		{ 34242 }, -- Tattered Cape of Antonidas
		{ 31075 }, -- Evoker's Mark of the Redemption
		{ 29126 }, -- Seer's Signet
		{ 29352 }, -- Cobalt Band of Tyrigosa
		{ 31290 }, -- Band of Dominion
		{ 28753 }, -- Ring of Recurrence
		{ 28793 }, -- Band of Crimson Fury
		{ 29287 }, -- Violet Signet of the Archmage
		{ 29922 }, -- Band of Al'ar
		{ 30109 }, -- Ring of Endless Coils
		{ 29305 }, -- Band of the Eternal Sage
		{ 33497 }, -- Mana Attuned Band
		{ 32247 }, -- Ring of Captured Storms
		{ 32528 }, -- Blessed Band of Karabor
		{ 34362 }, -- Loop of Forged Power
		{ 29370, 72 }, -- Icon of the Silver Crescent
		{ 27683, 66 }, -- Quagmirran's Eye
		{ 28789 }, -- Eye of Magtheridon
		{ 34470, 75 }, -- Timbal's Focusing Crystal
		{ 32483, 104 }, -- The Skull of Gul'dan
		{ 33829, 106 }, -- Hex Shrunken Head
		{ 34429, 112 }, -- Shifting Naaru Sliver
		{ 27543 }, -- Starlight Dagger
		{ 23554 }, -- Eternium Runed Blade
		{ 28770 }, -- Nathrezim Mindblade
		{ 30723 }, -- Talon of the Tempest
		{ 33354 }, -- Wub's Cursed Hexblade
		{ 33494 }, -- Amani Divining Staff
		{ 32237 }, -- The Maelstrom's Fury
		{ 32374, 380 }, -- Zhar'doom, Greatstaff of the Devourer
		{ 34895 }, -- Scryer's Blade of Focus
		{ 34182 }, -- Grand Magister's Staff of Torrents
		{ 34336, 360 }, -- Sunflare
		{ 29330 }, -- The Saga of Terokk
		{ 29272 }, -- Orb of the Soul-Eater
		{ 33334 }, -- Fetish of the Primal Gods
		{ 32361 }, -- Blind-Seers Icon
		{ 30872 }, -- Chronicle of Dark Secrets
		{ 34179, 100 }, -- Heart of the Pit
		{ 30859 }, -- Wand of the Seer
		{ 29350 }, -- The Black Stalk
		{ 29982 }, -- Wand of the Forgotten Star
		{ 33192 }, -- Carved Witch Doctor's Stick
		{ 32343 }, -- Wand of Prismatic Focus
		{ 34347 }, -- Wand of the Demonsoul
		{ 28278 }, -- Incanter's Cowl
		{ 29076 }, -- Collar of the Aldor
		{ 27796 }, -- Mana-Etched Spaulders
		{ 27994 }, -- Mantle of Three Terrors
		{ 29079 }, -- Pauldrons of the Aldor
		{ 28602 }, -- Robe of the Elder Scribes
		{ 21848 }, -- Spellfire Robe
		{ 29077 }, -- Vestments of the Aldor
		{ 30196 }, -- Robes of Tirisfal
		{ 29240 }, -- Bands of Negation
		{ 27462 }, -- Crimson Bracers of Gloom
		{ 28515 }, -- Bands of Nefarious Deeds
		{ 34447 }, -- Bracers of the Tempest
		{ 21847 }, -- Spellfire Gloves
		{ 29080 }, -- Gloves of the Aldor
		{ 30205 }, -- Gloves of Tirisfal
		{ 31055 }, -- Gloves of the Tempest
		{ 30673 }, -- Inferno Waist Cord
		{ 21846 }, -- Spellfire Belt
		{ 29078 }, -- Legwraps of the Aldor
		{ 30207 }, -- Leggings of Tirisfal
		{ 31058 }, -- Leggings of the Tempest
		{ 30037 }, -- Boots of Blasting
		{ 34574 }, -- Boots of the Tempest
		{ 28530 }, -- Brooch of Unquenchable Fury
		{ 28762 }, -- Adornment of Stolen Souls
		{ 28785, 70 }, -- The Lightning Capacitor
		{ 30626, 85 }, -- Sextant of Unstable Currents
		{ 30720, 90 }, -- Serpent-Coil Braid
		{ 32488, 95 }, -- Ashtongue Talisman of Insight
		{ 28802 }, -- Bloodmaw Magus-Blade
		{ 29988 }, -- The Nexus Key
		{ 30095 }, -- Fang of the Leviathan
		{ 30910 }, -- Tempest of Chaos
		{ 29270 }, -- Flametongue Seal
		{ 28734 }, -- Jewel of Infinite Possibilities
		{ 29271 }, -- Talisman of Kalecgos
		{ 30049 }, -- Fathomstone
		{ 28673 }, -- Tirisfal Wand of Ascendancy
		{ 28783 }, -- Eredar Wand of Obliteration
		{ 31056, 169 }, -- Cowl of the Tempest
		{ 31059, 140 }, -- Mantle of the Tempest
		{ 31057, 165 }, -- Robes of the Tempest
		{ 34232, 182 }, -- Fel Conquerer Raiments
		{ 34557, 128 }, -- Belt of the Tempest
		{ 32527, 95 }, -- Ring of Ancient Knowledge
		{ 34230, 100 }, -- Ring of Omnipotence
		{ 30206 }, -- Cowl of Tirisfal
		{ 30210 }, -- Mantle of Tirisfal
	},
	MAGE_FROST = {
		{ 24266 }, -- Spellstrike Hood
		{ 31104 }, -- Evoker's Helmet of Second Sight
		{ 28415 }, -- Hood of Oblivion
		{ 28193 }, -- Mana-Etched Crown
		{ 28804 }, -- Collar of Cho'gall
		{ 29986 }, -- Cowl of the Grand Engineer
		{ 33453 }, -- Hood of Hexing
		{ 32525 }, -- Cowl of the Illidari High Lord
		{ 34405 }, -- Helm of Arcane Purity
		{ 34340, 170 }, -- Dark Conjuror's Collar
		{ 27778 }, -- Spaulders of Oblivion
		{ 21869 }, -- Frozen Shadoweave Shoulders
		{ 30079 }, -- Illidari Shoulderpads
		{ 33489 }, -- Mantle of Ill Intent
		{ 32338 }, -- Blood-cursed Shoulderpads
		{ 30884 }, -- Hatefury Mantle
		{ 32587 }, -- Mantle of Nimble Thought
		{ 34393 }, -- Shoulderpads of Knowledge's Pursuit
		{ 34210 }, -- Amice of the Convoker
		{ 29341 }, -- Auchenai Anchorite's Robe
		{ 28232 }, -- Robe of Oblivion
		{ 31297 }, -- Robe of the Crimson Order
		{ 21871 }, -- Frozen Shadoweave Robe
		{ 30056 }, -- Robe of Hateful Echoes
		{ 30107 }, -- Vestments of the Sea-Witch
		{ 33317 }, -- Robe of Departed Spirits
		{ 32327 }, -- Robe of the Shadow Council
		{ 30913 }, -- Robes of Rhonin
		{ 34364 }, -- Sunfire Robe
		{ 34399 }, -- Robes of Ghostly Hatred
		{ 24250 }, -- Bracers of Havok
		{ 29918 }, -- Mindstorm Wristbands
		{ 32270 }, -- Focused Mana Bindings
		{ 30870 }, -- Cuffs of Devastation
		{ 32586 }, -- Bracers of Nimble Thought
		{ 29317 }, -- Tempest's Touch
		{ 30725 }, -- Anger-Spark Gloves
		{ 28780 }, -- Soul-Eater's Handwraps
		{ 28507 }, -- Handwraps of Flowing Thought
		{ 33586 }, -- Studious Wraps
		{ 34366 }, -- Sunfire Handwraps
		{ 34406 }, -- Gloves of Tyri's Power
		{ 34344 }, -- Handguards of Defiled Worlds
		{ 27843 }, -- Glyph-Lined Sash
		{ 24256 }, -- Girdle of Ruination
		{ 28799 }, -- Belt of Divine Inspiration
		{ 30064 }, -- Cord of Screaming Terrors
		{ 30038 }, -- Belt of Blasting
		{ 30888 }, -- Anetheron's Noose
		{ 32256, 124 }, -- Waistwrap of Infinity
		{ 30531 }, -- Breeches of the Occultist
		{ 30532 }, -- Kirin Tor Master's Trousers
		{ 24262 }, -- Spellstrike Pants
		{ 28594 }, -- Trial-Fire Trousers
		{ 30734 }, -- Leggings of the Seventh Circle
		{ 29972 }, -- Trousers of the Astromancer
		{ 33584 }, -- Pantaloons of Arcane Annihilation
		{ 32367 }, -- Leggings of Devastation
		{ 30916 }, -- Leggings of Channeled Elements
		{ 34386 }, -- Pantaloons of Growing Strife
		{ 34181 }, -- Leggings of Calamity
		{ 28406 }, -- Sigil-Laced Boots
		{ 28179 }, -- Shattrath Jumpers
		{ 21870 }, -- Frozen Shadoweave Boots
		{ 28585 }, -- Ruby Slippers
		{ 28517 }, -- Boots of Foretelling
		{ 30067 }, -- Velvet Boots of the Guardian
		{ 30050 }, -- Boots of the Shifting Nightmare
		{ 33357 }, -- Footpads of Madness
		{ 32239 }, -- Slippers of the Seacaller
		{ 31692 }, -- Natasha's Ember Necklace
		{ 28134 }, -- Brooch of Heightened Potential
		{ 28245 }, -- Pendant of Dominance
		{ 24116 }, -- Eye of the Night
		{ 30666 }, -- Ritssyn's Lost Pendant
		{ 30015 }, -- The Sun King's Talisman
		{ 32349 }, -- Translucent Spellthread Necklace
		{ 33466 }, -- Loop of Cursed Bones
		{ 34359 }, -- Pendant of Sunfire
		{ 34204 }, -- Amulet of Unfettered Magics
		{ 24252 }, -- Cloak of the Black Void
		{ 28570 }, -- Shadow-Cloak of Dalaran
		{ 28766 }, -- Ruby Drape of the Mysticant
		{ 29992 }, -- Royal Cloak of the Sunstriders
		{ 32331 }, -- Cloak of the Illidari Council
		{ 33591 }, -- Shadowcaster's Drape
		{ 32524 }, -- Shroud of the Highborne
		{ 32590 }, -- Nethervoid Cloak
		{ 34242 }, -- Tattered Cape of Antonidas
		{ 31075 }, -- Evoker's Mark of the Redemption
		{ 29126 }, -- Seer's Signet
		{ 29352 }, -- Cobalt Band of Tyrigosa
		{ 31290 }, -- Band of Dominion
		{ 28753 }, -- Ring of Recurrence
		{ 28793 }, -- Band of Crimson Fury
		{ 29287 }, -- Violet Signet of the Archmage
		{ 29922 }, -- Band of Al'ar
		{ 30109 }, -- Ring of Endless Coils
		{ 29305 }, -- Band of the Eternal Sage
		{ 33497 }, -- Mana Attuned Band
		{ 32247 }, -- Ring of Captured Storms
		{ 32528 }, -- Blessed Band of Karabor
		{ 34362 }, -- Loop of Forged Power
		{ 29370, 72 }, -- Icon of the Silver Crescent
		{ 27683, 66 }, -- Quagmirran's Eye
		{ 28789 }, -- Eye of Magtheridon
		{ 34470, 75 }, -- Timbal's Focusing Crystal
		{ 32483, 104 }, -- The Skull of Gul'dan
		{ 33829, 106 }, -- Hex Shrunken Head
		{ 34429, 112 }, -- Shifting Naaru Sliver
		{ 27543 }, -- Starlight Dagger
		{ 23554 }, -- Eternium Runed Blade
		{ 28770 }, -- Nathrezim Mindblade
		{ 30723 }, -- Talon of the Tempest
		{ 33354 }, -- Wub's Cursed Hexblade
		{ 33494 }, -- Amani Divining Staff
		{ 32237 }, -- The Maelstrom's Fury
		{ 32374, 380 }, -- Zhar'doom, Greatstaff of the Devourer
		{ 34895 }, -- Scryer's Blade of Focus
		{ 34182 }, -- Grand Magister's Staff of Torrents
		{ 34336, 360 }, -- Sunflare
		{ 29330 }, -- The Saga of Terokk
		{ 29272 }, -- Orb of the Soul-Eater
		{ 33334 }, -- Fetish of the Primal Gods
		{ 32361 }, -- Blind-Seers Icon
		{ 30872 }, -- Chronicle of Dark Secrets
		{ 34179, 100 }, -- Heart of the Pit
		{ 30859 }, -- Wand of the Seer
		{ 29350 }, -- The Black Stalk
		{ 29982 }, -- Wand of the Forgotten Star
		{ 33192 }, -- Carved Witch Doctor's Stick
		{ 32343 }, -- Wand of Prismatic Focus
		{ 34347 }, -- Wand of the Demonsoul
		{ 28278 }, -- Incanter's Cowl
		{ 29076 }, -- Collar of the Aldor
		{ 27796 }, -- Mana-Etched Spaulders
		{ 27994 }, -- Mantle of Three Terrors
		{ 29079 }, -- Pauldrons of the Aldor
		{ 28602 }, -- Robe of the Elder Scribes
		{ 21848 }, -- Spellfire Robe
		{ 29077 }, -- Vestments of the Aldor
		{ 30196 }, -- Robes of Tirisfal
		{ 29240 }, -- Bands of Negation
		{ 27462 }, -- Crimson Bracers of Gloom
		{ 28515 }, -- Bands of Nefarious Deeds
		{ 34447 }, -- Bracers of the Tempest
		{ 21847 }, -- Spellfire Gloves
		{ 29080 }, -- Gloves of the Aldor
		{ 30205 }, -- Gloves of Tirisfal
		{ 31055 }, -- Gloves of the Tempest
		{ 30673 }, -- Inferno Waist Cord
		{ 21846 }, -- Spellfire Belt
		{ 29078 }, -- Legwraps of the Aldor
		{ 30207 }, -- Leggings of Tirisfal
		{ 31058 }, -- Leggings of the Tempest
		{ 30037 }, -- Boots of Blasting
		{ 34574 }, -- Boots of the Tempest
		{ 28530 }, -- Brooch of Unquenchable Fury
		{ 28762 }, -- Adornment of Stolen Souls
		{ 28785, 70 }, -- The Lightning Capacitor
		{ 30626, 85 }, -- Sextant of Unstable Currents
		{ 30720, 90 }, -- Serpent-Coil Braid
		{ 32488, 95 }, -- Ashtongue Talisman of Insight
		{ 28802 }, -- Bloodmaw Magus-Blade
		{ 29988 }, -- The Nexus Key
		{ 30095 }, -- Fang of the Leviathan
		{ 30910 }, -- Tempest of Chaos
		{ 29270 }, -- Flametongue Seal
		{ 28734 }, -- Jewel of Infinite Possibilities
		{ 29271 }, -- Talisman of Kalecgos
		{ 30049 }, -- Fathomstone
		{ 28673 }, -- Tirisfal Wand of Ascendancy
		{ 28783 }, -- Eredar Wand of Obliteration
		{ 30206, 175 }, -- Cowl of Tirisfal
		{ 30210, 140 }, -- Mantle of Tirisfal
		{ 34557, 128 }, -- Belt of the Tempest
		{ 31056 }, -- Cowl of the Tempest
		{ 31059 }, -- Mantle of the Tempest
		{ 31057 }, -- Robes of the Tempest
		{ 34232 }, -- Fel Conquerer Raiments
		{ 32527 }, -- Ring of Ancient Knowledge
		{ 34230 }, -- Ring of Omnipotence
	},
	ROGUE_SWORDS = {
		{ 28182 }, -- Helm of the Claw
		{ 28224 }, -- Wastewalker Helm
		{ 32087 }, -- Mask of the Deceiver
		{ 29044 }, -- Netherblade Facemask
		{ 30146 }, -- Deathmantle Helm
		{ 31027 }, -- Slayer's Helm
		{ 32235 }, -- Cursed Vision of Sargeras
		{ 34244 }, -- Duplicitous Guise
		{ 29381 }, -- Choker of Vile Intent
		{ 30017 }, -- Telonicus's Pendant of Mayhem
		{ 30022 }, -- Pendant of the Perilous
		{ 32260 }, -- Choker of Endless Nightmares
		{ 34177 }, -- Clutch of Demise
		{ 34358 }, -- Hard Khorium Choker
		{ 27797 }, -- Wastewalker Shoulderpads
		{ 29047 }, -- Netherblade Shoulderpads
		{ 30149 }, -- Deathmantle Shoulderpads
		{ 30055 }, -- Shoulderpads of the Stranger
		{ 31030, 195 }, -- Slayer's Shoulderpads
		{ 24259 }, -- Vengeance Wrap
		{ 27878 }, -- Auchenai Death Shroud
		{ 28672 }, -- Drape of the Dark Reavers
		{ 29994 }, -- Thalassian Wildercloak
		{ 33590 }, -- Cloak of Fiends
		{ 32323 }, -- Shadowmoon Destroyer's Drape
		{ 34241 }, -- Cloak of Unforgivable Sin
		{ 29525 }, -- Primalstrike Vest
		{ 28264 }, -- Wastewalker Tunic
		{ 30730 }, -- Terrorweave Tunic
		{ 29045 }, -- Netherblade Chestpiece
		{ 30144 }, -- Deathmantle Chestguard
		{ 30101 }, -- Bloodsea Brigand's Vest
		{ 31028 }, -- Slayer's Chestguard
		{ 34211 }, -- Harness of Carnal Instinct
		{ 34397 }, -- Bladed Chaos Tunic
		{ 29246 }, -- Nightfall Wristguards
		{ 29527 }, -- Primalstrike Bracers
		{ 28514 }, -- Bracers of Maliciousness
		{ 32580 }, -- Swiftstrike Bracers
		{ 29966 }, -- Vambraces of Ending
		{ 32324 }, -- Insidious Bands
		{ 34448 }, -- Slayer's Bracers
		{ 27531 }, -- Wastewalker Gloves
		{ 29048 }, -- Netherblade Gloves
		{ 30145 }, -- Deathmantle Handguards
		{ 31026 }, -- Slayer's Handguards
		{ 34234 }, -- Shadowed Gauntlets of Paroxysm
		{ 34370 }, -- Gloves of Immortal Dusk
		{ 29526 }, -- Primalstrike Belt
		{ 29247 }, -- Girdle of the Deathdealer
		{ 28750 }, -- Girdle of Treachery
		{ 30106 }, -- Belt of One-Hundred Deaths
		{ 30040 }, -- Belt of Deep Shadow
		{ 34558 }, -- Slayer's Belt
		{ 30538 }, -- Midnight Legguards
		{ 28741 }, -- Skulker's Greaves
		{ 29046 }, -- Netherblade Breeches
		{ 30148 }, -- Deathmantle Legguards
		{ 31029 }, -- Slayer's Legguards
		{ 34188 }, -- Leggings of the Immortal Night
		{ 28545 }, -- Edgewalker Longboots
		{ 25686 }, -- Fel Leather Boots
		{ 30039 }, -- Boots of Utter Darkness
		{ 33222 }, -- Nyn'jah's Tabi Boots
		{ 32366 }, -- Shadowmaster's Boots
		{ 34575 }, -- Slayer's Boots
		{ 27761 }, -- Ring of the Shadow Deeps
		{ 30834 }, -- Shapeshifter's Signet
		{ 31920 }, -- Shaffar's Band of Brutality
		{ 30738 }, -- Ring of Reciprocity
		{ 28649 }, -- Garona's Signet Ring
		{ 28757 }, -- Ring of a Thousand Marks
		{ 29283 }, -- Violet Signet of the Master Assassin
		{ 29997 }, -- Band of the Ranger-General
		{ 30052 }, -- Ring of Lethality
		{ 32266 }, -- Ring of Deceitful Intent
		{ 29301 }, -- Band of the Eternal Champion
		{ 34361 }, -- Hard Khorium Band
		{ 33496 }, -- Signet of Primal Wrath
		{ 32497, 175 }, -- Stormrage Signet Ring
		{ 34887 }, -- Angelista's Revenge
		{ 34189, 170 }, -- Band of Ruinous Delight
		{ 29383, 80 }, -- Bloodlust Brooch
		{ 28034, 75 }, -- Hourglass of the Unraveller
		{ 28288, 70 }, -- Abacus of Violent Odds
		{ 28121, 65 }, -- Icon of Unyielding Courage
		{ 28830, 130 }, -- Dragonspine Trophy
		{ 30450, 120 }, -- Warp-Spring Coil
		{ 30627, 100 }, -- Tsunami Talisman
		{ 33831, 110 }, -- Berserker's Call
		{ 32505, 108 }, -- Madness of the Betrayer
		{ 34472, 105 }, -- Shard of Contempt
		{ 34427, 135 }, -- Blackened Naaru Sliver
		{ 28772 }, -- Sunfury Bow of the Phoenix
		{ 30105 }, -- Serpent Spine Longbow
		{ 30906 }, -- Bristleblitz Striker
		{ 29949 }, -- Arcanite Steam-Pistol
		{ 32326 }, -- Twisted Blades of Zarak
		{ 33474 }, -- Ancient Amani Longbow
		{ 34196, 150 }, -- Golden Bow of Quel'Thalas
		{ 29124 }, -- Vindicator's Brand
		{ 28295 }, -- Gladiator's Slicer
		{ 28307 }, -- Gladiator's Quickblade
		{ 28438 }, -- Dragonmaw
		{ 28189 }, -- Latro's Shifting Sword
		{ 30082 }, -- Talon of Azshara
		{ 32052 }, -- Merciless Gladiator's Slicer
		{ 32027 }, -- Merciless Gladiator's Quickblade
		{ 34214 }, -- Muramasa
		{ 32837 }, -- Warglaive of Azzinoth
		{ 32838 }, -- Warglaive of Azzinoth
		{ 34331 }, -- Hand of the Deceiver
		{ 29348 }, -- The Bladefist
		{ 31332 }, -- Blinkstrike
		{ 30095 }, -- Fang of the Leviathan
	},
	ROGUE_DAGGERS = {
		{ 28182 }, -- Helm of the Claw
		{ 28224 }, -- Wastewalker Helm
		{ 32087 }, -- Mask of the Deceiver
		{ 29044 }, -- Netherblade Facemask
		{ 30146 }, -- Deathmantle Helm
		{ 31027 }, -- Slayer's Helm
		{ 32235 }, -- Cursed Vision of Sargeras
		{ 34244 }, -- Duplicitous Guise
		{ 29381 }, -- Choker of Vile Intent
		{ 30017 }, -- Telonicus's Pendant of Mayhem
		{ 30022 }, -- Pendant of the Perilous
		{ 32260 }, -- Choker of Endless Nightmares
		{ 34177 }, -- Clutch of Demise
		{ 34358 }, -- Hard Khorium Choker
		{ 27797 }, -- Wastewalker Shoulderpads
		{ 29047 }, -- Netherblade Shoulderpads
		{ 30149 }, -- Deathmantle Shoulderpads
		{ 30055 }, -- Shoulderpads of the Stranger
		{ 31030, 195 }, -- Slayer's Shoulderpads
		{ 24259 }, -- Vengeance Wrap
		{ 27878 }, -- Auchenai Death Shroud
		{ 28672 }, -- Drape of the Dark Reavers
		{ 29994 }, -- Thalassian Wildercloak
		{ 33590 }, -- Cloak of Fiends
		{ 32323 }, -- Shadowmoon Destroyer's Drape
		{ 34241 }, -- Cloak of Unforgivable Sin
		{ 29525 }, -- Primalstrike Vest
		{ 28264 }, -- Wastewalker Tunic
		{ 30730 }, -- Terrorweave Tunic
		{ 29045 }, -- Netherblade Chestpiece
		{ 30144 }, -- Deathmantle Chestguard
		{ 30101 }, -- Bloodsea Brigand's Vest
		{ 31028 }, -- Slayer's Chestguard
		{ 34211 }, -- Harness of Carnal Instinct
		{ 34397 }, -- Bladed Chaos Tunic
		{ 29246 }, -- Nightfall Wristguards
		{ 29527 }, -- Primalstrike Bracers
		{ 28514 }, -- Bracers of Maliciousness
		{ 32580 }, -- Swiftstrike Bracers
		{ 29966 }, -- Vambraces of Ending
		{ 32324 }, -- Insidious Bands
		{ 34448 }, -- Slayer's Bracers
		{ 27531 }, -- Wastewalker Gloves
		{ 29048 }, -- Netherblade Gloves
		{ 30145 }, -- Deathmantle Handguards
		{ 31026 }, -- Slayer's Handguards
		{ 34234 }, -- Shadowed Gauntlets of Paroxysm
		{ 34370 }, -- Gloves of Immortal Dusk
		{ 29526 }, -- Primalstrike Belt
		{ 29247 }, -- Girdle of the Deathdealer
		{ 28750 }, -- Girdle of Treachery
		{ 30106 }, -- Belt of One-Hundred Deaths
		{ 30040 }, -- Belt of Deep Shadow
		{ 34558 }, -- Slayer's Belt
		{ 30538 }, -- Midnight Legguards
		{ 28741 }, -- Skulker's Greaves
		{ 29046 }, -- Netherblade Breeches
		{ 30148 }, -- Deathmantle Legguards
		{ 31029 }, -- Slayer's Legguards
		{ 34188 }, -- Leggings of the Immortal Night
		{ 28545 }, -- Edgewalker Longboots
		{ 25686 }, -- Fel Leather Boots
		{ 30039 }, -- Boots of Utter Darkness
		{ 33222 }, -- Nyn'jah's Tabi Boots
		{ 32366 }, -- Shadowmaster's Boots
		{ 34575 }, -- Slayer's Boots
		{ 27761 }, -- Ring of the Shadow Deeps
		{ 30834 }, -- Shapeshifter's Signet
		{ 31920 }, -- Shaffar's Band of Brutality
		{ 30738 }, -- Ring of Reciprocity
		{ 28649 }, -- Garona's Signet Ring
		{ 28757 }, -- Ring of a Thousand Marks
		{ 29283 }, -- Violet Signet of the Master Assassin
		{ 29997 }, -- Band of the Ranger-General
		{ 30052 }, -- Ring of Lethality
		{ 32266 }, -- Ring of Deceitful Intent
		{ 29301 }, -- Band of the Eternal Champion
		{ 34361 }, -- Hard Khorium Band
		{ 33496 }, -- Signet of Primal Wrath
		{ 32497, 175 }, -- Stormrage Signet Ring
		{ 34887 }, -- Angelista's Revenge
		{ 34189, 170 }, -- Band of Ruinous Delight
		{ 29383, 80 }, -- Bloodlust Brooch
		{ 28034, 75 }, -- Hourglass of the Unraveller
		{ 28288, 70 }, -- Abacus of Violent Odds
		{ 28121, 65 }, -- Icon of Unyielding Courage
		{ 28830, 130 }, -- Dragonspine Trophy
		{ 30450, 120 }, -- Warp-Spring Coil
		{ 30627, 100 }, -- Tsunami Talisman
		{ 33831, 110 }, -- Berserker's Call
		{ 32505, 108 }, -- Madness of the Betrayer
		{ 34472, 105 }, -- Shard of Contempt
		{ 34427, 135 }, -- Blackened Naaru Sliver
		{ 28772 }, -- Sunfury Bow of the Phoenix
		{ 30105 }, -- Serpent Spine Longbow
		{ 30906 }, -- Bristleblitz Striker
		{ 29949 }, -- Arcanite Steam-Pistol
		{ 32326 }, -- Twisted Blades of Zarak
		{ 33474 }, -- Ancient Amani Longbow
		{ 34196, 150 }, -- Golden Bow of Quel'Thalas
		{ 31331 }, -- The Night Blade
		{ 29346 }, -- Feltooth Eviscerator
		{ 29360 }, -- Vileblade of the Betrayer
		{ 28312 }, -- Gladiator's Shanker
		{ 28310 }, -- Gladiator's Shiv
		{ 28768 }, -- Malchazeen
		{ 32044 }, -- Merciless Gladiator's Shanker
		{ 32046 }, -- Merciless Gladiator's Shiv
		{ 32269 }, -- Messenger of Fate
		{ 32471 }, -- Shard of Azzinoth
		{ 30103 }, -- Fang of Vashj
		{ 34329 }, -- Crux of the Apocalypse
		{ 34165 }, -- Fang of Kalecgos
		{ 34197 }, -- Shiv of Exsanguination
		{ 32369 }, -- Blade of Savagery
	},
	PRIEST_HEAL = {
		{ 28413 }, -- Hallowed Crown
		{ 29174 }, -- Watcher's Cowl
		{ 24264 }, -- Whitemend Hood
		{ 32090 }, -- Cowl of Naaru Blessings
		{ 29049 }, -- Light-Collar of the Incarnate
		{ 29990 }, -- Crown of the Sun
		{ 30152 }, -- Cowl of the Avatar
		{ 32329 }, -- Cowl of Benevolence
		{ 31063 }, -- Cowl of Absolution
		{ 34339 }, -- Cowl of Light's Purity
		{ 27775 }, -- Hallowed Pauldrons
		{ 27433 }, -- Pauldrons of Sufferance
		{ 28250 }, -- Vestia's Pauldrons of Inner Grace
		{ 21874 }, -- Primal Mooncloth Shoulders
		{ 29054 }, -- Light-Mantle of the Incarnate
		{ 28612 }, -- Pauldrons of the Solace-Giver
		{ 30154 }, -- Mantle of the Avatar
		{ 32273 }, -- Amice of Brilliant Light
		{ 32585 }, -- Swiftheal Mantle
		{ 31069 }, -- Mantle of Absolution
		{ 34210 }, -- Amice of the Convoker
		{ 34202 }, -- Shawl of Wonderment
		{ 28230 }, -- Hallowed Garments
		{ 24397 }, -- Raiments of Divine Authority
		{ 31282 }, -- Shroud of Spiritual Purity
		{ 21875 }, -- Primal Mooncloth Robe
		{ 28578 }, -- Masquerade Gown
		{ 29050 }, -- Robes of the Incarnate
		{ 30150 }, -- Vestments of the Avatar
		{ 33203 }, -- Robes of Heavenly Purpose
		{ 31066 }, -- Vestments of Absolution
		{ 34365 }, -- Robe of Eternal Light
		{ 34233 }, -- Robes of Faltered Light
		{ 28174 }, -- Shattrath Wraps
		{ 27452 }, -- Light Scribe Bands
		{ 29183 }, -- Bindings of the Timewalker
		{ 29249 }, -- Bands of the Benevolent
		{ 28511 }, -- Bands of Indwelling
		{ 32516 }, -- Wraps of Purification
		{ 33589 }, -- Wristguards of Tranquil Thought
		{ 32513 }, -- Wristbands of Divine Influence
		{ 32584 }, -- Swiftheal Wraps
		{ 30871 }, -- Bracers of Martyrdom
		{ 34435 }, -- Cuffs of Absolution
		{ 29315 }, -- Gloves of Penitence
		{ 28304 }, -- Prismatic Mittens of Mending
		{ 27536 }, -- Hallowed Handwraps
		{ 24393 }, -- Bloody Surgeon's Mitts
		{ 29055 }, -- Handwraps of the Incarnate
		{ 28508 }, -- Gloves of Saintly Blessings
		{ 30151 }, -- Gloves of the Avatar
		{ 33587 }, -- Light-Blessed Bonds
		{ 32353 }, -- Gloves of Unfailing Faith
		{ 31060 }, -- Gloves of Absolution
		{ 34367 }, -- Hands of Eternal Light
		{ 34342 }, -- Handguards of the Dawn
		{ 27542 }, -- Cord of Belief
		{ 29250 }, -- Cord of Sanctification
		{ 21873 }, -- Primal Mooncloth Belt
		{ 28652 }, -- Cincture of Will
		{ 30036 }, -- Belt of the Long Road
		{ 30895 }, -- Angelista's Sash
		{ 32519 }, -- Belt of Divine Guidance
		{ 34527 }, -- Belt of Absolution
		{ 24083 }, -- Lifegiver Britches
		{ 31343 }, -- Kamaei's Cerulean Skirt
		{ 24261 }, -- Whitemend Pants
		{ 28218 }, -- Pontiff's Pantaloons of Prophecy
		{ 30543 }, -- Pontifex Kilt
		{ 28742 }, -- Pantaloons of Repentance
		{ 30727 }, -- Gilded Trousers of Benediction
		{ 30153 }, -- Breeches of the Avatar
		{ 33585 }, -- Achromic Trousers of the Naaru
		{ 31068 }, -- Breeches of Absolution
		{ 30912 }, -- Leggings of Eternity
		{ 34925 }, -- Adorned Supernal Legwraps
		{ 34170 }, -- Pantaloons of Calming Strife
		{ 25792 }, -- Curate's Boots
		{ 27525 }, -- Jeweled Boots of Sanctification
		{ 27411 }, -- Slippers of Serenity
		{ 29251 }, -- Boots of the Pious
		{ 28663 }, -- Boots of the Incorrupt
		{ 30035 }, -- Boots of the Long Road
		{ 30100 }, -- Soul-Strider Boots
		{ 33471 }, -- Two-toed Sandals
		{ 30885 }, -- Archbishop's Slippers
		{ 32609 }, -- Boots of the Divine Light
		{ 34926 }, -- Slippers of Dutiful Mending
		{ 34562 }, -- Boots of Absolution
		{ 31691 }, -- Natasha's Guardian Cord
		{ 29374 }, -- Necklace of Eternal Hope
		{ 28233 }, -- Necklace of Resplendent Hope
		{ 30377 }, -- Karja's Medallion
		{ 28731 }, -- Shining Chain of the Afterworld
		{ 28609 }, -- Emberspur Talisman
		{ 28822 }, -- Teeth of Gruul
		{ 30726 }, -- Archaic Charm of Presence
		{ 30018 }, -- Lord Sanguinar's Claim
		{ 32370 }, -- Nadina's Pendant of Purity
		{ 33281 }, -- Brooch of Nature's Mercy
		{ 34360 }, -- Amulet of Flowing Life
		{ 27946 }, -- Avian Cloak of Feathers
		{ 29375 }, -- Bishop's Cloak
		{ 24254 }, -- White Remedy Cape
		{ 31329 }, -- Lifegiving Cloak
		{ 29354 }, -- Light-Touched Stole of Altruism
		{ 28582 }, -- Red Riding Hood's Cloak
		{ 28765 }, -- Stainless Cloak of the Pure Hearted
		{ 29989 }, -- Sunshower Light Cloak
		{ 33592 }, -- Cloak of Ancient Rituals
		{ 32337 }, -- Shroud of Forgiveness
		{ 34012 }, -- Shroud of the Final Stand
		{ 32524 }, -- Shroud of the Highborne
		{ 34205 }, -- Shroud of Redeemed Souls
		{ 29814 }, -- Celestial Jewel Ring
		{ 31383 }, -- Spiritualist's Mark of the Sha'tar
		{ 29373 }, -- Band of Halos
		{ 29169 }, -- Ring of Convalescence
		{ 29168 }, -- Ancestral Band
		{ 27780 }, -- Ring of Fabled Hope
		{ 28790 }, -- Naaru Lightwarden's Band
		{ 30736 }, -- Ring of Flowing Light
		{ 28763 }, -- Jade Ring of the Everliving
		{ 29290 }, -- Violet Signet of the Grand Restorer
		{ 29920 }, -- Phoenix-Ring of Rebirth
		{ 30110 }, -- Coral Band of the Revived
		{ 33498 }, -- Signet of the Quiet Forest
		{ 32238 }, -- Ring of Calming Waves
		{ 32528 }, -- Blessed Band of Karabor
		{ 34166 }, -- Band of Lucent Beams
		{ 35733 }, -- Ring of Harmonic Beauty
		{ 34363 }, -- Ring of Flowing Life
		{ 28190 }, -- Scarab of the Infinite Cycle
		{ 28370, 45 }, -- Bangle of Endless Blessings
		{ 30841 }, -- Lower City Prayerbook
		{ 24390 }, -- Auslese's Light Channeler
		{ 25634 }, -- Oshu'gun Relic
		{ 29376, 90 }, -- Essence of the Martyr
		{ 28590, 60 }, -- Ribbon of Sacrifice
		{ 28823, 66 }, -- Eye of Gruul
		{ 30665, 58 }, -- Earring of Soulful Meditation
		{ 32496, 85 }, -- Memento of Tyrande
		{ 35750, 72 }, -- Redeemer's Alchemist Stone
		{ 28257 }, -- Hammer of the Penitent
		{ 29175 }, -- Gavel of Pure Light
		{ 29353 }, -- Shockwave Truncheon
		{ 23556 }, -- Hand of Eternity
		{ 28522 }, -- Shard of the Virtuous
		{ 32451 }, -- Gladiator's Salvation
		{ 28771 }, -- Light's Justice
		{ 30732 }, -- Exodar Life-Staff
		{ 28782 }, -- Crystalheart Pulse-Staff
		{ 29981 }, -- Ethereum Life-Staff
		{ 32964 }, -- Merciless Gladiator's Salvation
		{ 30108 }, -- Lightfathom Scepter
		{ 33468 }, -- Dark Blessing
		{ 30918 }, -- Hammer of Atonement
		{ 30908 }, -- Apostle of Argus
		{ 32344 }, -- Staff of Immaculate Recovery
		{ 33743 }, -- Vengeful Gladiator's Salvation
		{ 32500 }, -- Crystal Spire of Karabor
		{ 35082 }, -- Brutal Gladiator's Salvation
		{ 34199 }, -- Archon's Gavel
		{ 34335 }, -- Hammer of Sanctification
		{ 28213 }, -- Lordaeron Medical Guide
		{ 27477 }, -- Faol's Signet of Cleansing
		{ 29274 }, -- Tears of Heaven
		{ 29170, 54 }, -- Windcaller's Orb
		{ 28728 }, -- Aran's Soothing Sapphire
		{ 29923 }, -- Talisman of the Sun King
		{ 33325 }, -- Voodoo Shaker
		{ 32350 }, -- Touch of Inspiration
		{ 30911 }, -- Scepter of Purification
		{ 34206 }, -- Book of Highborne Hymns
		{ 24380 }, -- Calming Spore Reed
		{ 29779 }, -- Rejuvenating Scepter
		{ 27885 }, -- Soul-Wand of the Aldor
		{ 28588 }, -- Blue Diamond Witchwand
		{ 30080 }, -- Luminescent Rod of the Naaru
		{ 33192 }, -- Carved Witch Doctor's Stick
		{ 32363 }, -- Naaru-Blessed Life Rod
		{ 34348 }, -- Wand of Cleansing Light
	},
	PRIEST_SHADOW = {
		{ 24266 }, -- Spellstrike Hood
		{ 31104 }, -- Evoker's Helmet of Second Sight
		{ 28415 }, -- Hood of Oblivion
		{ 28193 }, -- Mana-Etched Crown
		{ 29058 }, -- Soul-Collar of the Incarnate
		{ 28804 }, -- Collar of Cho'gall
		{ 30161 }, -- Hood of the Avatar
		{ 29986 }, -- Cowl of the Grand Engineer
		{ 33453 }, -- Hood of Hexing
		{ 32525 }, -- Cowl of the Illidari High Lord
		{ 31064, 158 }, -- Hood of Absolution
		{ 34405 }, -- Helm of Arcane Purity
		{ 34340, 170 }, -- Dark Conjuror's Collar
		{ 27778 }, -- Spaulders of Oblivion
		{ 21869 }, -- Frozen Shadoweave Shoulders
		{ 29060 }, -- Soul-Mantle of the Incarnate
		{ 30079 }, -- Illidari Shoulderpads
		{ 30163 }, -- Wings of the Avatar
		{ 33489 }, -- Mantle of Ill Intent
		{ 32338 }, -- Blood-cursed Shoulderpads
		{ 30884 }, -- Hatefury Mantle
		{ 32587 }, -- Mantle of Nimble Thought
		{ 31070, 132 }, -- Shoulderpads of Absolution
		{ 34393 }, -- Shoulderpads of Knowledge's Pursuit
		{ 34210 }, -- Amice of the Convoker
		{ 29341 }, -- Auchenai Anchorite's Robe
		{ 28232 }, -- Robe of Oblivion
		{ 31297 }, -- Robe of the Crimson Order
		{ 21871 }, -- Frozen Shadoweave Robe
		{ 29056 }, -- Shroud of the Incarnate
		{ 30056 }, -- Robe of Hateful Echoes
		{ 30159 }, -- Shroud of the Avatar
		{ 30107 }, -- Vestments of the Sea-Witch
		{ 33317 }, -- Robe of Departed Spirits
		{ 32327 }, -- Robe of the Shadow Council
		{ 30913 }, -- Robes of Rhonin
		{ 31065, 156 }, -- Shroud of Absolution
		{ 34364 }, -- Sunfire Robe
		{ 34399 }, -- Robes of Ghostly Hatred
		{ 34232, 182 }, -- Fel Conquerer Raiments
		{ 24250 }, -- Bracers of Havok
		{ 29918 }, -- Mindstorm Wristbands
		{ 32270 }, -- Focused Mana Bindings
		{ 30870 }, -- Cuffs of Devastation
		{ 32586 }, -- Bracers of Nimble Thought
		{ 34434 }, -- Bracers of Absolution
		{ 29317 }, -- Tempest's Touch
		{ 30725 }, -- Anger-Spark Gloves
		{ 28780 }, -- Soul-Eater's Handwraps
		{ 28507 }, -- Handwraps of Flowing Thought
		{ 30160 }, -- Handguards of the Avatar
		{ 33586 }, -- Studious Wraps
		{ 31061 }, -- Handguards of Absolution
		{ 34366 }, -- Sunfire Handwraps
		{ 34406 }, -- Gloves of Tyri's Power
		{ 34344 }, -- Handguards of Defiled Worlds
		{ 27843 }, -- Glyph-Lined Sash
		{ 24256 }, -- Girdle of Ruination
		{ 28799 }, -- Belt of Divine Inspiration
		{ 30064 }, -- Cord of Screaming Terrors
		{ 30038 }, -- Belt of Blasting
		{ 30888 }, -- Anetheron's Noose
		{ 32256, 124 }, -- Waistwrap of Infinity
		{ 34528, 128 }, -- Cord of Absolution
		{ 30531 }, -- Breeches of the Occultist
		{ 30532 }, -- Kirin Tor Master's Trousers
		{ 24262 }, -- Spellstrike Pants
		{ 28594 }, -- Trial-Fire Trousers
		{ 30734 }, -- Leggings of the Seventh Circle
		{ 30162 }, -- Leggings of the Avatar
		{ 29972 }, -- Trousers of the Astromancer
		{ 33584 }, -- Pantaloons of Arcane Annihilation
		{ 31067 }, -- Leggings of Absolution
		{ 32367 }, -- Leggings of Devastation
		{ 30916 }, -- Leggings of Channeled Elements
		{ 34386 }, -- Pantaloons of Growing Strife
		{ 34181 }, -- Leggings of Calamity
		{ 28406 }, -- Sigil-Laced Boots
		{ 28179 }, -- Shattrath Jumpers
		{ 21870 }, -- Frozen Shadoweave Boots
		{ 28585 }, -- Ruby Slippers
		{ 28517 }, -- Boots of Foretelling
		{ 30067 }, -- Velvet Boots of the Guardian
		{ 30050 }, -- Boots of the Shifting Nightmare
		{ 33357 }, -- Footpads of Madness
		{ 32239 }, -- Slippers of the Seacaller
		{ 34563 }, -- Treads of Absolution
		{ 31692 }, -- Natasha's Ember Necklace
		{ 28134 }, -- Brooch of Heightened Potential
		{ 28245 }, -- Pendant of Dominance
		{ 24116 }, -- Eye of the Night
		{ 30666 }, -- Ritssyn's Lost Pendant
		{ 30015 }, -- The Sun King's Talisman
		{ 32349 }, -- Translucent Spellthread Necklace
		{ 33466 }, -- Loop of Cursed Bones
		{ 34359 }, -- Pendant of Sunfire
		{ 34204 }, -- Amulet of Unfettered Magics
		{ 24252 }, -- Cloak of the Black Void
		{ 28570 }, -- Shadow-Cloak of Dalaran
		{ 28766 }, -- Ruby Drape of the Mysticant
		{ 29992 }, -- Royal Cloak of the Sunstriders
		{ 32331 }, -- Cloak of the Illidari Council
		{ 33591 }, -- Shadowcaster's Drape
		{ 32524 }, -- Shroud of the Highborne
		{ 32590 }, -- Nethervoid Cloak
		{ 34242 }, -- Tattered Cape of Antonidas
		{ 31075 }, -- Evoker's Mark of the Redemption
		{ 29126 }, -- Seer's Signet
		{ 29352 }, -- Cobalt Band of Tyrigosa
		{ 31290 }, -- Band of Dominion
		{ 28753 }, -- Ring of Recurrence
		{ 28793 }, -- Band of Crimson Fury
		{ 29287 }, -- Violet Signet of the Archmage
		{ 29922 }, -- Band of Al'ar
		{ 30109 }, -- Ring of Endless Coils
		{ 29305 }, -- Band of the Eternal Sage
		{ 33497 }, -- Mana Attuned Band
		{ 32247 }, -- Ring of Captured Storms
		{ 32528 }, -- Blessed Band of Karabor
		{ 32527, 95 }, -- Ring of Ancient Knowledge
		{ 34362 }, -- Loop of Forged Power
		{ 34230, 100 }, -- Ring of Omnipotence
		{ 29370, 72 }, -- Icon of the Silver Crescent
		{ 27683, 66 }, -- Quagmirran's Eye
		{ 28789 }, -- Eye of Magtheridon
		{ 34470, 75 }, -- Timbal's Focusing Crystal
		{ 32483, 104 }, -- The Skull of Gul'dan
		{ 33829, 106 }, -- Hex Shrunken Head
		{ 34429, 112 }, -- Shifting Naaru Sliver
		{ 27543 }, -- Starlight Dagger
		{ 27937 }, -- Sky Breaker
		{ 30832 }, -- Gavel of Unearthed Secrets
		{ 23554 }, -- Eternium Runed Blade
		{ 28770 }, -- Nathrezim Mindblade
		{ 30723 }, -- Talon of the Tempest
		{ 33354 }, -- Wub's Cursed Hexblade
		{ 33283 }, -- Amani Punisher
		{ 33494 }, -- Amani Divining Staff
		{ 34009 }, -- Hammer of Judgement
		{ 32237 }, -- The Maelstrom's Fury
		{ 32374, 380 }, -- Zhar'doom, Greatstaff of the Devourer
		{ 34895 }, -- Scryer's Blade of Focus
		{ 34182 }, -- Grand Magister's Staff of Torrents
		{ 34176 }, -- Reign of Misery
		{ 34336, 345 }, -- Sunflare
		{ 29330 }, -- The Saga of Terokk
		{ 29272 }, -- Orb of the Soul-Eater
		{ 33334 }, -- Fetish of the Primal Gods
		{ 32361 }, -- Blind-Seers Icon
		{ 30872 }, -- Chronicle of Dark Secrets
		{ 34179, 90 }, -- Heart of the Pit
		{ 30859 }, -- Wand of the Seer
		{ 29350 }, -- The Black Stalk
		{ 29982 }, -- Wand of the Forgotten Star
		{ 33192 }, -- Carved Witch Doctor's Stick
		{ 32343 }, -- Wand of Prismatic Focus
		{ 34347 }, -- Wand of the Demonsoul
	},
}

-- A line for a hand-picked item's tooltip: optional extras and odd ways to get them.
for k, v in pairs({
}) do if G.curatedNotes[k] == nil then G.curatedNotes[k] = v end end

G.tbcReady = { MAGE = true, PRIEST = true, ROGUE = true }

G.enchantsTBC = {
	BACK = {
		{ e = 65, spell = 7454, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 45, 0, "from a trainer", 0 } } },
		{ e = 256, spell = 7861, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 125, 0, "from a trainer", 0 } } },
		{ e = 368, spell = 34004, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 310, 8, "from a trainer", 0 } } },
		{ e = 744, spell = 13421, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 115, 0, "from a trainer", 0 } } },
		{ e = 783, spell = 7771, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 70, 0, "from a trainer", 0 } } },
		{ e = 804, spell = 13522, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 135, 0, "from a recipe", 0 } } },
		{ e = 884, spell = 13746, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 205, 0, "from a trainer", 0 } } },
		{ e = 903, spell = 13794, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 205, 0, "from a trainer", 0 } } },
		{ e = 910, spell = 25083, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Fedryen Swiftspear (Exalted)", 0 } } },
		{ e = 1257, spell = 34005, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 350, 8, "from a recipe", 0 } } },
		{ e = 1441, spell = 34006, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 350, 8, "from a recipe", 0 } } },
		{ e = 1888, spell = 20014, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 265, 0, "from a recipe", 0 } } },
		{ e = 1889, spell = 20015, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 285, 8, "recipe sold by Lorelae Wintersong", 0 } } },
		{ e = 2463, spell = 13657, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 175, 0, "from a trainer", 0 } } },
		{ e = 2619, spell = 25081, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Kania (Friendly)", 0 } } },
		{ e = 2620, spell = 25082, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Kania (Honored)", 0 } } },
		{ e = 2621, spell = 25084, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Quartermaster Urgronn (Exalted)", 0 } } },
		{ e = 2622, spell = 25086, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Nakodu (Exalted)", 0 } } },
		{ e = 2662, spell = 27961, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 310, 8, "from a trainer", 0 } } },
		{ e = 2664, spell = 27962, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 330, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 2938, spell = 34003, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 325, 8, "recipe sold by Karaaz (Friendly)", 0 } } },
		{ e = 3825, spell = 60609, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 350, 8, "from a trainer", 0 } } },
	},
	CHEST = {
		{ e = 24, spell = 7443, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 20, 8, "recipe sold by Jessara Cordell", 0 } } },
		{ e = 41, spell = 7420, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 15, 0, "from a trainer", 0 } } },
		{ e = 44, spell = 7426, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 40, 0, "from a trainer", 0 } } },
		{ e = 63, spell = 13538, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 140, 0, "from a trainer", 0 } } },
		{ e = 242, spell = 7748, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 60, 0, "from a trainer", 0 } } },
		{ e = 246, spell = 7776, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 80, 8, "recipe sold by Kithas", 0 } } },
		{ e = 254, spell = 7857, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 120, 0, "from a trainer", 0 } } },
		{ e = 843, spell = 13607, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 145, 0, "from a trainer", 0 } } },
		{ e = 847, spell = 13626, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 150, 0, "from a trainer", 0 } } },
		{ e = 850, spell = 13640, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 160, 0, "from a trainer", 0 } } },
		{ e = 857, spell = 13663, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 185, 0, "from a trainer", 0 } } },
		{ e = 866, spell = 13700, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 200, 0, "from a trainer", 0 } } },
		{ e = 908, spell = 13858, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 220, 0, "from a trainer", 0 } } },
		{ e = 913, spell = 13917, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 230, 0, "from a trainer", 0 } } },
		{ e = 928, spell = 13941, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 245, 0, "from a trainer", 0 } } },
		{ e = 1144, spell = 33990, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 320, 8, "from a trainer", 0 } } },
		{ e = 1891, spell = 20025, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 1892, spell = 20026, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 275, 8, "recipe sold by Qia", 0 } } },
		{ e = 1893, spell = 20028, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 290, 0, "from a recipe", 0 } } },
		{ e = 1951, spell = 46594, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 12, "recipe sold by Eldara Dawnrunner (Honored)", 0 } } },
		{ e = 2659, spell = 27957, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 315, 8, "from a trainer", 0 } } },
		{ e = 2661, spell = 27960, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 345, 8, "recipe sold by Quartermaster Urgronn (Revered)", 0 } } },
		{ e = 2933, spell = 33992, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 345, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 3150, spell = 33991, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a trainer", 0 } } },
		{ e = 3233, spell = 27958, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 350, 8, "from a trainer", 0 } } },
		{ e = 3252, spell = 44623, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 370, 8, "from a trainer", 0 } } },
		{ e = 2792, item = 25650, level = 50, classes = 0, sub = 0 },
		{ e = 2793, item = 25651, level = 55, classes = 0, sub = 0 },
		{ e = 2794, item = 25652, level = 55, classes = 0, sub = 0 },
		{ e = 2984, item = 29483, level = 65, classes = 0, sub = 0 },
		{ e = 2985, item = 29485, level = 65, classes = 0, sub = 0 },
		{ e = 2987, item = 29486, level = 65, classes = 0, sub = 0 },
		{ e = 2988, item = 29487, level = 65, classes = 0, sub = 0 },
		{ e = 2989, item = 29488, level = 65, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	FEET = {
		{ e = 849, spell = 13637, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 160, 0, "from a trainer", 0 } } },
		{ e = 911, spell = 13890, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 225, 0, "from a trainer", 0 } } },
		{ e = 2649, spell = 27950, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 320, 8, "recipe drops from Ethereal Priest in Mana-Tombs (Heroic) or Ethereal Priest in Mana-Tombs", 10557 } } },
		{ e = 2656, spell = 27948, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 305, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
		{ e = 2657, spell = 27951, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 340, 8, "recipe drops from Raging Skeleton in Auchenai Crypts (Heroic) or Raging Skeleton in Auchenai Crypts", 10558 } } },
		{ e = 2658, spell = 27954, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 370, 8, "recipe drops from Phantom Stagehand in Karazhan", 532 } } },
		{ e = 2939, spell = 34007, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
		{ e = 2940, spell = 34008, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
		{ e = 3824, spell = 60606, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 375, 8, "from a trainer", 0 } } },
		{ e = 3858, spell = 63746, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 225, 0, "from a trainer", 0 } } },
		{ e = 2792, item = 25650, level = 50, classes = 0, sub = 0 },
		{ e = 2793, item = 25651, level = 55, classes = 0, sub = 0 },
		{ e = 2794, item = 25652, level = 55, classes = 0, sub = 0 },
		{ e = 2984, item = 29483, level = 65, classes = 0, sub = 0 },
		{ e = 2985, item = 29485, level = 65, classes = 0, sub = 0 },
		{ e = 2987, item = 29486, level = 65, classes = 0, sub = 0 },
		{ e = 2988, item = 29487, level = 65, classes = 0, sub = 0 },
		{ e = 2989, item = 29488, level = 65, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	FINGER = {
		{ e = 2928, spell = 27924, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "recipe sold by Alurmi (Honored)", 0 } } },
		{ e = 2929, spell = 27920, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "recipe sold by Ythyar (Revered)", 0 } } },
		{ e = 2930, spell = 27926, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 370, 8, "recipe sold by Almaador (Revered)", 0 } } },
		{ e = 2931, spell = 27927, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 375, 8, "recipe sold by Nakodu (Honored)", 0 } } },
	},
	HANDS = {
		{ e = 684, spell = 33995, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 340, 8, "from a trainer", 0 } } },
		{ e = 844, spell = 13612, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 145, 0, "from a recipe", 0 } } },
		{ e = 845, spell = 13617, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 145, 0, "from a recipe", 0 } } },
		{ e = 846, spell = 71692, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 375, 8, "from a recipe", 0 } } },
		{ e = 865, spell = 13698, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 200, 0, "from a recipe", 0 } } },
		{ e = 904, spell = 13815, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 210, 0, "from a trainer", 0 } } },
		{ e = 906, spell = 13841, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 215, 0, "from a recipe", 0 } } },
		{ e = 909, spell = 13868, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 225, 0, "from a recipe", 0 } } },
		{ e = 930, spell = 13947, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 250, 0, "from a recipe", 0 } } },
		{ e = 931, spell = 13948, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 250, 0, "from a trainer", 0 } } },
		{ e = 1594, spell = 33996, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 310, 8, "from a trainer", 0 } } },
		{ e = 1887, spell = 20012, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 270, 0, "from a recipe", 0 } } },
		{ e = 2322, spell = 33999, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 350, 8, "recipe sold by Almaador (Honored)", 0 } } },
		{ e = 2603, spell = 13620, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 145, 0, "from a recipe", 0 } } },
		{ e = 2613, spell = 25072, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Almaador (Exalted)", 0 } } },
		{ e = 2614, spell = 25073, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2615, spell = 25074, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2616, spell = 25078, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2617, spell = 25079, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2934, spell = 33993, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 305, 8, "from a trainer", 0 } } },
		{ e = 2935, spell = 33994, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "recipe sold by Fedryen Swiftspear (Revered)", 0 } } },
		{ e = 2937, spell = 33997, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "recipe sold by Alurmi (Honored)", 0 } } },
		{ e = 3238, spell = 44506, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 375, 8, "from a trainer", 0 } } },
		{ e = 3246, spell = 44592, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "from a trainer", 0 } } },
		{ e = 2792, item = 25650, level = 50, classes = 0, sub = 0 },
		{ e = 2793, item = 25651, level = 55, classes = 0, sub = 0 },
		{ e = 2794, item = 25652, level = 55, classes = 0, sub = 0 },
		{ e = 2984, item = 29483, level = 65, classes = 0, sub = 0 },
		{ e = 2985, item = 29485, level = 65, classes = 0, sub = 0 },
		{ e = 2987, item = 29486, level = 65, classes = 0, sub = 0 },
		{ e = 2988, item = 29487, level = 65, classes = 0, sub = 0 },
		{ e = 2989, item = 29488, level = 65, classes = 0, sub = 0 },
		{ e = 3260, item = 34207, level = 60, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	HEAD = {
		{ e = 2999, item = 29186, level = 70, classes = 0, sub = 0 },
		{ e = 3001, item = 29189, level = 70, classes = 0, sub = 0 },
		{ e = 3001, item = 29190, level = 70, classes = 0, sub = 0 },
		{ e = 3002, item = 29191, level = 70, classes = 0, sub = 0 },
		{ e = 3003, item = 29192, level = 70, classes = 0, sub = 0 },
		{ e = 3004, item = 29193, level = 70, classes = 0, sub = 0 },
		{ e = 3005, item = 29194, level = 70, classes = 0, sub = 0 },
		{ e = 3006, item = 29195, level = 70, classes = 0, sub = 0 },
		{ e = 3007, item = 29196, level = 70, classes = 0, sub = 0 },
		{ e = 3007, item = 29197, level = 70, classes = 0, sub = 0 },
		{ e = 3008, item = 29198, level = 70, classes = 0, sub = 0 },
		{ e = 3009, item = 29199, level = 70, classes = 0, sub = 0 },
		{ e = 3096, item = 30846, level = 70, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	LEGS = {
		{ e = 2747, item = 24273, level = 60, classes = 0, sub = 0 },
		{ e = 2748, item = 24274, level = 60, classes = 0, sub = 0 },
		{ e = 2745, item = 24275, level = 60, classes = 0, sub = 0 },
		{ e = 2746, item = 24276, level = 60, classes = 0, sub = 0 },
		{ e = 2792, item = 25650, level = 50, classes = 0, sub = 0 },
		{ e = 2793, item = 25651, level = 55, classes = 0, sub = 0 },
		{ e = 2794, item = 25652, level = 55, classes = 0, sub = 0 },
		{ e = 2984, item = 29483, level = 65, classes = 0, sub = 0 },
		{ e = 2985, item = 29485, level = 65, classes = 0, sub = 0 },
		{ e = 2987, item = 29486, level = 65, classes = 0, sub = 0 },
		{ e = 2988, item = 29487, level = 65, classes = 0, sub = 0 },
		{ e = 2989, item = 29488, level = 65, classes = 0, sub = 0 },
		{ e = 3010, item = 29533, level = 60, classes = 0, sub = 0 },
		{ e = 3011, item = 29534, level = 60, classes = 0, sub = 0 },
		{ e = 3012, item = 29535, level = 60, classes = 0, sub = 0 },
		{ e = 3013, item = 29536, level = 60, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	RANGED = {
		{ e = 2722, item = 23764, level = 55, classes = 0, sub = 262156 },
		{ e = 2723, item = 23765, level = 55, classes = 0, sub = 262156 },
		{ e = 2724, item = 23766, level = 60, classes = 0, sub = 262156 },
	},
	SHIELD = {
		{ e = 848, spell = 13464, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 115, 0, "from a recipe", 0 } } },
		{ e = 863, spell = 13689, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 195, 0, "from a recipe", 0 } } },
		{ e = 926, spell = 13933, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 235, 0, "from a recipe", 0 } } },
		{ e = 1071, spell = 34009, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 325, 8, "recipe sold by Madame Ruby", 0 } } },
		{ e = 1890, spell = 20016, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 280, 0, "from a recipe", 0 } } },
		{ e = 2653, spell = 27944, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 310, 8, "from a trainer", 0 } } },
		{ e = 2654, spell = 27945, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 325, 8, "recipe sold by Aged Dalaran Wizard", 0 } } },
		{ e = 2655, spell = 27946, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 340, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 3229, spell = 44383, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 330, 8, "from a trainer", 0 } } },
	},
	SHOULDER = {
		{ e = 2998, item = 29187, level = 70, classes = 0, sub = 0 },
		{ e = 2841, item = 34330, level = 60, classes = 0, sub = 0 },
		{ e = 3329, item = 38375, level = 70, classes = 0, sub = 0 },
	},
	TWOHAND = {
		{ e = 241, spell = 7745, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 100, 0, "from a trainer", 0 } } },
		{ e = 255, spell = 13380, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 110, 0, "from a recipe", 0 } } },
		{ e = 723, spell = 7793, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 100, 8, "recipe sold by Nata Dawnstrider", 0 } } },
		{ e = 943, spell = 13529, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 145, 0, "from a trainer", 0 } } },
		{ e = 963, spell = 13937, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 240, 0, "from a trainer", 0 } } },
		{ e = 1896, spell = 20030, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 295, 0, "from a recipe", 0 } } },
		{ e = 1897, spell = 13695, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 200, 0, "from a trainer", 0 } } },
		{ e = 1903, spell = 20035, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 1904, spell = 20036, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2646, spell = 27837, level = 0, sub = 1378, ways = { { "X", "Enchanting", 333, 290, 8, "recipe sold by Meilosh (Friendly)", 0 } } },
	},
	WEAPON = {
		{ e = 249, spell = 7786, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 90, 0, "from a recipe", 0 } } },
		{ e = 250, spell = 7788, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 90, 0, "from a trainer", 0 } } },
		{ e = 803, spell = 13898, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 265, 0, "from a recipe", 0 } } },
		{ e = 805, spell = 13943, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 245, 0, "from a trainer", 0 } } },
		{ e = 853, spell = 13653, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 175, 0, "from a recipe", 0 } } },
		{ e = 854, spell = 13655, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 175, 0, "from a recipe", 0 } } },
		{ e = 912, spell = 13915, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 230, 0, "from a recipe", 0 } } },
		{ e = 1894, spell = 20029, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 285, 0, "from a recipe", 0 } } },
		{ e = 1898, spell = 20032, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 1899, spell = 20033, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 295, 0, "from a recipe", 0 } } },
		{ e = 1900, spell = 20034, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2443, spell = 21931, level = 0, sub = 196083, ways = { { "X", "Enchanting", 333, 190, 0, "from a recipe", 0 } } },
		{ e = 2504, spell = 22749, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2505, spell = 22750, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2563, spell = 23799, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 290, 0, "from a recipe", 0 } } },
		{ e = 2564, spell = 23800, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 290, 8, "recipe sold by Meilosh (Honored)", 0 } } },
		{ e = 2567, spell = 23803, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2568, spell = 23804, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2666, spell = 27968, level = 0, sub = 58867, ways = { { "X", "Enchanting", 333, 340, 8, "from a recipe", 0 } } },
		{ e = 2667, spell = 27971, level = 0, sub = 132450, ways = { { "X", "Enchanting", 333, 350, 8, "recipe drops from Shattered Hand Centurion in The Shattered Halls or Shattered Hand Centurion in The Shattered Halls (Heroic)", 540 } } },
		{ e = 2668, spell = 27972, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 2669, spell = 27975, level = 0, sub = 173555, ways = { { "X", "Enchanting", 333, 350, 8, "from a recipe", 0 } } },
		{ e = 2670, spell = 27977, level = 0, sub = 132450, ways = { { "X", "Enchanting", 333, 360, 8, "from a recipe", 0 } } },
		{ e = 2671, spell = 27981, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 375, 8, "recipe drops from Shade of Aran in Karazhan", 532 } } },
		{ e = 2672, spell = 27982, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 375, 8, "recipe drops from Terestian Illhoof in Karazhan", 532 } } },
		{ e = 2673, spell = 27984, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 375, 8, "recipe drops from Moroes in Karazhan", 532 } } },
		{ e = 2674, spell = 28003, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 360, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 2675, spell = 28004, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 360, 9, "recipe drops from trash in Zul'Aman", 568 } } },
		{ e = 3222, spell = 42620, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 350, 8, "recipe sold by Apprentice Darius (Exalted)", 0 } } },
		{ e = 3225, spell = 42974, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 375, 9, "recipe drops in Zul'Aman", 568 } } },
		{ e = 3273, spell = 46578, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 350, 8, "from a recipe", 0 } } },
		{ e = 3846, spell = 34010, level = 0, sub = 189939, ways = { { "X", "Enchanting", 333, 350, 8, "recipe sold by Almaador (Revered)", 0 } } },
		{ e = 3223, item = 33185, level = 50, classes = 0, sub = 173555 },
	},
	WRIST = {
		{ e = 66, spell = 7457, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 50, 0, "from a trainer", 0 } } },
		{ e = 243, spell = 7766, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 60, 0, "from a recipe", 0 } } },
		{ e = 247, spell = 7779, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 80, 0, "from a trainer", 0 } } },
		{ e = 248, spell = 7782, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 80, 0, "from a recipe", 0 } } },
		{ e = 369, spell = 34001, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 305, 8, "from a trainer", 0 } } },
		{ e = 724, spell = 13501, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 130, 0, "from a trainer", 0 } } },
		{ e = 823, spell = 13536, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 140, 8, "recipe sold by Dalria", 0 } } },
		{ e = 851, spell = 13642, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 165, 0, "from a trainer", 0 } } },
		{ e = 852, spell = 13648, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 170, 0, "from a trainer", 0 } } },
		{ e = 856, spell = 13661, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 180, 0, "from a trainer", 0 } } },
		{ e = 905, spell = 13822, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 210, 0, "from a trainer", 0 } } },
		{ e = 907, spell = 13846, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 220, 0, "from a recipe", 0 } } },
		{ e = 923, spell = 13931, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 235, 8, "recipe sold by Banalash", 0 } } },
		{ e = 924, spell = 7428, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 20, 0, "from a trainer", 0 } } },
		{ e = 925, spell = 13646, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 170, 8, "recipe sold by Micha Yance", 0 } } },
		{ e = 927, spell = 13939, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 240, 0, "from a trainer", 0 } } },
		{ e = 929, spell = 13945, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 245, 0, "from a recipe", 0 } } },
		{ e = 1119, spell = 44555, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 375, 8, "from a trainer", 0 } } },
		{ e = 1593, spell = 34002, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a trainer", 0 } } },
		{ e = 1600, spell = 60616, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 360, 8, "from a trainer", 0 } } },
		{ e = 1883, spell = 20008, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 255, 0, "from a recipe", 0 } } },
		{ e = 1884, spell = 20009, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 270, 0, "from a recipe", 0 } } },
		{ e = 1885, spell = 20010, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 295, 0, "from a recipe", 0 } } },
		{ e = 1886, spell = 20011, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 0, "from a recipe", 0 } } },
		{ e = 2565, spell = 23801, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 290, 8, "recipe sold by Argent Quartermaster Hasana (Honored)", 0 } } },
		{ e = 2647, spell = 27899, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 305, 8, "from a trainer", 0 } } },
		{ e = 2648, spell = 27906, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 320, 8, "from a recipe", 0 } } },
		{ e = 2650, spell = 23802, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 300, 8, "recipe sold by Argent Quartermaster Hasana (Revered)", 0 } } },
		{ e = 2679, spell = 27913, level = 0, sub = 0, ways = { { "X", "Enchanting", 333, 335, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	},
}

for k, v in pairs({
	[24] = {  }, -- +5 Mana
	[41] = {  }, -- +5 Health
	[44] = {  }, -- Absorption (10)
	[63] = {  }, -- Absorption (25)
	[65] = {  }, -- +1 All Resistances
	[66] = { sta = 1 }, -- +1 Stamina
	[90] = { agi = 4 }, -- +4 Agility
	[94] = { int = 4 }, -- +4 Intellect
	[106] = { str = 4 }, -- +4 Strength
	[113] = { def = 4 }, -- +4 Defense Rating
	[241] = { wdmg = 2 }, -- +2 Weapon Damage
	[242] = {  }, -- +15 Health
	[243] = { spi = 1 }, -- +1 Spirit
	[246] = {  }, -- +20 Mana
	[247] = { agi = 1 }, -- +1 Agility
	[248] = { str = 1 }, -- +1 Strength
	[249] = {  }, -- +2 Beastslaying
	[250] = { wdmg = 1 }, -- +1  Weapon Damage
	[254] = {  }, -- +25 Health
	[255] = { spi = 3 }, -- +3 Spirit
	[256] = {  }, -- +5 Fire Resistance
	[368] = { agi = 12 }, -- +12 Agility
	[369] = { int = 12 }, -- +12 Intellect
	[684] = { str = 15 }, -- +15 Strength
	[723] = { int = 3 }, -- +3 Intellect
	[724] = { sta = 3 }, -- +3 Stamina
	[744] = { armor = 20 }, -- +20 Armor
	[783] = { armor = 10 }, -- +10 Armor
	[803] = {  }, -- Fiery Weapon
	[804] = {  }, -- +10 Shadow Resistance
	[805] = { wdmg = 4 }, -- +4 Weapon Damage
	[823] = { str = 3 }, -- +3 Strength
	[843] = {  }, -- +30 Mana
	[844] = {  }, -- +2 Mining
	[845] = {  }, -- +2 Herbalism
	[846] = {  }, -- +5 Fishing
	[847] = { agi = 1, int = 1, spi = 1, sta = 1, str = 1 }, -- +1 All Stats
	[848] = { armor = 30 }, -- +30 Armor
	[849] = { agi = 3 }, -- +3 Agility
	[850] = {  }, -- +35 Health
	[851] = { spi = 5 }, -- +5 Spirit
	[852] = { sta = 5 }, -- +5 Stamina
	[853] = {  }, -- +6 Beastslaying
	[854] = {  }, -- +6 Elemental Slayer
	[856] = { str = 5 }, -- +5 Strength
	[857] = {  }, -- +50 Mana
	[863] = { block = 10 }, -- +10 Shield Block Rating
	[865] = {  }, -- +5 Skinning
	[866] = { agi = 2, int = 2, spi = 2, sta = 2, str = 2 }, -- +2 All Stats
	[884] = { armor = 50 }, -- +50 Armor
	[903] = {  }, -- +3 All Resistances
	[904] = { agi = 5 }, -- +5 Agility
	[905] = { int = 5 }, -- +5 Intellect
	[906] = {  }, -- +5 Mining
	[907] = { spi = 7 }, -- +7 Spirit
	[908] = {  }, -- +50 Health
	[909] = {  }, -- +5 Herbalism
	[910] = {  }, -- Increased Stealth
	[911] = {  }, -- Minor Speed Increase
	[912] = {  }, -- Demonslaying
	[913] = {  }, -- +65 Mana
	[923] = { def = 5 }, -- +5 Defense Rating
	[924] = { def = 2 }, -- +2 Defense Rating
	[925] = { def = 3 }, -- +3 Defense Rating
	[926] = {  }, -- +8 Frost Resistance
	[927] = { str = 7 }, -- +7 Strength
	[928] = { agi = 3, int = 3, spi = 3, sta = 3, str = 3 }, -- +3 All Stats
	[929] = { sta = 7 }, -- +7 Stamina
	[930] = {  }, -- +2% Mount Speed
	[931] = { haste = 10 }, -- +10 Haste Rating
	[943] = { wdmg = 3 }, -- +3 Weapon Damage
	[963] = { wdmg = 7 }, -- +7 Weapon Damage
	[1071] = { sta = 18 }, -- +18 Stamina
	[1119] = { int = 16 }, -- +16 Intellect
	[1144] = { spi = 15 }, -- +15 Spirit
	[1257] = {  }, -- +15 Arcane Resistance
	[1441] = {  }, -- +15 Shadow Resistance
	[1584] = { ap = 6 }, -- +6 Attack Power
	[1585] = { ap = 8 }, -- +8 Attack Power
	[1593] = { ap = 24 }, -- +24 Attack Power
	[1594] = { ap = 26 }, -- +26 Attack Power
	[1600] = { ap = 38 }, -- +38 Attack Power
	[1883] = { int = 7 }, -- +7 Intellect
	[1884] = { spi = 9 }, -- +9 Spirit
	[1885] = { str = 9 }, -- +9 Strength
	[1886] = { sta = 9 }, -- +9 Stamina
	[1887] = { agi = 7 }, -- +7 Agility
	[1888] = {  }, -- +5 All Resistances
	[1889] = { armor = 70 }, -- +70 Armor
	[1890] = { mp5 = 4 }, -- +4 Mana and Health every 5 sec
	[1891] = { agi = 4, int = 4, spi = 4, sta = 4, str = 4 }, -- +4 All Stats
	[1892] = { sta = 10 }, -- +100 Health
	[1893] = {  }, -- +100 Mana
	[1894] = {  }, -- Icy Weapon
	[1896] = { wdmg = 9 }, -- +9 Weapon Damage
	[1897] = { wdmg = 5 }, -- +5 Weapon Damage
	[1898] = {  }, -- Lifestealing
	[1899] = {  }, -- Unholy Weapon
	[1900] = {  }, -- Crusader
	[1903] = { spi = 9 }, -- +9 Spirit
	[1904] = { int = 9 }, -- +9 Intellect
	[1951] = { def = 16 }, -- +16 Defense Rating
	[2322] = { sp = 19 }, -- +19 Spell Power
	[2443] = { frost = 7 }, -- +7 Frost Spell Damage
	[2463] = {  }, -- +7 Fire Resistance
	[2504] = { sp = 30 }, -- +30 Spell Power
	[2505] = { sp = 29 }, -- +29 Spell Power
	[2563] = { str = 15 }, -- +15 Strength
	[2564] = { agi = 15 }, -- +15 Agility
	[2565] = { mp5 = 5 }, -- Mana Regen 5 per 5 sec.
	[2567] = { spi = 20 }, -- +20 Spirit
	[2568] = { int = 22 }, -- +22 Intellect
	[2603] = {  }, -- +2 Fishing
	[2613] = {  }, -- +2% Threat
	[2614] = { shadow = 20 }, -- +20 Shadow Spell Power
	[2615] = { frost = 20 }, -- +20 Frost Spell Power
	[2616] = { fire = 20 }, -- +20 Fire Spell Power
	[2617] = { sp = 16 }, -- +16 Spell Power
	[2619] = {  }, -- +15 Fire Resistance
	[2620] = {  }, -- +15 Nature Resistance
	[2621] = {  }, -- 2% Reduced Threat
	[2622] = { dodge = 12 }, -- +12 Dodge Rating
	[2646] = { agi = 25 }, -- +25 Agility
	[2647] = { str = 12 }, -- +12 Strength
	[2648] = { def = 12 }, -- +12 Defense Rating
	[2649] = { sta = 12 }, -- +12 Stamina
	[2650] = { sp = 15 }, -- +15 Spell Power
	[2653] = { bv = 36 }, -- +36 Block Value
	[2654] = { int = 12 }, -- +12 Intellect
	[2655] = { block = 15 }, -- +15 Shield Block Rating
	[2656] = { mp5 = 5 }, -- +5 Health and Mana every 5 sec
	[2657] = { agi = 12 }, -- +12 Agility
	[2658] = { crit = 10, hit = 10 }, -- +10 Hit Rating and +10 Critical Strike Rating
	[2659] = {  }, -- +150 Health
	[2661] = { agi = 6, int = 6, spi = 6, sta = 6, str = 6 }, -- +6 All Stats
	[2662] = { armor = 120 }, -- +120 Armor
	[2664] = {  }, -- +7 Resist All
	[2666] = { int = 30 }, -- +30 Intellect
	[2667] = { ap = 70 }, -- +70 Attack Power
	[2668] = { str = 20 }, -- +20 Strength
	[2669] = { sp = 40 }, -- +40 Spell Power
	[2670] = { agi = 35 }, -- +35 Agility
	[2671] = { arcane = 50, fire = 50 }, -- +50 Arcane and Fire Spell Power
	[2672] = { frost = 54, shadow = 54 }, -- +54 Shadow and Frost Spell Power
	[2673] = {  }, -- Mongoose
	[2674] = {  }, -- Spellsurge
	[2675] = {  }, -- Battlemaster
	[2679] = { mp5 = 8 }, -- 8 Mana per 5 Sec.
	[2722] = { wdmg = 10 }, -- Scope (+10 Damage)
	[2723] = { wdmg = 12 }, -- Scope (+12 Damage)
	[2724] = { mcrit = 28 }, -- Scope (+28 Critical Strike Rating)
	[2745] = { sp = 25, sta = 15 }, -- +25 Spell Power and +15 Stamina
	[2746] = { sp = 35, sta = 20 }, -- +35 Spell Power and +20 Stamina
	[2747] = { sp = 25, sta = 15 }, -- +25 Spell Power and +15 Stamina
	[2748] = { sp = 35, sta = 20 }, -- +35 Spell Power and +20 Stamina
	[2792] = { sta = 8 }, -- +8 Stamina
	[2793] = { def = 8 }, -- +8 Defense Rating
	[2794] = { mp5 = 4 }, -- +4 Mana restored per 5 seconds
	[2841] = { sta = 10 }, -- +10 Stamina
	[2856] = {  }, -- +4 Resilience Rating
	[2857] = { mcrit = 2 }, -- +2 Critical Strike Rating
	[2859] = {  }, -- +3 Resilience Rating
	[2860] = { hit = 3 }, -- +3 Hit Rating
	[2861] = { def = 3 }, -- +3 Defense Rating
	[2862] = {  }, -- +3 Resilience Rating
	[2863] = { int = 3 }, -- +3 Intellect
	[2864] = { crit = 4 }, -- +4 Critical Strike Rating
	[2865] = { mp5 = 2 }, -- +2 mana per 5 sec.
	[2866] = { spi = 3 }, -- +3 Spirit
	[2867] = {  }, -- +2 Resilience Rating
	[2868] = { sta = 6 }, -- +6 Stamina
	[2869] = { int = 4 }, -- +4 Intellect
	[2870] = { parry = 3 }, -- +3 Parry Rating
	[2871] = { dodge = 4 }, -- +4 Dodge Rating
	[2872] = { sp = 5 }, -- +5 Spell Power
	[2873] = { hit = 4 }, -- +4 Hit Rating
	[2874] = { crit = 4 }, -- +4 Critical Strike Rating
	[2875] = { crit = 3 }, -- +3 Critical Strike Rating
	[2876] = { dodge = 3 }, -- +3 Dodge Rating
	[2877] = { agi = 4 }, -- +4 Agility
	[2878] = {  }, -- +4 Resilience Rating
	[2879] = { str = 3 }, -- +3 Strength
	[2880] = { hit = 3 }, -- +3 Hit Rating
	[2881] = { mp5 = 1 }, -- +1 Mana per 5 sec.
	[2882] = { sta = 6 }, -- +6 Stamina
	[2883] = { sta = 4 }, -- +4 Stamina
	[2884] = { crit = 2 }, -- +2 Critical Strike Rating
	[2885] = { crit = 2 }, -- +2 Critical Strike Rating
	[2886] = { hit = 2 }, -- +2 Hit Rating
	[2887] = { crit = 3 }, -- +3 Critical Strike Rating
	[2888] = { bv = 12 }, -- +6 Block Value
	[2889] = { sp = 5 }, -- +5 Spell Power
	[2890] = { spi = 4 }, -- +4 Spirit
	[2892] = { str = 4 }, -- +4 Strength
	[2893] = { agi = 3 }, -- +3 Agility
	[2895] = { sta = 4 }, -- +4 Stamina
	[2900] = { sp = 4 }, -- +4 Spell Power
	[2902] = { crit = 2 }, -- +2 Critical Strike Rating
	[2908] = { hit = 4 }, -- +4 Hit Rating
	[2909] = { hit = 2 }, -- +2 Hit Rating
	[2925] = { sta = 3 }, -- +3 Stamina
	[2926] = { dodge = 2 }, -- +2 Dodge Rating
	[2927] = { str = 4 }, -- +4 Strength
	[2928] = { sp = 12 }, -- +12 Spell Power
	[2929] = {  }, -- +2 Weapon Damage
	[2930] = { sp = 12 }, -- +12 Spell Power
	[2931] = { agi = 4, int = 4, spi = 4, sta = 4, str = 4 }, -- +4 All Stats
	[2932] = { def = 4 }, -- +4 Defense Rating
	[2933] = {  }, -- +15 Resilience Rating
	[2934] = { crit = 10 }, -- +10 Critical Strike Rating
	[2935] = { hit = 15 }, -- +15 Hit Rating
	[2936] = { ap = 8 }, -- +8 Attack Power
	[2937] = { sp = 20 }, -- +20 Spell Power
	[2938] = { spen = 20 }, -- +20 Spell Penetration
	[2939] = { agi = 6 }, -- Minor Speed and +6 Agility
	[2940] = { sta = 9 }, -- Minor Speed and +9 Stamina
	[2941] = { hit = 2 }, -- +2 Hit Rating
	[2951] = { crit = 4 }, -- +4 Critical Strike Rating
	[2952] = { crit = 4 }, -- +4 Critical Strike Rating
	[2953] = { sp = 2 }, -- +2 Spell Power
	[2972] = { block = 4 }, -- +4 Block Rating
	[2973] = { ap = 6 }, -- +6 Attack Power
	[2974] = { sp = 4 }, -- +4 Spell Power
	[2975] = { bv = 10 }, -- +5 Block Value
	[2976] = { def = 2 }, -- +2 Defense Rating
	[2984] = {  }, -- +8 Shadow Resist
	[2985] = {  }, -- +8 Fire Resist
	[2987] = {  }, -- +8 Frost Resist
	[2988] = {  }, -- +8 Nature Resist
	[2989] = {  }, -- +8 Arcane Resist
	[2998] = {  }, -- +7 All Resistances
	[2999] = { def = 16, dodge = 17 }, -- +16 Defense Rating and +17 Dodge Rating
	[3001] = { mp5 = 9, sp = 19 }, -- +19 Spell Power and +9 Mana every 5 seconds
	[3002] = { hit = 14, sp = 22 }, -- +22 Spell Power and +14 Hit Rating
	[3003] = { ap = 34, hit = 16 }, -- +34 Attack Power and +16 Hit Rating
	[3004] = { sta = 18 }, -- +18 Stamina and +20 Resilience Rating
	[3005] = {  }, -- +20 Nature Resistance
	[3006] = {  }, -- +20 Arcane Resistance
	[3007] = {  }, -- +20 Fire Resistance
	[3008] = {  }, -- +20 Frost Resistance
	[3009] = {  }, -- +20 Shadow Resistance
	[3010] = { ap = 40, crit = 10 }, -- +40 Attack Power and +10 Critical Strike Rating
	[3011] = { agi = 10, sta = 30 }, -- +30 Stamina and +10 Agility
	[3012] = { ap = 50, crit = 12 }, -- +50 Attack Power and +12 Critical Strike Rating
	[3013] = { agi = 12, sta = 40 }, -- +40 Stamina and +12 Agility
	[3015] = { str = 2 }, -- +2 Strength
	[3016] = { int = 2 }, -- +2 Intellect
	[3017] = { block = 3 }, -- +3 Block Rating
	[3092] = { crit = 3 }, -- +3 Critical Strike Rating
	[3094] = { exp = 4 }, -- +4 Expertise Rating
	[3096] = { int = 16, str = 17 }, -- +17 Strength and +16 Intellect
	[3097] = { spi = 2 }, -- +2 Spirit
	[3098] = { sp = 2 }, -- +2 Spell Power
	[3114] = { ap = 4 }, -- +4 Attack Power
	[3149] = { agi = 2 }, -- +2 Agility
	[3150] = { mp5 = 7 }, -- +7 mana every 5 sec.
	[3151] = { sp = 2 }, -- +2 Spell Power
	[3152] = { crit = 2 }, -- +2 Critical Strike Rating
	[3153] = { sp = 2 }, -- +2 Spell Power
	[3164] = { sta = 3 }, -- +3 Stamina
	[3205] = { crit = 3 }, -- +3 Critical Strike Rating
	[3222] = { agi = 20 }, -- +20 Agility
	[3223] = { parry = 15 }, -- Adamantite Weapon Chain
	[3225] = {  }, -- Executioner
	[3229] = {  }, -- +12 Resilience Rating
	[3233] = {  }, -- +250 Mana
	[3238] = {  }, -- Gatherer
	[3246] = { sp = 28 }, -- +28 Spell Power
	[3252] = { agi = 8, int = 8, spi = 8, sta = 8, str = 8 }, -- +8 All Stats
	[3260] = { armor = 240 }, -- +240 Armor
	[3263] = { crit = 4 }, -- +4 Critical Strike Rating
	[3267] = { haste = 4 }, -- +4 Haste Rating
	[3273] = {  }, -- Deathfrost
	[3329] = { sta = 12 }, -- +12 Stamina
	[3824] = { ap = 24 }, -- +24 Attack Power
	[3825] = { haste = 15 }, -- +15 Haste Rating
	[3846] = { sp = 40 }, -- +40 Spell Power
	[3858] = { hit = 5 }, -- +5 Hit Rating
}) do if G.enchantStats[k] == nil then G.enchantStats[k] = v end end

for k, v in pairs({
	[24] = "+5 Mana",
	[41] = "+5 Health",
	[44] = "Absorption (10)",
	[63] = "Absorption (25)",
	[65] = "+1 All Resistances",
	[66] = "+1 Stamina",
	[90] = "+4 Agility",
	[94] = "+4 Intellect",
	[106] = "+4 Strength",
	[113] = "+4 Defense Rating",
	[241] = "+2 Weapon Damage",
	[242] = "+15 Health",
	[243] = "+1 Spirit",
	[246] = "+20 Mana",
	[247] = "+1 Agility",
	[248] = "+1 Strength",
	[249] = "+2 Beastslaying",
	[250] = "+1  Weapon Damage",
	[254] = "+25 Health",
	[255] = "+3 Spirit",
	[256] = "+5 Fire Resistance",
	[368] = "+12 Agility",
	[369] = "+12 Intellect",
	[684] = "+15 Strength",
	[723] = "+3 Intellect",
	[724] = "+3 Stamina",
	[744] = "+20 Armor",
	[783] = "+10 Armor",
	[803] = "Fiery Weapon",
	[804] = "+10 Shadow Resistance",
	[805] = "+4 Weapon Damage",
	[823] = "+3 Strength",
	[843] = "+30 Mana",
	[844] = "+2 Mining",
	[845] = "+2 Herbalism",
	[846] = "+5 Fishing",
	[847] = "+1 All Stats",
	[848] = "+30 Armor",
	[849] = "+3 Agility",
	[850] = "+35 Health",
	[851] = "+5 Spirit",
	[852] = "+5 Stamina",
	[853] = "+6 Beastslaying",
	[854] = "+6 Elemental Slayer",
	[856] = "+5 Strength",
	[857] = "+50 Mana",
	[863] = "+10 Shield Block Rating",
	[865] = "+5 Skinning",
	[866] = "+2 All Stats",
	[884] = "+50 Armor",
	[903] = "+3 All Resistances",
	[904] = "+5 Agility",
	[905] = "+5 Intellect",
	[906] = "+5 Mining",
	[907] = "+7 Spirit",
	[908] = "+50 Health",
	[909] = "+5 Herbalism",
	[910] = "Increased Stealth",
	[911] = "Minor Speed Increase",
	[912] = "Demonslaying",
	[913] = "+65 Mana",
	[923] = "+5 Defense Rating",
	[924] = "+2 Defense Rating",
	[925] = "+3 Defense Rating",
	[926] = "+8 Frost Resistance",
	[927] = "+7 Strength",
	[928] = "+3 All Stats",
	[929] = "+7 Stamina",
	[930] = "+2% Mount Speed",
	[931] = "+10 Haste Rating",
	[943] = "+3 Weapon Damage",
	[963] = "+7 Weapon Damage",
	[1071] = "+18 Stamina",
	[1119] = "+16 Intellect",
	[1144] = "+15 Spirit",
	[1257] = "+15 Arcane Resistance",
	[1441] = "+15 Shadow Resistance",
	[1584] = "+6 Attack Power",
	[1585] = "+8 Attack Power",
	[1593] = "+24 Attack Power",
	[1594] = "+26 Attack Power",
	[1600] = "+38 Attack Power",
	[1883] = "+7 Intellect",
	[1884] = "+9 Spirit",
	[1885] = "+9 Strength",
	[1886] = "+9 Stamina",
	[1887] = "+7 Agility",
	[1888] = "+5 All Resistances",
	[1889] = "+70 Armor",
	[1890] = "+4 Mana and Health every 5 sec",
	[1891] = "+4 All Stats",
	[1892] = "+100 Health",
	[1893] = "+100 Mana",
	[1894] = "Icy Weapon",
	[1896] = "+9 Weapon Damage",
	[1897] = "+5 Weapon Damage",
	[1898] = "Lifestealing",
	[1899] = "Unholy Weapon",
	[1900] = "Crusader",
	[1903] = "+9 Spirit",
	[1904] = "+9 Intellect",
	[1951] = "+16 Defense Rating",
	[2322] = "+19 Spell Power",
	[2443] = "+7 Frost Spell Damage",
	[2463] = "+7 Fire Resistance",
	[2504] = "+30 Spell Power",
	[2505] = "+29 Spell Power",
	[2563] = "+15 Strength",
	[2564] = "+15 Agility",
	[2565] = "Mana Regen 5 per 5 sec.",
	[2567] = "+20 Spirit",
	[2568] = "+22 Intellect",
	[2603] = "+2 Fishing",
	[2613] = "+2% Threat",
	[2614] = "+20 Shadow Spell Power",
	[2615] = "+20 Frost Spell Power",
	[2616] = "+20 Fire Spell Power",
	[2617] = "+16 Spell Power",
	[2619] = "+15 Fire Resistance",
	[2620] = "+15 Nature Resistance",
	[2621] = "2% Reduced Threat",
	[2622] = "+12 Dodge Rating",
	[2646] = "+25 Agility",
	[2647] = "+12 Strength",
	[2648] = "+12 Defense Rating",
	[2649] = "+12 Stamina",
	[2650] = "+15 Spell Power",
	[2653] = "+36 Block Value",
	[2654] = "+12 Intellect",
	[2655] = "+15 Shield Block Rating",
	[2656] = "+5 Health and Mana every 5 sec",
	[2657] = "+12 Agility",
	[2658] = "+10 Hit Rating and +10 Critical Strike Rating",
	[2659] = "+150 Health",
	[2661] = "+6 All Stats",
	[2662] = "+120 Armor",
	[2664] = "+7 Resist All",
	[2666] = "+30 Intellect",
	[2667] = "+70 Attack Power",
	[2668] = "+20 Strength",
	[2669] = "+40 Spell Power",
	[2670] = "+35 Agility",
	[2671] = "+50 Arcane and Fire Spell Power",
	[2672] = "+54 Shadow and Frost Spell Power",
	[2673] = "Mongoose",
	[2674] = "Spellsurge",
	[2675] = "Battlemaster",
	[2679] = "8 Mana per 5 Sec.",
	[2722] = "Scope (+10 Damage)",
	[2723] = "Scope (+12 Damage)",
	[2724] = "Scope (+28 Critical Strike Rating)",
	[2745] = "+25 Spell Power and +15 Stamina",
	[2746] = "+35 Spell Power and +20 Stamina",
	[2747] = "+25 Spell Power and +15 Stamina",
	[2748] = "+35 Spell Power and +20 Stamina",
	[2792] = "+8 Stamina",
	[2793] = "+8 Defense Rating",
	[2794] = "+4 Mana restored per 5 seconds",
	[2841] = "+10 Stamina",
	[2856] = "+4 Resilience Rating",
	[2857] = "+2 Critical Strike Rating",
	[2859] = "+3 Resilience Rating",
	[2860] = "+3 Hit Rating",
	[2861] = "+3 Defense Rating",
	[2862] = "+3 Resilience Rating",
	[2863] = "+3 Intellect",
	[2864] = "+4 Critical Strike Rating",
	[2865] = "+2 mana per 5 sec.",
	[2866] = "+3 Spirit",
	[2867] = "+2 Resilience Rating",
	[2868] = "+6 Stamina",
	[2869] = "+4 Intellect",
	[2870] = "+3 Parry Rating",
	[2871] = "+4 Dodge Rating",
	[2872] = "+5 Spell Power",
	[2873] = "+4 Hit Rating",
	[2874] = "+4 Critical Strike Rating",
	[2875] = "+3 Critical Strike Rating",
	[2876] = "+3 Dodge Rating",
	[2877] = "+4 Agility",
	[2878] = "+4 Resilience Rating",
	[2879] = "+3 Strength",
	[2880] = "+3 Hit Rating",
	[2881] = "+1 Mana per 5 sec.",
	[2882] = "+6 Stamina",
	[2883] = "+4 Stamina",
	[2884] = "+2 Critical Strike Rating",
	[2885] = "+2 Critical Strike Rating",
	[2886] = "+2 Hit Rating",
	[2887] = "+3 Critical Strike Rating",
	[2888] = "+6 Block Value",
	[2889] = "+5 Spell Power",
	[2890] = "+4 Spirit",
	[2892] = "+4 Strength",
	[2893] = "+3 Agility",
	[2895] = "+4 Stamina",
	[2900] = "+4 Spell Power",
	[2902] = "+2 Critical Strike Rating",
	[2908] = "+4 Hit Rating",
	[2909] = "+2 Hit Rating",
	[2925] = "+3 Stamina",
	[2926] = "+2 Dodge Rating",
	[2927] = "+4 Strength",
	[2928] = "+12 Spell Power",
	[2929] = "+2 Weapon Damage",
	[2930] = "+12 Spell Power",
	[2931] = "+4 All Stats",
	[2932] = "+4 Defense Rating",
	[2933] = "+15 Resilience Rating",
	[2934] = "+10 Critical Strike Rating",
	[2935] = "+15 Hit Rating",
	[2936] = "+8 Attack Power",
	[2937] = "+20 Spell Power",
	[2938] = "+20 Spell Penetration",
	[2939] = "Minor Speed and +6 Agility",
	[2940] = "Minor Speed and +9 Stamina",
	[2941] = "+2 Hit Rating",
	[2951] = "+4 Critical Strike Rating",
	[2952] = "+4 Critical Strike Rating",
	[2953] = "+2 Spell Power",
	[2972] = "+4 Block Rating",
	[2973] = "+6 Attack Power",
	[2974] = "+4 Spell Power",
	[2975] = "+5 Block Value",
	[2976] = "+2 Defense Rating",
	[2984] = "+8 Shadow Resist",
	[2985] = "+8 Fire Resist",
	[2987] = "+8 Frost Resist",
	[2988] = "+8 Nature Resist",
	[2989] = "+8 Arcane Resist",
	[2998] = "+7 All Resistances",
	[2999] = "+16 Defense Rating and +17 Dodge Rating",
	[3001] = "+19 Spell Power and +9 Mana every 5 seconds",
	[3002] = "+22 Spell Power and +14 Hit Rating",
	[3003] = "+34 Attack Power and +16 Hit Rating",
	[3004] = "+18 Stamina and +20 Resilience Rating",
	[3005] = "+20 Nature Resistance",
	[3006] = "+20 Arcane Resistance",
	[3007] = "+20 Fire Resistance",
	[3008] = "+20 Frost Resistance",
	[3009] = "+20 Shadow Resistance",
	[3010] = "+40 Attack Power and +10 Critical Strike Rating",
	[3011] = "+30 Stamina and +10 Agility",
	[3012] = "+50 Attack Power and +12 Critical Strike Rating",
	[3013] = "+40 Stamina and +12 Agility",
	[3015] = "+2 Strength",
	[3016] = "+2 Intellect",
	[3017] = "+3 Block Rating",
	[3092] = "+3 Critical Strike Rating",
	[3094] = "+4 Expertise Rating",
	[3096] = "+17 Strength and +16 Intellect",
	[3097] = "+2 Spirit",
	[3098] = "+2 Spell Power",
	[3114] = "+4 Attack Power",
	[3149] = "+2 Agility",
	[3150] = "+7 mana every 5 sec.",
	[3151] = "+2 Spell Power",
	[3152] = "+2 Critical Strike Rating",
	[3153] = "+2 Spell Power",
	[3164] = "+3 Stamina",
	[3205] = "+3 Critical Strike Rating",
	[3222] = "+20 Agility",
	[3223] = "Adamantite Weapon Chain",
	[3225] = "Executioner",
	[3229] = "+12 Resilience Rating",
	[3233] = "+250 Mana",
	[3238] = "Gatherer",
	[3246] = "+28 Spell Power",
	[3252] = "+8 All Stats",
	[3260] = "+240 Armor",
	[3263] = "+4 Critical Strike Rating",
	[3267] = "+4 Haste Rating",
	[3273] = "Deathfrost",
	[3329] = "+12 Stamina",
	[3824] = "+24 Attack Power",
	[3825] = "+15 Haste Rating",
	[3846] = "+40 Spell Power",
	[3858] = "+5 Hit Rating",
}) do if G.enchantNames[k] == nil then G.enchantNames[k] = v end end

for k, v in pairs({
}) do if G.enchantProcs[k] == nil then G.enchantProcs[k] = v end end

G.consumablesTBC = {
	ROGUE_SWORDS = {
		{ 22854, "" }, -- Flask of Relentless Assault
		{ 22831, "", false, 22854 }, -- Elixir of Major Agility
		{ 21927, "Put it on your main hand." }, -- Instant Poison VII
		{ 22054, "Put it on your off hand, the faster weapon." }, -- Deadly Poison VII
		{ 33872, "" }, -- Spicy Hot Talbuk
		{ 22838, "" }, -- Haste Potion
		{ 22829, "" }, -- Super Healing Potion
		{ 7676, "" }, -- Thistle Tea
	},
	ROGUE_DAGGERS = {
		{ 22854, "" }, -- Flask of Relentless Assault
		{ 22831, "", false, 22854 }, -- Elixir of Major Agility
		{ 21927, "Put it on your main hand." }, -- Instant Poison VII
		{ 22054, "Put it on your off hand, the faster dagger." }, -- Deadly Poison VII
		{ 33872, "" }, -- Spicy Hot Talbuk
		{ 22838, "" }, -- Haste Potion
		{ 22829, "" }, -- Super Healing Potion
		{ 7676, "" }, -- Thistle Tea
	},
	PRIEST_HEAL = {
		{ 22853, "" }, -- Flask of Mighty Restoration
		{ 22825, "", false, 22853 }, -- Elixir of Healing Power
		{ 22840, "With Elixir of Healing Power, in place of the flask." }, -- Elixir of Major Mageblood
		{ 22521, "Put it on your weapon." }, -- Superior Mana Oil
		{ 27666, "" }, -- Golden Fish Sticks
		{ 22832, "" }, -- Super Mana Potion
		{ 20520, "Costs some health." }, -- Dark Rune
	},
	MAGE_ARCANE = {
		{ 22861, "" }, -- Flask of Blinding Light
		{ 28103, "", false, 22861 }, -- Adept's Elixir
		{ 32067, "With Adept's Elixir, in place of the flask." }, -- Elixir of Draenic Wisdom
		{ 22522, "Put it on your weapon." }, -- Superior Wizard Oil
		{ 27657, "" }, -- Blackened Basilisk
		{ 22839, "" }, -- Destruction Potion
		{ 22832, "" }, -- Super Mana Potion
	},
	MAGE_FIRE = {
		{ 22866, "" }, -- Flask of Pure Death
		{ 22833, "", false, 22866 }, -- Elixir of Major Firepower
		{ 32067, "With Elixir of Major Firepower, in place of the flask." }, -- Elixir of Draenic Wisdom
		{ 22522, "Put it on your weapon." }, -- Superior Wizard Oil
		{ 27657, "" }, -- Blackened Basilisk
		{ 22839, "" }, -- Destruction Potion
		{ 22832, "" }, -- Super Mana Potion
	},
	MAGE_FROST = {
		{ 22866, "" }, -- Flask of Pure Death
		{ 22827, "", false, 22866 }, -- Elixir of Major Frost Power
		{ 32067, "With Elixir of Major Frost Power, in place of the flask." }, -- Elixir of Draenic Wisdom
		{ 22522, "Put it on your weapon." }, -- Superior Wizard Oil
		{ 27657, "" }, -- Blackened Basilisk
		{ 22839, "" }, -- Destruction Potion
		{ 22832, "" }, -- Super Mana Potion
	},
	PRIEST_SHADOW = {
		{ 22866, "" }, -- Flask of Pure Death
		{ 22835, "", false, 22866 }, -- Elixir of Major Shadow Power
		{ 32067, "With Elixir of Major Shadow Power, in place of the flask." }, -- Elixir of Draenic Wisdom
		{ 22522, "Put it on your weapon." }, -- Superior Wizard Oil
		{ 31673, "" }, -- Crunchy Serpent
		{ 22839, "" }, -- Destruction Potion
		{ 22832, "" }, -- Super Mana Potion
	},
}

for k, v in pairs({
	[22825] = 1, -- Elixir of Healing Power
	[22827] = 1, -- Elixir of Major Frost Power
	[22831] = 1, -- Elixir of Major Agility
	[22833] = 1, -- Elixir of Major Firepower
	[22835] = 1, -- Elixir of Major Shadow Power
	[22840] = 2, -- Elixir of Major Mageblood
	[22853] = 3, -- Flask of Mighty Restoration
	[22854] = 3, -- Flask of Relentless Assault
	[22861] = 3, -- Flask of Blinding Light
	[22866] = 3, -- Flask of Pure Death
	[28103] = 1, -- Adept's Elixir
	[32067] = 2, -- Elixir of Draenic Wisdom
}) do if G.elixirs[k] == nil then G.elixirs[k] = v end end

G.professionConsumablesTBC = {
}

-- gemInfo[id] = { colour bits it matches (1 meta, 2 red, 4 yellow, 8 blue), enchant, stats, meta = { { colour,
--   comparator, other colour, count } } }; gems[profile] = { red = { entries }, yellow, blue, meta }, entries
--   as the consumables' ({ id, note, later option, cheaper choice for })
G.gems = {
	ROGUE_SWORDS = {
		red = {
			{ 32194, "" }, -- Delicate Crimson Spinel
			{ 24028, "", false, 32194 }, -- Delicate Living Ruby
			{ 23097, "" }, -- Delicate Blood Garnet
		},
		yellow = {
			{ 32220, "" }, -- Glinting Pyrestone
			{ 24061, "", false, 32220 }, -- Glinting Noble Topaz
			{ 23100, "" }, -- Glinting Flame Spessarite
		},
		blue = {
			{ 32212, "" }, -- Shifting Shadowsong Amethyst
			{ 24055, "", false, 32212 }, -- Shifting Nightseye
			{ 23110, "" }, -- Shifting Shadow Draenite
		},
		meta = {
			{ 32409, "" }, -- Relentless Earthstorm Diamond
		},
	},
	ROGUE_DAGGERS = {
		red = {
			{ 32194, "" }, -- Delicate Crimson Spinel
			{ 24028, "", false, 32194 }, -- Delicate Living Ruby
			{ 23097, "" }, -- Delicate Blood Garnet
		},
		yellow = {
			{ 32220, "" }, -- Glinting Pyrestone
			{ 24061, "", false, 32220 }, -- Glinting Noble Topaz
			{ 23100, "" }, -- Glinting Flame Spessarite
		},
		blue = {
			{ 32212, "" }, -- Shifting Shadowsong Amethyst
			{ 24055, "", false, 32212 }, -- Shifting Nightseye
			{ 23110, "" }, -- Shifting Shadow Draenite
		},
		meta = {
			{ 32409, "" }, -- Relentless Earthstorm Diamond
		},
	},
	PRIEST_HEAL = {
		red = {
			{ 32195, "" }, -- Teardrop Crimson Spinel
			{ 24029, "", false, 32195 }, -- Teardrop Living Ruby
			{ 23094, "" }, -- Teardrop Blood Garnet
		},
		yellow = {
			{ 32219, "" }, -- Luminous Pyrestone
			{ 24060, "", false, 32219 }, -- Luminous Noble Topaz
			{ 23099, "" }, -- Luminous Flame Spessarite
		},
		blue = {
			{ 32216, "" }, -- Royal Shadowsong Amethyst
			{ 24057, "", false, 32216 }, -- Royal Nightseye
			{ 23109, "" }, -- Royal Shadow Draenite
		},
		meta = {
			{ 25901, "" }, -- Insightful Earthstorm Diamond
		},
	},
	PRIEST_SHADOW = {
		red = {
			{ 32196, "" }, -- Runed Crimson Spinel
			{ 24030, "", false, 32196 }, -- Runed Living Ruby
			{ 23096, "" }, -- Runed Blood Garnet
		},
		yellow = {
			{ 32221, "" }, -- Veiled Pyrestone
			{ 31867, "", false, 32221 }, -- Veiled Noble Topaz
			{ 31866, "" }, -- Veiled Flame Spessarite
		},
		blue = {
			{ 32215, "" }, -- Glowing Shadowsong Amethyst
			{ 24056, "", false, 32215 }, -- Glowing Nightseye
			{ 23108, "" }, -- Glowing Shadow Draenite
		},
		meta = {
			{ 34220, "" }, -- Chaotic Skyfire Diamond
		},
	},
	MAGE_ARCANE = {
		red = {
			{ 32196, "" }, -- Runed Crimson Spinel
			{ 24030, "", false, 32196 }, -- Runed Living Ruby
			{ 23096, "" }, -- Runed Blood Garnet
		},
		yellow = {
			{ 32221, "" }, -- Veiled Pyrestone
			{ 31867, "", false, 32221 }, -- Veiled Noble Topaz
			{ 31866, "" }, -- Veiled Flame Spessarite
		},
		blue = {
			{ 32215, "" }, -- Glowing Shadowsong Amethyst
			{ 24056, "", false, 32215 }, -- Glowing Nightseye
			{ 23108, "" }, -- Glowing Shadow Draenite
		},
		meta = {
			{ 34220, "" }, -- Chaotic Skyfire Diamond
		},
	},
	MAGE_FIRE = {
		red = {
			{ 32196, "" }, -- Runed Crimson Spinel
			{ 24030, "", false, 32196 }, -- Runed Living Ruby
			{ 23096, "" }, -- Runed Blood Garnet
		},
		yellow = {
			{ 32221, "" }, -- Veiled Pyrestone
			{ 31867, "", false, 32221 }, -- Veiled Noble Topaz
			{ 31866, "" }, -- Veiled Flame Spessarite
		},
		blue = {
			{ 32215, "" }, -- Glowing Shadowsong Amethyst
			{ 24056, "", false, 32215 }, -- Glowing Nightseye
			{ 23108, "" }, -- Glowing Shadow Draenite
		},
		meta = {
			{ 34220, "" }, -- Chaotic Skyfire Diamond
		},
	},
	MAGE_FROST = {
		red = {
			{ 32196, "" }, -- Runed Crimson Spinel
			{ 24030, "", false, 32196 }, -- Runed Living Ruby
			{ 23096, "" }, -- Runed Blood Garnet
		},
		yellow = {
			{ 32221, "" }, -- Veiled Pyrestone
			{ 31867, "", false, 32221 }, -- Veiled Noble Topaz
			{ 31866, "" }, -- Veiled Flame Spessarite
		},
		blue = {
			{ 32215, "" }, -- Glowing Shadowsong Amethyst
			{ 24056, "", false, 32215 }, -- Glowing Nightseye
			{ 23108, "" }, -- Glowing Shadow Draenite
		},
		meta = {
			{ 34220, "" }, -- Chaotic Skyfire Diamond
		},
	},
}
G.gemInfo = {
	[23094] = { 2, 2690, { sp = 7 } }, -- Teardrop Blood Garnet
	[23096] = { 2, 2692, { sp = 7 } }, -- Runed Blood Garnet
	[23097] = { 2, 2693, { agi = 6 } }, -- Delicate Blood Garnet
	[23099] = { 6, 2705, { int = 3, sp = 4 } }, -- Luminous Flame Spessarite
	[23100] = { 6, 2755, { agi = 3, hit = 3 } }, -- Glinting Flame Spessarite
	[23108] = { 10, 2708, { sp = 4, sta = 4 } }, -- Glowing Shadow Draenite
	[23109] = { 10, 2709, { mp5 = 2, sp = 4 } }, -- Royal Shadow Draenite
	[23110] = { 10, 2710, { agi = 3, sta = 4 } }, -- Shifting Shadow Draenite
	[24028] = { 2, 2726, { agi = 8 } }, -- Delicate Living Ruby
	[24029] = { 2, 2727, { sp = 9 } }, -- Teardrop Living Ruby
	[24030] = { 2, 2728, { sp = 9 } }, -- Runed Living Ruby
	[24055] = { 10, 2739, { agi = 4, sta = 6 } }, -- Shifting Nightseye
	[24056] = { 10, 2740, { sp = 5, sta = 6 } }, -- Glowing Nightseye
	[24057] = { 10, 2741, { mp5 = 2, sp = 5 } }, -- Royal Nightseye
	[24060] = { 6, 2742, { int = 4, sp = 5 } }, -- Luminous Noble Topaz
	[24061] = { 6, 2756, { agi = 4, hit = 4 } }, -- Glinting Noble Topaz
	[25901] = { 1, 2835, { int = 12 }, meta = { { 2, 5, 0, 2 }, { 3, 5, 0, 2 }, { 4, 5, 0, 2 } } }, -- Insightful Earthstorm Diamond
	[31866] = { 6, 3110, { hit = 3, sp = 4 } }, -- Veiled Flame Spessarite
	[31867] = { 6, 3111, { hit = 4, sp = 5 } }, -- Veiled Noble Topaz
	[32194] = { 2, 3116, { agi = 10 } }, -- Delicate Crimson Spinel
	[32195] = { 2, 3117, { sp = 12 } }, -- Teardrop Crimson Spinel
	[32196] = { 2, 3118, { sp = 12 } }, -- Runed Crimson Spinel
	[32212] = { 10, 3134, { agi = 5, sta = 7 } }, -- Shifting Shadowsong Amethyst
	[32215] = { 10, 3137, { sp = 6, sta = 7 } }, -- Glowing Shadowsong Amethyst
	[32216] = { 10, 3138, { mp5 = 3, sp = 6 } }, -- Royal Shadowsong Amethyst
	[32219] = { 6, 3141, { int = 5, sp = 6 } }, -- Luminous Pyrestone
	[32220] = { 6, 3142, { agi = 5, hit = 5 } }, -- Glinting Pyrestone
	[32221] = { 6, 3143, { hit = 5, sp = 6 } }, -- Veiled Pyrestone
	[32409] = { 1, 3154, { agi = 12 }, meta = { { 2, 5, 0, 2 }, { 3, 5, 0, 2 }, { 4, 5, 0, 2 } } }, -- Relentless Earthstorm Diamond
	[34220] = { 1, 3261, { crit = 12 }, meta = { { 4, 5, 0, 2 } } }, -- Chaotic Skyfire Diamond
}

for k, v in pairs({
	[7676] = { "Thistle Tea", 1, 5, { { "X", "Crafted: Cooking", 185, 60, 8, "recipe sold by Smudge Thunderwood", 0 } } },
	[20520] = { "Dark Rune", 2, 0, {  } },
	[21927] = { "Instant Poison VII", 1, 68, { { "V", "Jasper Fel <Shady Dealer>", 500, 0, 0, 8 }, { "V", "Sloan McCoy <Poison Supplier>", 500, 0, 0, 8 }, { "V", "Samor Festivus <Shady Dealer>", 500, 0, 0, 8 }, { "V", "Sly Garrett <Shady Goods>", 500, 0, 0, 8 }, { "V", "Gerald Crawley <Poison Supplier>", 500, 0, 0, 8 }, { "V", "Malissa <Poison Supplier>", 500, 0, 0, 8 }, { "V", "Rekkul <Poison Vendor>", 500, 0, 0, 8 }, { "V", "Hula'mahi <Reagents and Herbs>", 500, 0, 0, 8 }, { "V", "Jaysin Lanyda <Poisons & Reagents>", 500, 0, 0, 8 }, { "V", "Patrice Dwyer <Poison Supplies>", 500, 0, 0, 8 }, { "V", "Kyrai <Poison Vendor>", 500, 0, 0, 8 }, { "V", "Fahran Silentblade <Tools & Supplies>", 500, 0, 0, 8 }, { "V", "Ezekiel Graves <Poison Vendor>", 500, 0, 0, 8 }, { "V", "Tynnus Venomsprout <Shady Dealer>", 500, 0, 0, 8 }, { "V", "Smudge Thunderwood <Poison Vendor>", 500, 0, 0, 8 }, { "V", "Khur Hornstriker <Reagent Vendor>", 500, 0, 0, 8 }, { "V", "Eralan <Poison Supplies>", 500, 0, 0, 8 }, { "V", "Apothecary Antonivich <Master Alchemy Trainer>", 500, 0, 0, 8 }, { "V", "Darlia <Poison Supplies>", 500, 0, 0, 8 }, { "V", "Magus Zabraxis <Reagents>", 500, 0, 0, 8 }, { "V", "Noraani <Reagent Merchant>", 500, 0, 0, 8 }, { "V", "Timothy Daniels <The Specialist>", 500, 0, 0, 8 }, { "V", "Alchemist Gribble <Master Alchemy Trainer>", 500, 0, 0, 8 }, { "V", "Vanteg <Reagents & Poison Supplies>", 500, 0, 0, 8 }, { "V", "Ogir <Reagents & Poison Supplies>", 500, 0, 0, 8 }, { "V", "Karokka <Poison Supplies>", 500, 0, 0, 8 }, { "V", "Mahir Redstroke <Dagger Vendor>", 500, 0, 0, 8 }, { "V", "\"Slim\" <Shady Dealer>", 500, 0, 0, 8 }, { "V", "Bortega <Reagents & Poison Supplies>", 500, 0, 0, 8 }, { "V", "Dealer Dunar <General Provisioner>", 500, 0, 0, 8 }, { "V", "Noko Moonwhisper <Reagents>", 500, 0, 0, 8 }, { "V", "Dealer Tariq <Shady Dealer>", 500, 0, 0, 8 }, { "V", "Sab'aoth <Reagents & Poison Supplies>", 500, 0, 0, 8 }, { "V", "Rumpus <Reagents & Poison Supplies>", 500, 0, 0, 8 }, { "V", "Mortog Steamhead", 500, 0, 0, 8 }, { "V", "Sereth Duskbringer <Poison Supplier>", 500, 0, 0, 12 }, { "V", "Miles Sidney <Poison Supplies>", 500, 0, 0, 8 } } },
	[22054] = { "Deadly Poison VII", 1, 70, { { "V", "Jasper Fel <Shady Dealer>", 600, 0, 0, 8 }, { "V", "Sloan McCoy <Poison Supplier>", 600, 0, 0, 8 }, { "V", "Samor Festivus <Shady Dealer>", 600, 0, 0, 8 }, { "V", "Sly Garrett <Shady Goods>", 600, 0, 0, 8 }, { "V", "Gerald Crawley <Poison Supplier>", 600, 0, 0, 8 }, { "V", "Malissa <Poison Supplier>", 600, 0, 0, 8 }, { "V", "Rekkul <Poison Vendor>", 600, 0, 0, 8 }, { "V", "Hula'mahi <Reagents and Herbs>", 600, 0, 0, 8 }, { "V", "Jaysin Lanyda <Poisons & Reagents>", 600, 0, 0, 8 }, { "V", "Patrice Dwyer <Poison Supplies>", 600, 0, 0, 8 }, { "V", "Kyrai <Poison Vendor>", 600, 0, 0, 8 }, { "V", "Fahran Silentblade <Tools & Supplies>", 600, 0, 0, 8 }, { "V", "Ezekiel Graves <Poison Vendor>", 600, 0, 0, 8 }, { "V", "Tynnus Venomsprout <Shady Dealer>", 600, 0, 0, 8 }, { "V", "Smudge Thunderwood <Poison Vendor>", 600, 0, 0, 8 }, { "V", "Khur Hornstriker <Reagent Vendor>", 600, 0, 0, 8 }, { "V", "Eralan <Poison Supplies>", 600, 0, 0, 8 }, { "V", "Apothecary Antonivich <Master Alchemy Trainer>", 600, 0, 0, 8 }, { "V", "Darlia <Poison Supplies>", 600, 0, 0, 8 }, { "V", "Magus Zabraxis <Reagents>", 600, 0, 0, 8 }, { "V", "Noraani <Reagent Merchant>", 600, 0, 0, 8 }, { "V", "Timothy Daniels <The Specialist>", 600, 0, 0, 8 }, { "V", "Alchemist Gribble <Master Alchemy Trainer>", 600, 0, 0, 8 }, { "V", "Vanteg <Reagents & Poison Supplies>", 600, 0, 0, 8 }, { "V", "Ogir <Reagents & Poison Supplies>", 600, 0, 0, 8 }, { "V", "Karokka <Poison Supplies>", 600, 0, 0, 8 }, { "V", "Mahir Redstroke <Dagger Vendor>", 600, 0, 0, 8 }, { "V", "\"Slim\" <Shady Dealer>", 600, 0, 0, 8 }, { "V", "Bortega <Reagents & Poison Supplies>", 600, 0, 0, 8 }, { "V", "Dealer Dunar <General Provisioner>", 600, 0, 0, 8 }, { "V", "Noko Moonwhisper <Reagents>", 600, 0, 0, 8 }, { "V", "Dealer Tariq <Shady Dealer>", 600, 0, 0, 8 }, { "V", "Sab'aoth <Reagents & Poison Supplies>", 600, 0, 0, 8 }, { "V", "Rumpus <Reagents & Poison Supplies>", 600, 0, 0, 8 }, { "V", "Mortog Steamhead", 600, 0, 0, 8 }, { "V", "Sereth Duskbringer <Poison Supplier>", 600, 0, 0, 12 }, { "V", "Miles Sidney <Poison Supplies>", 600, 0, 0, 8 } } },
	[22521] = { "Superior Mana Oil", 1, 52, { { "X", "Crafted: Enchanting", 333, 310, 8, "recipe sold by Lyna", 0 } } },
	[22522] = { "Superior Wizard Oil", 1, 58, { { "X", "Crafted: Enchanting", 333, 340, 8, "recipe sold by Lyna", 0 } } },
	[22825] = { "Elixir of Healing Power", 1, 50, { { "X", "Crafted: Alchemy", 171, 310, 8, "from a trainer", 0 } } },
	[22827] = { "Elixir of Major Frost Power", 1, 50, { { "X", "Crafted: Alchemy", 171, 320, 8, "recipe sold by Haalrun", 0 } } },
	[22829] = { "Super Healing Potion", 1, 55, { { "D", 568, 0.247, "Amani'shi Berserker, Amani'shi Handler, Amani'shi Flame Caster and others" }, { "D", 560, 0.04, "Lordaeron Sentry, Lordaeron Watchman" }, { "D", 10560, 0.04, "Lordaeron Sentry, Lordaeron Watchman" }, { "D", 580, 0.277, "Sunblade Vindicator, Sunblade Dusk Priest, Sunblade Dawn Priest and others" }, { "D", 10547, 0.247, "Coilfang Observer, Coilfang Collaborator, Wastewalker Slave and others" }, { "D", 565, 0.04, "Lair Brute, Gronn-Priest" }, { "D", 552, 0.232, "Arcatraz Warder, Arcatraz Defender, Negaton Warp-Master and others" }, { "D", 10552, 0.232, "Arcatraz Warder, Arcatraz Defender, Negaton Warp-Master and others" }, { "D", 10557, 0.115, "Ethereal Scavenger, Ethereal Crypt Raider, Ethereal Sorcerer and others" }, { "D", 557, 0.069, "Ethereal Darkcaster, Ethereal Theurgist, Ethereal Spellbinder and others" }, { "D", 10558, 0.15, "Auchenai Soulpriest, Auchenai Vindicator, Angered Skeleton and others" }, { "D", 558, 0.15, "Auchenai Soulpriest, Auchenai Vindicator, Angered Skeleton and others" }, { "D", 10585, 0.2, "Sunblade Mage Guard, Sunblade Blood Knight, Sunblade Magister and others" }, { "D", 585, 0.2, "Sunblade Mage Guard, Sunblade Blood Knight, Sunblade Magister and others" }, { "D", 532, 0.422, "Spectral Apprentice, Phantom Attendant, Spectral Servant and others" }, { "D", 10542, 0.216, "Laughing Skull Rogue, Laughing Skull Enforcer, Shadowmoon Technician and others" }, { "D", 10546, 0.132, "Wrathfin Myrmidon, Murkblood Tribesman, Wrathfin Sentry and others" }, { "D", 556, 0.167, "Sethekk Initiate, Time-Lost Scryer, Time-Lost Shadowmage and others" }, { "D", 10556, 0.167, "Sethekk Initiate, Time-Lost Scryer, Time-Lost Shadowmage and others" }, { "D", 554, 0.167, "Bloodwarder Slayer, Mechanar Crusher, Bloodwarder Centurion and others" }, { "D", 10554, 0.167, "Bloodwarder Slayer, Mechanar Crusher, Bloodwarder Centurion and others" }, { "D", 534, 0.059, "Ghoul, Abomination, Shadowy Necromancer" }, { "D", 545, 0.02, "Dreghood Slave" }, { "D", 10545, 0.02, "Dreghood Slave" }, { "D", 10555, 0.247, "Cabal Cultist, Cabal Acolyte, Cabal Deathsworn and others" }, { "D", 555, 0.247, "Cabal Cultist, Cabal Acolyte, Cabal Deathsworn and others" }, { "D", 553, 0.263, "Bloodwarder Protector, Bloodwarder Falconer, Bloodwarder Steward and others" }, { "D", 10553, 0.263, "Bloodwarder Protector, Bloodwarder Falconer, Bloodwarder Steward and others" }, { "D", 564, 0.623, "Coilskar Wrangler, Coilskar General, Coilskar Soothsayer and others" }, { "D", 540, 0.306, "Shattered Hand Heathen, Shattered Hand Legionnaire, Shattered Hand Sentry and others" }, { "D", 10540, 0.306, "Shattered Hand Heathen, Shattered Hand Legionnaire, Shattered Hand Sentry and others" }, { "D", 548, 0.277, "Coilfang Beast-Tamer, Coilfang Hate-Screamer, Vashj'ir Honor Guard and others" }, { "D", 550, 0.292, "Bloodwarder Marshal, Bloodwarder Squire, Star Scryer and others" }, { "D", 10543, 0.184, "Bonechewer Hungerer, Bonechewer Ravener, Bleeding Hollow Darkcaster and others" }, { "Q", 9970, "The Ring of Blood: Rokdar the Sundered Lord", 0, 8, 0, 67, 65, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 3 }, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 3 }, 0 }, { "Q", 9972, "The Ring of Blood: Skra'gath", 0, 8, 0, 67, 65, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 4 }, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 4 }, 0 }, { "Q", 9986, "Stymying the Arakkoa", 0, 8, 1101, 64, 62, { 9986, "Stymying the Arakkoa", 1, 0, 1 }, { 9986, "Stymying the Arakkoa", 1, 0, 1 }, 0 }, { "Q", 9987, "Stymying the Arakkoa", 0, 8, 690, 64, 62, { 9987, "Stymying the Arakkoa", 1, 0, 1 }, { 9987, "Stymying the Arakkoa", 1, 0, 1 }, 0 }, { "Q", 10847, "The Eyes of Skettis", 0, 8, 0, 62, 62, { 10863, "Secrets of the Arakkoa", 1, 0, 2 }, { 10862, "Surrender to the Horde", 1, 0, 2 }, 0 }, { "V", "Dealer Sadaqat <Potent Potables>", 20000, 0, 0, 8 }, { "X", "Crafted: Alchemy", 171, 325, 8, "from a trainer", 0 } } },
	[22831] = { "Elixir of Major Agility", 1, 55, { { "Q", 11093, "Hungry Nether Rays", 0, 8, 0, 70, 70, { 11093, "Hungry Nether Rays", 1, 0, 1 }, { 11093, "Hungry Nether Rays", 1, 0, 1 }, 0 }, { "X", "Crafted: Alchemy", 171, 330, 8, "recipe sold by Quartermaster Urgronn (Honored)", 0 } } },
	[22832] = { "Super Mana Potion", 1, 55, { { "D", 568, 0.13, "Amani'shi Berserker, Amani'shi Handler, Amani'shi Flame Caster and others" }, { "D", 560, 0.02, "Lordaeron Sentry, Lordaeron Watchman" }, { "D", 10560, 0.02, "Lordaeron Sentry, Lordaeron Watchman" }, { "D", 580, 0.147, "Sunblade Vindicator, Sunblade Dusk Priest, Sunblade Dawn Priest and others" }, { "D", 10547, 0.13, "Coilfang Observer, Coilfang Collaborator, Wastewalker Slave and others" }, { "D", 565, 0.02, "Lair Brute, Gronn-Priest" }, { "D", 552, 0.121, "Arcatraz Warder, Arcatraz Defender, Negaton Warp-Master and others" }, { "D", 10552, 0.121, "Arcatraz Warder, Arcatraz Defender, Negaton Warp-Master and others" }, { "D", 10557, 0.058, "Ethereal Scavenger, Ethereal Crypt Raider, Ethereal Sorcerer and others" }, { "D", 557, 0.034, "Ethereal Darkcaster, Ethereal Theurgist, Ethereal Spellbinder and others" }, { "D", 10558, 0.077, "Auchenai Soulpriest, Auchenai Vindicator, Angered Skeleton and others" }, { "D", 558, 0.077, "Auchenai Soulpriest, Auchenai Vindicator, Angered Skeleton and others" }, { "D", 10585, 0.104, "Sunblade Mage Guard, Sunblade Blood Knight, Sunblade Magister and others" }, { "D", 585, 0.104, "Sunblade Mage Guard, Sunblade Blood Knight, Sunblade Magister and others" }, { "D", 532, 0.236, "Spectral Apprentice, Phantom Attendant, Spectral Servant and others" }, { "D", 10542, 0.113, "Laughing Skull Rogue, Laughing Skull Enforcer, Shadowmoon Technician and others" }, { "D", 10546, 0.067, "Wrathfin Myrmidon, Murkblood Tribesman, Wrathfin Sentry and others" }, { "D", 556, 0.086, "Sethekk Initiate, Time-Lost Scryer, Time-Lost Shadowmage and others" }, { "D", 10556, 0.086, "Sethekk Initiate, Time-Lost Scryer, Time-Lost Shadowmage and others" }, { "D", 554, 0.086, "Bloodwarder Slayer, Mechanar Crusher, Bloodwarder Centurion and others" }, { "D", 10554, 0.086, "Bloodwarder Slayer, Mechanar Crusher, Bloodwarder Centurion and others" }, { "D", 534, 0.029, "Ghoul, Abomination, Shadowy Necromancer" }, { "D", 545, 0.01, "Dreghood Slave" }, { "D", 10545, 0.01, "Dreghood Slave" }, { "D", 10555, 0.13, "Cabal Cultist, Cabal Acolyte, Cabal Deathsworn and others" }, { "D", 555, 0.13, "Cabal Cultist, Cabal Acolyte, Cabal Deathsworn and others" }, { "D", 553, 0.139, "Bloodwarder Protector, Bloodwarder Falconer, Bloodwarder Steward and others" }, { "D", 10553, 0.139, "Bloodwarder Protector, Bloodwarder Falconer, Bloodwarder Steward and others" }, { "D", 564, 0.38, "Coilskar Wrangler, Coilskar General, Coilskar Soothsayer and others" }, { "D", 540, 0.164, "Shattered Hand Heathen, Shattered Hand Legionnaire, Shattered Hand Sentry and others" }, { "D", 10540, 0.164, "Shattered Hand Heathen, Shattered Hand Legionnaire, Shattered Hand Sentry and others" }, { "D", 548, 0.147, "Coilfang Beast-Tamer, Coilfang Hate-Screamer, Vashj'ir Honor Guard and others" }, { "D", 550, 0.156, "Bloodwarder Marshal, Bloodwarder Squire, Star Scryer and others" }, { "D", 10543, 0.095, "Bonechewer Hungerer, Bonechewer Ravener, Bleeding Hollow Darkcaster and others" }, { "Q", 9970, "The Ring of Blood: Rokdar the Sundered Lord", 0, 8, 0, 67, 65, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 3 }, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 3 }, 0 }, { "Q", 9972, "The Ring of Blood: Skra'gath", 0, 8, 0, 67, 65, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 4 }, { 9962, "The Ring of Blood: Brokentoe", 1, 0, 4 }, 0 }, { "Q", 9986, "Stymying the Arakkoa", 0, 8, 1101, 64, 62, { 9986, "Stymying the Arakkoa", 1, 0, 1 }, { 9986, "Stymying the Arakkoa", 1, 0, 1 }, 0 }, { "Q", 9987, "Stymying the Arakkoa", 0, 8, 690, 64, 62, { 9987, "Stymying the Arakkoa", 1, 0, 1 }, { 9987, "Stymying the Arakkoa", 1, 0, 1 }, 0 }, { "Q", 10847, "The Eyes of Skettis", 0, 8, 0, 62, 62, { 10863, "Secrets of the Arakkoa", 1, 0, 2 }, { 10862, "Surrender to the Horde", 1, 0, 2 }, 0 }, { "V", "Dealer Sadaqat <Potent Potables>", 20000, 0, 0, 8 }, { "X", "Crafted: Alchemy", 171, 340, 8, "recipe sold by Haalrun", 0 } } },
	[22833] = { "Elixir of Major Firepower", 1, 50, { { "X", "Crafted: Alchemy", 171, 345, 8, "recipe sold by Quartermaster Enuril (Revered)", 0 } } },
	[22835] = { "Elixir of Major Shadow Power", 1, 60, { { "X", "Crafted: Alchemy", 171, 350, 8, "recipe sold by Nakodu (Revered)", 0 } } },
	[22838] = { "Haste Potion", 1, 60, { { "X", "Crafted: Alchemy", 171, 350, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[22839] = { "Destruction Potion", 1, 60, { { "X", "Crafted: Alchemy", 171, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[22840] = { "Elixir of Major Mageblood", 1, 60, { { "X", "Crafted: Alchemy", 171, 355, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[22853] = { "Flask of Mighty Restoration", 1, 65, {  } },
	[22854] = { "Flask of Relentless Assault", 1, 65, {  } },
	[22861] = { "Flask of Blinding Light", 1, 65, {  } },
	[22866] = { "Flask of Pure Death", 1, 65, {  } },
	[23094] = { "Teardrop Blood Garnet", 2, 0, { { "X", "Crafted: Jewelcrafting", 755, 300, 8, "recipe sold by Kalaen", 0 } } },
	[23096] = { "Runed Blood Garnet", 2, 0, { { "V", "Dealer Senzik <Gems & Jewelcrafting Supplies>", 10000, 0, 0, 8 }, { "X", "Crafted: Jewelcrafting", 755, 315, 8, "recipe sold by Quartermaster Enuril (Friendly)", 0 } } },
	[23097] = { "Delicate Blood Garnet", 2, 0, { { "X", "Crafted: Jewelcrafting", 755, 325, 8, "recipe sold by Karaaz (Honored)", 0 } } },
	[23099] = { "Luminous Flame Spessarite", 2, 0, { { "V", "Dealer Senzik <Gems & Jewelcrafting Supplies>", 10000, 0, 0, 8 }, { "X", "Crafted: Jewelcrafting", 755, 305, 8, "recipe sold by Karaaz (Friendly)", 0 } } },
	[23100] = { "Glinting Flame Spessarite", 2, 0, { { "V", "Dealer Senzik <Gems & Jewelcrafting Supplies>", 10000, 0, 0, 8 }, { "X", "Crafted: Jewelcrafting", 755, 315, 8, "recipe sold by Kalaen", 0 } } },
	[23108] = { "Glowing Shadow Draenite", 2, 0, { { "X", "Crafted: Jewelcrafting", 755, 300, 8, "recipe sold by Kalaen", 0 } } },
	[23109] = { "Royal Shadow Draenite", 2, 0, { { "V", "Dealer Senzik <Gems & Jewelcrafting Supplies>", 10000, 0, 0, 8 }, { "X", "Crafted: Jewelcrafting", 755, 305, 8, "recipe sold by Quartermaster Endarin (Honored)", 0 } } },
	[23110] = { "Shifting Shadow Draenite", 2, 0, { { "V", "Dealer Senzik <Gems & Jewelcrafting Supplies>", 10000, 0, 0, 8 }, { "X", "Crafted: Jewelcrafting", 755, 315, 8, "recipe sold by Karaaz (Friendly)", 0 } } },
	[23764] = { "Adamantite Scope", 2, 55, { { "X", "Crafted: Engineering", 202, 335, 8, "recipe sold by Daggle Ironshaper", 0 } } },
	[23765] = { "Khorium Scope", 3, 55, { { "X", "Crafted: Engineering", 202, 360, 8, "from a recipe", 0 } } },
	[23766] = { "Stabilized Eternium Scope", 3, 60, { { "X", "Crafted: Engineering", 202, 375, 8, "recipe drops from Attumen the Huntsman in Karazhan", 532 } } },
	[24028] = { "Delicate Living Ruby", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24029] = { "Teardrop Living Ruby", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24030] = { "Runed Living Ruby", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[24055] = { "Shifting Nightseye", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24056] = { "Glowing Nightseye", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24057] = { "Royal Nightseye", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24060] = { "Luminous Noble Topaz", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24061] = { "Glinting Noble Topaz", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[24273] = { "Mystic Spellthread", 3, 60, { { "X", "Crafted: Tailoring", 197, 335, 8, "recipe sold by Quartermaster Enuril (Honored)", 0 } } },
	[24274] = { "Runic Spellthread", 4, 60, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe sold by Quartermaster Enuril (Exalted)", 0 } } },
	[24275] = { "Silver Spellthread", 3, 60, { { "X", "Crafted: Tailoring", 197, 335, 8, "recipe sold by Quartermaster Endarin (Honored)", 0 } } },
	[24276] = { "Golden Spellthread", 4, 60, { { "X", "Crafted: Tailoring", 197, 375, 8, "recipe sold by Quartermaster Endarin (Exalted)", 0 } } },
	[25650] = { "Knothide Armor Kit", 1, 50, { { "X", "Crafted: Leatherworking", 165, 300, 0, "from a trainer", 0 } } },
	[25651] = { "Vindicator's Armor Kit", 1, 55, { { "X", "Crafted: Leatherworking", 165, 325, 8, "recipe sold by Quartermaster Endarin (Revered)", 0 } } },
	[25652] = { "Magister's Armor Kit", 1, 55, { { "X", "Crafted: Leatherworking", 165, 325, 8, "recipe sold by Quartermaster Enuril (Revered)", 0 } } },
	[25901] = { "Insightful Earthstorm Diamond", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 365, 8, "recipe sold by Almaador (Friendly)", 0 } } },
	[27657] = { "Blackened Basilisk", 1, 55, { { "X", "Crafted: Cooking", 185, 315, 8, "recipe sold by Innkeeper Grilka", 0 } } },
	[27666] = { "Golden Fish Sticks", 1, 55, { { "X", "Crafted: Cooking", 185, 325, 8, "recipe sold by Rungor", 0 } } },
	[28103] = { "Adept's Elixir", 1, 50, { { "Q", 9903, "The Biggest of Them All", 0, 8, 690, 64, 62, { 9903, "The Biggest of Them All", 1, 1, 1 }, { 9845, "Angling to Beat the Competition", 1, 1, 2 }, 0 }, { "Q", 9905, "Maktu's Revenge", 0, 8, 0, 64, 62, { 9834, "Natural Armor", 1, 0, 2 }, { 9905, "Maktu's Revenge", 1, 0, 1 }, 0 }, { "Q", 11093, "Hungry Nether Rays", 0, 8, 0, 70, 70, { 11093, "Hungry Nether Rays", 1, 0, 1 }, { 11093, "Hungry Nether Rays", 1, 0, 1 }, 0 }, { "X", "Crafted: Alchemy", 171, 300, 0, "from a trainer", 0 } } },
	[29186] = { "Arcanum of the Defender", 2, 70, { { "V", "Alurmi <Keepers of Time Quartermaster>", 1000000, 989, 6, 8 } } },
	[29187] = { "Inscription of Endurance", 2, 70, { { "V", "Apprentice Darius", 300000, 967, 5, 8 } } },
	[29189] = { "Arcanum of Renewal", 2, 70, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 1000000, 946, 6, 8 } } },
	[29190] = { "Arcanum of Renewal", 2, 70, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 1000000, 947, 6, 8 } } },
	[29191] = { "Arcanum of Power", 2, 70, { { "V", "Almaador <Sha'tari Quartermaster>", 1000000, 935, 6, 8 } } },
	[29192] = { "Arcanum of Ferocity", 2, 70, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 1000000, 942, 6, 8 } } },
	[29193] = { "Arcanum of the Gladiator", 2, 70, { { "V", "Eldara Dawnrunner <Shattered Sun Quartermaster>", 1000000, 1077, 6, 12 } } },
	[29194] = { "Arcanum of Nature Warding", 2, 70, { { "V", "Fedryen Swiftspear <Cenarion Expedition Quartermaster>", 1000000, 942, 5, 8 } } },
	[29195] = { "Arcanum of Arcane Warding", 2, 70, { { "V", "Almaador <Sha'tari Quartermaster>", 1000000, 935, 5, 8 } } },
	[29196] = { "Arcanum of Fire Warding", 2, 70, { { "V", "Logistics Officer Ulrike <Honor Hold Quartermaster>", 1000000, 946, 5, 8 } } },
	[29197] = { "Arcanum of Fire Warding", 2, 70, { { "V", "Quartermaster Urgronn <Thrallmar Quartermaster>", 1000000, 947, 5, 8 } } },
	[29198] = { "Arcanum of Frost Warding", 2, 70, { { "V", "Alurmi <Keepers of Time Quartermaster>", 1000000, 989, 5, 8 } } },
	[29199] = { "Arcanum of Shadow Warding", 2, 70, { { "V", "Nakodu <Lower City Quartermaster>", 1000000, 1011, 5, 8 } } },
	[29483] = { "Shadow Armor Kit", 2, 65, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe drops from Time-Lost Shadowmage in Sethekk Halls or Time-Lost Shadowmage in Sethekk Halls (Heroic)", 556 } } },
	[29485] = { "Flame Armor Kit", 2, 65, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe drops from Gargantuan Abyssal in The Arcatraz or Gargantuan Abyssal in The Arcatraz (Heroic)", 552 } } },
	[29486] = { "Frost Armor Kit", 2, 65, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe drops from Hydromancer Thespia in The Steamvault or Hydromancer Thespia in The Steamvault (Heroic)", 545 } } },
	[29487] = { "Nature Armor Kit", 2, 65, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe drops from Mennu the Betrayer in The Slave Pens (Heroic) or Mennu the Betrayer in The Slave Pens", 10547 } } },
	[29488] = { "Arcane Armor Kit", 2, 65, { { "X", "Crafted: Leatherworking", 165, 340, 8, "recipe drops from Chrono Lord Deja in The Black Morass (Heroic)", 10269 } } },
	[29533] = { "Cobrahide Leg Armor", 3, 60, { { "X", "Crafted: Leatherworking", 165, 335, 8, "recipe sold by Quartermaster Urgronn (Honored)", 0 } } },
	[29534] = { "Clefthide Leg Armor", 3, 60, { { "X", "Crafted: Leatherworking", 165, 335, 8, "recipe sold by Fedryen Swiftspear (Honored)", 0 } } },
	[29535] = { "Nethercobra Leg Armor", 4, 60, { { "X", "Crafted: Leatherworking", 165, 365, 8, "recipe sold by Quartermaster Urgronn (Exalted)", 0 } } },
	[29536] = { "Nethercleft Leg Armor", 4, 60, { { "X", "Crafted: Leatherworking", 165, 365, 8, "recipe sold by Fedryen Swiftspear (Exalted)", 0 } } },
	[30846] = { "Arcanum of the Outcast", 2, 70, { { "V", "Nakodu <Lower City Quartermaster>", 1000000, 1011, 6, 8 } } },
	[31673] = { "Crunchy Serpent", 1, 55, { { "Q", 10860, "Mok'Nathal Treats", 0, 8, 690, 67, 65, { 10860, "Mok'Nathal Treats", 1, 0, 1 }, { 10860, "Mok'Nathal Treats", 1, 0, 1 }, 0 }, { "X", "Crafted: Cooking", 185, 335, 8, "recipe from the quest Mok'Nathal Treats", 0 } } },
	[31866] = { "Veiled Flame Spessarite", 2, 0, { { "X", "Crafted: Jewelcrafting", 755, 325, 8, "from a recipe", 0 } } },
	[31867] = { "Veiled Noble Topaz", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 350, 9, "recipe drops from trash in Zul'Aman", 568 } } },
	[32067] = { "Elixir of Draenic Wisdom", 1, 50, { { "X", "Crafted: Alchemy", 171, 320, 8, "from a trainer", 0 } } },
	[32194] = { "Delicate Crimson Spinel", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Friendly)", 0 } } },
	[32195] = { "Teardrop Crimson Spinel", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Friendly)", 0 } } },
	[32196] = { "Runed Crimson Spinel", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Friendly)", 0 } } },
	[32212] = { "Shifting Shadowsong Amethyst", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Exalted)", 0 } } },
	[32215] = { "Glowing Shadowsong Amethyst", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Honored)", 0 } } },
	[32216] = { "Royal Shadowsong Amethyst", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Revered)", 0 } } },
	[32219] = { "Luminous Pyrestone", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Honored)", 0 } } },
	[32220] = { "Glinting Pyrestone", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Honored)", 0 } } },
	[32221] = { "Veiled Pyrestone", 4, 0, { { "X", "Crafted: Jewelcrafting", 755, 375, 12, "recipe sold by Ontuvo (Exalted)", 0 } } },
	[32409] = { "Relentless Earthstorm Diamond", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 365, 8, "recipe sold by Karaaz (Exalted)", 0 } } },
	[33185] = { "Adamantite Weapon Chain", 2, 0, { { "X", "Crafted: Blacksmithing", 164, 335, 12, "recipe drops from Kael'thas Sunstrider in Magisters' Terrace (Heroic) or Kael'thas Sunstrider in Magisters' Terrace", 10585 } } },
	[33872] = { "Spicy Hot Talbuk", 1, 65, { { "X", "Crafted: Cooking", 185, 325, 8, "from a recipe", 0 } } },
	[34207] = { "Glove Reinforcements", 2, 60, { { "X", "Crafted: Leatherworking", 165, 350, 8, "from a trainer", 0 } } },
	[34220] = { "Chaotic Skyfire Diamond", 3, 0, { { "X", "Crafted: Jewelcrafting", 755, 365, 8, "from a recipe", 0 } } },
	[34330] = { "Heavy Knothide Armor Kit", 1, 60, { { "X", "Crafted: Leatherworking", 165, 350, 8, "from a trainer", 0 } } },
	[38375] = { "Borean Armor Kit", 1, 70, { { "X", "Crafted: Leatherworking", 165, 350, 8, "from a trainer", 0 } } },
}) do if G.extraItems[k] == nil then G.extraItems[k] = v end end
