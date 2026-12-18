"""Hand-picked Wrath of the Lich King lists, by spec profile, in curated.py's formats: best-in-slot items and key
upgrades, consumables, gems, notes. A class shows its Wrath list once it has one here (gen.py wotlk writes
G.wotlkReady)."""
from curated import Cheaper, consumable_options  # noqa: F401 (shared formats)

# Rogue: Warcraft Tavern's Wrath sets for Combat and Assassination, from the first dungeons (fresh 80) through
# each tier (Naxxramas, Ulduar, the Trial of the Crusader, Icecrown Citadel, the Ruby Sanctum). The armour and
# jewellery are the two specs' shared picks; the weapons are each spec's. Tier 9 comes as VanCleef's (Alliance) and
# Garona's (Horde): each side sees its own. Trinkets carry a value for what their procs add (in the profile's
# attack power): a hand-picked item is worth at least that.
ROGUE_COMMON_WOTLK = [
    # head
    "Weakness Spectralizers", "Mask of the Watcher", "Titan-Forged Leather Helm of Triumph",
    "Heroes' Bonescythe Helmet", "Valorous Bonescythe Helmet", "Hood of the Exodus", "Cover of Silence",
    "Mimiron's Flight Goggles", "Valorous Terrorblade Helmet", "Conqueror's Terrorblade Helmet", "Garona's Guise",
    "Guise of the Midgard Serpent", "Mask of Distant Memory", "Helm of the Vast Legions", "Frayed Scoundrel's Cap",
    "VanCleef's Helmet of Conquest", "Garona's Helmet of Conquest", "VanCleef's Helmet of Triumph",
    "Garona's Helmet of Triumph", "Bloodfang Hood", "Hood of Lethal Intent", "Mask of Lethal Intent",
    "Shadowblade Helmet", "Sanctified Shadowblade Helmet", "Geistlord's Punishment Sack", "Discarded Bag of Entrails",
    # neck
    "Pendant of the Outcast Hero", "Titanium Impact Choker", "Necklace of Arcane Spheres", "Choker of the Abyss",
    "Ancient Pendant of Arathor", "Pendant of the Dragonsworn", "Gem of Imprisoned Vassals", "Broach of the Wailing Night",
    "Favor of the Dragon Queen", "Icy Blast Amulet", "Pendulum of Infinity", "Seed of Budding Carnage", "Nymph Heart Charm",
    "Charge of the Demon Lord", "Charge of the Eredar", "Collar of Ceaseless Torment", "Collar of Unending Torment",
    "Sparkling Onyxia Tooth Pendant", "Barbed Ymirheim Choker", "Sindragosa's Cruel Claw", "Rimetooth Pendant",
    "Precious's Putrid Collar", "Wodin's Lucky Necklace", "Baltharus' Gift",
    # shoulders
    "Trollwoven Spaulders", "Valorous Bonescythe Pauldrons", "Spaulders of Egotism",
    "Concealment Shoulderpads", "Heroes' Bonescythe Pauldrons", "Spaulders of Resumed Battle",
    "Valorous Terrorblade Pauldrons", "Conqueror's Terrorblade Pauldrons", "Shoulderpads of the Intruder",
    "Shoulderpads of the Monolith", "Treacherous Shoulderpads", "Shoulderpads of the Infamous Knave",
    "VanCleef's Pauldrons of Conquest", "Garona's Pauldrons of Conquest", "VanCleef's Pauldrons of Triumph",
    "Garona's Pauldrons of Triumph", "Spaulders of the Snow Bandit", "Shoulderpads of the Snow Bandit",
    "Spaulders of Black Betrayal", "Bewildering Shoulderpads", "Shadowblade Pauldrons", "Sanctified Shadowblade Pauldrons",
    "Cultist's Bloodsoaked Spaulders", "Skinned Whelp Shoulders",
    # back
    "Ice Striker's Cloak", "Shroud of Reverberation", "Cloak of the Gushing Wound", "Drape of the Deadly Foe",
    "Aged Winter Cloak", "Hammerhead Sharkskin Cloak", "Cloak of Mastery", "Cloak of Darkening",
    "Drape of the Faceless General", "Winter's Frigid Embrace", "Shawl of the Shattered Giant", "Drape of Icy Intent",
    "Drape of the Lithe", "Accursed Crawling Cape", "Vereesa's Dexterity", "Sylvanas' Cunning",
    "Cloak of the Silver Covenant", "Cloak of Serrated Blades", "Drape of the Untamed Predator",
    "Cloak of the Untamed Predator", "Shadowvault Slayer's Cloak", "Recovered Scarlet Onslaught Cape",
    "Shawl of Nerubian Silk",
    # chest
    "Heroes' Bonescythe Breastplate", "Valorous Bonescythe Breastplate", "Chestguard of the Recluse",
    "Tunic of Indulgence", "Chestpiece of Suspicion", "Tunic of the Limber Stalker", "Blade-Scarred Tunic",
    "Tunic of Dislocation", "Valorous Terrorblade Breastplate", "Conqueror's Terrorblade Breastplate",
    "Embrace of the Gladiator", "Winter's Icy Embrace", "VanCleef's Breastplate of Conquest",
    "Garona's Breastplate of Conquest", "VanCleef's Breastplate of Triumph", "Garona's Breastplate of Triumph",
    "Cuirass of Calamitous Fate", "Vest of Calamitous Fate", "Armor of Shifting Shadows", "Vest of Shifting Shadows",
    "Knightbane Carapace", "Choking Hauberk", "Blackened Geist Ribs", "Ikfirus's Sack of Wonder", "Shadow Seeker's Tunic",
    "Chestguard of the Frigid Noose", "Shadowblade Breastplate", "Sanctified Shadowblade Breastplate", "Gloaming Sark",
    # wrists
    "Advanced Tooled-Leather Bands", "Wristwraps of the Cutthroat", "Sinner's Bindings", "Thrusting Bands",
    "Fluxing Energy Coils", "Armbands of the Wary Lookout", "Cuffs of Dark Shadows", "Dragonfriend Bracers",
    "Solar Bindings", "Mechanist's Bindings", "Bracers of Dark Determination", "Armbands of Dark Determination",
    "Bracers of Swift Death", "Chewed Leather Wristguards", "Toskk's Maximized Wristguards",
    "Vambraces of the Frost Wyrm Queen", "Umbrage Armbands",
    # hands
    "Heroes' Bonescythe Gauntlets", "Valorous Bonescythe Gauntlets", "Gloves of the Blind Stalker",
    "Frosted Adroit Handguards", "Gloves of Fast Reactions", "Gloves of the Endless Dark", "Valorous Terrorblade Gauntlets",
    "Gloves of Smoldering Touch", "Gloves of the Argent Fanatic", "Rapid Attack Gloves", "Carpal Tunnelers",
    "Conqueror's Terrorblade Gauntlets", "Gloves of the Stonereaper", "VanCleef's Gauntlets of Conquest",
    "Garona's Gauntlets of Conquest", "VanCleef's Gauntlets of Triumph", "Garona's Gauntlets of Triumph",
    "Gloves of the Silver Assassin", "Sunreaver Assassin's Gloves", "Aldriana's Gloves of Secrecy", "Scourge Stranglers",
    "Shadowblade Gauntlets", "Sanctified Shadowblade Gauntlets", "Cat Burglar's Grips",
    # waist
    "Trollwoven Girdle", "Sharp-Barbed Leather Belt", "Death-warmed Belt", "Belt of the Twilight Assassin",
    "Stalk-Skin Belt", "Belt of the Tortured", "Soul-Devouring Cinch", "Nimble Climber's Belt", "Belt of Fierce Competition",
    "Blistered Belt of Decay", "Waistguard of the Creator", "Relic Hunter's Cord", "Flayer's Black Belt",
    "Belt of the Merciless Killer", "Belt of the Pitiless Killer", "Astrylian's Sutured Cinch", "Vengeful Noose",
    "Soulthief's Braided Belt",
    # legs
    "Heroes' Bonescythe Legplates", "Valorous Bonescythe Legplates", "Leggings of Wavering Shadow",
    "Leggings of the Honored", "Infectious Skitterer Leggings", "Leggings of Fleeting Moments",
    "Valorous Terrorblade Legplates", "Leggings of Swift Reflexes", "Leggings of Brazen Trespass", "Gored Hide Legguards",
    "Leggings of Discord", "Legguards of Cunning Deception", "Conqueror's Terrorblade Legplates", "Proto-hide Leggings",
    "VanCleef's Legplates of Conquest", "Garona's Legplates of Conquest", "VanCleef's Legplates of Triumph",
    "Garona's Legplates of Triumph", "Leggings of the Broken Beast", "Legwraps of the Broken Beast", "Bladeborn Leggings",
    "Fleshwerk Leggings", "Shaggy Wyrmleather Leggings", "Gangrenous Leggings", "Plague-Soaked Leather Leggings",
    "Ivory-Inlaid Leggings", "Shadowblade Legplates", "Sanctified Shadowblade Legplates",
    # feet
    "Footpads of Silence", "Dawnwalkers", "Footwraps of Vile Deceit", "Boots of Captain Ellis", "Treads of the Invader",
    "Boots of the Worshiper", "Treads of Dismal Fortune", "Flamestalker Boots", "Runed Ironhide Boots",
    "Treads of the Icewalker", "Icewalker Treads", "Acidmaw Boots", "Acidmaw Treads", "Blighted Leather Footpads",
    "Frostbitten Fur Boots", "Taldaram's Soft Slippers", "Footpads of Impending Death",
    # rings
    "Surge Needle Ring", "Strong-Handed Ring", "Ring of Invincibility", "Inscribed Band of the Kirin Tor",
    "Greatring of Collision", "Loop of the Agile", "Band of Lights", "Band of Draconic Guile", "Sealing Ring of Grobbulus",
    "Uruka's Band of Zeal", "Brann's Signet Ring", "Brann's Sealing Ring", "Metallic Loop of the Sufferer",
    "Godbane Signet", "Ring of Callous Aggression", "Band of Callous Aggression", "Planestalker Signet",
    "Planestalker Band", "Runed Band of the Kirin Tor", "Etched Band of the Kirin Tor", "Band of Stained Souls",
    "Ring of Carnelian and Bone", "Ashen Band of Vengeance", "Ashen Band of Greater Vengeance",
    "Ashen Band of Unmatched Vengeance", "Ashen Band of Endless Vengeance", "Frostbrood Sapphire Ring",
    "Band of the Bone Colossus", "Seal of Many Mouths", "Saurfang's Cold-Forged Band", "Seal of the Twilight Queen",
    "Signet of Twilight",
    # trinkets (proc and use effects the stats don't show: values)
    ("Darkmoon Card: Greatness", 240), ("Mirror of Truth", 270), ("Grim Toll", 300), ("Loatheb's Shadow", 210),
    ("Sphere of Red Dragon's Blood", 220), ("Mark of Norgannon", 250), ("Fury of the Five Flights", 250),
    ("Mjolnir Runestone", 360), ("Dark Matter", 300), ("Comet's Trail", 330), ("Pyrite Infuser", 320),
    ("Blood of the Old God", 380), ("Wrathstone", 290), ("Banner of Victory", 280), ("Mark of Supremacy", 300),
    ("Victor's Call", 250), ("Vengeance of the Forsaken", 250), ("Death's Verdict", 520), ("Death's Choice", 520),
    ("Needle-Encrusted Scorpion", 340), ("Herkuml War Token", 400), ("Whispering Fanged Skull", 470),
    ("Tiny Abomination in a Jar", 450), ("Deathbringer's Will", 600), ("Sharpened Twilight Scale", 620),
    # ranged
    "Nesingwary 4000", "Nerubian Conquerer", "Accursed Bow of the Elite", "Envoy of Mortality",
    "Arrowsong", "Twirling Blades", "Deliverance", "Golemheart Longbow", "True-aim Long Rifle", "Rifle of the Platinum Guard",
    "Skyforge Crossbow", "Giant's Bane", "Siren's Cry", "Magnetized Projectile Emitter", "BRK-1000", "Fezzik's Autocannon",
    "Talonstrike", "Death's Head Crossbow", "The Diplomat", "Widebarrel Flintlock", "Rhok'shalla, the Shadow's Bane",
    "Frenzystrike Longbow", "Baelgun's Heavy Crossbow", "Darkmaw Crossbow", "Felglacier Bolter", "Papa's Brand New Knife",
    "Crypt Fiend Slayer", "Rimebane Rifle", "Fal'inrush, Defender of Quel'thalas", "Windrunner's Heartseeker",
    "Stakethrower", "Njorndar Bone Bow", "Gluth's Fetching Knife",
]
# Combat: a slow main hand (axe or sword with Hack and Slash, a fist weapon or dagger with Close Quarters Combat, a
# mace) and a quicker off hand
ROGUE_COMBAT_WEAPONS_WOTLK = [
    "Calamity's Grasp", "Webbed Death", "Silent Crusader", "Angry Dread", "Golden Saronite Dragon", "The Masticator",
    "Insanity's Grip", "Caress of Insanity", "Bladetwister", "Delirium's Touch", "Fang of Oblivion",
    "Stormpike Cleaver", "Hellscream Slicer", "Lionhead Slasher", "Blood Fury", "Serilas, Blood Blade of Invar One-Arm",
    "Aledar's Battlestar", "Kel'Thuzad's Reach", "Torment of the Banished", "Combatant's Bootblade", "Kingsbane",
    "Void Sabre", "Rune-Etched Nightblade", "Hailstorm", "Omen of Ruin", "The Lion's Maw", "Frostblade Hatchet",
    "Westfall Saber", "Forsaken Bonecarver", "The Spinebreaker", "The Facebreaker", "Steel Bladebreaker",
    "Stygian Bladebreaker", "Remorseless", "Cudgel of the Damned", "Quel'Delar, Cunning of the Shadows", "Nighttime",
    "Seven-Fingered Claws", "Ghoulslicer", "Hate-Forged Cleaver", "Unsharpened Ice Razor", "Krick's Beetle Stabber",
    "Havoc's Call, Blade of Lordaeron Kings", "Bloodvenom Blade", "Frost Giant's Cleaver", "Soulbreaker",
    "Pugius, Fist of Defiance", "Abomination Knuckles", "Scourgeborne Waraxe", "Bone Warden's Splitter", "Lungbreaker",
    "Flesh-Carving Scalpel", "Splintershard",
]
# Assassination: daggers in both hands (Mutilate). Heaven's Fall, Kryss of a Thousand Lies (the guide's last off
# hand) carries an off-hand value of its own, so the main hand stays Lungbreaker.
ROGUE_ASSASSINATION_WEAPONS_WOTLK = [
    "Anarchy", "Librarian's Paper Cutter", "The Fleshshaper", "Webbed Death", "Sinister Revenge", "Bladetwister",
    "Combatant's Bootblade", "Fang of Oblivion", "Perilous Bite", "Golem-Shard Sticker", "Kingsbane", "Omen of Ruin",
    "Black Knight's Rondel", "Knife of Incision", "Steel Bladebreaker", "Stygian Bladebreaker", "Dirk of the Night Watch",
    "Orcish Deathblade", "Twin Spike", "Gouge of the Frigid Heart", "Unsharpened Ice Razor", "Krick's Beetle Stabber",
    "Blood Weeper", "Heartshiver", "Lungbreaker", "Flesh-Carving Scalpel", "Rib Spreader", "Heartpierce", "Bloodsipper", "Heaven's Fall, Kryss of a Thousand Lies",
]


