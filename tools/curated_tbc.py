"""Hand-picked The Burning Crusade lists, by spec profile, in curated.py's formats: best-in-slot items and key upgrades,
consumables, gems, notes. A class shows its TBC list once it has one here (gen.py tbc writes G.tbcReady)."""
from curated import Cheaper, consumable_options  # noqa: F401 (shared formats)


ROGUE_COMMON_TBC = [
    # head
    "Helm of the Claw", "Wastewalker Helm", "Mask of the Deceiver", "Netherblade Facemask", "Deathmantle Helm", "Slayer's Helm",
    "Cursed Vision of Sargeras",
    "Duplicitous Guise",
    # neck
    "Choker of Vile Intent", "Telonicus's Pendant of Mayhem", "Pendant of the Perilous", "Choker of Endless Nightmares", "Clutch of Demise", "Hard Khorium Choker",
    # shoulders
    "Wastewalker Shoulderpads", "Netherblade Shoulderpads", "Deathmantle Shoulderpads", "Shoulderpads of the Stranger",
    ("Slayer's Shoulderpads", 195),  # with Sunwell's Slayer's bracers, belt and boots: the four-piece bonus
    # back
    "Vengeance Wrap", "Auchenai Death Shroud", "Drape of the Dark Reavers", "Thalassian Wildercloak", "Cloak of Fiends",
    "Shadowmoon Destroyer's Drape", "Cloak of Unforgivable Sin",
    # chest
    "Primalstrike Vest", "Wastewalker Tunic", "Terrorweave Tunic", "Netherblade Chestpiece", "Deathmantle Chestguard",
    "Bloodsea Brigand's Vest", "Slayer's Chestguard", "Harness of Carnal Instinct", "Bladed Chaos Tunic",
    # wrist
    "Nightfall Wristguards", "Primalstrike Bracers", "Bracers of Maliciousness", "Swiftstrike Bracers", "Vambraces of Ending", "Insidious Bands",
    "Slayer's Bracers",
    # hands
    "Wastewalker Gloves", "Netherblade Gloves", "Deathmantle Handguards", "Slayer's Handguards", "Shadowed Gauntlets of Paroxysm",
    "Gloves of Immortal Dusk",
    # waist
    "Primalstrike Belt", "Girdle of the Deathdealer", "Girdle of Treachery", "Belt of One-Hundred Deaths", "Belt of Deep Shadow",
    "Slayer's Belt",
    # legs
    "Midnight Legguards", "Skulker's Greaves", "Netherblade Breeches", "Deathmantle Legguards", "Slayer's Legguards", "Leggings of the Immortal Night",
    # feet
    "Edgewalker Longboots", "Fel Leather Boots", "Boots of Utter Darkness", "Nyn'jah's Tabi Boots", "Shadowmaster's Boots",
    "Slayer's Boots",
    # rings
    "Ring of the Shadow Deeps", "Shapeshifter's Signet", "Shaffar's Band of Brutality", "Ring of Reciprocity",
    "Garona's Signet Ring", "Ring of a Thousand Marks", "Violet Signet of the Master Assassin",
    "Band of the Ranger-General", "Ring of Lethality", "Ring of Deceitful Intent", "Band of the Eternal Champion", "Hard Khorium Band",
    "Signet of Primal Wrath", ("Stormrage Signet Ring", 175), "Angelista's Revenge", ("Band of Ruinous Delight", 170),
    # trinkets (proc and use effects the stats don't show: values)
    ("Bloodlust Brooch", 80), ("Hourglass of the Unraveller", 75), ("Abacus of Violent Odds", 70),
    ("Icon of Unyielding Courage", 65), ("Dragonspine Trophy", 130), ("Warp-Spring Coil", 120), ("Tsunami Talisman", 100),
    ("Berserker's Call", 110), ("Madness of the Betrayer", 108), ("Shard of Contempt", 105), ("Blackened Naaru Sliver", 135),
    ("Darkmoon Card: Madness", 64),  # not in the guides' lists: under their trinkets (a Darkmoon deck: Hard)
    # ranged
    "Sunfury Bow of the Phoenix", "Serpent Spine Longbow", "Bristleblitz Striker", "Arcanite Steam-Pistol", "Twisted Blades of Zarak",
    "Ancient Amani Longbow",
    ("Golden Bow of Quel'Thalas", 150),  # over Thori'dal: the hunters' legendary
]
ROGUE_SWORDS_TBC = ["Vindicator's Brand", "Gladiator's Slicer", "Gladiator's Quickblade", "Dragonmaw", "Latro's Shifting Sword",
          "Talon of Azshara", "Merciless Gladiator's Slicer", "Merciless Gladiator's Quickblade", "Muramasa",
          "Warglaive of Azzinoth", "Hand of the Deceiver", "The Bladefist", "Blinkstrike", "Fang of the Leviathan"]
ROGUE_DAGGERS_TBC = ["The Night Blade", "Feltooth Eviscerator", "Vileblade of the Betrayer", "Gladiator's Shanker", "Gladiator's Shiv",
           "Malchazeen", "Merciless Gladiator's Shanker", "Merciless Gladiator's Shiv", "Messenger of Fate", "Shard of Azzinoth",
           "Fang of Vashj", "Crux of the Apocalypse", "Fang of Kalecgos", "Shiv of Exsanguination", "Blade of Savagery"]

