"""Hand-picked Classic BiS and key upgrades, by item name (resolved against the realm's item_template).

Each entry: "Item name" or ("Item name", value) (an item id in place of the name picks one of several items sharing
a name) where value is the item's worth in the profile's score units
(attack power for melee, spell power for casters and healers) for items whose strength is a proc or use effect
the stat weights can't see. Where an item drops or is earned is looked up from the realm; crafted items carry
a 'craft' note since the world DB doesn't list recipes."""

ROGUE_COMMON = [
    # head
    "Mask of the Unforgiven", "Eye of Rend", "Nightslayer Cover", "Bloodfang Hood", "Deathdealer's Helm", "Bonescythe Helmet",
    # neck
    "Mark of Fordring", "Onyxia Tooth Pendant", "Prestor's Talisman of Connivery", "Barbed Choker",
    "Stormrage's Talisman of Seething",
    # shoulders
    "Truestrike Shoulders", "Nightslayer Shoulder Pads", "Bloodfang Spaulders", "Deathdealer's Spaulders", "Bonescythe Pauldrons",
    # back
    "Cape of the Black Baron", "Cloak of Firemaw", "Cloak of the Fallen God", "Cloak of the Shrouded Mists", "Shroud of Dominion",
    # chest
    "Cadaverous Armor", "Nightslayer Chestpiece", "Bloodfang Chestpiece", "Deathdealer's Vest", "Bonescythe Breastplate",
    # wrist (Nightslayer Bracelets: a rare Molten Core trash drop)
    "Shadowcraft Bracers", "Wristguards of Stability", "Nightslayer Bracelets", "Bloodfang Bracers", "Bonescythe Bracers",
    # hands
    "Devilsaur Gauntlets", "Nightslayer Gloves", "Bloodfang Gloves", "Gloves of Enforcement", "Bonescythe Gauntlets",
    # waist
    "Cloudrunner Girdle", "Nightslayer Belt", "Bloodfang Belt", "Bonescythe Waistguard",
    # legs
    "Devilsaur Leggings", "Nightslayer Pants", "Bloodfang Pants", "Deathdealer's Leggings", "Bonescythe Legplates",
    # feet
    "Swiftwalker Boots", "Nightslayer Boots", "Bloodfang Boots", "Deathdealer's Boots", "Bonescythe Sabatons",
    # rings
    "Blackstone Ring", "Painweaver Band", "Quick Strike Ring", "Band of Accuria", "Master Dragonslayer's Ring",
    "Circle of Applied Force",
    # trinkets
    ("Hand of Justice", 45), "Blackhand's Breadth", "Drake Fang Talisman", ("Kiss of the Spider", 75),
    (23206, 60),  # Mark of the Champion, the melee one (attack power against undead and demons)
    # ranged
    "Satyr's Bow", "Blackcrow", "Striker's Mark", "Dragonbreath Hand Cannon", "Nerubian Slavemaker",
]