def _floors(lst, values):
    """A list with these items' values set (name: value, or (value, off-hand value) for a weapon whose guide pick is
    for the off hand): the guide's pick for its stage, where the stats alone put something else first (a tier
    piece's set bonus, hit or expertise past what the guide counts)."""
    def name(e):
        return e if isinstance(e, str) else e[0]
    missing = set(values) - {name(e) for e in lst}
    assert not missing, missing
    out = []
    for e in lst:
        v = values.get(name(e))
        out.append(e if v is None else ((name(e),) + (tuple(v) if isinstance(v, tuple) else (v,))))
    return out


# The guide's picks per stage, against the values the harness gives their rivals (shown at each stage's level 80):
ROGUE_FLOORS_WOTLK = {
    # stage 13 (Naxxramas): the Tier 7 shoulders (four-piece), Wristwraps of the Cutthroat (60 Emblems of Valor),
    # Stalk-Skin Belt
    "Valorous Bonescythe Pauldrons": 410, "Wristwraps of the Cutthroat": 330, "Stalk-Skin Belt": 405,
    # stage 14 (Ulduar): Tier 8 (its four-piece empowers Rupture), Pendulum of Infinity, Soul-Devouring Cinch,
    # Legguards of Cunning Deception, Footpads of Silence, Loop of the Agile and Brann's Signet Ring, Comet's Trail
    # and Mjolnir Runestone, Twirling Blades
    "Conqueror's Terrorblade Pauldrons": 480, "Conqueror's Terrorblade Breastplate": 595,
    "Conqueror's Terrorblade Gauntlets": 470, "Pendulum of Infinity": 345, "Soul-Devouring Cinch": 480,
    "Legguards of Cunning Deception": 560, "Footpads of Silence": 425, "Loop of the Agile": 345,
    "Brann's Signet Ring": 345, "Twirling Blades": 295,
    # stage 16 (Icecrown Citadel): the Tier 10 helmet (two- and four-piece), the Ashen Verdict's ring and
    # Frostbrood Sapphire Ring, Whispering Fanged Skull
    "Sanctified Shadowblade Helmet": 890, "Ashen Band of Endless Vengeance": 595, "Frostbrood Sapphire Ring": 520,
}
# Each spec's own final picks, where the two specs differ: Warcraft Tavern's last-phase lists (Icy Veins' as a
# check; where they differ, Warcraft Tavern's, as everywhere else in Gear Guide):
# Combat: Vereesa's Dexterity or Sylvanas' Cunning, Umbrage Armbands, Gangrenous Leggings, the Ashen Verdict's ring
# with Frostbrood Sapphire Ring; Scourgeborne Waraxe in the off hand
ROGUE_COMBAT_FLOORS_WOTLK = {"Vereesa's Dexterity": 535, "Sylvanas' Cunning": 535, "Gangrenous Leggings": 890,
                             "Frostbrood Sapphire Ring": 530}
