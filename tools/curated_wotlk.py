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
CURATED = {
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
GEMS = {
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
# a healer's Dark Rune, as in The Burning Crusade: mana for some health, on a cooldown of its own
_RUNE = ("Dark Rune", "Drops in Scholomance (its necromancers and dark summoners). Costs some health.")
# Mages, Warcraft Tavern's: the flask (or the two elixirs), Fish Feast (Firecracker Salmon alone), Potion of Wild
# Magic before the pull and Potion of Speed in the fight; and a Mana Gem of your own (Conjure Mana Gem)
_MAGE = _PRIEST_FLASK + [_OIL, Cheaper(_FEAST, ("Firecracker Salmon", "Spell power, when you eat alone.")),
                         ("Potion of Wild Magic", "Drink it just before the pull."),
                         ("Potion of Speed", "Your one potion in the fight."),
                         ("spell:42985", "Conjure one before a fight; it's essentially an extra mana potion.")]
CONSUMABLES = {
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
    + _ROGUE_COMMON[:1] + [Cheaper(("Hearty Rhino", "Armor penetration: until you reach its cap, then Fish Feast."),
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
    ],
}
CRAFTED = {}
CURATED_NOTES = {}
BOSS_NOTES = {}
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
for _m in ("MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST"):
    ENCHANT_PROCS["Lightweave Embroidery"][_m] = 68
    ENCHANT_PROCS["Black Magic"][_m] = {"MAGE_ARCANE": 175, "MAGE_FIRE": 150, "MAGE_FROST": 130}[_m]
# Bosses a script brings in that simply turn up as the encounter goes (no note needed): the Trials' bosses, Halls
# of Reflection's, Onyxia, Yogg-Saron, Sindragosa, Tyrannus and the Violet Hold's Cyanigosa
EVENT_BOSSES = {
    "Icehowl", "Lord Jaraxxus", "Eydis Darkbane", "Fjola Lightbane", "Anub'arak", "The Black Knight",
    "Falric", "Marwyn", "Onyxia", "Yogg-Saron", "Sindragosa", "Scourgelord Tyrannus", "Cyanigosa",
}