PRIEST_SHADOW_TBC = [
    # (values: the Absolution pieces the guides wear for the four-piece bonus, Black Temple's and then Sunwell's,
    # and the picks they rank above pieces with more hit, which the stats overrate once the list is past the cap)
    # head
    "Spellstrike Hood", "Evoker's Helmet of Second Sight", "Hood of Oblivion", "Mana-Etched Crown", "Soul-Collar of the Incarnate",
    "Collar of Cho'gall", "Hood of the Avatar", "Cowl of the Grand Engineer", "Hood of Hexing", "Cowl of the Illidari High Lord",
    ("Hood of Absolution", 158), "Helm of Arcane Purity", ("Dark Conjuror's Collar", 170),
    # shoulders
    "Spaulders of Oblivion", "Frozen Shadoweave Shoulders", "Soul-Mantle of the Incarnate", "Illidari Shoulderpads",
    "Wings of the Avatar", "Mantle of Ill Intent", "Blood-cursed Shoulderpads", "Hatefury Mantle", "Mantle of Nimble Thought",
    ("Shoulderpads of Absolution", 132), "Shoulderpads of Knowledge's Pursuit", "Amice of the Convoker",
    # chest
    "Auchenai Anchorite's Robe", "Robe of Oblivion", "Robe of the Crimson Order", "Frozen Shadoweave Robe", "Shroud of the Incarnate",
    "Robe of Hateful Echoes", "Shroud of the Avatar", "Vestments of the Sea-Witch", "Robe of Departed Spirits",
    "Robe of the Shadow Council", "Robes of Rhonin", ("Shroud of Absolution", 156), "Sunfire Robe", "Robes of Ghostly Hatred",
    ("Fel Conquerer Raiments", 182),
    # wrist
    "Bracers of Havok", "Mindstorm Wristbands", "Focused Mana Bindings", "Cuffs of Devastation", "Bracers of Nimble Thought",
    "Bracers of Absolution",
    # hands
    "Tempest's Touch", "Anger-Spark Gloves", "Soul-Eater's Handwraps", "Handwraps of Flowing Thought", "Handguards of the Avatar",
    "Studious Wraps", "Handguards of Absolution", "Sunfire Handwraps", "Gloves of Tyri's Power", "Handguards of Defiled Worlds",
    # waist
    "Glyph-Lined Sash", "Girdle of Ruination", "Belt of Divine Inspiration", "Cord of Screaming Terrors", "Belt of Blasting",
    "Anetheron's Noose", ("Waistwrap of Infinity", 124), ("Cord of Absolution", 128),
    # legs
    "Breeches of the Occultist", "Kirin Tor Master's Trousers", "Spellstrike Pants", "Trial-Fire Trousers",
    "Leggings of the Seventh Circle", "Leggings of the Avatar", "Trousers of the Astromancer", "Pantaloons of Arcane Annihilation",
    "Leggings of Absolution", "Leggings of Devastation", "Leggings of Channeled Elements", "Pantaloons of Growing Strife",
    "Leggings of Calamity",
    # feet
    "Sigil-Laced Boots", "Shattrath Jumpers", "Frozen Shadoweave Boots", "Ruby Slippers", "Boots of Foretelling",
    "Velvet Boots of the Guardian", "Boots of the Shifting Nightmare", "Footpads of Madness", "Slippers of the Seacaller",
    "Treads of Absolution",
    # neck
    "Natasha's Ember Necklace", "Brooch of Heightened Potential", "Pendant of Dominance", "Eye of the Night", "Ritssyn's Lost Pendant",
    "The Sun King's Talisman", "Translucent Spellthread Necklace", "Loop of Cursed Bones", "Pendant of Sunfire",
    "Amulet of Unfettered Magics",
    # back
    "Cloak of the Black Void", "Shadow-Cloak of Dalaran", "Ruby Drape of the Mysticant", "Royal Cloak of the Sunstriders",
    "Cloak of the Illidari Council", "Shadowcaster's Drape", "Shroud of the Highborne", "Nethervoid Cloak", "Tattered Cape of Antonidas",
    # rings
    "Evoker's Mark of the Redemption", "Seer's Signet", "Cobalt Band of Tyrigosa", "Band of Dominion", "Ring of Recurrence",
    "Band of Crimson Fury", "Violet Signet of the Archmage", "Band of Al'ar", "Ring of Endless Coils", "Band of the Eternal Sage",
    "Mana Attuned Band", "Ring of Captured Storms", "Blessed Band of Karabor", ("Ring of Ancient Knowledge", 95), "Loop of Forged Power",
    ("Ring of Omnipotence", 100),
    # trinkets (use and proc effects the stats don't show: values)
    ("Icon of the Silver Crescent", 72), ("Quagmirran's Eye", 66), "Eye of Magtheridon", ("Timbal's Focusing Crystal", 75),
    ("The Skull of Gul'dan", 104), ("Hex Shrunken Head", 106), ("Shifting Naaru Sliver", 112),
    ("Darkmoon Card: Crusade", 103),  # the guides' pick from pre-raid to Sunwell (a Darkmoon deck: Hard)
    # main hand
    "Starlight Dagger", "Sky Breaker", "Gavel of Unearthed Secrets", "Eternium Runed Blade", "Nathrezim Mindblade",
    "Talon of the Tempest", "Wub's Cursed Hexblade", "Amani Punisher", "Amani Divining Staff", "Hammer of Judgement",
    "The Maelstrom's Fury", ("Zhar'doom, Greatstaff of the Devourer", 380), "Scryer's Blade of Focus", "Grand Magister's Staff of Torrents",
    "Reign of Misery", ("Sunflare", 345),  # with Heart of the Pit, over the staves
    # off hand
    "The Saga of Terokk", "Orb of the Soul-Eater", "Fetish of the Primal Gods", "Blind-Seers Icon", "Chronicle of Dark Secrets",
    ("Heart of the Pit", 90),
    # wand
    "Wand of the Seer", "The Black Stalk", "Wand of the Forgotten Star", "Carved Witch Doctor's Stick", "Wand of Prismatic Focus",
    "Wand of the Demonsoul",
]
PRIEST_HEAL_TBC = [
    # head
    "Hallowed Crown", "Watcher's Cowl", "Whitemend Hood", "Cowl of Naaru Blessings", "Light-Collar of the Incarnate", "Crown of the Sun",
    "Cowl of the Avatar", "Cowl of Benevolence", "Cowl of Absolution", "Cowl of Light's Purity",
    # shoulders
    "Hallowed Pauldrons", "Pauldrons of Sufferance", "Vestia's Pauldrons of Inner Grace", "Primal Mooncloth Shoulders",
    "Light-Mantle of the Incarnate", "Pauldrons of the Solace-Giver", "Mantle of the Avatar", "Amice of Brilliant Light",
    "Swiftheal Mantle", "Mantle of Absolution", "Amice of the Convoker", "Shawl of Wonderment",
    # chest
    "Hallowed Garments", "Raiments of Divine Authority", "Shroud of Spiritual Purity", "Primal Mooncloth Robe", "Masquerade Gown",
    "Robes of the Incarnate", "Vestments of the Avatar", "Robes of Heavenly Purpose", "Vestments of Absolution",
    "Robe of Eternal Light", "Robes of Faltered Light",
    # wrist
    "Shattrath Wraps", "Light Scribe Bands", "Bindings of the Timewalker", "Bands of the Benevolent", "Bands of Indwelling",
    "Wraps of Purification", "Wristguards of Tranquil Thought", "Wristbands of Divine Influence", "Swiftheal Wraps",
    "Bracers of Martyrdom", "Cuffs of Absolution",
    # hands
    "Gloves of Penitence", "Prismatic Mittens of Mending", "Hallowed Handwraps", "Bloody Surgeon's Mitts", "Handwraps of the Incarnate",
    "Gloves of Saintly Blessings", "Gloves of the Avatar", "Light-Blessed Bonds", "Gloves of Unfailing Faith", "Gloves of Absolution",
    "Hands of Eternal Light", "Handguards of the Dawn",
    # waist
    "Cord of Belief", "Cord of Sanctification", "Primal Mooncloth Belt", "Cincture of Will", "Belt of the Long Road",
    "Angelista's Sash", "Belt of Divine Guidance", "Belt of Absolution",
    # legs
    "Lifegiver Britches", "Kamaei's Cerulean Skirt", "Whitemend Pants", "Pontiff's Pantaloons of Prophecy", "Pontifex Kilt",
    "Pantaloons of Repentance", "Gilded Trousers of Benediction", "Breeches of the Avatar", "Achromic Trousers of the Naaru",
    "Breeches of Absolution", "Leggings of Eternity", "Adorned Supernal Legwraps", "Pantaloons of Calming Strife",
    # feet
    "Curate's Boots", "Jeweled Boots of Sanctification", "Slippers of Serenity", "Boots of the Pious", "Boots of the Incorrupt",
    "Boots of the Long Road", "Soul-Strider Boots", "Two-toed Sandals", "Archbishop's Slippers", "Boots of the Divine Light",
    "Slippers of Dutiful Mending", "Boots of Absolution",
    # neck
    "Natasha's Guardian Cord", "Necklace of Eternal Hope", "Necklace of Resplendent Hope", "Karja's Medallion",
    "Shining Chain of the Afterworld", "Emberspur Talisman", "Teeth of Gruul", "Archaic Charm of Presence", "Lord Sanguinar's Claim",
    "Nadina's Pendant of Purity", "Brooch of Nature's Mercy", "Amulet of Flowing Life",
    # back
    "Avian Cloak of Feathers", "Bishop's Cloak", "White Remedy Cape", "Lifegiving Cloak", "Light-Touched Stole of Altruism",
    "Red Riding Hood's Cloak", "Stainless Cloak of the Pure Hearted", "Sunshower Light Cloak", "Cloak of Ancient Rituals",
    "Shroud of Forgiveness", "Shroud of the Final Stand", "Shroud of the Highborne", "Shroud of Redeemed Souls",
    # rings
    "Celestial Jewel Ring", "Spiritualist's Mark of the Sha'tar", "Band of Halos", "Ring of Convalescence", "Ancestral Band",
    "Ring of Fabled Hope", "Naaru Lightwarden's Band", "Ring of Flowing Light", "Jade Ring of the Everliving",
    "Violet Signet of the Grand Restorer", "Phoenix-Ring of Rebirth", "Coral Band of the Revived", "Signet of the Quiet Forest",
    "Ring of Calming Waves", "Blessed Band of Karabor", "Band of Lucent Beams", "Ring of Harmonic Beauty", "Ring of Flowing Life",
    # trinkets (use and proc effects the stats don't show: values)
    "Scarab of the Infinite Cycle", ("Bangle of Endless Blessings", 45), "Lower City Prayerbook", "Auslese's Light Channeler",
    "Oshu'gun Relic", ("Essence of the Martyr", 90), ("Ribbon of Sacrifice", 60), ("Eye of Gruul", 66),
    ("Earring of Soulful Meditation", 58), ("Memento of Tyrande", 85), ("Redeemer's Alchemist Stone", 72),
    # main hand
    "Hammer of the Penitent", "Gavel of Pure Light", "Shockwave Truncheon", "Hand of Eternity", "Shard of the Virtuous",
    "Gladiator's Salvation", "Light's Justice", "Exodar Life-Staff", "Crystalheart Pulse-Staff", "Ethereum Life-Staff",
    "Merciless Gladiator's Salvation", "Lightfathom Scepter", "Dark Blessing", "Hammer of Atonement", "Apostle of Argus",
    "Staff of Immaculate Recovery", "Vengeful Gladiator's Salvation", "Crystal Spire of Karabor", "Brutal Gladiator's Salvation",
    "Archon's Gavel", "Hammer of Sanctification",
    # off hand
    "Lordaeron Medical Guide", "Faol's Signet of Cleansing", "Tears of Heaven", ("Windcaller's Orb", 54), "Aran's Soothing Sapphire",
    "Talisman of the Sun King", "Voodoo Shaker", "Touch of Inspiration", "Scepter of Purification", "Book of Highborne Hymns",
    # wand
    "Calming Spore Reed", "Rejuvenating Scepter", "Soul-Wand of the Aldor", "Blue Diamond Witchwand", "Luminescent Rod of the Naaru",
    "Carved Witch Doctor's Stick", "Naaru-Blessed Life Rod", "Wand of Cleansing Light",
]

def _name(e):
    return e if isinstance(e, str) else e[0]


# Mage: Shadow's caster cloth, jewellery and weapons (the same guides' picks), without the Priest's tier sets, maces and the
# values that only Fire's guides share with Shadow's (set apart below), plus the Mage's own pieces.
_PRIEST_ONLY = {n for n in map(_name, PRIEST_SHADOW_TBC) if n.endswith(("of the Incarnate", "of the Avatar", "of Absolution"))
                or n.startswith(("Soul-Collar", "Soul-Mantle", "Wings of the Avatar"))}
_FIRE_ONLY = {"Fel Conquerer Raiments", "Ring of Ancient Knowledge", "Ring of Omnipotence"}
_MACES = {"Sky Breaker", "Gavel of Unearthed Secrets", "Amani Punisher", "Hammer of Judgement", "Reign of Misery"}
# Mage weights like Chronicle of Dark Secrets more than Shadow's: Sunflare with Heart of the Pit needs more to stay ahead
_MAGE_VALUES = {"Sunflare": 360, "Heart of the Pit": 100}
MAGE_COMMON_TBC = [(_name(e), _MAGE_VALUES[_name(e)]) if _name(e) in _MAGE_VALUES else e for e in PRIEST_SHADOW_TBC
                   if _name(e) not in _PRIEST_ONLY | _FIRE_ONLY | _MACES] + [
    # head, shoulders, chest
    "Incanter's Cowl", "Collar of the Aldor", "Mana-Etched Spaulders", "Mantle of Three Terrors", "Pauldrons of the Aldor",
    "Robe of the Elder Scribes", "Spellfire Robe", "Vestments of the Aldor", "Robes of Tirisfal",
    # wrist, hands, waist, legs, feet
    "Bands of Negation", "Crimson Bracers of Gloom", "Bands of Nefarious Deeds", "Bracers of the Tempest",
    "Spellfire Gloves", "Gloves of the Aldor", "Gloves of Tirisfal", "Gloves of the Tempest",
    "Inferno Waist Cord", "Spellfire Belt",
    "Legwraps of the Aldor", "Leggings of Tirisfal", "Leggings of the Tempest",
    "Boots of Blasting", "Boots of the Tempest",
    # neck, rings
    "Brooch of Unquenchable Fury", "Adornment of Stolen Souls",
    # trinkets (use and proc effects the stats don't show: values)
    ("The Lightning Capacitor", 70), ("Sextant of Unstable Currents", 85), ("Serpent-Coil Braid", 90),
    ("Ashtongue Talisman of Insight", 95),
    # weapons, off hands, wands
    "Bloodmaw Magus-Blade", "The Nexus Key", "Fang of the Leviathan", "Tempest of Chaos",
    "Flametongue Seal", "Jewel of Infinite Possibilities", "Talisman of Kalecgos", "Fathomstone",
    "Tirisfal Wand of Ascendancy", "Eredar Wand of Obliteration",
]
# (values: Fire's guides wear Tempest's four-piece from Black Temple on, like Shadow's Absolution; Arcane's and
# Frost's keep Tirisfal's cowl and mantle for its two-piece, with Tempest's bracers, belt and boots)
MAGE_FIRE_TBC = [("Cowl of the Tempest", 169), ("Mantle of the Tempest", 140), ("Robes of the Tempest", 165),
                 ("Fel Conquerer Raiments", 182), ("Belt of the Tempest", 128), ("Ring of Ancient Knowledge", 95),
                 ("Ring of Omnipotence", 100), "Cowl of Tirisfal", "Mantle of Tirisfal"]
