-- Hand-picked Classic best-in-slot items and key upgrades, by spec profile. These win their raid or dungeon
-- tier's step over the stat-weighted pick. { item, value } gives an item whose worth is a proc or use effect
-- (Hand of Justice, Kiss of the Spider) a value in the profile's units. Add specs or items freely:
-- the item must also be in Data.lua.

local G = JournalGearGuide

G.curated = {
	WARRIOR_ARMS = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 12653 }, -- Riphook
		{ 19372 }, -- Helm of Endless Rage
		{ 21329 }, -- Conqueror's Crown
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 21330 }, -- Conqueror's Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21394 }, -- Drape of Unyielding Strength
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21331 }, -- Conqueror's Breastplate
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 21332 }, -- Conqueror's Legguards
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 21333 }, -- Conqueror's Greaves
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 21126 }, -- Death's Sting
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 17069 }, -- Striker's Mark
		{ 17072 }, -- Blastershot Launcher
		{ 22812 }, -- Nerubian Slavemaker
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
	},
	WARRIOR_FURY = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 12653 }, -- Riphook
		{ 19372 }, -- Helm of Endless Rage
		{ 21329 }, -- Conqueror's Crown
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 21330 }, -- Conqueror's Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21394 }, -- Drape of Unyielding Strength
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21331 }, -- Conqueror's Breastplate
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 21332 }, -- Conqueror's Legguards
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 21333 }, -- Conqueror's Greaves
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 21126 }, -- Death's Sting
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 17069 }, -- Striker's Mark
		{ 17072 }, -- Blastershot Launcher
		{ 22812 }, -- Nerubian Slavemaker
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
	},
	WARRIOR_FURY_TG = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 12653 }, -- Riphook
		{ 19372 }, -- Helm of Endless Rage
		{ 21329 }, -- Conqueror's Crown
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 21330 }, -- Conqueror's Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21394 }, -- Drape of Unyielding Strength
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21331 }, -- Conqueror's Breastplate
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 21332 }, -- Conqueror's Legguards
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 21333 }, -- Conqueror's Greaves
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 21126 }, -- Death's Sting
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 17069 }, -- Striker's Mark
		{ 17072 }, -- Blastershot Launcher
		{ 22812 }, -- Nerubian Slavemaker
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
	},
	WARRIOR_PROT = {
		{ 12640 }, -- Lionheart Helm
		{ 16731 }, -- Helm of Valor
		{ 22659 }, -- Medallion of the Dawn
		{ 19159 }, -- Woven Ivy Necklace
		{ 14552 }, -- Stockade Pauldrons
		{ 12557 }, -- Ebonsteel Spaulders
		{ 12895 }, -- Breastplate of the Chromatic Flight
		{ 16730 }, -- Breastplate of Valor
		{ 13951 }, -- Vigorsteel Vambraces
		{ 16735 }, -- Bracers of Valor
		{ 12639 }, -- Stronghold Gauntlets
		{ 13162 }, -- Reiver Claws
		{ 13142 }, -- Brigam Girdle
		{ 14554 }, -- Cloudkeeper Legplates
		{ 12935 }, -- Warmaster Legguards
		{ 14549 }, -- Boots of Avoidance
		{ 11787 }, -- Shalehusk Boots
		{ 20130, 30 }, -- Diamond Flask
		{ 833 }, -- Lifestone
		{ 11815 }, -- Hand of Justice
		{ 19120 }, -- Rune of the Guard Captain
		{ 15806 }, -- Mirah's Song
		{ 11684 }, -- Ironfoe
		{ 12602 }, -- Draconian Deflector
		{ 12653 }, -- Riphook
		{ 16866 }, -- Helm of Might
		{ 16868 }, -- Pauldrons of Might
		{ 16865 }, -- Breastplate of Might
		{ 16867 }, -- Legplates of Might
		{ 16963 }, -- Helm of Wrath
		{ 16961 }, -- Pauldrons of Wrath
		{ 16966 }, -- Breastplate of Wrath
		{ 16959 }, -- Bracelets of Wrath
		{ 16964 }, -- Gauntlets of Wrath
		{ 16960 }, -- Waistband of Wrath
		{ 16962 }, -- Legplates of Wrath
		{ 16965 }, -- Sabatons of Wrath
		{ 21329 }, -- Conqueror's Crown
		{ 21330 }, -- Conqueror's Spaulders
		{ 21332 }, -- Conqueror's Legguards
		{ 22418 }, -- Dreadnaught Helmet
		{ 22419 }, -- Dreadnaught Pauldrons
		{ 22416 }, -- Dreadnaught Breastplate
		{ 22423 }, -- Dreadnaught Bracers
		{ 22421 }, -- Dreadnaught Gauntlets
		{ 22422 }, -- Dreadnaught Waistguard
		{ 22417 }, -- Dreadnaught Legplates
		{ 22420 }, -- Dreadnaught Sabatons
		{ 23059 }, -- Ring of the Dreadnaught
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 13397 }, -- Stoneskin Gargoyle Cape
		{ 17063 }, -- Band of Accuria
		{ 21601 }, -- Ring of Emperor Vek'lor
		{ 17759 }, -- Mark of Resolution
		{ 11810, 35 }, -- Force of Will
		{ 19431, 30 }, -- Styleen's Impeding Scarab
		{ 23040, 35 }, -- Glyph of Deflection
		{ 13966, 30 }, -- Mark of Tyranny
		{ 19349 }, -- Elementium Reinforced Bulwark
		{ 17066 }, -- Drillborer Disk
		{ 19862 }, -- Aegis of the Blood God
		{ 18832 }, -- Brutality Blade
		{ 17068 }, -- Deathbringer
		{ 19352 }, -- Chromatically Tempered Sword
		{ 23577 }, -- The Hungering Cold
		{ 17072 }, -- Blastershot Launcher
		{ 22812 }, -- Nerubian Slavemaker
		{ 18348, 145 }, -- Quel'Serrar
		{ 19019, 180 }, -- Thunderfury, Blessed Blade of the Windseeker
	},
	SHAMAN_ELE = {
		{ 19145 }, -- Robe of Volatile Power
		{ 22253 }, -- Tome of the Lost
		{ 12930 }, -- Briarwood Reed
		{ 18842 }, -- Staff of Dominance
		{ 22395, 8 }, -- Totem of Rage
		{ 16842 }, -- Earthfury Helmet
		{ 16844 }, -- Earthfury Epaulets
		{ 16841 }, -- Earthfury Vestments
		{ 16840 }, -- Earthfury Bracers
		{ 16839 }, -- Earthfury Gauntlets
		{ 16838 }, -- Earthfury Belt
		{ 16843 }, -- Earthfury Legguards
		{ 16837 }, -- Earthfury Boots
		{ 16947 }, -- Helmet of Ten Storms
		{ 16945 }, -- Epaulets of Ten Storms
		{ 16943 }, -- Bracers of Ten Storms
		{ 16948 }, -- Gauntlets of Ten Storms
		{ 16944 }, -- Belt of Ten Storms
		{ 16946 }, -- Legplates of Ten Storms
		{ 16949 }, -- Greaves of Ten Storms
		{ 21372 }, -- Stormcaller's Diadem
		{ 21376 }, -- Stormcaller's Pauldrons
		{ 21374 }, -- Stormcaller's Hauberk
		{ 21375 }, -- Stormcaller's Leggings
		{ 21373 }, -- Stormcaller's Footguards
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 23664 }, -- Pauldrons of Elemental Fury
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 21608 }, -- Amulet of Vek'nilash
		{ 22711 }, -- Cloak of the Hakkari Worshippers
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 21186 }, -- Rockfury Bracers
		{ 21585 }, -- Dark Storm Gauntlets
		{ 18808 }, -- Gloves of the Hypnotic Flame
		{ 19136 }, -- Mana Igniting Cord
		{ 22730 }, -- Eyestalk Waist Cord
		{ 23070 }, -- Leggings of Polarity
		{ 13954 }, -- Verdant Footpads
		{ 21600 }, -- Boots of Epiphany
		{ 19147 }, -- Ring of Spell Power
		{ 19403 }, -- Band of Forced Concentration
		{ 21709 }, -- Ring of the Fallen God
		{ 23031 }, -- Band of the Inevitable
		{ 18820, 40 }, -- Talisman of Ephemeral Power
		{ 19950, 40 }, -- Zandalarian Hero Charm
		{ 19379 }, -- Neltharion's Tear
		{ 23046, 40 }, -- The Restrained Essence of Sapphiron
		{ 19890 }, -- Jin'do's Hexxer
		{ 19347 }, -- Claw of Chromaggus
		{ 19360 }, -- Lok'amir il Romathis
		{ 19891 }, -- Jin'do's Bag of Whammies
		{ 23049 }, -- Sapphiron's Left Eye
		{ 21597 }, -- Royal Scepter of Vek'lor
		{ 19356 }, -- Staff of the Shadow Flame
		{ 21128 }, -- Staff of the Qiraji Prophets
		{ 23199, 28 }, -- Totem of the Storm
	},
	SHAMAN_ENH = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 15063 }, -- Devilsaur Gauntlets
		{ 15062 }, -- Devilsaur Leggings
		{ 14616 }, -- Bloodmail Boots
		{ 17713 }, -- Blackstone Ring
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965, 40 }, -- Blackhand's Breadth
		{ 12784 }, -- Arcanite Reaper
		{ 17104 }, -- Spinal Reaper
		{ 22395, 10 }, -- Totem of Rage
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21672 }, -- Gloves of Enforcement
		{ 23071 }, -- Leggings of Apocalypse
		{ 19381 }, -- Boots of the Shadow Flame
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 19353 }, -- Drake Talon Cleaver
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 17068 }, -- Deathbringer
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 19362 }, -- Doom's Edge
		{ 19365 }, -- Claw of the Black Drake
		{ 21673 }, -- Silithid Claw
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 23221 }, -- Misplaced Servo Arm
	},
	SHAMAN_ENH_DW = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 15063 }, -- Devilsaur Gauntlets
		{ 15062 }, -- Devilsaur Leggings
		{ 14616 }, -- Bloodmail Boots
		{ 17713 }, -- Blackstone Ring
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965, 40 }, -- Blackhand's Breadth
		{ 12784 }, -- Arcanite Reaper
		{ 17104 }, -- Spinal Reaper
		{ 22395, 10 }, -- Totem of Rage
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21672 }, -- Gloves of Enforcement
		{ 23071 }, -- Leggings of Apocalypse
		{ 19381 }, -- Boots of the Shadow Flame
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 19353 }, -- Drake Talon Cleaver
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 17068 }, -- Deathbringer
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 19362 }, -- Doom's Edge
		{ 19365 }, -- Claw of the Black Drake
		{ 21673 }, -- Silithid Claw
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 23221 }, -- Misplaced Servo Arm
	},
	SHAMAN_RESTO = {
		{ 13346 }, -- Robes of the Exalted
		{ 18386 }, -- Padre's Trousers
		{ 18471 }, -- Royal Seal of Eldre'Thalas
		{ 12930 }, -- Briarwood Reed
		{ 18371 }, -- Mindtap Talisman
		{ 18510 }, -- Hide of the Wild
		{ 22253 }, -- Tome of the Lost
		{ 23200, 15 }, -- Totem of Sustaining
		{ 16842 }, -- Earthfury Helmet
		{ 16844 }, -- Earthfury Epaulets
		{ 16841 }, -- Earthfury Vestments
		{ 16840 }, -- Earthfury Bracers
		{ 16839 }, -- Earthfury Gauntlets
		{ 16838 }, -- Earthfury Belt
		{ 16843 }, -- Earthfury Legguards
		{ 16837 }, -- Earthfury Boots
		{ 16947 }, -- Helmet of Ten Storms
		{ 16945 }, -- Epaulets of Ten Storms
		{ 16950 }, -- Breastplate of Ten Storms
		{ 16943 }, -- Bracers of Ten Storms
		{ 16948 }, -- Gauntlets of Ten Storms
		{ 16944 }, -- Belt of Ten Storms
		{ 16946 }, -- Legplates of Ten Storms
		{ 16949 }, -- Greaves of Ten Storms
		{ 22466 }, -- Earthshatter Headpiece
		{ 22467 }, -- Earthshatter Spaulders
		{ 22464 }, -- Earthshatter Tunic
		{ 22471 }, -- Earthshatter Wristguards
		{ 22469 }, -- Earthshatter Handguards
		{ 22470 }, -- Earthshatter Girdle
		{ 22465 }, -- Earthshatter Legguards
		{ 22468 }, -- Earthshatter Boots
		{ 23065 }, -- Ring of the Earthshatterer
		{ 19885 }, -- Jin'do's Evil Eye
		{ 21678 }, -- Necklace of Purity
		{ 23036 }, -- Necklace of Necropsy
		{ 21583 }, -- Cloak of Clarity
		{ 21663 }, -- Robes of the Guardian Saint
		{ 21698 }, -- Leggings of Immersion
		{ 19140 }, -- Cauterizing Band
		{ 19382 }, -- Pure Elementium Band
		{ 19395, 30 }, -- Rejuvenating Gem
		{ 17064 }, -- Shard of the Scale
		{ 23047 }, -- Eye of the Dead
		{ 23056 }, -- Hammer of the Twisting Nether
		{ 17105 }, -- Aurastone Hammer
		{ 19360 }, -- Lok'amir il Romathis
		{ 22713 }, -- Zulian Scepter of Rites
		{ 21839 }, -- Scepter of the False Prophet
		{ 17106 }, -- Malistar's Defender
		{ 22819 }, -- Shield of Condemnation
		{ 22396, 22 }, -- Totem of Life
		{ 23005, 10 }, -- Totem of Flowing Water
	},
	HUNTER_BM = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 18812 }, -- Wristguards of True Flight
		{ 15063 }, -- Devilsaur Gauntlets
		{ 22232 }, -- Marksman's Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 14616 }, -- Bloodmail Boots
		{ 17713 }, -- Blackstone Ring
		{ 18500 }, -- Tarnished Elven Ring
		{ 13965, 40 }, -- Blackhand's Breadth
		{ 18473, 30 }, -- Royal Seal of Eldre'Thalas
		{ 19991, 40 }, -- Devilsaur Eye
		{ 18738 }, -- Carapace Spine Crossbow
		{ 16846 }, -- Giantstalker's Helmet
		{ 16939 }, -- Dragonstalker's Helm
		{ 22438 }, -- Cryptstalker Headpiece
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 16848 }, -- Giantstalker's Epaulets
		{ 16937 }, -- Dragonstalker's Spaulders
		{ 21367 }, -- Striker's Pauldrons
		{ 22439 }, -- Cryptstalker Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 16845 }, -- Giantstalker's Breastplate
		{ 16942 }, -- Dragonstalker's Breastplate
		{ 21370 }, -- Striker's Hauberk
		{ 22436 }, -- Cryptstalker Tunic
		{ 19405 }, -- Malfurion's Blessed Bulwark
		{ 16935 }, -- Dragonstalker's Bracers
		{ 22443 }, -- Cryptstalker Wristguards
		{ 16852 }, -- Giantstalker's Gloves
		{ 16940 }, -- Dragonstalker's Gauntlets
		{ 21672 }, -- Gloves of Enforcement
		{ 22441 }, -- Cryptstalker Handguards
		{ 16936 }, -- Dragonstalker's Belt
		{ 20216 }, -- Belt of Preserved Heads
		{ 22442 }, -- Cryptstalker Girdle
		{ 16938 }, -- Dragonstalker's Legguards
		{ 21368 }, -- Striker's Leggings
		{ 22437 }, -- Cryptstalker Legguards
		{ 23071 }, -- Leggings of Apocalypse
		{ 16941 }, -- Dragonstalker's Greaves
		{ 19381 }, -- Boots of the Shadow Flame
		{ 21365 }, -- Striker's Footguards
		{ 22440 }, -- Cryptstalker Boots
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 17063 }, -- Band of Accuria
		{ 22961 }, -- Band of Reanimation
		{ 19406 }, -- Drake Fang Talisman
		{ 23570, 40 }, -- Jom Gabbar
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 18520 }, -- Barbarous Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 18715 }, -- Lok'delar, Stave of the Ancient Keepers
		{ 21856 }, -- Neretzek, The Blood Drinker
		{ 18713 }, -- Rhok'delar, Longbow of the Ancient Keepers
		{ 19361 }, -- Ashjre'thul, Crossbow of Smiting
		{ 17069 }, -- Striker's Mark
		{ 21616 }, -- Huhuran's Stinger
		{ 22812 }, -- Nerubian Slavemaker
	},
	HUNTER_MM = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 18812 }, -- Wristguards of True Flight
		{ 15063 }, -- Devilsaur Gauntlets
		{ 22232 }, -- Marksman's Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 14616 }, -- Bloodmail Boots
		{ 17713 }, -- Blackstone Ring
		{ 18500 }, -- Tarnished Elven Ring
		{ 13965, 40 }, -- Blackhand's Breadth
		{ 18473, 30 }, -- Royal Seal of Eldre'Thalas
		{ 19991, 40 }, -- Devilsaur Eye
		{ 18738 }, -- Carapace Spine Crossbow
		{ 16846 }, -- Giantstalker's Helmet
		{ 16939 }, -- Dragonstalker's Helm
		{ 22438 }, -- Cryptstalker Headpiece
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 16848 }, -- Giantstalker's Epaulets
		{ 16937 }, -- Dragonstalker's Spaulders
		{ 21367 }, -- Striker's Pauldrons
		{ 22439 }, -- Cryptstalker Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 16845 }, -- Giantstalker's Breastplate
		{ 16942 }, -- Dragonstalker's Breastplate
		{ 21370 }, -- Striker's Hauberk
		{ 22436 }, -- Cryptstalker Tunic
		{ 19405 }, -- Malfurion's Blessed Bulwark
		{ 16935 }, -- Dragonstalker's Bracers
		{ 22443 }, -- Cryptstalker Wristguards
		{ 16852 }, -- Giantstalker's Gloves
		{ 16940 }, -- Dragonstalker's Gauntlets
		{ 21672 }, -- Gloves of Enforcement
		{ 22441 }, -- Cryptstalker Handguards
		{ 16936 }, -- Dragonstalker's Belt
		{ 20216 }, -- Belt of Preserved Heads
		{ 22442 }, -- Cryptstalker Girdle
		{ 16938 }, -- Dragonstalker's Legguards
		{ 21368 }, -- Striker's Leggings
		{ 22437 }, -- Cryptstalker Legguards
		{ 23071 }, -- Leggings of Apocalypse
		{ 16941 }, -- Dragonstalker's Greaves
		{ 19381 }, -- Boots of the Shadow Flame
		{ 21365 }, -- Striker's Footguards
		{ 22440 }, -- Cryptstalker Boots
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 17063 }, -- Band of Accuria
		{ 22961 }, -- Band of Reanimation
		{ 19406 }, -- Drake Fang Talisman
		{ 23570, 40 }, -- Jom Gabbar
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 18520 }, -- Barbarous Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 18715 }, -- Lok'delar, Stave of the Ancient Keepers
		{ 21856 }, -- Neretzek, The Blood Drinker
		{ 18713 }, -- Rhok'delar, Longbow of the Ancient Keepers
		{ 19361 }, -- Ashjre'thul, Crossbow of Smiting
		{ 17069 }, -- Striker's Mark
		{ 21616 }, -- Huhuran's Stinger
		{ 22812 }, -- Nerubian Slavemaker
	},
	HUNTER_SV = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 18812 }, -- Wristguards of True Flight
		{ 15063 }, -- Devilsaur Gauntlets
		{ 22232 }, -- Marksman's Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 14616 }, -- Bloodmail Boots
		{ 17713 }, -- Blackstone Ring
		{ 18500 }, -- Tarnished Elven Ring
		{ 13965, 40 }, -- Blackhand's Breadth
		{ 18473, 30 }, -- Royal Seal of Eldre'Thalas
		{ 19991, 40 }, -- Devilsaur Eye
		{ 18738 }, -- Carapace Spine Crossbow
		{ 16846 }, -- Giantstalker's Helmet
		{ 16939 }, -- Dragonstalker's Helm
		{ 22438 }, -- Cryptstalker Headpiece
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 16848 }, -- Giantstalker's Epaulets
		{ 16937 }, -- Dragonstalker's Spaulders
		{ 21367 }, -- Striker's Pauldrons
		{ 22439 }, -- Cryptstalker Spaulders
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 16845 }, -- Giantstalker's Breastplate
		{ 16942 }, -- Dragonstalker's Breastplate
		{ 21370 }, -- Striker's Hauberk
		{ 22436 }, -- Cryptstalker Tunic
		{ 19405 }, -- Malfurion's Blessed Bulwark
		{ 16935 }, -- Dragonstalker's Bracers
		{ 22443 }, -- Cryptstalker Wristguards
		{ 16852 }, -- Giantstalker's Gloves
		{ 16940 }, -- Dragonstalker's Gauntlets
		{ 21672 }, -- Gloves of Enforcement
		{ 22441 }, -- Cryptstalker Handguards
		{ 16936 }, -- Dragonstalker's Belt
		{ 20216 }, -- Belt of Preserved Heads
		{ 22442 }, -- Cryptstalker Girdle
		{ 16938 }, -- Dragonstalker's Legguards
		{ 21368 }, -- Striker's Leggings
		{ 22437 }, -- Cryptstalker Legguards
		{ 23071 }, -- Leggings of Apocalypse
		{ 16941 }, -- Dragonstalker's Greaves
		{ 19381 }, -- Boots of the Shadow Flame
		{ 21365 }, -- Striker's Footguards
		{ 22440 }, -- Cryptstalker Boots
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 17063 }, -- Band of Accuria
		{ 22961 }, -- Band of Reanimation
		{ 19406 }, -- Drake Fang Talisman
		{ 23570, 40 }, -- Jom Gabbar
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 18520 }, -- Barbarous Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 18715 }, -- Lok'delar, Stave of the Ancient Keepers
		{ 21856 }, -- Neretzek, The Blood Drinker
		{ 18713 }, -- Rhok'delar, Longbow of the Ancient Keepers
		{ 19361 }, -- Ashjre'thul, Crossbow of Smiting
		{ 17069 }, -- Striker's Mark
		{ 21616 }, -- Huhuran's Stinger
		{ 22812 }, -- Nerubian Slavemaker
	},
	PALADIN_HOLY = {
		{ 18490 }, -- Insightful Hood
		{ 13374 }, -- Soulstealer Mantle
		{ 13346 }, -- Robes of the Exalted
		{ 18386 }, -- Padre's Trousers
		{ 22247 }, -- Faith Healer's Boots
		{ 18526 }, -- Crown of the Ogre King
		{ 18525 }, -- Bracers of Prosperity
		{ 16058 }, -- Fordring's Seal
		{ 18103 }, -- Band of Rumination
		{ 18022 }, -- Royal Seal of Alexis
		{ 11819, 20 }, -- Second Wind
		{ 12930 }, -- Briarwood Reed
		{ 22268, 20 }, -- Draconic Infused Emblem
		{ 18371 }, -- Mindtap Talisman
		{ 19395 }, -- Rejuvenating Gem
		{ 18510 }, -- Hide of the Wild
		{ 18485 }, -- Observer's Shield
		{ 22253 }, -- Tome of the Lost
		{ 11923 }, -- The Hammer of Grace
		{ 11928 }, -- Thaurissan's Royal Scepter
		{ 23201, 12 }, -- Libram of Divinity
		{ 16854 }, -- Lawbringer Helm
		{ 16856 }, -- Lawbringer Spaulders
		{ 16853 }, -- Lawbringer Chestguard
		{ 16857 }, -- Lawbringer Bracers
		{ 16860 }, -- Lawbringer Gauntlets
		{ 16858 }, -- Lawbringer Belt
		{ 16855 }, -- Lawbringer Legplates
		{ 16859 }, -- Lawbringer Boots
		{ 16955 }, -- Judgement Crown
		{ 16953 }, -- Judgement Spaulders
		{ 16958 }, -- Judgement Breastplate
		{ 16951 }, -- Judgement Bindings
		{ 16956 }, -- Judgement Gauntlets
		{ 16952 }, -- Judgement Belt
		{ 16954 }, -- Judgement Legplates
		{ 16957 }, -- Judgement Sabatons
		{ 22428 }, -- Redemption Headpiece
		{ 22429 }, -- Redemption Spaulders
		{ 22425 }, -- Redemption Tunic
		{ 22424 }, -- Redemption Wristguards
		{ 22426 }, -- Redemption Handguards
		{ 22431 }, -- Redemption Girdle
		{ 22427 }, -- Redemption Legguards
		{ 22430 }, -- Redemption Boots
		{ 23066 }, -- Ring of Redemption
		{ 19885 }, -- Jin'do's Evil Eye
		{ 19876 }, -- Soul Corrupter's Necklace
		{ 21678 }, -- Necklace of Purity
		{ 23036 }, -- Necklace of Necropsy
		{ 21583 }, -- Cloak of Clarity
		{ 21663 }, -- Robes of the Guardian Saint
		{ 21698 }, -- Leggings of Immersion
		{ 21600 }, -- Boots of Epiphany
		{ 19140 }, -- Cauterizing Band
		{ 19382 }, -- Pure Elementium Band
		{ 21196 }, -- Signet Ring of the Bronze Dragonflight
		{ 21197 }, -- Signet Ring of the Bronze Dragonflight
		{ 21198 }, -- Signet Ring of the Bronze Dragonflight
		{ 21199 }, -- Signet Ring of the Bronze Dragonflight
		{ 21200 }, -- Signet Ring of the Bronze Dragonflight
		{ 21201 }, -- Signet Ring of the Bronze Dragonflight
		{ 21202 }, -- Signet Ring of the Bronze Dragonflight
		{ 21203 }, -- Signet Ring of the Bronze Dragonflight
		{ 21204 }, -- Signet Ring of the Bronze Dragonflight
		{ 21205 }, -- Signet Ring of the Bronze Dragonflight
		{ 21206 }, -- Signet Ring of the Bronze Dragonflight
		{ 21207 }, -- Signet Ring of the Bronze Dragonflight
		{ 21208 }, -- Signet Ring of the Bronze Dragonflight
		{ 21209 }, -- Signet Ring of the Bronze Dragonflight
		{ 21210 }, -- Signet Ring of the Bronze Dragonflight
		{ 19379 }, -- Neltharion's Tear
		{ 17105 }, -- Aurastone Hammer
		{ 19360 }, -- Lok'amir il Romathis
		{ 22713 }, -- Zulian Scepter of Rites
		{ 21839 }, -- Scepter of the False Prophet
		{ 23056 }, -- Hammer of the Twisting Nether
		{ 19142 }, -- Fire Runed Grimoire
		{ 19891 }, -- Jin'do's Bag of Whammies
		{ 21666 }, -- Sartura's Might
		{ 21597 }, -- Royal Scepter of Vek'lor
		{ 22819 }, -- Shield of Condemnation
		{ 23006, 20 }, -- Libram of Light
	},
	PALADIN_PROT = {
		{ 12952 }, -- Gyth's Skull
		{ 13091 }, -- Medallion of Grand Marshal Morris
		{ 14552 }, -- Stockade Pauldrons
		{ 13397 }, -- Stoneskin Gargoyle Cape
		{ 18495 }, -- Redoubt Cloak
		{ 14624 }, -- Deathbone Chestplate
		{ 12550 }, -- Runed Golem Shackles
		{ 18754 }, -- Fel Hardened Bracers
		{ 14622 }, -- Deathbone Gauntlets
		{ 14620 }, -- Deathbone Girdle
		{ 14623 }, -- Deathbone Legguards
		{ 14621 }, -- Deathbone Sabatons
		{ 11669 }, -- Naglering
		{ 11810, 35 }, -- Force of Will
		{ 10779 }, -- Demon's Blood
		{ 11784 }, -- Arbiter's Blade
		{ 18396 }, -- Mind Carver
		{ 12602 }, -- Draconian Deflector
		{ 22400, 5 }, -- Libram of Truth
		{ 16955 }, -- Judgement Crown
		{ 17065 }, -- Medallion of Steadfast Might
		{ 19383 }, -- Master Dragonslayer's Medallion
		{ 22732 }, -- Mark of C'Thun
		{ 21639 }, -- Pauldrons of the Unrelenting
		{ 22938 }, -- Cryptfiend Silk Cloak
		{ 21389 }, -- Avenger's Breastplate
		{ 16951 }, -- Judgement Bindings
		{ 21674 }, -- Gauntlets of Steadfast Determination
		{ 21598 }, -- Royal Qiraji Belt
		{ 19855 }, -- Bloodsoaked Legplates
		{ 21706 }, -- Boots of the Unwavering Will
		{ 22722 }, -- Seal of the Gurubashi Berserker
		{ 21601 }, -- Ring of Emperor Vek'lor
		{ 21196 }, -- Signet Ring of the Bronze Dragonflight
		{ 21197 }, -- Signet Ring of the Bronze Dragonflight
		{ 21198 }, -- Signet Ring of the Bronze Dragonflight
		{ 21199 }, -- Signet Ring of the Bronze Dragonflight
		{ 21200 }, -- Signet Ring of the Bronze Dragonflight
		{ 21201 }, -- Signet Ring of the Bronze Dragonflight
		{ 21202 }, -- Signet Ring of the Bronze Dragonflight
		{ 21203 }, -- Signet Ring of the Bronze Dragonflight
		{ 21204 }, -- Signet Ring of the Bronze Dragonflight
		{ 21205 }, -- Signet Ring of the Bronze Dragonflight
		{ 21206 }, -- Signet Ring of the Bronze Dragonflight
		{ 21207 }, -- Signet Ring of the Bronze Dragonflight
		{ 21208 }, -- Signet Ring of the Bronze Dragonflight
		{ 21209 }, -- Signet Ring of the Bronze Dragonflight
		{ 21210 }, -- Signet Ring of the Bronze Dragonflight
		{ 18406 }, -- Onyxia Blood Talisman
		{ 19431, 30 }, -- Styleen's Impeding Scarab
		{ 17103 }, -- Azuresong Mageblade
		{ 19360 }, -- Lok'amir il Romathis
		{ 21622 }, -- Sharpened Silithid Femur
		{ 17066 }, -- Drillborer Disk
		{ 19349 }, -- Elementium Reinforced Bulwark
		{ 21269 }, -- Blessed Qiraji Bulwark
		{ 18348, 145 }, -- Quel'Serrar
		{ 19019, 180 }, -- Thunderfury, Blessed Blade of the Windseeker
	},
	PALADIN_RET = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 12784 }, -- Arcanite Reaper
		{ 22401, 10 }, -- Libram of Hope
		{ 12640 }, -- Lionheart Helm
		{ 21387 }, -- Avenger's Crown
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19394 }, -- Drake Talon Pauldrons
		{ 21391 }, -- Avenger's Pauldrons
		{ 19436 }, -- Cloak of Draconic Might
		{ 23045 }, -- Shroud of Dominion
		{ 21389 }, -- Avenger's Breastplate
		{ 23000 }, -- Plated Abomination Ribcage
		{ 21618 }, -- Hive Defiler Wristguards
		{ 22936 }, -- Wristguards of Vengeance
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 21390 }, -- Avenger's Legguards
		{ 19387 }, -- Chromatic Boots
		{ 21388 }, -- Avenger's Greaves
		{ 17063 }, -- Band of Accuria
		{ 19432 }, -- Circle of Applied Force
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 17076 }, -- Bonereaver's Edge
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22691 }, -- Corrupted Ashbringer
	},
	MAGE_ARCANE = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22267 }, -- Spellweaver's Turban
		{ 22403 }, -- Diana's Pearl Necklace
		{ 11782 }, -- Boreal Mantle
		{ 14112 }, -- Felcloth Shoulders
		{ 11623 }, -- Spritecaster Cape
		{ 18350 }, -- Amplifying Cloak
		{ 14152 }, -- Robe of the Archmage
		{ 14136 }, -- Robe of Winter Night
		{ 11962 }, -- Manacle Cuffs
		{ 18497 }, -- Sublime Wristguards
		{ 13253 }, -- Hands of Power
		{ 11662 }, -- Ban'thok Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 11822 }, -- Omnicast Boots
		{ 18735 }, -- Maleki's Footwraps
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 13938 }, -- Bonecreeper Stylus
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 16795 }, -- Arcanist Crown
		{ 16914 }, -- Netherwind Crown
		{ 21347 }, -- Enigma Circlet
		{ 22498 }, -- Frostfire Circlet
		{ 17109 }, -- Choker of Enlightenment
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 21608 }, -- Amulet of Vek'nilash
		{ 16797 }, -- Arcanist Mantle
		{ 16917 }, -- Netherwind Mantle
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 21345 }, -- Enigma Shoulderpads
		{ 22499 }, -- Frostfire Shoulderpads
		{ 19857 }, -- Cloak of Consumption
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 16798 }, -- Arcanist Robes
		{ 16916 }, -- Netherwind Robes
		{ 21343 }, -- Enigma Robes
		{ 22496 }, -- Frostfire Robe
		{ 19374 }, -- Bracers of Arcane Accuracy
		{ 16918 }, -- Netherwind Bindings
		{ 21186 }, -- Rockfury Bracers
		{ 22503 }, -- Frostfire Bindings
		{ 18808 }, -- Gloves of the Hypnotic Flame
		{ 16913 }, -- Netherwind Gloves
		{ 21585 }, -- Dark Storm Gauntlets
		{ 22501 }, -- Frostfire Gloves
		{ 19136 }, -- Mana Igniting Cord
		{ 16818 }, -- Netherwind Belt
		{ 22730 }, -- Eyestalk Waist Cord
		{ 22502 }, -- Frostfire Belt
		{ 16796 }, -- Arcanist Leggings
		{ 16915 }, -- Netherwind Pants
		{ 21346 }, -- Enigma Leggings
		{ 23070 }, -- Leggings of Polarity
		{ 22497 }, -- Frostfire Leggings
		{ 16912 }, -- Netherwind Boots
		{ 21600 }, -- Boots of Epiphany
		{ 21344 }, -- Enigma Boots
		{ 21648 }, -- Recomposed Boots
		{ 22500 }, -- Frostfire Sandals
		{ 19147 }, -- Ring of Spell Power
		{ 19403 }, -- Band of Forced Concentration
		{ 21709 }, -- Ring of the Fallen God
		{ 23031 }, -- Band of the Inevitable
		{ 23237 }, -- Ring of the Eternal Flame
		{ 23062 }, -- Frostfire Ring
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19339, 30 }, -- Mind Quickening Gem
		{ 19379 }, -- Neltharion's Tear
		{ 19950, 35 }, -- Zandalarian Hero Charm
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 23207, 40 }, -- Mark of the Champion
		{ 17103 }, -- Azuresong Mageblade
		{ 19142 }, -- Fire Runed Grimoire
		{ 18842 }, -- Staff of Dominance
		{ 19356 }, -- Staff of the Shadow Flame
		{ 22807 }, -- Wraith Blade
		{ 23049 }, -- Sapphiron's Left Eye
		{ 17077 }, -- Crimson Shocker
		{ 21603 }, -- Wand of Qiraji Nobility
		{ 22821 }, -- Doomfinger
		{ 22589 }, -- Atiesh, Greatstaff of the Guardian
	},
	MAGE_FIRE = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22267 }, -- Spellweaver's Turban
		{ 22403 }, -- Diana's Pearl Necklace
		{ 11782 }, -- Boreal Mantle
		{ 14112 }, -- Felcloth Shoulders
		{ 11623 }, -- Spritecaster Cape
		{ 18350 }, -- Amplifying Cloak
		{ 14152 }, -- Robe of the Archmage
		{ 14136 }, -- Robe of Winter Night
		{ 11962 }, -- Manacle Cuffs
		{ 18497 }, -- Sublime Wristguards
		{ 13253 }, -- Hands of Power
		{ 11662 }, -- Ban'thok Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 11822 }, -- Omnicast Boots
		{ 18735 }, -- Maleki's Footwraps
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 13938 }, -- Bonecreeper Stylus
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 16795 }, -- Arcanist Crown
		{ 16914 }, -- Netherwind Crown
		{ 21347 }, -- Enigma Circlet
		{ 22498 }, -- Frostfire Circlet
		{ 17109 }, -- Choker of Enlightenment
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 21608 }, -- Amulet of Vek'nilash
		{ 16797 }, -- Arcanist Mantle
		{ 16917 }, -- Netherwind Mantle
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 21345 }, -- Enigma Shoulderpads
		{ 22499 }, -- Frostfire Shoulderpads
		{ 19857 }, -- Cloak of Consumption
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 16798 }, -- Arcanist Robes
		{ 16916 }, -- Netherwind Robes
		{ 21343 }, -- Enigma Robes
		{ 22496 }, -- Frostfire Robe
		{ 19374 }, -- Bracers of Arcane Accuracy
		{ 16918 }, -- Netherwind Bindings
		{ 21186 }, -- Rockfury Bracers
		{ 22503 }, -- Frostfire Bindings
		{ 18808 }, -- Gloves of the Hypnotic Flame
		{ 16913 }, -- Netherwind Gloves
		{ 21585 }, -- Dark Storm Gauntlets
		{ 22501 }, -- Frostfire Gloves
		{ 19136 }, -- Mana Igniting Cord
		{ 16818 }, -- Netherwind Belt
		{ 22730 }, -- Eyestalk Waist Cord
		{ 22502 }, -- Frostfire Belt
		{ 16796 }, -- Arcanist Leggings
		{ 16915 }, -- Netherwind Pants
		{ 21346 }, -- Enigma Leggings
		{ 23070 }, -- Leggings of Polarity
		{ 22497 }, -- Frostfire Leggings
		{ 16912 }, -- Netherwind Boots
		{ 21600 }, -- Boots of Epiphany
		{ 21344 }, -- Enigma Boots
		{ 21648 }, -- Recomposed Boots
		{ 22500 }, -- Frostfire Sandals
		{ 19147 }, -- Ring of Spell Power
		{ 19403 }, -- Band of Forced Concentration
		{ 21709 }, -- Ring of the Fallen God
		{ 23031 }, -- Band of the Inevitable
		{ 23237 }, -- Ring of the Eternal Flame
		{ 23062 }, -- Frostfire Ring
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19339, 30 }, -- Mind Quickening Gem
		{ 19379 }, -- Neltharion's Tear
		{ 19950, 35 }, -- Zandalarian Hero Charm
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 23207, 40 }, -- Mark of the Champion
		{ 17103 }, -- Azuresong Mageblade
		{ 19142 }, -- Fire Runed Grimoire
		{ 18842 }, -- Staff of Dominance
		{ 19356 }, -- Staff of the Shadow Flame
		{ 22807 }, -- Wraith Blade
		{ 23049 }, -- Sapphiron's Left Eye
		{ 17077 }, -- Crimson Shocker
		{ 21603 }, -- Wand of Qiraji Nobility
		{ 22821 }, -- Doomfinger
		{ 22589 }, -- Atiesh, Greatstaff of the Guardian
	},
	MAGE_FROST = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22267 }, -- Spellweaver's Turban
		{ 22403 }, -- Diana's Pearl Necklace
		{ 11782 }, -- Boreal Mantle
		{ 14112 }, -- Felcloth Shoulders
		{ 11623 }, -- Spritecaster Cape
		{ 18350 }, -- Amplifying Cloak
		{ 14152 }, -- Robe of the Archmage
		{ 14136 }, -- Robe of Winter Night
		{ 11962 }, -- Manacle Cuffs
		{ 18497 }, -- Sublime Wristguards
		{ 13253 }, -- Hands of Power
		{ 11662 }, -- Ban'thok Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 11822 }, -- Omnicast Boots
		{ 18735 }, -- Maleki's Footwraps
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 13938 }, -- Bonecreeper Stylus
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 16795 }, -- Arcanist Crown
		{ 16914 }, -- Netherwind Crown
		{ 21347 }, -- Enigma Circlet
		{ 22498 }, -- Frostfire Circlet
		{ 17109 }, -- Choker of Enlightenment
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 21608 }, -- Amulet of Vek'nilash
		{ 16797 }, -- Arcanist Mantle
		{ 16917 }, -- Netherwind Mantle
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 21345 }, -- Enigma Shoulderpads
		{ 22499 }, -- Frostfire Shoulderpads
		{ 19857 }, -- Cloak of Consumption
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 16798 }, -- Arcanist Robes
		{ 16916 }, -- Netherwind Robes
		{ 21343 }, -- Enigma Robes
		{ 22496 }, -- Frostfire Robe
		{ 19374 }, -- Bracers of Arcane Accuracy
		{ 16918 }, -- Netherwind Bindings
		{ 21186 }, -- Rockfury Bracers
		{ 22503 }, -- Frostfire Bindings
		{ 18808 }, -- Gloves of the Hypnotic Flame
		{ 16913 }, -- Netherwind Gloves
		{ 21585 }, -- Dark Storm Gauntlets
		{ 22501 }, -- Frostfire Gloves
		{ 19136 }, -- Mana Igniting Cord
		{ 16818 }, -- Netherwind Belt
		{ 22730 }, -- Eyestalk Waist Cord
		{ 22502 }, -- Frostfire Belt
		{ 16796 }, -- Arcanist Leggings
		{ 16915 }, -- Netherwind Pants
		{ 21346 }, -- Enigma Leggings
		{ 23070 }, -- Leggings of Polarity
		{ 22497 }, -- Frostfire Leggings
		{ 16912 }, -- Netherwind Boots
		{ 21600 }, -- Boots of Epiphany
		{ 21344 }, -- Enigma Boots
		{ 21648 }, -- Recomposed Boots
		{ 22500 }, -- Frostfire Sandals
		{ 19147 }, -- Ring of Spell Power
		{ 19403 }, -- Band of Forced Concentration
		{ 21709 }, -- Ring of the Fallen God
		{ 23031 }, -- Band of the Inevitable
		{ 23237 }, -- Ring of the Eternal Flame
		{ 23062 }, -- Frostfire Ring
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19339, 30 }, -- Mind Quickening Gem
		{ 19379 }, -- Neltharion's Tear
		{ 19950, 35 }, -- Zandalarian Hero Charm
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 23207, 40 }, -- Mark of the Champion
		{ 17103 }, -- Azuresong Mageblade
		{ 19142 }, -- Fire Runed Grimoire
		{ 18842 }, -- Staff of Dominance
		{ 19356 }, -- Staff of the Shadow Flame
		{ 22807 }, -- Wraith Blade
		{ 23049 }, -- Sapphiron's Left Eye
		{ 17077 }, -- Crimson Shocker
		{ 21603 }, -- Wand of Qiraji Nobility
		{ 22821 }, -- Doomfinger
		{ 22589 }, -- Atiesh, Greatstaff of the Guardian
	},
	WARLOCK_SHADOW = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22267 }, -- Spellweaver's Turban
		{ 22403 }, -- Diana's Pearl Necklace
		{ 14112 }, -- Felcloth Shoulders
		{ 18681 }, -- Burial Shawl
		{ 11623 }, -- Spritecaster Cape
		{ 18350 }, -- Amplifying Cloak
		{ 14153 }, -- Robe of the Void
		{ 14136 }, -- Robe of Winter Night
		{ 10461 }, -- Shadowy Bracers
		{ 18497 }, -- Sublime Wristguards
		{ 13253 }, -- Hands of Power
		{ 18407 }, -- Felcloth Gloves
		{ 11662 }, -- Ban'thok Sash
		{ 18740 }, -- Thuzadin Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 18735 }, -- Maleki's Footwraps
		{ 11822 }, -- Omnicast Boots
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 13938 }, -- Bonecreeper Stylus
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 16808 }, -- Felheart Horns
		{ 16929 }, -- Nemesis Skullcap
		{ 22506 }, -- Plagueheart Circlet
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 16932 }, -- Nemesis Spaulders
		{ 22507 }, -- Plagueheart Shoulderpads
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 16931 }, -- Nemesis Robes
		{ 22504 }, -- Plagueheart Robe
		{ 21186 }, -- Rockfury Bracers
		{ 22511 }, -- Plagueheart Bindings
		{ 21585 }, -- Dark Storm Gauntlets
		{ 22509 }, -- Plagueheart Gloves
		{ 22730 }, -- Eyestalk Waist Cord
		{ 22510 }, -- Plagueheart Belt
		{ 23070 }, -- Leggings of Polarity
		{ 22505 }, -- Plagueheart Leggings
		{ 21600 }, -- Boots of Epiphany
		{ 22508 }, -- Plagueheart Sandals
		{ 19147 }, -- Ring of Spell Power
		{ 23031 }, -- Band of the Inevitable
		{ 21709 }, -- Ring of the Fallen God
		{ 23063 }, -- Plagueheart Ring
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19379 }, -- Neltharion's Tear
		{ 19950, 35 }, -- Zandalarian Hero Charm
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 23207, 40 }, -- Mark of the Champion
		{ 18842 }, -- Staff of Dominance
		{ 22807 }, -- Wraith Blade
		{ 23049 }, -- Sapphiron's Left Eye
		{ 22821 }, -- Doomfinger
		{ 22630 }, -- Atiesh, Greatstaff of the Guardian
	},
	WARLOCK_FIRE = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22267 }, -- Spellweaver's Turban
		{ 22403 }, -- Diana's Pearl Necklace
		{ 14112 }, -- Felcloth Shoulders
		{ 18681 }, -- Burial Shawl
		{ 11623 }, -- Spritecaster Cape
		{ 18350 }, -- Amplifying Cloak
		{ 14153 }, -- Robe of the Void
		{ 14136 }, -- Robe of Winter Night
		{ 10461 }, -- Shadowy Bracers
		{ 18497 }, -- Sublime Wristguards
		{ 13253 }, -- Hands of Power
		{ 18407 }, -- Felcloth Gloves
		{ 11662 }, -- Ban'thok Sash
		{ 18740 }, -- Thuzadin Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 18735 }, -- Maleki's Footwraps
		{ 11822 }, -- Omnicast Boots
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 13938 }, -- Bonecreeper Stylus
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 16808 }, -- Felheart Horns
		{ 16929 }, -- Nemesis Skullcap
		{ 22506 }, -- Plagueheart Circlet
		{ 18814 }, -- Choker of the Fire Lord
		{ 23057 }, -- Gem of Trapped Innocents
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 16932 }, -- Nemesis Spaulders
		{ 22507 }, -- Plagueheart Shoulderpads
		{ 17078 }, -- Sapphiron Drape
		{ 23050 }, -- Cloak of the Necropolis
		{ 16931 }, -- Nemesis Robes
		{ 22504 }, -- Plagueheart Robe
		{ 21186 }, -- Rockfury Bracers
		{ 22511 }, -- Plagueheart Bindings
		{ 21585 }, -- Dark Storm Gauntlets
		{ 22509 }, -- Plagueheart Gloves
		{ 22730 }, -- Eyestalk Waist Cord
		{ 22510 }, -- Plagueheart Belt
		{ 23070 }, -- Leggings of Polarity
		{ 22505 }, -- Plagueheart Leggings
		{ 21600 }, -- Boots of Epiphany
		{ 22508 }, -- Plagueheart Sandals
		{ 19147 }, -- Ring of Spell Power
		{ 23031 }, -- Band of the Inevitable
		{ 21709 }, -- Ring of the Fallen God
		{ 23063 }, -- Plagueheart Ring
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19379 }, -- Neltharion's Tear
		{ 19950, 35 }, -- Zandalarian Hero Charm
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 23207, 40 }, -- Mark of the Champion
		{ 18842 }, -- Staff of Dominance
		{ 22807 }, -- Wraith Blade
		{ 23049 }, -- Sapphiron's Left Eye
		{ 22821 }, -- Doomfinger
		{ 22630 }, -- Atiesh, Greatstaff of the Guardian
	},
	DEATHKNIGHT_BLOOD = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 19372 }, -- Helm of Endless Rage
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
		{ 23000 }, -- Plated Abomination Ribcage
		{ 22936 }, -- Wristguards of Vengeance
		{ 17063 }, -- Band of Accuria
		{ 22691 }, -- Corrupted Ashbringer
	},
	DEATHKNIGHT_FROST = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 19372 }, -- Helm of Endless Rage
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
		{ 23000 }, -- Plated Abomination Ribcage
		{ 22936 }, -- Wristguards of Vengeance
		{ 17063 }, -- Band of Accuria
		{ 22691 }, -- Corrupted Ashbringer
	},
	DEATHKNIGHT_UNHOLY = {
		{ 12640 }, -- Lionheart Helm
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 11726 }, -- Savage Gladiator Chain
		{ 13400 }, -- Vambraces of the Sadist
		{ 19146 }, -- Wristguards of Stability
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13959 }, -- Omokk's Girth Restrainer
		{ 13142 }, -- Brigam Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12555 }, -- Battlechaser's Greaves
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18500 }, -- Tarnished Elven Ring
		{ 11815, 40 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 20130, 30 }, -- Diamond Flask
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 13286 }, -- Rivenspike
		{ 18737 }, -- Bone Slicing Hatchet
		{ 11684 }, -- Ironfoe
		{ 12784 }, -- Arcanite Reaper
		{ 19372 }, -- Helm of Endless Rage
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19394 }, -- Drake Talon Pauldrons
		{ 19436 }, -- Cloak of Draconic Might
		{ 21710 }, -- Cloak of the Fallen God
		{ 23045 }, -- Shroud of Dominion
		{ 21814 }, -- Breastplate of Annihilation
		{ 23226 }, -- Ghoul Skin Tunic
		{ 21618 }, -- Hive Defiler Wristguards
		{ 19143 }, -- Flameguard Gauntlets
		{ 21581 }, -- Gauntlets of Annihilation
		{ 19137 }, -- Onslaught Girdle
		{ 23219 }, -- Girdle of the Mentor
		{ 22385 }, -- Titanic Leggings
		{ 19402 }, -- Legguards of the Fallen Crusader
		{ 19387 }, -- Chromatic Boots
		{ 21688 }, -- Boots of the Fallen Hero
		{ 18821 }, -- Quick Strike Ring
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 23038 }, -- Band of Unnatural Forces
		{ 19406 }, -- Drake Fang Talisman
		{ 21670, 45 }, -- Badge of the Swarmguard
		{ 22954, 45 }, -- Kiss of the Spider
		{ 23041, 40 }, -- Slayer's Crest
		{ 21180, 40 }, -- Earthstrike
		{ 23570, 40 }, -- Jom Gabbar
		{ 23206 }, -- Mark of the Champion
		{ 18832 }, -- Brutality Blade
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19363 }, -- Crul'shorukh, Edge of Chaos
		{ 17068 }, -- Deathbringer
		{ 19335 }, -- Spineshatter
		{ 22816 }, -- Hatchet of Sundered Bone
		{ 22806 }, -- Widow's Remorse
		{ 23577 }, -- The Hungering Cold
		{ 17076 }, -- Bonereaver's Edge
		{ 18822 }, -- Obsidian Edged Blade
		{ 19364 }, -- Ashkandi, Greatsword of the Brotherhood
		{ 19357 }, -- Herald of Woe
		{ 21134 }, -- Dark Edge of Insanity
		{ 22798 }, -- Might of Menethil
		{ 22815 }, -- Severance
		{ 19019, 640 }, -- Thunderfury, Blessed Blade of the Windseeker
		{ 23000 }, -- Plated Abomination Ribcage
		{ 22936 }, -- Wristguards of Vengeance
		{ 17063 }, -- Band of Accuria
		{ 22691 }, -- Corrupted Ashbringer
	},
	DEATHKNIGHT_TANK = {
		{ 12640 }, -- Lionheart Helm
		{ 16731 }, -- Helm of Valor
		{ 22659 }, -- Medallion of the Dawn
		{ 19159 }, -- Woven Ivy Necklace
		{ 14552 }, -- Stockade Pauldrons
		{ 12557 }, -- Ebonsteel Spaulders
		{ 12895 }, -- Breastplate of the Chromatic Flight
		{ 16730 }, -- Breastplate of Valor
		{ 13951 }, -- Vigorsteel Vambraces
		{ 16735 }, -- Bracers of Valor
		{ 12639 }, -- Stronghold Gauntlets
		{ 13162 }, -- Reiver Claws
		{ 13142 }, -- Brigam Girdle
		{ 14554 }, -- Cloudkeeper Legplates
		{ 12935 }, -- Warmaster Legguards
		{ 14549 }, -- Boots of Avoidance
		{ 11787 }, -- Shalehusk Boots
		{ 20130, 30 }, -- Diamond Flask
		{ 833 }, -- Lifestone
		{ 11815 }, -- Hand of Justice
		{ 19120 }, -- Rune of the Guard Captain
		{ 15806 }, -- Mirah's Song
		{ 11684 }, -- Ironfoe
		{ 22418 }, -- Dreadnaught Helmet
		{ 22419 }, -- Dreadnaught Pauldrons
		{ 22416 }, -- Dreadnaught Breastplate
		{ 22423 }, -- Dreadnaught Bracers
		{ 22421 }, -- Dreadnaught Gauntlets
		{ 22422 }, -- Dreadnaught Waistguard
		{ 22417 }, -- Dreadnaught Legplates
		{ 22420 }, -- Dreadnaught Sabatons
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 13397 }, -- Stoneskin Gargoyle Cape
		{ 17063 }, -- Band of Accuria
		{ 21601 }, -- Ring of Emperor Vek'lor
		{ 17759 }, -- Mark of Resolution
		{ 11810, 35 }, -- Force of Will
		{ 19431, 30 }, -- Styleen's Impeding Scarab
		{ 23040, 35 }, -- Glyph of Deflection
		{ 13966, 30 }, -- Mark of Tyranny
		{ 18832 }, -- Brutality Blade
		{ 17068 }, -- Deathbringer
		{ 19352 }, -- Chromatically Tempered Sword
		{ 23577 }, -- The Hungering Cold
		{ 19019, 180 }, -- Thunderfury, Blessed Blade of the Windseeker
		{ 12952 }, -- Gyth's Skull
		{ 13091 }, -- Medallion of Grand Marshal Morris
		{ 18495 }, -- Redoubt Cloak
		{ 14624 }, -- Deathbone Chestplate
		{ 12550 }, -- Runed Golem Shackles
		{ 18754 }, -- Fel Hardened Bracers
		{ 14622 }, -- Deathbone Gauntlets
		{ 14620 }, -- Deathbone Girdle
		{ 14623 }, -- Deathbone Legguards
		{ 14621 }, -- Deathbone Sabatons
		{ 11669 }, -- Naglering
		{ 10779 }, -- Demon's Blood
		{ 11784 }, -- Arbiter's Blade
		{ 18396 }, -- Mind Carver
		{ 17065 }, -- Medallion of Steadfast Might
		{ 19383 }, -- Master Dragonslayer's Medallion
		{ 22732 }, -- Mark of C'Thun
		{ 21639 }, -- Pauldrons of the Unrelenting
		{ 22938 }, -- Cryptfiend Silk Cloak
		{ 21674 }, -- Gauntlets of Steadfast Determination
		{ 21598 }, -- Royal Qiraji Belt
		{ 19855 }, -- Bloodsoaked Legplates
		{ 21706 }, -- Boots of the Unwavering Will
		{ 22722 }, -- Seal of the Gurubashi Berserker
		{ 21196 }, -- Signet Ring of the Bronze Dragonflight
		{ 21197 }, -- Signet Ring of the Bronze Dragonflight
		{ 21198 }, -- Signet Ring of the Bronze Dragonflight
		{ 21199 }, -- Signet Ring of the Bronze Dragonflight
		{ 21200 }, -- Signet Ring of the Bronze Dragonflight
		{ 21201 }, -- Signet Ring of the Bronze Dragonflight
		{ 21202 }, -- Signet Ring of the Bronze Dragonflight
		{ 21203 }, -- Signet Ring of the Bronze Dragonflight
		{ 21204 }, -- Signet Ring of the Bronze Dragonflight
		{ 21205 }, -- Signet Ring of the Bronze Dragonflight
		{ 21206 }, -- Signet Ring of the Bronze Dragonflight
		{ 21207 }, -- Signet Ring of the Bronze Dragonflight
		{ 21208 }, -- Signet Ring of the Bronze Dragonflight
		{ 21209 }, -- Signet Ring of the Bronze Dragonflight
		{ 21210 }, -- Signet Ring of the Bronze Dragonflight
		{ 18406 }, -- Onyxia Blood Talisman
		{ 17103 }, -- Azuresong Mageblade
		{ 19360 }, -- Lok'amir il Romathis
		{ 21622 }, -- Sharpened Silithid Femur
	},
	ROGUE_SWORDS = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 12587 }, -- Eye of Rend
		{ 16821 }, -- Nightslayer Cover
		{ 16908 }, -- Bloodfang Hood
		{ 21360 }, -- Deathdealer's Helm
		{ 22478 }, -- Bonescythe Helmet
		{ 15411 }, -- Mark of Fordring
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 12927 }, -- Truestrike Shoulders
		{ 16823 }, -- Nightslayer Shoulder Pads
		{ 16832 }, -- Bloodfang Spaulders
		{ 21361 }, -- Deathdealer's Spaulders
		{ 22479 }, -- Bonescythe Pauldrons
		{ 13340 }, -- Cape of the Black Baron
		{ 19398 }, -- Cloak of Firemaw
		{ 21710 }, -- Cloak of the Fallen God
		{ 17102 }, -- Cloak of the Shrouded Mists
		{ 23045 }, -- Shroud of Dominion
		{ 14637 }, -- Cadaverous Armor
		{ 16820 }, -- Nightslayer Chestpiece
		{ 16905 }, -- Bloodfang Chestpiece
		{ 21364 }, -- Deathdealer's Vest
		{ 22476 }, -- Bonescythe Breastplate
		{ 16710 }, -- Shadowcraft Bracers
		{ 19146 }, -- Wristguards of Stability
		{ 16825 }, -- Nightslayer Bracelets
		{ 16911 }, -- Bloodfang Bracers
		{ 22483 }, -- Bonescythe Bracers
		{ 15063 }, -- Devilsaur Gauntlets
		{ 16826 }, -- Nightslayer Gloves
		{ 16907 }, -- Bloodfang Gloves
		{ 21672 }, -- Gloves of Enforcement
		{ 22481 }, -- Bonescythe Gauntlets
		{ 13252 }, -- Cloudrunner Girdle
		{ 16827 }, -- Nightslayer Belt
		{ 16910 }, -- Bloodfang Belt
		{ 22482 }, -- Bonescythe Waistguard
		{ 15062 }, -- Devilsaur Leggings
		{ 16822 }, -- Nightslayer Pants
		{ 16909 }, -- Bloodfang Pants
		{ 21362 }, -- Deathdealer's Leggings
		{ 22477 }, -- Bonescythe Legplates
		{ 12553 }, -- Swiftwalker Boots
		{ 16824 }, -- Nightslayer Boots
		{ 16906 }, -- Bloodfang Boots
		{ 21359 }, -- Deathdealer's Boots
		{ 22480 }, -- Bonescythe Sabatons
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18821 }, -- Quick Strike Ring
		{ 17063 }, -- Band of Accuria
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 11815, 45 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 75 }, -- Kiss of the Spider
		{ 23206, 60 }, -- Mark of the Champion
		{ 18323 }, -- Satyr's Bow
		{ 12651 }, -- Blackcrow
		{ 17069 }, -- Striker's Mark
		{ 19368 }, -- Dragonbreath Hand Cannon
		{ 22812 }, -- Nerubian Slavemaker
		{ 12940 }, -- Dal'Rend's Sacred Charge
		{ 12939 }, -- Dal'Rend's Tribal Guardian
		{ 18832 }, -- Brutality Blade
		{ 17075 }, -- Vis'kag the Bloodletter
		{ 19352 }, -- Chromatically Tempered Sword
		{ 19351 }, -- Maladath, Runed Blade of the Black Flight
		{ 23577 }, -- The Hungering Cold
	},
	ROGUE_DAGGERS = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 12587 }, -- Eye of Rend
		{ 16821 }, -- Nightslayer Cover
		{ 16908 }, -- Bloodfang Hood
		{ 21360 }, -- Deathdealer's Helm
		{ 22478 }, -- Bonescythe Helmet
		{ 15411 }, -- Mark of Fordring
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 23053 }, -- Stormrage's Talisman of Seething
		{ 12927 }, -- Truestrike Shoulders
		{ 16823 }, -- Nightslayer Shoulder Pads
		{ 16832 }, -- Bloodfang Spaulders
		{ 21361 }, -- Deathdealer's Spaulders
		{ 22479 }, -- Bonescythe Pauldrons
		{ 13340 }, -- Cape of the Black Baron
		{ 19398 }, -- Cloak of Firemaw
		{ 21710 }, -- Cloak of the Fallen God
		{ 17102 }, -- Cloak of the Shrouded Mists
		{ 23045 }, -- Shroud of Dominion
		{ 14637 }, -- Cadaverous Armor
		{ 16820 }, -- Nightslayer Chestpiece
		{ 16905 }, -- Bloodfang Chestpiece
		{ 21364 }, -- Deathdealer's Vest
		{ 22476 }, -- Bonescythe Breastplate
		{ 16710 }, -- Shadowcraft Bracers
		{ 19146 }, -- Wristguards of Stability
		{ 16825 }, -- Nightslayer Bracelets
		{ 16911 }, -- Bloodfang Bracers
		{ 22483 }, -- Bonescythe Bracers
		{ 15063 }, -- Devilsaur Gauntlets
		{ 16826 }, -- Nightslayer Gloves
		{ 16907 }, -- Bloodfang Gloves
		{ 21672 }, -- Gloves of Enforcement
		{ 22481 }, -- Bonescythe Gauntlets
		{ 13252 }, -- Cloudrunner Girdle
		{ 16827 }, -- Nightslayer Belt
		{ 16910 }, -- Bloodfang Belt
		{ 22482 }, -- Bonescythe Waistguard
		{ 15062 }, -- Devilsaur Leggings
		{ 16822 }, -- Nightslayer Pants
		{ 16909 }, -- Bloodfang Pants
		{ 21362 }, -- Deathdealer's Leggings
		{ 22477 }, -- Bonescythe Legplates
		{ 12553 }, -- Swiftwalker Boots
		{ 16824 }, -- Nightslayer Boots
		{ 16906 }, -- Bloodfang Boots
		{ 21359 }, -- Deathdealer's Boots
		{ 22480 }, -- Bonescythe Sabatons
		{ 17713 }, -- Blackstone Ring
		{ 13098 }, -- Painweaver Band
		{ 18821 }, -- Quick Strike Ring
		{ 17063 }, -- Band of Accuria
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 11815, 45 }, -- Hand of Justice
		{ 13965 }, -- Blackhand's Breadth
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 75 }, -- Kiss of the Spider
		{ 23206, 60 }, -- Mark of the Champion
		{ 18323 }, -- Satyr's Bow
		{ 12651 }, -- Blackcrow
		{ 17069 }, -- Striker's Mark
		{ 19368 }, -- Dragonbreath Hand Cannon
		{ 22812 }, -- Nerubian Slavemaker
		{ 12590 }, -- Felstriker
		{ 18816 }, -- Perdition's Blade
		{ 18805 }, -- Core Hound Tooth
		{ 18392 }, -- Distracting Dagger
		{ 21126 }, -- Death's Sting
		{ 18823 }, -- Aged Core Leather Gloves
	},
	PRIEST_HEAL = {
		{ 16693 }, -- Devout Crown
		{ 16813 }, -- Circlet of Prophecy
		{ 16921 }, -- Halo of Transcendence
		{ 21348 }, -- Tiara of the Oracle
		{ 22514 }, -- Circlet of Faith
		{ 18723 }, -- Animated Chain Necklace
		{ 17109 }, -- Choker of Enlightenment
		{ 23036 }, -- Necklace of Necropsy
		{ 18681 }, -- Burial Shawl
		{ 16695 }, -- Devout Mantle
		{ 16816 }, -- Mantle of Prophecy
		{ 16924 }, -- Pauldrons of Transcendence
		{ 22515 }, -- Shoulderpads of Faith
		{ 18510 }, -- Hide of the Wild
		{ 14154 }, -- Truefaith Vestments
		{ 16815 }, -- Robes of Prophecy
		{ 16923 }, -- Robes of Transcendence
		{ 22512 }, -- Robe of Faith
		{ 16819 }, -- Vambraces of Prophecy
		{ 16926 }, -- Bindings of Transcendence
		{ 22519 }, -- Bindings of Faith
		{ 16812 }, -- Gloves of Prophecy
		{ 16920 }, -- Handguards of Transcendence
		{ 22517 }, -- Gloves of Faith
		{ 18327 }, -- Whipvine Cord
		{ 16817 }, -- Girdle of Prophecy
		{ 16925 }, -- Belt of Transcendence
		{ 22518 }, -- Belt of Faith
		{ 11841 }, -- Senior Designer's Pantaloons
		{ 16814 }, -- Pants of Prophecy
		{ 16922 }, -- Leggings of Transcendence
		{ 22513 }, -- Leggings of Faith
		{ 18507 }, -- Boots of the Full Moon
		{ 16811 }, -- Boots of Prophecy
		{ 16919 }, -- Boots of Transcendence
		{ 22516 }, -- Sandals of Faith
		{ 16058 }, -- Fordring's Seal
		{ 18103 }, -- Band of Rumination
		{ 19140 }, -- Cauterizing Band
		{ 19382 }, -- Pure Elementium Band
		{ 11819, 20 }, -- Second Wind
		{ 18371 }, -- Mindtap Talisman
		{ 22268, 20 }, -- Draconic Infused Emblem
		{ 19395 }, -- Rejuvenating Gem
		{ 18469, 15 }, -- Royal Seal of Eldre'Thalas
		{ 11923 }, -- The Hammer of Grace
		{ 11928 }, -- Thaurissan's Royal Scepter
		{ 16997 }, -- Stormrager
		{ 17105 }, -- Aurastone Hammer
		{ 19360 }, -- Lok'amir il Romathis
		{ 23056 }, -- Hammer of the Twisting Nether
	},
	PRIEST_SHADOW = {
		{ 18727 }, -- Crimson Felt Hat
		{ 18691 }, -- Dark Advisor's Pendant
		{ 14112 }, -- Felcloth Shoulders
		{ 14136 }, -- Robe of Winter Night
		{ 13253 }, -- Hands of Power
		{ 18407 }, -- Felcloth Gloves
		{ 13170 }, -- Skyshroud Leggings
		{ 18735 }, -- Maleki's Footwraps
		{ 12543 }, -- Songstone of Ironforge
		{ 12545 }, -- Eye of Orgrimmar
		{ 12930, 25 }, -- Briarwood Reed
		{ 13968 }, -- Eye of the Beast
		{ 13349 }, -- Scepter of the Unholy
		{ 11904 }, -- Spirit of Aquementas
		{ 13396 }, -- Skul's Ghastly Touch
		{ 19375 }, -- Mish'undare, Circlet of the Mind Flayer
		{ 19370 }, -- Mantle of the Blackwing Cabal
		{ 14153 }, -- Robe of the Void
		{ 19147 }, -- Ring of Spell Power
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 19379 }, -- Neltharion's Tear
		{ 18842 }, -- Staff of Dominance
		{ 23207, 40 }, -- Mark of the Champion
	},
	DRUID_CAT = {
		{ 8345, 40 }, -- Wolfshead Helm
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 13340 }, -- Cape of the Black Baron
		{ 14637 }, -- Cadaverous Armor
		{ 12966 }, -- Blackmist Armguards
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13252 }, -- Cloudrunner Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 12553 }, -- Swiftwalker Boots
		{ 17713 }, -- Blackstone Ring
		{ 22255 }, -- Magma Forged Band
		{ 13965 }, -- Blackhand's Breadth
		{ 11815, 45 }, -- Hand of Justice
		{ 22397, 20 }, -- Idol of Ferocity
		{ 9449, 60 }, -- Manual Crowd Pummeler
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19377 }, -- Prestor's Talisman of Connivery
		{ 21664 }, -- Barbed Choker
		{ 19398 }, -- Cloak of Firemaw
		{ 17102 }, -- Cloak of the Shrouded Mists
		{ 19146 }, -- Wristguards of Stability
		{ 21672 }, -- Gloves of Enforcement
		{ 18821 }, -- Quick Strike Ring
		{ 17063 }, -- Band of Accuria
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19432 }, -- Circle of Applied Force
		{ 19406 }, -- Drake Fang Talisman
		{ 22954, 75 }, -- Kiss of the Spider
		{ 23206, 60 }, -- Mark of the Champion
	},
	DRUID_BEAR = {
		{ 13404 }, -- Mask of the Unforgiven
		{ 15411 }, -- Mark of Fordring
		{ 12927 }, -- Truestrike Shoulders
		{ 18689 }, -- Phantasmal Cloak
		{ 12757 }, -- Breastplate of Bloodthirst
		{ 12966 }, -- Blackmist Armguards
		{ 15063 }, -- Devilsaur Gauntlets
		{ 13252 }, -- Cloudrunner Girdle
		{ 15062 }, -- Devilsaur Leggings
		{ 13210 }, -- Pads of the Dread Wolf
		{ 12544 }, -- Thrall's Resolve
		{ 17713 }, -- Blackstone Ring
		{ 13965 }, -- Blackhand's Breadth
		{ 17774 }, -- Mark of the Chosen
		{ 23198, 15 }, -- Idol of Brutality
		{ 18404 }, -- Onyxia Tooth Pendant
		{ 19146 }, -- Wristguards of Stability
		{ 21672 }, -- Gloves of Enforcement
		{ 17063 }, -- Band of Accuria
		{ 19384 }, -- Master Dragonslayer's Ring
		{ 19406 }, -- Drake Fang Talisman
	},
	DRUID_BALANCE = {
		{ 18727 }, -- Crimson Felt Hat
		{ 22403 }, -- Diana's Pearl Necklace
		{ 18681 }, -- Burial Shawl
		{ 11623 }, -- Spritecaster Cape
		{ 11924 }, -- Robes of the Royal Crown
		{ 11962 }, -- Manacle Cuffs
		{ 13253 }, -- Hands of Power
		{ 11662 }, -- Ban'thok Sash
		{ 13170 }, -- Skyshroud Leggings
		{ 11822 }, -- Omnicast Boots
		{ 12545 }, -- Eye of Orgrimmar
		{ 12543 }, -- Songstone of Ironforge
		{ 11824 }, -- Cyclopean Band
		{ 13968 }, -- Eye of the Beast
		{ 12930, 25 }, -- Briarwood Reed
		{ 13964 }, -- Witchblade
		{ 11904 }, -- Spirit of Aquementas
		{ 19147 }, -- Ring of Spell Power
		{ 18820, 30 }, -- Talisman of Ephemeral Power
		{ 18842 }, -- Staff of Dominance
		{ 19379 }, -- Neltharion's Tear
		{ 23057 }, -- Gem of Trapped Innocents
		{ 22983 }, -- Rime Covered Mantle
		{ 23050 }, -- Cloak of the Necropolis
		{ 23031 }, -- Band of the Inevitable
		{ 23046 }, -- The Restrained Essence of Sapphiron
		{ 22800 }, -- Brimstone Staff
		{ 23197, 15 }, -- Idol of the Moon
		{ 23207, 40 }, -- Mark of the Champion
	},
	DRUID_RESTO = {
		{ 12960 }, -- Tribal War Feathers
		{ 18723 }, -- Animated Chain Necklace
		{ 15061 }, -- Living Shoulders
		{ 11623 }, -- Spritecaster Cape
		{ 13346 }, -- Robes of the Exalted
		{ 13208 }, -- Bleak Howler Armguards
		{ 12554 }, -- Hands of the Exalted Herald
		{ 18740 }, -- Thuzadin Sash
		{ 11841 }, -- Senior Designer's Pantaloons
		{ 13954 }, -- Verdant Footpads
		{ 13178 }, -- Rosewine Circle
		{ 16058 }, -- Fordring's Seal
		{ 11819, 20 }, -- Second Wind
		{ 12930, 20 }, -- Briarwood Reed
		{ 11923 }, -- The Hammer of Grace
		{ 11928 }, -- Thaurissan's Royal Scepter
		{ 18510 }, -- Hide of the Wild
		{ 19140 }, -- Cauterizing Band
		{ 19382 }, -- Pure Elementium Band
		{ 19395 }, -- Rejuvenating Gem
		{ 17105 }, -- Aurastone Hammer
		{ 23056 }, -- Hammer of the Twisting Nether
		{ 21712 }, -- Amulet of the Fallen God
		{ 22398, 20 }, -- Idol of Rejuvenation
	},
}

-- A line for a hand-picked item's tooltip: optional extras and odd ways to get them.
G.curatedNotes = {
	[21186] = "The end of a long Cenarion Circle quest chain in Silithus, opened by Ahn'Qiraj: you need Revered with the Cenarion Circle for it.", -- Rockfury Bracers
	[12757] = "Skinning The Beast needs 310: 300 plus Finkle's Skinner (+10), a dagger The Beast itself drops. The hide comes about 1 skin in 50.", -- Breastplate of Bloodthirst
	[14152] = "Tailoring 300 sews it, from a pattern that Firebrand Pyromancers drop in Lower Blackrock Spire. It binds when made, so you have to be the tailor.", -- Robe of the Archmage
	[9449] = "Optional: 3 uses of its haste, then it's just a weapon. Only for squeezing out every bit of damage; you'd need several.", -- Manual Crowd Pummeler
}