WARLOCK_COMMON = [
    # pre-raid
    "Crimson Felt Hat", "Spellweaver's Turban", "Diana's Pearl Necklace", "Felcloth Shoulders", "Burial Shawl",
    "Spritecaster Cape", "Amplifying Cloak", "Robe of the Void", "Robe of Winter Night", "Shadowy Bracers",
    "Sublime Wristguards", "Hands of Power", "Felcloth Gloves", "Ban'thok Sash", "Thuzadin Sash",
    "Skyshroud Leggings", "Maleki's Footwraps", "Omnicast Boots", "Eye of Orgrimmar", "Songstone of Ironforge",
    "Cyclopean Band", ("Briarwood Reed", 25), "Eye of the Beast", "Witchblade", "Spirit of Aquementas",
    "Skul's Ghastly Touch", "Bonecreeper Stylus",
    # raids
    "Mish'undare, Circlet of the Mind Flayer", "Felheart Horns", "Nemesis Skullcap", "Plagueheart Circlet",
    "Choker of the Fire Lord", "Gem of Trapped Innocents", "Mantle of the Blackwing Cabal", "Nemesis Spaulders",
    "Plagueheart Shoulderpads", "Sapphiron Drape", "Cloak of the Necropolis", "Nemesis Robes", "Plagueheart Robe",
    "Rockfury Bracers", "Plagueheart Bindings", "Dark Storm Gauntlets", "Plagueheart Gloves", "Eyestalk Waist Cord",
    "Plagueheart Belt", "Leggings of Polarity", "Plagueheart Leggings", "Boots of Epiphany", "Plagueheart Sandals",
    "Ring of Spell Power", "Band of the Inevitable", "Ring of the Fallen God", "Plagueheart Ring",
    ("Talisman of Ephemeral Power", 30), "Neltharion's Tear", ("Zandalarian Hero Charm", 35),
    "The Restrained Essence of Sapphiron", (23207, 40),  # Mark of the Champion, the caster one
    "Staff of Dominance", "Wraith Blade", "Sapphiron's Left Eye", "Doomfinger",
    (22630, None),  # Atiesh, Greatstaff of the Guardian: the warlock one of the four sharing the name
]
# Arms, Fury and Fury with Titan's Grip share this; each list's own hand rules pick from it.
WARRIOR_DPS = [
    # pre-raid
    "Lionheart Helm", "Mask of the Unforgiven", "Mark of Fordring", "Truestrike Shoulders", "Cape of the Black Baron",
    "Savage Gladiator Chain", "Vambraces of the Sadist", "Wristguards of Stability", "Devilsaur Gauntlets",
    "Omokk's Girth Restrainer", "Brigam Girdle", "Devilsaur Leggings", "Battlechaser's Greaves", "Blackstone Ring",
    "Painweaver Band", "Tarnished Elven Ring", ("Hand of Justice", 40), "Blackhand's Breadth", ("Diamond Flask", 30),
    "Dal'Rend's Sacred Charge", "Dal'Rend's Tribal Guardian", "Rivenspike", "Bone Slicing Hatchet", "Ironfoe",
    "Arcanite Reaper", "Riphook",
    # raids
    "Helm of Endless Rage", "Conqueror's Crown", "Onyxia Tooth Pendant", "Prestor's Talisman of Connivery",
    "Barbed Choker", "Drake Talon Pauldrons", "Conqueror's Spaulders", "Cloak of Draconic Might",
    "Drape of Unyielding Strength", "Cloak of the Fallen God", "Shroud of Dominion", (21331, None),  # Conqueror's Breastplate
    "Breastplate of Annihilation", "Ghoul Skin Tunic", "Hive Defiler Wristguards", "Flameguard Gauntlets",
    "Gauntlets of Annihilation", "Onslaught Girdle", "Girdle of the Mentor", "Conqueror's Legguards",
    "Titanic Leggings", "Legguards of the Fallen Crusader", "Chromatic Boots", "Boots of the Fallen Hero",
    (21333, None),  # Conqueror's Greaves
    "Quick Strike Ring", "Master Dragonslayer's Ring", "Circle of Applied Force", "Band of Unnatural Forces",
    "Drake Fang Talisman", ("Badge of the Swarmguard", 45), ("Kiss of the Spider", 45), ("Slayer's Crest", 40),
    ("Earthstrike", 40), ("Jom Gabbar", 40), (23206, None),  # Mark of the Champion, the melee one
    "Brutality Blade", "Maladath, Runed Blade of the Black Flight", "Chromatically Tempered Sword",
    "Crul'shorukh, Edge of Chaos", "Deathbringer", "Spineshatter", "Death's Sting", "Hatchet of Sundered Bone",
    "Widow's Remorse", "The Hungering Cold", "Bonereaver's Edge", "Obsidian Edged Blade",
    "Ashkandi, Greatsword of the Brotherhood", "Herald of Woe", "Dark Edge of Insanity", "Might of Menethil",
    "Severance", "Striker's Mark", "Blastershot Launcher", "Nerubian Slavemaker",
    ("Thunderfury, Blessed Blade of the Windseeker", 640),  # with its nature proc, about 20 damage a second
]
WARRIOR_TANK = [
    # pre-raid
    "Lionheart Helm", "Helm of Valor", "Medallion of the Dawn", "Woven Ivy Necklace", "Stockade Pauldrons",
    "Ebonsteel Spaulders", "Breastplate of the Chromatic Flight", "Breastplate of Valor", "Vigorsteel Vambraces",
    "Bracers of Valor", "Stronghold Gauntlets", "Reiver Claws", "Brigam Girdle", "Cloudkeeper Legplates",
    "Warmaster Legguards", "Boots of Avoidance", "Shalehusk Boots", ("Diamond Flask", 30), "Lifestone", "Hand of Justice", "Rune of the Guard Captain", "Mirah's Song",
    "Ironfoe", "Draconian Deflector", "Riphook",
    # raids
    "Helm of Might", "Pauldrons of Might", "Breastplate of Might", "Legplates of Might", (16963, None),  # Helm of Wrath
    "Pauldrons of Wrath", "Breastplate of Wrath", "Bracelets of Wrath", "Gauntlets of Wrath", "Waistband of Wrath",
    "Legplates of Wrath", "Sabatons of Wrath", "Conqueror's Crown", "Conqueror's Spaulders", "Conqueror's Legguards",
    (22418, None), "Dreadnaught Pauldrons", "Dreadnaught Breastplate", "Dreadnaught Bracers", (22421, None),  # helmet, gauntlets
    "Dreadnaught Waistguard", (22417, None), "Dreadnaught Sabatons", "Ring of the Dreadnaught",  # legplates
    "Onyxia Tooth Pendant", "Stoneskin Gargoyle Cape", "Band of Accuria", "Ring of Emperor Vek'lor",
    "Mark of Resolution", ("Force of Will", 35), ("Styleen's Impeding Scarab", 30), ("Glyph of Deflection", 35),
    ("Mark of Tyranny", 30), "Elementium Reinforced Bulwark", "Drillborer Disk", "Aegis of the Blood God",
    "Brutality Blade", "Deathbringer",
    "Chromatically Tempered Sword", "The Hungering Cold", "Blastershot Launcher", "Nerubian Slavemaker",
    ("Quel'Serrar", 145), ("Thunderfury, Blessed Blade of the Windseeker", 180),  # with procs: armor; threat
]
# Shaman: Icy Veins' Classic lists, phase by phase (pre-raid to Naxxramas). Totems are worth their effect: Rage
# +30 spell power to the shocks, Sustaining +53 and Life +80 to Lesser Healing Wave, Flowing Water a little mana
# back from it, the Storm +33 to Lightning Bolt and Chain Lightning (a world drop).
SHAMAN_ELE = [
    # pre-raid
    "Robe of Volatile Power", "Tome of the Lost", "Briarwood Reed", "Staff of Dominance", ("Totem of Rage", 8),
    # raids
    "Earthfury Helmet", "Earthfury Epaulets", "Earthfury Vestments", "Earthfury Bracers", "Earthfury Gauntlets",
    "Earthfury Belt", "Earthfury Legguards", "Earthfury Boots", "Helmet of Ten Storms", "Epaulets of Ten Storms",
    "Bracers of Ten Storms", "Gauntlets of Ten Storms", "Belt of Ten Storms", "Legplates of Ten Storms",
    "Greaves of Ten Storms", "Stormcaller's Diadem", "Stormcaller's Pauldrons", "Stormcaller's Hauberk",
    "Stormcaller's Leggings", "Stormcaller's Footguards", "Mish'undare, Circlet of the Mind Flayer",
    "Pauldrons of Elemental Fury", "Choker of the Fire Lord", "Gem of Trapped Innocents", "Amulet of Vek'nilash",
    "Cloak of the Hakkari Worshippers", "Sapphiron Drape", "Cloak of the Necropolis", "Rockfury Bracers",
    "Dark Storm Gauntlets", "Gloves of the Hypnotic Flame", "Mana Igniting Cord", "Eyestalk Waist Cord",
    "Leggings of Polarity", "Verdant Footpads", "Boots of Epiphany",
    "Ring of Spell Power", "Band of Forced Concentration", "Ring of the Fallen God", "Band of the Inevitable",
    ("Talisman of Ephemeral Power", 40), ("Zandalarian Hero Charm", 40), "Neltharion's Tear",
    ("The Restrained Essence of Sapphiron", 40), "Jin'do's Hexxer",
    "Claw of Chromaggus", "Lok'amir il Romathis", "Jin'do's Bag of Whammies", "Sapphiron's Left Eye",
    "Royal Scepter of Vek'lor", "Staff of the Shadow Flame", "Staff of the Qiraji Prophets",
    ("Totem of the Storm", 28),
]
SHAMAN_HEAL = [
    # pre-raid
    "Robes of the Exalted", "Padre's Trousers", "Royal Seal of Eldre'Thalas", "Briarwood Reed", "Mindtap Talisman",
    "Hide of the Wild", "Tome of the Lost", ("Totem of Sustaining", 15),
    # raids
    "Earthfury Helmet", "Earthfury Epaulets", "Earthfury Vestments", "Earthfury Bracers", "Earthfury Gauntlets",
    "Earthfury Belt", "Earthfury Legguards", "Earthfury Boots", "Helmet of Ten Storms", "Epaulets of Ten Storms",
    "Breastplate of Ten Storms", "Bracers of Ten Storms", "Gauntlets of Ten Storms", "Belt of Ten Storms",
    "Legplates of Ten Storms", "Greaves of Ten Storms", "Earthshatter Headpiece", "Earthshatter Spaulders",
    "Earthshatter Tunic", "Earthshatter Wristguards", "Earthshatter Handguards", "Earthshatter Girdle",
    "Earthshatter Legguards", "Earthshatter Boots", "Ring of the Earthshatterer", "Jin'do's Evil Eye",
    "Necklace of Purity", "Necklace of Necropsy", "Cloak of Clarity", "Robes of the Guardian Saint",
    "Leggings of Immersion", "Cauterizing Band", "Pure Elementium Band", ("Rejuvenating Gem", 30),
    "Shard of the Scale", "Eye of the Dead", "Hammer of the Twisting Nether", "Aurastone Hammer",
    "Lok'amir il Romathis", "Zulian Scepter of Rites", "Scepter of the False Prophet", "Malistar's Defender",
    "Shield of Condemnation", ("Totem of Life", 22), ("Totem of Flowing Water", 10),
]
SHAMAN_ENH_ALL = [
    # pre-raid
    "Mask of the Unforgiven", "Mark of Fordring", "Truestrike Shoulders", "Cape of the Black Baron",
    "Savage Gladiator Chain", "Devilsaur Gauntlets", "Devilsaur Leggings", "Bloodmail Boots", "Blackstone Ring",
    "Tarnished Elven Ring", ("Hand of Justice", 40), ("Blackhand's Breadth", 40), "Arcanite Reaper", "Spinal Reaper",
    ("Totem of Rage", 10),
    # raids
    "Onyxia Tooth Pendant", "Stormrage's Talisman of Seething", "Cloak of Draconic Might", "Cloak of the Fallen God",
    "Ghoul Skin Tunic", "Gloves of Enforcement", "Leggings of Apocalypse", "Boots of the Shadow Flame",
    "Master Dragonslayer's Ring", "Circle of Applied Force", "Band of Unnatural Forces", "Drake Fang Talisman",
    ("Kiss of the Spider", 45), ("Slayer's Crest", 40), ("Badge of the Swarmguard", 45),
    "Drake Talon Cleaver", "Dark Edge of Insanity", "Might of Menethil",
    # one-handers, for Dual Wield
    "Deathbringer", "Crul'shorukh, Edge of Chaos", "Doom's Edge", "Claw of the Black Drake", "Silithid Claw",
    "Hatchet of Sundered Bone", "Misplaced Servo Arm",
]
# Hunter: Icy Veins' Classic list, phase by phase (pre-raid to Naxxramas); one gear base for the three specs.
HUNTER_ALL = [
    # pre-raid
    "Mask of the Unforgiven", "Mark of Fordring", "Truestrike Shoulders", "Cape of the Black Baron",
    "Savage Gladiator Chain", "Wristguards of True Flight", "Devilsaur Gauntlets", "Marksman's Girdle",
    "Devilsaur Leggings", "Bloodmail Boots", "Blackstone Ring", "Tarnished Elven Ring",
    ("Blackhand's Breadth", 40), ("Royal Seal of Eldre'Thalas", 30), ("Devilsaur Eye", 40),
    "Carapace Spine Crossbow",
    # raids
    "Giantstalker's Helmet", "Dragonstalker's Helm", "Cryptstalker Headpiece", "Prestor's Talisman of Connivery",
    "Onyxia Tooth Pendant", "Stormrage's Talisman of Seething", "Giantstalker's Epaulets", "Dragonstalker's Spaulders",
    "Striker's Pauldrons", "Cryptstalker Spaulders", "Cloak of Draconic Might", "Cloak of the Fallen God",
    "Shroud of Dominion", "Giantstalker's Breastplate", "Dragonstalker's Breastplate", "Striker's Hauberk",
    "Cryptstalker Tunic", "Malfurion's Blessed Bulwark", "Dragonstalker's Bracers", "Cryptstalker Wristguards",
    "Giantstalker's Gloves", "Dragonstalker's Gauntlets", "Gloves of Enforcement", "Cryptstalker Handguards",
    "Dragonstalker's Belt", "Belt of Preserved Heads", "Cryptstalker Girdle", "Dragonstalker's Legguards",
    "Striker's Leggings", "Cryptstalker Legguards", "Leggings of Apocalypse", "Dragonstalker's Greaves",
    "Boots of the Shadow Flame", "Striker's Footguards", "Cryptstalker Boots", "Master Dragonslayer's Ring",
    "Circle of Applied Force", "Band of Accuria", "Band of Reanimation", "Drake Fang Talisman", ("Jom Gabbar", 40),
    ("Badge of the Swarmguard", 45), ("Kiss of the Spider", 45), ("Slayer's Crest", 40),
    "Barbarous Blade", "Ashkandi, Greatsword of the Brotherhood", "Lok'delar, Stave of the Ancient Keepers",
    "Neretzek, The Blood Drinker",
    "Rhok'delar, Longbow of the Ancient Keepers", "Ashjre'thul, Crossbow of Smiting", "Striker's Mark",
    "Huhuran's Stinger", "Nerubian Slavemaker",
]
# Paladin: Icy Veins' Classic lists, phase by phase (pre-raid to Naxxramas). Librams are worth their effect:
# Divinity +28 and Light +43 spell power to Flash of Light, Truth +110 Devotion Aura armor, Hope -20 seal mana.
PALADIN_HEAL = [
    # pre-raid
    "Insightful Hood", "Soulstealer Mantle", "Robes of the Exalted", "Padre's Trousers", "Faith Healer's Boots",
    "Crown of the Ogre King", "Bracers of Prosperity", "Fordring's Seal", "Band of Rumination", "Royal Seal of Alexis",
    ("Second Wind", 20), "Briarwood Reed", ("Draconic Infused Emblem", 20), "Mindtap Talisman", "Rejuvenating Gem",
    "Hide of the Wild", "Observer's Shield", "Tome of the Lost", "The Hammer of Grace", "Thaurissan's Royal Scepter",
    ("Libram of Divinity", 12),
    # raids
    "Lawbringer Helm", "Lawbringer Spaulders", "Lawbringer Chestguard", "Lawbringer Bracers", "Lawbringer Gauntlets",
    "Lawbringer Belt", "Lawbringer Legplates", "Lawbringer Boots", "Judgement Crown", "Judgement Spaulders",
    "Judgement Breastplate", "Judgement Bindings", "Judgement Gauntlets", "Judgement Belt", "Judgement Legplates",
    "Judgement Sabatons", "Redemption Headpiece", "Redemption Spaulders", "Redemption Tunic", "Redemption Wristguards",
    "Redemption Handguards", "Redemption Girdle", "Redemption Legguards", "Redemption Boots", "Ring of Redemption",
    "Jin'do's Evil Eye", "Soul Corrupter's Necklace", "Necklace of Purity", "Necklace of Necropsy", "Cloak of Clarity",
    "Robes of the Guardian Saint", "Leggings of Immersion", "Boots of Epiphany", "Cauterizing Band",
    "Pure Elementium Band", "Signet Ring of the Bronze Dragonflight", "Neltharion's Tear",
    "Aurastone Hammer", "Lok'amir il Romathis", "Zulian Scepter of Rites", "Scepter of the False Prophet",
    "Hammer of the Twisting Nether", "Fire Runed Grimoire", "Jin'do's Bag of Whammies", "Sartura's Might",
    "Royal Scepter of Vek'lor", "Shield of Condemnation", ("Libram of Light", 20),
]
PALADIN_TANK = [
    # pre-raid
    "Gyth's Skull", "Medallion of Grand Marshal Morris", "Stockade Pauldrons", "Stoneskin Gargoyle Cape",
    "Redoubt Cloak", "Deathbone Chestplate", "Runed Golem Shackles", "Fel Hardened Bracers", "Deathbone Gauntlets",
    "Deathbone Girdle", "Deathbone Legguards", "Deathbone Sabatons", "Naglering", ("Force of Will", 35),
    "Demon's Blood", "Arbiter's Blade", "Mind Carver", "Draconian Deflector", ("Libram of Truth", 5),
    # raids
    "Judgement Crown", "Medallion of Steadfast Might", "Master Dragonslayer's Medallion", "Mark of C'Thun",
    "Pauldrons of the Unrelenting", "Cryptfiend Silk Cloak", "Avenger's Breastplate", "Judgement Bindings",
    "Gauntlets of Steadfast Determination", "Royal Qiraji Belt", "Bloodsoaked Legplates",
    "Boots of the Unwavering Will", "Seal of the Gurubashi Berserker", "Ring of Emperor Vek'lor",
    "Signet Ring of the Bronze Dragonflight", "Onyxia Blood Talisman", ("Styleen's Impeding Scarab", 30),
    "Azuresong Mageblade", "Lok'amir il Romathis", "Sharpened Silithid Femur", "Drillborer Disk",
    "Elementium Reinforced Bulwark", "Blessed Qiraji Bulwark",
    ("Quel'Serrar", 145), ("Thunderfury, Blessed Blade of the Windseeker", 180),  # with procs: armor; threat
]
PALADIN_RET = [
    # pre-raid
    "Mask of the Unforgiven", "Mark of Fordring", "Truestrike Shoulders", "Cape of the Black Baron",
    "Savage Gladiator Chain", "Wristguards of Stability", "Devilsaur Gauntlets", "Brigam Girdle", "Devilsaur Leggings",
    "Battlechaser's Greaves", "Blackstone Ring", "Painweaver Band", ("Hand of Justice", 40), "Blackhand's Breadth",
    "Arcanite Reaper", ("Libram of Hope", 10),
    # raids
    "Lionheart Helm", "Avenger's Crown", "Onyxia Tooth Pendant", "Drake Talon Pauldrons", "Avenger's Pauldrons",
    "Cloak of Draconic Might", "Shroud of Dominion", "Avenger's Breastplate", "Plated Abomination Ribcage",
    "Hive Defiler Wristguards", "Wristguards of Vengeance", "Flameguard Gauntlets", "Gauntlets of Annihilation",
    "Onslaught Girdle", "Girdle of the Mentor", "Legguards of the Fallen Crusader", "Avenger's Legguards",
    "Chromatic Boots", "Avenger's Greaves", "Band of Accuria", "Circle of Applied Force", "Master Dragonslayer's Ring",
    "Band of Unnatural Forces", "Drake Fang Talisman", ("Kiss of the Spider", 45), ("Slayer's Crest", 40),
    ("Badge of the Swarmguard", 45), "Bonereaver's Edge", "Herald of Woe", "Dark Edge of Insanity", "Might of Menethil",
    "Corrupted Ashbringer",
]
MAGE_COMMON = [
    # pre-raid
    "Crimson Felt Hat", "Spellweaver's Turban", "Diana's Pearl Necklace", "Boreal Mantle", "Felcloth Shoulders",
    "Spritecaster Cape", "Amplifying Cloak", "Robe of the Archmage", "Robe of Winter Night", "Manacle Cuffs",
    "Sublime Wristguards", "Hands of Power", "Ban'thok Sash", "Skyshroud Leggings", "Omnicast Boots",
    "Maleki's Footwraps", "Eye of Orgrimmar", "Songstone of Ironforge", "Cyclopean Band", ("Briarwood Reed", 25),
    "Eye of the Beast", "Witchblade", "Spirit of Aquementas", "Skul's Ghastly Touch", "Bonecreeper Stylus",
    # raids
    "Mish'undare, Circlet of the Mind Flayer", "Arcanist Crown", "Netherwind Crown", "Enigma Circlet",
    "Frostfire Circlet", "Choker of Enlightenment", "Choker of the Fire Lord", "Gem of Trapped Innocents",
    "Amulet of Vek'nilash", "Arcanist Mantle", "Netherwind Mantle", "Mantle of the Blackwing Cabal",
    "Enigma Shoulderpads", "Frostfire Shoulderpads", "Cloak of Consumption", "Sapphiron Drape",
    "Cloak of the Necropolis", "Arcanist Robes", "Netherwind Robes", "Enigma Robes", "Frostfire Robe",
    "Bracers of Arcane Accuracy", "Netherwind Bindings", "Rockfury Bracers", "Frostfire Bindings",
    "Gloves of the Hypnotic Flame", "Netherwind Gloves", "Dark Storm Gauntlets", "Frostfire Gloves",
    "Mana Igniting Cord", "Netherwind Belt", "Eyestalk Waist Cord", "Frostfire Belt", "Arcanist Leggings",
    "Netherwind Pants", "Enigma Leggings", "Leggings of Polarity", "Frostfire Leggings", "Netherwind Boots",
    "Boots of Epiphany", "Enigma Boots", "Recomposed Boots", "Frostfire Sandals", "Ring of Spell Power",
    "Band of Forced Concentration", "Ring of the Fallen God", "Band of the Inevitable", "Ring of the Eternal Flame",
    "Frostfire Ring", ("Talisman of Ephemeral Power", 30), ("Mind Quickening Gem", 30), "Neltharion's Tear",
    ("Zandalarian Hero Charm", 35), "The Restrained Essence of Sapphiron", (23207, 40),  # Mark of the Champion, the caster one
    "Azuresong Mageblade", "Fire Runed Grimoire", "Staff of Dominance", "Staff of the Shadow Flame", "Wraith Blade",
    "Sapphiron's Left Eye", "Crimson Shocker", "Wand of Qiraji Nobility", "Doomfinger",
    (22589, None),  # Atiesh, Greatstaff of the Guardian: the mage one of the four sharing the name
]