MAGE_TIRISFAL_TBC = [("Cowl of Tirisfal", 175), ("Mantle of Tirisfal", 140), ("Belt of the Tempest", 128),
                     "Cowl of the Tempest", "Mantle of the Tempest", "Robes of the Tempest", "Fel Conquerer Raiments",
                     "Ring of Ancient Knowledge", "Ring of Omnipotence"]

# Warlock: the Mage's caster list (Shadow's, without the Priest's sets and maces: the same weapons a Warlock uses),
# without the Mage's own pieces, plus the Warlock's: Voidheart, Corruptor and Malefic, and the pieces its guides add.
_MAGE_ONLY = {"Collar of the Aldor", "Pauldrons of the Aldor", "Vestments of the Aldor", "Gloves of the Aldor",
              "Legwraps of the Aldor", "Robes of Tirisfal", "Gloves of Tirisfal", "Leggings of Tirisfal",
              "Bracers of the Tempest", "Gloves of the Tempest", "Leggings of the Tempest", "Boots of the Tempest",
              "Serpent-Coil Braid", "Ashtongue Talisman of Insight"}
# Zhar'doom over a one-hander with an off hand (the guides' Phase 3 and 4 weapon), until Sunflare
_WARLOCK_VALUES = {"Zhar'doom, Greatstaff of the Devourer": 420}
WARLOCK_TBC = [(_name(e), _WARLOCK_VALUES[_name(e)]) if _name(e) in _WARLOCK_VALUES else e
               for e in MAGE_COMMON_TBC if _name(e) not in _MAGE_ONLY] + [
    # head
    "Mana-Binders Cowl", ("Voidheart Crown", 120), "Uni-Mind Headdress", "Hood of the Corruptor", ("Hood of the Malefic", 165),
    # shoulders, chest
    ("Voidheart Mantle", 95), "Mantle of the Elven Kings", "Mantle of the Corruptor", ("Mantle of the Malefic", 138),
    "Shawl of Wonderment", "Voidheart Robe", "Robe of the Corruptor", "Robe of the Malefic",
    # wrist, hands, waist, legs, feet
    "Bracers of the Malefic", "Manaspark Gloves", ("Voidheart Gloves", 98), "Gloves of the Corruptor", "Gloves of the Malefic",
    "Belt of the Malefic", "Voidheart Leggings", "Leggings of the Corruptor", ("Leggings of the Malefic", 160),
    "Boots of the Malefic",
    # neck, back, rings
    "Hellfire-Encased Pendant", "Brooch of Nature's Mercy", "Sethekk Oracle Cloak", "Ashyen's Gift",
    "Sparking Arcanite Ring", ("Ring of Ancient Knowledge", 95), ("Ring of Omnipotence", 100),
    # trinkets, off hands
    "Scryer's Bloodgem", "Khadgar's Knapsack",
]

def _merge(*lists):
    """Lists joined, each name once (the first entry for it stands)."""
    seen, out = set(), []
    for lst in lists:
        for e in lst:
            if _name(e) not in seen:
                seen.add(_name(e))
                out.append(e)
    return out


# Druid. Balance: the caster list (Shadow's, without the Priest's sets; the Mage's added cloth, without its own
# pieces: the guides' Balance sets wear a lot of cloth), plus Malorne's, Nordrassil's and Thunderheart's Regalia and
# the leather and idols its guides add. Swords fall away (a Druid can't use them).
# (values: Malorne's head and shoulders in Phase 1; Nordrassil's four-piece from Serpentshrine Cavern on;
# Thunderheart's from Black Temple, its head and shoulders giving way in Sunwell; idols: their effects)
DRUID_BALANCE_TBC = _merge([e for e in PRIEST_SHADOW_TBC if _name(e) not in _PRIEST_ONLY],
                           [e for e in MAGE_COMMON_TBC if _name(e) not in _MAGE_ONLY], [
    # head, shoulders, chest
    ("Antlers of Malorne", 120), ("Nordrassil Headpiece", 160), ("Thunderheart Headguard", 165), "Cover of Ursoc the Mighty",
    ("Pauldrons of Malorne", 100), ("Nordrassil Wrath-Mantle", 115), ("Thunderheart Shoulderpads", 120), "Spaulders of Devastation",
    "Chestpiece of Malorne", ("Nordrassil Chestpiece", 160), ("Thunderheart Vest", 185),
    # wrist, hands, waist, legs, feet
    "Thunderheart Bands", "Gloves of Malorne", ("Nordrassil Gauntlets", 115), ("Thunderheart Handguards", 140),
    "Tranquil Moonlight Wraps", "Belt of the Crescent Moon", "Thunderheart Cord", "Britches of Malorne",
    "Nordrassil Wrath-Kilt", "Thunderheart Pants", "Breeches of Natural Aggression", "Boots of Foretelling",
    "Naturewarden's Treads", "Thunderheart Footwraps",
    # back, rings
    "Sethekk Oracle Cloak", "Brute Cloak of the Ogre-Magi", "Ashyen's Gift", "Sparking Arcanite Ring", "Band of Eternity",
    ("Ring of Ancient Knowledge", 95), ("Ring of Omnipotence", 100),
    # trinkets, idols
    ("Ashtongue Talisman of Equilibrium", 95), ("Ivory Idol of the Moongoddess", 30), ("Idol of the Raven Goddess", 45),
])
# Restoration: Holy Priest's healer list (its guides' cloth: Whitemend, Primal Mooncloth), without the Priest's
# sets, plus Malorne's, Nordrassil's and Thunderheart's Raiment, the leather its guides add, and idols.
_PRIEST_HEAL_ONLY = {n for n in map(_name, PRIEST_HEAL_TBC)
                     if n.endswith(("of the Incarnate", "of the Avatar", "of Absolution")) or n.startswith("Hallowed")}
DRUID_RESTO_TBC = _merge([e for e in PRIEST_HEAL_TBC if _name(e) not in _PRIEST_HEAL_ONLY], [
    # the tier sets
    "Crown of Malorne", "Shoulderguards of Malorne", "Chestguard of Malorne", "Handguards of Malorne", "Legguards of Malorne",
    "Nordrassil Headguard", "Nordrassil Life-Mantle", "Nordrassil Chestguard", "Nordrassil Gloves", "Nordrassil Life-Kilt",
    "Thunderheart Helmet", "Thunderheart Spaulders", "Thunderheart Tunic", "Thunderheart Bracers", "Thunderheart Gloves",
    "Thunderheart Belt", "Thunderheart Legguards", "Thunderheart Boots",
    # leather
    "Gloves of the Living Touch", "Shoulderpads of Renewed Life", "Botanist's Gloves of Growth", "Gold-Leaf Wildboots",
    "Leather Gauntlets of the Sun", "Breeches of Natural Splendor",
    # idols
    ("Idol of the Emerald Queen", 45), ("Harold's Rejuvenating Broach", 35),
])
# Feral: the Rogue's leather, jewellery and trinkets (its weapons are its own), plus Malorne's, Nordrassil's and
# Thunderheart's Harness, the feral staves and maces, and idols. (values: Malorne's two-piece in Phase 1,
# Nordrassil's four-piece in Phase 2, Thunderheart's from Black Temple, its bracers, belt and boots in Sunwell; a
# cat's numbers run high, so these do too). Wolfshead Helm stays out: 3.3.5's Furor
# gives no free Energy on shifting, so powershifting (and the helm) are gone.
_FERAL_SETS = ["Stag-Helm of Malorne", ("Mantle of Malorne", 135), ("Breastplate of Malorne", 186), "Gauntlets of Malorne",
               "Greaves of Malorne", "Nordrassil Headdress", ("Nordrassil Feral-Mantle", 166),
               ("Nordrassil Chestplate", 212), ("Nordrassil Handgrips", 132), ("Nordrassil Feral-Kilt", 197),
               "Thunderheart Cover", ("Thunderheart Pauldrons", 197), ("Thunderheart Chestguard", 215),
               ("Thunderheart Gauntlets", 152), ("Thunderheart Leggings", 205), ("Thunderheart Wristguards", 143),
               ("Thunderheart Waistguard", 195), ("Thunderheart Treads", 184)]
_FERAL_WEAPONS = ["Staff of Natural Fury", "Terestian's Stranglestaff", "Earthwarden", "Gladiator's Maul",
                  "Merciless Gladiator's Maul", "Vengeful Gladiator's Staff", "Pillar of Ferocity", "Stanchion of Primal Instinct"]
