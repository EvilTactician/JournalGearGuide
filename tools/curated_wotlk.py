"""Hand-picked Wrath of the Lich King lists, by spec profile, in curated.py's formats: best-in-slot items and key
upgrades, consumables, gems, notes. A class shows its Wrath list once it has one here (gen.py wotlk writes
G.wotlkReady)."""
import re
from curated import Cheaper, Feast, consumable_options  # noqa: F401 (shared formats)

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
        return e if isinstance(e, (str, int)) else e[0]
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
# Priest: Warcraft Tavern's Wrath sets for Discipline, Holy and Shadow, from the first dungeons (fresh 80) through
# each tier. Discipline and Holy wear the same cloth and share one list (their picks differ by their stats and the
# values below); Shadow has its own. Tier 9 comes as Velen's (Alliance) and Zabra's (Horde), the Trial of the Grand
# Crusader's pieces in two names too: each side sees its own.
PRIEST_HEAL_COMMON_WOTLK = [
    # head
    "Crown of Unbridled Magic", "Hood of Rationality", "Valorous Crown of Faith", "Heroes' Crown of Faith", "Cowl of Vanity",
    "Enamored Cowl", "Cowl of Winged Fear", "Valorous Cowl of Sanctification", "Conqueror's Cowl of Sanctification",
    "Crown of Luminescence", "Cowl of Dark Whispers", "Velen's Cowl of Triumph", "Zabra's Cowl of Triumph",
    "Aurora of Transcendence", "Sightless Crown of Ulmaas", "Gaze of the Unknown", "Tattered Glacial-Woven Hood",
    "Crimson Acolyte Hood", "Sanctified Crimson Acolyte Hood", "Corp'rethar Ceremonial Crown", "Cowl of Malefic Repose",
    "Thaumaturge's Crackling Cowl",
    # neck
    "Lattice Choker of Light", "Wyrmrest Necklace of Power", "Titanium Spellshock Necklace", "Torque of the Red Dragonflight",
    "Necklace of the Glittering Chamber", "Bone-Linked Amulet", "Life-Binder's Locket", "Chains of Adoration",
    "Charm of Meticulous Timing", "Pendant of the Shallow Grave", "Pendant of the Somber Witness",
    "Pendant of the Piercing Glare", "Sapphire Amulet of Renewal", "Watchful Eye of Fate", "Wail of the Val'kyr",
    "Cry of the Val'kyr", "Amulet of Binding Elements", "Pendant of Binding Elements", "Blood Queen's Crimson Choker",
    "Love's Prisoner", "Arcane Loops of Anger", "Bone Sentinel's Amulet", "Soulcleave Pendant", "Holiday's Grace",
    # shoulders
    "Dark Runic Mantle", "Valorous Shoulderpads of Faith", "Heroes' Shoulderpads of Faith", "Miasma Mantle",
    "Mantle of the Extensive Mind", "Mantle of Dissemination", "Sympathetic Amice", "Iceshear Mantle",
    "Valorous Shoulderpads of Sanctification", "Conqueror's Shoulderpads of Sanctification",
    "Amice of Inconceivable Horror", "Mantle of the Unknowing", "Mantle of Wavering Calm",
    "Velen's Shoulderpads of Triumph", "Zabra's Shoulderpads of Triumph", "Pauldrons of Revered Mortality",
    "Mantle of Revered Mortality", "Stiffened Corpse Shoulderpads", "Mantle of Tattered Feathers",
    "Very Fashionable Shoulders", "Frayed Abomination Stitching Shoulders", "Crimson Acolyte Shoulderpads",
    "Sanctified Crimson Acolyte Shoulderpads", "Bloodstained Surgeon's Shoulderguards",
    # back
    "Deathchill Cloak", "Pennant Cloak", "Cloak of Kea Feathers", "Cloak of the Dying", "Disguise of the Kumiho",
    "Wispcloak", "Cape of the Unworthy Wizard", "Drape of the Messenger", "Cloak of the Dormant Blaze",
    "Shawl of the Caretaker", "Drape of the Sullen Goddess", "Sunglimmer Cloak", "Sunglimmer Drape",
    "Drape of Mortal Downfall", "Maiden's Favor", "Maiden's Adoration", "Jaina's Radiance", "Aethas' Intensity",
    "Bolvar's Devotion", "Lady Liadrin's Conviction", "Drape of Bitter Incantation", "Drape of the Sunreavers",
    "Shawl of Fervent Crusader", "Shawl of the Devout Crusader", "Drape of the Violet Tower", "Cloak of Displacement",
    "Shroud of Displacement", "Shawl of the Refreshing Winds", "Drape of the Refreshing Winds",
    "Cloak of the Fallen Cardinal", "Greatcloak of the Turned Champion", "Frostbinder's Shredded Cape",
    "Cloak of Burning Dusk",
    # chest
    "Robes of Crackling Flame", "Heroes' Robe of Faith", "Valorous Robe of Faith", "Gown of the Spell-Weaver",
    "Robes of Hoarse Breaths", "Blanketing Robes of Snow", "Robes of Mutation", "The Sanctum's Flowing Vestments",
    "Valorous Robe of Sanctification", "Conqueror's Robe of Sanctification", "Merlin's Robe",
    "Vestments of the Piercing Light", "Raiments of the Corrupted", "Raiments of the Iron Council",
    "Robes of the Umbral Brute", "Velen's Robe of Triumph", "Zabra's Robe of Triumph", "Flowing Vestments of Ascent",
    "Flowing Robes of Ascent", "Royal Moonshroud Robe", "Mord'rethar Robes", "Embrace of Madness",
    "Ancient Polar Bear Hide", "Palebone Robes", "Crimson Acolyte Robe", "Sanctified Crimson Acolyte Robe",
    "Robe of the Waking Nightmare", "Sanguine Silk Robes", "Bloodsoul Raiment", "Meteor Chaser's Raiment",
    # wrists
    "Cuffs of Winged Levitation", "Bindings of Yearning", "Bands of Impurity", "Unsullied Cuffs",
    "Cuffs of the Shadow Ascendant", "Resurgent Phantom Bindings", "Runetouch Wristwraps", "Combustion Bracers",
    "Royal Moonshroud Bracers", "Bejeweled Wizard's Bracers", "Grasps of Reason", "Shackles of the Odalisque",
    "Bindings of Dark Essence", "Dark Essence Bindings", "Armbands of the Ashen Saint", "Bindings of the Ashen Saint",
    "Bracer of Worn Molars", "Wristguards of Subterranean Moss", "Death Surgeon's Sleeves", "The Lady's Brittle Bracers",
    "Bracers of Dark Blessings", "Ether-Soaked Bracers", "Bracers of Fiery Night",
    # hands
    "Gloves of Glistening Runes", "Handwraps of Resonance", "Static Charge Handwraps", "Handgrips of Turmoil",
    "Web Cocoon Grips", "Valorous Gloves of Faith", "Valorous Handwraps of Faith", "Wraps of the Persecuted",
    "Gloves of Token Respect", "Valorous Gloves of Sanctification", "Conqueror's Gloves of Sanctification",
    "Handwraps of the Vigilant", "Pharos Gloves", "Gloves of the Lifeless Touch", "Handwraps of the Lifeless Touch",
    "Velen's Gloves of Triumph", "Zabra's Gloves of Triumph", "Suspiciously Soft Gloves", "Marwyn's Macabre Fingertips",
    "Crimson Acolyte Gloves", "Sanctified Crimson Acolyte Gloves", "San'layn Ritualist Gloves", "Gloves of Ambivalence",
    "Gloves of Broken Fingers",
    # waist
    "Elegant Temple Gardens' Girdle", "Agonal Sash", "Sash of the Servant", "Sash of Mortal Desire",
    "Leash of Heedless Magic", "Sash of Solitude", "Sash of the Parlor", "Binding of the Dragon Matriarch",
    "Conductive Cord", "Cord of the White Dawn", "Sash of Potent Incantations", "Sash of Ancient Power",
    "Starwatcher's Binding", "Embrace of the Leviathan", "Cinch of the Undying", "Belt of the Eternal",
    "Cord of Biting Cold", "Belt of Biting Cold", "Cord of the Tenebrous Mist", "Belt of the Tenebrous Mist",
    "Strip of Remorse", "Braid of Salt and Fire", "Crushing Coldwraith Belt", "Lingering Illness", "Cauterized Cord",
    "Belt of Omission", "Circle of Ossus", "Cord of the Patronizing Practitioner",
    # legs
    "Woven Bracae Leggings", "Heroes' Leggings of Faith", "Valorous Leggings of Faith", "Leggings of the Instructor",
    "Leggings of Sapphiron", "Leggings of Mortal Arrogance", "Distorted Limbs", "Valorous Leggings of Sanctification",
    "Leggings of Unstable Discharge", "Conqueror's Leggings of Sanctification", "Leggings of the Enslaved Idol",
    "Leggings of Profound Darkness", "Leggings of Lost Love", "Leggings of the Deepening Void",
    "Breeches of the Deepening Void", "Leggings of the Soothing Touch", "Pants of the Soothing Touch",
    "Velen's Leggings of Triumph", "Zabra's Leggings of Triumph", "Lightweave Leggings",
    "Legwraps of the Master Conjurer", "Rimewoven Silks", "Leggings of Woven Death", "Crimson Acolyte Leggings",
    "Sanctified Crimson Acolyte Leggings", "Leggings of the Refracted Mind", "Plaguebringer's Stained Pants",
    # feet
    "Sandals of Crimson Fury", "Savior's Slippers", "Arcanic Tramplers", "Slippers of the Holy Light",
    "Sullen Cloth Boots", "Boots of Persuasion", "Serene Echoes", "Starlight Treads", "Boots of Fiery Resolution",
    "Treads of the False Oracle", "Boots of the Servant", "Boots of the Mourning Widow", "Sandals of the Mourning Widow",
    "Sandals of Consecration", "Prelate's Snowshoes", "Ice-Steeped Sandals", "Plague Scientist's Boots",
    "Pale Corpse Boots", "Icecrown Spire Sandals",
    # rings
    "Band of Guile", "Signet of the Kirin Tor", "Inscribed Ring of the Kirin Tor", "Signet of Manifested Pain",
    "Band of Channeled Magic", "Seized Beauty", "Renewal of Life", "Band of Neglected Pleas", "Lady Maye's Sapphire Ring",
    "Signet of Soft Lament", "Nebula Band", "Conductive Seal", "Fire Orchid Signet", "Starshine Circle",
    "Ring of the Darkmender", "Circle of the Darkmender", "Band of Deplorable Violence", "Lurid Manifestation",
    "Memory of Malygos", "Ring of Phased Regeneration", "Oath of Empress Zoe", "Spiteful Signet",
    "Ring of Maddening Whispers", "Ring of Rapid Ascent", "Marrowgar's Frigid Eye", "Signet of Putrefaction",
    "Ashen Band of Wisdom", "Ashen Band of Greater Wisdom", "Ashen Band of Unmatched Wisdom",
    "Ashen Band of Endless Wisdom", "Incarnadine Band of Mending",
    # trinkets
    "Je'Tze's Bell", "Soul Preserver", "Forethought Talisman", "Figurine - Sapphire Owl", "Darkmoon Card: Illusion",
    "Spark of Hope", "Show of Faith", "Illustration of the Dragon Soul", "Meteorite Crystal", "Sif's Remembrance",
    "Scale of Fates", "Solace of the Defeated", "Solace of the Fallen", "Nevermelting Ice Crystal", "Althor's Abacus",
    "Sliver of Pure Ice", "Purified Lunar Dust", "Glowing Twilight Scale", "Spark of Life",
    # weapons
    "War Mace of Unrequited Love", "Titansteel Guardian", "Hammer of the Astral Plane", "Ice Spire Scepter",
    "Torch of Holy Fire", "Staff of Draconic Combat", "Staff of Endless Winter", "Aesuga, Hand of the Ardent Champion",
    "Mariel's Sorrow", "Val'anyr, Hammer of Ancient Kings", "Constellus", "Relentless Gladiator's Mageblade",
    "Misery's End", "Suffering's End", "Hammer of Purified Flame", "Surgeon's Needle", "Spectral Kris",
    "Royal Scepter of Terenas II", "Frozen Bonespike", "Trauma", "Valius, Gavel of the Lightbringer",
    "Tel'thas, Dagger of the Blood King",
    # off hands
    "Handbook of Obscure Remedies", "Scepter of Murmuring Spirits", "Faces of Doom", "Urn of Lost Memories",
    "Matriarch's Spawn", "Accursed Spine", "Igniter Rod", "Ironmender", "Cosmos", "Chalice of Searing Light",
    "Mystifying Charm", "Chalice of Benedictus", "Lightbane Focus", "Symbol of Transgression",
    "Talisman of Heedless Sins", "Shriveled Heart", "Shadow Silk Spindle", "Scourgelord's Baton", "Sundial of Eternal Dusk",
    # wands
    "Wand of Ahn'kahet", "Wand of the Archlich", "Contortion", "Rod of the Fallen Monarch", "Fading Glow",
    "Plague Igniter", "Touch of Horror", "Petrified Ivy Sprig", "Scepter of Creation", "Scepter of Lost Souls",
    "Nurturing Touch", "Rod of Imprisoned Souls", "Scepter of Imprisoned Souls", "Soulsplinter", "Coffin Nail",
    "Nightmare Ender", "Corpse-Impaling Spike", "Lana'thel's Bloody Nail", "Wand of Ruby Claret",
]
PRIEST_SHADOW_WOTLK = [
    # head
    "Enamored Cowl", "Hood of Rationality", "Gothik's Cowl", "Valorous Crown of Faith", "Heroes' Circlet of Faith",
    "Valorous Circlet of Faith", "Cowl of Winged Fear", "Valorous Circlet of Sanctification",
    "Conqueror's Circlet of Sanctification", "Collar of the Wyrmhunter", "Velen's Circlet of Triumph",
    "Zabra's Circlet of Triumph", "Aurora of Transcendence", "Crown of Luminescence", "Halo of Transcendence",
    "Coronet of Transcendence", "Hood of Smoldering Aftermath", "Hood of Fiery Aftermath", "Crimson Acolyte Cowl",
    "Sanctified Crimson Acolyte Cowl", "Corp'rethar Ceremonial Crown", "Cowl of Malefic Repose",
    "Thaumaturge's Crackling Cowl",
    # neck
    "Chain of the Ancient Wyrm", "Pendant of the Shallow Grave", "Necklace of the Glittering Chamber",
    "Circle of Arcane Streams", "Chain of Latent Energies", "Sapphire Amulet of Renewal", "Pendant of Fiery Havoc",
    "Wyrmrest Necklace of Power", "Cosmic Lights", "Thunderstorm Amulet", "Wail of the Val'kyr", "Cry of the Val'kyr",
    "Blood Queen's Crimson Choker", "Bone Sentinel's Amulet", "Soulcleave Pendant", "Amulet of the Silent Eulogy",
    # shoulders
    "Amice of Inconceivable Horror", "Valorous Mantle of Faith", "Heroes' Mantle of Faith", "Miasma Mantle",
    "Mantle of Dissemination", "Mantle of the Corrupted", "Valorous Mantle of Sanctification",
    "Conqueror's Mantle of Sanctification", "Velen's Mantle of Triumph", "Zabra's Mantle of Triumph",
    "Mantle of Revered Mortality", "Pauldrons of Revered Mortality", "Crimson Acolyte Mantle",
    "Sanctified Crimson Acolyte Mantle", "Shoulders of Mercy Killing", "Shoulders of Ruinous Senility",
    "Bloodstained Surgeon's Shoulderguards",
    # back
    "Drape of the Messenger", "Disguise of the Kumiho", "Deathchill Cloak", "Shroud of the Citadel",
    "Dark Shroud of the Scourge", "Pennant Cloak", "Cape of the Unworthy Wizard", "Shroud of Luminosity",
    "Drape of Mortal Downfall", "Sunglimmer Cloak", "Jaina's Radiance", "Aethas' Intensity", "Bolvar's Devotion",
    "Lady Liadrin's Conviction", "Drape of the Sunreavers", "Drape of Bitter Incantation", "Shawl of the Devout Crusader",
    "Shawl of Fervent Crusader", "Drape of the Refreshing Winds", "Shawl of the Refreshing Winds",
    "Shroud of Displacement", "Cloak of Displacement", "Frostbinder's Shredded Cape",
    "Greatcloak of the Turned Champion", "Lich Wrappings", "Cloak of Burning Dusk",
    # chest
    "Valorous Raiments of Faith", "Heroes' Raiments of Faith", "Gown of the Spell-Weaver", "Heigan's Putrid Vestments",
    "Robes of Mutation", "Valorous Raiments of Sanctification", "Conqueror's Raiments of Sanctification",
    "Robes of the Umbral Brute", "Velen's Raiments of Triumph", "Zabra's Raiments of Triumph",
    "Flowing Robes of Ascent", "Flowing Vestments of Ascent", "Merlin's Robe", "Skyweaver Vestments", "Skyweaver Robes",
    "Royal Moonshroud Robe", "Crimson Acolyte Raiments", "Sanctified Crimson Acolyte Raiments", "Sanguine Silk Robes",
    "Robes of Azure Downfall", "Robe of the Waking Nightmare",
    # wrists
    "Combustion Bracers", "Wraps of the Astral Traveler", "Preceptor's Bindings", "Resurgent Phantom Bindings",
    "Unsullied Cuffs", "Bands of Impurity", "Bindings of the Expansive Mind", "Grasps of Reason",
    "Shackles of the Odalisque", "Bracers of Unleashed Magic", "Dark Essence Bindings", "Bindings of Dark Essence",
    "Bindings of the Ashen Saint", "Armbands of the Ashen Saint", "Bejeweled Wizard's Bracers",
    "The Lady's Brittle Bracers", "Ether-Soaked Bracers", "Death Surgeon's Sleeves", "Bracers of Fiery Night",
    # hands
    "Pulsar Gloves", "Heroes' Handwraps of Faith", "Gloves of Dark Gestures", "Gloves of Glistening Runes",
    "Valorous Handwraps of Faith", "Gloves of Grandeur", "Gloves of the Fallen Wizard", "Valorous Handwraps of Sanctification",
    "Conqueror's Handwraps of Sanctification", "Pharos Gloves", "Handwraps of the Lifeless Touch",
    "Gloves of the Lifeless Touch", "Velen's Handwraps of Triumph", "Zabra's Handwraps of Triumph",
    "Looming Shadow Wraps", "Gloves of Looming Shadow", "San'layn Ritualist Gloves", "Gunship Captain's Mittens",
    "Crimson Acolyte Handwraps", "Sanctified Crimson Acolyte Handwraps", "Gloves of False Gestures",
    # waist
    "Binding of the Dragon Matriarch", "Plush Sash of Guzbah", "Agonal Sash", "Sash of Mortal Desire",
    "Leash of Heedless Magic", "Cincture of Polarity", "Belt of False Dignity", "Starwatcher's Binding",
    "Cord of the White Dawn", "Sash of Ancient Power", "Sash of Potent Incantations", "Belt of the Tenebrous Mist",
    "Cord of the Tenebrous Mist", "Icehowl Binding", "Icehowl Cinch", "Belt of Biting Cold", "Cord of Biting Cold",
    "Crushing Coldwraith Belt", "Cord of the Patronizing Practitioner", "Lingering Illness", "Cauterized Cord",
    "Misbegotten Belt",
    # legs
    "Valorous Pants of Faith", "Heroes' Pants of Faith", "Leggings of Sapphiron", "Leggings of the Wanton Spellcaster",
    "Leggings of Mortal Arrogance", "Leggings of Atrophy", "Valorous Pants of Sanctification",
    "Conqueror's Pants of Sanctification", "Leggings of the Enslaved Idol", "Breeches of the Deepening Void",
    "Leggings of the Deepening Void", "Pants of the Soothing Touch", "Leggings of the Soothing Touch",
    "Velen's Pants of Triumph", "Zabra's Pants of Triumph", "Legwraps of the Demonic Messenger",
    "Leggings of the Demonic Messenger", "Plaguebringer's Stained Pants", "Kilt of Untreated Wounds",
    "Leggings of Woven Death", "Crimson Acolyte Pants", "Sanctified Crimson Acolyte Pants",
    # feet
    "Starlight Treads", "Xintor's Expeditionary Boots", "Sandals of Crimson Fury", "Saltarello Shoes",
    "Arcanic Tramplers", "Boots of Impetuous Ideals", "Boots of Forlorn Wishes", "Boots of Fiery Resolution",
    "Treads of the False Oracle", "Spellslinger's Slippers", "Sandals of the Mourning Widow",
    "Boots of the Mourning Widow", "Boots of the Icy Floe", "Footpads of the Icy Floe",
    "Sunreaver Magus' Sandals", "Sandals of the Silver Magus", "Plague Scientist's Boots", "Sandals of Consecration", "Pale Corpse Boots",
    # rings
    "Nebula Band", "Signet of Soft Lament", "Band of Channeled Magic", "Signet of the Malevolent", "Ring of the Fated",
    "Titanium Spellshock Ring", "Signet of Manifested Pain", "Lost Jewel", "Conductive Seal", "Pyrelight Circle",
    "Etched Signet of the Kirin Tor", "Inscribed Signet of the Kirin Tor", "Lurid Manifestation",
    "Band of Deplorable Violence", "Band of the Invoker", "Ashen Band of Destruction",
    "Ashen Band of Greater Destruction", "Ashen Band of Unmatched Destruction", "Ashen Band of Endless Destruction",
    "Ring of Rapid Ascent", "Memory of Malygos", "Valanar's Other Signet Ring", "Ring of Maddening Whispers",
    "Saviana's Tribute",
    # trinkets
    "Eye of the Broodmother", "Embrace of the Spider", "Sundial of the Exiled", "Mark of the War Prisoner",
    "Pendulum of Telluric Currents", "Dying Curse", "Illustration of the Dragon Soul", "Flare of the Heavens",
    "Scale of Fates", "Living Flame", "Reign of the Dead", "Reign of the Unliving", "Phylactery of the Nameless Lich",
    "Dislodged Foreign Object", "Muradin's Spyglass", "Nevermelting Ice Crystal", "Charred Twilight Scale",
    # weapons
    "Aesuga, Hand of the Ardent Champion", "Icecore Staff", "Hammer of the Astral Plane", "The Soulblade",
    "Blade of Dormant Memories", "Greatstaff of the Nexus", "Torch of Holy Fire", "Haunting Call", "Damnation",
    "Val'anyr, Hammer of Ancient Kings", "Starshard Edge", "Staff of Endless Winter", "Soulscribe", "Suffering's End",
    "Misery's End", "Barb of Tarasque", "Blade of Tarasque", "Sunreaver Disciple's Blade", "Blade of the Silver Disciple",
    "Royal Scepter of Terenas II", "Tel'thas, Dagger of the Blood King", "Frozen Bonespike",
    # off hands
    "Igniter Rod", "Ward of the Violet Citadel", "Watchful Eye", "Surplus Limb", "Cosmos", "Ironmender",
    "Mystifying Charm", "Chalice of Searing Light", "Talisman of Heedless Sins", "Symbol of Transgression",
    "Lightbane Focus", "Chalice of Benedictus", "Shadow Silk Spindle", "Sundial of Eternal Dusk", "Scourgelord's Baton",
    # wands
    "Wand of the Archlich", "Gemmed Wand of the Nerubians", "Petrified Ivy Sprig", "Rod of the Fallen Monarch",
    "Plague Igniter", "Scepter of Creation", "Scepter of Lost Souls", "Quartz Crystal Wand", "Scepter of Imprisoned Souls",
    "Rod of Imprisoned Souls", "Corpse-Impaling Spike", "Nightmare Ender", "Wand of Ruby Claret",
]
# The guide's picks for each priest spec, by stage, against the values the harness gives their rivals at level 80:
# Discipline: Tier 8's shoulders and robe, Handwraps of the Vigilant, Drape of the Sullen Goddess, Fire Orchid
# Signet and Starshine Circle, Cosmos and Petrified Ivy Sprig (Ulduar); the Crusade's robe, Bindings of Dark Essence,
# Cord of Biting Cold and Val'anyr (the Trial); Tier 10's hood and robe (two- and four-piece), Holiday's Grace,
# Lingering Illness, the Ashen Verdict's ring with Incarnadine Band of Mending, Nightmare Ender (Icecrown)
PRIEST_DISC_FLOORS_WOTLK = {
    "Conqueror's Shoulderpads of Sanctification": 220, "Conqueror's Robe of Sanctification": 270,
    "Handwraps of the Vigilant": 250, "Drape of the Sullen Goddess": 165, "Fire Orchid Signet": 170,
    "Starshine Circle": 170, "Cosmos": 140, "Petrified Ivy Sprig": 100,
    "Velen's Robe of Triumph": 325, "Zabra's Robe of Triumph": 325, "Bindings of Dark Essence": 175,
    "Dark Essence Bindings": 175, "Cord of Biting Cold": 240, "Belt of Biting Cold": 240,
    "Val'anyr, Hammer of Ancient Kings": 1005,
    "Sanctified Crimson Acolyte Hood": 350, "Holiday's Grace": 220, "Sanctified Crimson Acolyte Robe": 385,
    "Lingering Illness": 300, "Ashen Band of Endless Wisdom": 250, "Incarnadine Band of Mending": 225,
    "Nightmare Ender": 130,
}
# Holy: Tier 8's shoulders and robe, Scepter of Creation (Ulduar); Tier 10's hood and gloves (with the shoulders and
# legs, its four-piece), Bone Sentinel's Amulet, Greatcloak of the Turned Champion, the Ashen Verdict's ring with
# Memory of Malygos, Sundial of Eternal Dusk, and Val'anyr to the end: the guide's last weapon (a big ask, with the
# best of the rest beside it)
PRIEST_HOLY_FLOORS_WOTLK = {
    "Conqueror's Shoulderpads of Sanctification": 235, "Conqueror's Robe of Sanctification": 285,
    "Scepter of Creation": 95,
    "Sanctified Crimson Acolyte Hood": 360, "Bone Sentinel's Amulet": 230, "Greatcloak of the Turned Champion": 255,
    "Sanctified Crimson Acolyte Gloves": 310, "Ashen Band of Endless Wisdom": 265, "Memory of Malygos": 235,
    "Val'anyr, Hammer of Ancient Kings": 1325, "Sundial of Eternal Dusk": 225,
}
# Shadow: Tier 8's mantle and pants (four-piece with the circlet and raiments), Sapphire Amulet of Renewal, Grasps of
# Reason, Pharos Gloves, Starwatcher's Binding, Boots of Fiery Resolution, Nebula Band, Flare of the Heavens (Ulduar);
# the Crusade's mantle and raiments, Jaina's Radiance, Cord of the Tenebrous Mist, the Mourning Widow's boots, Conductive Seal,
# Misery's End, Chalice of Searing Light and Rod of Imprisoned Souls (the Trial; the Horde's names alike); Tier 10's
# mantle and raiments, Frostbinder's Shredded Cape, San'layn Ritualist Gloves, Crushing Coldwraith Belt, Plague
# Scientist's Boots, the Ashen Verdict's ring with Ring of Rapid Ascent, Phylactery of the Nameless Lich and Charred
# Twilight Scale, Cloak of Burning Dusk, Bracers of Fiery Night, Shadow Silk Spindle and Corpse-Impaling Spike (Icecrown, the Ruby Sanctum).
# Trinkets carry a value for their procs, in spell power.
PRIEST_SHADOW_FLOORS_WOTLK = {
    "Conqueror's Mantle of Sanctification": 230, "Conqueror's Pants of Sanctification": 390,
    "Sapphire Amulet of Renewal": 230, "Grasps of Reason": 190, "Pharos Gloves": 350, "Starwatcher's Binding": 260,
    "Boots of Fiery Resolution": 245, "Nebula Band": 175, "Flare of the Heavens": 180,
    "Velen's Raiments of Triumph": 430, "Zabra's Raiments of Triumph": 430,
    "Velen's Mantle of Triumph": 240, "Zabra's Mantle of Triumph": 240, "Jaina's Radiance": 275,
    "Aethas' Intensity": 275, "Cord of the Tenebrous Mist": 300, "Belt of the Tenebrous Mist": 300,
    "Boots of the Mourning Widow": 315, "Sandals of the Mourning Widow": 315, "Conductive Seal": 185,
    "Misery's End": 880, "Suffering's End": 880, "Chalice of Searing Light": 230, "Mystifying Charm": 230,
    "Rod of Imprisoned Souls": 115, "Scepter of Imprisoned Souls": 115,
    "Sanctified Crimson Acolyte Mantle": 380, "Sanctified Crimson Acolyte Raiments": 495,
    "Frostbinder's Shredded Cape": 255, "Cloak of Burning Dusk": 265, "San'layn Ritualist Gloves": 380, "Crushing Coldwraith Belt": 340,
    "Plague Scientist's Boots": 320, "Ashen Band of Endless Destruction": 305, "Ring of Rapid Ascent": 270,
    "Phylactery of the Nameless Lich": 195, "Charred Twilight Scale": 195, "Bracers of Fiery Night": 270,
    "Shadow Silk Spindle": 260, "Corpse-Impaling Spike": 145,
}
# Mage: Warcraft Tavern's Wrath sets for Arcane, Fire and Frost (fresh 80 through each tier). The three wear the
# same cloth and share one list; their picks differ by their stats and the values below. Tier 9 comes as Khadgar's
# (Alliance) and Sunstrider's (Horde), the Crusade's other pieces in two names too: each side sees its own.
MAGE_COMMON_WOTLK = [
    # head
    "Crown of Unbridled Magic", "Visage Liquification Goggles", "Valorous Frostfire Circlet", "Heroes' Frostfire Circlet",
    "Hood of Rationality", "Enamored Cowl", "Cowl of Winged Fear", "Cowl of Sheet Lightning",
    "Valorous Kirin Tor Hood", "Conqueror's Kirin Tor Hood", "Crown of Luminescence", "Collar of the Wyrmhunter",
    "Khadgar's Hood of Triumph", "Sunstrider's Hood of Triumph", "Khadgar's Hood of Conquest",
    "Sunstrider's Hood of Conquest", "Netherwind Crown", "Cowl of Icy Breaths", "Gaze of the Unknown", "Lifespark Visage",
    "Sightless Crown of Ulmaas", "Bloodmage Hood", "Sanctified Bloodmage Hood", "Cowl of Malefic Repose",
    "Corp'rethar Ceremonial Crown", "Thaumaturge's Crackling Cowl",
    # neck
    "Chain of Latent Energies", "Titanium Spellshock Necklace", "Encircling Burnished Gold Chains",
    "Wyrmrest Necklace of Power", "Thunderstorm Amulet", "Chain of the Ancient Wyrm", "Pendant of the Shallow Grave",
    "Watchful Eye of Fate", "Arcane Loops of Anger", "Pendant of the Piercing Glare", "Pendant of Endless Despair",
    "Sapphire Amulet of Renewal", "Pendant of Fiery Havoc", "Cry of the Val'kyr", "Wail of the Val'kyr",
    "Darkbane Amulet", "Darkbane Pendant", "Blood Queen's Crimson Choker", "Bone Sentinel's Amulet",
    "Amulet of the Silent Eulogy", "Soulcleave Pendant", "Pendant of Split Veins",
    # shoulders
    "Dark Runic Mantle", "Runecaster's Mantle", "Valorous Frostfire Shoulderpads", "Heroes' Frostfire Shoulderpads",
    "Mantle of Dissemination", "Amice of Inconceivable Horror", "Very Fashionable Shoulders",
    "Valorous Kirin Tor Shoulderpads", "Conqueror's Kirin Tor Shoulderpads", "Underworld Mantle",
    "Mantle of the Preserver", "Frayed Abomination Stitching Shoulders", "Mantle of Tattered Feathers",
    "Mantle of Inconsolable Fear", "Khadgar's Shoulderpads of Triumph", "Sunstrider's Shoulderpads of Triumph",
    "Khadgar's Shoulderpads of Conquest", "Sunstrider's Shoulderpads of Conquest", "Pauldrons of Revered Mortality",
    "Mantle of Revered Mortality", "Mantle of Catastrophic Emanation", "Pauldrons of Catastrophic Emanation",
    "Bloodmage Shoulderpads", "Sanctified Bloodmage Shoulderpads", "Stiffened Corpse Shoulderpads",
    "Bloodstained Surgeon's Shoulderguards", "Shoulders of Mercy Killing", "Shoulders of Ruinous Senility",
    # back
    "Deathchill Cloak", "Dark Soldier Cape", "Disguise of the Kumiho", "Pennant Cloak", "Cloak of Displacement",
    "Shroud of Displacement", "Drape of the Messenger", "Drape of the Spellweaver", "Shawl of the Caretaker",
    "Tapestry of the Frozen Throne", "Shroud of the Citadel", "Sunglimmer Cloak", "Drape of Mortal Downfall",
    "Jaina's Radiance", "Aethas' Intensity", "Bolvar's Devotion", "Lady Liadrin's Conviction",
    "Drape of Bitter Incantation", "Drape of the Sunreavers", "Shawl of Fervent Crusader",
    "Shawl of the Devout Crusader", "Frostbinder's Shredded Cape", "Greatcloak of the Turned Champion",
    "Shawl of the Refreshing Winds", "Drape of the Refreshing Winds", "Volde's Cloak of the Night Sky",
    "Lich Wrappings", "Cloak of Burning Dusk",
    # chest
    "Heroes' Frostfire Robe", "Valorous Frostfire Robe", "Spellweave Robe", "Ebonweave Robe",
    "The Sanctum's Flowing Vestments", "Gown of the Spell-Weaver", "Merlin's Robe", "Ancient Polar Bear Hide",
    "Mord'rethar Robes", "Valorous Kirin Tor Tunic", "Conqueror's Kirin Tor Tunic", "Raiments of the Corrupted",
    "Vestments of the Piercing Light", "Embrace of Madness", "Robes of the Umbral Brute", "Raiments of the Iron Council",
    "Flowing Vestments of Ascent", "Flowing Robes of Ascent", "Skyweaver Robes", "Skyweaver Vestments",
    "Khadgar's Robe of Triumph", "Sunstrider's Robe of Triumph", "Khadgar's Robe of Conquest",
    "Sunstrider's Robe of Conquest", "Vestments of the Sleepless", "Robes of the Sleepless", "Bloodmage Robe",
    "Sanctified Bloodmage Robe", "Sanguine Silk Robes", "Meteor Chaser's Raiment", "Robes of Azure Downfall",
    "Bloodsoul Raiment", "Robe of the Waking Nightmare",
    # wrists
    "Cuffs of Winged Levitation", "Azure Cloth Bindings", "Unsullied Cuffs", "Runetouch Wristwraps",
    "Combustion Bracers", "Resurgent Phantom Bindings", "Bindings of the Wicked", "Bejeweled Wizard's Bracers",
    "Bracer of Worn Molars", "Wristguards of Subterranean Moss", "Grasps of Reason", "Bracers of Unleashed Magic",
    "Armbands of the Ashen Saint", "Bindings of the Ashen Saint", "Felspark Bindings", "Felspark Bracers",
    "Bindings of Dark Essence", "Dark Essence Bindings", "The Lady's Brittle Bracers", "Ether-Soaked Bracers",
    "Death Surgeon's Sleeves", "Bracers of Fiery Night",
    # hands
    "Heroes' Frostfire Gloves", "Valorous Frostfire Gloves", "Spellweave Gloves", "Ebonweave Gloves",
    "Gloves of Token Respect", "Pulsar Gloves", "Handwraps of Resonance", "Static Charge Handwraps",
    "Handwraps of Surrendered Hope", "Valorous Kirin Tor Gauntlets", "Conqueror's Kirin Tor Gauntlets",
    "Pharos Gloves", "Handwraps of the Vigilant", "Khadgar's Gauntlets of Triumph", "Sunstrider's Gauntlets of Triumph",
    "Khadgar's Gauntlets of Conquest", "Sunstrider's Gauntlets of Conquest", "Gloves of the Lifeless Touch",
    "Handwraps of the Lifeless Touch", "Gloves of Looming Shadow", "Looming Shadow Wraps", "Suspiciously Soft Gloves",
    "Marwyn's Macabre Fingertips", "Cold Sweat Grips", "San'layn Ritualist Gloves", "Gloves of False Gestures",
    "Gloves of Broken Fingers", "Gunship Captain's Mittens", "Bloodmage Gloves", "Sanctified Bloodmage Gloves",
    "Sister's Handshrouds",
    # waist
    "Plush Sash of Guzbah", "Girdle of Bane", "Leash of Heedless Magic", "Cincture of Polarity", "Sash of Ancient Power",
    "Cord of the White Dawn", "Strip of Remorse", "Braid of Salt and Fire", "Binding of the Dragon Matriarch",
    "Conductive Cord", "Essence of Anger", "The Confessor's Binding", "Belt of the Churning Blaze",
    "Starwatcher's Binding", "Belt of the Tenebrous Mist", "Cord of the Tenebrous Mist", "Cord of Biting Cold",
    "Belt of Biting Cold", "Icehowl Cinch", "Icehowl Binding", "Crushing Coldwraith Belt", "Circle of Ossus",
    "Lingering Illness", "Cauterized Cord", "Cord of the Patronizing Practitioner", "Misbegotten Belt",
    "Belt of Omission",
    # legs
    "Woven Bracae Leggings", "Black Duskweave Leggings", "Heroes' Frostfire Leggings", "Valorous Frostfire Leggings",
    "Leggings of the Wanton Spellcaster", "Leggings of Woven Death", "Lightweave Leggings",
    "Leggings of Profound Darkness", "Valorous Kirin Tor Leggings", "Conqueror's Kirin Tor Leggings",
    "Leggings of Unstable Discharge", "Rimewoven Silks", "Leggings of the Haggard Apprentice",
    "Leggings of the Instructor", "Leggings of Sapphiron", "Leggings of the Enslaved Idol",
    "Khadgar's Leggings of Triumph", "Sunstrider's Leggings of Triumph", "Khadgar's Leggings of Conquest",
    "Sunstrider's Leggings of Conquest", "Leggings of the Soothing Touch", "Pants of the Soothing Touch",
    "Leggings of the Demonic Messenger", "Legwraps of the Demonic Messenger", "Leggings of the Deepening Void",
    "Breeches of the Deepening Void", "Bloodmage Leggings", "Sanctified Bloodmage Leggings",
    "Plaguebringer's Stained Pants", "Leggings of the Refracted Mind", "Kilt of Untreated Wounds",
    # feet
    "Sandals of Crimson Fury", "Arcanic Tramplers", "Deathfrost Boots", "Starlight Treads", "Prelate's Snowshoes",
    "Treads of the Dragon Council", "Boots of the Crackling Flame", "Saltarello Shoes", "Sullen Cloth Boots",
    "Boots of Fiery Resolution", "Treads of the False Oracle", "Spellslinger's Slippers", "Boots of the Mourning Widow",
    "Sandals of the Mourning Widow", "Footpads of the Icy Floe", "Boots of the Icy Floe", "Sandals of the Silver Magus",
    "Sunreaver Magus' Sandals", "Boots of the Grieving Soul", "Sandals of the Grieving Soul",
    "Plague Scientist's Boots", "Pale Corpse Boots", "Icecrown Spire Sandals",
    # rings
    "Signet of the Kirin Tor", "Runed Signet of the Kirin Tor", "Titanium Spellshock Ring", "Band of Guile",
    "Annhylde's Ring", "Signet of Manifested Pain", "Band of Channeled Magic", "Nebula Band", "Shimmering Seal",
    "Signet of Soft Lament", "Emerald Signet Ring", "Lady Maye's Sapphire Ring", "Oath of Empress Zoe",
    "Sinner's Confession", "Signet of Purity", "Conductive Seal", "Pyrelight Circle", "Band of Deplorable Violence",
    "Lurid Manifestation", "Band of the Invoker", "Firestorm Ring", "Firestorm Band", "Ashen Band of Destruction",
    "Ashen Band of Greater Destruction", "Ashen Band of Unmatched Destruction", "Ashen Band of Endless Destruction",
    "Ring of Rapid Ascent", "Memory of Malygos", "Ring of Maddening Whispers", "Valanar's Other Signet Ring",
    "Cerise Coiled Ring", "Loop of the Endless Labyrinth",
    # trinkets
    "Forge Ember", "Sundial of the Exiled", "Mark of the War Prisoner", "Dying Curse", "Embrace of the Spider",
    "Eye of the Broodmother", "Elemental Focus Stone", "Abyssal Rune", "Illustration of the Dragon Soul",
    "Flare of the Heavens", "Scale of Fates", "Pandora's Plea", "Living Flame", "Reign of the Unliving",
    "Reign of the Dead", "Talisman of Volatile Power", "Fetish of Volatile Power", "Shard of the Crystal Heart",
    "Dislodged Foreign Object", "Muradin's Spyglass", "Maghia's Misguided Quill", "Phylactery of the Nameless Lich",
    "Charred Twilight Scale",
    # staves
    "Sulfur Stave", "Staff of Draconic Combat", "Icecore Staff", "Engraved Gargoyle Femur", "Unspeakable Secret",
    "Blood Boil Lancet", "Unraveling Reach", "Devotion", "Pillar of Fortitude", "Greatstaff of the Nexus",
    "Staff of Endless Winter", "Clemency", "Sufferance", "Enlightenment", "Illumination", "Cold Convergence",
    "Perdition", "Archus, Greatstaff of Antonidas", "Dying Light", "Halion, Staff of Forgotten Love",
    "Mag'hari Chieftain's Staff", "Abracadaver",
    # one-handed weapons
    "Titansteel Spellblade", "Flameheart Spell Scalpel", "Grieving Spellblade", "The Turning Tide", "Fusion Blade",
    "Surgeon's Needle", "Seethe", "Firesoul", "Plasma Foil", "Stormtip", "Chilled Heart of the Glacier",
    "Splintered Icecrown Parapet", "Spectral Kris", "Blade of Dormant Memories", "The Soulblade", "Starshard Edge",
    "Soulscribe", "Blade of Tarasque", "Barb of Tarasque", "Spellstorm Blade", "Spellharvest",
    "Blade of the Unbroken Covenant", "Mortalis", "Blade of the Silver Disciple", "Sunreaver Disciple's Blade",
    "Bloodsurge, Kel'Thuzad's Blade of Agony", "Rigormortis", "Frozen Bonespike", "Tel'thas, Dagger of the Blood King",
    "Frost Needle", "Bleak Coldarra Carver",
    # off hands
    "Handbook of Obscure Remedies", "Ward of the Violet Citadel", "Matriarch's Spawn", "Surplus Limb", "Shriveled Heart",
    "Igniter Rod", "Watchful Eye", "Cosmos", "Leviathan Fueling Manual", "Ironmender", "Chalice of Benedictus",
    "Lightbane Focus", "Symbol of Transgression", "Talisman of Heedless Sins", "Chalice of Searing Light",
    "Mystifying Charm", "Shadow Silk Spindle", "Sundial of Eternal Dusk", "Scourgelord's Baton",
    # wands
    "Wand of the Archlich", "Gemmed Wand of the Nerubians", "Wand of the San'layn", "Petrified Ivy Sprig",
    "Nurturing Touch", "Brimstone Igniter", "Quartz Crystal Wand", "Scepter of Lost Souls", "Rod of Imprisoned Souls",
    "Scepter of Imprisoned Souls", "Corpse-Impaling Spike", "Nightmare Ender", "Lana'thel's Bloody Nail",
    "Wand of Ruby Claret",
]
# The guide's picks for each mage spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Crusader piece alike). Ulduar: Tier 8's shoulders, tunic and leggings, Grasps of Reason,
# Pharos Gloves, Boots of Fiery Resolution, Nebula Band and Conductive Seal, Flare of the Heavens and Scale of Fates;
# Arcane and Fire Sapphire Amulet of Renewal and Sunglimmer Cloak, Frost Pendant of Fiery Havoc,
# Drape of Mortal Downfall and Starwatcher's Binding; for all three Onyxia's Netherwind Crown (her level 80 lair is
# open from Naxxramas on, here) over Crown of Luminescence and Tier 8's hood; Petrified Ivy Sprig just above Scepter of
# Lost Souls (Warcraft Tavern's pick for Ulduar, which still gets its arrow); Arcane Staff of Endless Winter, Fire
# and Frost Starshard Edge (with Cosmos, Frost Ironmender). The Trial: Tier 9 (hood, shoulders, gauntlets, leggings), the Val'kyr
# necklace, Jaina's Radiance, the Mourning Widow's boots, Band of Deplorable Violence, Reign of the Unliving; Arcane
# Flowing Vestments of Ascent, the Ashen Saint's armbands, the Tenebrous Mist's belt, Blade of Tarasque and Chalice of
# Benedictus; Fire Skyweaver Robes, Bindings of Dark Essence, Cord of Biting Cold, Blade of the Unbroken Covenant and
# Symbol of Transgression; Frost Skyweaver Robes, Bindings of Dark Essence, the Tenebrous Mist and Arcane's weapons.
# Icecrown and the Ruby Sanctum: Tier 10 (Arcane its hood, shoulders, robe and leggings with San'layn Ritualist
# Gloves; Fire and Frost its gloves for the robe, Fire Robe of the Waking Nightmare, Frost Sanguine Silk Robes),
# Blood Queen's Crimson Choker, Crushing Coldwraith Belt, Plague Scientist's Boots, the Ashen Verdict's ring (with
# Ring of Rapid Ascent, Fire Ring of Maddening Whispers), Bracers of Fiery Night, the Twilight Scale, Phylactery of
# the Nameless Lich or Dislodged Foreign Object, Bloodsurge with Shadow Silk Spindle, Corpse-Impaling Spike.
MAGE_ARCANE_FLOORS_WOTLK = {
    "Aethas' Intensity": 285, 'Armbands of the Ashen Saint': 220, 'Ashen Band of Endless Destruction': 325,
    'Band of Deplorable Violence': 220, 'Belt of the Tenebrous Mist': 310, 'Bindings of the Ashen Saint': 220,
    "Blood Queen's Crimson Choker": 300, 'Boots of the Mourning Widow': 335, 'Bracers of Fiery Night': 270,
    'Chalice of Benedictus': 230, 'Charred Twilight Scale': 225, 'Conductive Seal': 250,
    "Conqueror's Kirin Tor Leggings": 390, "Conqueror's Kirin Tor Shoulderpads": 240,
    "Conqueror's Kirin Tor Tunic": 335, 'Cord of the Tenebrous Mist': 310, 'Corpse-Impaling Spike': 150,
    'Crushing Coldwraith Belt': 345, "Cry of the Val'kyr": 215, 'Dislodged Foreign Object': 225,
    'Flare of the Heavens': 215, 'Flowing Robes of Ascent': 455, 'Flowing Vestments of Ascent': 455,
    'Grasps of Reason': 200, "Jaina's Radiance": 285, "Khadgar's Gauntlets of Triumph": 305,
    "Khadgar's Leggings of Triumph": 425, "Khadgar's Shoulderpads of Triumph": 280, 'Lightbane Focus': 230,
    'Lurid Manifestation': 220, 'Nebula Band': 200, 'Pharos Gloves': 305, "Plague Scientist's Boots": 350,
    'Reign of the Dead': 190, 'Reign of the Unliving': 190, 'Ring of Rapid Ascent': 290,
    "San'layn Ritualist Gloves": 400, 'Sanctified Bloodmage Hood': 425, 'Sanctified Bloodmage Leggings': 545,
    'Sanctified Bloodmage Robe': 495, 'Sanctified Bloodmage Shoulderpads': 400,
    'Sandals of the Mourning Widow': 335, 'Sapphire Amulet of Renewal': 240, 'Scale of Fates': 180,
    'Scepter of Lost Souls': 130, 'Shadow Silk Spindle': 260, 'Staff of Endless Winter': 945,
    'Sunglimmer Cloak': 215, "Sunstrider's Gauntlets of Triumph": 305, "Sunstrider's Leggings of Triumph": 425,
    "Sunstrider's Shoulderpads of Triumph": 280, "Wail of the Val'kyr": 215,
    'Petrified Ivy Sprig': 135,
}
MAGE_FIRE_FLOORS_WOTLK = {
    "Aethas' Intensity": 275, 'Ashen Band of Endless Destruction': 310, 'Band of Deplorable Violence': 220,
    'Blade of the Unbroken Covenant': 1155, "Blood Queen's Crimson Choker": 290, 'Boots of Fiery Resolution': 250,
    'Boots of the Mourning Widow': 315, 'Bracers of Fiery Night': 275, 'Charred Twilight Scale': 225,
    'Conductive Seal': 250, "Conqueror's Kirin Tor Leggings": 395, "Conqueror's Kirin Tor Shoulderpads": 225,
    "Conqueror's Kirin Tor Tunic": 340, 'Corpse-Impaling Spike': 145, 'Crushing Coldwraith Belt': 350,
    "Cry of the Val'kyr": 210, 'Flare of the Heavens': 215, 'Grasps of Reason': 190, "Jaina's Radiance": 275,
    "Khadgar's Gauntlets of Triumph": 290, "Khadgar's Leggings of Triumph": 430,
    "Khadgar's Shoulderpads of Triumph": 285, 'Lurid Manifestation': 220, 'Mortalis': 1155, 'Nebula Band': 190,
    'Pharos Gloves': 295, 'Phylactery of the Nameless Lich': 225, "Plague Scientist's Boots": 335,
    'Reign of the Dead': 190, 'Reign of the Unliving': 190, 'Ring of Maddening Whispers': 275,
    'Sanctified Bloodmage Gloves': 380, 'Sanctified Bloodmage Leggings': 515,
    'Sanctified Bloodmage Shoulderpads': 380, 'Sandals of the Mourning Widow': 315,
    'Sapphire Amulet of Renewal': 230, 'Scale of Fates': 180, 'Scepter of Lost Souls': 125,
    'Shadow Silk Spindle': 265, 'Starshard Edge': 940, 'Sunglimmer Cloak': 220,
    "Sunstrider's Gauntlets of Triumph": 290, "Sunstrider's Leggings of Triumph": 430,
    "Sunstrider's Shoulderpads of Triumph": 285, "Wail of the Val'kyr": 210,
    "Bloodsurge, Kel'Thuzad's Blade of Agony": 1335,
    'Petrified Ivy Sprig': 130,
}
MAGE_FROST_FLOORS_WOTLK = {
    "Aethas' Intensity": 265, 'Ashen Band of Endless Destruction': 300, 'Band of Deplorable Violence': 215,
    'Belt of the Tenebrous Mist': 300, "Blood Queen's Crimson Choker": 275, 'Boots of Fiery Resolution': 240,
    'Boots of the Mourning Widow': 305, 'Chalice of Benedictus': 230, 'Conductive Seal': 245,
    "Conqueror's Kirin Tor Leggings": 385,
    "Conqueror's Kirin Tor Shoulderpads": 230, "Conqueror's Kirin Tor Tunic": 335,
    'Cord of the Tenebrous Mist': 300, 'Corpse-Impaling Spike': 140, 'Crushing Coldwraith Belt': 340,
    "Cry of the Val'kyr": 205, 'Dislodged Foreign Object': 225, 'Flare of the Heavens': 215,
    'Grasps of Reason': 185, 'Ironmender': 220, "Jaina's Radiance": 265, "Khadgar's Gauntlets of Triumph": 280,
    "Khadgar's Leggings of Triumph": 420, "Khadgar's Shoulderpads of Triumph": 280, 'Lightbane Focus': 230,
    'Lurid Manifestation': 215, 'Nebula Band': 190, 'Pharos Gloves': 285, 'Phylactery of the Nameless Lich': 225,
    "Plague Scientist's Boots": 325, 'Reign of the Dead': 190, 'Reign of the Unliving': 190,
    'Ring of Rapid Ascent': 270, 'Sanctified Bloodmage Gloves': 365, 'Sanctified Bloodmage Hood': 390,
    'Sanctified Bloodmage Leggings': 495, 'Sanctified Bloodmage Shoulderpads': 365,
    'Sandals of the Mourning Widow': 305, 'Sanguine Silk Robes': 495, 'Scale of Fates': 180,
    'Scepter of Lost Souls': 125, 'Shadow Silk Spindle': 260, 'Starshard Edge': 930, "Starwatcher's Binding": 250,
    "Sunstrider's Gauntlets of Triumph": 280, "Sunstrider's Leggings of Triumph": 420,
    "Sunstrider's Shoulderpads of Triumph": 280, "Wail of the Val'kyr": 205,
    'Blade of Tarasque': 1085,
    'Barb of Tarasque': 1085,
    "Bloodsurge, Kel'Thuzad's Blade of Agony": 1400,
    'Petrified Ivy Sprig': 130,
}
# Paladins, Warcraft Tavern's lists for every phase (Fresh 80, then each raid's pre-raid and best-in-slot tables),
# with the Alliance and Horde names of the Crusader pieces. Holy:
PALADIN_HOLY_WOTLK = [
    "Unbreakable Healing Amplifiers", "Helm of Purified Thoughts", "Battlemap Hide Helm",
    "Heroes' Redemption Headpiece", "Helm of the Corrupted Mind", "Helmet of the Inner Sanctum",
    "Headpiece of Reconciliation", "Faceguard of the Succumbed", "Headpiece of Fungal Bloom",
    "Conqueror's Aegis Headpiece", "Valorous Aegis Headpiece", "Ancient Iron Heaume", "Helm of Veiled Energies",
    "Lifespark Visage", "Turalyon's Headpiece of Triumph", "Liadrin's Headpiece of Triumph",
    "Turalyon's Headpiece of Conquest", "Liadrin's Headpiece of Conquest", "Helmet of the Crypt Lord",
    "Helm of the Crypt Lord", "Sanctified Lightsworn Headpiece", "Lightsworn Headpiece", "Cowl of Malefic Repose",
    "Netherwind Crown", "Crown of Luminescence", "Titanium Spellshock Necklace", "Lattice Choker of Light",
    "Chain of the Ancient Wyrm", "Torque of the Red Dragonflight", "Pendant of Lost Vocations",
    "Wyrmrest Necklace of Power", "Life-Binder's Locket", "Chains of Adoration", "Charm of Meticulous Timing",
    "Pendant of the Shallow Grave", "Sapphire Amulet of Renewal", "Pendant of the Piercing Glare",
    "Symbol of Redemption", "Wail of the Val'kyr", "Cry of the Val'kyr", "Blood Queen's Crimson Choker",
    "Soulcleave Pendant", "Dark Runic Mantle", "Mantle of the Tribunal", "Spaulders of the Violet Hold",
    "Erupting Epaulets", "Heroes' Redemption Spaulders", "Retcher's Shoulderpads", "Miasma Mantle",
    "Valorous Redemption Spaulders", "Noble Birthright Pauldrons", "Elevated Lair Pauldrons",
    "Conqueror's Aegis Spaulders", "Valorous Aegis Spaulders", "Pauldrons of the Combatant", "Observer's Mantle",
    "Iceshear Mantle", "Mantle of Inconsolable Fear", "Turalyon's Spaulders of Triumph",
    "Liadrin's Spaulders of Triumph", "Turalyon's Spaulders of Conquest", "Liadrin's Spaulders of Conquest",
    "Pauldrons of the Spirit Walker", "Sanctified Lightsworn Spaulders", "Lightsworn Spaulders",
    "Horrific Flesh Epaulets", "Tattered Cape of Antonidas", "Wispcloak", "Ancient Dragon Spirit Cape",
    "Shroud of Dedicated Research", "Drape of Surgery", "Shroud of the Citadel", "Pennant Cloak",
    "Shroud of Luminosity", "Cloak of Kea Feathers", "Drape of the Sullen Goddess", "Sunglimmer Cloak",
    "Shawl of the Caretaker", "Jaina's Radiance", "Aethas' Intensity", "Drape of Bitter Incantation",
    "Drape of the Sunreavers", "Maiden's Favor", "Maiden's Adoration", "Frostbinder's Shredded Cape",
    "Cloak of Burning Dusk", "Heroes' Redemption Tunic", "Revenant's Breastplate", "Drakewing Raiments",
    "Robes of Crackling Flame", "Noble Judicator's Chestguard", "Lifeforge Breastplate", "Chivalric Chestguard",
    "Fungi-Stained Coverings", "Valorous Redemption Tunic", "Fallout Impervious Tunic",
    "Chestplate of the Great Aspects", "Tunic of the Artifact Guardian", "Breastplate of the Devoted",
    "Vestments of the Blind Denizen", "Breastplate of the Stoneshaper", "Merlin's Robe", "Valorous Aegis Tunic",
    "Firestrider Chestguard", "Breastplate of the Frozen Lake", "Chestplate of the Frozen Lake",
    "Rot-Resistant Breastplate", "Mail of Crimson Coins", "Robes of Azure Downfall", "Sanctified Lightsworn Tunic",
    "Lightsworn Tunic", "Cuffs of the Shadow Ascendant", "Limb Regeneration Bracers", "Bands of Fading Light",
    "Cuffs of Winged Levitation", "Iron Rings of Endurance", "Abetment Bracers", "Unsullied Cuffs",
    "Bindings of the Decrepit", "Bindings of Winter Gale", "Grasps of Reason", "Unfaltering Armguards",
    "Bejeweled Wizard's Bracers", "Sunforged Bracers", "Armbands of the Construct", "Runetouch Wristwraps",
    "Crypt Keeper's Bracers", "Bloodsunder's Bracers", "Coldwraith Bracers", "Phaseshifter's Bracers",
    "Bracers of Fiery Night", "Heroes' Redemption Gloves", "Traditionally Dyed Handguards", "Spellweave Gloves",
    "Gauntlets of the Soothed Soul", "Web Cocoon Grips", "Handgrips of the Foredoomed", "Valorous Redemption Gloves",
    "Winter Spectacle Gloves", "Conqueror's Aegis Gloves", "Pharos Gloves", "Gauntlets of the Thunder God",
    "Valorous Aegis Gloves", "Handwraps of Resonance", "Gloves of the Lifeless Touch",
    "Handwraps of the Lifeless Touch", "Turalyon's Gloves of Triumph", "Liadrin's Gloves of Triumph",
    "Turalyon's Gloves of Conquest", "Liadrin's Gloves of Conquest", "Fallen Lord's Handguards",
    "Unclean Surgical Gloves", "Stormbringer Gloves", "Sanctified Lightsworn Gloves", "Lightsworn Gloves",
    "Magroth's Meditative Cincture", "Sash of Blood Removal", "Belt of Dark Mending", "Ghostflicker Waistband",
    "Plate Girdle of Righteousness", "Remembrance Girdle", "Leash of Heedless Magic", "Waistguard of Divine Grace",
    "Star-beaded Clutch", "Belt of the Fallen Wyrm", "Windchill Binding", "Belt of the Iron Servant",
    "Cable of the Metrognome", "Belt of the Frozen Reach", "Girdle of the Frozen Reach", "Crushing Coldwraith Belt",
    "Belt of the Blood Nova", "Tightening Waistband", "Split Shape Belt", "Leggings of Protective Auras",
    "Leggings of the Winged Serpent", "Leggings of Calamity", "Heroes' Redemption Greaves",
    "Avenging Combat Leggings", "Blackened Legplates of Feugen", "Leggings of Sapphiron",
    "Valorous Redemption Greaves", "Leggings of Voracious Shadows", "Conqueror's Aegis Greaves",
    "Valorous Aegis Greaves", "Zodiac Leggings", "Leggings of the Weary Mystic", "Valorous Aegis Legplates",
    "Conqueror's Aegis Legplates", "Legwraps of the Awakening", "Leggings of the Awakening",
    "Legplates of Failing Light", "Leggings of Failing Light", "Legguards of Concealed Hatred",
    "Leggings of Concealed Hatred", "Turalyon's Greaves of Triumph", "Liadrin's Greaves of Triumph",
    "Corrupted Silverplate Leggings", "Sanctified Lightsworn Greaves", "Lightsworn Greaves",
    "Sandals of Crimson Fury", "Revenant's Treads", "Sabatons of Erekem", "Treads of Destiny", "Poignant Sabatons",
    "Footsteps of Malygos", "Sabatons of Deathlike Gloom", "Boots of Healing Energies", "Eruption-Scarred Boots",
    "Sabatons of Rapid Recovery", "Treads of the False Oracle", "Boots of Fiery Resolution", "Starlight Treads",
    "Sabatons of the Iron Watcher", "Boots of the Courageous", "Sabatons of the Courageous",
    "Boots of Tremoring Earth", "Sabatons of Tremoring Earth", "Plague Scientist's Boots",
    "Boots of the Frozen Seed", "Shuffling Shoes", "Foreshadow Steps", "Signet of Hopeful Light", "Band of Guile",
    "Annhylde's Ring", "Signet of the Kirin Tor", "Inscribed Ring of the Kirin Tor", "Circle of Life",
    "Ring of the Fated", "Signet of Manifested Pain", "Ring of Decaying Beauty", "Wyrmrest Band",
    "Band of Channeled Magic", "Seized Beauty", "Starshine Circle", "Nebula Band", "Conductive Seal",
    "Fire Orchid Signet", "Lady Maye's Sapphire Ring", "Ring of the Darkmender", "Circle of the Darkmender",
    "Ashen Band of Endless Wisdom", "Ring of Rapid Ascent", "Marrowgar's Frigid Eye", "Cerise Coiled Ring",
    "Darkmoon Card: Greatness", "Soul Preserver", "Figurine - Sapphire Owl", "Eye of Gruul", "Spark of Life",
    "Mercurial Alchemist Stone", "Soul of the Dead", "Meteorite Crystal", "Show of Faith", "Talisman of Resurgence",
    "Glowing Twilight Scale", "War Mace of Unrequited Love", "Titansteel Guardian", "Gavel of the Brewing Storm",
    "Gavel of the Fleshcrafter", "Hammer of Sanctification", "Hammer of the Astral Plane", "Infection Repulser",
    "Torch of Holy Fire", "The Turning Tide", "Life and Death", "Ice Spire Scepter", "The Impossible Dream",
    "Val'anyr, Hammer of Ancient Kings", "Constellus", "Aesuga, Hand of the Ardent Champion", "Mariel's Sorrow",
    "Blade of the Unbroken Covenant", "Mortalis", "Misery's End", "Suffering's End", "Royal Scepter of Terenas II",
    "Bloodsurge, Kel'Thuzad's Blade of Agony", "Protective Barricade of the Light", "Temple Crystal Fragment",
    "Aegis of Damnation", "Zom's Crackling Bulwark", "Voice of Reason", "Shield of Assimilation", "Wisdom's Hold",
    "Ice Layered Barrier", "Pulsing Spellshield", "Bastion of Purity", "Bastion of Resolve",
    "Bulwark of Smouldering Steel", "Shadow Silk Spindle",
    # librams: worth their effect
    ("Libram of Renewal", 40),
]
# Retribution:
# (Darkmoon Card: Greatness by its item id, 42987: the strength one of the four cards of that name)
PALADIN_RET_WOTLK = [
    "Spiked Titansteel Helm", "Charged Titanium Specs", "Heroes' Redemption Helm", "Helm of the Unsubmissive",
    "Helm of the Vast Legions", "Titan's Outlook", "Planetary Helm", "Obsidian Greathelm", "Blue Aspect Helm",
    "Valorous Redemption Helm", "Warhelm of the Champion", "Boundless Gaze", "Iron Riveted War Helm",
    "Mimiron's Flight Goggles", "Conqueror's Aegis Helm", "Valorous Aegis Helm", "Circlet of True Sight",
    "Helm of the Violent Fray", "Turalyon's Helm of Triumph", "Liadrin's Helm of Triumph",
    "Turalyon's Helm of Conquest", "Liadrin's Helm of Conquest", "Faceplate of the Silver Champion",
    "Sunreaver Champion's Faceplate", "Judgement Hood", "Frayed Scoundrel's Cap", "Eyes of Bewilderment",
    "Skeleton Lord's Cranium", "Sanctified Lightsworn Helmet", "Lightsworn Helmet", "Deathspeaker Zealot's Helm",
    "Landsoul's Horned Greathelm", "Geistlord's Punishment Sack", "Titanium Impact Choker",
    "Pendant of the Dragonsworn", "Gem of Imprisoned Vassals", "Collar of Dissolution",
    "Pendant of the Outcast Hero", "Gold Amulet of Kings", "Favor of the Dragon Queen", "Fool's Trial",
    "Icy Blast Amulet", "Pendulum of Infinity", "Frigid Strength of Hodir", "Strength of the Heavens",
    "Seed of Budding Carnage", "Pendant of a Thousand Maws", "Choker of the Abyss", "Might of the Leviathan",
    "Ancient Pendant of Arathor", "The Executioner's Malice", "The Executioner's Vice", "Charge of the Demon Lord",
    "Charge of the Eredar", "Collar of Ceaseless Torment", "Collar of Unending Torment", "Barbed Ymirheim Choker",
    "Painfully Sharp Choker", "Ahn'kahar Onyx Neckguard", "Sindragosa's Cruel Claw",
    "Lana'thel's Chain of Flagellation", "Wodin's Lucky Necklace", "Precious's Putrid Collar",
    "Collar of Haughty Disdain", "Infected Choker", "Penumbra Pendant", "Baltharus' Gift", "Snake Den Spaulders",
    "Spaulders of Egotism", "Heroes' Redemption Shoulderplates", "Shoulderplates of Bloodshed",
    "Spaulders of Resumed Battle", "Pauldrons of Berserking", "Pauldrons of the Lightning Revenant",
    "Valorous Redemption Shoulderplates", "Shoulderguards of Opportunity", "Upstanding Spaulders",
    "Concealment Shoulderpads", "Shoulderguards of the Undaunted", "Shoulderpads of the Intruder",
    "Shoulderplates of the Eternal", "Shoulderplates of the Celestial Watch", "Conqueror's Aegis Shoulderplates",
    "Valorous Aegis Shoulderplates", "Majestic Silversmith Shoulderplates", "Treacherous Shoulderpads",
    "Pauldrons of Concealed Loathing", "Turalyon's Shoulderplates of Triumph", "Liadrin's Shoulderplates of Triumph",
    "Turalyon's Shoulderplates of Conquest", "Liadrin's Shoulderplates of Conquest", "Spaulders of the Snow Bandit",
    "Shoulderpads of the Snow Bandit", "Pauldrons of the Souleater", "Spurned Val'kyr Shoulderguards",
    "Spaulders of Black Betrayal", "Bewildering Shoulderpads", "Sanctified Lightsworn Shoulderplates",
    "Lightsworn Shoulderplates", "Dual-Bladed Pauldrons", "Cultist's Bloodsoaked Spaulders",
    "Raging Behemoth's Shoulderplates", "Scalpel-Sharpening Shoulderguards", "Ice Striker's Cloak",
    "Cloak of the Gushing Wound", "Cloak of Darkening", "Cloak of Mastery", "Cloak of Bloodied Waters",
    "Drape of the Deadly Foe", "Hammerhead Sharkskin Cloak", "Aged Winter Cloak", "Drape of the Faceless General",
    "Drape of Icy Intent", "Drape of the Skyborn", "Drape of Fuming Anger", "Stylish Power Cape",
    "Winter's Frigid Embrace", "Shawl of the Shattered Giant", "Drape of the Undefeated", "Varian's Furor",
    "Garrosh's Rage", "Vereesa's Dexterity", "Sylvanas' Cunning", "Cloak of the Victorious Combatant",
    "Cloak of the Triumphant Combatant", "Strength of the Nerub", "Might of the Nerub",
    "Tapestry of the Frozen Throne", "Accursed Crawling Cape", "Shadowvault Slayer's Cloak", "Winding Sheet",
    "Saronite Gargoyle Cloak", "Shawl of Nerubian Silk", "Bonegrinder Breastplate", "Heroes' Redemption Chestpiece",
    "Tunic of Dislocation", "Blade-Scarred Tunic", "Breastplate of Undeath", "Valorous Redemption Chestpiece",
    "Chestguard of the Recluse", "Tunic of Indulgence", "Chestguard of Flagrant Prowess", "Undiminished Battleplate",
    "Cult's Chestguard", "Embrace of the Gladiator", "Conqueror's Aegis Battleplate", "Steelbreaker's Embrace",
    "Valorous Aegis Battleplate", "Chestplate of Titanic Fury", "Chestplate of Vicious Potency",
    "Tunic of the Limber Stalker", "Breastplate of the Imperial Joust", "Turalyon's Battleplate of Triumph",
    "Liadrin's Battleplate of Triumph", "Cuirass of Calamitous Fate", "Vest of Calamitous Fate",
    "Turalyon's Battleplate of Conquest", "Liadrin's Battleplate of Conquest", "Chestplate of the Frostborn Hero",
    "Frostsworn Bone Chestpiece", "Frost Wyrm Ribcage", "Choking Hauberk", "Lost Reliquary Chestguard",
    "Blackened Geist Ribs", "Sanctified Lightsworn Battleplate", "Lightsworn Battleplate", "Blade-Scored Carapace",
    "Hauberk of a Thousand Cuts", "Carapace of Forgotten Kings", "Gendarme's Cuirass", "Bands of the Stoneforge",
    "Golden Limb Bands", "Wristbands of the Sentinel Huntress", "Wristwraps of the Cutthroat",
    "Armguard of the Tower Archer", "Vengeance Bindings", "Bracers of Unrelenting Attack", "Thrusting Bands",
    "Bracers of the Tyrant", "Armbands of Bedlam", "Bitter Cold Armguards", "Solar Bindings", "Fluxing Energy Coils",
    "Vambraces of Unholy Command", "Armbands of the Wary Lookout", "Bracers of Dark Determination",
    "Armbands of Dark Determination", "Boneshatter Armplates", "Boneshatter Vambraces",
    "Armguards of the Nether Lord", "Armplates of the Nether Lord", "Titanium Spikeguards",
    "Crusader's Dragonscale Bracers", "Malykriss Vambraces", "Essence of Suffering", "Polar Bear Claw Bracers",
    "Icecrown Rampart Bracers", "Scourge Hunter's Vambraces", "Toskk's Maximized Wristguards", "Taiga Bindings",
    "Vambraces of the Frost Wyrm Queen", "Umbrage Armbands", "Bracers of the Heir", "Gauntlets of Dragon Wrath",
    "Heroes' Redemption Gauntlets", "Zeliek's Gauntlets", "Gloves of Fast Reactions", "Rusted-Link Spiked Gauntlets",
    "Gauntlets of Capture", "Gilt-Edged Leather Gauntlets", "Frosted Adroit Handguards",
    "Crude Discolored Battlegrips", "Gloves of the Steady Hand", "Conqueror's Aegis Gauntlets",
    "Gloves of the Endless Dark", "Gloves of the Stonereaper", "Valorous Aegis Gauntlets",
    "Gauntlets of the Wretched", "Gloves of Smoldering Touch", "Gauntlets of the Stouthearted Crusader",
    "Turalyon's Gauntlets of Triumph", "Liadrin's Gauntlets of Triumph", "Gauntlets of Rising Anger",
    "Gauntlets of Mounting Anger", "Turalyon's Gauntlets of Conquest", "Liadrin's Gauntlets of Conquest",
    "Gloves of Bitter Reprisal", "Gauntlets of Bitter Reprisal", "Gloves of the Silver Assassin",
    "Sunreaver Assassin's Gloves", "Weeping Gauntlets", "Hoarfrost Gauntlets", "Plated Grips of Korth'azz",
    "Fleshrending Gauntlets", "Anub'ar Stalker's Gloves", "Aldriana's Gloves of Secrecy",
    "Sanctified Lightsworn Gauntlets", "Lightsworn Gauntlets", "Scourge Stranglers", "Festering Fingerguards",
    "Gatecrasher's Gauntlets", "Jorach's Crocolisk Skin Belt", "Torn Web Wrapping", "Sharp-Barbed Leather Belt",
    "Verdungo's Barbarian Cord", "Spiked Metal Cilice", "Girdle of Chivalry", "Girdle of Razuvious",
    "Stalk-Skin Belt", "Belt of the Tortured", "Soul-Devouring Cinch", "Starfall Girdle", "Belt of Colossal Rage",
    "Nimble Climber's Belt", "Girdle of Arrogant Downfall", "Belt of Fierce Competition", "Bloodbath Belt",
    "Bloodbath Girdle", "Belt of the Merciless Killer", "Belt of the Pitiless Killer", "Belt of Rotted Fingernails",
    "Flayer's Black Belt", "Scabrous Zombie Leather Belt", "Bent Gold Belt", "Astrylian's Sutured Cinch",
    "Nerub'ar Stalker's Cord", "Coldwraith Links", "Malevolent Girdle", "Linked Scourge Vertebrae",
    "Soulthief's Braided Belt", "Flesh-Shaper's Gurney Strap", "Etched Dragonbone Girdle", "Belabored Legplates",
    "Heroes' Redemption Legplates", "Staggering Legplates", "Legplates of the Oculus Guardian",
    "Leggings of the Honored", "Valorous Redemption Legplates", "Riveted Abomination Leggings",
    "Plated Leggings of Ruination", "Legguards of Cunning Deception", "Legplates of the Violet Champion",
    "Fused Alloy Legplates", "Conqueror's Aegis Legplates", "Valorous Aegis Legplates", "Leggings of Swift Reflexes",
    "Legplates of Relentless Onslaught", "Leggings of Brazen Trespass", "Legguards of Ascension",
    "Legplates of Ascension", "Leggings of the Broken Beast", "Legwraps of the Broken Beast",
    "Turalyon's Legplates of Triumph", "Liadrin's Legplates of Triumph", "Turalyon's Legplates of Conquest",
    "Liadrin's Legplates of Conquest", "Legplates of Painful Death", "Fleshwerk Leggings",
    "Shaggy Wyrmleather Leggings", "Minister's Number One Legplates", "Sanctified Lightsworn Legplates",
    "Lightsworn Legplates", "Scourge Reaver's Legplates", "Battle-Maiden's Legguards", "Gangrenous Leggings",
    "Ravaging Sabatons", "Iron-Spring Jumpers", "Bladed Steelboots", "Boots of the Neverending Path",
    "The Obliterator Greaves", "Melancholy Sabatons", "Sabatons of Sudden Reprisal", "Footwraps of Vile Deceit",
    "Sabatons of Lifeless Night", "Tempered Mercury Greaves", "Battlelord's Plate Boots",
    "Boots of the Underdweller", "Greaves of Iron Intensity", "Boots of Unsettled Prey",
    "Plated Greaves of Providence", "Treads of Dismal Fortune", "Scale Boots of the Outlander",
    "Greaves of Swift Vengeance", "Greaves of the 7th Legion", "Greaves of the Saronite Citadel",
    "Treads of the Icewalker", "Icewalker Treads", "Acidmaw Boots", "Acidmaw Treads", "Hellfrozen Bonegrinders",
    "Footpads of Impending Death", "Grinning Skull Boots", "Blighted Leather Footpads", "Spiked Toestompers",
    "Frostbitten Fur Boots", "Blood-Soaked Saronite Stompers", "Treads of the Wasteland", "Wyrmwing Treads",
    "Returning Footfalls", "Apocalypse's Advance", "Inscribed Band of the Kirin Tor", "Surge Needle Ring",
    "Circle of Death", "Greatring of Collision", "Mobius Band", "Ruthlessness", "Strong-Handed Ring",
    "Ring of Invincibility", "Brann's Signet Ring", "Seal of the Betrayed King", "Loop of the Agile",
    "Brann's Sealing Ring", "Band of Lights", "Etched Ring of the Kirin Tor", "Etched Band of the Kirin Tor",
    "Darkstone Ring", "Uruka's Band of Zeal", "Band of the Violent Temperment", "Ring of the Violent Temperament",
    "Ring of Callous Aggression", "Band of Callous Aggression", "Runed Ring of the Kirin Tor",
    "Runed Band of the Kirin Tor", "The Lady's Promise", "Band of Stained Souls", "Ring of Carnelian and Bone",
    "Purloined Wedding Ring", "Ashen Band of Endless Vengeance", "Ashen Band of Unmatched Vengeance",
    "Skeleton Lord's Circle", "Seal of Many Mouths", "Band of the Bone Colossus", "Might of Blight",
    "Frostbrood Sapphire Ring", "Rotface's Rupturing Ring", "Thrice Fanged Signet", "Ring of Rotting Sinew",
    "Signet of Twilight", "Zarithrian's Offering", 42987, "Mirror of Truth", "Loatheb's Shadow",
    "Meteorite Whetstone", "Sphere of Red Dragon's Blood", "Fury of the Five Flights", "Grim Toll", "Comet's Trail",
    "Dark Matter", "Wrathstone", "Mjolnir Runestone", "Pyrite Infuser", "Needle-Encrusted Scorpion",
    "Death's Verdict", "Death's Choice", "Blood of the Old God", "Victor's Call", "Vengeance of the Forsaken",
    "Tiny Abomination in a Jar", "Whispering Fanged Skull", "Sharpened Twilight Scale", "Death's Bite", "Black Ice",
    "Demise", "Colossal Skull-Clad Cleaver", "Titansteel Destroyer", "Mojo Masked Crusher", "Betrayer of Humanity",
    "The Jawbone", "Armageddon", "Inevitable Defeat", "Voldrethar, Dark Blade of Oblivion", "Aesir's Edge",
    "Dark Edge of Depravity", "Hammer of Crushing Whispers", "Abaddon", "Stormedge", "Ironsoul", "Relentless Edge",
    "Edge of Ruin", "Marrowstrike", "Catastrophe", "Grievance", "Decimation", "Fleshrender", "Justicebringer",
    "Dual-blade Butcher", "Lothar's Edge", "Mor'kosh, the Bloodreaver", "Sharpened Obsidian Edged Blade",
    "Quel'Delar, Might of the Faithful", "Tyrannical Beheader", "Orca-Hunter's Harpoon", "Garfrost's Two-Ton Hammer",
    "Mourning Malice", "Shadowmourne", "Glorenzelg, High-Blade of the Silver Hand",
    "Oathbinder, Charge of the Ranger-General", "Bloodfall", "Warmace of Menethil", "Shadow's Edge", "Oxheart",
    "Citadel Enforcer's Claymore",
    # librams: worth their effect
    ("Libram of Three Truths", 150), ("Libram of Valiance", 110), ("Wrathful Gladiator's Libram of Fortitude", 100),
    ("Relentless Gladiator's Libram of Fortitude", 85), ("Furious Gladiator's Libram of Fortitude", 65),
    ("Libram of Discord", 60), ("Deadly Gladiator's Libram of Fortitude", 50), ("Libram of Radiance", 45),
    ("Savage Gladiator's Libram of Fortitude", 35),
]
# Protection:
PALADIN_PROT_WOTLK = [
    "Tempered Titansteel Helm", "Ground Tremor Helm", "Heroes' Redemption Faceguard", "Thane's Tainted Greathelm",
    "Armored Titanium Goggles", "Arcane-Shielded Helm", "Valorous Redemption Faceguard", "Helm of Vital Protection",
    "Platehelm of the Great Wyrm", "Conqueror's Aegis Faceguard", "Helm of the Faceless", "Ironbark Faceguard",
    "Valorous Aegis Faceguard", "Helm of the Crestfallen Challenger", "Turalyon's Faceguard of Triumph",
    "Liadrin's Faceguard of Triumph", "Turalyon's Faceguard of Conquest", "Liadrin's Faceguard of Conquest",
    "Judgement Heaume", "Judgement Helmet", "Faceplate of the Honorbound", "Headplate of the Honorbound",
    "Second Helm of the Executioner", "Broken Ram Skull Helm", "Sanctified Lightsworn Faceguard",
    "Lightsworn Faceguard", "Chained Military Gorget", "Pendant of the Nathrezim", "Drakescale Collar",
    "Medallion of the Disgraced", "Burning Skull Pendant", "Titanium Earthguard Chain", "Shadowseeker's Pendant",
    "Nexus War Champion Beads", "Boundless Ambition", "Heritage", "Bronze Pendant of the Vanir",
    "Necklace of Unerring Mettle", "Titanstone Pendant", "Shard of the Crystal Forest", "Mark of the Unyielding",
    "Fervor of the Protectorate", "The Warlord's Depravity", "Amulet of Autopsy", "The Arbiter's Muse",
    "Legionnaire's Gorget", "Endurance of the Infernal", "Fortitude of the Infernal", "Eskhandar's Links",
    "Fossilized Ammonite Choker", "Noose of Malachite", "Bile-Encrusted Medallion", "Marrowgar's Scratching Choker",
    "Iron Dwarf Smith Pauldrons", "Heroes' Redemption Shoulderguards", "Abomination Shoulderblades",
    "Spaulders of the Thalassian Defender", "Pauldrons of the Colossus", "Valorous Redemption Shoulderguards",
    "Pauldrons of Unnatural Death", "Burdened Shoulderplates", "Shoulderplates of the Deconstructor",
    "Conqueror's Aegis Shoulderguards", "Valorous Aegis Shoulderguards", "Regal Aurous Shoulderplates",
    "Turalyon's Shoulderguards of Triumph", "Liadrin's Shoulderguards of Triumph",
    "Turalyon's Shoulderguards of Conquest", "Liadrin's Shoulderguards of Conquest",
    "Pauldrons of the Silver Defender", "Sunreaver Defender's Pauldrons", "Shoulderplates of Enduring Order",
    "Shoulderguards of Enduring Order", "Shoulderplates of Frozen Blood", "Sanctified Lightsworn Shoulderguards",
    "Lightsworn Shoulderguards", "Boneguard Commander's Pauldrons", "Spaulders of the Blood Princes",
    "Durable Nerubhide Cape", "Cloak of the Enemy", "Tattered Castle Drape", "Cloak of Armed Strife",
    "Shadow of the Ghoul", "Platinum Mesh Cloak", "Cloak of the Shadowed Sun", "Titanskin Cloak",
    "Cloak of the Makers", "Saronite Animus Cloak", "Cloak of the Iron Council", "Gale-Proof Cloak",
    "Magni's Resolution", "Cairne's Endurance", "Cloak of the Unmoving Guardian",
    "Cloak of the Unflinching Guardian", "Pride of the Eredar", "Pride of the Demon Lord",
    "Eerie Runeblade Polisher", "Royal Crimson Cloak", "Cloak of Many Skins", "Sentinel's Winter Cloak",
    "Breastplate of the Solemn Council", "Heroes' Redemption Breastplate", "Sun-Emblazoned Chestplate",
    "Ziggurat Imprinted Chestguard", "Massive Skeletal Ribcage", "Valorous Redemption Breastplate",
    "Dragonstorm Breastplate", "Chestguard of the Exhausted", "Breastplate of Tormented Rage",
    "Unbreakable Chestguard", "Breastplate of the Timeless", "Conqueror's Aegis Breastplate",
    "Valorous Aegis Breastplate", "Chestplate of the Towering Monstrosity", "Hauberk of the Towering Monstrosity",
    "Turalyon's Breastplate of Triumph", "Liadrin's Breastplate of Triumph", "Breastplate of the White Knight",
    "Chestguard of the Warden", "Stoneskin Chestplate", "Turalyon's Breastplate of Conquest",
    "Liadrin's Breastplate of Conquest", "Icebound Bronze Cuirass", "Scourgelord's Frigid Chestplate",
    "Sanctified Lightsworn Chestguard", "Lightsworn Chestguard", "Ghoul Commander's Cuirass", "Blightborne Warplate",
    "Cataclysmic Chestguard", "Bracers of the Herald", "Bindings of Dark Will", "Bracers of Dalaran's Parapets",
    "Minion Bracers", "Bindings of the Hapless Prey", "Bracers of the Unholy Knight", "Mimiron's Inferno Couplings",
    "Flamewatch Armguards", "Bracers of Lost Sentiments", "Dreadscale Armguards", "Dreadscale Bracers",
    "Saronite Swordbreakers", "Bracers of the Shieldmaiden", "Armguards of the Shieldmaiden",
    "Bracers of Dark Reckoning", "Gargoyle Spit Bracers", "Horn-Tipped Gauntlets", "Heroes' Redemption Handguards",
    "Gauntlets of the Master", "Fireproven Gauntlets", "Refined Ore Gloves", "Gauntlets of the Water Revenant",
    "Valorous Redemption Handguards", "Gauntlets of the Disobedient", "Callous-Hearted Gauntlets",
    "Handguards of Revitalization", "Conqueror's Aegis Handguards", "Handguards of the Enclave",
    "Valorous Aegis Handguards", "Adamant Handguards", "Mercy's Hold", "Turalyon's Handguards of Triumph",
    "Liadrin's Handguards of Triumph", "Turalyon's Handguards of Conquest", "Liadrin's Handguards of Conquest",
    "Crystalline Citadel Gauntlets", "Sanctified Lightsworn Handguards", "Lightsworn Handguards",
    "Taldaram's Plated Fists", "Gauntlets of the Kraken", "Veincrusher Gauntlets", "Ancient Aligned Girdle",
    "The General's Steel Girdle", "Waistguard of the Tutor", "Waistguard of Living Iron", "Skadi's Iron Belt",
    "Waistguard of the Risen Knight", "Ablative Chitin Girdle", "Fleshless Girdle", "Shieldwarder Girdle",
    "Indestructible Plate Girdle", "Dragonslayer's Brace", "Stormtempered Girdle", "Girdle of the Pallid Knight",
    "Girdle of Bloodied Scars", "Belt of Bloodied Scars", "Girdle of the Nether Champion",
    "Belt of the Nether Champion", "Titanium Links of Lore", "Belt of Broken Bones", "Verdigris Chain Belt",
    "Ironrope Belt of Ymirjar", "Staggering Legplates", "Heroes' Redemption Legguards",
    "Legplates of Inescapable Death", "Bolstered Legplates", "Ley-Guardian's Legguards",
    "Legplates of the Infinite Drakonid", "Legplates of Sovereignty", "Valorous Redemption Legguards",
    "Dragon Brood Legguards", "Legplates of the Endless Void", "Conqueror's Aegis Legguards",
    "Gilded Steel Legplates", "Saronite Plated Legguards", "Wyrmguard Legplates", "Valorous Aegis Legguards",
    "Archaedas' Lost Legplates", "Legguards of Abandoned Fealty", "Turalyon's Legguards of Triumph",
    "Liadrin's Legguards of Triumph", "Turalyon's Legguards of Conquest", "Liadrin's Legguards of Conquest",
    "Legguards of Feverish Dedication", "Legplates of Feverish Dedication", "Pillars of Might",
    "Legplates of Frozen Granite", "Sanctified Lightsworn Legguards", "Lightsworn Legguards",
    "Deathforged Legplates", "Legguards of Lost Hope", "Sabatons of Draconic Vigor", "Greaves of Ancient Evil",
    "Tempered Titansteel Treads", "Inexorable Sabatons", "Plague-Impervious Boots", "Slaughterhouse Sabatons",
    "Sabatons of Endurance", "Kyzoc's Ground Stompers", "Greaves of the Iron Army", "Greaves of the Stonewarder",
    "Spiked Deathdealers", "Charred Saronite Greaves", "Boots of Heartfelt Repentance", "Dawnbreaker Greaves",
    "Dawnbreaker Sabatons", "Sabatons of the Lingering Vortex", "Greaves of the Lingering Vortex",
    "Boots of Kingly Upheaval", "Sollerets of Suffering", "Grinning Skull Greatboots", "Scourge Fanged Stompers",
    "Treads of Impending Resurrection", "Scion's Treads", "Dragonflight Great-Ring", "Keystone Great-Ring",
    "Band of Torture", "Nerubian Shield Ring", "Titanium Earthguard Ring", "Sand-Worn Band", "Gatekeeper",
    "Signet of the Accord", "Deflection Band", "Unsmashable Heavy Band", "Woeful Band",
    "Signet of the Impregnable Fortress", "Fate's Clutch", "Seal of Ulduar", "Signet of the Earthshaker",
    "Platinum Band of the Aesir", "The Leviathan's Coil", "Signet of Winter", "Mark of the Relentless",
    "Signet of the Traitor King", "Band of the Traitor King", "Loop of the Twin Val'kyr", "Band of the Twin Val'kyr",
    "Clutch of Fortification", "Signified Ring of Binding", "Runed Ring of Binding", "Ashen Band of Endless Courage",
    "Juggernaut Band", "Devium's Eternally Cold Ring", "Abomination's Bloody Ring", "Essence of Gossamer",
    "Seal of the Pantheon", "Figurine - Monarch Crab", "Valor Medal of the First War", "Bubbling Brightbrew Charm",
    "Offering of Sacrifice", "Rune of Repulsion", "Defender's Code", "Darkmoon Card: Greatness", "Repelling Charge",
    "Heart of Iron", "Royal Seal of King Llane", "Furnace Stone", "The Black Heart", "Satrina's Impeding Scarab",
    "Juggernaut's Vitality", "Fervor of the Frostborn", "Eitrigg's Oath", "Glyph of Indomitability",
    "Ick's Rotting Thumb", "Corpse Tongue Coin", "Sindragosa's Flawless Fang", "Corroded Skeleton Key",
    "Petrified Twilight Scale", "Red Sword of Courage", "Cloudstrider's Waraxe", "Infantry Assault Blade",
    "Slayer of the Lifeless", "Hailstorm", "Last Laugh", "Broken Promise", "Angry Dread",
    "Sorthalis, Hammer of the Watchers", "Shiver", "Serilas, Blood Blade of Invar One-Arm", "Stoneguard",
    "Legacy of Thunder", "Peacekeeper Blade", "Falric's Wrist-Chopper", "Rimefang's Claw", "Lucky Old Sun",
    "Stormpike Cleaver", "Hellscream Slicer", "Silverwing Defender", "Orgrim's Deflector", "Honor of the Fallen",
    "Blood and Glory", "Mithrios, Bronzebeard's Legacy", "Havoc's Call, Blade of Lordaeron Kings",
    "Troggbane, Axe of the Frostborne King", "Bloodvenom Blade", "Scourgeborne Waraxe", "The Facelifter",
    "Bonebreaker Scepter", "Royal Crest of Lordaeron", "Bulwark of the Noble Protector", "Leeka's Shield",
    "Wall of Terror", "Hero's Surrender", "The Skull of Ruin", "Barricade of Eternity", "Titansteel Shield Wall",
    "Titanguard", "Bulwark of Algalon", "The Boreal Guard", "Northern Barrier", "Shieldwall of the Breaker",
    "Crystal Plated Vanguard", "Forlorn Barrier", "Bulwark of the Royal Guard", "Aegis of the Coliseum",
    "Splintered Door of the Citadel", "Icecrown Glacial Wall", "Neverending Winter",
    # librams: worth their effect
    ("Libram of the Eternal Tower", 120), ("Libram of Defiance", 92), ("Libram of Valiance", 90),
    ("Libram of the Sacred Shield", 70), ("Libram of Obstruction", 45), ("Libram of Resurgence", 40),
]



