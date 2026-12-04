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

CURATED = {
    "ROGUE_SWORDS": ROGUE_COMMON_TBC + ROGUE_SWORDS_TBC,
    "ROGUE_DAGGERS": ROGUE_COMMON_TBC + ROGUE_DAGGERS_TBC,
}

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
GEMS = {"ROGUE_SWORDS": ROGUE_GEMS, "ROGUE_DAGGERS": ROGUE_GEMS}

ROGUE_CONSUMABLES_TBC = [Cheaper("Flask of Relentless Assault", "Elixir of Major Agility"), "Spicy Hot Talbuk",
                         "Haste Potion", "Super Healing Potion", "Thistle Tea"]
CONSUMABLES = {
    "ROGUE_SWORDS": [("Instant Poison VII", "Put it on your main hand."), ("Deadly Poison VII", "Put it on your off hand, the faster weapon.")]
    + ROGUE_CONSUMABLES_TBC,
    "ROGUE_DAGGERS": [("Instant Poison VII", "Put it on your main hand."), ("Deadly Poison VII", "Put it on your off hand, the faster dagger.")]
    + ROGUE_CONSUMABLES_TBC,
}
PROFESSION_CONSUMABLES = {}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {
    "Yor": ("summoned", "Heroic Mana-Tombs only: freed from Nexus-Prince Shaffar's stasis chamber with Shaffar's Stasis "
                        "Chamber Key (a Consortium quest at Revered, from Image of Commander Ameer) or The Eye of "
                        "Haramad (at Exalted)."),
}
ENCHANT_PROCS = {}