DRUID_CAT_TBC = _merge(ROGUE_COMMON_TBC, _FERAL_SETS, _FERAL_WEAPONS, [
    "Windslayer Wraps", "Gloves of Dexterous Manipulation", "Clefthoof Hide Leggings", "Vindicator's Dragonhide Bracers",
    "Cloak of the Craft", "Braided Eternium Chain", "Overseer's Signet", "Shapeshifter's Signet",
    # idols
    ("Idol of Feral Shadows", 40), ("Idol of the Wild", 30), ("Everbloom Idol", 50),
])
# Bear: the Rogue's pieces without their values (set for damage), the Harness and feral weapons, plus the tank
# pieces its guides pick (stamina, armor, dodge), and its own values for the tank trinkets and idols
DRUID_BEAR_TBC = _merge([("Shadowmoon Insignia", 90), ("Bloodlust Brooch", 70), ("Darkmoon Card: Vengeance", 100),
                         ("Idol of the Raven Goddess", 55), ("Idol of Terror", 45), ("Idol of the Wild", 40)],
                        [_name(e) for e in ROGUE_COMMON_TBC], _FERAL_SETS, _FERAL_WEAPONS, [
    "Helm of the Claw", "Vengeful Gladiator's Dragonhide Helm", "Mantle of Perenolde", "Heavy Clefthoof Vest",
    "Forestheart Bracers", "Insidious Bands", "Flesh Handler's Gauntlets", "Manimal's Cinch", "Heavy Clefthoof Boots",
    "Bone Chain Necklace", "Brooch of Deftness", "Resolute Cape", "Slikk's Cloak of Placation", "Ring of Unyielding Force",
    "Violet Signet of the Great Protector", "Ring of Deceitful Intent", "Shapeshifter's Signet",
    "Moroes' Lucky Pocket Watch", "Adamantine Figurine", "Commendation of Kael'thas",
])

# Paladin. Holy: its own plate (and the mail, leather and cloth its guides pick), then Holy Priest's checked
# jewellery, cloaks, trinkets and one-handers (staves and daggers fall away: a Paladin can't use them).
_HEAL_SHARED = [e for e in PRIEST_HEAL_TBC if _name(e) in {
    # neck, back, rings
    "Natasha's Guardian Cord", "Necklace of Eternal Hope", "Necklace of Resplendent Hope", "Karja's Medallion",
    "Shining Chain of the Afterworld", "Emberspur Talisman", "Teeth of Gruul", "Archaic Charm of Presence", "Lord Sanguinar's Claim",
    "Nadina's Pendant of Purity", "Brooch of Nature's Mercy", "Amulet of Flowing Life",
    "Avian Cloak of Feathers", "Bishop's Cloak", "White Remedy Cape", "Lifegiving Cloak", "Light-Touched Stole of Altruism",
    "Red Riding Hood's Cloak", "Stainless Cloak of the Pure Hearted", "Sunshower Light Cloak", "Cloak of Ancient Rituals",
    "Shroud of Forgiveness", "Shroud of the Final Stand", "Shroud of the Highborne", "Shroud of Redeemed Souls",
    "Celestial Jewel Ring", "Spiritualist's Mark of the Sha'tar", "Band of Halos", "Ring of Convalescence", "Ancestral Band",
    "Ring of Fabled Hope", "Naaru Lightwarden's Band", "Ring of Flowing Light", "Jade Ring of the Everliving",
    "Violet Signet of the Grand Restorer", "Phoenix-Ring of Rebirth", "Coral Band of the Revived", "Signet of the Quiet Forest",
    "Ring of Calming Waves", "Blessed Band of Karabor", "Band of Lucent Beams", "Ring of Harmonic Beauty", "Ring of Flowing Life",
    # trinkets
    "Scarab of the Infinite Cycle", "Bangle of Endless Blessings", "Lower City Prayerbook", "Auslese's Light Channeler",
    "Oshu'gun Relic", "Essence of the Martyr", "Ribbon of Sacrifice", "Eye of Gruul",
    "Memento of Tyrande", "Redeemer's Alchemist Stone",
    # one-handers, off hands
    "Hammer of the Penitent", "Gavel of Pure Light", "Shockwave Truncheon", "Hand of Eternity", "Shard of the Virtuous",
    "Gladiator's Salvation", "Light's Justice", "Merciless Gladiator's Salvation", "Lightfathom Scepter", "Dark Blessing",
    "Hammer of Atonement", "Vengeful Gladiator's Salvation", "Crystal Spire of Karabor", "Brutal Gladiator's Salvation",
    "Archon's Gavel", "Hammer of Sanctification",
    "Lordaeron Medical Guide", "Faol's Signet of Cleansing", "Tears of Heaven", "Windcaller's Orb", "Aran's Soothing Sapphire",
    "Talisman of the Sun King", "Voodoo Shaker", "Touch of Inspiration", "Scepter of Purification", "Book of Highborne Hymns",
}]
PALADIN_HOLY_TBC = [
    # head
    "Helmet of the Steadfast Champion", "Fathom-Helm of the Deeps", "Justicar Diadem", "Crystalforge Greathelm",
    "Lightbringer Greathelm", "Helm of Burning Righteousness", "Cowl of Light's Purity",
    # shoulders
    "Hallowed Pauldrons", "Pauldrons of the Justice-Seeker", "Justicar Pauldrons", "Crystalforge Pauldrons",
    "Lightbringer Pauldrons", "Spaulders of the Thalassian Savior",
    # chest
    "Hallowed Garments", "Windhawk Hauberk", "Primal Mooncloth Robe", "Netherstrike Breastplate", "Breastplate of the Lightbinder",
    "Justicar Chestpiece", "Crystalforge Chestpiece", "Lightbringer Chestpiece", "Sunblessed Breastplate",
    # wrist
    "Blessed Bracers", "Bracers of Justice", "Blessed Adamantite Bracers", "Lightbringer Bracers",
    # hands
    "Life Bearer's Gauntlets", "Gauntlets of Renewed Hope", "Crystalforge Gloves", "Glorious Gauntlets of Crestfall",
    "Lightbringer Gloves", "Sunblessed Gauntlets",
    # waist
    "Windhawk Belt", "Belt of Divine Inspiration", "Girdle of Hope", "Lightbringer Belt",
    # legs
    "Stormsong Kilt", "Gilded Trousers of Benediction", "Crystalforge Leggings", "Lightbringer Leggings",
    "Kilt of Spiritual Reconstruction",
    # feet
    "Slippers of Serenity", "Gold-Leaf Wildboots", "Pearl Inlaid Boots", "Lightbringer Treads",
    # trinket (Sunwell's mana trinket, the guides' pick with Memento of Tyrande)
    ("Glimmering Naaru Sliver", 92),
    # shields, libram
    "Light-Bearer's Faith Shield", "Aegis of the Vindicator", ("Felstone Bulwark", 85),
    # librams are worth their effect (no stats): values
    ("Blessed Book of Nagrand", 15), ("Libram of Souls Redeemed", 22),
] + _HEAL_SHARED
PALADIN_PROT_TBC = [
    # head, shoulders, chest
    "Faceguard of Determination", "Justicar Faceguard", "Crystalforge Faceguard", "Faceplate of the Impenetrable",
    "Helm of Uther's Resolve",
    "Spaulders of the Righteous", "Justicar Shoulderguards", "Lightbringer Shoulderguards", "Spaulders of the Thalassian Defender",
    "Jade-Skull Breastplate", "Justicar Chestguard", "Lightbringer Chestguard", "Heroic Judicator's Chestguard",
    # wrist, hands, waist
    "Bracers of Dignity", "Bracers of the Green Fortress", "Wristguards of Determination", "The Seeker's Wristguards",
    "Lightbringer Wristguards",
    "Gauntlets of the Righteous", "Iron Gauntlets of the Maiden", "Crystalforge Handguards", "Lightbringer Handguards",
    "Girdle of Valorous Deeds", "Crimson Girdle of the Indomitable", "Belt of the Guardian", "Girdle of Mighty Resolve",
    "Lightbringer Waistguard",
    # legs, feet
    "Timewarden's Leggings", "Justicar Legguards", "Crystalforge Legguards", "Lightbringer Legguards", "Judicator's Legguards",
    "Boots of the Righteous Path", "Boots of Elusion", "Boots of the Protector", "Tide-stomper's Greaves", "Lightbringer Stompers",
    # neck, back
    "Necklace of the Juggernaut", "Barbed Choker of Discipline", "The Darkener's Grasp", "Pendant of Titans", "Collar of the Pit Lord",
    "Devilshark Cape", "Gilded Thorium Cloak", "Phoenix-Wing Cloak", "Pepe's Shroud of Pacification", "Slikk's Cloak of Placation",
    "Crimson Paragon's Cover",
    # rings
    "Andormu's Tear", "Elementium Band of the Sentry", "Violet Signet of the Great Protector", "A'dal's Signet of Defense",
    "The Seal of Danzalar", "Ring of Sundered Souls", "Band of the Abyssal Lord", "Ring of Hardened Resolve",
    ("Ring of the Stalwart Protector", 120),
    # trinkets
    "Figurine of the Colossus", "Adamantine Figurine", "Eye of Magtheridon", "Icon of the Silver Crescent", "Shadowmoon Insignia",
    "Commendation of Kael'thas", ("Darkmoon Card: Vengeance", 100),  # the guides' pick in most phases (a Darkmoon deck: Hard)
    # weapons, shields, libram
    "Gavel of Unearthed Secrets", "Bloodmaw Magus-Blade", "Merciless Gladiator's Gavel", "Tempest of Chaos", "Brutal Gladiator's Gavel",
    "Azure-Shield of Coldarra", "Aldori Legacy Defender", "Merciless Gladiator's Barrier", "Bulwark of Azzinoth",
    "Sword Breaker's Bulwark", ("Libram of Repentance", 18),  # a libram is worth its effect
]
PALADIN_RET_TBC = [
    # head, shoulders, chest
    "Wastewalker Helm", "Helm of the Claw", "Mask of the Deceiver", "Overlord's Helmet of Second Sight", "Justicar Crown",
    "Crystalforge War-Helm", "Lightbringer War-Helm", "Helm of the Illidari Shatterer", "Cursed Vision of Sargeras",
    "Duplicitous Guise",
    "Ragesteel Shoulders", "Ripfiend Shoulderplates", "Justicar Shoulderplates", "Crystalforge Shoulderbraces",
    "Lightbringer Shoulderbraces", "Shoulderpads of the Stranger", "Pauldrons of Berserking",
    "Vest of Vengeance", "Ragesteel Breastplate", "Terrorweave Tunic", "Justicar Breastplate", "Crystalforge Breastplate",
    "Lightbringer Breastplate", "Bladed Chaos Tunic",
    # wrist, hands, waist
    "Bladespire Warbands", "Black Felsteel Bracers", "Bindings of Lightning Reflexes", "Lightbringer Bands",
    "Flesh Handler's Gauntlets", "Grips of Deftness", "Gloves of the Searing Grip", "Gloves of Immortal Dusk",
    "Deathforge Girdle", "Girdle of the Endless Pit", "Belt of One-Hundred Deaths", "Lightbringer Girdle",
    # legs, feet
    "Bow-stitched Leggings", "Felfury Legplates",
    "Ironstriders of Urgency", "Shadowmaster's Boots", "Lightbringer Boots",
    # neck, back, rings
    "Choker of Vile Intent", "Choker of Endless Nightmares", ("Clutch of Demise", 135),
    "Vengeance Wrap", "Shadowmoon Destroyer's Drape", "Cloak of Unforgivable Sin",
    "Shapeshifter's Signet", "A'dal's Command", "Ring of a Thousand Marks", "Band of Devastation", ("Band of Ruinous Delight", 125),
    "Hard Khorium Band",
    # trinkets (use and proc effects the stats don't show: values)
    ("Abacus of Violent Odds", 90), ("Bloodlust Brooch", 100), ("Dragonspine Trophy", 115), "Berserker's Call", ("Shard of Contempt", 125),
    ("Blackened Naaru Sliver", 120), ("Darkmoon Card: Madness", 85),  # not in the guides' lists: under their trinkets (Hard)
    # two-handers, libram
    "Lionheart Champion", "Torch of the Damned", "Apolyon, the Soul-Render", ("Libram of Avengement", 30),  # a libram is worth its effect
]