def _together(*lists):
    """The lists one after the other, each name once (the first one's value)."""
    out = {}
    for e in (e for l in lists for e in l):
        out.setdefault(e[0] if isinstance(e, tuple) else e, e)
    return list(out.values())


DEATHKNIGHT_DPS = [e for e in _together(WARRIOR_DPS, PALADIN_RET) if "Libram" not in str(e)]
DEATHKNIGHT_TANK = [e for e in _together(WARRIOR_TANK, PALADIN_TANK) if "Libram" not in str(e)]

CURATED = {
    "WARRIOR_ARMS": WARRIOR_DPS,
    "WARRIOR_FURY": WARRIOR_DPS,
    "WARRIOR_FURY_TG": WARRIOR_DPS,
    "WARRIOR_PROT": WARRIOR_TANK,
    "SHAMAN_ELE": SHAMAN_ELE,
    "SHAMAN_ENH": SHAMAN_ENH_ALL,
    "SHAMAN_ENH_DW": SHAMAN_ENH_ALL,
    "SHAMAN_RESTO": SHAMAN_HEAL,
    "HUNTER_BM": HUNTER_ALL,
    "HUNTER_MM": HUNTER_ALL,
    "HUNTER_SV": HUNTER_ALL,
    "PALADIN_HOLY": PALADIN_HEAL,
    "PALADIN_PROT": PALADIN_TANK,
    "PALADIN_RET": PALADIN_RET,
    "MAGE_ARCANE": MAGE_COMMON,
    "MAGE_FIRE": MAGE_COMMON,
    "MAGE_FROST": MAGE_COMMON,
    "WARLOCK_SHADOW": WARLOCK_COMMON,
    "WARLOCK_FIRE": WARLOCK_COMMON,
    # Death knights: the plate damage lists' and the plate tanks' (another class's own pieces and shields fall away)
    "DEATHKNIGHT_BLOOD": DEATHKNIGHT_DPS,
    "DEATHKNIGHT_FROST": DEATHKNIGHT_DPS,
    "DEATHKNIGHT_UNHOLY": DEATHKNIGHT_DPS,
    "DEATHKNIGHT_TANK": DEATHKNIGHT_TANK,
    "ROGUE_SWORDS": ROGUE_COMMON + [
        "Dal'Rend's Sacred Charge", "Dal'Rend's Tribal Guardian", "Brutality Blade", "Vis'kag the Bloodletter",
        "Chromatically Tempered Sword", "Maladath, Runed Blade of the Black Flight", "The Hungering Cold",
    ],
    "ROGUE_DAGGERS": ROGUE_COMMON + [
        "Felstriker", "Perdition's Blade", "Core Hound Tooth", "Distracting Dagger", "Death's Sting",
        "Aged Core Leather Gloves",
    ],
    "PRIEST_HEAL": [
        # head
        "Devout Crown", "Circlet of Prophecy", "Halo of Transcendence", "Tiara of the Oracle", "Circlet of Faith",
        # neck
        "Animated Chain Necklace", "Choker of Enlightenment", "Necklace of Necropsy",
        # shoulders
        "Burial Shawl", "Devout Mantle", "Mantle of Prophecy", "Pauldrons of Transcendence", "Shoulderpads of Faith",
        # back
        "Hide of the Wild",
        # chest
        "Truefaith Vestments", "Robes of Prophecy", "Robes of Transcendence", "Robe of Faith",
        # wrist
        "Vambraces of Prophecy", "Bindings of Transcendence", "Bindings of Faith",
        # hands
        "Gloves of Prophecy", "Handguards of Transcendence", "Gloves of Faith",
        # waist
        "Whipvine Cord", "Girdle of Prophecy", "Belt of Transcendence", "Belt of Faith",
        # legs
        "Senior Designer's Pantaloons", "Pants of Prophecy", "Leggings of Transcendence", "Leggings of Faith",
        # feet
        "Boots of the Full Moon", "Boots of Prophecy", "Boots of Transcendence", "Sandals of Faith",
        # rings
        "Fordring's Seal", "Band of Rumination", "Cauterizing Band", "Pure Elementium Band",
        # trinkets
        ("Second Wind", 20), "Mindtap Talisman", ("Draconic Infused Emblem", 20), "Rejuvenating Gem",
        ("Royal Seal of Eldre'Thalas", 15),
        # weapons
        "The Hammer of Grace", "Thaurissan's Royal Scepter", "Stormrager", "Aurastone Hammer", "Lok'amir il Romathis",
        "Hammer of the Twisting Nether",
    ],
    "PRIEST_SHADOW": [
        # pre-raid
        "Crimson Felt Hat", "Dark Advisor's Pendant", "Felcloth Shoulders", "Robe of Winter Night", "Hands of Power",
        "Felcloth Gloves", "Skyshroud Leggings", "Maleki's Footwraps", "Songstone of Ironforge", "Eye of Orgrimmar",
        ("Briarwood Reed", 25), "Eye of the Beast", "Scepter of the Unholy", "Spirit of Aquementas", "Skul's Ghastly Touch",
        # raids
        "Mish'undare, Circlet of the Mind Flayer", "Mantle of the Blackwing Cabal", "Robe of the Void", "Ring of Spell Power",
        ("Talisman of Ephemeral Power", 30), "Neltharion's Tear", "Staff of Dominance",
        (23207, 40),  # Mark of the Champion, the caster one (spell power against undead and demons)
    ],
    "DRUID_CAT": [
        # pre-raid
        ("Wolfshead Helm", 40), "Mark of Fordring", "Truestrike Shoulders", "Cape of the Black Baron", "Cadaverous Armor",
        "Blackmist Armguards", "Devilsaur Gauntlets", "Cloudrunner Girdle", "Devilsaur Leggings", "Swiftwalker Boots",
        "Blackstone Ring", "Magma Forged Band", "Blackhand's Breadth", ("Hand of Justice", 45), ("Idol of Ferocity", 20),
        ("Manual Crowd Pummeler", 60),
        # raids
        "Onyxia Tooth Pendant", "Prestor's Talisman of Connivery", "Barbed Choker", "Cloak of Firemaw",
        "Cloak of the Shrouded Mists", "Wristguards of Stability", "Gloves of Enforcement", "Quick Strike Ring",
        "Band of Accuria", "Master Dragonslayer's Ring", "Circle of Applied Force", "Drake Fang Talisman",
        ("Kiss of the Spider", 75), (23206, 60),
    ],
    "DRUID_BEAR": [
        # pre-raid
        "Mask of the Unforgiven", "Mark of Fordring", "Truestrike Shoulders", "Phantasmal Cloak", "Breastplate of Bloodthirst",
        "Blackmist Armguards", "Devilsaur Gauntlets", "Cloudrunner Girdle", "Devilsaur Leggings", "Pads of the Dread Wolf",
        "Thrall's Resolve", "Blackstone Ring", "Blackhand's Breadth", "Mark of the Chosen",
        ("Idol of Brutality", 15),
        # raids
        "Onyxia Tooth Pendant", "Wristguards of Stability", "Gloves of Enforcement", "Band of Accuria",
        "Master Dragonslayer's Ring", "Drake Fang Talisman",
    ],
    "DRUID_BALANCE": [
        # pre-raid
        "Crimson Felt Hat", "Diana's Pearl Necklace", "Burial Shawl", "Spritecaster Cape", "Robes of the Royal Crown",
        "Manacle Cuffs", "Hands of Power", "Ban'thok Sash", "Skyshroud Leggings", "Omnicast Boots", "Eye of Orgrimmar",
        "Songstone of Ironforge", "Cyclopean Band", "Eye of the Beast", ("Briarwood Reed", 25), "Witchblade",
        "Spirit of Aquementas",
        # raids
        "Ring of Spell Power", ("Talisman of Ephemeral Power", 30), "Staff of Dominance", "Neltharion's Tear",
        "Gem of Trapped Innocents", "Rime Covered Mantle", "Cloak of the Necropolis", "Band of the Inevitable",
        "The Restrained Essence of Sapphiron", "Brimstone Staff", ("Idol of the Moon", 15),
        (23207, 40),  # Mark of the Champion, the caster one
    ],
    "DRUID_RESTO": [
        # pre-raid
        "Tribal War Feathers", "Animated Chain Necklace", "Living Shoulders", "Spritecaster Cape", "Robes of the Exalted",
        "Bleak Howler Armguards", "Hands of the Exalted Herald", "Thuzadin Sash", "Senior Designer's Pantaloons",
        "Verdant Footpads", "Rosewine Circle", "Fordring's Seal", ("Second Wind", 20), ("Briarwood Reed", 20),
        "The Hammer of Grace", "Thaurissan's Royal Scepter",
        # raids
        "Hide of the Wild", "Cauterizing Band", "Pure Elementium Band", "Rejuvenating Gem", "Aurastone Hammer",
        "Hammer of the Twisting Nether", "Amulet of the Fallen God", ("Idol of Rejuvenation", 20),
    ],
}