# Assassination: Sindragosa's Cruel Claw, Shadowvault Slayer's Cloak, Astrylian's Sutured Cinch, the Tier 10 legs,
# Umbrage Armbands, the Ashen Verdict's ring with Signet of Twilight; Heaven's Fall, Kryss of a Thousand Lies in the
# off hand
ROGUE_ASSASSINATION_FLOORS_WOTLK = {"Sindragosa's Cruel Claw": 455, "Shadowvault Slayer's Cloak": 455,
                                   "Astrylian's Sutured Cinch": 572, "Sanctified Shadowblade Legplates": 855,
                                   "Signet of Twilight": 525}
ROGUE_TRINKETS_WOTLK = {"Comet's Trail": 390, "Mjolnir Runestone": 380, "Blood of the Old God": 350,
                        "Whispering Fanged Skull": 530}
_ROGUE_COMMON_FLOORS = dict(ROGUE_FLOORS_WOTLK, **ROGUE_TRINKETS_WOTLK)
# Assassination's main hands: the Bladebreaker at stage 15, Lungbreaker at 16 (a floor is the main hand's worth;
# off hand, it counts as much less as off-hand damage is, so the guide's off hands stay there)
ROGUE_ASSASSINATION_WEAPONS_WOTLK = _floors(ROGUE_ASSASSINATION_WEAPONS_WOTLK,
                                            {"Steel Bladebreaker": 900, "Stygian Bladebreaker": 900, "Lungbreaker": 1000})