# Shaman. Elemental: the caster list (Shadow's and the Mage's, as Balance's), plus Cyclone's, Cataclysm's and
# Skyshatter's Regalia and totems (swords and wands fall away: a Shaman can't use them). Restoration: the healer lists
# (Holy Priest's cloth and Holy Paladin's mail and shields), plus the Raiment sets and totems. Enhancement: the
# Rogue's leather, jewellery and trinkets and the cat's leather, plus the Harness sets, its guides' mail and leather,
# one-handers for both hands (two slow ones alike, its guides say) and totems. Totems: their effects.
# (Elemental's values: Cyclone's two-piece in Phase 1, Skyshatter's four-piece from Black Temple on;
# Enhancement's: Cataclysm's four-piece in Phase 2, kept until better pieces come)
_SHAMAN_ELE_SETS = [("Cyclone Headdress", 120), ("Cyclone Shoulderpads", 85), "Cyclone Hauberk", "Cyclone Gloves", "Cyclone Kilt",
                    "Cataclysm Headpiece", "Cataclysm Shoulderpads", "Cataclysm Chestpiece", "Cataclysm Handgrips",
                    "Cataclysm Leggings", ("Skyshatter Headguard", 165), "Skyshatter Mantle", ("Skyshatter Breastplate", 185),
                    "Skyshatter Gauntlets", "Skyshatter Legguards", "Skyshatter Bands", ("Skyshatter Cord", 130),
                    "Skyshatter Treads"]
SHAMAN_ELE_TBC = _merge([e for e in PRIEST_SHADOW_TBC if _name(e) not in _PRIEST_ONLY],
                        [e for e in MAGE_COMMON_TBC if _name(e) not in _MAGE_ONLY], _SHAMAN_ELE_SETS, [
    ("Ring of Ancient Knowledge", 95), ("Ring of Omnipotence", 100),
    ("Totem of Lightning", 15), ("Totem of the Void", 30), ("Totem of Ancestral Guidance", 45), ("Skycall Totem", 55),
])
SHAMAN_RESTO_TBC = _merge([e for e in PRIEST_HEAL_TBC if _name(e) not in _PRIEST_HEAL_ONLY], PALADIN_HOLY_TBC, [
    "Cyclone Faceguard", "Cyclone Shoulderguards", "Cyclone Chestguard", "Cyclone Handguards", "Cyclone Legguards",
    "Cataclysm Headguard", "Cataclysm Shoulderguards", "Cataclysm Chestguard", "Cataclysm Gloves", "Cataclysm Legguards",
    "Skyshatter Helmet", "Skyshatter Shoulderpads", "Skyshatter Chestguard", "Skyshatter Gloves", "Skyshatter Leggings",
    "Skyshatter Bracers", "Skyshatter Belt", "Skyshatter Boots",
    ("Totem of the Plains", 20), ("Totem of Spontaneous Regrowth", 25), ("Totem of Healing Rains", 40),
    ("Totem of Living Water", 40),
])
SHAMAN_ENH_TBC = _merge(ROGUE_COMMON_TBC, [_name(e) for e in DRUID_CAT_TBC if _name(e) not in map(_name, _FERAL_SETS)
                                          and _name(e) not in map(_name, _FERAL_WEAPONS)], [
    # the Harness sets
    "Cyclone Helm", "Cyclone Shoulderplates", "Cyclone Breastplate", "Cyclone Gauntlets", "Cyclone War-Kilt",
    ("Cataclysm Helm", 182), ("Cataclysm Shoulderplates", 153), "Cataclysm Chestplate", ("Cataclysm Gauntlets", 124),
    ("Cataclysm Legplates", 182),
    "Skyshatter Cover", "Skyshatter Pauldrons", "Skyshatter Tunic", "Skyshatter Grips", "Skyshatter Pants",
    "Skyshatter Wristguards", "Skyshatter Girdle", "Skyshatter Greaves",
    # its guides' mail and leather
    "Wastewalker Helm", "Ebon Netherscale Breastplate", "Ebon Netherscale Bracers", "Ebon Netherscale Belt",
    "Fel Leather Gloves", "Fel Leather Boots", "Vengeance Wrap", "Swiftstrike Shoulders", "Bindings of Lightning Reflexes",
    "Bow-stitched Leggings",
    # its guides' one-handers for both hands (the rest by their stats and speed: slow ones)
    "The Harvester of Souls", "Syphon of the Nathrezim", "Gladiator's Cleaver", "Merciless Gladiator's Cleaver",
    "Vengeful Gladiator's Cleaver",
    ("Totem of the Astral Winds", 40), ("Stonebreaker's Totem", 55),
])

HUNTER_TBC = [
    # head (Beast Lord's four-piece into the raids, then Rift Stalker's, then Gronnstalker's: values, each set over
    # the one before for its bonuses, which the stats don't show)
    ("Beast Lord Helm", 200), "Stealther's Helmet of Second Sight", "Stalker's Helmet of Second Sight", "Demon Stalker Greathelm",
    ("Rift Stalker Helm", 235), "Gronnstalker's Helmet", "Cursed Vision of Sargeras", "Forest Prowler's Helm",
    "Coif of the Jungle Stalker", ("Coif of Alleria", 370), "Duplicitous Guise",
    # neck
    "Choker of Vile Intent", "Worgen Claw Necklace", "Saberclaw Talisman", "Telonicus's Pendant of Mayhem",
    ("Choker of Serrated Blades", 142), "Choker of Endless Nightmares", "Choker of Animalistic Fury", ("Hard Khorium Choker", 145),
    # shoulders
    ("Beast Lord Mantle", 150), "Expedition Scout's Epaulets", "Wastewalker Shoulderpads", "Rift Stalker Mantle",
    "Mantle of the Tireless Tracker", ("Gronnstalker's Spaulders", 243), "Shoulders of the Hidden Predator",
    "Mantle of the Golden Forest", "Shoulderpads of Vehemence",
    # back
    ("Vengeance Wrap", 118), "Cloak of the Pit Stalker", "Drape of the Dark Reavers", "Thalassian Wildercloak",
    "Shadowmoon Destroyer's Drape", "Cloak of Unforgivable Sin",
    # chest
    ("Beast Lord Cuirass", 186), "Primalstrike Vest", "Hauberk of Karabor", "Rift Stalker Hauberk", "Ranger-General's Chestguard",
    "Gronnstalker's Chestguard", "Mail of Fevered Pursuit", "Midnight Chestguard", "Vest of Mounting Assault",
    "Shadowtooth Trollskin Cuirass", "Bladed Chaos Tunic", "Vicious Hawkstrider Hauberk", "Carapace of Sun and Shadow",
    # wrist
    "Nightfall Wristguards", "Primalstrike Bracers", "Felstalker Bracers", "Vambraces of Ending",
    "Bands of the Celestial Archer", "True-Aim Stalker Bands", "Insidious Bands", "Bindings of Lightning Reflexes",
    "Gronnstalker's Bracers", "Master Assassin Wristwraps",
    # hands
    ("Beast Lord Handguards", 150), "Ar'tor's Mainstay", "Gloves of Dexterous Manipulation", "Gauntlets of the Dragonslayer",
    "Rift Stalker Gauntlets", "Gronnstalker's Gloves", "Grips of Damnation", "Fists of Mukoa",
    "Thalassian Ranger Gauntlets", "Gloves of Immortal Dusk",
    # waist
    "Primalstrike Belt", "Dunewind Sash", "Felstalker Belt", ("Gronn-Stitched Girdle", 136), "Girdle of Treachery",
    "Belt of Deep Shadow", "Belt of the Black Eagle", "Belt of One-Hundred Deaths", "Don Alejandro's Money Belt",
    "Boneweave Girdle", "Bladeangel's Money Belt", "Gronnstalker's Belt",
    # legs
    "Beast Lord Leggings", "Scaled Greaves of the Marksman", "Skulker's Greaves", "Midnight Legguards", "Wastewalker Leggings",
    ("Leggings of Murderous Intent", 250), "Rift Stalker Leggings", "Void Reaver Greaves", ("Gronnstalker's Leggings", 285),
    "Shady Dealer's Pantaloons", "Bow-stitched Leggings", "Leggings of the Immortal Night", "Starstalker Legguards",
    # feet
    "Fel Leather Boots", "Edgewalker Longboots", "Fiend Slayer Boots", "Rapscallion Boots", "Cobra-Lash Boots",
    "Shadowmaster's Boots", "Softstep Boots of Tracking", "Quickstrider Moccasins", "Star-Strider Boots",
    "Boots of Effortless Striking", "Nyn'jah's Tabi Boots", "Gronnstalker's Boots",
    # rings
    "Kaylaan's Signet", "Slayer's Mark of the Redemption", ("Ring of a Thousand Marks", 118), ("Ring of the Recalcitrant", 136),
    "Garona's Signet Ring", ("Band of the Ranger-General", 137), ("Band of the Eternal Champion", 160), ("Stormrage Signet Ring", 175),
    "Ring of Deceitful Intent", "Ring of Lethality", "Band of Eternity", ("Band of Ruinous Delight", 170),
    ("Hard Khorium Band", 176),
    # trinkets (proc and use effects the stats don't show: values)
    ("Bloodlust Brooch", 80), ("Abacus of Violent Odds", 70), ("Hourglass of the Unraveller", 75),
    ("Bladefist's Breadth", 60), ("Dragonspine Trophy", 130),
    ("Madness of the Betrayer", 108), ("Ashtongue Talisman of Swiftness", 100), ("Tsunami Talisman", 100),
    ("Berserker's Call", 132), ("Blackened Naaru Sliver", 135),
    # the melee weapon: a two-hander for its stats
    "Sonic Spear", "Mooncleaver", "Quantum Blade", "Terokk's Quill", "Twinblade of the Phoenix",
    "Halberd of Desolation", "Bloodmoon", "Shivering Felspine",
    # ranged
    "Wrathtide Longbow", "Barrel-Blade Longrifle", "Wolfslayer Sniper Rifle", "Sunfury Bow of the Phoenix",
    "Serpent Spine Longbow", "Black Bow of the Betrayer", "Bristleblitz Striker", "Thori'dal, the Stars' Fury",
]