# Not in the world DB's loot or quest tables.
CRAFTED = {
    "Devilsaur Gauntlets": "Crafted: Leatherworking (Devilsaur Leather)",
    "Devilsaur Leggings": "Crafted: Leatherworking (Devilsaur Leather)",
    "Truefaith Vestments": "Crafted: Tailoring",
    "Hide of the Wild": "Crafted: Leatherworking",
    "Robe of the Void": "Crafted: Tailoring",
    "Felcloth Shoulders": "Crafted: Tailoring",
    "Felcloth Gloves": "Crafted: Tailoring",
    "Robe of Winter Night": "Crafted: Tailoring",
    "Robe of the Archmage": "Crafted: Tailoring",
    "Wolfshead Helm": "Crafted: Leatherworking",
    "Living Shoulders": "Crafted: Leatherworking",
}

# Glyphs, best first, by spec profile. "Glyph name" or ("Glyph name", "Talent it needs"). The tab shows the best
# three of each kind you can use (your level, your stage's Inscription, your talents); one that needs a talent you
# don't have gives way to the next, with a note under it.
ROGUE_MINOR = ["Glyph of Vanish", "Glyph of Safe Fall", "Glyph of Distract", "Glyph of Blurred Speed", "Glyph of Pick Pocket"]
PRIEST_MINOR = ["Glyph of Fortitude", "Glyph of Fading", "Glyph of Levitate", "Glyph of Shadow Protection"]
WARLOCK_MINOR = ["Glyph of Drain Soul", "Glyph of Souls", "Glyph of Unending Breath", "Glyph of Enslave Demon"]
MAGE_MINOR = ["Glyph of Arcane Intellect", "Glyph of Slow Fall", "Glyph of Fire Ward", "Glyph of Frost Ward"]
WARRIOR_DPS_MINOR = ["Glyph of Bloodrage", "Glyph of Command", "Glyph of Battle"]
# Wrath's picks need Inscription past 300 (Mortal Strike, Whirlwind, Taunt, Shield Wall, Last Stand); before that
# Rending, Execution and Heroic Strike stand in, and for Protection Revenge and Sunder Armor.
WARRIOR_GLYPHS = {
    "WARRIOR_ARMS": {"major": ["Glyph of Rending", ("Glyph of Mortal Strike", "Mortal Strike"), "Glyph of Execution",
                               "Glyph of Heroic Strike"], "minor": WARRIOR_DPS_MINOR},
    "WARRIOR_FURY": {"major": ["Glyph of Whirlwind", "Glyph of Heroic Strike", "Glyph of Execution"],
                     "minor": WARRIOR_DPS_MINOR},
    "WARRIOR_PROT": {"major": ["Glyph of Taunt", "Glyph of Shield Wall", ("Glyph of Last Stand", "Last Stand"), "Glyph of Revenge",
                               "Glyph of Sunder Armor"],
                     "minor": ["Glyph of Bloodrage", "Glyph of Command", "Glyph of Thunder Clap"]},
}
WARRIOR_GLYPHS["WARRIOR_FURY_TG"] = WARRIOR_GLYPHS["WARRIOR_FURY"]
# Wrath's picks open with Wrath (Seal of Wisdom, Divine Plea, Seal of Vengeance, Beacon of Light, Hammer of the
# Righteous, Divine Storm); before that the glyphs after them stand in (Spiritual Attunement for Protection).
# Wrath's picks open with Wrath; the Classic-era glyphs after them stand in until then.
SHAMAN_ENH_GLYPHS = {"major": [("Glyph of Feral Spirit", "Feral Spirit"), ("Glyph of Stormstrike", "Stormstrike"),
                               "Glyph of Windfury Weapon", "Glyph of Flametongue Weapon", "Glyph of Lightning Shield",
                               ("Glyph of Lava Lash", "Lava Lash")],
                     "minor": ["Glyph of Ghost Wolf", "Glyph of Water Walking", "Glyph of Renewed Life"]}