CURATED = {
    "ROGUE_SWORDS": _floors(ROGUE_COMMON_WOTLK, dict(_ROGUE_COMMON_FLOORS, **ROGUE_COMBAT_FLOORS_WOTLK))
    + _floors(ROGUE_COMBAT_WEAPONS_WOTLK, {"Scourgeborne Waraxe": (0, 980)}),
    "ROGUE_DAGGERS": _floors(ROGUE_COMMON_WOTLK, dict(_ROGUE_COMMON_FLOORS, **ROGUE_ASSASSINATION_FLOORS_WOTLK))
    + _floors(ROGUE_ASSASSINATION_WEAPONS_WOTLK, {"Heaven's Fall, Kryss of a Thousand Lies": (0, 745)}),
}
PROFESSION_WOTLK = {}
# Gems, Warcraft Tavern's: Combat's armor penetration (Fractured) in red, Assassination's attack power (Bright);
# yellow for attack power and hit (Pristine); one Tear in a blue socket for the meta gem. A jewelcrafter's Dragon's
# Eye first; then the epic gem (the realm sells them from stage 15) with the rare one beside it as the cheaper choice.
_ROGUE_GEMS = {
    "yellow": [Cheaper("Pristine Ametrine", "Pristine Monarch Topaz")],
    "blue": [Cheaper("Nightmare Tear", "Enchanted Tear")],
    "meta": ["Relentless Earthsiege Diamond"],
}
GEMS = {
    "ROGUE_SWORDS": dict(_ROGUE_GEMS, red=["Fractured Dragon's Eye", Cheaper("Fractured Cardinal Ruby", "Fractured Scarlet Ruby")]),
    "ROGUE_DAGGERS": dict(_ROGUE_GEMS, red=["Bright Dragon's Eye", Cheaper("Bright Cardinal Ruby", "Bright Scarlet Ruby")]),
}
# Consumables, Warcraft Tavern's: poisons by hand, Flask of Endless Rage (Elixir of Mighty Agility the cheaper
# choice), food (Combat's armor penetration until its cap, else attack power; Fish Feast feeds the group), Potion of
# Speed, Thistle Tea, and a healing potion
_ROGUE_COMMON = [Cheaper("Flask of Endless Rage", "Elixir of Mighty Agility"), "Potion of Speed", "Runic Healing Potion",
                 "Thistle Tea"]