# Marksmanship's and Survival's weights put more on every item than Beast Mastery's (intellect, agility): their
# values scaled to match
def _scaled(lst, k):
    return [(e[0], round(e[1] * k)) if not isinstance(e, str) else e for e in lst]


# Warrior. Damage: the guides' Fury lists, phase by phase (Warbringer's battlegear in Phase 1, Destroyer's four-piece
# in Phase 2, Onslaught's two-piece from Black Temple, its bracers, belt and treads in Sunwell). Arms and Titan's
# Grip share the armour and take two-handers. Protection: the plate tank list (Protection Paladin's) with
# Warbringer's, Destroyer's and Onslaught's armour and the guides' warrior picks.
_WARRIOR_ARMOUR = [
    # head
    "Warbringer Battle-Helm", "Destroyer Battle-Helm", "Furious Gizmatic Goggles", "Onslaught Battle-Helm",
    "Cursed Vision of Sargeras", ("Coif of Alleria", 265), "Crown of Anasterian",
    # neck
    "Adamantine Chain of the Unbroken", "Haramad's Bargain", "Choker of Vile Intent", "Pendant of the Perilous",
    "Choker of Serrated Blades", "Choker of Endless Nightmares", "Clutch of Demise", "Hard Khorium Choker",
    # shoulders
    "Warbringer Shoulderplates", "Destroyer Shoulderblades", "Shoulderpads of the Stranger", "Onslaught Shoulderblades",
    "Pauldrons of Berserking", "Demontooth Shoulderpads",
    # back
    "Vengeance Wrap", "Black-Iron Battlecloak", "Netherfury Cape", "Shadowmoon Destroyer's Drape",
    "Cloak of Unforgivable Sin",
    # chest
    "Warbringer Breastplate", "Destroyer Breastplate", "Bloodsea Brigand's Vest", ("Onslaught Breastplate", 265),
    "Midnight Chestguard", "Bladed Chaos Tunic", "Hard Khorium Battleplate", "Warharness of Reckless Fury",
    # wrist
    "Bladespire Warbands", "Bracers of Eradication", "Deadly Cuffs", "Onslaught Bracers",
    # hands
    "Gauntlets of Martial Perfection", ("Destroyer Gauntlets", 158), "Grips of Silent Justice", "Onslaught Gauntlets",
    "Thalassian Ranger Gauntlets",
    # waist
    "Girdle of the Endless Pit", "Belt of One-Hundred Deaths", "Onslaught Belt",
    # legs
    "Skulker's Greaves", "Midnight Legguards", ("Leggings of Murderous Intent", 198), "Leggings of Divine Retribution",
    "Shady Dealer's Pantaloons", "Onslaught Greaves", "Leggings of the Immortal Night",
    # feet
    "Ironstriders of Urgency", "Fel Leather Boots", "Sha'tari Wrought Greaves", "Warboots of Obliteration",
    "Dreadboots of the Legion", "Shadowmaster's Boots", "Onslaught Treads",
    # rings
    "Shapeshifter's Signet", "Ring of a Thousand Marks", "Ring of Reciprocity", "Mithril Band of the Unscarred",
    "Ring of Arathi Warlords", "Band of the Ranger-General", "Stormrage Signet Ring", "Signet of Primal Wrath",
    "Unstoppable Aggressor's Ring", "Band of Devastation", "Band of Ruinous Delight",
    # trinkets (use and proc effects the stats don't show: values)
    ("Bloodlust Brooch", 100), ("Dragonspine Trophy", 130), ("Hourglass of the Unraveller", 80),
    ("Icon of Unyielding Courage", 75), ("Tsunami Talisman", 105), ("Madness of the Betrayer", 115),
    ("Berserker's Call", 110), ("Blackened Naaru Sliver", 135),
    # ranged
    "Barrel-Blade Longrifle", "Mama's Insurance", "Felsteel Whisper Knives", "Serpent Spine Longbow",
    "Ancient Amani Longbow", "Golden Bow of Quel'Thalas",
]
WARRIOR_FURY_TBC = _WARRIOR_ARMOUR + [
    # one-handers, both hands
    "Dragonmaw", "Black Planar Edge", "The Bladefist", "Blinkstrike", "Spiteblade", "Fel Edged Battleaxe",
    "Vindicator's Brand", "Dragonstrike", "Talon of Azshara", "Twisted Blades of Zarak", "Warglaive of Azzinoth",
]
WARRIOR_ARMS_TBC = _WARRIOR_ARMOUR + [
    # two-handers
    "Lionheart Champion", "Lionheart Executioner", "Gorehowl", "Despair", "Singing Crystal Axe",
    "Axe of the Gronn Lords", "Twinblade of the Phoenix", "Cataclysm's Edge", "Torch of the Damned",
    "Apolyon, the Soul-Render",
]
WARRIOR_TG_TBC = WARRIOR_ARMS_TBC + WARRIOR_FURY_TBC[len(_WARRIOR_ARMOUR):]
WARRIOR_PROT_TBC = [e for e in PALADIN_PROT_TBC if not (isinstance(e, tuple) and e[0].startswith("Libram"))] + [
    # Warbringer's, Destroyer's and Onslaught's armour
    "Warbringer Greathelm", "Warbringer Shoulderguards", "Warbringer Chestguard", "Warbringer Handguards",
    "Warbringer Legguards", ("Destroyer Greathelm", 265), "Destroyer Shoulderguards", "Destroyer Chestguard",
    "Destroyer Handguards", "Destroyer Legguards", "Onslaught Greathelm", ("Onslaught Shoulderguards", 230),
    "Onslaught Chestguard", "Onslaught Handguards", "Onslaught Legguards", "Onslaught Wristguards",
    "Onslaught Waistguard", "Onslaught Boots",
    # the guides' other picks
    "Faceguard of the Endless Watch", "Eternium Greathelm", "Mantle of Abrahmis", "Panzar'Thar Breastplate",
    "Breastplate of the Warbringer", "Vambraces of Courage", ("Topaz-Studded Battlegrips", 182), "Royal Gauntlets of Silvermoon",
    "Girdle of the Invulnerable", "Wrynn Dynasty Greaves", "Battlescar Boots", "Boots of the Resilient",
    "Frayed Tether of the Drowned", "Crystal Band of Valor",
    ("Moroes' Lucky Pocket Watch", 80), ("Goblin Rocket Launcher", 60), ("Gnomish Poultryizer", 60),
    ("Timelapse Shard", 60), ("Icon of Unyielding Courage", 65),
    "Latro's Shifting Sword", "King's Defender", "Mallet of the Tides", "Mark V's Throwing Star", "Starbolt Longbow",
    "Gyro-Balanced Khorium Destroyer", "Serpentshrine Shuriken",
]

_DEATHKNIGHT_RET_TBC = [e for e in PALADIN_RET_TBC if not _name(e).startswith("Libram")]
_DEATHKNIGHT_2H_TBC = _merge(WARRIOR_ARMS_TBC, _DEATHKNIGHT_RET_TBC)