# The guide's picks for each paladin spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Crusader piece alike): Naxxramas's Tier 7 and its pre-Ulduar picks, Ulduar's, the Trial's
# Tier 9 and the rest, Icecrown's Tier 10 (Holy its head and shoulders with Rot-Resistant Breastplate and Corrupted
# Silverplate Leggings) and the Ruby Sanctum's. Onyxia's level 80 pieces, open from Naxxramas here, keep their place.
PALADIN_HOLY_FLOORS_WOTLK = {
    "Abetment Bracers": 160, "Ashen Band of Endless Wisdom": 290, "Belt of the Frozen Reach": 260,
    "Bindings of Winter Gale": 230, "Boots of the Courageous": 300, "Conqueror's Aegis Gloves": 295,
    "Conqueror's Aegis Spaulders": 265, "Corrupted Silverplate Leggings": 460, "Crypt Keeper's Bracers": 275,
    "Girdle of the Frozen Reach": 260, "Leggings of the Awakening": 410, "Legwraps of the Awakening": 410,
    "Meteorite Crystal": 200, "Pharos Gloves": 345, "Royal Scepter of Terenas II": 1260,
    "Sabatons of the Courageous": 300, "Sanctified Lightsworn Spaulders": 360, "Soul Preserver": 185,
    "Starshine Circle": 205, "Val'anyr, Hammer of Ancient Kings": 1420, "Valorous Redemption Gloves": 220,
    "Valorous Redemption Spaulders": 235, "Valorous Redemption Tunic": 320, "Wyrmrest Necklace of Power": 185,
}
PALADIN_RET_FLOORS_WOTLK = {
    "Armbands of Bedlam": 335, "Ashen Band of Endless Vengeance": 505, "Astrylian's Sutured Cinch": 545,
    "Band of Callous Aggression": 325, "Brann's Signet Ring": 325, 42987: 230,
    "Drape of the Faceless General": 340, "Embrace of the Gladiator": 570, "Fleshrending Gauntlets": 605,
    "Frostbitten Fur Boots": 560, "Legguards of Ascension": 675, "Legplates of Ascension": 675,
    "Liadrin's Battleplate of Triumph": 710, "Melancholy Sabatons": 365, "Pendulum of Infinity": 340,
    "Penumbra Pendant": 460, "Ring of Callous Aggression": 325, "Sanctified Lightsworn Battleplate": 840,
    "Sanctified Lightsworn Helmet": 780, "Sanctified Lightsworn Legplates": 805,
    "Sanctified Lightsworn Shoulderplates": 620, "Shadowmourne": 4190, "Shadowvault Slayer's Cloak": 445,
    "Sharpened Twilight Scale": 265, "Soul-Devouring Cinch": 475, "Tiny Abomination in a Jar": 265,
    "Turalyon's Battleplate of Triumph": 710, "Umbrage Armbands": 460, "Valorous Redemption Chestpiece": 555,
}
PALADIN_PROT_FLOORS_WOTLK = {
    "Bindings of the Hapless Prey": 275, "Broken Ram Skull Helm": 725, "Corpse Tongue Coin": 210,
    "Dreadscale Armguards": 345, "Dreadscale Bracers": 345, "Fate's Clutch": 305, "Greaves of the Iron Army": 435,
    "Hellscream Slicer": 625, "Petrified Twilight Scale": 220, "Sanctified Lightsworn Chestguard": 780,
    "Sanctified Lightsworn Handguards": 555, "Sanctified Lightsworn Shoulderguards": 570, "Seal of Ulduar": 250,
    "Shadow of the Ghoul": 225, "Shieldwarder Girdle": 400, "Shoulderplates of the Deconstructor": 425,
    "Stormpike Cleaver": 625, "Unbreakable Chestguard": 580,
}