SHAMAN_GLYPHS = {
    "SHAMAN_ELE": {"major": ["Glyph of Lava", "Glyph of Lightning Bolt", "Glyph of Flame Shock",
                             ("Glyph of Totem of Wrath", "Totem of Wrath"), "Glyph of Flametongue Weapon",
                             "Glyph of Lightning Shield", "Glyph of Shocking"],
                   "minor": [("Glyph of Thunder", "Thunderstorm"), "Glyph of Water Walking", "Glyph of Renewed Life",
                             "Glyph of Ghost Wolf"]},
    "SHAMAN_ENH": SHAMAN_ENH_GLYPHS,
    "SHAMAN_ENH_DW": SHAMAN_ENH_GLYPHS,
    "SHAMAN_RESTO": {"major": ["Glyph of Earthliving Weapon", ("Glyph of Earth Shield", "Earth Shield"),
                               ("Glyph of Riptide", "Riptide"), "Glyph of Chain Heal", "Glyph of Lesser Healing Wave",
                               "Glyph of Healing Wave", "Glyph of Healing Stream Totem",
                               ("Glyph of Mana Tide Totem", "Mana Tide Totem")],
                     "minor": ["Glyph of Water Walking", "Glyph of Renewed Life", "Glyph of Water Breathing",
                               "Glyph of Ghost Wolf"]},
}
HUNTER_GLYPHS = {
    "HUNTER_BM": {"major": [("Glyph of Bestial Wrath", "Bestial Wrath"), "Glyph of Steady Shot", "Glyph of Serpent Sting",
                            "Glyph of Hunter's Mark", "Glyph of Aspect of the Viper", "Glyph of Rapid Fire",
                            "Glyph of Multi-Shot", "Glyph of Arcane Shot"],
                  "minor": ["Glyph of Mend Pet", "Glyph of Revive Pet", "Glyph of Feign Death", "Glyph of Possessed Strength"]},
    "HUNTER_MM": {"major": [("Glyph of Chimera Shot", "Chimera Shot"), "Glyph of Steady Shot", "Glyph of Serpent Sting",
                            "Glyph of Aimed Shot", "Glyph of Hunter's Mark", "Glyph of Aspect of the Viper",
                            "Glyph of Rapid Fire", "Glyph of Multi-Shot"],
                  "minor": ["Glyph of Feign Death", "Glyph of Mend Pet", "Glyph of Revive Pet", "Glyph of Possessed Strength"]},
    "HUNTER_SV": {"major": [("Glyph of Explosive Shot", "Explosive Shot"), "Glyph of Serpent Sting", "Glyph of Kill Shot",
                            "Glyph of Steady Shot", "Glyph of Hunter's Mark", "Glyph of Aspect of the Viper",
                            "Glyph of Rapid Fire", "Glyph of Multi-Shot"],
                  "minor": ["Glyph of Feign Death", "Glyph of Mend Pet", "Glyph of Revive Pet", "Glyph of Possessed Strength"]},
}
PALADIN_GLYPHS = {
    "PALADIN_HOLY": {"major": ["Glyph of Holy Light", "Glyph of Seal of Wisdom", ("Glyph of Beacon of Light", "Beacon of Light"),
                               "Glyph of Divinity", "Glyph of Flash of Light", "Glyph of Seal of Light"],
                     "minor": ["Glyph of Lay on Hands", "Glyph of Blessing of Wisdom", "Glyph of Blessing of Kings",
                               "Glyph of Sense Undead"]},
    "PALADIN_PROT": {"major": ["Glyph of Seal of Vengeance", "Glyph of Divine Plea",
                               ("Glyph of Hammer of the Righteous", "Hammer of the Righteous"),
                               ("Glyph of Avenger's Shield", "Avenger's Shield"), "Glyph of Righteous Defense",
                               "Glyph of Consecration", "Glyph of Spiritual Attunement"],
                     "minor": ["Glyph of Sense Undead", "Glyph of Blessing of Kings", "Glyph of Lay on Hands"]},
    "PALADIN_RET": {"major": ["Glyph of Seal of Vengeance", "Glyph of Judgement", ("Glyph of Divine Storm", "Divine Storm"),
                              "Glyph of Exorcism", "Glyph of Consecration", "Glyph of Seal of Command"],
                    "minor": ["Glyph of Sense Undead", "Glyph of Blessing of Might", "Glyph of Lay on Hands"]},
}
# Warcraft Tavern's: Blood (tank) end-game raids' first (Rune Tap for heavy damage, Death and Decay for groups)
DEATHKNIGHT_MINOR = ["Glyph of Pestilence", "Glyph of Blood Tap", "Glyph of Raise Dead", "Glyph of Horn of Winter"]
DEATHKNIGHT_GLYPHS = {
    "DEATHKNIGHT_BLOOD": {"major": ["Glyph of Death Strike", "Glyph of Dark Death", "Glyph of Disease",
                                    ("Glyph of Dancing Rune Weapon", "Dancing Rune Weapon"),
                                    ("Glyph of Heart Strike", "Heart Strike"), "Glyph of Icy Touch"],
                          "minor": DEATHKNIGHT_MINOR},
    "DEATHKNIGHT_TANK": {"major": ["Glyph of Disease", "Glyph of Dark Command", ("Glyph of Vampiric Blood", "Vampiric Blood"),
                                   ("Glyph of Rune Tap", "Rune Tap"), "Glyph of Death and Decay", "Glyph of Anti-Magic Shell"],
                         "minor": DEATHKNIGHT_MINOR},
    "DEATHKNIGHT_FROST": {"major": ["Glyph of Obliterate", "Glyph of Disease", ("Glyph of Frost Strike", "Frost Strike"),
                                    ("Glyph of Howling Blast", "Howling Blast"), "Glyph of Icy Touch"],
                          "minor": DEATHKNIGHT_MINOR},
    "DEATHKNIGHT_UNHOLY": {"major": ["Glyph of Dark Death", "Glyph of Icy Touch", ("Glyph of the Ghoul", "Master of Ghouls"),
                                     ("Glyph of Scourge Strike", "Scourge Strike"), "Glyph of Disease"],
                           "minor": DEATHKNIGHT_MINOR},
}
GLYPHS = {
    **DEATHKNIGHT_GLYPHS,
    **WARRIOR_GLYPHS,
    **PALADIN_GLYPHS,
    **HUNTER_GLYPHS,
    **SHAMAN_GLYPHS,
    # Wrath's picks need Inscription past 300 (Arcane Blast, Molten Armor, Fireball, Frostfire, Frostbolt, Living
    # Bomb); before that Arcane Missiles, Scorch, Eternal Water, Mana Gem and Evocation stand in.
    "MAGE_ARCANE": {
        "major": ["Glyph of Arcane Blast", "Glyph of Arcane Missiles", "Glyph of Molten Armor", "Glyph of Mana Gem",
                  "Glyph of Evocation"],
        "minor": MAGE_MINOR,
    },
    # Torment the Weak casts Fireball, Frostfire Bolt's build Frostfire Bolt: only the Frostfire build takes Ice
    # Shards, so that's what tells them apart (a Frost talent, so it's never hinted to a Fire mage).
    "MAGE_FIRE": {
        "major": [("Glyph of Living Bomb", "Living Bomb"), "Glyph of Molten Armor", ("Glyph of Frostfire", "Ice Shards"),
                  "Glyph of Fireball", "Glyph of Scorch", "Glyph of Mana Gem", "Glyph of Evocation"],
        "minor": MAGE_MINOR,
    },
    "MAGE_FROST": {
        "major": [("Glyph of Eternal Water", "Summon Water Elemental"), "Glyph of Frostbolt", "Glyph of Molten Armor",
                  "Glyph of Mana Gem", "Glyph of Evocation"],
        "minor": MAGE_MINOR,
    },
    "ROGUE_SWORDS": {
        "major": ["Glyph of Slice and Dice", "Glyph of Sinister Strike",
                  "Glyph of Eviscerate", "Glyph of Expose Armor", "Glyph of Evasion"],
        "minor": ROGUE_MINOR,
    },
    "ROGUE_DAGGERS": {
        "major": [("Glyph of Mutilate", "Mutilate"), "Glyph of Slice and Dice", "Glyph of Eviscerate", "Glyph of Backstab",
                  "Glyph of Garrote", "Glyph of Evasion"],
        "minor": ROGUE_MINOR,
    },
    "PRIEST_HEAL": {
        "major": ["Glyph of Prayer of Healing", "Glyph of Power Word: Shield", "Glyph of Flash Heal", "Glyph of Renew",
                  "Glyph of Fear Ward", "Glyph of Inner Fire"],
        "minor": PRIEST_MINOR,
    },
    # Wrath's Discipline (its own list from level 71): Warcraft Tavern's Power Word: Shield, Penance, Flash Heal
    "PRIEST_DISC": {
        "major": ["Glyph of Power Word: Shield", ("Glyph of Penance", "Penance"), "Glyph of Flash Heal",
                  "Glyph of Prayer of Healing", "Glyph of Fear Ward", "Glyph of Inner Fire"],
        "minor": PRIEST_MINOR,
    },
    "PRIEST_SHADOW": {
        "major": [("Glyph of Shadow", "Shadowform"), "Glyph of Mind Flay", "Glyph of Shadow Word: Pain", "Glyph of Fade",
                  "Glyph of Inner Fire"],
        "minor": ["Glyph of Fortitude", "Glyph of Shadow Protection", "Glyph of Fading", "Glyph of Levitate"],
    },
    # Affliction: Life Tap, Haunt, Quick Decay; Demonology: Life Tap, Quick Decay, Felguard (Metamorphosis when the
    # Felguard can't fight). Each tree's talent glyph stays out of the other's list.
    "WARLOCK_SHADOW": {
        "major": ["Glyph of Life Tap", ("Glyph of Haunt", "Haunt"), "Glyph of Quick Decay",
                  ("Glyph of Felguard", "Summon Felguard"), ("Glyph of Metamorphosis", "Metamorphosis"),
                  "Glyph of Corruption", "Glyph of Shadow Bolt"],
        "minor": WARLOCK_MINOR,
    },
    # Wrath's Demonology (its own list from level 71)
    "WARLOCK_DEMO": {
        "major": ["Glyph of Life Tap", "Glyph of Quick Decay", ("Glyph of Felguard", "Summon Felguard"),
                  ("Glyph of Metamorphosis", "Metamorphosis"), "Glyph of Corruption", "Glyph of Shadow Bolt"],
        "minor": WARLOCK_MINOR,
    },
    "WARLOCK_FIRE": {
        # the last two are for before Northrend's glyphs (Inscription past 300), while you cast Shadow Bolt
        "major": [("Glyph of Conflagrate", "Conflagrate"), "Glyph of Incinerate", "Glyph of Life Tap",
                  "Glyph of Immolate", "Glyph of Shadow Bolt", "Glyph of Searing Pain"],
        "minor": WARLOCK_MINOR,
    },
    "DRUID_BALANCE": {
        "major": ["Glyph of Starfire", "Glyph of Moonfire", ("Glyph of Insect Swarm", "Insect Swarm"),
                  ("Glyph of Starfall", "Starfall"), ("Glyph of Focus", "Starfall"), "Glyph of Wrath", "Glyph of Rebirth"],
        "minor": [("Glyph of Typhoon", "Typhoon"), "Glyph of Unburdened Rebirth", "Glyph of the Wild", "Glyph of Thorns",
                  "Glyph of Dash"],
    },
    "DRUID_CAT": {
        "major": ["Glyph of Shred", "Glyph of Rip", ("Glyph of Mangle", "Mangle"), "Glyph of Rake", "Glyph of Claw",
                  "Glyph of Rebirth"],
        "minor": ["Glyph of Dash", "Glyph of Unburdened Rebirth", "Glyph of the Wild", "Glyph of Aquatic Form",
                  "Glyph of Thorns"],
    },
    "DRUID_BEAR": {
        "major": ["Glyph of Maul", ("Glyph of Mangle", "Mangle"), "Glyph of Growl", "Glyph of Frenzied Regeneration",
                  "Glyph of Rebirth"],
        "minor": ["Glyph of Challenging Roar", "Glyph of Unburdened Rebirth", "Glyph of the Wild", "Glyph of Thorns",
                  "Glyph of Dash"],
    },
    "DRUID_RESTO": {
        "major": [("Glyph of Swiftmend", "Swiftmend"), "Glyph of Regrowth", "Glyph of Rejuvenation", "Glyph of Lifebloom",
                  "Glyph of Rapid Rejuvenation", "Glyph of Innervate", "Glyph of Healing Touch", "Glyph of Rebirth"],
        "minor": ["Glyph of Unburdened Rebirth", "Glyph of the Wild", "Glyph of Thorns", "Glyph of Dash",
                  "Glyph of Aquatic Form"],
    },
}