CURATED = {
    "MAGE_ARCANE": MAGE_COMMON_TBC + MAGE_TIRISFAL_TBC,
    "MAGE_FIRE": MAGE_COMMON_TBC + MAGE_FIRE_TBC,
    "MAGE_FROST": MAGE_COMMON_TBC + MAGE_TIRISFAL_TBC,
    "PALADIN_HOLY": PALADIN_HOLY_TBC,
    "PALADIN_PROT": PALADIN_PROT_TBC,
    "PALADIN_RET": PALADIN_RET_TBC,
    "ROGUE_SWORDS": ROGUE_COMMON_TBC + ROGUE_SWORDS_TBC,
    "ROGUE_DAGGERS": ROGUE_COMMON_TBC + ROGUE_DAGGERS_TBC,
    "PRIEST_HEAL": PRIEST_HEAL_TBC,
    "PRIEST_SHADOW": PRIEST_SHADOW_TBC,
    "WARLOCK_SHADOW": WARLOCK_TBC,
    "WARLOCK_FIRE": WARLOCK_TBC,
    "DRUID_BALANCE": DRUID_BALANCE_TBC,
    "DRUID_CAT": DRUID_CAT_TBC,
    "DRUID_BEAR": DRUID_BEAR_TBC,
    "DRUID_RESTO": DRUID_RESTO_TBC,
    "SHAMAN_ELE": SHAMAN_ELE_TBC,
    "SHAMAN_ENH": SHAMAN_ENH_TBC,
    "SHAMAN_ENH_DW": SHAMAN_ENH_TBC,
    "SHAMAN_RESTO": SHAMAN_RESTO_TBC,
    "HUNTER_BM": HUNTER_TBC,
    "HUNTER_MM": _scaled(HUNTER_TBC, 1.15),
    "HUNTER_SV": _scaled(HUNTER_TBC, 1.21),
    "WARRIOR_FURY": WARRIOR_FURY_TBC,
    "WARRIOR_FURY_TG": WARRIOR_TG_TBC,
    "WARRIOR_ARMS": _scaled(WARRIOR_ARMS_TBC, 1.07),
    "WARRIOR_PROT": WARRIOR_PROT_TBC,
    # Death knights: the plate damage lists' and the plate tanks' (another class's tier and shields fall away)
    "DEATHKNIGHT_BLOOD": _DEATHKNIGHT_2H_TBC,
    "DEATHKNIGHT_UNHOLY": _DEATHKNIGHT_2H_TBC,
    "DEATHKNIGHT_FROST": _merge(WARRIOR_FURY_TBC, _DEATHKNIGHT_RET_TBC),
    "DEATHKNIGHT_TANK": WARRIOR_PROT_TBC,
}
# Profession-only gear (Bind on Pickup: only for someone with the profession): Engineering's goggles and
# Jewelcrafting's figurines, whose use effects the stats don't show (values, under each list's guide trinkets)
_CASTER_PROF = ["Destruction Holo-gogs", "Annihilator Holo-Gogs", ("Figurine - Living Ruby Serpent", 68),
                ("Figurine - Crimson Serpent", 98)]
_HEALER_PROF = [("Figurine - Talasite Owl", 55), ("Figurine - Seaspray Albatross", 75)]
PROFESSION_TBC = {
    "ROGUE": ["Deathblow X11 Goggles", "Quad Deathblow X44 Goggles", ("Figurine - Nightseye Panther", 72),
              ("Figurine - Shadowsong Panther", 105)],
    "PRIEST_SHADOW": _CASTER_PROF, "MAGE": _CASTER_PROF, "WARLOCK": _CASTER_PROF,
    "PRIEST_HEAL": ["Powerheal 4000 Lens", "Powerheal 9000 Lens"] + _HEALER_PROF,
    "PALADIN_HOLY": ["Justicebringer 2000 Specs", "Justicebringer 3000 Specs"] + _HEALER_PROF,
    "PALADIN_PROT": ["Tankatronic Goggles", "Hard Khorium Goggles", ("Figurine - Dawnstone Crab", 50),
                     ("Figurine - Empyrean Tortoise", 70)],
    "PALADIN_RET": ["Furious Gizmatic Goggles", "Mayhem Projection Goggles", ("Figurine - Felsteel Boar", 60),
                    ("Figurine - Khorium Boar", 85)],
    "WARRIOR_PROT": ["Tankatronic Goggles", "Hard Khorium Goggles", ("Figurine - Dawnstone Crab", 50),
                     ("Figurine - Empyrean Tortoise", 70)],
    "WARRIOR": ["Furious Gizmatic Goggles", "Mayhem Projection Goggles", ("Figurine - Felsteel Boar", 60),
                ("Figurine - Khorium Boar", 85)],
    "DRUID_BALANCE": ["Magnified Moon Specs", "Hyper-Magnified Moon Specs"] + _CASTER_PROF[2:],
    "DRUID_RESTO": ["Wonderheal XT40 Shades", "Wonderheal XT68 Shades"] + _HEALER_PROF,
    "DRUID_CAT": ["Deathblow X11 Goggles", "Quad Deathblow X44 Goggles", ("Figurine - Nightseye Panther", 72),
                  ("Figurine - Shadowsong Panther", 105)],
    "DRUID_BEAR": ["Deathblow X11 Goggles", "Quad Deathblow X44 Goggles", ("Figurine - Dawnstone Crab", 50),
                   ("Figurine - Empyrean Tortoise", 70)],
    "SHAMAN_ELE": ["Gadgetstorm Goggles", "Lightning Etched Specs"] + _CASTER_PROF[2:],
    "SHAMAN_RESTO": ["Living Replicator Specs", "Primal-Attuned Goggles"] + _HEALER_PROF,
    "SHAMAN_ENH": ["Surestrike Goggles v2.0", "Surestrike Goggles v3.0", ("Figurine - Nightseye Panther", 72),
                   ("Figurine - Shadowsong Panther", 105)],
    "HUNTER": ["Surestrike Goggles v2.0", "Surestrike Goggles v3.0", ("Figurine - Nightseye Panther", 72),
               ("Figurine - Shadowsong Panther", 105)],}
PROFESSION_TBC["DEATHKNIGHT"] = PROFESSION_TBC["WARRIOR"]
PROFESSION_TBC["DEATHKNIGHT_TANK"] = PROFESSION_TBC["WARRIOR_PROT"]
PROFESSION_TBC["SHAMAN_ENH_DW"] = PROFESSION_TBC["SHAMAN_ENH"]
for _k in CURATED:
    CURATED[_k] = CURATED[_k] + PROFESSION_TBC.get(_k, PROFESSION_TBC.get(_k.split("_")[0], []))

# Gems, by spec profile: per socket colour (red, yellow, blue, meta), a list best first, each entry as in the
# consumables (a name, (name, note), a list of alternatives where the first open one shows, or a Cheaper pair).
# A hybrid gem goes under each colour it matches. The engine fills each socket with its colour's gem, or every
# socket with the best gem overall when the socket bonus isn't worth matching.
ROGUE_GEMS = {
    "red": [Cheaper("Delicate Crimson Spinel", "Delicate Living Ruby"), "Delicate Blood Garnet"],
    "yellow": [Cheaper("Glinting Pyrestone", "Glinting Noble Topaz"), "Glinting Flame Spessarite"],
    "blue": [Cheaper("Shifting Shadowsong Amethyst", "Shifting Nightseye"), "Shifting Shadow Draenite"],
    "meta": ["Relentless Earthstorm Diamond"],
}
PRIEST_HEAL_GEMS = {
    "red": [Cheaper("Teardrop Crimson Spinel", "Teardrop Living Ruby"), "Teardrop Blood Garnet"],
    "yellow": [Cheaper("Luminous Pyrestone", "Luminous Noble Topaz"), "Luminous Flame Spessarite"],
    "blue": [Cheaper("Royal Shadowsong Amethyst", "Royal Nightseye"), "Royal Shadow Draenite"],
    "meta": ["Insightful Earthstorm Diamond"],
}
# Shadow's hit cap is higher here (3.3.5's talents give less hit): the yellow gem brings hit
PRIEST_SHADOW_GEMS = {
    "red": [Cheaper("Runed Crimson Spinel", "Runed Living Ruby"), "Runed Blood Garnet"],
    "yellow": [Cheaper("Veiled Pyrestone", "Veiled Noble Topaz"), "Veiled Flame Spessarite"],
    "blue": [Cheaper("Glowing Shadowsong Amethyst", "Glowing Nightseye"), "Glowing Shadow Draenite"],
    "meta": ["Chaotic Skyfire Diamond"],
}
GEMS = {"ROGUE_SWORDS": ROGUE_GEMS, "ROGUE_DAGGERS": ROGUE_GEMS,
        "PRIEST_HEAL": PRIEST_HEAL_GEMS, "PRIEST_SHADOW": PRIEST_SHADOW_GEMS,
        # the same as Shadow's: spell power, hit while short of the cap, and Chaotic Skyfire Diamond
        "MAGE_ARCANE": PRIEST_SHADOW_GEMS, "MAGE_FIRE": PRIEST_SHADOW_GEMS, "MAGE_FROST": PRIEST_SHADOW_GEMS,
        "WARLOCK_SHADOW": PRIEST_SHADOW_GEMS, "WARLOCK_FIRE": PRIEST_SHADOW_GEMS,
        "DRUID_BALANCE": PRIEST_SHADOW_GEMS, "DRUID_RESTO": PRIEST_HEAL_GEMS, "DRUID_CAT": ROGUE_GEMS,
        "SHAMAN_ELE": PRIEST_SHADOW_GEMS, "SHAMAN_ENH": ROGUE_GEMS, "SHAMAN_ENH_DW": ROGUE_GEMS,
        "HUNTER_BM": ROGUE_GEMS, "HUNTER_MM": ROGUE_GEMS, "HUNTER_SV": ROGUE_GEMS,
        "DRUID_BEAR": {
            "red": [Cheaper("Delicate Crimson Spinel", "Delicate Living Ruby"), "Delicate Blood Garnet"],
            "yellow": [Cheaper("Glinting Pyrestone", "Glinting Noble Topaz"), "Glinting Flame Spessarite"],
            "blue": [Cheaper("Solid Empyrean Sapphire", "Solid Star of Elune"), "Solid Azure Moonstone"],
            "meta": ["Powerful Earthstorm Diamond"]},
        "PALADIN_HOLY": {
            "red": [Cheaper("Teardrop Crimson Spinel", "Teardrop Living Ruby"), "Teardrop Blood Garnet"],
            "yellow": [Cheaper("Brilliant Lionseye", "Brilliant Dawnstone"), "Brilliant Golden Draenite"],
            "blue": [Cheaper("Royal Shadowsong Amethyst", "Royal Nightseye"), "Royal Shadow Draenite"],
            "meta": ["Insightful Earthstorm Diamond"]},
        "PALADIN_PROT": {
            "red": [Cheaper("Subtle Crimson Spinel", "Subtle Living Ruby")],
            "yellow": [Cheaper("Thick Lionseye", "Thick Dawnstone"), "Thick Golden Draenite"],
            "blue": [Cheaper("Solid Empyrean Sapphire", "Solid Star of Elune"), "Solid Azure Moonstone"],
            "meta": ["Powerful Earthstorm Diamond"]},
        "PALADIN_RET": {
            "red": [Cheaper("Bold Crimson Spinel", "Bold Living Ruby"), "Bold Blood Garnet"],
            "yellow": [Cheaper("Inscribed Pyrestone", "Inscribed Noble Topaz"), "Inscribed Flame Spessarite"],
            "blue": [Cheaper("Sovereign Shadowsong Amethyst", "Sovereign Nightseye"), "Sovereign Shadow Draenite"],
            "meta": ["Relentless Earthstorm Diamond"]}}

