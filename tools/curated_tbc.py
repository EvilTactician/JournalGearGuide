"""Hand-picked The Burning Crusade lists, by spec profile, in curated.py's formats: best-in-slot items and key upgrades,
consumables, gems, notes. A class shows its TBC list once it has one here (gen.py tbc writes G.tbcReady)."""
from curated import Cheaper, consumable_options  # noqa: F401 (shared formats)


ROGUE_COMMON_TBC = [
    # head
    "Wastewalker Helm", "Netherblade Facemask", "Deathmantle Helm", "Slayer's Helm",
    # neck
    "Choker of Vile Intent", "Telonicus's Pendant of Mayhem", "Pendant of the Perilous", "Clutch of Demise",
    # shoulders
    "Netherblade Shoulderpads", "Deathmantle Shoulderpads", "Slayer's Shoulderpads",
    # back
    "Vengeance Wrap", "Drape of the Dark Reavers", "Thalassian Wildercloak", "Shadowmoon Destroyer's Drape",
    # chest
    "Primalstrike Vest", "Netherblade Chestpiece", "Deathmantle Chestguard", "Slayer's Chestguard", "Harness of Carnal Instinct",
    # wrist
    "Nightfall Wristguards", "Primalstrike Bracers", "Bracers of Maliciousness", "Swiftstrike Bracers",
    # hands
    "Wastewalker Gloves", "Netherblade Gloves", "Deathmantle Handguards", "Slayer's Handguards", "Shadowed Gauntlets of Paroxysm",
    # waist
    "Primalstrike Belt", "Girdle of the Deathdealer", "Belt of One-Hundred Deaths", "Belt of Deep Shadow",
    # legs
    "Skulker's Greaves", "Netherblade Breeches", "Deathmantle Legguards", "Slayer's Legguards", "Leggings of the Immortal Night",
    # feet
    "Edgewalker Longboots", "Fel Leather Boots", "Shadowmaster's Boots",
    # rings
    "Ring of the Shadow Deeps", "Shapeshifter's Signet", "Garona's Signet Ring", "Ring of a Thousand Marks",
    "Band of the Ranger-General", "Ring of Lethality", "Ring of Deceitful Intent", "Hard Khorium Band",
    # trinkets (proc and use effects the stats don't show: values)
    ("Bloodlust Brooch", 80), ("Hourglass of the Unraveller", 75), ("Abacus of Violent Odds", 70),
    ("Dragonspine Trophy", 115), ("Warp-Spring Coil", 105), ("Tsunami Talisman", 100), ("Berserker's Call", 95),
    ("Shard of Contempt", 125),
    # ranged
    "Sunfury Bow of the Phoenix", "Serpent Spine Longbow", "Bristleblitz Striker",
]
ROGUE_SWORDS_TBC = ["Gladiator's Slicer", "Dragonmaw", "Latro's Shifting Sword", "Talon of Azshara", "Merciless Gladiator's Slicer",
          "Warglaive of Azzinoth", "Hand of the Deceiver", "The Bladefist", "Blinkstrike", "Fang of the Leviathan"]
ROGUE_DAGGERS_TBC = ["Gladiator's Shanker", "The Night Blade", "Malchazeen", "Merciless Gladiator's Shanker",
           "Fang of Vashj", "Crux of the Apocalypse", "Shiv of Exsanguination", "Blade of Savagery"]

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
BOSS_NOTES = {}
ENCHANT_PROCS = {}