# Bosses with something to know before you go: a short tag for the item's source line and a sentence for its
# tooltip. The Ring of Law is found from the data; these are the ones that need summoning or take turns.
BOSS_NOTES = {
    "Kirtonos the Herald": ("summoned", "Summoned on Scholomance's porch: use Blood of Innocents (Jandice Barov, Doctor Theolen "
                                        "Krastinov and the Blood Stewards of Kirtonos carry it) on the Brazier of the Herald."),
    "Death Knight Darkreaver": ("summoned", "Summoned in Scholomance by a class quest: the last one for the Alliance Paladin's "
                                            "Charger, or a Horde Shaman's The Darkreaver Menace. The group needs one of them on it."),
    "Lord Hel'nurath": ("summoned", "Summoned in Dire Maul (West) by the ritual of the warlock's Dreadsteed quest, "
                                    "so the group needs a warlock on that quest."),
    "Lord Valthalak": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                                   "Mountain (the dungeon set upgrade quests)."),
    "Mor Grayhoof": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                                 "Mountain (the dungeon set upgrade quests)."),
    "Isalien": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                            "Mountain (the dungeon set upgrade quests)."),
    "Kormok": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                           "Mountain (the dungeon set upgrade quests)."),
    "Sothos": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                           "Mountain (the dungeon set upgrade quests)."),
    "Jarien": ("summoned", "Summoned with a Brazier of Beckoning, from Bodley's quest chain in Blackrock "
                           "Mountain (the dungeon set upgrade quests)."),
    "Postmaster Malown": ("summoned", "Appears once you've opened Stratholme's three postboxes with the Key to the "
                                      "City."),
    "Gri'lek": ("one of four", "One of the four bosses that take turns at Zul'Gurub's Edge of Madness: which one "
                               "is there changes from time to time."),
    "Renataki": ("one of four", "One of the four bosses that take turns at Zul'Gurub's Edge of Madness: which "
                                "one is there changes from time to time."),
    "Wushoolay": ("one of four", "One of the four bosses that take turns at Zul'Gurub's Edge of Madness: which "
                                 "one is there changes from time to time."),
    "Hazza'rah": ("one of four", "One of the four bosses that take turns at Zul'Gurub's Edge of Madness: which "
                                 "one is there changes from time to time."),
    "Urok Doomhowl": ("summoned", "Summoned through the quest Urok Doomhowl in Lower Blackrock Spire, which starts "
                                  "from Warosh's Scroll."),
    "Avatar of Hakkar": ("summoned", "Summoned with the Egg of Hakkar, from the quest chain The God Hakkar, in the "
                                     "Sunken Temple."),
    "Gahz'rilla": ("summoned", "Summoned by striking the gong in Zul'Farrak with the Mallet of Zul'Farrak, made "
                              "through a quest chain."),
    "Gahz'ranka": ("summoned", "Summoned by fishing in Zul'Gurub's Muddy Churning Waters with a Mudskunk Lure."),
}