# Hunter: Warcraft Tavern's Wrath sets for Beast Mastery, Marksmanship and Survival, from the first dungeons (fresh
# 80) through each tier. The three specs' lists are nearly the same, so they share one; their weights tell them
# apart. Tier 9 comes as Windrunner's Battlegear (Alliance) and Windrunner's Pursuit (Horde), each side seeing
# its own. The melee weapon only carries stats. Darkmoon Card: Greatness by its item id (44253): the agility one of
# the four cards of that name.
HUNTER_COMMON_WOTLK = [
    # head
    "Heroes' Cryptstalker Headpiece", "Truesight Ice Blinders", "Arc-Scorched Helmet", "Helm of the Vast Legions",
    "Plunderer's Helmet", "King Dred's Helm", "Valorous Cryptstalker Headpiece", "Blue Aspect Helm",
    "Helm of the Grave", "Hyaline Helm of the Sniper", "Boundless Gaze", "Conqueror's Scourgestalker Headpiece",
    "Valorous Scourgestalker Headpiece", "Helm of the Furnace Master", "Windrunner's Headpiece of Triumph",
    "Windrunner's Headpiece of Conquest", "Dragonstalker's Helm", "Sunreaver Ranger's Helm",
    "Helm of the Silver Ranger", "Coif of the Brooding Dragon", "Helm of the Brooding Dragon",
    "Ahn'Kahar Blood Hunter's Headpiece", "Sanctified Ahn'Kahar Blood Hunter's Headpiece", "Snowserpent Mail Helm",
    "Taldron's Short-Sighted Helm",
    # neck
    "Gem of Imprisoned Vassals", "Pendant of the Outcast Hero", "Titanium Impact Choker",
    "Necklace of Arcane Spheres", "Necklace of the Chrono-Lord", "Favor of the Dragon Queen",
    "Pendant of the Dragonsworn", "Icy Blast Amulet", "Fool's Trial", "Pendulum of Infinity",
    "Seed of Budding Carnage", "Nymph Heart Charm", "Charge of the Eredar", "Charge of the Demon Lord",
    "Collar of Unending Torment", "Collar of Ceaseless Torment", "Wodin's Lucky Necklace", "Choker of the Abyss",
    "Sindragosa's Cruel Claw", "Rimetooth Pendant",
    # shoulders
    "Spaulders of Egotism", "Pauldrons of Havoc", "Heroes' Cryptstalker Spaulders",
    "Spaulders of the Careless Thief", "Spaulders of the Abomination", "Spaulders of the Black Arrow",
    "Spaulders of Lost Secrets", "Valorous Cryptstalker Spaulders", "Upstanding Spaulders",
    "Pauldrons of the Abandoned", "Shoulderpads of Secret Arts", "Conqueror's Scourgestalker Spaulders",
    "Valorous Scourgestalker Spaulders", "Mantle of Fiery Vengeance", "Shoulderpads of the Monolith",
    "Windrunner's Spaulders of Triumph", "Windrunner's Spaulders of Conquest", "Pauldrons of the Devourer",
    "Epaulets of the Devourer", "Pauldrons of the Shadow Hunter", "Pauldrons of the Timeless Hunter",
    "Ironaya's Discarded Mantle", "Treacherous Shoulderpads", "Ahn'Kahar Blood Hunter's Spaulders",
    "Sanctified Ahn'Kahar Blood Hunter's Spaulders", "Dual-Bladed Pauldrons",
    # back
    "Shawl of the Shattered Giant", "Cloak of Mastery", "Cloak of Darkening", "Ice Striker's Cloak",
    "Cloak of the Gushing Wound", "Embrace of Sorrow", "Drape of the Deadly Foe", "Aged Winter Cloak",
    "Hammerhead Sharkskin Cloak", "Drape of the Faceless General", "Drape of Icy Intent", "Drape of the Lithe",
    "Sylvanas' Cunning", "Vereesa's Dexterity", "Cloak of Serrated Blades", "Cloak of the Silver Covenant",
    "Cloak of the Untamed Predator", "Drape of the Untamed Predator", "Shadowvault Slayer's Cloak",
    "Recovered Scarlet Onslaught Cape",
    # chest
    "Tunic of the Lost Pack", "Heroes' Cryptstalker Tunic", "Darkheart Chestguard", "Aviary Guardsman's Hauberk",
    "Razorstrike Breastplate", "Hauberk of the Arcane Wraith", "Tunic of Masked Suffering",
    "Chestguard of Flagrant Prowess", "Valorous Cryptstalker Tunic", "Tunic of Indulgence",
    "Embrace of the Gladiator", "Conqueror's Scourgestalker Tunic", "Valorous Scourgestalker Tunic",
    "Chestguard of Insidious Intent", "Tunic of the Limber Stalker", "Cuirass of Cruel Intent",
    "Breastplate of Cruel Intent", "Windrunner's Tunic of Triumph", "Windrunner's Tunic of Conquest",
    "Vest of Shifting Shadows", "Armor of Shifting Shadows", "Crusader's Dragonscale Breastplate",
    "Vest of Calamitous Fate", "Cuirass of Calamitous Fate", "Ahn'Kahar Blood Hunter's Tunic",
    "Sanctified Ahn'Kahar Blood Hunter's Tunic", "Longstrider's Vest", "Carapace of Forgotten Kings",
    # wrists
    "Armguard of the Tower Archer", "Bands of Anxiety", "Advanced Tooled-Leather Bands", "Cuffs of Dark Shadows",
    "Dragonfriend Bracers", "Interwoven Scale Bracers", "Bracers of the Smothering Inferno", "Slime Stream Bands",
    "Sinner's Bindings", "Arachnoid Gold Band", "Fluxing Energy Coils", "Frost-bound Chain Bracers",
    "Solar Bindings", "Bracers of the Silent Massacre", "Bracers of the Untold Massacre",
    "Armbands of Dark Determination", "Bracers of Dark Determination", "Crusader's Dragonscale Bracers",
    "Scourge Hunter's Vambraces", "Toskk's Maximized Wristguards", "Icecrown Rampart Bracers", "Umbrage Armbands",
    # hands
    "Rusted-Link Spiked Gauntlets", "Heroes' Cryptstalker Handguards", "Handgrips of the Savage Emissary",
    "Grips of the Beast God", "Frosted Adroit Handguards", "Gloves of Calculated Risk",
    "Valorous Cryptstalker Handguards", "Gloves of Fast Reactions", "Gloves of the Steady Hand",
    "Conqueror's Scourgestalker Handguards", "Valorous Scourgestalker Handguards", "Gloves of the Stonereaper",
    "Gloves of the Endless Dark", "Gloves of Unerring Aim", "Gloves of Taut Grip",
    "Windrunner's Handguards of Triumph", "Windrunner's Handguards of Conquest", "Sunreaver Assassin's Gloves",
    "Gloves of the Silver Assassin", "Gloves of the Dark Exile", "Ahn'Kahar Blood Hunter's Handguards",
    "Sanctified Ahn'Kahar Blood Hunter's Handguards", "Anub'ar Stalker's Gloves", "Scourge Stranglers",
    "Logsplitters",
    # waist
    "Belt of Dragons", "Death-warmed Belt", "Spectral Rider's Girdle", "Blistered Belt of Decay",
    "Vereesa's Silver Chain Belt", "Sovereign's Belt", "Belt of Tasseled Lanterns", "Depraved Linked Belt",
    "Torn Web Wrapping", "Stalk-Skin Belt", "Soul-Devouring Cinch", "Belt of the Betrayed", "Relic Hunter's Cord",
    "Belt of the Ardent Marksman", "Belt of the Blood Pit", "Waistguard of Deathly Dominion",
    "Belt of Deathly Dominion", "Belt of the Pitiless Killer", "Belt of the Merciless Killer",
    "Nerub'ar Stalker's Cord", "Astrylian's Sutured Cinch", "Band of the Night Raven", "Linked Scourge Vertebrae",
    # legs
    "Heroes' Cryptstalker Legguards", "Giantmaim Legguards", "Leggings of the Stone Halls",
    "Azure Ringmail Leggings", "Ravenous Leggings of the Furbolg", "Leggings of Failed Escape",
    "Valorous Cryptstalker Legguards", "Leggings of the Honored", "Leggings of Colossal Strides",
    "Leggings of Fleeting Moments", "Legguards of Cunning Deception", "Conqueror's Scourgestalker Legguards",
    "Valorous Scourgestalker Legguards", "Saronite Mesh Legguards", "Leggings of the Tireless Sentry",
    "Darkcore Leggings", "Windrunner's Legguards of Triumph", "Windrunner's Legguards of Conquest",
    "Leggings of the Lurking Threat", "Legguards of the Lurking Threat", "Draconic Bonesplinter Legguards",
    "Leggings of Swift Reflexes", "Leggings of Northern Lights", "Ahn'Kahar Blood Hunter's Legguards",
    "Sanctified Ahn'Kahar Blood Hunter's Legguards",
    # feet
    "Boots of the Worshiper", "Trespasser's Boots", "Twin-Headed Boots", "Slag Footguards",
    "Dragon Slayer's Sabatons", "Footpads of Silence", "Boots of the Renewed Flight", "Crippled Treads",
    "Pack-Ice Striders", "Dawnwalkers", "Boots of Captain Ellis", "Greaves of Swift Vengeance",
    "Boots of Living Scale", "Brass-lined Boots", "Tempered Mercury Greaves", "Greaves of Ruthless Judgment",
    "Sabatons of Ruthless Judgment", "Icewalker Treads", "Treads of the Icewalker", "Warsong Poacher's Greaves",
    "Sentinel Scouting Greaves", "Rock-Steady Treads", "Treads of the Invader", "Frostbitten Fur Boots",
    "Treads of the Wasteland", "Taldron's Long Neglected Boots", "Returning Footfalls",
    # rings
    "Surge Needle Ring", "Greatring of Collision", "Band of the Kirin Tor", "Sealing Ring of Grobbulus",
    "Titanium Impact Band", "Stained-Glass Shard Ring", "Mobius Band", "Strong-Handed Ring",
    "Ring of Invincibility", "Inscribed Band of the Kirin Tor", "Brann's Signet Ring", "Brann's Sealing Ring",
    "Loop of the Agile", "Band of Lights", "Cindershard Ring", "Metallic Loop of the Sufferer",
    "Band of Callous Aggression", "Ring of Callous Aggression", "Planestalker Band", "Planestalker Signet",
    "Dexterous Brightstone Ring", "Inscribed Signet of the Kirin Tor", "Band of Draconic Guile",
    "Circlet of True Sight", "Ashen Band of Endless Vengeance", "Frostbrood Sapphire Ring",
    "Saurfang's Cold-Forged Band", "Signet of Twilight",
    # trinkets
    44253, "Mirror of Truth", "Sphere of Red Dragon's Blood", "Incisor Fragment",
    "Meteorite Whetstone", "Grim Toll", "Fury of the Five Flights", "Dark Matter", "Mjolnir Runestone",
    "Comet's Trail", "Pyrite Infuser", "Death's Choice", "Death's Verdict", "Wrathstone",
    "Needle-Encrusted Scorpion", "Mark of Supremacy", "Banner of Victory", "Deathbringer's Will",
    "Whispering Fanged Skull", "Herkuml War Token", "Sharpened Twilight Scale",
    # weapons (stat sticks)
    "Black Ice", "Wraith Spear", "Claymore of Ancient Power", "Staff of the Plague Beast", "Staff of Trickery",
    "Lightning Giant Staff", "Runeblade of Demonstrable Power", "Journey's End", "Betrayer of Humanity",
    "The Undeath Carrier", "Cryptfiend's Bite", "Origin of Nightmares", "Dreambinder",
    "Lotrafen, Spear of the Damned", "Stormrune Edge", "Dark Edge of Depravity", "Hoperender", "Hellion Glaive",
    "Archon Glaive", "Twin's Pact", "Lupine Longstaff", "Fleshrender", "Decimation", "Edge of Agony", "Reckoning",
    "Oathbinder, Charge of the Ranger-General", "Tainted Twig of Nordrassil", "Hersir's Greatspear", "Bloodfall",
    # ranged
    "Nerubian Conquerer", "Drake-Mounted Crossbow", "Accursed Bow of the Elite", "Nesingwary 4000",
    "Pierce's Pistol", "Envoy of Mortality", "Arrowsong", "Skyforge Crossbow", "Magnetized Projectile Emitter",
    "Giant's Bane", "Siren's Cry", "Fezzik's Autocannon", "BRK-1000", "Death's Head Crossbow", "Talonstrike",
    "Widebarrel Flintlock", "The Diplomat", "Rowan's Rifle of Silver Bullets", "Deliverance", "Avalanche",
    "Rifle of the Platinum Guard", "Fal'inrush, Defender of Quel'thalas", "Zod's Repeating Longbow",
    "Windrunner's Heartseeker", "Njorndar Bone Bow",
]