# a trinket worn only for the pull: its use empowers your demon, then your usual trinkets go back on
# Restoration Shaman: Holy Paladin's mana-healer gems
GEMS["SHAMAN_RESTO"] = GEMS["PALADIN_HOLY"]
# Warriors: Retribution's strength gems; Protection's the paladin tank's
for _k in ("WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_FURY_TG"):
    GEMS[_k] = GEMS["PALADIN_RET"]
GEMS["WARRIOR_PROT"] = GEMS["PALADIN_PROT"]
# Death knights: a warrior's
for _k in ("DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY"):
    GEMS[_k] = GEMS["PALADIN_RET"]
GEMS["DEATHKNIGHT_TANK"] = GEMS["PALADIN_PROT"]

_BLACK_BOOK = ("The Black Book", "Razorgore the Untamed in Blackwing Lair. Wear it before the pull and use it on your demon, "
               "then put your usual trinkets back on.")
ROGUE_CONSUMABLES_TBC = [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"), "Spicy Hot Talbuk",
                         "Haste Potion", "Super Healing Potion", "Thistle Tea"]
CONSUMABLES = {
    "ROGUE_SWORDS": [("Instant Poison VII", "Put it on your main hand."), ("Deadly Poison VII", "Put it on your off hand, the faster weapon.")]
    + ROGUE_CONSUMABLES_TBC,
    "ROGUE_DAGGERS": [("Instant Poison VII", "Put it on your main hand."), ("Deadly Poison VII", "Put it on your off hand, the faster dagger.")]
    + ROGUE_CONSUMABLES_TBC,
    "PRIEST_HEAL": [Cheaper("Flask of Mighty Restoration", "Elixir of Healing Power"),
                    ("Elixir of Major Mageblood", "With Elixir of Healing Power, in place of the flask."),
                    ("Superior Mana Oil", "Put it on your weapon."), "Golden Fish Sticks", "Super Mana Potion",
                    ("Dark Rune", "Drops in Scholomance (its necromancers and dark summoners). Costs some health.")],
    "MAGE_ARCANE": [Cheaper("Flask of Blinding Light", "Adept's Elixir"),
                    ("Elixir of Draenic Wisdom", "With Adept's Elixir, in place of the flask."),
                    ("Superior Wizard Oil", "Put it on your weapon."), "Blackened Basilisk", "Destruction Potion",
                    "Super Mana Potion"],
    "MAGE_FIRE": [Cheaper("Flask of Pure Death", "Elixir of Major Firepower"),
                  ("Elixir of Draenic Wisdom", "With Elixir of Major Firepower, in place of the flask."),
                  ("Superior Wizard Oil", "Put it on your weapon."), "Blackened Basilisk", "Destruction Potion",
                  "Super Mana Potion"],
    "MAGE_FROST": [Cheaper("Flask of Pure Death", "Elixir of Major Frost Power"),
                   ("Elixir of Draenic Wisdom", "With Elixir of Major Frost Power, in place of the flask."),
                   ("Superior Wizard Oil", "Put it on your weapon."), "Blackened Basilisk", "Destruction Potion",
                   "Super Mana Potion"],
    "PALADIN_PROT": [Cheaper("Flask of Fortification", "Elixir of Major Defense"),
                     ("Superior Wizard Oil", "Put it on your weapon."), "Fisherman's Feast", "Ironshield Potion",
                     "Super Healing Potion"],
    "PALADIN_RET": [Cheaper("Flask of Relentless Assault", "Elixir of Major Strength"),
                    [("Adamantite Sharpening Stone", "Put it on your weapon."), ("Adamantite Weightstone", "Put it on your weapon.")], "Roasted Clefthoof", "Haste Potion",
                    "Super Healing Potion"],
    "PRIEST_SHADOW": [Cheaper("Flask of Pure Death", "Elixir of Major Shadow Power"),
                      ("Elixir of Draenic Wisdom", "With Elixir of Major Shadow Power, in place of the flask."),
                      ("Superior Wizard Oil", "Put it on your weapon."), "Crunchy Serpent", "Destruction Potion",
                      "Super Mana Potion"],
    "DRUID_BALANCE": [Cheaper("Flask of Blinding Light", "Adept's Elixir"),
                      ("Elixir of Draenic Wisdom", "With Adept's Elixir, in place of the flask."),
                      ("Superior Wizard Oil", "Put it on your weapon."), "Blackened Basilisk", "Destruction Potion",
                      "Super Mana Potion"],
    "DRUID_RESTO": [Cheaper("Flask of Mighty Restoration", "Elixir of Healing Power"),
                    ("Elixir of Major Mageblood", "With Elixir of Healing Power, in place of the flask."),
                    ("Superior Mana Oil", "Put it on your weapon."), "Golden Fish Sticks", "Super Mana Potion",
                    ("Dark Rune", "Drops in Scholomance (its necromancers and dark summoners). Costs some health.")],
    "DRUID_CAT": [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"), "Spicy Hot Talbuk", "Haste Potion",
                  "Super Healing Potion"],
    "DRUID_BEAR": [Cheaper("Flask of Fortification", "Elixir of Major Agility"), "Fisherman's Feast", "Ironshield Potion",
                   "Super Healing Potion"],
    # a Shaman's own weapon imbues (spells) in place of an oil or a stone
    "SHAMAN_ELE": [Cheaper("Flask of Blinding Light", "Adept's Elixir"),
                   ("Elixir of Draenic Wisdom", "With Adept's Elixir, in place of the flask."),
                   ("spell:25489", "Put it on your weapon."), "Blackened Basilisk", "Destruction Potion",
                   "Super Mana Potion"],
    "SHAMAN_RESTO": [Cheaper("Flask of Mighty Restoration", "Elixir of Healing Power"),
                     ("Elixir of Major Mageblood", "With Elixir of Healing Power, in place of the flask."),
                     ("spell:51993", "Put it on your weapon."), "Golden Fish Sticks", "Super Mana Potion",
                     ("Dark Rune", "Drops in Scholomance (its necromancers and dark summoners). Costs some health.")],
    "SHAMAN_ENH": [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"),
                   ("spell:25505", "Put it on your weapon."), "Roasted Clefthoof", "Haste Potion",
                   "Super Mana Potion", "Super Healing Potion"],
    "SHAMAN_ENH_DW": [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"),
                      ("spell:25505", "Put it on your main hand."), ("spell:25489", "Put it on your off hand."),
                      "Roasted Clefthoof", "Haste Potion", "Super Mana Potion", "Super Healing Potion"],
    "HUNTER": [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"),
               # ammo: the best open at your stage (Alliance and Horde each see their own of Felbane Slugs and
               # Hellfire Shot)
               ["Timeless Arrow", "Warden's Arrow", "Halaani Razorshaft", "Blackflight Arrow"],
               ["Timeless Shell", "Felbane Slugs", "Hellfire Shot", "Halaani Grimshot", "Ironbite Shell"],
               "Warp Burger",
               ("Kibler's Bits", "Feed it to your pet: 20 Strength and Stamina for an hour. Its recipe comes in the "
                                 "Barrel of Fish and Crate of Meat from The Rokk's daily cooking quests in Lower City, "
                                 "Shattrath."),
               "Haste Potion", "Super Mana Potion"],
    # a Warlock's own stone in place of the oil (made with Create Spellstone or Create Firestone)
    "WARLOCK_SHADOW": [Cheaper("Flask of Pure Death", "Elixir of Major Shadow Power"),
                       ("Elixir of Draenic Wisdom", "With Elixir of Major Shadow Power, in place of the flask."),
                       ("Master Spellstone", "Make it with Create Spellstone and put it on your weapon."),
                       "Blackened Basilisk", "Destruction Potion", "Super Mana Potion", _BLACK_BOOK],
    "WARLOCK_FIRE": [Cheaper("Flask of Pure Death", "Elixir of Major Firepower"),
                     ("Elixir of Draenic Wisdom", "With Elixir of Major Firepower, in place of the flask."),
                     ("Master Firestone", "Make it with Create Firestone and put it on your weapon."),
                     "Blackened Basilisk", "Destruction Potion", "Super Mana Potion", _BLACK_BOOK],
}
CONSUMABLES["PALADIN_HOLY"] = CONSUMABLES["PRIEST_HEAL"]
# Warriors: Retribution's, and the paladin tank's with a sharpening stone in place of the wizard oil
for _k in ("WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_FURY_TG"):
    CONSUMABLES[_k] = CONSUMABLES["PALADIN_RET"]
CONSUMABLES["WARRIOR_PROT"] = [Cheaper("Flask of Fortification", "Elixir of Major Defense"),
                               [("Adamantite Sharpening Stone", "Put it on your weapon."), ("Adamantite Weightstone", "Put it on your weapon.")], "Fisherman's Feast",
                               "Ironshield Potion", "Super Healing Potion"]
# Death knights: a warrior's
for _k in ("DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY"):
    CONSUMABLES[_k] = CONSUMABLES["PALADIN_RET"]
CONSUMABLES["DEATHKNIGHT_TANK"] = CONSUMABLES["WARRIOR_PROT"]
for _k in ("HUNTER_BM", "HUNTER_MM", "HUNTER_SV"):
    CONSUMABLES[_k] = CONSUMABLES["HUNTER"]
del CONSUMABLES["HUNTER"]
PROFESSION_CONSUMABLES = {}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {
    "The Lurker Below": ("summoned", "Fished up from the Strange Pool on the platforms in Serpentshrine Cavern's middle: "
                                     "someone with Fishing casts into it until he bites."),
    "Yor": ("summoned", "Heroic Mana-Tombs only: freed from Nexus-Prince Shaffar's stasis chamber with Shaffar's Stasis "
                        "Chamber Key (a Consortium quest at Revered, from Image of Commander Ameer) or The Eye of "
                        "Haramad (at Exalted)."),
}
ENCHANT_PROCS = {}