# Summoned bosses that simply turn up as you play through the instance: no note needed.
EVENT_BOSSES = {
    # dungeons: they appear as part of the run
    "Balnazzar", "Ramstein the Gorger", "Gizrul the Slavener", "Solakar Flamewreath", "Gyth", "Nekrum Gutchewer",
    "Shadowpriest Sezz'ziz",
    # raids: the encounter brings them (Bug Trio, Ragnaros, Nefarian, Ouro, Arlokk, Naxxramas)
    "Lord Kri", "Vem", "Princess Yauj", "Ragnaros", "Nefarian", "Ouro", "High Priestess Arlokk",
    "Anub'Rekhan", "Grand Widow Faerlina", "Maexxna", "Noth the Plaguebringer", "Heigan the Unclean", "Loatheb",
    "Instructor Razuvious", "Gothik the Harvester", "Patchwerk", "Grobbulus", "Gluth", "Thaddius", "Sapphiron",
    "Kel'Thuzad", "Bile Retcher", "Carrion Spinner", "Crypt Reaver", "Dread Creeper", "Living Monstrosity",
    "Mad Scientist", "Naxxramas Acolyte", "Naxxramas Cultist", "Patchwork Golem", "Stitched Spewer",
    "Surgical Assistant", "Tomb Horror", "Venom Stalker",
}

# A line under a hand-picked item's tooltip, for the ones worth a word: optional extras and odd ways to get them.
CURATED_NOTES = {
    "Rockfury Bracers": "The end of a long Cenarion Circle quest chain in Silithus, opened by Ahn'Qiraj: you need "
                        "Revered with the Cenarion Circle for it.",
    "Breastplate of Bloodthirst": "Skinning The Beast needs 310: 300 plus Finkle's Skinner (+10), a dagger The Beast "
                                  "itself drops. The hide comes about 1 skin in 50.",
    "Robe of the Archmage": "Tailoring 300 sews it, from a pattern that Firebrand Pyromancers drop in Lower Blackrock "
                            "Spire. It binds when made, so you have to be the tailor.",
    "Manual Crowd Pummeler": "Optional: 3 uses of its haste, then it's just a weapon. Only for squeezing out every bit "
                             "of damage; you'd need several.",
}

# Recommended consumables, by spec profile: "Item name" or ("Item name", "a note for its tooltip").
# Only what a player should actually use: no item that a better one on the same list makes pointless (two
# battle elixirs that don't stack, say). Flasks and elixirs are shown first, grouped; list them best first, as
# a later one that doesn't stack with an earlier one is its cheaper stand-in.
ROGUE_CONSUMABLES = ["Elixir of the Mongoose", ("Winterfall Firewater", "Drops from Winterfall furbolgs in Winterspring."),
                     "Clamlette Magnifique", "Thistle Tea", "Major Healing Potion"]
WARLOCK_CONSUMABLES = [[("Brilliant Wizard Oil", "Put it on your weapon."), ("Wizard Oil", "Put it on your weapon.")], "Runn Tum Tuber Surprise", "Major Mana Potion"]
MAGE_CONSUMABLES = WARLOCK_CONSUMABLES + [("Demonic Rune", "Costs some health.")]
WARRIOR_DPS_CONSUMABLES = ["Elixir of the Mongoose", ("Winterfall Firewater", "Drops from Winterfall furbolgs in Winterspring."),
                           [("Elemental Sharpening Stone", "Put it on your weapon."),
                            ("Dense Sharpening Stone", "Put it on your weapon."), ("Dense Weightstone", "Put it on your weapon.")],
                           # +20 Strength is +40 attack power for a warrior: more than Clamlette, for 15 minutes
                           [("Smoked Desert Dumplings", "Its recipe's quests in Silithus start at level 54: until then, Clamlette Magnifique "
                                                        "(an hour of 24 attack power, from the quest Clamlette Surprise in Tanaris)."),
                            "Clamlette Magnifique"], "Mighty Rage Potion", "Major Healing Potion"]
# An entry in a list of alternatives is shown as its first that's open at your stage, so nobody at
# Molten Core is told to bring what only Zul'Gurub's Zandalar sell (Mageblood Elixir, the brilliant oils).
class Cheaper(tuple):
    """Two entries shown side by side: the best one, which takes effort, and the cheaper one to use instead, each a
    name or (name, note): the tooltips say which is which, like the elixirs'."""
    def __new__(cls, best, cheaper):
        return super().__new__(cls, (best, cheaper))


class Feast(Cheaper):
    """A spec's own food and the group feast it beats, both shown: the feast is the one to eat when someone sets it out
    (not a cheaper stand-in), and the tooltips say so."""


def consumable_options(entry):
    """[(name, note)] for an entry: a name, (name, note), a list of those (best first: the first open one shows) or
    a Cheaper pair (both show)."""
    return [(e, "") if isinstance(e, str) else tuple(e)
            for e in (entry if isinstance(entry, (list, Cheaper)) else [entry])]