# Druids: Warcraft Tavern's Wrath sets for Balance, Feral (cat), Feral (bear) and Restoration, from the first
# dungeons (fresh 80) through each tier and the Ruby Sanctum; each side's name of a Trial of the Crusader piece
# (and the tier 9 sets, Malfurion's and Runetotem's) alike. Idols count for what their effect adds; a feral
# weapon only for its feral attack power. Darkmoon Card: Greatness by its item id (44253: the agility one).
# Balance
DRUID_BALANCE_WOTLK = [
    # head
    "Heroes' Dreamwalker Cover", "Enamored Cowl", "Greensight Gogs", "Valorous Dreamwalker Cover", "Gothik's Cowl",
    "Valorous Nightsong Cover", "Conqueror's Nightsong Cover", "Crown of Luminescence",
    "Malfurion's Cover of Triumph", "Runetotem's Cover of Triumph", "Stormrage Crown", "Lasherweave Cover",
    "Sanctified Lasherweave Cover",
    # neck
    "Chain of the Ancient Wyrm", "Necklace of the Glittering Chamber", "Circle of Arcane Streams",
    "Chain of Latent Energies", "Pendant of the Shallow Grave", "Wyrmrest Necklace of Power", "Cosmic Lights",
    "Thunderstorm Amulet", "Pendant of Fiery Havoc", "Sapphire Amulet of Renewal", "Unblinking Eye",
    "Cry of the Val'kyr", "Wail of the Val'kyr", "Blood Queen's Crimson Choker", "Amulet of the Silent Eulogy",
    "Bone Sentinel's Amulet",
    # shoulders
    "Heroes' Dreamwalker Mantle", "Miasma Mantle", "Spaulders of the Monstrosity", "Valorous Dreamwalker Mantle",
    "Mantle of the Corrupted", "Amice of Inconceivable Horror", "Valorous Nightsong Mantle",
    "Shoulderpads of Dormant Energies", "Conqueror's Nightsong Mantle", "Malfurion's Mantle of Triumph",
    "Runetotem's Mantle of Triumph", "Lasherweave Mantle", "Sanctified Lasherweave Mantle",
    # back
    "Disguise of the Kumiho", "Deathchill Cloak", "Shroud of the Citadel", "Dark Shroud of the Scourge",
    "Drape of the Messenger", "Pennant Cloak", "Cape of the Unworthy Wizard", "Shroud of Luminosity",
    "Drape of Mortal Downfall", "Sunglimmer Cloak", "Aethas' Intensity", "Jaina's Radiance",
    "Drape of the Sunreavers", "Drape of Bitter Incantation", "Shroud of Displacement", "Cloak of Displacement",
    "Frostbinder's Shredded Cape", "Greatcloak of the Turned Champion", "Cloak of Burning Dusk",
    # chest
    "Heroes' Dreamwalker Vestments", "Gown of the Spell-Weaver", "Gown of Blaumeux",
    "Valorous Dreamwalker Vestments", "Valorous Nightsong Vestments", "Vestments of the Blind Denizen",
    "Raiments of the Iron Council", "Conqueror's Nightsong Vestments", "Malfurion's Vestments of Triumph",
    "Runetotem's Vestments of Triumph", "Lasherweave Vestment", "Sanctified Lasherweave Vestment",
    # wrists
    "Combustion Bracers", "Wraps of the Astral Traveler", "Preceptor's Bindings", "Resurgent Phantom Bindings",
    "Esteemed Bindings", "Unsullied Cuffs", "Bindings of the Expansive Mind", "Grasps of Reason",
    "Bracers of the Broodmother", "Bracers of Unleashed Magic", "Bejeweled Wizard's Bracers",
    "Bindings of the Autumn Willow", "Bracers of the Autumn Willow", "Dark Essence Bindings",
    "Bindings of Dark Essence", "Bindings of the Ashen Saint", "Armbands of the Ashen Saint",
    "The Lady's Brittle Bracers", "Bracers of Eternal Dreaming", "Ether-Soaked Bracers", "Bracers of Fiery Night",
    "Phaseshifter's Bracers",
    # hands
    "Pulsar Gloves", "Heroes' Dreamwalker Gloves", "Ebonweave Gloves", "Gloves of Dark Gestures",
    "Gloves of Glistening Runes", "Valorous Dreamwalker Gloves", "Gloves of Grandeur", "Pharos Gloves",
    "Gloves of the Frozen Glade", "Malfurion's Gloves of Triumph", "Runetotem's Gloves of Triumph",
    "Lasherweave Gloves", "Sanctified Lasherweave Gloves", "Gunship Captain's Mittens", "San'layn Ritualist Gloves",
    "Changeling Gloves",
    # waist
    "Binding of the Dragon Matriarch", "Plush Sash of Guzbah", "Agonal Sash", "Sash of Mortal Desire",
    "Leash of Heedless Magic", "Cincture of Polarity", "Belt of False Dignity", "Starwatcher's Binding",
    "Sash of Ancient Power", "Star-beaded Clutch", "Belt of Biting Cold", "Cord of Biting Cold",
    "Belt of Pale Thorns", "Cord of Pale Thorns", "Belt of the Tenebrous Mist", "Cord of the Tenebrous Mist",
    "Professor's Bloodied Smock", "Crushing Coldwraith Belt",
    # legs
    "Heroes' Dreamwalker Trousers", "Leggings of Sapphiron", "Leggings of the Instructor",
    "Leggings of the Wanton Spellcaster", "Leggings of Atrophy", "Valorous Dreamwalker Trousers",
    "Legguards of the Boneyard", "Valorous Nightsong Trousers", "Conqueror's Nightsong Trousers",
    "Leggings of the Enslaved Idol", "Leggings of the Awakening", "Legwraps of the Awakening",
    "Pants of the Soothing Touch", "Leggings of the Soothing Touch", "Malfurion's Trousers of Triumph",
    "Runetotem's Trousers of Triumph", "Leggings of Woven Death", "Plaguebringer's Stained Pants",
    "Lasherweave Trousers", "Sanctified Lasherweave Trousers",
    # feet
    "Treads of the False Oracle", "Footsteps of Malygos", "Xintor's Expeditionary Boots", "Sandals of Crimson Fury",
    "Arcanic Tramplers", "Boots of Impetuous Ideals", "Boots of Forlorn Wishes", "Spellslinger's Slippers",
    "Starlight Treads", "Boots of Fiery Resolution", "Sandals of the Mourning Widow", "Boots of the Mourning Widow",
    "Boots of the Icy Floe", "Footpads of the Icy Floe", "Boots of the Harsh Winter",
    "Boots of the Unrelenting Storm", "Deathfrost Boots", "Plague Scientist's Boots", "Boots of the Frozen Seed",
    # rings
    "Nebula Band", "Shimmering Seal", "Signet of Soft Lament", "Signet of the Malevolent",
    "Band of Channeled Magic", "Ring of the Fated", "Titanium Spellshock Ring", "Lost Jewel",
    "Signet of Manifested Pain", "Ring of Decaying Beauty", "Conductive Seal", "Pyrelight Circle",
    "Inscribed Signet of the Kirin Tor", "Lurid Manifestation", "Band of Deplorable Violence", "Firestorm Band",
    "Firestorm Ring", "Band of the Invoker", "Ashen Band of Endless Destruction", "Ring of Rapid Ascent",
    "Valanar's Other Signet Ring", "Loop of the Endless Labyrinth", "Saviana's Tribute",
    # trinkets
    "Eye of the Broodmother", "Embrace of the Spider", "Sundial of the Exiled", "Mark of the War Prisoner",
    "Pendulum of Telluric Currents", "Je'Tze's Bell", "Dying Curse", "Extract of Necromantic Power",
    "Illustration of the Dragon Soul", "Scale of Fates", "Flare of the Heavens", "Living Flame",
    "Elemental Focus Stone", "Pandora's Plea", "Reign of the Dead", "Reign of the Unliving",
    "Dislodged Foreign Object", "Phylactery of the Nameless Lich", "Charred Twilight Scale", "Muradin's Spyglass",
    # weapons
    "Aesuga, Hand of the Ardent Champion", "Icecore Staff", "Hammer of the Astral Plane", "The Soulblade",
    "Blade of Dormant Memories", "Greatstaff of the Nexus", "Torch of Holy Fire", "Haunting Call", "Damnation",
    "Val'anyr, Hammer of Ancient Kings", "Starshard Edge", "Staff of Endless Winter", "Soulscribe",
    "Suffering's End", "Misery's End", "Barb of Tarasque", "Blade of Tarasque", "Heartsmasher", "Heartcrusher",
    "Royal Scepter of Terenas II", "Tel'thas, Dagger of the Blood King", "Frozen Bonespike",
    "Archus, Greatstaff of Antonidas", "Nibelung", "Halion, Staff of Forgotten Love",
    # off-hands
    "Igniter Rod", "Ward of the Violet Citadel", "Watchful Eye", "Accursed Spine", "Surplus Limb", "Cosmos",
    "Ironmender", "Talisman of Heedless Sins", "Symbol of Transgression", "Mystifying Charm",
    "Chalice of Searing Light", "Lightbane Focus", "Chalice of Benedictus", "Shadow Silk Spindle",
    "Sundial of Eternal Dusk", "Scourgelord's Baton",
    # idols
    ("Idol of Steadfast Renewal", 40), ("Idol of Lunar Fury", 60), ("Idol of the Shooting Star", 80),
    ("Idol of the Crying Wind", 70), ("Idol of the Lunar Eclipse", 110),
]
# Feral (cat)
DRUID_CAT_WOTLK = [
    # head
    "Heroes' Dreamwalker Headguard", "Helm of the Vast Legions", "Weakness Spectralizers",
    "Valorous Dreamwalker Headguard", "Hood of the Exodus", "Valorous Nightsong Headguard",
    "Mimiron's Flight Goggles", "Guise of the Midgard Serpent", "Mask of Distant Memory",
    "Conqueror's Nightsong Headguard", "Garona's Guise", "Malfurion's Headguard of Triumph",
    "Runetotem's Headguard of Triumph", "Hood of Lethal Intent", "Mask of Lethal Intent", "Stormrage Coverlet",
    "Frayed Scoundrel's Cap", "Lasherweave Headguard", "Sanctified Lasherweave Headguard",
    "Discarded Bag of Entrails", "Geistlord's Punishment Sack",
    # neck
    "Pendant of the Dragonsworn", "Gem of Imprisoned Vassals", "Collar of Dissolution", "Titanium Impact Choker",
    "Pendant of the Outcast Hero", "Seed of Budding Carnage", "Might of the Leviathan",
    "Ancient Pendant of Arathor", "Favor of the Dragon Queen", "Fool's Trial", "Pendulum of Infinity",
    "Frigid Strength of Hodir", "Broach of the Wailing Night", "Charge of the Demon Lord", "Charge of the Eredar",
    "Collar of Ceaseless Torment", "Collar of Unending Torment", "Wodin's Lucky Necklace", "Barbed Ymirheim Choker",
    "Sindragosa's Cruel Claw", "Rimetooth Pendant", "Precious's Putrid Collar",
    # shoulders
    "Heroes' Dreamwalker Shoulderpads", "Trollwoven Spaulders", "Spaulders of Resumed Battle",
    "Valorous Dreamwalker Shoulderpads", "Concealment Shoulderpads", "Spaulders of Egotism",
    "Valorous Nightsong Shoulderpads", "Treacherous Shoulderpads", "Shoulderpads of the Infamous Knave",
    "Bewildering Shoulderpads", "Shoulderpads of the Intruder", "Conqueror's Nightsong Shoulderpads",
    "Shoulderpads of the Monolith", "Malfurion's Shoulderpads of Triumph", "Runetotem's Shoulderpads of Triumph",
    "Spaulders of the Snow Bandit", "Shoulderpads of the Snow Bandit", "Duskstalker Shoulderpads",
    "Duskstalker Pauldrons", "Spaulders of Black Betrayal", "Lasherweave Shoulderpads",
    "Sanctified Lasherweave Shoulderpads", "Skinned Whelp Shoulders", "Cultist's Bloodsoaked Spaulders",
    # back
    "Cloak of Mastery", "Cloak of Darkening", "Cloak of the Gushing Wound", "Ice Striker's Cloak",
    "Drape of the Faceless General", "Shawl of the Shattered Giant", "Drape of the Undefeated",
    "Drape of the Deadly Foe", "Aged Winter Cloak", "Hammerhead Sharkskin Cloak", "Drape of Icy Intent",
    "Drape of the Skyborn", "Drape of the Lithe", "Vereesa's Dexterity", "Sylvanas' Cunning",
    "Cloak of the Silver Covenant", "Cloak of Serrated Blades", "Drape of the Untamed Predator",
    "Cloak of the Untamed Predator", "Accursed Crawling Cape", "Recovered Scarlet Onslaught Cape",
    "Shadowvault Slayer's Cloak", "Shawl of Nerubian Silk",
    # chest
    "Blade-Scarred Tunic", "Heroes' Dreamwalker Raiments", "Tunic of Dislocation", "Chestguard of the Recluse",
    "Valorous Dreamwalker Raiments", "Tunic of Indulgence", "Embrace of the Gladiator", "Winter's Icy Embrace",
    "Valorous Nightsong Raiments", "Conqueror's Nightsong Raiments", "Tunic of the Limber Stalker",
    "Malfurion's Raiments of Triumph", "Runetotem's Raiments of Triumph", "Cuirass of Calamitous Fate",
    "Vest of Calamitous Fate", "Armor of Shifting Shadows", "Vest of Shifting Shadows", "Knightbane Carapace",
    "Lasherweave Raiment", "Sanctified Lasherweave Raiment", "Chestguard of the Frigid Noose",
    "Ikfirus's Sack of Wonder",
    # wrists
    "Cuffs of Dark Shadows", "Wristwraps of the Cutthroat", "Dragonfriend Bracers", "Advanced Tooled-Leather Bands",
    "Drake-Champion's Bracers", "Thrusting Bands", "Sinner's Bindings", "Fluxing Energy Coils", "Solar Bindings",
    "Mechanist's Bindings", "Armbands of the Wary Lookout", "Bracers of Dark Determination",
    "Armbands of Dark Determination", "Bracers of Swift Death", "Toskk's Maximized Wristguards",
    "Vambraces of the Frost Wyrm Queen", "Umbrage Armbands",
    # hands
    "Rapid Attack Gloves", "Heroes' Dreamwalker Handgrips", "Gilt-Edged Leather Gauntlets", "Charged-Bolt Grips",
    "Frosted Adroit Handguards", "Dislocating Handguards", "Gloves of Fast Reactions",
    "Valorous Dreamwalker Handgrips", "Valorous Nightsong Handgrips", "Conqueror's Nightsong Handgrips",
    "Gloves of the Endless Dark", "Gloves of the Stonereaper", "Gloves of Smoldering Touch",
    "Gloves of the Argent Fanatic", "Malfurion's Handgrips of Triumph", "Runetotem's Handgrips of Triumph",
    "Gloves of the Silver Assassin", "Sunreaver Assassin's Gloves", "Aldriana's Gloves of Secrecy",
    "Lasherweave Handgrips", "Sanctified Lasherweave Handgrips", "Scourge Stranglers",
    # waist
    "Jorach's Crocolisk Skin Belt", "Sharp-Barbed Leather Belt", "Stalk-Skin Belt", "Belt of the Tortured",
    "Soul-Devouring Cinch", "Relic Hunter's Cord", "Death-warmed Belt", "Belt of the Twilight Assassin",
    "Belt of the Merciless Killer", "Belt of the Pitiless Killer", "Nimble Climber's Belt", "Flayer's Black Belt",
    "Astrylian's Sutured Cinch", "Vengeful Noose", "Soulthief's Braided Belt",
    # legs
    "Heroes' Dreamwalker Legguards", "Gored Hide Legguards", "Mind-Expanding Leggings", "Leggings of the Honored",
    "Valorous Dreamwalker Legguards", "Legguards of Cunning Deception", "Conqueror's Nightsong Legguards",
    "Leggings of Wavering Shadow", "Valorous Nightsong Legguards", "Leggings of Swift Reflexes",
    "Leggings of Brazen Trespass", "Malfurion's Legguards of Triumph", "Runetotem's Legguards of Triumph",
    "Leggings of the Broken Beast", "Legwraps of the Broken Beast", "Bladeborn Leggings", "Fleshwerk Leggings",
    "Lasherweave Legguards", "Sanctified Lasherweave Legguards", "Ivory-Inlaid Leggings", "Gangrenous Leggings",
    # feet
    "Boots of the Worshiper", "Boots of the Neverending Path", "Boots of the Whirling Mist",
    "Footwraps of Vile Deceit", "Dawnwalkers", "Boots of Captain Ellis", "Footpads of Silence",
    "Runed Ironhide Boots", "Flamestalker Boots", "Treads of Dismal Fortune", "Treads of the Invader",
    "Treads of the Icewalker", "Icewalker Treads", "Acidmaw Boots", "Acidmaw Treads", "Footpads of Impending Death",
    "Blighted Leather Footpads", "Frostbitten Fur Boots", "Taldaram's Soft Slippers",
    # rings
    "Surge Needle Ring", "Greatring of Collision", "Inscribed Band of the Kirin Tor", "Titanium Impact Band",
    "Circle of Death", "Strong-Handed Ring", "Ring of Invincibility", "Brann's Signet Ring", "Band of Lights",
    "Brann's Sealing Ring", "Cindershard Ring", "Seal of the Betrayed King", "Loop of the Agile",
    "Band of Draconic Guile", "Uruka's Band of Zeal", "Ring of Callous Aggression", "Band of Callous Aggression",
    "Planestalker Signet", "Planestalker Band", "Dexterous Brightstone Ring", "Ashen Band of Endless Vengeance",
    "Band of the Bone Colossus", "Frostbrood Sapphire Ring", "Saurfang's Cold-Forged Band", "Signet of Twilight",
    # trinkets
    44253, "Mirror of Truth", "Loatheb's Shadow", "Meteorite Whetstone", "Incisor Fragment", "Grim Toll",
    "Mjolnir Runestone", "Comet's Trail", "Dark Matter", "Wrathstone", "Death's Verdict", "Death's Choice",
    "Deathbringer's Will", "Whispering Fanged Skull", "Sharpened Twilight Scale",
    # weapons
    "Black Ice", "Staff of the Plague Beast", "Wraith Spear", "Demise", "Titansteel Destroyer", "Journey's End",
    "Inevitable Defeat", "Cryptfiend's Bite", "Dreambinder", "Dark Edge of Depravity", "Tortured Earth",
    "Hammer of Crushing Whispers", "Hoperender", "Spire of Withering Dreams", "Silvery Sylvan Stave",
    "Staff of Feral Furies", "Lotrafen, Spear of the Damned", "Lupine Longstaff", "Twin's Pact", "Archon Glaive",
    "Hellion Glaive", "Oathbinder, Charge of the Ranger-General", "Distant Land", "Cryptmaker",
    # idols
    ("Idol of the Ravenous Beast", 60), ("Idol of Mutilation", 130), ("Idol of the Crying Moon", 190),
]
# Feral (bear)
DRUID_BEAR_WOTLK = [
    # head
    "Weakness Spectralizers", "Helm of the Vast Legions", "Heroes' Dreamwalker Headguard", "Hood of the Exodus",
    "Valorous Dreamwalker Headguard", "Cover of Silence", "Mimiron's Flight Goggles", "Garona's Guise",
    "Conqueror's Nightsong Headguard", "Valorous Nightsong Headguard", "Guise of the Midgard Serpent",
    "Mask of Distant Memory", "Malfurion's Headguard of Triumph", "Runetotem's Headguard of Triumph",
    "Hood of Lethal Intent", "Mask of Lethal Intent", "Lasherweave Headguard", "Sanctified Lasherweave Headguard",
    "Geistlord's Punishment Sack",
    # neck
    "Pendant of the Outcast Hero", "Titanium Earthguard Chain", "Amulet of Autopsy", "Chained Military Gorget",
    "Boundless Ambition", "Favor of the Dragon Queen", "Pendulum of Infinity", "Bronze Pendant of the Vanir",
    "Frigid Strength of Hodir", "Seed of Budding Carnage", "Mark of the Unyielding", "Endurance of the Infernal",
    "Fortitude of the Infernal", "Charge of the Demon Lord", "Charge of the Eredar", "Bile-Encrusted Medallion",
    "Precious's Putrid Collar", "Sindragosa's Cruel Claw",
    # shoulders
    "Trollwoven Spaulders", "Heroes' Dreamwalker Shoulderpads", "Spaulders of Resumed Battle",
    "Valorous Dreamwalker Shoulderpads", "Concealment Shoulderpads", "Shoulderpads of the Intruder",
    "Conqueror's Nightsong Shoulderpads", "Valorous Nightsong Shoulderpads", "Treacherous Shoulderpads",
    "Malfurion's Shoulderpads of Triumph", "Runetotem's Shoulderpads of Triumph", "Spaulders of the Snow Bandit",
    "Shoulderpads of the Snow Bandit", "Duskstalker Shoulderpads", "Duskstalker Pauldrons",
    "Lasherweave Shoulderpads", "Sanctified Lasherweave Shoulderpads", "Cultist's Bloodsoaked Spaulders",
    "Skinned Whelp Shoulders",
    # back
    "Cloak of the Gushing Wound", "Gale-Proof Cloak", "Ice Striker's Cloak", "Cloak of the Shadowed Sun",
    "Platinum Mesh Cloak", "Drape of the Deadly Foe", "Titanskin Cloak", "Drape of Icy Intent",
    "Drape of the Skyborn", "Drape of the Faceless General", "Drape of the Skyherald", "Magni's Resolution",
    "Cairne's Endurance", "Vereesa's Dexterity", "Sylvanas' Cunning", "Pride of the Eredar",
    "Pride of the Demon Lord", "Cloak of the Unmoving Guardian", "Cloak of the Unflinching Guardian",
    "Cloak of the Silver Covenant", "Cloak of Serrated Blades", "Sentinel's Winter Cloak", "Royal Crimson Cloak",
    "Shadowvault Slayer's Cloak",
    # chest
    "Heroes' Dreamwalker Raiments", "Polar Vest", "Blade-Scarred Tunic", "Tunic of Dislocation",
    "Valorous Dreamwalker Raiments", "Chestguard of the Recluse", "Tunic of Indulgence", "Embrace of the Gladiator",
    "Conqueror's Nightsong Raiments", "Valorous Nightsong Raiments", "Tunic of the Limber Stalker",
    "Malfurion's Raiments of Triumph", "Runetotem's Raiments of Triumph", "Cuirass of Calamitous Fate",
    "Vest of Calamitous Fate", "Knightbane Carapace", "Ikfirus's Sack of Wonder", "Gloaming Sark",
    "Shadow Seeker's Tunic", "Lasherweave Raiment", "Sanctified Lasherweave Raiment",
    "Chestguard of the Frigid Noose",
    # wrists
    "Dragonfriend Bracers", "Bindings of the Tunneler", "Cuffs of Dark Shadows", "Thrusting Bands",
    "Sinner's Bindings", "Solar Bindings", "Fluxing Energy Coils", "Mechanist's Bindings",
    "Armbands of the Wary Lookout", "Bracers of Dark Determination", "Armbands of Dark Determination",
    "Bracers of Swift Death", "Toskk's Maximized Wristguards", "Vambraces of the Frost Wyrm Queen",
    "Umbrage Armbands",
    # hands
    "Gilt-Edged Leather Gauntlets", "Heroes' Dreamwalker Handgrips", "Rapid Attack Gloves", "Charged-Bolt Grips",
    "Valorous Dreamwalker Handgrips", "Gloves of Fast Reactions", "Dislocating Handguards",
    "Gloves of the Endless Dark", "Gloves of the Stonereaper", "Conqueror's Nightsong Handgrips",
    "Valorous Nightsong Handgrips", "Gloves of Smoldering Touch", "Gloves of the Argent Fanatic",
    "Malfurion's Handgrips of Triumph", "Runetotem's Handgrips of Triumph", "Gloves of the Silver Assassin",
    "Sunreaver Assassin's Gloves", "Aldriana's Gloves of Secrecy", "Lasherweave Handgrips",
    "Sanctified Lasherweave Handgrips", "Scourge Stranglers",
    # waist
    "Jorach's Crocolisk Skin Belt", "Polar Cord", "Sharp-Barbed Leather Belt", "Belt of the Tortured",
    "Soul-Devouring Cinch", "Death-warmed Belt", "Belt of the Twilight Assassin", "Waistguard of the Creator",
    "Belt of the Merciless Killer", "Belt of the Pitiless Killer", "Astrylian's Sutured Cinch", "Vengeful Noose",
    "Soulthief's Braided Belt",
    # legs
    "Gored Hide Legguards", "Heroes' Dreamwalker Legguards", "Leggings of the Honored",
    "Valorous Dreamwalker Legguards", "Legguards of Cunning Deception", "Leggings of Wavering Shadow",
    "Conqueror's Nightsong Legguards", "Valorous Nightsong Legguards", "Leggings of Swift Reflexes",
    "Malfurion's Legguards of Triumph", "Runetotem's Legguards of Triumph", "Bladeborn Leggings",
    "Lasherweave Legguards", "Sanctified Lasherweave Legguards", "Gangrenous Leggings",
    # feet
    "Boots of the Neverending Path", "Polar Boots", "Slag Footguards", "Footwraps of Vile Deceit",
    "Boots of Captain Ellis", "Runed Ironhide Boots", "Footpads of Silence", "Treads of the Invader",
    "Treads of the Icewalker", "Icewalker Treads", "Acidmaw Boots", "Acidmaw Treads", "Footpads of Impending Death",
    "Frostbitten Fur Boots", "Taldaram's Soft Slippers",
    # rings
    "Band of the Kirin Tor", "Hemorrhaging Circle", "Titanium Frostguard Ring", "Keystone Great-Ring",
    "Greatring of Collision", "Titanium Earthguard Ring", "Gatekeeper", "Signet of the Impregnable Fortress",
    "Fate's Clutch", "The Leviathan's Coil", "Brann's Signet Ring", "Signet of Winter", "Seal of Ulduar",
    "Loop of the Agile", "Mark of the Relentless", "Loop of the Twin Val'kyr", "Band of the Twin Val'kyr",
    "Clutch of Fortification", "Runed Ring of Binding", "Signet of the Traitor King", "Harbinger's Bone Band",
    "Ashen Band of Endless Courage", "Devium's Eternally Cold Ring", "Ashen Band of Endless Vengeance",
    "Frostbrood Sapphire Ring", "Saurfang's Cold-Forged Band",
    # trinkets
    44253, "Figurine - Monarch Crab", "Essence of Gossamer", "Figurine - Ruby Hare", "Sonic Booster",
    "The Black Heart", "Royal Seal of King Llane", "Heart of Iron", "Satrina's Impeding Scarab",
    "Juggernaut's Vitality", "Death's Verdict", "Death's Choice", "Glyph of Indomitability",
    "Sindragosa's Flawless Fang", "Unidentifiable Organ", "Corroded Skeleton Key", "Petrified Twilight Scale",
    # weapons
    "Staff of the Plague Beast", "Black Ice", "Staff of Trickery", "Origin of Nightmares", "Journey's End",
    "The Undeath Carrier", "Dark Edge of Depravity", "Dreambinder", "Tortured Earth", "Silvery Sylvan Stave",
    "Staff of Feral Furies", "Lupine Longstaff", "Twin's Pact", "Archon Glaive", "Hellion Glaive",
    "Oathbinder, Charge of the Ranger-General", "Bloodfall",
    # idols
    ("Idol of Perspicacious Attacks", 50), ("Idol of the Corruptor", 90), ("Idol of Mutilation", 110),
    ("Idol of the Crying Moon", 160),
]
# Restoration
DRUID_RESTO_WOTLK = [
    # head
    "Greensight Gogs", "Helm of Anomalus", "Noth's Curse", "Cowl of Sheet Lightning",
    "Heroes' Dreamwalker Headpiece", "Enamored Cowl", "Crown of Unbridled Magic", "Headpiece of Reconciliation",
    "Cowl of Vanity", "Headpiece of Fungal Bloom", "Valorous Dreamwalker Headpiece", "Valorous Nightsong Headpiece",
    "Conqueror's Nightsong Headpiece", "Unwavering Stare", "Lifespark Visage", "Collar of the Wyrmhunter",
    "Cover of the Keepers", "Cowl of Icy Breaths", "Malfurion's Headpiece of Triumph",
    "Runetotem's Headpiece of Triumph", "Stormrage Crown", "Helm of Abundant Growth", "Mask of Abundant Growth",
    "Sightless Crown of Ulmaas", "Lasherweave Helmet", "Sanctified Lasherweave Helmet",
    "Thaumaturge's Crackling Cowl",
    # neck
    "Titanium Spellshock Necklace", "Veiled Amulet of Life", "Chain of the Ancient Wyrm",
    "Pendant of Lost Vocations", "Chain of Latent Energies", "Torque of the Red Dragonflight",
    "Necromancer's Amulet", "Choker of Betrayal", "Wyrmrest Necklace of Power", "Chains of Adoration",
    "Cosmic Lights", "Sapphire Amulet of Renewal", "Watchful Eye of Fate", "Charm of Meticulous Timing",
    "Evoker's Charm", "Freya's Choker of Warding", "Necklace of the Glittering Chamber", "Symbol of Redemption",
    "Pendant of Endless Despair", "Wail of the Val'kyr", "Cry of the Val'kyr", "Blood Queen's Crimson Choker",
    "Pendant of Fiery Havoc", "Love's Prisoner", "Arcane Loops of Anger", "Bone Sentinel's Amulet",
    "Choker of Filthy Diamonds",
    # shoulders
    "Silent Spectator Shoulderpads", "Heroes' Dreamwalker Spaulders", "Mantle of the Extensive Mind",
    "Dark Runic Mantle", "Spaulders of the Monstrosity", "Mantle of the Locusts", "Mantle of Shattered Kinship",
    "Valorous Dreamwalker Spaulders", "Valorous Nightsong Spaulders", "Conqueror's Nightsong Spaulders",
    "Amice of Inconceivable Horror", "Malleable Steelweave Mantle", "Underworld Mantle",
    "Shoulderguards of Assimilation", "Mantle of Wavering Calm", "Malfurion's Spaulders of Triumph",
    "Runetotem's Spaulders of Triumph", "Pauldrons of Revered Mortality", "Mantle of Revered Mortality",
    "Shoulderpads of the Glacial Wilds", "Pauldrons of the Glacial Wilds", "Very Fashionable Shoulders",
    "Lasherweave Pauldrons", "Sanctified Lasherweave Pauldrons", "Shoulders of Frost-Tipped Thorns",
    # back
    "Wispcloak", "Shroud of Moorabi", "Disguise of the Kumiho", "Cloak of Kea Feathers", "Shroud of the Citadel",
    "Cloak of the Dying", "Deathchill Cloak", "Ancient Dragon Spirit Cape", "Pennant Cloak", "Shroud of Luminosity",
    "Sunglimmer Cloak", "Sunglimmer Drape", "Shroud of Alteration", "Shawl of the Caretaker", "Asimov's Drape",
    "Drape of the Spellweaver", "Cloak of the Dormant Blaze", "Bolvar's Devotion", "Lady Liadrin's Conviction",
    "Jaina's Radiance", "Aethas' Intensity", "Shawl of the Refreshing Winds", "Drape of the Refreshing Winds",
    "Shawl of Fervent Crusader", "Shawl of the Devout Crusader", "Drape of the Sullen Goddess",
    "Greatcloak of the Turned Champion", "Frostbinder's Shredded Cape", "Heartsick Mender's Cape",
    # chest
    "Spellweave Robe", "Insect Vestments", "Heroes' Dreamwalker Robe", "The Sanctum's Flowing Vestments",
    "Valorous Dreamwalker Robe", "Tunic of Prejudice", "Vestments of the Blind Denizen",
    "Robes of the Umbral Brute", "Raiments of the Iron Council", "Merlin's Robe", "Royal Moonshroud Robe",
    "Lunar Eclipse Robes", "Valorous Nightsong Robe", "Conqueror's Nightsong Robe",
    "Conqueror's Nightsong Vestments", "Valorous Nightsong Vestments", "Malfurion's Vestments of Triumph",
    "Runetotem's Vestments of Triumph", "Flowing Vestments of Ascent", "Flowing Robes of Ascent",
    "Vestments of the Shattered Fellowship", "Robes of the Shattered Fellowship", "Chestguard of Broken Branches",
    "Sanguine Silk Robes", "Vestments of Spruce and Fir", "Bloodsoul Raiment",
    # wrists
    "Plague-Infected Bracers", "Cuffs of the Shadow Ascendant", "Bands of the Great Tree",
    "Resurgent Phantom Bindings", "Putrescent Bands", "Savage Wound Wrap", "Unsullied Cuffs", "Esteemed Bindings",
    "Punctilious Bindings", "Grasps of Reason", "Bracers of the Broodmother", "Bejeweled Wizard's Bracers",
    "Moonshadow Armguards", "Royal Moonshroud Bracers", "Bindings of the Depths", "Runetouch Wristwraps",
    "Combustion Bracers", "Bracers of the Autumn Willow", "Bindings of the Autumn Willow",
    "Armbands of the Ashen Saint", "Bindings of the Ashen Saint", "Wristguards of Subterranean Moss",
    "Bracers of Eternal Dreaming", "Death Surgeon's Sleeves", "Bracers of Fiery Night",
    # hands
    "Grotto Mist Gloves", "Spellweave Gloves", "Heroes' Dreamwalker Handguards", "Handgrips of Turmoil",
    "Silken Bridge Handwraps", "Contagion Gloves", "Valorous Dreamwalker Handguards", "Gloves of Token Respect",
    "Gloves of Peaceful Death", "Conqueror's Nightsong Handguards", "Pharos Gloves",
    "Handwraps of Plentiful Recovery", "Grips of the Unbroken", "Pulsar Gloves", "Touch of the Occult",
    "Valorous Nightsong Handguards", "Handwraps of Resonance", "Gloves of Dismal Fortune",
    "Handwraps of Surrendered Hope", "Malfurion's Handguards of Triumph", "Runetotem's Handguards of Triumph",
    "Gloves of the Lifeless Touch", "Handwraps of the Lifeless Touch", "Essence of Desire", "Lasherweave Gauntlets",
    "Sanctified Lasherweave Gauntlets", "San'layn Ritualist Gloves",
    # waist
    "Sash of Blood Removal", "Girdle of Lenience", "Agonal Sash", "Belt of Dark Mending",
    "Sash of Phantasmal Images", "Shimmerthread Girdle", "Leash of Heedless Magic", "Shackled Cinch",
    "Star-beaded Clutch", "Belt of the Crystal Tree", "Belt of Arctic Life", "Cord of the White Dawn",
    "Sash of Ancient Power", "Binding of the Dragon Matriarch", "Conductive Cord", "Binding of the Tranquil Glade",
    "Sash of Mortal Desire", "Sash of Jordan", "Embrace of the Leviathan", "Belt of the Sleeper",
    "Belt of the Living Thicket", "Cord of Pale Thorns", "Belt of Pale Thorns", "Cord of the Tenebrous Mist",
    "Belt of the Tenebrous Mist", "Braid of Salt and Fire", "Professor's Bloodied Smock",
    "Crushing Coldwraith Belt", "Circle of Ossus", "Cord of the Patronizing Practitioner",
    # legs
    "Leggings of the Winged Serpent", "Leggings of Sapphiron", "Splint-Bound Leggings", "Black Duskweave Leggings",
    "Trousers of the Arakkoa", "Legguards of the Boneyard", "Distorted Limbs", "Leggings of the Wanton Spellcaster",
    "Conqueror's Nightsong Leggings", "Zodiac Leggings", "Leggings of the Lifetender",
    "Valorous Nightsong Leggings", "Leggings of Lost Love", "Leggings of Unstable Discharge",
    "Valorous Dreamwalker Leggings", "Leggings of the Snowy Bramble", "Malfurion's Leggings of Triumph",
    "Runetotem's Leggings of Triumph", "Leggings of the Soothing Touch", "Pants of the Soothing Touch",
    "Legwraps of the Awakening", "Leggings of the Awakening", "Leggings of Woven Death", "Lightweave Leggings",
    "Legwraps of Unleashed Nature", "Lasherweave Legplates", "Sanctified Lasherweave Legplates",
    "Leather of Stitched Scourge Parts",
    # feet
    "Earthgiving Boots", "Boots of Transformation", "Cleric's Linen Shoes", "Boots of the Follower",
    "Footsteps of Malygos", "Saltarello Shoes", "Arcanic Tramplers", "Boots of the Escaped Captive",
    "Boots of Forlorn Wishes", "Slippers of the Holy Light", "Boots of Fiery Resolution",
    "Treads of the False Oracle", "Spellslinger's Slippers", "Boots of the Servant",
    "Boots of the Petrified Forest", "Boots of Wintry Endurance", "Treads of the Dragon Council",
    "Boots of the Mourning Widow", "Sandals of the Mourning Widow", "Blessed Cenarion Boots", "Prelate's Snowshoes",
    "Plague Scientist's Boots", "Boots of the Frozen Seed",
    # rings
    "Band of Guile", "Annhylde's Ring", "Circle of Life", "Ring of Holy Cleansing", "Signet of Hopeful Light",
    "Ring of the Frenzied Wolvar", "Solitaire of Reflecting Beams", "Band of Channeled Magic",
    "Ring of Decaying Beauty", "Wyrmrest Band", "Conductive Seal", "Starshine Circle", "Lady Maye's Sapphire Ring",
    "Nebula Band", "Fire Orchid Signet", "Ring of the Darkmender", "Circle of the Darkmender",
    "Etched Loop of the Kirin Tor", "Emerald Signet Ring", "Titanium Spellshock Ring", "Band of the Invoker",
    "Spiteful Signet", "Ring of Phased Regeneration", "Ashen Band of Endless Wisdom", "Memory of Malygos",
    "Ashen Band of Unmatched Wisdom", "Marrowgar's Frigid Eye", "Ring of Rapid Ascent", "Signet of Putrefaction",
    # trinkets
    "The Egg of Mortal Essence", "Embrace of the Spider", "Spark of Life", "Tome of Arcane Phenomena",
    "Illustration of the Dragon Soul", "Forethought Talisman", "Soul of the Dead", "Show of Faith",
    "Sif's Remembrance", "Pandora's Plea", "Spark of Hope", "Scale of Fates", "Meteorite Crystal",
    "Eye of the Broodmother", "Darkmoon Card: Illusion", "Je'Tze's Bell", "Solace of the Defeated",
    "Solace of the Fallen", "Althor's Abacus", "Purified Lunar Dust", "Sliver of Pure Ice",
    "Glowing Twilight Scale",
    # weapons
    "Ice Spire Scepter", "Infection Repulser", "War Mace of Unrequited Love", "Charmed Cierge",
    "Temple Crystal Fragment", "Scepter of Murmuring Spirits", "Torch of Holy Fire", "Wraith Strike",
    "The Impossible Dream", "Spire of Sunset", "Staff of Draconic Combat", "Faces of Doom", "Titansteel Guardian",
    "Gavel of the Fleshcrafter", "Val'anyr, Hammer of Ancient Kings", "Icecore Staff", "The Lifebinder",
    "Constellus", "Aesuga, Hand of the Ardent Champion", "Stormtip", "Plasma Foil", "Pulse Baton",
    "Hammer of the Astral Plane", "Titansteel Spellblade", "Staff of Endless Winter", "Guiding Star", "Soulscribe",
    "Misery's End", "Suffering's End", "Blade of Tarasque", "Barb of Tarasque", "Blade of the Silver Disciple",
    "Sunreaver Disciple's Blade", "Heartcrusher", "Heartsmasher", "Hammer of Purified Flame", "Surgeon's Needle",
    "Spectral Kris", "Trauma", "Royal Scepter of Terenas II", "Tel'thas, Dagger of the Blood King",
    "Frozen Bonespike",
    # off-hands
    "Igniter Rod", "Handbook of Obscure Remedies", "Watchful Eye", "Matriarch's Spawn", "Surplus Limb",
    "Ironmender", "Cosmos", "Chalice of Benedictus", "Lightbane Focus", "Chalice of Searing Light",
    "Mystifying Charm", "Shriveled Heart", "Sundial of Eternal Dusk", "Shadow Silk Spindle",
    # idols
    ("Idol of Pure Thoughts", 30), (33508, 40), ("Idol of the Flourishing Life", 50),
    ("Idol of Lush Moss", 60), ("Idol of Awakening", 70), ("Idol of Flaring Growth", 90),
    ("Idol of the Black Willow", 120),
]