CONSUMABLES = {
    "ROGUE_SWORDS": [("Instant Poison IX", "Put it on your main hand."), ("Deadly Poison IX", "Put it on your off hand.")]
    + _ROGUE_COMMON[:1] + [Cheaper(("Hearty Rhino", "Armor penetration: until you reach its cap, then Fish Feast."),
                                   ("Fish Feast", "Attack power, for your whole group: any cook makes it."))] + _ROGUE_COMMON[1:],
    "ROGUE_DAGGERS": [("Instant Poison IX", "Put it on your main hand."), ("Deadly Poison IX", "Put it on your off hand.")]
    + _ROGUE_COMMON[:1] + [Cheaper(("Fish Feast", "Attack power, for your whole group: any cook makes it."),
                                   "Poached Northern Sculpin")] + _ROGUE_COMMON[1:],
}
PROFESSION_CONSUMABLES = {}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {}
ENCHANT_PROCS = {}
# Bosses a script brings in that simply turn up as the encounter goes (no note needed): the Trials' bosses, Halls
# of Reflection's, Onyxia, Yogg-Saron, Sindragosa and Tyrannus
EVENT_BOSSES = {
    "Icehowl", "Lord Jaraxxus", "Eydis Darkbane", "Fjola Lightbane", "Anub'arak", "The Black Knight",
    "Falric", "Marwyn", "Onyxia", "Yogg-Saron", "Sindragosa", "Scourgelord Tyrannus",
}