HUNTER_CONSUMABLES = [
    Cheaper(("Thorium Headed Arrow", "Arrows, for a bow or crossbow. The quest trades 200 Thorium Shells for 200."),
            ("Jagged Arrow", "Arrows, for a bow or crossbow.")),
    Cheaper(("Thorium Shells", "Bullets, for a gun. Made by engineers, or bought at the auction house."),
            ("Accurate Slugs", "Bullets, for a gun.")),
    # Grilled Squid: Clamlette Magnifique's attack power is melee only
    "Elixir of the Mongoose", "Grilled Squid", "Major Mana Potion",
]
# a death knight's: a warrior's, without the rage potion
DEATHKNIGHT_DPS_CONSUMABLES = [e for e in WARRIOR_DPS_CONSUMABLES if e != "Mighty Rage Potion"]
SHAMAN_ENH_CONSUMABLES = [
    "Elixir of the Mongoose", ("Winterfall Firewater", "Drops from Winterfall furbolgs in Winterspring."),
    "Clamlette Magnifique", "Major Mana Potion", "Major Healing Potion",
]
CONSUMABLES = {
    "ROGUE_SWORDS": [("Instant Poison VI", "Put it on your main hand."), ("Deadly Poison V", "Put it on your off hand, the faster weapon.")]
    + ROGUE_CONSUMABLES,
    "ROGUE_DAGGERS": [("Instant Poison VI", "Put it on your main hand."), ("Deadly Poison V", "Put it on your off hand, the faster dagger.")]
    + ROGUE_CONSUMABLES,
    "PRIEST_HEAL": ["Flask of Distilled Wisdom", [("Brilliant Mana Oil", "Put it on your weapon."), ("Lesser Mana Oil", "Put it on your weapon.")], ["Mageblood Elixir", "Elixir of Greater Intellect"],
                    "Nightfin Soup", "Major Mana Potion", ("Demonic Rune", "Costs some health.")],
    "PRIEST_SHADOW": ["Flask of Supreme Power", "Elixir of Shadow Power",
                      [("Brilliant Wizard Oil", "Put it on your weapon."), ("Wizard Oil", "Put it on your weapon.")], "Runn Tum Tuber Surprise", "Major Mana Potion",
                      ("Demonic Rune", "Costs some health.")],
    # no Demonic Rune: Life Tap gives warlocks mana for health already
    "WARLOCK_SHADOW": ["Flask of Supreme Power", "Elixir of Shadow Power"] + WARLOCK_CONSUMABLES,
    "WARLOCK_FIRE": ["Flask of Supreme Power", "Elixir of Greater Firepower"] + WARLOCK_CONSUMABLES,
    # Frost too takes Greater Arcane Elixir: Elixir of Frost Power gives less than half its spell power
    "MAGE_ARCANE": ["Flask of Supreme Power", "Greater Arcane Elixir"] + MAGE_CONSUMABLES,
    "MAGE_FIRE": ["Flask of Supreme Power", "Elixir of Greater Firepower"] + MAGE_CONSUMABLES,
    "MAGE_FROST": ["Flask of Supreme Power", "Greater Arcane Elixir"] + MAGE_CONSUMABLES,
    "DRUID_BALANCE": ["Flask of Supreme Power", "Greater Arcane Elixir", [("Brilliant Wizard Oil", "Put it on your weapon."), ("Wizard Oil", "Put it on your weapon.")],
                      "Runn Tum Tuber Surprise", "Major Mana Potion", ("Demonic Rune", "Costs some health.")],
    "DRUID_CAT": ["Elixir of the Mongoose", ("Winterfall Firewater", "Drops from Winterfall furbolgs in Winterspring."),
                  "Clamlette Magnifique", "Major Healing Potion"],
    "WARRIOR_ARMS": WARRIOR_DPS_CONSUMABLES,
    "WARRIOR_FURY": WARRIOR_DPS_CONSUMABLES,
    "WARRIOR_FURY_TG": WARRIOR_DPS_CONSUMABLES,
    "SHAMAN_ELE": ["Flask of Supreme Power", "Greater Arcane Elixir",
                   [("Brilliant Wizard Oil", "Put it on your weapon."), ("Wizard Oil", "Put it on your weapon.")],
                   "Runn Tum Tuber Surprise", "Major Mana Potion", ("Demonic Rune", "Costs some health.")],
    "DEATHKNIGHT_BLOOD": DEATHKNIGHT_DPS_CONSUMABLES,
    "DEATHKNIGHT_FROST": DEATHKNIGHT_DPS_CONSUMABLES,
    "DEATHKNIGHT_UNHOLY": DEATHKNIGHT_DPS_CONSUMABLES,
    "DEATHKNIGHT_TANK": ["Flask of the Titans", "Elixir of Superior Defense",
                         ["Dirge's Kickin' Chimaerok Chops", "Spiced Chili Crab"], "Greater Stoneshield Potion",
                         "Major Healing Potion"],
    "SHAMAN_ENH": SHAMAN_ENH_CONSUMABLES,
    "SHAMAN_ENH_DW": SHAMAN_ENH_CONSUMABLES,
    "SHAMAN_RESTO": ["Flask of Distilled Wisdom", [("Brilliant Mana Oil", "Put it on your weapon."), ("Lesser Mana Oil", "Put it on your weapon.")],
                     ["Mageblood Elixir", "Elixir of Greater Intellect"], "Nightfin Soup", "Major Mana Potion",
                     ("Demonic Rune", "Costs some health.")],
    "HUNTER_BM": HUNTER_CONSUMABLES,
    "HUNTER_MM": HUNTER_CONSUMABLES,
    "HUNTER_SV": HUNTER_CONSUMABLES,
    "PALADIN_HOLY": ["Flask of Distilled Wisdom", [("Brilliant Mana Oil", "Put it on your weapon."), ("Lesser Mana Oil", "Put it on your weapon.")], ["Mageblood Elixir", "Elixir of Greater Intellect"],
                     "Nightfin Soup", "Major Mana Potion", ("Demonic Rune", "Costs some health.")],
    "PALADIN_PROT": ["Flask of the Titans", "Elixir of Superior Defense", "Greater Arcane Elixir",
                     [("Brilliant Wizard Oil", "Put it on your weapon."), ("Wizard Oil", "Put it on your weapon.")],
                     ["Dirge's Kickin' Chimaerok Chops", "Spiced Chili Crab"], "Greater Stoneshield Potion",
                     "Major Healing Potion", "Major Mana Potion"],
    "PALADIN_RET": ["Elixir of the Mongoose", ("Winterfall Firewater", "Drops from Winterfall furbolgs in Winterspring."),
                    [("Elemental Sharpening Stone", "Put it on your weapon."),
                     ("Dense Sharpening Stone", "Put it on your weapon."), ("Dense Weightstone", "Put it on your weapon.")],
                    "Clamlette Magnifique", "Major Mana Potion", "Major Healing Potion"],
    "WARRIOR_PROT": ["Flask of the Titans", "Elixir of Superior Defense",
                     ["Dirge's Kickin' Chimaerok Chops", "Spiced Chili Crab"], "Greater Stoneshield Potion",
                     "Major Healing Potion", "Mighty Rage Potion"],
    "DRUID_BEAR": ["Flask of the Titans", "Elixir of the Mongoose", "Elixir of Superior Defense",
                   ["Dirge's Kickin' Chimaerok Chops", "Spiced Chili Crab"], "Major Healing Potion"],
    "DRUID_RESTO": ["Flask of Distilled Wisdom", ["Mageblood Elixir", "Elixir of Greater Intellect"], [("Brilliant Mana Oil", "Put it on your weapon."), ("Lesser Mana Oil", "Put it on your weapon.")],
                    "Nightfin Soup", "Major Mana Potion", ("Demonic Rune", "Costs some health.")],
}

# Enchants whose worth is a proc the stat weights can't see: name -> value in the profile's units, by profile.
ENCHANT_PROCS = {
    "Crusader": {"ROGUE_SWORDS": 35, "ROGUE_DAGGERS": 35, "DRUID_CAT": 50, "DRUID_BEAR": 25},
    "Fiery Weapon": {"ROGUE_SWORDS": 12, "ROGUE_DAGGERS": 12},
}

# A death knight's runes: spell -> (level the trainer teaches it at, what it does)
RUNES = {
    53343: (55, "2% extra weapon damage as frost, and your target takes more from your frost attacks"),
    53341: (55, "a chance of 20% more damage from your next 2 frost or shadow attacks"),
    53342: (57, "for a two-hander: deflects 4% of all spell damage and halves silences"),
    54447: (57, "for a one-hander: deflects 2% of all spell damage and halves silences"),
    53331: (60, "2% extra weapon damage as fire, 4% against undead"),
    53323: (63, "for a two-hander: 4% parry and half as long disarmed"),
    54446: (63, "for a one-hander: 2% parry and half as long disarmed"),
    53344: (70, "a chance of 15% more strength for 15 seconds, and some healing"),
    62158: (72, "for a two-hander: 25 defense and 2% stamina"),
    70164: (72, "for a one-hander: 13 defense and 1% stamina"),
}
# ... and their worth, by profile (PROFILE_OH: in the off hand): Rune of the Fallen Crusader from 70, Frost's Razorice in
# the main hand beside it; Stoneskin Gargoyle for a tank, Swordshattering and Spellshattering before it. Above any
# weapon enchant: a rune is free, and can be changed at any time.
RUNE_PROCS = {
    "Rune of the Fallen Crusader": {"DEATHKNIGHT_BLOOD": 300, "DEATHKNIGHT_UNHOLY": 300, "DEATHKNIGHT_FROST": 230,
                                    "DEATHKNIGHT_FROST_OH": 230, "DEATHKNIGHT_TANK": 40},
    "Rune of Razorice": {"DEATHKNIGHT_BLOOD": 130, "DEATHKNIGHT_UNHOLY": 110, "DEATHKNIGHT_FROST": 260,
                         "DEATHKNIGHT_FROST_OH": 110, "DEATHKNIGHT_TANK": 60},
    "Rune of Cinderglacier": {"DEATHKNIGHT_BLOOD": 80, "DEATHKNIGHT_UNHOLY": 130, "DEATHKNIGHT_FROST": 110,
                              "DEATHKNIGHT_FROST_OH": 130, "DEATHKNIGHT_TANK": 20},
    "Rune of Lichbane": {"DEATHKNIGHT_BLOOD": 110, "DEATHKNIGHT_UNHOLY": 100, "DEATHKNIGHT_FROST": 100,
                         "DEATHKNIGHT_FROST_OH": 90, "DEATHKNIGHT_TANK": 40},
    "Rune of Spellshattering": {"DEATHKNIGHT_TANK": 75}, "Rune of Spellbreaking": {"DEATHKNIGHT_TANK": 62},
    "Rune of Swordshattering": {"DEATHKNIGHT_TANK": 95}, "Rune of Swordbreaking": {"DEATHKNIGHT_TANK": 70},
    "Rune of the Stoneskin Gargoyle": {"DEATHKNIGHT_TANK": 160}, "Rune of the Nerubian Carapace": {"DEATHKNIGHT_TANK": 100},
}

# Consumables only a profession can use, by profession: shown as the profession's icon at the end of the
# consumables row, with these in its tooltip, only when you have the profession. ("Item name", "what it's for")
PROFESSION_CONSUMABLES = {
    "Engineering": [("Goblin Sapper Charge", "A big burst of fire damage around you; it hurts you too."),
                    ("Dense Dynamite", "Thrown fire damage in an area."),
                    ("Thorium Grenade", "Thrown damage in an area that stuns for 3 seconds.")],
}