# The guide's picks for each hunter spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike): Naxxramas's, Ulduar's, the Trial's Tier 9 and the
# rest, Icecrown's Tier 10 and the Ruby Sanctum's. Trinkets with a proc carry what it adds.
HUNTER_BM_FLOORS_WOTLK = {
    "Archon Glaive": 915, "Ashen Band of Endless Vengeance": 565, "Belt of Deathly Dominion": 585,
    "Bracers of the Silent Massacre": 445, "Bracers of the Untold Massacre": 445, "Brann's Signet Ring": 420,
    "Breastplate of Cruel Intent": 770, "Conqueror's Scourgestalker Spaulders": 475, "Cuirass of Cruel Intent": 770,
    "Dark Matter": 295, 44253: 300, "Death's Choice": 300, "Death's Verdict": 300, "Deathbringer's Will": 370,
    "Drape of the Faceless General": 410, "Dreambinder": 830, "Envoy of Mortality": 2855,
    "Favor of the Dragon Queen": 370, "Fluxing Energy Coils": 350, "Frostbitten Fur Boots": 700,
    "Greaves of Ruthless Judgment": 540, "Greaves of Swift Vengeance": 505, "Hellion Glaive": 915,
    "Leggings of Failed Escape": 635, "Leggings of Northern Lights": 890, "Legguards of Cunning Deception": 655,
    "Loop of the Agile": 365, "Mirror of Truth": 200, "Mjolnir Runestone": 290, "Nerub'ar Stalker's Cord": 620,
    "Oathbinder, Charge of the Ranger-General": 1070, "Returning Footfalls": 725,
    "Sabatons of Ruthless Judgment": 540, "Sanctified Ahn'Kahar Blood Hunter's Headpiece": 920,
    "Sanctified Ahn'Kahar Blood Hunter's Spaulders": 670, "Sanctified Ahn'Kahar Blood Hunter's Tunic": 940,
    "Scourge Hunter's Vambraces": 470, "Sharpened Twilight Scale": 390, "Sindragosa's Cruel Claw": 465,
    "Soul-Devouring Cinch": 490, "Sylvanas' Cunning": 570, "Tunic of Masked Suffering": 570,
    "Valorous Cryptstalker Headpiece": 660, "Vereesa's Dexterity": 570, "Waistguard of Deathly Dominion": 585,
    "Whispering Fanged Skull": 345, "Windrunner's Headpiece of Triumph": 690,
    "Windrunner's Legguards of Triumph": 685,
}
HUNTER_MM_FLOORS_WOTLK = {
    "Archon Glaive": 915, "Ashen Band of Endless Vengeance": 565, "Belt of Deathly Dominion": 575,
    "Belt of the Betrayed": 505, "Blue Aspect Helm": 725, "Bracers of the Silent Massacre": 445,
    "Bracers of the Untold Massacre": 445, "Brann's Signet Ring": 425, "Conqueror's Scourgestalker Headpiece": 765,
    "Conqueror's Scourgestalker Legguards": 680, "Dark Matter": 295, 44253: 300, "Death's Choice": 300,
    "Death's Verdict": 300, "Deathbringer's Will": 370, "Drape of the Faceless General": 415,
    "Envoy of Mortality": 2855, "Favor of the Dragon Queen": 365, "Fluxing Energy Coils": 380,
    "Frostbitten Fur Boots": 760, "Hellion Glaive": 915, "Leggings of Northern Lights": 975,
    "Loop of the Agile": 355, "Lotrafen, Spear of the Damned": 830, "Mirror of Truth": 200, "Mjolnir Runestone": 290,
    "Nerub'ar Stalker's Cord": 675, "Oathbinder, Charge of the Ranger-General": 1065, "Returning Footfalls": 765,
    "Sanctified Ahn'Kahar Blood Hunter's Headpiece": 1000, "Sanctified Ahn'Kahar Blood Hunter's Spaulders": 730,
    "Sanctified Ahn'Kahar Blood Hunter's Tunic": 1015, "Sharpened Twilight Scale": 390,
    "Sindragosa's Cruel Claw": 470, "Sylvanas' Cunning": 575, "Tunic of Masked Suffering": 595,
    "Valorous Cryptstalker Legguards": 635, "Vereesa's Dexterity": 575, "Waistguard of Deathly Dominion": 575,
    "Whispering Fanged Skull": 345, "Windrunner's Legguards of Triumph": 785,
}
HUNTER_SV_FLOORS_WOTLK = {
    "Archon Glaive": 1020, "Ashen Band of Endless Vengeance": 625, "Belt of Deathly Dominion": 660,
    "Blue Aspect Helm": 735, "Bracers of the Silent Massacre": 505, "Bracers of the Untold Massacre": 505,
    "Brann's Signet Ring": 470, "Breastplate of Cruel Intent": 860, "Conqueror's Scourgestalker Spaulders": 525,
    "Cuirass of Cruel Intent": 860, "Dark Matter": 295, 44253: 300, "Death's Choice": 300, "Death's Verdict": 300,
    "Deathbringer's Will": 370, "Drape of the Faceless General": 455, "Dreambinder": 925, "Envoy of Mortality": 2875,
    "Favor of the Dragon Queen": 410, "Frostbitten Fur Boots": 775, "Greaves of Ruthless Judgment": 610,
    "Greaves of Swift Vengeance": 560, "Hellion Glaive": 1020, "Leggings of Failed Escape": 710,
    "Leggings of Northern Lights": 1000, "Loop of the Agile": 405, "Mirror of Truth": 200, "Mjolnir Runestone": 290,
    "Nerub'ar Stalker's Cord": 710, "Oathbinder, Charge of the Ranger-General": 1195,
    "Recovered Scarlet Onslaught Cape": 640, "Returning Footfalls": 780, "Sabatons of Ruthless Judgment": 610,
    "Sanctified Ahn'Kahar Blood Hunter's Headpiece": 1020, "Sanctified Ahn'Kahar Blood Hunter's Spaulders": 750,
    "Sanctified Ahn'Kahar Blood Hunter's Tunic": 1055, "Scourge Hunter's Vambraces": 525,
    "Sharpened Twilight Scale": 390, "Sindragosa's Cruel Claw": 520, "Soul-Devouring Cinch": 550,
    "Tunic of Masked Suffering": 640, "Valorous Cryptstalker Spaulders": 455, "Waistguard of Deathly Dominion": 660,
    "Whispering Fanged Skull": 345,
}









# Warlocks: the mages' pool, less their sets, and what Warcraft Tavern's Affliction, Demonology and Destruction
# pages add for every phase from fresh 80 to the Ruby Sanctum.
WARLOCK_COMMON_WOTLK = [e for e in MAGE_COMMON_WOTLK if not re.search(
    r"Frostfire|Kirin Tor (Hood|Should|Tunic|Gaunt|Legg)|Khadgar|Sunstrider|Bloodmage|Netherwind", e)] + [
    # head
    "Heroes' Plagueheart Circlet", "Valorous Plagueheart Circlet", "Valorous Deathbringer Hood",
    "Conqueror's Deathbringer Hood", "Gul'dan's Hood of Triumph", "Kel'Thuzad's Hood of Triumph",
    "Gul'dan's Hood of Conquest", "Kel'Thuzad's Hood of Conquest", "Dark Coven Hood", "Sanctified Dark Coven Hood",
    "Nemesis Skullcap", "Nemesis Skullcover", "Cowl of Dark Whispers", "Cowl of Vanity", "Cowl of the Absolute",
    "Hood of Fiery Aftermath", "Hood of Smoldering Aftermath", "Hood of Clouded Sight", "Helm of Clouded Sight",
    "Forgotten Shadow Hood",
    "Hat of Wintry Doom",
    # neck
    "Necklace of Taldaram", "Emeline's Locket", "Necromancer's Amulet",
    "Cosmic Lights", "Evoker's Charm", "Heartbreak Charm", "Charm of Meticulous Timing",
    # shoulders
    "Heroes' Plagueheart Shoulderpads", "Valorous Plagueheart Shoulderpads", "Valorous Deathbringer Shoulderpads",
    "Conqueror's Deathbringer Shoulderpads", "Gul'dan's Shoulderpads of Triumph",
    "Kel'Thuzad's Shoulderpads of Triumph", "Gul'dan's Shoulderpads of Conquest",
    "Kel'Thuzad's Shoulderpads of Conquest", "Dark Coven Shoulderpads", "Sanctified Dark Coven Shoulderpads",
    "Mantle of the Locusts", "Mantle of the Corrupted", "Mantle of Wavering Calm", "Iceshear Mantle",
    "Mantle of the Intrepid Explorer", "Mantle of Electrical Charges",
    "Silken Amice of the Ymirjar", "Mantle of the Tribunal",
    # back
    "Cape of Seething Steam", "Reanimator's Cloak", "Ancient Dragon Spirit Cape",
    "Subterranean Waterfall Shroud", "Shroud of Moorabi", "Cape of the Unworthy Wizard", "Shroud of Luminosity",
    "Shroud of Alteration", "Kurisu's Indecision", "Sunglimmer Drape", "Shawl of Haunted Memories",
    "Maiden's Adoration", "Maiden's Favor",
    # chest
    "Heroes' Plagueheart Robe", "Valorous Plagueheart Robe", "Valorous Deathbringer Robe",
    "Conqueror's Deathbringer Robe", "Gul'dan's Robe of Triumph", "Kel'Thuzad's Robe of Triumph",
    "Gul'dan's Robe of Conquest", "Kel'Thuzad's Robe of Conquest", "Dark Coven Robe", "Sanctified Dark Coven Robe",
    "Robes of Mutation", "Heigan's Putrid Vestments", "Gown of Blaumeux", "Royal Moonshroud Robe",
    # wrists
    "Ancestral Sinew Wristguards", "Verdisa's Cuffs of Dreaming", "Bands of Impurity",
    "Wraps of the Astral Traveler", "Preceptor's Bindings", "Cuffs of the Shadow Ascendant", "Punctilious Bindings",
    "Shackles of the Odalisque", "Grips of Chaos", "Royal Moonshroud Bracers", "Bracers of Dark Blessings",
    "Bracers of Eternal Dreaming",
    # hands
    "Heroes' Plagueheart Gloves", "Valorous Plagueheart Gloves", "Valorous Deathbringer Gloves",
    "Conqueror's Deathbringer Gloves", "Gul'dan's Gloves of Triumph", "Kel'Thuzad's Gloves of Triumph",
    "Gul'dan's Gloves of Conquest", "Kel'Thuzad's Gloves of Conquest", "Dark Coven Gloves",
    "Sanctified Dark Coven Gloves", "Handwraps of Plentiful Recovery", "Touch of the Occult",
    # waist
    "Agonal Sash", "Belt of False Dignity", "Flowing Sash of Order", "Embrace of the Leviathan",
    "Belt of the Darkspeaker", "Sash of Potent Incantations", "Belt of the Eternal", "Cinch of the Undying",
    # legs
    "Heroes' Plagueheart Leggings", "Valorous Plagueheart Leggings", "Valorous Deathbringer Leggings",
    "Conqueror's Deathbringer Leggings", "Gul'dan's Leggings of Triumph", "Kel'Thuzad's Leggings of Triumph",
    "Gul'dan's Leggings of Conquest", "Kel'Thuzad's Leggings of Conquest", "Dark Coven Leggings",
    "Sanctified Dark Coven Leggings", "Distorted Limbs", "Legwraps of the Master Conjurer", "Overload Legwraps",
    # feet
    "Boots of Forlorn Wishes", "Boots of Persuasion", "Slippers of the Holy Light", "Boots of Impetuous Ideals",
    "Boots of the Servant", "Xintor's Expeditionary Boots", "Sandals of Consecration",
    # rings
    "Signet of the Malevolent", "Ring of Holy Cleansing", "Inscribed Signet of the Kirin Tor",
    "Etched Signet of the Kirin Tor", "Loop of the Kirin Tor", "Signet of Hopeful Light", "Ring of Northern Tears",
    "Spectral Seal of the Prophet", "Bat-Wool Signet", "Fire Orchid Signet", "Frozen Loop",
    "Glowing Ring of Reclamation", "Ring of the Darkmender", "Circle of the Darkmender", "Ring of the Vacant Eye",
    "Starshine Circle",
    # trinkets
    "Solace of the Fallen", "Solace of the Defeated", "Nevermelting Ice Crystal",
    # weapons
    "Damnation", "Spire of Sunset", "Runescribed Blade", "Life and Death", "Faces of Doom", "Charmed Cierge",
    "The Lifebinder", "Rapture", "Intensity", "Staff of Restraint", "Midnight Sun", "Haunting Call",
    # off-hands
    "Accursed Spine", "Telestra's Journal", "Antediluvian Cornerstone Grimoire",
    # wands
    "Wand of Blinding Light", "Rod of the Fallen Monarch", "Wand of Ahn'kahet", "Scepter of Creation",
    "Plague Igniter", "Fading Glow", "Soulsplinter",
]





















# The guide's picks for each druid spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike): Naxxramas's, Ulduar's, the Trial's Tier 9 and the
# rest, Icecrown's Tier 10 and the Ruby Sanctum's. Trinkets with a proc carry what it adds.
DRUID_BALANCE_FLOORS_WOTLK = {
    "Aethas' Intensity": 285, "Ashen Band of Endless Destruction": 335, "Bindings of the Autumn Willow": 230,
    "Boots of the Mourning Widow": 330, "Bracers of Eternal Dreaming": 275, "Bracers of Fiery Night": 285,
    "Bracers of the Autumn Willow": 230, "Charred Twilight Scale": 242, "Conductive Seal": 195,
    "Conqueror's Nightsong Cover": 395, "Conqueror's Nightsong Mantle": 240, "Conqueror's Nightsong Trousers": 395,
    "Cry of the Val'kyr": 215, "Dislodged Foreign Object": 224, "Dying Curse": 152, "Flare of the Heavens": 218,
    "Frostbinder's Shredded Cape": 255, "Illustration of the Dragon Soul": 156, "Jaina's Radiance": 285,
    "Malfurion's Gloves of Triumph": 275, "Malfurion's Mantle of Triumph": 240,
    "Malfurion's Vestments of Triumph": 380, "Muradin's Spyglass": 195, "Nebula Band": 195,
    "Pendant of the Shallow Grave": 235, "Pharos Gloves": 305, "Phylactery of the Nameless Lich": 228,
    "Plague Scientist's Boots": 345, "Reign of the Dead": 180, "Reign of the Unliving": 180,
    "Ring of Rapid Ascent": 285, "Runetotem's Gloves of Triumph": 275, "Runetotem's Mantle of Triumph": 240,
    "Runetotem's Vestments of Triumph": 380, "Sanctified Lasherweave Gloves": 395,
    "Sanctified Lasherweave Mantle": 340, "Sanctified Lasherweave Trousers": 535,
    "Sandals of the Mourning Widow": 330, "Saviana's Tribute": 285, "Scale of Fates": 210,
    "Starwatcher's Binding": 270, "Sundial of Eternal Dusk": 265, "Valorous Dreamwalker Cover": 380,
    "Vestments of the Blind Denizen": 320, "Wail of the Val'kyr": 215,
}
DRUID_CAT_FLOORS_WOTLK = {
    44253: 170, "Ashen Band of Endless Vengeance": 535, "Band of Callous Aggression": 385,
    "Brann's Signet Ring": 375, "Charge of the Demon Lord": 355, "Charge of the Eredar": 355,
    "Conqueror's Nightsong Headguard": 780, "Conqueror's Nightsong Shoulderpads": 540, "Deathbringer's Will": 300,
    "Drape of the Faceless General": 370, "Dreambinder": 3380, "Embrace of the Gladiator": 620,
    "Fluxing Energy Coils": 355, "Gloves of the Endless Dark": 475, "Malfurion's Headguard of Triumph": 710,
    "Malfurion's Raiments of Triumph": 695, "Malfurion's Shoulderpads of Triumph": 495, "Mirror of Truth": 165,
    "Mjolnir Runestone": 250, "Pendulum of Infinity": 370, "Ring of Callous Aggression": 385,
    "Runetotem's Headguard of Triumph": 710, "Runetotem's Raiments of Triumph": 695,
    "Runetotem's Shoulderpads of Triumph": 495, "Sanctified Lasherweave Handgrips": 600,
    "Sanctified Lasherweave Headguard": 860, "Sanctified Lasherweave Legguards": 900,
    "Sanctified Lasherweave Raiment": 955, "Shadowvault Slayer's Cloak": 475, "Sharpened Twilight Scale": 330,
    "Valorous Dreamwalker Headguard": 755, "Valorous Dreamwalker Shoulderpads": 390, "Whispering Fanged Skull": 295,
}
DRUID_BEAR_FLOORS_WOTLK = {
    "Ashen Band of Endless Courage": 380, "Bloodfall": 1230, "Conqueror's Nightsong Raiments": 440,
    "Conqueror's Nightsong Shoulderpads": 380, "Malfurion's Raiments of Triumph": 465,
    "Malfurion's Shoulderpads of Triumph": 345, "Mimiron's Flight Goggles": 420,
    "Runetotem's Raiments of Triumph": 465, "Runetotem's Shoulderpads of Triumph": 345,
    "Sanctified Lasherweave Headguard": 515, "Sanctified Lasherweave Legguards": 580,
    "Sanctified Lasherweave Raiment": 630, "Sanctified Lasherweave Shoulderpads": 400, "Titanskin Cloak": 225,
    "Valorous Dreamwalker Headguard": 405, "Valorous Dreamwalker Shoulderpads": 320,
}
DRUID_RESTO_FLOORS_WOTLK = {
    "Ashen Band of Endless Wisdom": 275, "Bracers of Eternal Dreaming": 210, "Conqueror's Nightsong Headpiece": 345,
    "Conqueror's Nightsong Spaulders": 260, "Malfurion's Handguards of Triumph": 270,
    "Malfurion's Headpiece of Triumph": 310, "Malfurion's Vestments of Triumph": 380,
    "Runetotem's Handguards of Triumph": 270, "Runetotem's Headpiece of Triumph": 310,
    "Runetotem's Vestments of Triumph": 380, "Sanctified Lasherweave Gauntlets": 340,
    "Sanctified Lasherweave Helmet": 365, "Sanctified Lasherweave Legplates": 450,
    "Sanctified Lasherweave Pauldrons": 335, "Show of Faith": 156, "Sif's Remembrance": 152, "Spark of Life": 118,
    "Trauma": 1195, "Valorous Dreamwalker Headpiece": 335, "Valorous Dreamwalker Spaulders": 205,
}



# The guide's picks for each warlock spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike): Naxxramas's, Ulduar's, the Trial's Tier 9 and the
# rest, Icecrown's Tier 10 and the Ruby Sanctum's. Trinkets with a proc carry what it adds.
WARLOCK_SHADOW_FLOORS_WOTLK = {
    "Aethas' Intensity": 275, "Armbands of the Ashen Saint": 215, "Ashen Band of Endless Destruction": 310,
    "Band of Deplorable Violence": 215, "Belt of the Tenebrous Mist": 300, "Bindings of the Ashen Saint": 215,
    "Blood Queen's Crimson Choker": 290, "Boots of the Mourning Widow": 320, "Bracers of Fiery Night": 260,
    "Chalice of Benedictus": 220, "Charred Twilight Scale": 242, "Cloak of Burning Dusk": 260,
    "Conductive Seal": 240, "Cord of the Tenebrous Mist": 300, "Corpse-Impaling Spike": 150,
    "Crushing Coldwraith Belt": 330, "Cry of the Val'kyr": 210, "Dislodged Foreign Object": 224, "Dying Curse": 152,
    "Embrace of the Spider": 140, "Flare of the Heavens": 218, "Frostbinder's Shredded Cape": 255,
    "Grasps of Reason": 190, "Gul'dan's Hood of Triumph": 355, "Gul'dan's Leggings of Triumph": 410,
    "Gul'dan's Shoulderpads of Triumph": 270, "Illustration of the Dragon Soul": 156, "Jaina's Radiance": 275,
    "Kel'Thuzad's Hood of Triumph": 355, "Kel'Thuzad's Leggings of Triumph": 410,
    "Kel'Thuzad's Shoulderpads of Triumph": 270, "Lightbane Focus": 220, "Lurid Manifestation": 215,
    "Muradin's Spyglass": 195, "Nebula Band": 200, "Nemesis Skullcap": 335, "Pharos Gloves": 295,
    "Phylactery of the Nameless Lich": 228, "Plague Scientist's Boots": 325, "Ring of Rapid Ascent": 275,
    "Rod of Imprisoned Souls": 120, "Sanctified Dark Coven Gloves": 385, "Sanctified Dark Coven Robe": 480,
    "Sanctified Dark Coven Shoulderpads": 385, "Sandals of the Mourning Widow": 320, "Scale of Fates": 210,
    "Scepter of Imprisoned Souls": 120, "Shadow Silk Spindle": 250, "Starwatcher's Binding": 260,
    "Sunglimmer Cloak": 210, "Valorous Plagueheart Robe": 305, "Valorous Plagueheart Shoulderpads": 230,
    "Wail of the Val'kyr": 210,
}
WARLOCK_DEMO_FLOORS_WOTLK = {
    "Aethas' Intensity": 275, "Amice of Inconceivable Horror": 240, "Arcanic Tramplers": 220,
    "Armbands of the Ashen Saint": 225, "Ashen Band of Endless Destruction": 305, "Band of Deplorable Violence": 220,
    "Belt of the Tenebrous Mist": 305, "Bindings of the Ashen Saint": 225, "Blood Queen's Crimson Choker": 290,
    "Boots of the Mourning Widow": 320, "Bracers of Fiery Night": 275, "Chalice of Benedictus": 230,
    "Charred Twilight Scale": 242, "Cloak of Burning Dusk": 265, "Conductive Seal": 250,
    "Conqueror's Deathbringer Leggings": 390, "Cord of the Tenebrous Mist": 305, "Cry of the Val'kyr": 205,
    "Dislodged Foreign Object": 224, "Dying Curse": 152, "Embrace of the Spider": 140, "Flare of the Heavens": 218,
    "Grasps of Reason": 190, "Greatcloak of the Turned Champion": 255, "Gul'dan's Hood of Triumph": 360,
    "Gul'dan's Leggings of Triumph": 430, "Gul'dan's Shoulderpads of Triumph": 285, "Handwraps of the Vigilant": 305,
    "Illustration of the Dragon Soul": 156, "Jaina's Radiance": 275, "Kel'Thuzad's Hood of Triumph": 360,
    "Kel'Thuzad's Leggings of Triumph": 430, "Kel'Thuzad's Shoulderpads of Triumph": 285,
    "Leash of Heedless Magic": 230, "Lightbane Focus": 230, "Lingering Illness": 345, "Living Flame": 178,
    "Lurid Manifestation": 220, "Memory of Malygos": 275, "Muradin's Spyglass": 195, "Nebula Band": 200,
    "Nemesis Skullcap": 335, "Nightmare Ender": 145, "Pharos Gloves": 295, "Phylactery of the Nameless Lich": 228,
    "Plague Scientist's Boots": 330, "Reign of the Dead": 185, "Reign of the Unliving": 185,
    "Sanctified Dark Coven Gloves": 380, "Sanctified Dark Coven Leggings": 520,
    "Sanctified Dark Coven Shoulderpads": 380, "Sandals of the Mourning Widow": 320, "Sanguine Silk Robes": 500,
    "Scale of Fates": 185, "Signet of Manifested Pain": 170, "Starwatcher's Binding": 260,
    "Sundial of Eternal Dusk": 260, "Sunglimmer Cloak": 220, "Valorous Plagueheart Robe": 315,
    "Valorous Plagueheart Shoulderpads": 230, "Wail of the Val'kyr": 205, "Wand of the Archlich": 95,
}
WARLOCK_FIRE_FLOORS_WOTLK = {
    "Aethas' Intensity": 270, "Amice of Inconceivable Horror": 240, "Arcanic Tramplers": 215,
    "Ashen Band of Endless Destruction": 305, "Band of Deplorable Violence": 220,
    "Blood Queen's Crimson Choker": 285, "Boots of Fiery Resolution": 245, "Boots of the Mourning Widow": 315,
    "Bracers of Fiery Night": 275, "Charred Twilight Scale": 242, "Cloak of Burning Dusk": 260,
    "Conductive Seal": 250, "Corpse-Impaling Spike": 145, "Crushing Coldwraith Belt": 345, "Cry of the Val'kyr": 205,
    "Dislodged Foreign Object": 224, "Dying Curse": 152, "Embrace of the Spider": 140, "Flare of the Heavens": 210,
    "Frostbinder's Shredded Cape": 250, "Grasps of Reason": 190, "Gul'dan's Hood of Triumph": 355,
    "Gul'dan's Robe of Triumph": 425, "Gul'dan's Shoulderpads of Triumph": 280,
    "Illustration of the Dragon Soul": 182, "Jaina's Radiance": 270, "Kel'Thuzad's Hood of Triumph": 355,
    "Kel'Thuzad's Robe of Triumph": 425, "Kel'Thuzad's Shoulderpads of Triumph": 280, "Leash of Heedless Magic": 225,
    "Leggings of the Soothing Touch": 425, "Lurid Manifestation": 220, "Muradin's Spyglass": 195, "Nebula Band": 200,
    "Nemesis Skullcap": 330, "Pants of the Soothing Touch": 425, "Pharos Gloves": 290,
    "Phylactery of the Nameless Lich": 228, "Plague Igniter": 95, "Plague Scientist's Boots": 330,
    "Reign of the Dead": 192, "Reign of the Unliving": 192, "Ring of Rapid Ascent": 270,
    "Sanctified Dark Coven Gloves": 375, "Sanctified Dark Coven Robe": 500,
    "Sanctified Dark Coven Shoulderpads": 375, "Sandals of the Mourning Widow": 315, "Scale of Fates": 180,
    "Shadow Silk Spindle": 260, "Signet of Manifested Pain": 170, "Starwatcher's Binding": 255,
    "Sunglimmer Cloak": 215, "Valorous Plagueheart Robe": 315, "Valorous Plagueheart Shoulderpads": 230,
    "Wail of the Val'kyr": 205,
}

# Warriors: the retribution paladin's pool less the paladins' own, and what Warcraft Tavern's Arms and Fury pages add
# for every phase from fresh 80 to the Ruby Sanctum. Tier 9 comes as Wrynn's (Alliance) and Hellscream's (Horde).
_PALADINS_OWN = re.compile(r"Redemption|Aegis (Helm|Should|Battle|Gaunt|Legpl|Faceg|Breast|Handg|Legg)|Turalyon|Liadrin|Lightsworn|Libram|Judgement")
_WARRIOR_TWOHAND = [
    "Abaddon", "Aesir's Edge", "Armageddon", "Betrayer of Humanity", "Black Ice", "Bloodfall", "Catastrophe",
    "Citadel Enforcer's Claymore", "Colossal Skull-Clad Cleaver", "Dark Edge of Depravity", "Death's Bite",
    "Decimation", "Demise", "Dual-blade Butcher", "Edge of Ruin", "Fleshrender", "Garfrost's Two-Ton Hammer",
    "Glorenzelg, High-Blade of the Silver Hand", "Grievance", "Hammer of Crushing Whispers", "Inevitable Defeat",
    "Ironsoul", "Justicebringer", "Lothar's Edge", "Marrowstrike", "Mojo Masked Crusher",
    "Mor'kosh, the Bloodreaver", "Mourning Malice", "Oathbinder, Charge of the Ranger-General",
    "Orca-Hunter's Harpoon", "Oxheart", "Quel'Delar, Might of the Faithful", "Relentless Edge", "Shadow's Edge",
    "Shadowmourne", "Sharpened Obsidian Edged Blade", "Stormedge", "The Jawbone", "Titansteel Destroyer",
    "Tyrannical Beheader", "Voldrethar, Dark Blade of Oblivion", "Warmace of Menethil", "Sword of Justice",
    "Edge of Oblivion", "Claymore of Ancient Power", "Runeblade of Demonstrable Power", "Stormrune Edge",
    "Worldcarver", "Archon Glaive", "Hellion Glaive", "Ramaladni's Blade of Culling", "Cryptmaker",
]
_WARRIOR_ARMOUR_WOTLK = [e for e in PALADIN_RET_WOTLK if not _PALADINS_OWN.search(str(e)) and e not in _WARRIOR_TWOHAND] + [
    # tier
    "Heroes' Dreadnaught Helmet", "Valorous Dreadnaught Helmet", "Valorous Siegebreaker Helmet",
    "Conqueror's Siegebreaker Helmet", "Wrynn's Helmet of Conquest", "Hellscream's Helmet of Conquest",
    "Wrynn's Helmet of Triumph", "Hellscream's Helmet of Triumph", "Ymirjar Lord's Helmet",
    "Sanctified Ymirjar Lord's Helmet", "Heroes' Dreadnaught Shoulderplates", "Valorous Dreadnaught Shoulderplates",
    "Valorous Siegebreaker Shoulderplates", "Conqueror's Siegebreaker Shoulderplates",
    "Wrynn's Shoulderplates of Conquest", "Hellscream's Shoulderplates of Conquest",
    "Wrynn's Shoulderplates of Triumph", "Hellscream's Shoulderplates of Triumph", "Ymirjar Lord's Shoulderplates",
    "Sanctified Ymirjar Lord's Shoulderplates", "Heroes' Dreadnaught Battleplate",
    "Valorous Dreadnaught Battleplate", "Valorous Siegebreaker Battleplate", "Conqueror's Siegebreaker Battleplate",
    "Wrynn's Battleplate of Conquest", "Hellscream's Battleplate of Conquest", "Wrynn's Battleplate of Triumph",
    "Hellscream's Battleplate of Triumph", "Ymirjar Lord's Battleplate", "Sanctified Ymirjar Lord's Battleplate",
    "Heroes' Dreadnaught Gauntlets", "Valorous Dreadnaught Gauntlets", "Valorous Siegebreaker Gauntlets",
    "Conqueror's Siegebreaker Gauntlets", "Wrynn's Gauntlets of Conquest", "Hellscream's Gauntlets of Conquest",
    "Wrynn's Gauntlets of Triumph", "Hellscream's Gauntlets of Triumph", "Ymirjar Lord's Gauntlets",
    "Sanctified Ymirjar Lord's Gauntlets", "Heroes' Dreadnaught Legplates", "Valorous Dreadnaught Legplates",
    "Valorous Siegebreaker Legplates", "Conqueror's Siegebreaker Legplates", "Wrynn's Legplates of Conquest",
    "Hellscream's Legplates of Conquest", "Wrynn's Legplates of Triumph", "Hellscream's Legplates of Triumph",
    "Ymirjar Lord's Legplates", "Sanctified Ymirjar Lord's Legplates",
    # head
    "Fire-Scorched Greathelm", "Guise of the Midgard Serpent", "Helmet of Wrath", "Helm of Thunderous Rampage",
    "Faceplate of Thunderous Rampage", "Discarded Bag of Entrails", "Taldron's Short-Sighted Helm",
    # neck
    "Necklace of Arcane Spheres", "Broach of the Wailing Night", "Rimetooth Pendant",
    # shoulders
    "Spaulders of the Giant Lords", "Trollwoven Spaulders", "Shoulderpads of the Monolith",
    "Duskstalker Shoulderpads", "Duskstalker Pauldrons", "Skinned Whelp Shoulders", "Twilight Scale Shoulders",
    # back
    "Shroud of Reverberation", "Drape of the Drakerider", "Cloak of the Silver Covenant",
    "Cloak of Serrated Blades", "Cloak of the Untamed Predator", "Drape of the Untamed Predator",
    "Might of the Ocean Serpent", "Recovered Scarlet Onslaught Cape",
    # chest
    "Chestplate of the Risen Soldier", "Breastplate of Frozen Pain", "Winter's Icy Embrace", "Titanium Razorplate",
    "Armor of Shifting Shadows", "Vest of Shifting Shadows", "Ikfirus's Sack of Wonder",
    "Castle Breaker's Battleplate", "Chestguard of the Frigid Noose",
    # wrists
    "Cast Iron Shackles", "Cuffs of Dark Shadows", "Bracers of Lost Sentiments", "Sinner's Bindings",
    "Decimator's Armguards", "Bracers of the Silent Massacre", "Bracers of the Untold Massacre",
    # hands
    "Gauntlets of Combined Strength", "Bladebreaker Gauntlets", "Gauntlets of Ruthless Reprisal",
    "Cat Burglar's Grips", "Gloves of the Dark Exile", "Throatrender Handguards",
    # waist
    "The General's Steel Girdle", "Flame-Bathed Steel Girdle", "Blistered Belt of Decay", "Strategist's Belt",
    "Belt of the Titans", "Girdle of Embers", "Belt of Deathly Dominion", "Waistguard of Deathly Dominion",
    "Girdle of the Impaler", "Belt of the Impaler", "Blood-Drinker's Girdle", "Vengeful Noose",
    # legs
    "Leggings of Discord", "Leggings of Innumerable Barbs", "Legplates of Bloody Reprisal",
    "Legplates of Steel Implants", "Legplates of Double Strikes", "Infectious Skitterer Leggings",
    "Legguards of the Lurking Threat", "Leggings of the Lurking Threat", "Leggings of Northern Lights",
    "Ivory-Inlaid Leggings", "Legplates of Aetheric Strife",
    # feet
    "Spiked Titansteel Treads", "Rift Striders", "Death-Inured Sabatons", "Sabatons of Ruthless Judgment",
    "Greaves of Ruthless Judgment", "Bone Drake's Enameled Boots", "Taldaram's Soft Slippers",
    # rings
    "Band of Frosted Thorns", "Hemorrhaging Circle", "Titanium Impact Band", "Sealing Ring of Grobbulus",
    "Stained-Glass Shard Ring", "Metallic Loop of the Sufferer", "Strength of the Automaton", "Carnivorous Band",
    "Gormok's Band", "Planestalker Band", "Planestalker Signet", "Saurfang's Cold-Forged Band",
    # trinkets
    "Incisor Fragment", "Deathbringer's Will", "Unidentifiable Organ", "Ick's Rotting Thumb",
    # ranged
    "Amanitar Skullbow", "Nesingwary 4000", "Pierce's Pistol", "Titanium Compound Bow", "Nerubian Conquerer",
    "Drake-Mounted Crossbow", "Arrowsong", "Envoy of Mortality", "Final Voyage", "Twirling Blades", "Giant's Bane",
    "Siren's Cry", "Skyforge Crossbow", "Death's Head Crossbow", "Talonstrike", "BRK-1000", "Fezzik's Autocannon",
    "Shrapnel Star", "Njorndar Bone Bow", "Fal'inrush, Defender of Quel'thalas", "Windrunner's Heartseeker",
    "Stakethrower",
]
WARRIOR_ARMS_WOTLK = _WARRIOR_ARMOUR_WOTLK + _WARRIOR_TWOHAND
# Fury: a two-hander in each hand with Titan's Grip, Combat's one-handers until then
WARRIOR_FURY_WOTLK = _WARRIOR_ARMOUR_WOTLK + ROGUE_COMBAT_WEAPONS_WOTLK
WARRIOR_TG_WOTLK = WARRIOR_ARMS_WOTLK + ROGUE_COMBAT_WEAPONS_WOTLK
# Protection: the paladin tank's, less its own, and Warcraft Tavern's Protection page
WARRIOR_PROT_WOTLK = [e for e in PALADIN_PROT_WOTLK if not _PALADINS_OWN.search(str(e))] + [
    # tier
    "Heroes' Dreadnaught Greathelm", "Valorous Dreadnaught Greathelm", "Valorous Siegebreaker Greathelm",
    "Conqueror's Siegebreaker Greathelm", "Wrynn's Greathelm of Conquest", "Hellscream's Greathelm of Conquest",
    "Wrynn's Greathelm of Triumph", "Hellscream's Greathelm of Triumph", "Ymirjar Lord's Greathelm",
    "Sanctified Ymirjar Lord's Greathelm", "Heroes' Dreadnaught Pauldrons", "Valorous Dreadnaught Pauldrons",
    "Valorous Siegebreaker Pauldrons", "Conqueror's Siegebreaker Pauldrons", "Wrynn's Pauldrons of Conquest",
    "Hellscream's Pauldrons of Conquest", "Wrynn's Pauldrons of Triumph", "Hellscream's Pauldrons of Triumph",
    "Ymirjar Lord's Pauldrons", "Sanctified Ymirjar Lord's Pauldrons", "Heroes' Dreadnaught Breastplate",
    "Valorous Dreadnaught Breastplate", "Valorous Siegebreaker Breastplate", "Conqueror's Siegebreaker Breastplate",
    "Wrynn's Breastplate of Conquest", "Hellscream's Breastplate of Conquest", "Wrynn's Breastplate of Triumph",
    "Hellscream's Breastplate of Triumph", "Ymirjar Lord's Breastplate", "Sanctified Ymirjar Lord's Breastplate",
    "Heroes' Dreadnaught Handguards", "Valorous Dreadnaught Handguards", "Valorous Siegebreaker Handguards",
    "Conqueror's Siegebreaker Handguards", "Wrynn's Handguards of Conquest", "Hellscream's Handguards of Conquest",
    "Wrynn's Handguards of Triumph", "Hellscream's Handguards of Triumph", "Ymirjar Lord's Handguards",
    "Sanctified Ymirjar Lord's Handguards", "Heroes' Dreadnaught Legguards", "Valorous Dreadnaught Legguards",
    "Valorous Siegebreaker Legguards", "Conqueror's Siegebreaker Legguards", "Wrynn's Legguards of Conquest",
    "Hellscream's Legguards of Conquest", "Wrynn's Legguards of Triumph", "Hellscream's Legguards of Triumph",
    "Ymirjar Lord's Legguards", "Sanctified Ymirjar Lord's Legguards",
    # armor
    "Helm of the Ley-Guardian", "Helm of Wrath", "Faceguard of Wrath", "Betrayer's Choker",
    "Shoulderguards of the Solemn Watch", "Cloak of Peaceful Resolutions",
    "Gauntlets of the Royal Watch", "Gauntlets of the Iron Furnace", "Black Spire Sabatons",
    "Undiminished Battleplate",
    # rings and trinkets
    "The General's Heart", "Mjolnir Runestone", "Grim Toll", "Unidentifiable Organ",
    # weapons
    "Split Greathammer", "Caress of Insanity", "Vulmir, the Northern Tempest", "Crygil's Discarded Plate Panel",
    # ranged
    "Armor Plated Combat Shotgun", "Accursed Bow of the Elite", "Nerubian Conquerer", "Titanium Compound Bow",
    "Spinning Fate", "Envoy of Mortality", "Veranus' Bane", "Magnetized Projectile Emitter", "Twirling Blades",
    "Avalanche", "Rifle of the Platinum Guard", "Blades of the Sable Cross", "Frenzystrike Longbow",
    "Dreamhunter's Carbine", "Rowan's Rifle of Silver Bullets",
]











# The guide's picks for each warrior spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike): Naxxramas's, Ulduar's, the Trial's Tier 9 and the
# rest, Icecrown's Tier 10 and the Ruby Sanctum's. Fury's serve it with and without Titan's Grip.
WARRIOR_ARMS_FLOORS_WOTLK = {
    "Ashen Band of Endless Vengeance": 570, "Astrylian's Sutured Cinch": 665, "Belt of Deathly Dominion": 575,
    "Bracers of the Silent Massacre": 425, "Bracers of the Untold Massacre": 425, "Brann's Sealing Ring": 375,
    "Brann's Signet Ring": 405, "Collar of Ceaseless Torment": 395, "Collar of Unending Torment": 395,
    "Conqueror's Siegebreaker Battleplate": 660, "Conqueror's Siegebreaker Gauntlets": 500,
    "Conqueror's Siegebreaker Shoulderplates": 540, "Dark Matter": 260, "Deathbringer's Will": 275,
    "Drape of the Faceless General": 360, "Dual-blade Butcher": 3270, "Favor of the Dragon Queen": 325,
    "Frostbrood Sapphire Ring": 505, "Gauntlets of Bitter Reprisal": 575, "Girdle of Razuvious": 415,
    "Gloves of Bitter Reprisal": 575, "Greatring of Collision": 295, "Grim Toll": 175,
    "Hellscream's Battleplate of Triumph": 795, "Icewalker Treads": 580, "Iron-Spring Jumpers": 480,
    "Justicebringer": 3270, "Lana'thel's Chain of Flagellation": 480, "Leggings of Northern Lights": 910,
    "Legguards of Cunning Deception": 685, "Legplates of Double Strikes": 605, "Mjolnir Runestone": 250,
    "Penumbra Pendant": 500, "Ruthlessness": 295, "Sanctified Ymirjar Lord's Battleplate": 955,
    "Sanctified Ymirjar Lord's Helmet": 885, "Sanctified Ymirjar Lord's Shoulderplates": 705,
    "Sharpened Twilight Scale": 280, "Sylvanas' Cunning": 530, "Toskk's Maximized Wristguards": 510,
    "Treads of the Icewalker": 580, "Valorous Dreadnaught Battleplate": 640, "Valorous Dreadnaught Gauntlets": 470,
    "Vereesa's Dexterity": 530, "Waistguard of Deathly Dominion": 575, "Whispering Fanged Skull": 265,
    "Wristbands of the Sentinel Huntress": 345, "Wrynn's Battleplate of Triumph": 795,
}
WARRIOR_FURY_TG_FLOORS_WOTLK = {
    "Aldriana's Gloves of Secrecy": 680, "Ashen Band of Endless Vengeance": 580, "Astrylian's Sutured Cinch": 650,
    "Band of Callous Aggression": 375, "Band of the Violent Temperment": 375, "Bracers of the Silent Massacre": 425,
    "Bracers of the Untold Massacre": 425, "Brann's Signet Ring": 360, "Catastrophe": (0, 1690),
    "Charge of the Demon Lord": 400, "Charge of the Eredar": 400, "Conqueror's Siegebreaker Battleplate": 635,
    "Dark Matter": 250, "Deathbringer's Will": 275, "Drape of the Faceless General": 370, "Dual-blade Butcher": 2485,
    "Envoy of Mortality": 220, "Favor of the Dragon Queen": 335, "Frostbrood Sapphire Ring": 510,
    "Gauntlets of Bitter Reprisal": 575, "Gloves of Bitter Reprisal": 575, "Greatring of Collision": 305,
    "Grievance": (0, 1690), "Grim Toll": 175, "Hellscream's Battleplate of Triumph": 785, "Justicebringer": 2485,
    "Legguards of Cunning Deception": 670, "Mjolnir Runestone": 260, "Pendulum of Infinity": 380,
    "Penumbra Pendant": 500, "Ring of Callous Aggression": 375, "Ring of Invincibility": 305,
    "Ring of the Violent Temperament": 375, "Sanctified Ymirjar Lord's Battleplate": 940,
    "Sanctified Ymirjar Lord's Helmet": 890, "Sanctified Ymirjar Lord's Shoulderplates": 690,
    "Shadowvault Slayer's Cloak": 460, "Sharpened Twilight Scale": 280, "Shoulderplates of the Celestial Watch": 530,
    "Sindragosa's Cruel Claw": 480, "Sinner's Bindings": 345, "Stalk-Skin Belt": 415, "Starfall Girdle": 535,
    "Sylvanas' Cunning": 515, "Toskk's Maximized Wristguards": 515, "Umbrage Armbands": 535,
    "Valorous Dreadnaught Legplates": 615, "Vereesa's Dexterity": 515, "Whispering Fanged Skull": 265,
    "Wrynn's Battleplate of Triumph": 785,
}
WARRIOR_PROT_FLOORS_WOTLK = {
    "Bile-Encrusted Medallion": 360, "Conqueror's Siegebreaker Legguards": 620, "Dreadscale Armguards": 355,
    "Dreadscale Bracers": 355, "Fate's Clutch": 310, "Gatekeeper": 235, "Hellscream Slicer": 630,
    "Petrified Twilight Scale": 210, "Platinum Mesh Cloak": 235, "Sanctified Ymirjar Lord's Breastplate": 795,
    "Sanctified Ymirjar Lord's Handguards": 570, "Sanctified Ymirjar Lord's Pauldrons": 585,
    "Signet of the Impregnable Fortress": 235, "Stormpike Cleaver": 630, "Valorous Dreadnaught Breastplate": 515,
    "Valorous Dreadnaught Handguards": 380, "Valorous Dreadnaught Pauldrons": 385,
}

# Shamans, Warcraft Tavern's pages for every phase from fresh 80 to the Ruby Sanctum.
# Tier 9 comes as Nobundo's (Alliance) and Thrall's (Horde).
# Enhancement: Warcraft Tavern's Standard build (attack power; its Spellhance picks are a caster's)
_SHAMAN_ENH_ARMOUR = [
    "Heroes' Earthshatter Faceguard", "Valorous Earthshatter Faceguard", "Valorous Worldbreaker Faceguard",
    "Conqueror's Worldbreaker Faceguard", "Nobundo's Faceguard of Conquest", "Thrall's Faceguard of Conquest",
    "Nobundo's Faceguard of Triumph", "Thrall's Faceguard of Triumph", "Frost Witch's Faceguard",
    "Sanctified Frost Witch's Faceguard", "Heroes' Earthshatter Shoulderguards",
    "Valorous Earthshatter Shoulderguards", "Valorous Worldbreaker Shoulderguards",
    "Conqueror's Worldbreaker Shoulderguards", "Nobundo's Shoulderguards of Conquest",
    "Thrall's Shoulderguards of Conquest", "Nobundo's Shoulderguards of Triumph",
    "Thrall's Shoulderguards of Triumph", "Frost Witch's Shoulderguards", "Sanctified Frost Witch's Shoulderguards",
    "Heroes' Earthshatter Chestguard", "Valorous Earthshatter Chestguard", "Valorous Worldbreaker Chestguard",
    "Conqueror's Worldbreaker Chestguard", "Nobundo's Chestguard of Conquest", "Thrall's Chestguard of Conquest",
    "Nobundo's Chestguard of Triumph", "Thrall's Chestguard of Triumph", "Frost Witch's Chestguard",
    "Sanctified Frost Witch's Chestguard", "Heroes' Earthshatter Grips", "Valorous Earthshatter Grips",
    "Valorous Worldbreaker Grips", "Conqueror's Worldbreaker Grips", "Nobundo's Grips of Conquest",
    "Thrall's Grips of Conquest", "Nobundo's Grips of Triumph", "Thrall's Grips of Triumph", "Frost Witch's Grips",
    "Sanctified Frost Witch's Grips", "Heroes' Earthshatter War-Kilt", "Valorous Earthshatter War-Kilt",
    "Valorous Worldbreaker War-Kilt", "Conqueror's Worldbreaker War-Kilt", "Nobundo's War-Kilt of Conquest",
    "Thrall's War-Kilt of Conquest", "Nobundo's War-Kilt of Triumph", "Thrall's War-Kilt of Triumph",
    "Frost Witch's War-Kilt", "Sanctified Frost Witch's War-Kilt", "Collar of Dissolution",
    "Hammerhead Sharkskin Cloak", "Slime Stream Bands", "Torn Web Wrapping", "Pack-Ice Striders",
    "Inscribed Band of the Kirin Tor", "Surge Needle Ring", "Meteorite Whetstone", "Mirror of Truth",
    "Titansteel Spellblade", "Pride", "Blue Aspect Helm", "Wyrmrest Necklace of Power", "Drape of the Deadly Foe",
    "Boots of the Great Construct", "Strong-Handed Ring", "Wraith Strike", "The Stray", "Boundless Gaze",
    "Pendulum of Infinity", "Nymph Heart Charm", "Shoulderpads of the Intruder", "Drape of Icy Intent",
    "Drape of the Lithe", "Solar Bindings", "Frost-bound Chain Bracers", "Bindings of Winter Gale",
    "Gloves of the Steady Hand", "Belt of Dragons", "Belt of the Ardent Marksman", "Greaves of Swift Vengeance",
    "Tempered Mercury Greaves", "Metallic Loop of the Sufferer", "Loop of the Agile", "Comet's Trail",
    "Dark Matter", "Golden Saronite Dragon", "Caress of Insanity", "Mimiron's Flight Goggles",
    "Circlet of True Sight", "Arc-Scorched Helmet", "Choker of the Abyss", "Ancient Pendant of Arathor",
    "Brilliant Hailstone Amulet", "Mantle of Fiery Vengeance", "Ironaya's Discarded Mantle",
    "Pauldrons of Concealed Loathing", "Helm of the Furnace Master", "Crown of Ten Storms", "Charge of the Eredar",
    "Charge of the Demon Lord", "Collar of Ceaseless Torment", "Collar of Unending Torment",
    "Sparkling Onyxia Tooth Pendant", "Snowserpent Mail Helm", "Precious's Putrid Collar", "Wodin's Lucky Necklace",
    "Dual-Bladed Pauldrons", "Shadowvault Slayer's Cloak", "Drape of the Untamed Predator",
    "Cloak of the Untamed Predator", "Carapace of Forgotten Kings", "Hauberk of a Thousand Cuts",
    "Umbrage Armbands", "Scourge Hunter's Vambraces", "Icecrown Rampart Bracers", "Anub'ar Stalker's Gloves",
    "Nerub'ar Stalker's Cord", "Blood-Drinker's Girdle", "Astrylian's Sutured Cinch", "Gangrenous Leggings",
    "Treads of the Wasteland", "Wyrmwing Treads", "Signet of Twilight", "Ashen Band of Endless Vengeance",
    "Band of the Bone Colossus", "Frostbrood Sapphire Ring", "Sharpened Twilight Scale", "Deathbringer's Will",
    "Havoc's Call, Blade of Lordaeron Kings", "Keleseth's Seducer", "Treacherous Shoulderpads",
    "Shoulderpads of the Infamous Knave", "Shoulders of Misfortune", "Shoulderpads of the Monolith",
    "Pauldrons of the Timeless Hunter", "Pauldrons of the Shadow Hunter", "Drape of the Faceless General",
    "Winter's Frigid Embrace", "Shawl of the Shattered Giant", "Cloak of Mastery", "Vereesa's Dexterity",
    "Sylvanas' Cunning", "Cloak of the Silver Covenant", "Cloak of Serrated Blades", "Chestguard of the Lasher",
    "Tunic of the Limber Stalker", "Chestguard of the Ravenous Fiend", "Chestguard of Flagrant Prowess",
    "Embrace of the Gladiator", "Chestguard of Insidious Intent", "Breastplate of Cruel Intent",
    "Cuirass of Cruel Intent", "Cuirass of Calamitous Fate", "Fluxing Energy Coils",
    "Bracers of the Smothering Inferno", "Armbands of the Wary Lookout", "Wristguards of Ceaseless Regret",
    "Armbands of the Northern Stalker", "Bracers of the Northern Stalker", "Crusader's Dragonscale Bracers",
    "Bracers of Dark Determination", "Armbands of Dark Determination", "Bracers of the Untold Massacre",
    "Bracers of the Silent Massacre", "Gloves of Taut Grip", "Gloves of the Dark Exile",
    "Rusted-Link Spiked Gauntlets", "Soul-Devouring Cinch", "Belt of the Blood Pit", "Nimble Climber's Belt",
    "Belt of Merciless Cruelty", "Belt of Fierce Competition", "Waistguard of the Creator",
    "Belt of the Merciless Killer", "Belt of the Pitiless Killer", "Belt of Deathly Dominion",
    "Waistguard of Deathly Dominion", "Leggings of the Insatiable", "Leggings of Swift Reflexes",
    "Leggings of Brazen Trespass", "Darkcore Leggings", "Leggings of the Tireless Sentry",
    "Leggings of the Broken Beast", "Legwraps of the Broken Beast", "Legguards of the Lurking Threat",
    "Leggings of the Lurking Threat", "Boots of Living Scale", "Boots of Unsettled Prey", "Treads of the Invader",
    "Scale Boots of the Outlander", "Treads of Dismal Fortune", "Sentinel Scouting Greaves",
    "Warsong Poacher's Greaves", "Sabatons of Ruthless Judgment", "Greaves of Ruthless Judgment", "Acidmaw Boots",
    "Acidmaw Treads", "Etched Band of the Kirin Tor", "Band of Draconic Guile", "Sinner's Confession",
    "Uruka's Band of Zeal", "Brann's Signet Ring", "Brann's Sealing Ring", "Ring of Callous Aggression",
    "Band of Callous Aggression", "Planestalker Signet", "Planestalker Band", "Band of Lights", "Mjolnir Runestone",
    "Pyrite Infuser", "Banner of Victory", "Blood of the Old God", "Death's Verdict", "Death's Choice",
    "The Masticator", "Stormtip", "Bloodcrush Cudgel", "Spectral Kris", "Aledar's Battlestar",
    "Vulmir, the Northern Tempest", "Remorseless", "Cudgel of the Damned", "Stormpike Cleaver", "Hellscream Slicer",
    "The Lion's Maw", "Frostblade Hatchet", "The Grinder", "Blackhorn Bludgeon", "Eyes of Bewilderment",
    "Frayed Scoundrel's Cap", "Horns of the Spurned Val'kyr", "Geistlord's Punishment Sack",
    "Taldron's Short-Sighted Helm", "Arcane Loops of Anger", "Barbed Ymirheim Choker", "Coil of Missing Gems",
    "Sindragosa's Cruel Claw", "Rimetooth Pendant", "Spurned Val'kyr Shoulderguards",
    "Shoulderpads of the Morbid Ritual", "Cultist's Bloodsoaked Spaulders", "Accursed Crawling Cape",
    "Recovered Scarlet Onslaught Cape", "Frostsworn Bone Chestpiece", "Choking Hauberk", "Blackened Geist Ribs",
    "Ikfirus's Sack of Wonder", "Longstrider's Vest", "Essence of Suffering", "Chewed Leather Wristguards",
    "Gondria's Spectral Bracer", "Gloves of the Endless Dark", "Hoarfrost Gauntlets", "Carpal Tunnelers",
    "Handgrips of Frost and Sleet", "Belt of Rotted Fingernails", "Scabrous Zombie Leather Belt",
    "Band of the Night Raven", "Linked Scourge Vertebrae", "Fleshwerk Leggings", "Frostsworn Bone Leggings",
    "Legguards of the Twisted Dream", "Leggings of Northern Lights", "Draconic Bonesplinter Legguards",
    "Rock-Steady Treads", "Footpads of Impending Death", "Spiked Toestompers", "Muddied Boots of Brill",
    "Frostbitten Fur Boots", "Runed Band of the Kirin Tor", "Seal of the Twilight Queen",
    "Saurfang's Cold-Forged Band", "Seal of Many Mouths", "Needle-Encrusted Scorpion", "Whispering Fanged Skull",
    "Herkuml War Token", "Nighttime", "Black Icicle", "Seven-Fingered Claws", "Blood Weeper",
    "Frost Giant's Cleaver", "Heaven's Fall, Kryss of a Thousand Lies", "Rib Spreader", "Bloodsipper",
    # totems, in the guide's order: what they do isn't a stat
    ("Totem of Splintering", 50), ("Totem of Dueling", 60), ("Furious Gladiator's Totem of Indomitability", 70),
    ("Totem of Quaking Earth", 90), ("Totem of Electrifying Wind", 95), ("Totem of the Avalanche", 110),
    ("Bizuri's Totem of Shattered Ice", 120),
]
# (two-handers until Dual Wield is learned: the one-handers' own values are for a pair)
_SHAMAN_ONEHAND = {"Wraith Strike", "The Stray", "Golden Saronite Dragon", "Caress of Insanity", "Remorseless",
                   "Cudgel of the Damned", "Stormpike Cleaver", "Hellscream Slicer",
                   "Havoc's Call, Blade of Lordaeron Kings", "Keleseth's Seducer"}
SHAMAN_ENH_WOTLK = _SHAMAN_ENH_ARMOUR + [
    "Betrayer of Humanity", "Catastrophe", "Colossal Skull-Clad Cleaver", "Death's Bite", "Demise",
    "Dual-blade Butcher", "Edge of Ruin", "Garfrost's Two-Ton Hammer", "Grievance", "Hammer of Crushing Whispers",
    "Inevitable Defeat", "Ironsoul", "Justicebringer", "Lothar's Edge", "Mojo Masked Crusher",
    "Mor'kosh, the Bloodreaver", "Oxheart", "Stormedge", "The Jawbone", "Titansteel Destroyer",
    "Tyrannical Beheader", "Warmace of Menethil", "Edge of Oblivion", "Worldcarver", "Ramaladni's Blade of Culling",
    "Cryptmaker",
]
SHAMAN_ENH_DW_WOTLK = _SHAMAN_ENH_ARMOUR
SHAMAN_ELE_WOTLK = [
    "Heroes' Earthshatter Helm", "Valorous Earthshatter Helm", "Valorous Worldbreaker Helm",
    "Conqueror's Worldbreaker Helm", "Nobundo's Helm of Conquest", "Thrall's Helm of Conquest",
    "Nobundo's Helm of Triumph", "Thrall's Helm of Triumph", "Frost Witch's Helm", "Sanctified Frost Witch's Helm",
    "Heroes' Earthshatter Shoulderpads", "Valorous Earthshatter Shoulderpads", "Valorous Worldbreaker Shoulderpads",
    "Conqueror's Worldbreaker Shoulderpads", "Nobundo's Shoulderpads of Conquest",
    "Thrall's Shoulderpads of Conquest", "Nobundo's Shoulderpads of Triumph", "Thrall's Shoulderpads of Triumph",
    "Frost Witch's Shoulderpads", "Sanctified Frost Witch's Shoulderpads", "Heroes' Earthshatter Hauberk",
    "Valorous Earthshatter Hauberk", "Valorous Worldbreaker Hauberk", "Conqueror's Worldbreaker Hauberk",
    "Nobundo's Hauberk of Conquest", "Thrall's Hauberk of Conquest", "Nobundo's Hauberk of Triumph",
    "Thrall's Hauberk of Triumph", "Frost Witch's Hauberk", "Sanctified Frost Witch's Hauberk",
    "Heroes' Earthshatter Gloves", "Valorous Earthshatter Gloves", "Valorous Worldbreaker Gloves",
    "Conqueror's Worldbreaker Gloves", "Nobundo's Gloves of Conquest", "Thrall's Gloves of Conquest",
    "Nobundo's Gloves of Triumph", "Thrall's Gloves of Triumph", "Frost Witch's Gloves",
    "Sanctified Frost Witch's Gloves", "Heroes' Earthshatter Kilt", "Valorous Earthshatter Kilt",
    "Valorous Worldbreaker Kilt", "Conqueror's Worldbreaker Kilt", "Nobundo's Kilt of Conquest",
    "Thrall's Kilt of Conquest", "Nobundo's Kilt of Triumph", "Thrall's Kilt of Triumph", "Frost Witch's Kilt",
    "Sanctified Frost Witch's Kilt", "Electroflux Sight Enhancers", "Brood Plague Helmet", "Necklace of Taldaram",
    "Titanium Spellshock Necklace", "Mantle of Discarded Ways", "Deathchill Cloak", "Ancient Dragon Spirit Cape",
    "Ebonweave Robe", "Limb Regeneration Bracers", "Bands of Channeled Energy", "Fiery Obelisk Handguards",
    "Mail Girdle of the Audient Earth", "Slad'ran's Coiled Cord", "Legguards of Nature's Power",
    "Revenant's Treads", "Sabatons of the Ages", "Annhylde's Ring", "The Prospector's Prize", "Band of Guile",
    "Sundial of the Exiled", "Darkmoon Card: Greatness", "Forge Ember", "Mark of the War Prisoner",
    "Titansteel Guardian", "War Mace of Unrequited Love", "Gavel of the Fleshcrafter", "Zom's Crackling Bulwark",
    "Facade Shield of Glyphs", "Wyrmrest Necklace of Power", "Pennant Cloak", "Fallout Impervious Tunic",
    "Bands of Mutual Respect", "Benefactor's Gauntlets", "Girdle of Recuperation", "Cincture of Polarity",
    "Leggings of the Wanton Spellcaster", "Eruption-Scarred Boots", "Signet of Manifested Pain",
    "Signet of the Malevolent", "Ring of the Fated", "Dying Curse", "Torch of Holy Fire", "Voice of Reason",
    "Collar of the Wyrmhunter", "Helm of Veiled Energies", "Pendant of the Shallow Grave", "Pendant of Fiery Havoc",
    "Sapphire Amulet of Renewal", "Observer's Mantle", "Drape of Mortal Downfall", "Sunglimmer Cloak",
    "Breastplate of the Stoneshaper", "Bindings of Winter Gale", "Grasps of Reason", "Bracers of Unleashed Magic",
    "Pharos Gloves", "Gloves of Whispering Winds", "Runeshaper's Gloves", "Star-beaded Clutch",
    "Belt of the Fallen Wyrm", "Starwatcher's Binding", "Leggings of the Enslaved Idol",
    "Treads of the False Oracle", "Boots of Fiery Resolution", "Spellslinger's Slippers", "Conductive Seal",
    "Nebula Band", "Starshine Circle", "Pyrelight Circle", "Inscribed Signet of the Kirin Tor",
    "Fire Orchid Signet", "Flare of the Heavens", "Living Flame", "Pandora's Plea", "Constellus", "Wisdom's Hold",
    "Aesuga, Hand of the Ardent Champion", "Soulscribe", "Pulsing Spellshield", "Cosmos",
    "Amulet of the Silent Eulogy", "Blood Queen's Crimson Choker", "Horrific Flesh Epaulets",
    "Frostbinder's Shredded Cape", "Bloodsunder's Bracers", "Crushing Coldwraith Belt", "Plague Scientist's Boots",
    "Earthsoul Boots", "Ring of Rapid Ascent", "Ashen Band of Endless Destruction", "Dislodged Foreign Object",
    "Phylactery of the Nameless Lich", "Royal Scepter of Terenas II", "Bulwark of Smouldering Steel",
    "Cowl of Malefic Repose", "Cloak of Burning Dusk", "Jaina's Radiance", "Aethas' Intensity",
    "Robes of Azure Downfall", "Bracers of Fiery Night", "Phaseshifter's Bracers", "Gunship Captain's Mittens",
    "Split Shape Belt", "Plaguebringer's Stained Pants", "Boots of Divided Being", "Valanar's Other Signet Ring",
    "Cerise Coiled Ring", "Charred Twilight Scale", "Frozen Bonespike", "Tel'thas, Dagger of the Blood King",
    "Bastion of Purity", "Bastion of Resolve", "Lost Pavise of the Blue Flight", "Helm of the Spirit Shock",
    "Fallen Sentry's Hood", "Sightless Crown of Ulmaas", "Gaze of the Unknown", "Polished Mirror Helm",
    "Tattered Glacial-Woven Hood", "Arcane Loops of Anger", "Love's Prisoner", "Coil of Missing Gems",
    "Symbol of Redemption", "Chain of Latent Energies", "Wail of the Val'kyr", "Cry of the Val'kyr",
    "Soulcleave Pendant", "Stiffened Corpse Shoulderpads", "Frayed Abomination Stitching Shoulders",
    "Very Fashionable Shoulders", "Mantle of Inconsolable Fear", "Mantle of Tattered Feathers",
    "Mantle of the Extensive Mind", "Mantle of Gnarled Overgrowth", "Dark Runic Mantle",
    "Shoulderpads of the Glacial Wilds", "Cloak of the Fallen Cardinal", "Kurisu's Indecision",
    "Cloak of Kea Feathers", "Drape of Surgery", "Drape of Bitter Incantation", "Drape of the Sunreavers",
    "Drape of the Messenger", "Merlin's Robe", "Palebone Robes", "Ancient Polar Bear Hide",
    "Ensorcelled Nerubian Breastplate", "Revenant's Breastplate", "The Lady's Brittle Bracers",
    "Bejeweled Wizard's Bracers", "Black Chitin Bracers", "Bracer of Worn Molars", "Ghostly Wristwraps",
    "Cuffs of the Shadow Ascendant", "Wristguards of Subterranean Moss", "Seven Stormy Mornings",
    "Bracers of Cloudy Omen", "Wristwraps of Cloudy Omen", "Bindings of Dark Essence", "Dark Essence Bindings",
    "Bracers of Eternal Dreaming", "Ether-Soaked Bracers", "Suspiciously Soft Gloves", "Essence of Desire",
    "Cold Sweat Grips", "Mitts of Burning Hail", "Spellweave Gloves", "Gloves of the Lifeless Touch",
    "Handwraps of the Lifeless Touch", "Blizzard Keeper's Mitts", "Stormbringer Gloves", "Belt of the Blood Nova",
    "Sash of Ancient Power", "Strip of Remorse", "Blue Belt of Chaos", "Braid of Salt and Fire", "Essence of Anger",
    "Cord of Biting Cold", "Belt of Biting Cold", "Icehowl Binding", "Icehowl Cinch", "Waistband of Despair",
    "Cauterized Cord", "Leggings of Woven Death", "Lightning-Infused Leggings", "Rimewoven Silks",
    "Legguards of Untimely Demise", "Black Dragonskin Breeches", "Legwraps of the Awakening",
    "Leggings of the Awakening", "Legguards of Concealed Hatred", "Leggings of Concealed Hatred", "Mudslide Boots",
    "Lightning Grounded Boots", "Barkhide Treads", "Boots of the Crackling Flame", "Boots of Tremoring Earth",
    "Sabatons of Tremoring Earth", "Footpads of the Icy Floe", "Boots of the Icy Floe", "Boots of the Frozen Seed",
    "Ring of the Darkmender", "Circle of the Darkmender", "Oath of Empress Zoe", "Spiteful Signet",
    "Sinner's Confession", "Band of Channeled Magic", "Titanium Spellshock Ring", "Nevermelting Ice Crystal",
    "Abyssal Rune", "Embrace of the Spider", "Figurine - Twilight Serpent", "Reign of the Unliving",
    "Reign of the Dead", "Muradin's Spyglass", "Hammer of Purified Flame", "Surgeon's Needle", "Spectral Kris",
    "Bone Golem Scapula", "Mariel's Sorrow", "Misery's End", "Suffering's End", "Blade of Tarasque",
    "Barb of Tarasque", "Ice Layered Barrier", "Shriveled Heart", "Protector of Frigid Souls",
    "Protective Barricade of the Light", "Changeling Gloves", "Kilt of Untreated Wounds", "Helm of Ten Storms",
    # totems, in the guide's order: what they do isn't a stat
    ("Venture Co. Lightning Rod", 40), ("Totem of the Elemental Plane", 60), ("Thunderfall Totem", 68),
    ("Furious Gladiator's Totem of Survival", 72), ("Totem of Hex", 80), ("Totem of Electrifying Wind", 100),
    ("Bizuri's Totem of Shattered Ice", 120),
]
SHAMAN_RESTO_WOTLK = [
    "Heroes' Earthshatter Headpiece", "Valorous Earthshatter Headpiece", "Valorous Worldbreaker Headpiece",
    "Conqueror's Worldbreaker Headpiece", "Nobundo's Headpiece of Conquest", "Thrall's Headpiece of Conquest",
    "Nobundo's Headpiece of Triumph", "Thrall's Headpiece of Triumph", "Frost Witch's Headpiece",
    "Sanctified Frost Witch's Headpiece", "Heroes' Earthshatter Spaulders", "Valorous Earthshatter Spaulders",
    "Valorous Worldbreaker Spaulders", "Conqueror's Worldbreaker Spaulders", "Nobundo's Spaulders of Conquest",
    "Thrall's Spaulders of Conquest", "Nobundo's Spaulders of Triumph", "Thrall's Spaulders of Triumph",
    "Frost Witch's Spaulders", "Sanctified Frost Witch's Spaulders", "Heroes' Earthshatter Tunic",
    "Valorous Earthshatter Tunic", "Valorous Worldbreaker Tunic", "Conqueror's Worldbreaker Tunic",
    "Nobundo's Tunic of Conquest", "Thrall's Tunic of Conquest", "Nobundo's Tunic of Triumph",
    "Thrall's Tunic of Triumph", "Frost Witch's Tunic", "Sanctified Frost Witch's Tunic",
    "Heroes' Earthshatter Handguards", "Valorous Earthshatter Handguards", "Valorous Worldbreaker Handguards",
    "Conqueror's Worldbreaker Handguards", "Nobundo's Handguards of Conquest", "Thrall's Handguards of Conquest",
    "Nobundo's Handguards of Triumph", "Thrall's Handguards of Triumph", "Frost Witch's Handguards",
    "Sanctified Frost Witch's Handguards", "Heroes' Earthshatter Legguards", "Valorous Earthshatter Legguards",
    "Valorous Worldbreaker Legguards", "Conqueror's Worldbreaker Legguards", "Nobundo's Legguards of Conquest",
    "Thrall's Legguards of Conquest", "Nobundo's Legguards of Triumph", "Thrall's Legguards of Triumph",
    "Frost Witch's Legguards", "Sanctified Frost Witch's Legguards", "Spaulders of the Violet Hold", "Wispcloak",
    "Grips of Fierce Pronouncements", "Kilt of Dark Mercy", "Frozen Forest Kilt", "The Egg of Mortal Essence",
    "Spark of Life", "Gavel of the Brewing Storm", "Life-Binder's Locket", "Amulet of Dazzling Light",
    "Bindings of the Decrepit", "Winter Spectacle Gloves", "Girdle of the Gambit", "Footsteps of Malygos",
    "Ring of Decaying Beauty", "Forethought Talisman", "Soul of the Dead", "Charm of Meticulous Timing",
    "Freya's Choker of Warding", "Pauldrons of the Combatant", "Drape of the Sullen Goddess",
    "Shroud of Alteration", "Robes of the Umbral Brute", "Chestguard of the Fallen God", "Windchill Binding",
    "Leggings of the Weary Mystic", "Planewalker Treads", "Boots of the Forgotten Depths",
    "Illustration of the Dragon Soul", "Show of Faith", "Scale of Fates", "Meteorite Crystal", "Soul Preserver",
    "Val'anyr, Hammer of Ancient Kings", "Maiden's Favor", "Maiden's Adoration", "Belt of the Ice Burrower",
    "Binding of the Ice Burrower", "Cord of Pale Thorns", "Belt of Pale Thorns", "Solace of the Defeated",
    "Solace of the Fallen", "Holiday's Grace", "Unclean Surgical Gloves", "Ashen Band of Endless Wisdom",
    "Althor's Abacus", "Trauma", "Ring of Phased Regeneration", "Glowing Twilight Scale", "Cowl of Sheet Lightning",
    "Helmet of the Inner Sanctum", "Pendant of the Somber Witness", "Watchful Eye of Fate", "Frozen Tear of Elune",
    "Pendant of Endless Despair", "Torque of the Red Dragonflight", "Chains of Adoration", "Retcher's Shoulderpads",
    "Shawl of the Caretaker", "Drape of the Spellweaver", "Cloak of the Dying", "Shroud of the Citadel",
    "Flowing Sapphiron Drape", "Firestrider Chestguard", "Robes of Crackling Flame", "Heinous Mail Chestguard",
    "Robes of Hoarse Breaths", "Quartz-studded Harness", "Wristguards of the Firetender", "Pigmented Clan Bindings",
    "Iron Rings of Endurance", "Azure Cloth Bindings", "Armbraces of the Vibrant Flame", "Gloves of Augury",
    "Gloves of Dismal Fortune", "Handgrips of Turmoil", "Handgrips of the Foredoomed", "Handguards of Potent Cures",
    "Belt of the Crystal Tree", "Belt of the Iron Servant", "Beadwork Belt of Shamanic Vision",
    "Belt of Dark Mending", "Ghostflicker Waistband", "Necrogenic Belt", "Girdle of the Dauntless Conqueror",
    "Sash of the Parlor", "Girdle of the Farseer", "Darkspear Ritual Binding", "Ironscale Leggings",
    "Leggings of the Snowy Bramble", "Zodiac Leggings", "Leggings of Profound Darkness",
    "Legwraps of the Master Conjurer", "Wildstrider Legguards", "Leggings of the Tortured Earth",
    "Leggings of the Lifetender", "Leggings of Lost Love", "Leggings of the Soothing Touch",
    "Pants of the Soothing Touch", "Greaves of the Earthbinder", "Starlight Treads",
    "Boots of the Petrified Forest", "Treads of the Dragon Council", "Sabatons of Firmament",
    "Slippers of the Holy Light", "Rainey's Chewed Boots", "Boots of the Servant", "Boots of Wintry Endurance",
    "Savior's Slippers", "Sandals of the Ancient Keeper", "Boots of the Mourning Widow",
    "Sandals of the Mourning Widow", "Etched Signet of the Kirin Tor", "Lady Maye's Sapphire Ring",
    "Signet of Soft Lament", "Glowing Ring of Reclamation", "Eye of the Broodmother", "Figurine - Sapphire Owl",
    "Sif's Remembrance", "Tears of the Vanquished", "Pulse Baton", "Stormtip", "Hammer of the Astral Plane",
    "Infection Repulser", "Ice Spire Scepter", "The Impossible Dream", "Clemency", "Sufferance",
    "Honed Fang of the Mystics", "Aegis of Damnation", "Shield of Assimilation", "Battlemap Hide Helm",
    "Gaze of the Somber Keeper", "Snowstorm Helm", "Heartsick Mender's Cape", "Chestguard of Broken Branches",
    "Shroud of Rime", "Mail of Crimson Coins", "Marwyn's Macabre Fingertips", "Coldwraith Bracers",
    "Deathspeaker Disciple's Belt", "Legwraps of Unleashed Nature", "Lightweave Leggings",
    "Blackened Ghoul Skin Leggings", "Soul Screaming Boots", "Marrowgar's Frigid Eye",
    "Incarnadine Band of Mending", "Purified Lunar Dust", "Sliver of Pure Ice", "Electroflux Sight Enhancers",
    "Brood Plague Helmet", "Necklace of Taldaram", "Titanium Spellshock Necklace", "Mantle of Discarded Ways",
    "Deathchill Cloak", "Ancient Dragon Spirit Cape", "Ebonweave Robe", "Limb Regeneration Bracers",
    "Bands of Channeled Energy", "Fiery Obelisk Handguards", "Mail Girdle of the Audient Earth",
    "Slad'ran's Coiled Cord", "Legguards of Nature's Power", "Revenant's Treads", "Sabatons of the Ages",
    "Annhylde's Ring", "The Prospector's Prize", "Band of Guile", "Sundial of the Exiled",
    "Darkmoon Card: Greatness", "Forge Ember", "Mark of the War Prisoner", "Titansteel Guardian",
    "War Mace of Unrequited Love", "Gavel of the Fleshcrafter", "Zom's Crackling Bulwark",
    "Facade Shield of Glyphs", "Wyrmrest Necklace of Power", "Pennant Cloak", "Fallout Impervious Tunic",
    "Bands of Mutual Respect", "Benefactor's Gauntlets", "Girdle of Recuperation", "Cincture of Polarity",
    "Leggings of the Wanton Spellcaster", "Eruption-Scarred Boots", "Signet of Manifested Pain",
    "Signet of the Malevolent", "Ring of the Fated", "Dying Curse", "Torch of Holy Fire", "Voice of Reason",
    "Collar of the Wyrmhunter", "Helm of Veiled Energies", "Pendant of the Shallow Grave", "Pendant of Fiery Havoc",
    "Sapphire Amulet of Renewal", "Observer's Mantle", "Drape of Mortal Downfall", "Sunglimmer Cloak",
    "Breastplate of the Stoneshaper", "Bindings of Winter Gale", "Grasps of Reason", "Bracers of Unleashed Magic",
    "Pharos Gloves", "Gloves of Whispering Winds", "Runeshaper's Gloves", "Star-beaded Clutch",
    "Belt of the Fallen Wyrm", "Starwatcher's Binding", "Leggings of the Enslaved Idol",
    "Treads of the False Oracle", "Boots of Fiery Resolution", "Spellslinger's Slippers", "Conductive Seal",
    "Nebula Band", "Starshine Circle", "Pyrelight Circle", "Inscribed Signet of the Kirin Tor",
    "Fire Orchid Signet", "Flare of the Heavens", "Living Flame", "Pandora's Plea", "Constellus", "Wisdom's Hold",
    "Aesuga, Hand of the Ardent Champion", "Soulscribe", "Pulsing Spellshield", "Cosmos",
    "Amulet of the Silent Eulogy", "Blood Queen's Crimson Choker", "Horrific Flesh Epaulets",
    "Frostbinder's Shredded Cape", "Bloodsunder's Bracers", "Crushing Coldwraith Belt", "Plague Scientist's Boots",
    "Earthsoul Boots", "Ring of Rapid Ascent", "Ashen Band of Endless Destruction", "Dislodged Foreign Object",
    "Phylactery of the Nameless Lich", "Royal Scepter of Terenas II", "Bulwark of Smouldering Steel",
    "Cowl of Malefic Repose", "Cloak of Burning Dusk", "Jaina's Radiance", "Aethas' Intensity",
    "Robes of Azure Downfall", "Bracers of Fiery Night", "Phaseshifter's Bracers", "Gunship Captain's Mittens",
    "Split Shape Belt", "Plaguebringer's Stained Pants", "Boots of Divided Being", "Valanar's Other Signet Ring",
    "Cerise Coiled Ring", "Charred Twilight Scale", "Frozen Bonespike", "Tel'thas, Dagger of the Blood King",
    "Bastion of Purity", "Bastion of Resolve", "Lost Pavise of the Blue Flight", "Helm of the Spirit Shock",
    "Fallen Sentry's Hood", "Sightless Crown of Ulmaas", "Gaze of the Unknown", "Polished Mirror Helm",
    "Tattered Glacial-Woven Hood", "Arcane Loops of Anger", "Love's Prisoner", "Coil of Missing Gems",
    "Symbol of Redemption", "Chain of Latent Energies", "Wail of the Val'kyr", "Cry of the Val'kyr",
    "Soulcleave Pendant", "Stiffened Corpse Shoulderpads", "Frayed Abomination Stitching Shoulders",
    "Very Fashionable Shoulders", "Mantle of Inconsolable Fear", "Mantle of Tattered Feathers",
    "Mantle of the Extensive Mind", "Mantle of Gnarled Overgrowth", "Dark Runic Mantle",
    "Shoulderpads of the Glacial Wilds", "Cloak of the Fallen Cardinal", "Kurisu's Indecision",
    "Cloak of Kea Feathers", "Drape of Surgery", "Drape of Bitter Incantation", "Drape of the Sunreavers",
    "Drape of the Messenger", "Merlin's Robe", "Palebone Robes", "Ancient Polar Bear Hide",
    "Ensorcelled Nerubian Breastplate", "Revenant's Breastplate", "The Lady's Brittle Bracers",
    "Bejeweled Wizard's Bracers", "Black Chitin Bracers", "Bracer of Worn Molars", "Ghostly Wristwraps",
    "Cuffs of the Shadow Ascendant", "Wristguards of Subterranean Moss", "Seven Stormy Mornings",
    "Bracers of Cloudy Omen", "Wristwraps of Cloudy Omen", "Bindings of Dark Essence", "Dark Essence Bindings",
    "Bracers of Eternal Dreaming", "Ether-Soaked Bracers", "Suspiciously Soft Gloves", "Essence of Desire",
    "Cold Sweat Grips", "Mitts of Burning Hail", "Spellweave Gloves", "Gloves of the Lifeless Touch",
    "Handwraps of the Lifeless Touch", "Blizzard Keeper's Mitts", "Stormbringer Gloves", "Belt of the Blood Nova",
    "Sash of Ancient Power", "Strip of Remorse", "Blue Belt of Chaos", "Braid of Salt and Fire", "Essence of Anger",
    "Cord of Biting Cold", "Belt of Biting Cold", "Icehowl Binding", "Icehowl Cinch", "Waistband of Despair",
    "Cauterized Cord", "Leggings of Woven Death", "Lightning-Infused Leggings", "Rimewoven Silks",
    "Legguards of Untimely Demise", "Black Dragonskin Breeches", "Legwraps of the Awakening",
    "Leggings of the Awakening", "Legguards of Concealed Hatred", "Leggings of Concealed Hatred", "Mudslide Boots",
    "Lightning Grounded Boots", "Barkhide Treads", "Boots of the Crackling Flame", "Boots of Tremoring Earth",
    "Sabatons of Tremoring Earth", "Footpads of the Icy Floe", "Boots of the Icy Floe", "Boots of the Frozen Seed",
    "Ring of the Darkmender", "Circle of the Darkmender", "Oath of Empress Zoe", "Spiteful Signet",
    "Sinner's Confession", "Band of Channeled Magic", "Titanium Spellshock Ring", "Nevermelting Ice Crystal",
    "Abyssal Rune", "Embrace of the Spider", "Figurine - Twilight Serpent", "Reign of the Unliving",
    "Reign of the Dead", "Muradin's Spyglass", "Hammer of Purified Flame", "Surgeon's Needle", "Spectral Kris",
    "Bone Golem Scapula", "Mariel's Sorrow", "Misery's End", "Suffering's End", "Blade of Tarasque",
    "Barb of Tarasque", "Ice Layered Barrier", "Shriveled Heart", "Protector of Frigid Souls",
    "Protective Barricade of the Light", "Changeling Gloves", "Kilt of Untreated Wounds", "Coif of Ten Storms",
    # totems, in the guide's order: what they do isn't a stat
    ("Totem of the Bay", 40), ("Totem of Misery", 60), ("Totem of Forest Growth", 65),
    ("Furious Gladiator's Totem of the Third Wind", 70), ("Steamcaller's Totem", 80),
    ("Totem of Calming Tides", 100), ("Totem of the Surging Sea", 120),
]
















# The guide's picks for each shaman spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike): Naxxramas's, Ulduar's, the Trial's Tier 9 and the
# rest, Icecrown's Tier 10 and the Ruby Sanctum's. Enhancement's serve it with and without Dual Wield.
SHAMAN_ENH_DW_FLOORS_WOTLK = {
    "Armbands of the Northern Stalker": 405, "Ashen Band of Endless Vengeance": 570, "Belt of Dragons": 485,
    "Boots of the Great Construct": 390, "Bracers of the Northern Stalker": 405, "Carapace of Forgotten Kings": 935,
    "Cloak of the Untamed Predator": 385, "Conqueror's Worldbreaker Grips": 520,
    "Conqueror's Worldbreaker Shoulderguards": 535, "Cudgel of the Damned": 2380, "Deathbringer's Will": 275,
    "Drape of the Untamed Predator": 385, "Greaves of Swift Vengeance": 490,
    "Havoc's Call, Blade of Lordaeron Kings": 2560, "Keleseth's Seducer": (0, 2100), "Loop of the Agile": 400,
    "Metallic Loop of the Sufferer": 350, "Meteorite Whetstone": 175, "Mirror of Truth": 175,
    "Nerub'ar Stalker's Cord": 605, "Pendulum of Infinity": 375, "Remorseless": 2380,
    "Sanctified Frost Witch's Faceguard": 865, "Sanctified Frost Witch's Shoulderguards": 645,
    "Sentinel Scouting Greaves": 545, "Sharpened Twilight Scale": 280, "Signet of Twilight": 505,
    "Warsong Poacher's Greaves": 545, "Whispering Fanged Skull": 265, "Wraith Strike": 1590,
}
SHAMAN_ELE_FLOORS_WOTLK = {
    "Ashen Band of Endless Destruction": 315, "Bands of Mutual Respect": 140, "Belt of Biting Cold": 300,
    "Benefactor's Gauntlets": 200, "Bindings of Winter Gale": 245, "Bloodsunder's Bracers": 260,
    "Boots of Tremoring Earth": 325, "Bracers of Fiery Night": 270, "Charred Twilight Scale": 205,
    "Circle of the Darkmender": 185, "Conductive Seal": 175, "Conqueror's Worldbreaker Kilt": 380,
    "Conqueror's Worldbreaker Shoulderpads": 245, "Cord of Biting Cold": 300, "Cry of the Val'kyr": 210,
    "Dislodged Foreign Object": 195, "Dying Curse": 180, "Eruption-Scarred Boots": 200,
    "Fallout Impervious Tunic": 265, "Flare of the Heavens": 190, "Girdle of Recuperation": 235,
    "Horrific Flesh Epaulets": 340, "Leggings of the Awakening": 415, "Legwraps of the Awakening": 415,
    "Misery's End": 1005, "Nebula Band": 215, "Nobundo's Helm of Triumph": 360, "Pendant of the Shallow Grave": 235,
    "Phylactery of the Nameless Lich": 205, "Plague Scientist's Boots": 330, "Reign of the Dead": 160,
    "Reign of the Unliving": 160, "Ring of Rapid Ascent": 280, "Ring of the Darkmender": 185,
    "Royal Scepter of Terenas II": 1285, "Sabatons of Tremoring Earth": 325, "Sanctified Frost Witch's Gloves": 390,
    "Sanctified Frost Witch's Hauberk": 445, "Sanctified Frost Witch's Kilt": 530, "Star-beaded Clutch": 265,
    "Suffering's End": 1005, "Sundial of the Exiled": 140, "Thrall's Helm of Triumph": 360,
    "Valorous Earthshatter Shoulderpads": 230, "Voice of Reason": 155, "Wail of the Val'kyr": 210,
    "Wisdom's Hold": 215,
}
SHAMAN_RESTO_FLOORS_WOTLK = {
    "Ashen Band of Endless Wisdom": 300, "Bands of Mutual Respect": 150, "Belt of the Fallen Wyrm": 240,
    "Bindings of Winter Gale": 215, "Conqueror's Worldbreaker Handguards": 325,
    "Conqueror's Worldbreaker Headpiece": 355, "Conqueror's Worldbreaker Legguards": 300,
    "Conqueror's Worldbreaker Spaulders": 305, "Conqueror's Worldbreaker Tunic": 425,
    "Illustration of the Dragon Soul": 135, "Life-Binder's Locket": 155, "Nebula Band": 185, "Pennant Cloak": 185,
    "Ring of Phased Regeneration": 265, "Ring of Rapid Ascent": 255, "Sanctified Frost Witch's Legguards": 410,
    "Sanctified Frost Witch's Spaulders": 330, "Show of Faith": 175, "Solace of the Defeated": 185,
    "Solace of the Fallen": 185, "Torch of Holy Fire": 875, "Val'anyr, Hammer of Ancient Kings": 1375,
    "Valorous Earthshatter Spaulders": 210, "Valorous Earthshatter Tunic": 270,
}

# Death knights, Warcraft Tavern's pages for every phase from fresh 80 to the Ruby Sanctum. Tier 9 comes as
# Thassarian's (Alliance) and Koltira's (Horde).
_DEATHKNIGHT_ARMOUR = [
    "Heroes' Scourgeborne Helmet", "Valorous Scourgeborne Helmet", "Valorous Darkruned Helmet",
    "Conqueror's Darkruned Helmet", "Thassarian's Helmet of Conquest", "Koltira's Helmet of Conquest",
    "Thassarian's Helmet of Triumph", "Koltira's Helmet of Triumph", "Scourgelord Helmet",
    "Sanctified Scourgelord Helmet", "Heroes' Scourgeborne Shoulderplates", "Valorous Scourgeborne Shoulderplates",
    "Valorous Darkruned Shoulderplates", "Conqueror's Darkruned Shoulderplates",
    "Thassarian's Shoulderplates of Conquest", "Koltira's Shoulderplates of Conquest",
    "Thassarian's Shoulderplates of Triumph", "Koltira's Shoulderplates of Triumph", "Scourgelord Shoulderplates",
    "Sanctified Scourgelord Shoulderplates", "Heroes' Scourgeborne Battleplate",
    "Valorous Scourgeborne Battleplate", "Valorous Darkruned Battleplate", "Conqueror's Darkruned Battleplate",
    "Thassarian's Battleplate of Conquest", "Koltira's Battleplate of Conquest",
    "Thassarian's Battleplate of Triumph", "Koltira's Battleplate of Triumph", "Scourgelord Battleplate",
    "Sanctified Scourgelord Battleplate", "Heroes' Scourgeborne Gauntlets", "Valorous Scourgeborne Gauntlets",
    "Valorous Darkruned Gauntlets", "Conqueror's Darkruned Gauntlets", "Thassarian's Gauntlets of Conquest",
    "Koltira's Gauntlets of Conquest", "Thassarian's Gauntlets of Triumph", "Koltira's Gauntlets of Triumph",
    "Scourgelord Gauntlets", "Sanctified Scourgelord Gauntlets", "Heroes' Scourgeborne Legplates",
    "Valorous Scourgeborne Legplates", "Valorous Darkruned Legplates", "Conqueror's Darkruned Legplates",
    "Thassarian's Legplates of Conquest", "Koltira's Legplates of Conquest", "Thassarian's Legplates of Triumph",
    "Koltira's Legplates of Triumph", "Scourgelord Legplates", "Sanctified Scourgelord Legplates",
    "Spiked Titansteel Helm", "Charged Titanium Specs", "Chitin Shell Greathelm", "Obsidian Greathelm",
    "Warhelm of the Champion", "Iron Riveted War Helm", "Mimiron's Flight Goggles", "Titan's Outlook",
    "Planetary Helm", "Helm of the Unsubmissive", "Helm of the Vast Legions", "Fire-Scorched Greathelm",
    "Frostforged Helm", "Landsoul's Horned Greathelm", "Titanium Impact Choker", "Gold Amulet of Kings",
    "Pendant of Azure Dreams", "Favor of the Dragon Queen", "Strength of the Heavens", "Frigid Strength of Hodir",
    "Pendulum of Infinity", "Spiked Battleguard Choker", "Pendant of a Thousand Maws", "Might of the Leviathan",
    "Gem of Imprisoned Vassals", "Collar of Dissolution", "Pendant of the Outcast Hero",
    "Pendant of the Dragonsworn", "Fool's Trial", "Icy Blast Amulet", "Seed of Budding Carnage",
    "The Executioner's Vice", "The Executioner's Malice", "Ahn'kahar Onyx Neckguard", "Collar of Haughty Disdain",
    "Penumbra Pendant", "Lana'thel's Chain of Flagellation", "Snake Den Spaulders", "Spaulders of the Giant Lords",
    "Shoulderplates of the Celestial Watch", "Shoulderplates of the Eternal", "Shoulderpads of the Intruder",
    "Shoulderplates of Bloodshed", "Spaulders of Egotism", "Trollwoven Spaulders",
    "Pauldrons of the Lightning Revenant", "Shoulderguards of Opportunity", "Shoulderguards of the Undaunted",
    "Raging Behemoth's Shoulderplates", "Scalpel-Sharpening Shoulderguards", "Ice Striker's Cloak",
    "Cloak of the Gushing Wound", "Cloak of Bloodied Waters", "Aged Winter Cloak", "Drape of the Deadly Foe",
    "Drape of the Faceless General", "Drape of the Skyborn", "Drape of the Drakerider", "Drape of the Skyherald",
    "Drape of Fuming Anger", "Stylish Power Cape", "Cloak of Darkening", "Cloak of Mastery", "Drape of Icy Intent",
    "Hammerhead Sharkskin Cloak", "Shawl of the Shattered Giant", "Tapestry of the Frozen Throne", "Garrosh's Rage",
    "Varian's Furor", "Cloak of the Victorious Combatant", "Cloak of the Triumphant Combatant",
    "Strength of the Nerub", "Might of the Nerub", "Sylvanas' Cunning", "Vereesa's Dexterity",
    "Cloak of the Silver Covenant", "Cloak of Serrated Blades", "Cloak of the Untamed Predator",
    "Drape of the Untamed Predator", "Winding Sheet", "Saronite Gargoyle Cloak", "Shadowvault Slayer's Cloak",
    "Shawl of Nerubian Silk", "Bonegrinder Breastplate", "Breastplate of Undeath",
    "Chestplate of the Risen Soldier", "Engraved Chestplate of Eck", "Wing Commander's Breastplate",
    "Breastplate of Frozen Pain", "Chestguard of the Recluse", "Undiminished Battleplate",
    "Embrace of the Gladiator", "Chestplate of Titanic Fury", "Chestplate of Vicious Potency",
    "Steelbreaker's Embrace", "Winter's Icy Embrace", "Breastplate of the Imperial Joust",
    "Chestplate of the Frostborn Hero", "Chestplate of the Frostwolf Hero", "Blade-Scored Carapace",
    "Gendarme's Cuirass", "Bands of the Stoneforge", "Golden Limb Bands", "Bracers of Unrelenting Attack",
    "Bracers of the Tyrant", "Armbands of Bedlam", "Bitter Cold Armguards", "Solar Bindings",
    "Decimator's Armguards", "Titanium Spikeguards", "Wristbands of the Sentinel Huntress",
    "Bracers of Lost Sentiments", "Wristwraps of the Cutthroat", "Cuffs of Dark Shadows", "Cast Iron Shackles",
    "Boneshatter Armplates", "Boneshatter Vambraces", "Armguards of the Nether Lord",
    "Armplates of the Nether Lord", "Polar Bear Claw Bracers", "Taiga Bindings", "Umbrage Armbands",
    "Bracers of the Heir", "Gauntlets of Dragon Wrath", "Gauntlets of Capture", "Zeliek's Gauntlets",
    "Gloves of Fast Reactions", "Crude Discolored Battlegrips", "Frosted Adroit Handguards",
    "Gauntlets of Ruthless Reprisal", "Gloves of the Endless Dark", "Gauntlets of the Wretched",
    "Gloves of the Stonereaper", "Gloves of Bitter Reprisal", "Gauntlets of Bitter Reprisal",
    "Fleshrending Gauntlets", "Aldriana's Gloves of Secrecy", "Gatecrasher's Gauntlets", "Strategist's Belt",
    "Sharp-Barbed Leather Belt", "Flame-Bathed Steel Girdle", "The General's Steel Girdle",
    "Verdungo's Barbarian Cord", "Trollwoven Girdle", "Girdle of Razuvious", "Girdle of Chivalry",
    "Girdle of the Ascended Phantom", "Belt of the Tortured", "Stalk-Skin Belt", "Belt of Colossal Rage",
    "Starfall Girdle", "Belt of the Titans", "Girdle of Embers", "Belt of the Singing Blade",
    "Soul-Devouring Cinch", "Bloodbath Girdle", "Bloodbath Belt", "Girdle of the Impaler", "Belt of the Impaler",
    "Coldwraith Links", "Etched Dragonbone Girdle", "Flesh-Shaper's Gurney Strap", "Staggering Legplates",
    "Belabored Legplates", "Legplates of the Oculus Guardian", "Legplates of Steel Implants", "Leggings of Discord",
    "Legplates of Double Strikes", "Leggings of the Honored", "Plated Leggings of Ruination",
    "Legplates of the Violet Champion", "Legguards of Cunning Deception", "Fused Alloy Legplates",
    "Clockwork Legplates", "Legplates of Ascension", "Legguards of Ascension", "Scourge Reaver's Legplates",
    "Battle-Maiden's Legguards", "Legplates of Aetheric Strife", "The Obliterator Greaves", "Rift Striders",
    "Spiked Titansteel Treads", "Iron-Spring Jumpers", "Ravaging Sabatons", "Death-Inured Sabatons",
    "Echoing Stompers", "Sabatons of Sudden Reprisal", "Melancholy Sabatons", "Bladed Steelboots",
    "Sabatons of Lifeless Night", "Boots of the Underdweller", "Battlelord's Plate Boots",
    "Greaves of Iron Intensity", "Footpads of Silence", "Runed Ironhide Boots", "Greaves of the Saronite Citadel",
    "Greaves of the 7th Legion", "Blood-Soaked Saronite Stompers", "Apocalypse's Advance",
    "Bone Drake's Enameled Boots", "Band of Frosted Thorns", "Mobius Band", "Hemorrhaging Circle",
    "Titanium Impact Band", "Surge Needle Ring", "Circle of Death", "Sealing Ring of Grobbulus",
    "Stained-Glass Shard Ring", "Ring of Scarlet Shadows", "Ring of Invincibility", "Strong-Handed Ring",
    "Greatring of Collision", "Ruthlessness", "Inscribed Ring of the Kirin Tor", "Band of the Kirin Tor",
    "Ring of the Kirin Tor", "Seal of the Betrayed King", "Sif's Promise", "Brann's Signet Ring",
    "Bladebearer's Signet", "Brann's Sealing Ring", "Godbane Signet", "Crazed Construct Ring", "Darkstone Ring",
    "Strength of the Automaton", "Band of Lights", "Power Enhancing Loop", "Gormok's Band", "Carnivorous Band",
    "Ring of the Violent Temperament", "Band of the Violent Temperment", "Bloodshed Band", "Might of Blight",
    "Ashen Band of Endless Might", "Ring of Rotting Sinew", "Zarithrian's Offering", "Thrice Fanged Signet",
    "Skeleton Lord's Circle", "Signet of Twilight", "Band of the Bone Colossus", "Mirror of Truth",
    "Meteorite Whetstone", "Incisor Fragment", "Sphere of Red Dragon's Blood",
    "Loatheb's Shadow", "Grim Toll", "Mark of Norgannon", "Fury of the Five Flights", "Comet's Trail",
    "Dark Matter", "Wrathstone", "Mjolnir Runestone", "Pyrite Infuser", "Blood of the Old God", "Death's Choice",
    "Death's Verdict", "Deathbringer's Will", "Sharpened Twilight Scale", "Whispering Fanged Skull",
    "Herkuml War Token",
    42987,  # Darkmoon Card: Greatness, the strength one
]
_DEATHKNIGHT_TWOHAND = [
    "Titansteel Destroyer", "Mojo Masked Crusher", "Edge of Oblivion", "Betrayer of Humanity", "Armageddon",
    "The Jawbone", "Cryptfiend's Bite", "Death's Bite", "Inevitable Defeat", "Colossal Skull-Clad Cleaver",
    "Demise", "Claymore of Ancient Power", "Runeblade of Demonstrable Power", "Black Ice", "Wraith Spear",
    "Voldrethar, Dark Blade of Oblivion", "Aesir's Edge", "Hammer of Crushing Whispers", "Dark Edge of Depravity",
    "Worldcarver", "Dual-blade Butcher", "Justicebringer", "Catastrophe", "Grievance", "Lothar's Edge",
    "Mor'kosh, the Bloodreaver", "Decimation", "Fleshrender", "Shadowmourne",
    "Glorenzelg, High-Blade of the Silver Hand", "Cryptmaker", "Oathbinder, Charge of the Ranger-General",
    "Warmace of Menethil", "Tyrannical Beheader", "Stormedge", "Abaddon", "Hoperender",
    "Sharpened Obsidian Edged Blade", "Keen Obsidian Edged Blade", "Ramaladni's Blade of Culling", "Oxheart",
    "Bloodfall", "Shadow's Edge",
]
# sigils: worth their effect, in the guides' order (Frost keeps Sigil of Awareness to the end)
_SIGILS = [("Sigil of the Frozen Conscience", 15), ("Sigil of the Wild Buck", 25), ("Sigil of Haunted Dreams", 60),
           ("Sigil of Awareness", 70), ("Sigil of the Vengeful Heart", 85), ("Sigil of Virulence", 110),
           ("Sigil of the Hanged Man", 130)]
DEATHKNIGHT_WOTLK = _DEATHKNIGHT_ARMOUR + _DEATHKNIGHT_TWOHAND + _SIGILS
DEATHKNIGHT_FROST_WOTLK = _DEATHKNIGHT_ARMOUR + [
    "Titansteel Bonecrusher", "Avool's Sword of Jin", "Crypt Lord's Deft Blade", "Red Sword of Courage",
    "Reaper of Dark Souls", "Torment of the Banished", "Hatestrike", "Maexxna's Femur", "Hailstorm", "Angry Dread",
    "Silent Crusader", "Widow's Fury", "Split Greathammer", "Last Laugh", "Caress of Insanity", "Void Sabre",
    "Serilas, Blood Blade of Invar One-Arm", "Sorthalis, Hammer of the Watchers", "Vulmir, the Northern Tempest",
    "Malice", "Hellscream Slicer", "Stormpike Cleaver", "Cudgel of the Damned", "Remorseless", "Bloodvenom Blade",
    "Gutbuster", "Scourgeborne Waraxe", "Havoc's Call, Blade of Lordaeron Kings", "Frost Giant's Cleaver",
] + [(n, 140 if n == "Sigil of Awareness" else v) for n, v in _SIGILS]
DEATHKNIGHT_TANK_WOTLK = _DEATHKNIGHT_TWOHAND + [
    "Heroes' Scourgeborne Faceguard", "Valorous Scourgeborne Faceguard", "Valorous Darkruned Faceguard",
    "Conqueror's Darkruned Faceguard", "Thassarian's Faceguard of Conquest", "Koltira's Faceguard of Conquest",
    "Thassarian's Faceguard of Triumph", "Koltira's Faceguard of Triumph", "Scourgelord Faceguard",
    "Sanctified Scourgelord Faceguard", "Heroes' Scourgeborne Pauldrons", "Valorous Scourgeborne Pauldrons",
    "Valorous Darkruned Pauldrons", "Conqueror's Darkruned Pauldrons", "Thassarian's Pauldrons of Conquest",
    "Koltira's Pauldrons of Conquest", "Thassarian's Pauldrons of Triumph", "Koltira's Pauldrons of Triumph",
    "Scourgelord Pauldrons", "Sanctified Scourgelord Pauldrons", "Heroes' Scourgeborne Chestguard",
    "Valorous Scourgeborne Chestguard", "Valorous Darkruned Chestguard", "Conqueror's Darkruned Chestguard",
    "Thassarian's Chestguard of Conquest", "Koltira's Chestguard of Conquest", "Thassarian's Chestguard of Triumph",
    "Koltira's Chestguard of Triumph", "Scourgelord Chestguard", "Sanctified Scourgelord Chestguard",
    "Heroes' Scourgeborne Handguards", "Valorous Scourgeborne Handguards", "Valorous Darkruned Handguards",
    "Conqueror's Darkruned Handguards", "Thassarian's Handguards of Conquest", "Koltira's Handguards of Conquest",
    "Thassarian's Handguards of Triumph", "Koltira's Handguards of Triumph", "Scourgelord Handguards",
    "Sanctified Scourgelord Handguards", "Heroes' Scourgeborne Legguards", "Valorous Scourgeborne Legguards",
    "Valorous Darkruned Legguards", "Conqueror's Darkruned Legguards", "Thassarian's Legguards of Conquest",
    "Koltira's Legguards of Conquest", "Thassarian's Legguards of Triumph", "Koltira's Legguards of Triumph",
    "Scourgelord Legguards", "Sanctified Scourgelord Legguards", "Tempered Titansteel Helm", "Ground Tremor Helm",
    "Helm of the Faceless", "Ironbark Faceguard", "Helm of the Crestfallen Challenger", "Thane's Tainted Greathelm",
    "Armored Titanium Goggles", "Frostforged Greathelm", "Faceplate of the Honorbound",
    "Headplate of the Honorbound", "Frostforged Ringhelm", "Second Helm of the Executioner",
    "Broken Ram Skull Helm", "Titanium Earthguard Chain", "Pendant of the Nathrezim", "Boundless Ambition",
    "Bronze Pendant of the Vanir", "Shard of the Crystal Forest", "Titanstone Pendant",
    "Fervor of the Protectorate", "Mark of the Unyielding", "Chained Military Gorget", "Amulet of Autopsy",
    "Endurance of the Infernal", "Fortitude of the Infernal", "Eskhandar's Links", "The Arbiter's Muse",
    "Legionnaire's Gorget", "Bile-Encrusted Medallion", "Marrowgar's Scratching Choker", "Noose of Malachite",
    "Iron Dwarf Smith Pauldrons", "Shoulderplates of the Deconstructor", "Regal Aurous Shoulderplates",
    "Abomination Shoulderblades", "Shoulderplates of Enduring Order", "Shoulderguards of Enduring Order",
    "Boneguard Commander's Pauldrons", "Spaulders of the Blood Princes", "Durable Nerubhide Cape",
    "Cloak of the Enemy", "Cloak of the Shadowed Sun", "Titanskin Cloak", "Cloak of the Makers",
    "Saronite Animus Cloak", "Gale-Proof Cloak", "Cloak of Armed Strife", "Magni's Resolution",
    "Cairne's Endurance", "Cloak of the Unmoving Guardian", "Cloak of the Unflinching Guardian",
    "Pride of the Eredar", "Pride of the Demon Lord", "Royal Crimson Cloak", "Sentinel's Winter Cloak",
    "Ziggurat Imprinted Chestguard", "Breastplate of the Timeless", "Massive Skeletal Ribcage",
    "Breastplate of the Solemn Council", "Chestplate of the Towering Monstrosity",
    "Hauberk of the Towering Monstrosity", "Breastplate of the White Knight", "Chestguard of the Warden",
    "Stoneskin Chestplate", "Cataclysmic Chestguard", "Ghoul Commander's Cuirass", "Bracers of the Herald",
    "Bindings of Dark Will", "Bracers of the Unholy Knight", "Mimiron's Inferno Couplings", "Flamewatch Armguards",
    "Bracers of the Shieldmaiden", "Armguards of the Shieldmaiden", "Dreadscale Armguards", "Dreadscale Bracers",
    "Saronite Swordbreakers", "Gargoyle Spit Bracers", "Bracers of Dark Reckoning", "Horn-Tipped Gauntlets",
    "Handguards of Revitalization", "Gauntlets of the Royal Watch", "Mercy's Hold", "Gauntlets of the Master",
    "Taldaram's Plated Fists", "Gauntlets of the Kraken", "Veincrusher Gauntlets", "Ancient Aligned Girdle",
    "The General's Steel Girdle", "Ablative Chitin Girdle", "Shieldwarder Girdle", "Indestructible Plate Girdle",
    "Stormtempered Girdle", "Girdle of the Pallid Knight", "Girdle of Bloodied Scars", "Belt of Bloodied Scars",
    "Girdle of the Nether Champion", "Belt of the Nether Champion", "Belt of Broken Bones", "Verdigris Chain Belt",
    "Ironrope Belt of Ymirjar", "Staggering Legplates", "Legplates of Sovereignty", "Legplates of the Endless Void",
    "Gilded Steel Legplates", "Saronite Plated Legguards", "Archaedas' Lost Legplates",
    "Legplates of Frozen Granite", "Legguards of Abandoned Fealty", "Legguards of Feverish Dedication",
    "Legplates of Feverish Dedication", "Deathforged Legplates", "Legguards of Lost Hope", "Pillars of Might",
    "Tempered Titansteel Treads", "Greaves of Ancient Evil", "Sabatons of Endurance", "Kyzoc's Ground Stompers",
    "Greaves of the Iron Army", "Spiked Deathdealers", "Charred Saronite Greaves", "Plague-Impervious Boots",
    "Sabatons of Draconic Vigor", "Black Spire Sabatons", "Boots of Heartfelt Repentance", "Dawnbreaker Greaves",
    "Dawnbreaker Sabatons", "Sabatons of the Lingering Vortex", "Greaves of the Lingering Vortex",
    "Treads of Impending Resurrection", "Scion's Treads", "Grinning Skull Greatboots", "Boots of Kingly Upheaval",
    "Scourge Fanged Stompers", "Titanium Earthguard Ring", "Keystone Great-Ring", "Band of Torture",
    "Nerubian Shield Ring", "Sand-Worn Band", "Signet of the Impregnable Fortress", "Deflection Band",
    "Signet of the Accord", "Woeful Band", "Gatekeeper", "Fate's Clutch", "Seal of Ulduar",
    "Platinum Band of the Aesir", "The Leviathan's Coil", "Signet of Winter", "Harbinger's Bone Band",
    "Mark of the Relentless", "Signet of the Traitor King", "Band of the Traitor King", "Loop of the Twin Val'kyr",
    "Band of the Twin Val'kyr", "Clutch of Fortification", "Signified Ring of Binding", "Runed Ring of Binding",
    "Devium's Eternally Cold Ring", "Juggernaut Band", "Ashen Band of Endless Courage", "Abomination's Bloody Ring",
    "Essence of Gossamer", "Valor Medal of the First War", "Offering of Sacrifice", "Figurine - Monarch Crab",
    "Defender's Code", "Repelling Charge", "Rune of Repulsion", "Seal of the Pantheon", "Heart of Iron",
    "Royal Seal of King Llane", "The General's Heart", "Furnace Stone", "Ick's Rotting Thumb", "The Black Heart",
    "Satrina's Impeding Scarab", "Juggernaut's Vitality", "Fervor of the Frostborn", "Eitrigg's Oath",
    "Sindragosa's Flawless Fang", "Petrified Twilight Scale", "Unidentifiable Organ", "Corroded Skeleton Key",
    "Corpse Tongue Coin", "Slayer of the Lifeless",
    ("Sigil of the Frozen Conscience", 15), ("Sigil of the Wild Buck", 25), ("Sigil of Awareness", 50),
    ("Sigil of the Unfaltering Knight", 70), ("Sigil of Virulence", 80), ("Sigil of Deflection", 90),
    ("Sigil of the Bone Gryphon", 115), ("Sigil of Insolence", 130),
]










# The guide's picks for each death knight spec, by stage, against the values the harness gives their rivals at level 80
# (each side's name of a Trial of the Crusader piece alike).
DEATHKNIGHT_BLOOD_FLOORS_WOTLK = {
    42987: 250, "Aldriana's Gloves of Secrecy": 670, "Ashen Band of Endless Might": 520,
    "Band of the Bone Colossus": 460, "Brann's Signet Ring": 360, "Conqueror's Darkruned Battleplate": 655,
    "Conqueror's Darkruned Shoulderplates": 530, "Deathbringer's Will": 265, "Drape of the Faceless General": 360,
    "Dual-blade Butcher": 3245, "Favor of the Dragon Queen": 315, "Grim Toll": 175, "Justicebringer": 3245,
    "Legplates of Double Strikes": 600, "Mjolnir Runestone": 260, "Ruthlessness": 270,
    "Sabatons of Lifeless Night": 655, "Sanctified Scourgelord Battleplate": 945,
    "Sanctified Scourgelord Helmet": 870, "Sanctified Scourgelord Shoulderplates": 695,
    "Sharpened Twilight Scale": 265, "Sylvanas' Cunning": 525, "Titanium Spikeguards": 475,
    "Valorous Scourgeborne Battleplate": 635, "Valorous Scourgeborne Gauntlets": 455, "Vereesa's Dexterity": 525,
    "Winding Sheet": 480,
}
DEATHKNIGHT_TANK_FLOORS_WOTLK = {
    "Decimation": 1000, "Defender's Code": 170, "Devium's Eternally Cold Ring": 435,
    "Endurance of the Infernal": 295, "Essence of Gossamer": 170, "Fate's Clutch": 310, "Fleshrender": 1000,
    "Fortitude of the Infernal": 295, "Gargoyle Spit Bracers": 420, "Heart of Iron": 175, "Juggernaut Band": 435,
    "Juggernaut's Vitality": 210, "Koltira's Legguards of Triumph": 660, "Petrified Twilight Scale": 220,
    "Royal Seal of King Llane": 175, "Sanctified Scourgelord Handguards": 570,
    "Sanctified Scourgelord Pauldrons": 585, "Sand-Worn Band": 235, "Satrina's Impeding Scarab": 210,
    "Seal of Ulduar": 260, "Shieldwarder Girdle": 405, "Signet of the Impregnable Fortress": 235,
    "Thassarian's Legguards of Triumph": 660, "The Black Heart": 185,
}
DEATHKNIGHT_FROST_FLOORS_WOTLK = {
    42987: 250, "Angry Dread": (1565, 955), "Armbands of Bedlam": 450, "Ashen Band of Endless Might": 545,
    "Belt of Colossal Rage": 610, "Bladebearer's Signet": 355, "Blood-Soaked Saronite Stompers": 740,
    "Conqueror's Darkruned Battleplate": 630, "Conqueror's Darkruned Gauntlets": 465,
    "Conqueror's Darkruned Shoulderplates": 515, "Deathbringer's Will": 265, "Drape of the Faceless General": 360,
    "Gauntlets of Bitter Reprisal": 530, "Girdle of Razuvious": 395, "Gloves of Bitter Reprisal": 530,
    "Grim Toll": 175, "Koltira's Battleplate of Triumph": 760, "Lana'thel's Chain of Flagellation": 480,
    "Legplates of Aetheric Strife": 840, "Might of Blight": 485, "Mjolnir Runestone": 260, "Penumbra Pendant": 500,
    "Sabatons of Lifeless Night": 610, "Sanctified Scourgelord Battleplate": 885,
    "Sanctified Scourgelord Helmet": 820, "Sanctified Scourgelord Shoulderplates": 650,
    "Seal of the Betrayed King": 400, "Sharpened Twilight Scale": 265, "Thassarian's Battleplate of Triumph": 760,
    "Valorous Scourgeborne Battleplate": 610, "Valorous Scourgeborne Gauntlets": 440,
    "Valorous Scourgeborne Legplates": 595,
}
DEATHKNIGHT_UNHOLY_FLOORS_WOTLK = {
    "Aged Winter Cloak": 290, "Armbands of Bedlam": 465, "Ashen Band of Endless Might": 545,
    "Conqueror's Darkruned Battleplate": 615, "Conqueror's Darkruned Gauntlets": 465,
    "Conqueror's Darkruned Legplates": 660, "Conqueror's Darkruned Shoulderplates": 510, "Deathbringer's Will": 265,
    "Drape of the Faceless General": 365, "Favor of the Dragon Queen": 300, "Girdle of Razuvious": 415,
    "Greatring of Collision": 285, "Iron-Spring Jumpers": 400, "Koltira's Battleplate of Triumph": 800,
    "Might of Blight": 485, "Mirror of Truth": 175, "Penumbra Pendant": 495, "Sabatons of Lifeless Night": 630,
    "Sanctified Scourgelord Battleplate": 915, "Sanctified Scourgelord Helmet": 845,
    "Sanctified Scourgelord Shoulderplates": 670, "Scourge Reaver's Legplates": 875, "Shadowmourne": 4280,
    "Sharpened Twilight Scale": 265, "Sif's Promise": 355, "Strength of the Heavens": 380, "Strong-Handed Ring": 285,
    "Thassarian's Battleplate of Triumph": 800, "Valorous Scourgeborne Battleplate": 580,
    "Valorous Scourgeborne Gauntlets": 440, "Valorous Scourgeborne Legplates": 605, "Winding Sheet": 485,
}

CURATED = {
    "DEATHKNIGHT_BLOOD": _floors(DEATHKNIGHT_WOTLK, DEATHKNIGHT_BLOOD_FLOORS_WOTLK),
    "DEATHKNIGHT_TANK": _floors(DEATHKNIGHT_TANK_WOTLK, DEATHKNIGHT_TANK_FLOORS_WOTLK),
    "DEATHKNIGHT_FROST": _floors(DEATHKNIGHT_FROST_WOTLK, DEATHKNIGHT_FROST_FLOORS_WOTLK),
    "DEATHKNIGHT_UNHOLY": _floors(DEATHKNIGHT_WOTLK, DEATHKNIGHT_UNHOLY_FLOORS_WOTLK),
    "SHAMAN_ELE": _floors(SHAMAN_ELE_WOTLK, SHAMAN_ELE_FLOORS_WOTLK),
    "SHAMAN_ENH": _floors(SHAMAN_ENH_WOTLK, {k: v for k, v in SHAMAN_ENH_DW_FLOORS_WOTLK.items()
                                              if k not in _SHAMAN_ONEHAND}),
    "SHAMAN_ENH_DW": _floors(SHAMAN_ENH_DW_WOTLK, SHAMAN_ENH_DW_FLOORS_WOTLK),
    "SHAMAN_RESTO": _floors(SHAMAN_RESTO_WOTLK, SHAMAN_RESTO_FLOORS_WOTLK),
    "WARRIOR_ARMS": _floors(WARRIOR_ARMS_WOTLK, WARRIOR_ARMS_FLOORS_WOTLK),
    "WARRIOR_FURY": _floors(WARRIOR_FURY_WOTLK, {k: v for k, v in WARRIOR_FURY_TG_FLOORS_WOTLK.items()
                                                  if k not in _WARRIOR_TWOHAND}),
    "WARRIOR_FURY_TG": _floors(WARRIOR_TG_WOTLK, WARRIOR_FURY_TG_FLOORS_WOTLK),
    "WARRIOR_PROT": _floors(WARRIOR_PROT_WOTLK, WARRIOR_PROT_FLOORS_WOTLK),
    "WARLOCK_SHADOW": _floors(WARLOCK_COMMON_WOTLK, WARLOCK_SHADOW_FLOORS_WOTLK), "WARLOCK_DEMO": _floors(WARLOCK_COMMON_WOTLK, WARLOCK_DEMO_FLOORS_WOTLK), "WARLOCK_FIRE": _floors(WARLOCK_COMMON_WOTLK, WARLOCK_FIRE_FLOORS_WOTLK),
    "DRUID_BALANCE": _floors(DRUID_BALANCE_WOTLK, DRUID_BALANCE_FLOORS_WOTLK), "DRUID_CAT": _floors(DRUID_CAT_WOTLK, DRUID_CAT_FLOORS_WOTLK), "DRUID_BEAR": _floors(DRUID_BEAR_WOTLK, DRUID_BEAR_FLOORS_WOTLK),
    "DRUID_RESTO": _floors(DRUID_RESTO_WOTLK, DRUID_RESTO_FLOORS_WOTLK),
    "HUNTER_BM": _floors(HUNTER_COMMON_WOTLK, HUNTER_BM_FLOORS_WOTLK),
    "HUNTER_MM": _floors(HUNTER_COMMON_WOTLK, HUNTER_MM_FLOORS_WOTLK),
    "HUNTER_SV": _floors(HUNTER_COMMON_WOTLK, HUNTER_SV_FLOORS_WOTLK),
    "PALADIN_HOLY": _floors(PALADIN_HOLY_WOTLK, PALADIN_HOLY_FLOORS_WOTLK),
    "PALADIN_PROT": _floors(PALADIN_PROT_WOTLK, PALADIN_PROT_FLOORS_WOTLK),
    "PALADIN_RET": _floors(PALADIN_RET_WOTLK, PALADIN_RET_FLOORS_WOTLK),
    "MAGE_ARCANE": _floors(MAGE_COMMON_WOTLK, MAGE_ARCANE_FLOORS_WOTLK),
    "MAGE_FIRE": _floors(MAGE_COMMON_WOTLK, MAGE_FIRE_FLOORS_WOTLK),
    "MAGE_FROST": _floors(MAGE_COMMON_WOTLK, MAGE_FROST_FLOORS_WOTLK),
    "PRIEST_DISC": _floors(PRIEST_HEAL_COMMON_WOTLK, PRIEST_DISC_FLOORS_WOTLK),
    "PRIEST_HEAL": _floors(PRIEST_HEAL_COMMON_WOTLK, PRIEST_HOLY_FLOORS_WOTLK),
    "PRIEST_SHADOW": _floors(PRIEST_SHADOW_WOTLK, PRIEST_SHADOW_FLOORS_WOTLK),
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
# Priests, Warcraft Tavern's: spell power (Runed) in red; haste and spell power (Reckless) in yellow; spirit and
# spell power (Purified) in blue for the meta gem's blues. Healers' meta: Insightful Earthsiege Diamond (mana);
# Shadow's: Chaotic Skyflare Diamond (critical strike damage).
_PRIEST_GEMS = {
    "red": ["Runed Dragon's Eye", Cheaper("Runed Cardinal Ruby", "Runed Scarlet Ruby")],
    "yellow": [Cheaper("Reckless Ametrine", "Reckless Monarch Topaz")],
    "blue": [Cheaper("Purified Dreadstone", "Purified Twilight Opal")],
}
# Mages, Warcraft Tavern's: spell power (Runed) in red; spell power and crit (Potent) in yellow, for a socket bonus;
# spirit and spell power (Purified) in blue for the meta gem's two blues; Chaotic Skyflare Diamond
_MAGE_GEMS = {
    "red": ["Runed Dragon's Eye", Cheaper("Runed Cardinal Ruby", "Runed Scarlet Ruby")],
    "yellow": [Cheaper("Potent Ametrine", "Potent Monarch Topaz")],
    "blue": [Cheaper("Purified Dreadstone", "Purified Twilight Opal")],
    "meta": ["Chaotic Skyflare Diamond"],
}
# Paladins, Warcraft Tavern's. Holy: intellect (Brilliant) everywhere, one Tear for the meta gem's blue; Insightful
# Earthsiege Diamond. Retribution: strength (Bold) in red, strength and crit (Inscribed) in yellow, one Tear;
# Relentless Earthsiege Diamond. Protection: stamina (Solid) in blue, expertise (Precise) in red, expertise and hit
# (Accurate) in yellow for a socket bonus; Austere Earthsiege Diamond.
_PALADIN_GEMS = {
    "PALADIN_HOLY": {"yellow": ["Brilliant Dragon's Eye", Cheaper("Brilliant King's Amber", "Brilliant Autumn's Glow")],
                     "blue": [Cheaper("Nightmare Tear", "Enchanted Tear")], "meta": ["Insightful Earthsiege Diamond"]},
    "PALADIN_RET": {"red": ["Bold Dragon's Eye", Cheaper("Bold Cardinal Ruby", "Bold Scarlet Ruby")],
                    "yellow": [Cheaper("Inscribed Ametrine", "Inscribed Monarch Topaz")],
                    "blue": [Cheaper("Nightmare Tear", "Enchanted Tear")], "meta": ["Relentless Earthsiege Diamond"]},
    "PALADIN_PROT": {"blue": ["Solid Dragon's Eye", Cheaper("Solid Majestic Zircon", "Solid Sky Sapphire")],
                     "red": [Cheaper("Precise Cardinal Ruby", "Precise Scarlet Ruby")],
                     "yellow": [Cheaper("Accurate Ametrine", "Accurate Monarch Topaz")],
                     "meta": ["Austere Earthsiege Diamond"]},
}
# Hunters, Warcraft Tavern's: Relentless Earthsiege Diamond; Beast Mastery's attack power in red (Bright) and hit
# with it in yellow (Pristine); Marksmanship's armor penetration in red (Fractured) and agility with hit in yellow
# (Glinting); Survival's agility in red (Delicate) and yellow (Glinting); a Tear for the meta's blue
_HUNTER_GEMS = {"blue": [Cheaper("Nightmare Tear", "Enchanted Tear")], "meta": ["Relentless Earthsiege Diamond"]}
_HUNTER_YELLOW = [Cheaper("Glinting Ametrine", "Glinting Monarch Topaz")]
# Druids, Warcraft Tavern's. Balance: as a mage's (Runed red, Potent yellow, Purified blue, Chaotic Skyflare
# Diamond). Feral (cat): agility (Delicate) in red, agility and crit (Deadly) in yellow, a Tear for the meta gem's
# blue; Relentless Earthsiege Diamond. Feral (bear): stamina (Solid) everywhere; Austere Earthsiege Diamond.
# Restoration: spell power (Runed) in red, haste and spell power (Reckless) in yellow, a Tear in blue; Revitalizing
# Skyflare Diamond
_DRUID_GEMS = {
    "DRUID_BALANCE": _MAGE_GEMS,
    "DRUID_CAT": {"red": ["Delicate Dragon's Eye", Cheaper("Delicate Cardinal Ruby", "Delicate Scarlet Ruby")],
                  "yellow": [Cheaper("Deadly Ametrine", "Deadly Monarch Topaz")],
                  "blue": [Cheaper("Nightmare Tear", "Enchanted Tear")], "meta": ["Relentless Earthsiege Diamond"]},
    "DRUID_BEAR": {"blue": ["Solid Dragon's Eye", Cheaper("Solid Majestic Zircon", "Solid Sky Sapphire")],
                   "meta": ["Austere Earthsiege Diamond"]},
    "DRUID_RESTO": dict(_PRIEST_GEMS, blue=[Cheaper("Nightmare Tear", "Enchanted Tear")],
                        meta=["Revitalizing Skyflare Diamond"]),
}
# Warlocks, Warcraft Tavern's: a mage's, with haste (Reckless) in yellow for Affliction and Demonology, crit (Potent)
# for Destruction
_WARLOCK_GEMS = {
    "WARLOCK_SHADOW": dict(_MAGE_GEMS, yellow=[Cheaper("Reckless Ametrine", "Reckless Monarch Topaz")]),
    "WARLOCK_DEMO": dict(_MAGE_GEMS, yellow=[Cheaper("Reckless Ametrine", "Reckless Monarch Topaz")]),
    "WARLOCK_FIRE": _MAGE_GEMS,
}
# Warriors, Warcraft Tavern's. Arms: strength (Bold) in red, strength and crit (Inscribed) in yellow; Fury: armor
# penetration (Fractured) in red, the same yellow; a Tear for the meta gem's blue; Relentless Earthsiege Diamond.
# Protection: the paladin tank's
_WARRIOR_GEMS = {
    "WARRIOR_ARMS": _PALADIN_GEMS["PALADIN_RET"],
    "WARRIOR_FURY": dict(_PALADIN_GEMS["PALADIN_RET"],
                         red=["Fractured Dragon's Eye", Cheaper("Fractured Cardinal Ruby", "Fractured Scarlet Ruby")]),
    "WARRIOR_PROT": _PALADIN_GEMS["PALADIN_PROT"],
}
_WARRIOR_GEMS["WARRIOR_FURY_TG"] = _WARRIOR_GEMS["WARRIOR_FURY"]
# Shamans, Warcraft Tavern's. Elemental: a mage's (Runed red, Potent yellow, Chaotic Skyflare Diamond), a Tear for the
# meta gem's blue. Enhancement: attack power (Bright) in red, haste (Quick) in yellow, a Tear; Relentless Earthsiege
# Diamond. Restoration: haste and spell power (Reckless) in red, haste (Quick) in yellow, a Tear; Insightful
# Earthsiege Diamond
_TEAR = [Cheaper("Nightmare Tear", "Enchanted Tear")]
_QUICK = ["Quick Dragon's Eye", Cheaper("Quick King's Amber", "Quick Autumn's Glow")]
_SHAMAN_GEMS = {
    "SHAMAN_ELE": dict(_MAGE_GEMS, blue=_TEAR),
    "SHAMAN_ENH": {"red": ["Bright Dragon's Eye", Cheaper("Bright Cardinal Ruby", "Bright Scarlet Ruby")],
                   "yellow": _QUICK, "blue": _TEAR, "meta": ["Relentless Earthsiege Diamond"]},
    "SHAMAN_RESTO": {"red": [Cheaper("Reckless Ametrine", "Reckless Monarch Topaz")], "yellow": _QUICK, "blue": _TEAR,
                     "meta": ["Insightful Earthsiege Diamond"]},
}
_SHAMAN_GEMS["SHAMAN_ENH_DW"] = _SHAMAN_GEMS["SHAMAN_ENH"]
# Death knights: strength (Bold) and a Tear for damage; a tank's stamina, Austere Earthsiege Diamond
_DEATHKNIGHT_GEMS = {k: _PALADIN_GEMS["PALADIN_RET"] for k in ("DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY")}
_DEATHKNIGHT_GEMS["DEATHKNIGHT_TANK"] = _PALADIN_GEMS["PALADIN_PROT"]
GEMS = {
    **_DEATHKNIGHT_GEMS,
    **_SHAMAN_GEMS,
    **_WARRIOR_GEMS,
    **_WARLOCK_GEMS,
    **_PALADIN_GEMS,
    **_DRUID_GEMS,
    "HUNTER_BM": dict(_HUNTER_GEMS, red=["Bright Dragon's Eye", Cheaper("Bright Cardinal Ruby", "Bright Scarlet Ruby")],
                      yellow=[Cheaper("Pristine Ametrine", "Pristine Monarch Topaz")]),
    "HUNTER_MM": dict(_HUNTER_GEMS, red=["Fractured Dragon's Eye", Cheaper("Fractured Cardinal Ruby", "Fractured Scarlet Ruby")],
                      yellow=_HUNTER_YELLOW),
    "HUNTER_SV": dict(_HUNTER_GEMS, red=["Delicate Dragon's Eye", Cheaper("Delicate Cardinal Ruby", "Delicate Scarlet Ruby")],
                      yellow=_HUNTER_YELLOW),
    "MAGE_ARCANE": _MAGE_GEMS, "MAGE_FIRE": _MAGE_GEMS, "MAGE_FROST": _MAGE_GEMS,
    "PRIEST_DISC": dict(_PRIEST_GEMS, meta=["Insightful Earthsiege Diamond"]),
    "PRIEST_HEAL": dict(_PRIEST_GEMS, meta=["Insightful Earthsiege Diamond"]),
    "PRIEST_SHADOW": dict(_PRIEST_GEMS, meta=["Chaotic Skyflare Diamond"]),
    "ROGUE_SWORDS": dict(_ROGUE_GEMS, red=["Fractured Dragon's Eye", Cheaper("Fractured Cardinal Ruby", "Fractured Scarlet Ruby")]),
    "ROGUE_DAGGERS": dict(_ROGUE_GEMS, red=["Bright Dragon's Eye", Cheaper("Bright Cardinal Ruby", "Bright Scarlet Ruby")]),
}
# Consumables, Warcraft Tavern's: poisons by hand, Flask of Endless Rage (Elixir of Mighty Agility the cheaper
# choice), food (Combat's armor penetration until its cap, else attack power; Fish Feast feeds the group), Potion of
# Speed, Thistle Tea, and a healing potion
_ROGUE_COMMON = [Cheaper("Flask of Endless Rage", "Elixir of Mighty Agility"), "Potion of Speed", "Runic Healing Potion",
                 "Thistle Tea"]
# Priests, Warcraft Tavern's: Flask of the Frost Wyrm (Spellpower Elixir the cheaper choice), Fish Feast (it feeds
# the group; Firecracker Salmon on your own); healers a Runic Mana Potion, Shadow a Potion of Speed and Potion of
# Wild Magic (one before the pull, one in the fight)
_PRIEST_FLASK = [Cheaper("Flask of the Frost Wyrm", ("Spellpower Elixir", "With Elixir of Mighty Mageblood, instead of a flask.")),
                 ("Elixir of Mighty Mageblood", "With Spellpower Elixir, instead of a flask.")]
_FEAST = ("Fish Feast", "Spell power, for your whole group: any cook makes it.")
# The weapon oil Warcraft Tavern's Wrath pages leave out (as Classic and The Burning Crusade have one): spell power
# does healing too in Wrath, so Brilliant Wizard Oil is every mage's and priest's best (36 spell power, 14 crit
# rating), Superior Wizard Oil (42 spell power) before it's open
_OIL = [("Brilliant Wizard Oil", "Put it on your weapon."), ("Superior Wizard Oil", "Put it on your weapon.")]
from curated_tbc import _BLACK_BOOK  # noqa: E402
# a healer's Dark Rune, as in The Burning Crusade: mana for some health, on a cooldown of its own
_RUNE = ("Dark Rune", "Drops in Scholomance (its necromancers and dark summoners). Costs some health.")
# Mages, Warcraft Tavern's: the flask (or the two elixirs), Fish Feast (Firecracker Salmon alone), Potion of Wild
# Magic before the pull and Potion of Speed in the fight; and a Mana Gem of your own (Conjure Mana Gem)
_MAGE = _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                         ("Potion of Wild Magic", "Drink it just before the pull."),
                         ("Potion of Speed", "Your one potion in the fight."),
                         ("spell:42985", "Conjure one before a fight; it's essentially an extra mana potion.")]
# Paladins, Warcraft Tavern's, keeping what The Burning Crusade's lists carry (a flask, a weapon oil or stone, a
# healing potion for Retribution and Protection, a healer's Dark Rune). Holy: Flask of the Frost Wyrm (Warcraft
# Tavern's Elixir of Mighty Thoughts and Elixir of Lightning Speed the cheaper choice: the flask is worth more),
# Brilliant Wizard Oil, Imperial Manta Steak, Runic Mana Potion. Retribution: Flask of Endless Rage (Elixir of Mighty
# Strength), Adamantite Sharpening Stone (a weightstone on a mace), Dragonfin Filet, Potion of Speed. Protection: Flask
# of Stoneblood (Elixir of Mighty Strength with Elixir of Mighty Fortitude), Superior Wizard Oil (its damage is mostly
# spells), Rhinolicious Wormsteak (expertise), Indestructible Potion. Each with Fish Feast for a group: first for Holy
# (its spell power), after the spec's own food for Retribution and Protection
_PALADIN_CONSUMABLES = {
    "PALADIN_HOLY": [Cheaper("Flask of the Frost Wyrm",
                             ("Elixir of Mighty Thoughts", "With Elixir of Lightning Speed, instead of a flask.")),
                     ("Elixir of Lightning Speed", "With Elixir of Mighty Thoughts, instead of a flask."),
                     _OIL, Cheaper(_FEAST, ("Imperial Manta Steak", "Haste, when you eat alone.")), "Runic Mana Potion",
                     _RUNE],
    "PALADIN_RET": [Cheaper("Flask of Endless Rage", "Elixir of Mighty Strength"),
                    [("Adamantite Sharpening Stone", "Put it on your weapon."),
                     ("Adamantite Weightstone", "Put it on your weapon.")],
                    Feast("Dragonfin Filet", ("Fish Feast", "Attack power, for your whole group: any cook makes it.")),
                    "Potion of Speed", "Runic Healing Potion"],
    "PALADIN_PROT": [Cheaper("Flask of Stoneblood",
                             ("Elixir of Mighty Strength", "With Elixir of Mighty Fortitude, instead of a flask.")),
                     ("Elixir of Mighty Fortitude", "With Elixir of Mighty Strength, instead of a flask."),
                     ("Superior Wizard Oil", "Put it on your weapon."),
                     Feast("Rhinolicious Wormsteak", ("Fish Feast", "Stamina, for your whole group: any cook makes it.")),
                     "Indestructible Potion", "Runic Healing Potion"],
}
# Hunters, Warcraft Tavern's, keeping what The Burning Crusade's list carries (a flask, arrows and bullets, food,
# the pet's food, a haste potion and a mana potion): Flask of Endless Rage (Elixir of Mighty Agility the cheaper
# choice), the best arrows and bullets open (Iceblade Arrow and Shatter Rounds at 80), Fish Feast after the spec's
# own food (Beast Mastery's attack power, Mega Mammoth Meal; Marksmanship's and Survival's agility, Blackened
# Dragonfin), Spiced Mammoth Treats for the pet, Potion of Wild Magic before the pull and Potion of Speed in the
# fight, Runic Mana Potion
_HUNTER_FEAST = ("Fish Feast", "Attack power, for your whole group: any cook makes it.")


def _hunter(food):
    return [Cheaper("Flask of Endless Rage", "Elixir of Mighty Agility"),
            ["Iceblade Arrow", "Saronite Razorheads", "Terrorshaft Arrow"],
            ["Shatter Rounds", "Mammoth Cutters", "Frostbite Bullets"],
            Feast(food, _HUNTER_FEAST),
            ("Spiced Mammoth Treats", "Feed it to your pet: 30 Strength and Stamina for an hour. Its recipe costs "
                                      "Dalaran Cooking Awards, from the daily cooking quests in Dalaran."),
            ("Potion of Wild Magic", "Drink it just before the pull."),
            ("Potion of Speed", "Your one potion in the fight."), "Runic Mana Potion"]


# Druids, Warcraft Tavern's, keeping what The Burning Crusade's lists carry. Balance: the flask (or the two
# elixirs), Brilliant Wizard Oil, Fish Feast (Firecracker Salmon alone), Potion of Wild Magic before the pull and
# Potion of Speed in the fight, a Runic Mana Potion. Feral (cat): Flask of Endless Rage (Elixir of Mighty Agility),
# Hearty Rhino until the armor penetration cap (Fish Feast after), Potion of Speed, a healing potion. Feral (bear):
# Flask of Stoneblood (Guru's Elixir with Gift of Arthas), Blackened Dragonfin (Fish Feast for a group),
# Indestructible Potion, a healing potion. Restoration: the flask (or the two elixirs), the oil, Fish Feast, a Runic
# Mana Potion and a Dark Rune
_DRUID_CONSUMABLES = {
    "DRUID_BALANCE": _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                                      ("Potion of Wild Magic", "Drink it just before the pull."),
                                      ("Potion of Speed", "Your one potion in the fight."), "Runic Mana Potion"],
    "DRUID_CAT": [Cheaper("Flask of Endless Rage", "Elixir of Mighty Agility"),
                  Feast(("Hearty Rhino", "Armor penetration: until you reach its cap, then Fish Feast."),
                        ("Fish Feast", "Attack power, for your whole group: any cook makes it.")),
                  "Potion of Speed", "Runic Healing Potion"],
    "DRUID_BEAR": [Cheaper("Flask of Stoneblood", ("Guru's Elixir", "With Gift of Arthas, instead of a flask.")),
                   ("Gift of Arthas", "With Guru's Elixir, instead of a flask."),
                   Feast("Blackened Dragonfin", ("Fish Feast", "Stamina, for your whole group: any cook makes it.")),
                   "Indestructible Potion", "Runic Healing Potion"],
    "DRUID_RESTO": _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Imperial Manta Steak", "Haste, when you eat alone.")),
                                    "Runic Mana Potion", _RUNE],
}
_FLAME_CAP = ("Flame Cap", "More fire damage for a minute, every 3 minutes. Its cooldown is its own: use it as well as your "
              "potion. Herbalists pick it in Zangarmarsh.")
# Warlocks: a caster's flask (or the two elixirs), Fish Feast (Firecracker Salmon alone), Potion of Wild Magic before
# the pull and Potion of Speed in the fight; and, as in The Burning Crusade, your own stone in place of the oil
# (Affliction and Demonology the Spellstone: haste and damage over time; Destruction the Firestone: crit and direct
# damage), a mana potion, and Spiced Mammoth Treats and The Black Book for the demon;
# Demonology's and Destruction's fire spells add Flame Cap
def _warlock(stone, spell, *more):
    return _PRIEST_FLASK + [(stone, "Make it with %s and put it on your weapon." % spell),
                            Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                            ("Potion of Wild Magic", "Drink it just before the pull."),
                            ("Potion of Speed", "Your one potion in the fight."), "Runic Mana Potion"] + list(more) + [
                            ("Spiced Mammoth Treats", "Feed it to your demon: 30 Strength and Stamina for an hour. Its recipe "
                                                      "costs Dalaran Cooking Awards, from the daily cooking quests in Dalaran."),
                            _BLACK_BOOK]


_WARLOCK_CONSUMABLES = {
    "WARLOCK_SHADOW": _warlock("Grand Spellstone", "Create Spellstone"),
    "WARLOCK_DEMO": _warlock("Grand Spellstone", "Create Spellstone", _FLAME_CAP),
    "WARLOCK_FIRE": _warlock("Grand Firestone", "Create Firestone", _FLAME_CAP),
}
# Warriors, Warcraft Tavern's, keeping what The Burning Crusade's lists carry. Arms and Fury: Flask of Endless Rage
# (Elixir of Mighty Strength the cheaper choice), a stone for the weapon, Hearty Rhino until the armor penetration
# cap (Dragonfin Filet's strength after, Fish Feast for a group), Indestructible Potion before the pull (Armored to
# the Teeth turns its armor into attack power), Potion of Speed in the fight, a healing potion. Protection: the
# paladin tank's with a stone in place of the wizard oil
_STONES = [("Adamantite Sharpening Stone", "Put it on your weapon."), ("Adamantite Weightstone", "Put it on your weapon.")]
_WARRIOR_DPS = [Cheaper("Flask of Endless Rage", "Elixir of Mighty Strength"), _STONES,
                Feast(("Hearty Rhino", "Armor penetration: until you reach its cap, then Dragonfin Filet (strength)."),
                      ("Fish Feast", "Attack power, for your whole group: any cook makes it.")),
                ("Indestructible Potion", "Drink it just before the pull: its armor gives you attack power (Armored to the Teeth)."),
                ("Potion of Speed", "Your one potion in the fight."), "Runic Healing Potion"]
_WARRIOR_CONSUMABLES = {
    "WARRIOR_ARMS": _WARRIOR_DPS, "WARRIOR_FURY": _WARRIOR_DPS, "WARRIOR_FURY_TG": _WARRIOR_DPS,
    "WARRIOR_PROT": [_STONES if e[0] == "Superior Wizard Oil" else e for e in _PALADIN_CONSUMABLES["PALADIN_PROT"]],
}
# Shamans, Warcraft Tavern's, keeping what The Burning Crusade's lists carry (a shaman's own weapon imbues in place of
# an oil or a stone, a mana potion, Enhancement's healing potion, Restoration's Dark Rune). Elemental: a mage's.
# Enhancement: Flask of Endless Rage (Elixir of Mighty Agility the cheaper choice), Mega Mammoth Meal (Fish Feast for a
# group), Potion of Speed. Restoration: Flask of the Frost Wyrm (or the two elixirs), Fish Feast (Imperial Manta Steak
# alone)
def _enhancement(*imbues):
    return [Cheaper("Flask of Endless Rage", "Elixir of Mighty Agility")] + list(imbues) + [
        Feast("Mega Mammoth Meal", ("Fish Feast", "Attack power, for your whole group: any cook makes it.")),
        "Potion of Speed", "Runic Mana Potion", "Runic Healing Potion"]


_SHAMAN_CONSUMABLES = {
    "SHAMAN_ELE": _PRIEST_FLASK + [("spell:58790", "Put it on your weapon."),
                                   Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                                   ("Potion of Wild Magic", "Drink it just before the pull."),
                                   ("Potion of Speed", "Your one potion in the fight."), "Runic Mana Potion", _FLAME_CAP],
    "SHAMAN_ENH": _enhancement(("spell:58804", "Put it on your weapon.")),
    "SHAMAN_ENH_DW": _enhancement(("spell:58804", "Put it on your main hand."), ("spell:58790", "Put it on your off hand.")),
    "SHAMAN_RESTO": _PRIEST_FLASK + [("spell:51994", "Put it on your weapon."),
                                     Cheaper(_FEAST, ("Imperial Manta Steak", "Haste, when you eat alone.")),
                                     "Runic Mana Potion", _RUNE],
}
# Death knights: a warrior's. Blood's Indestructible Potion before the pull is for Bladed Armor; Frost and Unholy
# don't take it.
_DEATHKNIGHT_CONSUMABLES = {
    "DEATHKNIGHT_BLOOD": [(e[0], e[1].replace("Armored to the Teeth", "Bladed Armor")) if e[0] == "Indestructible Potion" else e
                          for e in _WARRIOR_DPS],
    "DEATHKNIGHT_TANK": _WARRIOR_CONSUMABLES["WARRIOR_PROT"],
}
for _k in ("DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY"):
    _DEATHKNIGHT_CONSUMABLES[_k] = ["Potion of Speed" if e[0] == "Potion of Speed" else e for e in _WARRIOR_DPS
                                    if e[0] != "Indestructible Potion"]
CONSUMABLES = {
    **_DEATHKNIGHT_CONSUMABLES,
    **_SHAMAN_CONSUMABLES,
    **_WARRIOR_CONSUMABLES,
    **_WARLOCK_CONSUMABLES,
    **_PALADIN_CONSUMABLES,
    **_DRUID_CONSUMABLES,
    "HUNTER_BM": _hunter("Mega Mammoth Meal"),
    "HUNTER_MM": _hunter("Blackened Dragonfin"), "HUNTER_SV": _hunter("Blackened Dragonfin"),
    "MAGE_ARCANE": _MAGE, "MAGE_FIRE": _MAGE, "MAGE_FROST": _MAGE,
    # food: Discipline's haste (Imperial Manta Steak), Holy's (Spicy Blue Nettlefish), Shadow's spell power
    # (Firecracker Salmon) when you eat alone
    "PRIEST_DISC": _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Imperial Manta Steak", "Haste, when you eat alone.")),
                                    "Runic Mana Potion", _RUNE],
    "PRIEST_HEAL": _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Spicy Blue Nettlefish", "When you eat alone.")),
                                    "Runic Mana Potion", _RUNE],
    "PRIEST_SHADOW": _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                                      ("Potion of Wild Magic", "Drink it just before the pull."),
                                      ("Potion of Speed", "Your one potion in the fight.")],
    "ROGUE_SWORDS": [("Instant Poison IX", "Put it on your main hand."), ("Deadly Poison IX", "Put it on your off hand.")]
    + _ROGUE_COMMON[:1] + [Feast(("Hearty Rhino", "Armor penetration: until you reach its cap, then Fish Feast."),
                                   ("Fish Feast", "Attack power, for your whole group: any cook makes it."))] + _ROGUE_COMMON[1:],
    "ROGUE_DAGGERS": [("Instant Poison IX", "Put it on your main hand."), ("Deadly Poison IX", "Put it on your off hand.")]
    + _ROGUE_COMMON[:1] + [Cheaper(("Fish Feast", "Attack power, for your whole group: any cook makes it."),
                                   "Poached Northern Sculpin")] + _ROGUE_COMMON[1:],
}
# Engineers' own, by role: an injector kit (its potion, stronger for an engineer) and, for damage, the sapper
# charge. (name, what it's for, the roles it's for)
_DPS = ("Melee damage", "Spell damage", "Ranged damage")
PROFESSION_CONSUMABLES = {
    "Engineering": [
        ("Mana Injector Kit", "Opens into Runic Mana Injectors: mana, as a Runic Mana Potion but more for an engineer "
         "(it shares the potion cooldown).", ("Healer", "Spell damage")),
        ("Healing Injector Kit", "Opens into Runic Healing Injectors: health, as a Runic Healing Potion but more for an "
         "engineer (it shares the potion cooldown).", ("Melee damage", "Ranged damage", "Tank")),
        ("Global Thermal Sapper Charge", "A big burst of fire damage around you; it hurts you too.", _DPS),
        ("Saronite Bomb", "A quick blast of fire damage between your attacks or spells. It shares its 1 minute cooldown "
         "with the sapper charge. Craft a Box of Bombs (Engineering 410) and open it.", _DPS),
    ],
}
CRAFTED = {}
CURATED_NOTES = {
    "Cast Iron Shackles": "The portal guardians in Heroic Violet Hold drop it. It's also in the Rusted Prisoner's Footlocker, "
                          "underwater by the Violet Hold in Dalaran: its Rusty Prison Key is a rare catch when you fish there.",
}
BOSS_NOTES = {
    "Eck the Ferocious": ("Heroic extra boss", "Only in Heroic Gundrak, and optional: past Moorabi, he comes out once the "
                                               "Ruins Dwellers in the water are dead."),
}
# Procs and uses the stats can't see, valued in each list's units (spell power, attack power) by how much of a
# fight they're up: Black Magic (250 haste for 10 seconds on a spell hit, up most of a fight: Warcraft Tavern's
# pick for Shadow); a tailor's Lightweave Embroidery (295 spell power for 15 seconds, about a quarter of a fight)
# and Swordguard Embroidery (400 attack power, likewise); an engineer's Hyperspeed Accelerators (340 haste for 12
# seconds a minute)
ENCHANT_PROCS = {
    "Black Magic": {"PRIEST_SHADOW": 150},
    "Lightweave Embroidery": {"PRIEST_SHADOW": 68, "PRIEST_DISC": 68, "PRIEST_HEAL": 68},
    "Swordguard Embroidery": {"ROGUE_SWORDS": 105, "ROGUE_DAGGERS": 105},
    "Hyperspeed Accelerators": {"PRIEST_SHADOW": 58, "PRIEST_DISC": 41, "PRIEST_HEAL": 51, "ROGUE_SWORDS": 92,
                                "ROGUE_DAGGERS": 92, "MAGE_ARCANE": 68, "MAGE_FIRE": 58, "MAGE_FROST": 51},
}
# Paladins: Retribution's Berserking (400 attack power for 15 seconds, about a third of a fight) and Protection's
# Mongoose (120 agility and some haste, in its stamina units), a tailor's embroideries and an engineer's gloves
ENCHANT_PROCS.setdefault("Berserking", {})["PALADIN_RET"] = 120
ENCHANT_PROCS.setdefault("Mongoose", {})["PALADIN_PROT"] = 25
ENCHANT_PROCS["Lightweave Embroidery"]["PALADIN_HOLY"] = 68
ENCHANT_PROCS["Swordguard Embroidery"]["PALADIN_RET"] = 105
ENCHANT_PROCS["Hyperspeed Accelerators"].update(PALADIN_HOLY=51, PALADIN_RET=92)
# Hunters: a tailor's Swordguard Embroidery and an engineer's gloves, as a rogue's
for _h in ("HUNTER_BM", "HUNTER_MM", "HUNTER_SV"):
    ENCHANT_PROCS["Swordguard Embroidery"][_h] = 105
    ENCHANT_PROCS["Hyperspeed Accelerators"][_h] = 92
for _m in ("MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST"):
    ENCHANT_PROCS["Lightweave Embroidery"][_m] = 68
    ENCHANT_PROCS["Black Magic"][_m] = {"MAGE_ARCANE": 175, "MAGE_FIRE": 150, "MAGE_FROST": 130}[_m]
# Druids: Balance's Black Magic, as a shadow priest's; a tailor's embroideries; an engineer's gloves; Feral (cat)'s
# Berserking and Mongoose (in its agility and attack power units), Feral (bear)'s Mongoose (agility, dodge)
ENCHANT_PROCS["Black Magic"]["DRUID_BALANCE"] = 150
ENCHANT_PROCS["Lightweave Embroidery"].update(DRUID_BALANCE=68, DRUID_RESTO=68)
ENCHANT_PROCS["Swordguard Embroidery"]["DRUID_CAT"] = 105
ENCHANT_PROCS["Hyperspeed Accelerators"].update(DRUID_BALANCE=58, DRUID_RESTO=51, DRUID_CAT=92)
ENCHANT_PROCS["Berserking"]["DRUID_CAT"] = 120
ENCHANT_PROCS["Mongoose"].update(DRUID_CAT=95, DRUID_BEAR=50)
# Warlocks: Black Magic, as a mage's by what haste is worth to the spec; a tailor's and an engineer's
ENCHANT_PROCS["Black Magic"].update(WARLOCK_SHADOW=165, WARLOCK_DEMO=150, WARLOCK_FIRE=150)
for _w in ("WARLOCK_SHADOW", "WARLOCK_DEMO", "WARLOCK_FIRE"):
    ENCHANT_PROCS["Lightweave Embroidery"][_w] = 68
ENCHANT_PROCS["Hyperspeed Accelerators"].update(WARLOCK_SHADOW=64, WARLOCK_DEMO=60, WARLOCK_FIRE=58)
# Warriors: as Retribution's and the paladin tank's
for _w in ("WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_FURY_TG"):
    ENCHANT_PROCS["Berserking"][_w] = 120
    ENCHANT_PROCS["Swordguard Embroidery"][_w] = 105
    ENCHANT_PROCS["Hyperspeed Accelerators"][_w] = 92
ENCHANT_PROCS["Mongoose"]["WARRIOR_PROT"] = 50
# Shamans: Elemental's Black Magic and Enhancement's Berserking; a tailor's embroideries and an engineer's gloves
ENCHANT_PROCS["Black Magic"]["SHAMAN_ELE"] = 160
ENCHANT_PROCS["Lightweave Embroidery"].update(SHAMAN_ELE=68, SHAMAN_RESTO=68)
ENCHANT_PROCS["Hyperspeed Accelerators"].update(SHAMAN_ELE=64, SHAMAN_RESTO=64)
for _s in ("SHAMAN_ENH", "SHAMAN_ENH_DW"):
    ENCHANT_PROCS["Berserking"][_s] = 120
    ENCHANT_PROCS["Swordguard Embroidery"][_s] = 105
    ENCHANT_PROCS["Hyperspeed Accelerators"][_s] = 92
# Death knights: a tailor's and an engineer's (a weapon takes a rune: curated.RUNE_PROCS)
for _d in ("DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY"):
    ENCHANT_PROCS["Swordguard Embroidery"][_d] = 105
    ENCHANT_PROCS["Hyperspeed Accelerators"][_d] = 92
# Brewfest's trinkets with the very stats and effect of one there all year (item: its twin, the least it's worth where
# the list sets the twin no value: what the others give it, for the effect, which no healer sets off): on the lists that
# hand-pick the twin
HOLIDAY_TWINS = {
    49074: (40684, 175),  # Coren's Chromium Coaster: Mirror of Truth
    49076: (40682, 140),  # Mithril Pocketwatch: Sundial of the Exiled
    49078: (40685, None),  # Ancient Pickled Egg: The Egg of Mortal Essence
    49080: (40683, None),  # Brawler's Souvenir: Valor Medal of the First War
}
# Bosses a script brings in that simply turn up as the encounter goes (no note needed): the Trials' bosses, Halls
# of Reflection's, Onyxia, Yogg-Saron, Sindragosa, Tyrannus and the Violet Hold's Cyanigosa
EVENT_BOSSES = {
    "Icehowl", "Lord Jaraxxus", "Eydis Darkbane", "Fjola Lightbane", "Anub'arak", "The Black Knight",
    "Falric", "Marwyn", "Onyxia", "Yogg-Saron", "Sindragosa", "Scourgelord Tyrannus", "Cyanigosa",
    "Chrono-Lord Epoch", "Drakkari Elemental", "Meathook", "Salramm the Fleshcrafter", "Svala Sorrowgrave",
}
