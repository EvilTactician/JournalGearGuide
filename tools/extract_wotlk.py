"""Builds Wrath of the Lich King's gear data for JournalGearGuide from the realm's world DB (db.pkl from sqlload.py):
build/sources_wotlk.pkl, for gen.py wotlk. The same shapes as extract_tbc.py's, with Wrath's raid sizes and modes
(10 and 25 players, normal and heroic), emblem vendors, Ulduar's hard modes and the Wrath arena seasons on top."""
import os
HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.environ.get("GEARBIS_BUILD", os.path.join(HERE, "build"))
import pickle, sys, re, collections
sys.path.insert(0, HERE)
from sqlload import Table  # noqa: F401 (pickle needs it)
from dbc import load as dbc_load

db = pickle.load(open(os.path.join(BUILD, "db.pkl"), "rb"))
R = lambda t: db[t].rows

items = {r["entry"]: r for r in R("item_template")}
ctpl = {r["entry"]: r for r in R("creature_template")}
gtpl = {r["entry"]: r for r in R("gameobject_template")}
quests = {r["ID"]: r for r in R("quest_template")}
qaddon = {r["ID"]: r for r in R("quest_template_addon")}

# ---------------------------------------------------------------- instances (Wrath of the Lich King)
# mod-individual-progression opens Northrend and its instances at stage 13, Ulduar at 14, the Trials at 15, Icecrown
# (the raid and the Frozen Halls) at 16 and the Ruby Sanctum at 17. Onyxia's level 80 lair isn't stage-gated: any
# level 80 gets in (its vanilla version is the 10-player heroic, which isn't Wrath's).
#
# Keys: a dungeon's normal is its map id and its heroic HEROIC + map (as TBC's). A raid's modes have keys of their
# own past both, since Classic's Naxxramas and Onyxia share their maps: RAID_10 + map, RAID_25 + map, and for the
# raids with heroic modes RAID_10H + map and RAID_25H + map.
HEROIC = 10000
RAID_10, RAID_25, RAID_10H, RAID_25H = 20000, 30000, 40000, 50000
NORTHREND = 571
#            map: (name, players, stage, level)
DUNGEON_MAPS = {
    574: ("Utgarde Keep", 13, 70), 576: ("The Nexus", 13, 71), 601: ("Azjol-Nerub", 13, 72),
    619: ("Ahn'kahet: The Old Kingdom", 13, 73), 600: ("Drak'Tharon Keep", 13, 74), 608: ("The Violet Hold", 13, 75),
    604: ("Gundrak", 13, 76), 599: ("Halls of Stone", 13, 77), 602: ("Halls of Lightning", 13, 79),
    578: ("The Oculus", 13, 79), 595: ("The Culling of Stratholme", 13, 80), 575: ("Utgarde Pinnacle", 13, 80),
    650: ("Trial of the Champion", 15, 80), 632: ("The Forge of Souls", 16, 80), 658: ("Pit of Saron", 16, 80),
    668: ("Halls of Reflection", 16, 80),
}
#            map: (name, stage, heroic modes)
RAID_MAPS = {
    533: ("Naxxramas", 13, False), 615: ("The Obsidian Sanctum", 13, False), 616: ("The Eye of Eternity", 13, False),
    624: ("Vault of Archavon", 13, False), 603: ("Ulduar", 14, False), 649: ("Trial of the Crusader", 15, True),
    249: ("Onyxia's Lair", 13, False), 631: ("Icecrown Citadel", 16, True), 724: ("The Ruby Sanctum", 17, True),
}
# A raid mode: its key offset, the label, players, its creature template (0: the creature's own, n:
# difficulty_entry_n) and its spawn-mask bit.
RAID_MODES = [(RAID_10, "10", 10, 0, 1), (RAID_25, "25", 25, 1, 2), (RAID_10H, "10 Heroic", 10, 2, 4),
              (RAID_25H, "25 Heroic", 25, 3, 8)]

INSTANCES = {}   # key: (name, raid, players, stage, level, map)
for m, (name, stage, level) in DUNGEON_MAPS.items():
    INSTANCES[m] = (name, False, 5, stage, level, m)
    INSTANCES[HEROIC + m] = (name + " (Heroic)", False, 5, stage, 80, m)
for m, (name, stage, heroic) in RAID_MAPS.items():
    for off, label, players, _, _ in RAID_MODES[:4 if heroic else 2]:
        INSTANCES[off + m] = ("%s (%s)" % (name, label), True, players, stage, 80, m)
DUNGEONS = [m for m in DUNGEON_MAPS]
RAIDS = {k for k, v in INSTANCES.items() if v[1]}
# a boss of Vault of Archavon opens with the stage of the raid it comes with
BOSS_STAGE = {31125: 13, 33993: 14, 35013: 15, 38433: 16}


def map_of(key):
    return INSTANCES[key][5]


def modes_of(m):
    """[(key, template index, spawn-mask bit)] for an instance map's modes."""
    if m in DUNGEON_MAPS:
        return [(m, 0, 1), (HEROIC + m, 1, 2)]
    return [(off + m, tpl, bit) for off, _, _, tpl, bit in RAID_MODES[:4 if RAID_MAPS[m][2] else 2]]


# Creatures that only spawn during a world event: their loot isn't there to get the rest of the time.
# (Not Venture Bay's, 65 and 66: they say which side holds it, so one side's Venture Coin vendor always stands there.)
event_guids = {r["guid"] for r in R("game_event_creature") if (r.get("eventEntry") or 0) > 0
               and r["eventEntry"] not in (65, 66)}
_spawns = collections.defaultdict(list)
for r in R("creature"):
    _spawns[r["id1"]].append(r["guid"] in event_guids)
EVENT_ONLY = {e for e, ev in _spawns.items() if ev and all(ev)}

# Bosses a script brings in rather than the realm spawning them (entry: map), in every mode of their instance.
SUMMONED = {
    # Trial of the Crusader: the Northrend Beasts, Lord Jaraxxus, the Twin Val'kyr, Anub'arak
    34796: 649, 35144: 649, 34799: 649, 34797: 649, 34780: 649, 34497: 649, 34496: 649, 34564: 649,
    # Trial of the Champion: the Black Knight, Eadric, Argent Confessor Paletress
    35451: 650, 35119: 650, 34928: 650,
    # The Culling of Stratholme's Infinite Corruptor, Halls of Reflection's Falric and Marwyn, the Violet Hold's
    # Cyanigosa (the last wave's)
    32273: 595, 38112: 668, 38113: 668, 31134: 608,
    # The Culling of Stratholme's wave bosses (Meathook, Salramm the Fleshcrafter) and Chrono-Lord Epoch; Gundrak's
    # Drakkari Elemental (it leaves the Drakkari Colossus)
    26529: 595, 26530: 595, 26532: 595, 29573: 604,
    # Onyxia (her lair's script brings her in), Yogg-Saron (Sara's phase), Sindragosa (once her drakes are down)
    10184: 249, 33288: 603, 36853: 631,
    # Scourgelord Tyrannus (Pit of Saron: he lands for the last fight)
    36658: 658,
    # Svala Sorrowgrave (Utgarde Pinnacle: what Svala turns into)
    26668: 575,
}
# ... and those only on Heroic: Gundrak's Eck the Ferocious
SUMMONED_HEROIC = {29932: 604}
# The Violet Hold's portal guardians, which its script brings in: Heroic trash, for the hand-picked items below
PORTAL_GUARDIANS = {e: 608 for e in (30660, 30666, 30667, 30668, 30695, 30892, 30893, 32191)}
# Chests a script spawns when an encounter ends: entry -> (instance key, a hard mode's or big ask's), from the
# core's instance scripts (in Ulduar's, "HERO" is the 25-player chest). Freya's chests with one or two Elders still
# standing count as her normal loot; all three is her hard mode. Algalon and the Tribute Chests (Trial of the Grand
# Crusader's attempts) are big asks.
_N, _H = 0, HEROIC
SCRIPT_CHESTS = {
    181366: (RAID_10 + 533, False), 193426: (RAID_25 + 533, False),                      # the Four Horsemen
    193905: (RAID_10 + 616, False), 193967: (RAID_25 + 616, False),                      # Malygos
    195046: (RAID_10 + 603, False), 195047: (RAID_25 + 603, False),                      # Kologarn
    194312: (RAID_10 + 603, False), 194314: (RAID_25 + 603, False),                      # Thorim
    194313: (RAID_10 + 603, True), 194315: (RAID_25 + 603, True),                        # (his hard mode: + 1)
    194307: (RAID_10 + 603, False), 194308: (RAID_25 + 603, False),                      # Hodir
    194200: (RAID_10 + 603, True), 194201: (RAID_25 + 603, True),
    194789: (RAID_10 + 603, False), 194956: (RAID_25 + 603, False),                      # Mimiron
    194957: (RAID_10 + 603, True), 194958: (RAID_25 + 603, True),
    194330: (RAID_10 + 603, False), 194331: (RAID_25 + 603, False),                      # Freya
    194328: (RAID_10 + 603, False), 194329: (RAID_25 + 603, False),
    194326: (RAID_10 + 603, False), 194327: (RAID_25 + 603, False),
    194324: (RAID_10 + 603, True), 194325: (RAID_25 + 603, True),
    194821: (RAID_10 + 603, True), 194822: (RAID_25 + 603, True),                        # Algalon
    195631: (RAID_10 + 649, False), 195632: (RAID_25 + 649, False),                      # the Faction Champions
    195633: (RAID_10H + 649, False), 195635: (RAID_25H + 649, False),
    195665: (RAID_10H + 649, True), 195666: (RAID_10H + 649, True), 195667: (RAID_10H + 649, True),
    195668: (RAID_10H + 649, True), 195669: (RAID_25H + 649, True), 195670: (RAID_25H + 649, True),
    195671: (RAID_25H + 649, True), 195672: (RAID_25H + 649, True),
    195709: (_N + 650, False), 195710: (_H + 650, False),                                # Trial of the Champion
    195374: (_N + 650, False), 195375: (_H + 650, False),
    195323: (_N + 650, False), 195324: (_H + 650, False),
    190663: (_N + 599, False), 193597: (_H + 599, False),                                # the Tribunal of Ages
    201710: (_N + 668, False), 202336: (_H + 668, False),                                # Halls of Reflection
    201959: (RAID_10 + 631, False), 202339: (RAID_25 + 631, False),                      # Valithria Dreamwalker
    202338: (RAID_10H + 631, False), 202340: (RAID_25H + 631, False),
}
# Icecrown's gunship battle is fought on the gunships' own maps: their armories are Icecrown Citadel's.
SHIP_MAPS = {672: 631, 673: 631}

# creature -> {instance key: template index}
cmaps = collections.defaultdict(dict)


def add_creature(e, m, mask):
    for key, tpl, bit in modes_of(m):
        if mask & bit:
            cmaps[e][key] = tpl


for r in R("creature"):
    m = r["map"]
    if (m in DUNGEON_MAPS or m in RAID_MAPS) and r["id1"] not in EVENT_ONLY:
        add_creature(r["id1"], m, r.get("wmask") or 15)
for e, m in SUMMONED.items():
    add_creature(e, m, 15)
for e, m in SUMMONED_HEROIC.items():
    cmaps[e][HEROIC + m] = 0  # (one creature for every mode, so its own loot)
gmaps = collections.defaultdict(set)
for r in R("gameobject"):
    m = SHIP_MAPS.get(r["map"], r["map"])
    if m in DUNGEON_MAPS or m in RAID_MAPS:
        mask = r.get("wmask") or 15
        for key, _, bit in modes_of(m):
            if mask & bit:
                gmaps[r["id"]].add(key)
HARD_CHESTS = set()
for e, (key, hard) in SCRIPT_CHESTS.items():
    gmaps[e].add(key)
    if hard:
        HARD_CHESTS.add(e)

# ---------------------------------------------------------------- loot (as extract_tbc.py)
def group_loot(table):
    by = collections.defaultdict(list)
    for r in R(table):
        r.setdefault("Reference", 0); r.setdefault("LootMode", 1); r.setdefault("QuestRequired", 0)
        r.setdefault("GroupId", 0); r.setdefault("MaxCount", 1)
        by[r["Entry"]].append(r)
    return by


# Loot the realm's database has and this copy of the core's doesn't: Cowl of Icy Breaths in Hodir's 10-player chest
# (Cache of Winter's reference 34367, with Stormedge and the rest); Belt of the Crystal Tree on 10-player Steelbreaker
REALM_LOOT = {"reference_loot_template": [(34367, 45464, 1, "Cowl of Icy Breaths")],
              "creature_loot_template": [(32867, 45455, 1, "Belt of the Crystal Tree")]}
for _t, _rows in REALM_LOOT.items():
    _have = {(r["Entry"], r["Item"]) for r in R(_t)}
    for _e, _i, _g, _c in _rows:
        if (_e, _i) not in _have:
            R(_t).append({"Entry": _e, "Item": _i, "Reference": 0, "Chance": 0, "QuestRequired": 0, "LootMode": 1,
                          "GroupId": _g, "MinCount": 1, "MaxCount": 1, "Comment": _c})

CLT, RLT, GLT = group_loot("creature_loot_template"), group_loot("reference_loot_template"), group_loot("gameobject_loot_template")


def resolve(rows, depth=0, quest=False, modes=1):
    """item -> chance (0..1) for one loot template's rows, references followed. quest: quest items too. modes: the
    loot modes counted (1 normal; Ulduar's hard modes add 2, 4, 8 and 16). A reference is read as its absolute value,
    as the core's LootMgr does (25-player Sartharion's glove tokens are written as -34377)."""
    out = collections.defaultdict(float)
    if depth > 4:
        return out
    groups = collections.defaultdict(list)
    for r in rows:
        if (r.get("QuestRequired") and not quest) or not ((r.get("LootMode") if r.get("LootMode") is not None else 1) & modes):
            continue
        groups[r.get("GroupId", 0)].append(r)
    for gid, rs in groups.items():
        if gid == 0:
            for r in rs:
                ch = (r["Chance"] or 100) / 100.0 if r["Reference"] else abs(r["Chance"]) / 100.0
                if r["Reference"]:
                    rolls = max(1, r.get("MaxCount") or 1)
                    for it, c in resolve(RLT.get(abs(r["Reference"]), []), depth + 1, quest, modes).items():
                        out[it] = min(1.0, out[it] + ch * min(1.0, c * rolls))
                else:
                    out[r["Item"]] = min(1.0, out[r["Item"]] + ch)
        else:
            explicit = sum(abs(r["Chance"]) for r in rs if r["Chance"])
            zero = [r for r in rs if not r["Chance"]]
            share = max(0.0, 100 - explicit) / len(zero) if zero else 0
            for r in rs:
                ch = (abs(r["Chance"]) if r["Chance"] else share) / 100.0
                if r["Reference"]:
                    for it, c in resolve(RLT.get(abs(r["Reference"]), []), depth + 1, quest, modes).items():
                        out[it] = min(1.0, out[it] + ch * c)
                else:
                    out[r["Item"]] = min(1.0, out[r["Item"]] + ch)
    return out


def loot_of(e, tpl):
    """A creature's loot template id in a mode (tpl: 0 its own, n its difficulty_entry_n's)."""
    c = ctpl.get(e) or {}
    if tpl:
        d = c.get("difficulty_entry_%d" % tpl) or 0
        return (ctpl.get(d) or {}).get("lootid") or 0 if d else 0
    return c.get("lootid") or 0


# ---------------------------------------------------------------- which items
EQUIP = {1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22, 23, 25, 26, 28}
WOTLK_LEVEL = (65, 80)
WOTLK_ILVL = (130, 284)
TBC_CAP, WOTLK_CAP = 375, 450   # Master, Grand Master
EMBLEMS = {40752: "Emblem of Heroism", 40753: "Emblem of Valor", 45624: "Emblem of Conquest",
           47241: "Emblem of Triumph", 49426: "Emblem of Frost"}
# The first stage each emblem drops at (mod-individual-progression's wotlk_emblems.sql): Heroism from heroics and
# Valor from Naxxramas at 13, Conquest from Ulduar at 14, Triumph from the Trial of the Crusader at 15, Frost from
# Icecrown Citadel at 16. A higher emblem trades down 1:1 at the vendors, so each stays open after its stage.
EMBLEM_STAGE = {40752: 13, 40753: 13, 45624: 14, 47241: 15, 49426: 16}

from crafts import Crafts
from curated_wotlk import CONSUMABLES, PROFESSION_CONSUMABLES, CURATED, GEMS, consumable_options
crafts = Crafts(BUILD, R, items)


def wotlk_gear(e):
    """Gear Wrath's levels wear: the sources below (Northrend's) decide which of these come out."""
    it = items.get(e)
    return (it is not None and it["InventoryType"] in EQUIP and it["Quality"] >= 2
            and WOTLK_ILVL[0] <= it["ItemLevel"] <= WOTLK_ILVL[1]
            # (Northrend's quest rewards ask no level at all: their item level says they're Wrath's)
            and (it["RequiredLevel"] <= 1 or WOTLK_LEVEL[0] <= it["RequiredLevel"] <= WOTLK_LEVEL[1]))


def enchant_item(it):
    sp = crafts.spells.get(it.get("spellid_1") or 0)
    return bool(sp) and it.get("spelltrigger_1") == 0 and 53 in sp[71:74]


WRATH_GEMS = 36000


def gem(it):
    return (it["class"] == 3 and (it.get("GemProperties") or 0) and it["Quality"] >= 2 and it["entry"] >= WRATH_GEMS
            and (it.get("RequiredSkillRank") or 0) <= WOTLK_CAP)


consumable_names = {o[0] for lst in list(CONSUMABLES.values()) + list(PROFESSION_CONSUMABLES.values())
                    for e in lst for o in consumable_options(e)}
curated_names = {e if isinstance(e, (str, int)) else e[0] for lst in CURATED.values() for e in lst}
gem_names = {o[0] for g in GEMS.values() for lst in g.values() for e in lst for o in consumable_options(e)}
curated_ids = {i for i, it in items.items() if (it["name"] in curated_names or i in curated_names)
               and it["InventoryType"] in EQUIP and (wotlk_gear(i) or i in curated_names)}
EXTRA = {i for i, it in items.items() if not it["name"].startswith(("Monster", "Test", "Deprecated"))
         and ((i >= WRATH_GEMS and (enchant_item(it) or gem(it)))
              or it["name"] in consumable_names or it["name"] in gem_names)} | curated_ids
_crafted_gear = [i for i in items if wotlk_gear(i)]
for sid, ench in [(sid, e) for e, sids in crafts.enchants.items() for sid in sids] + [(sid, None) for i in list(EXTRA) + _crafted_gear for sid in crafts.creates.get(i, [])]:
    if sid in crafts.recipe and TBC_CAP < (crafts.rank(sid) or 0) <= WOTLK_CAP:
        EXTRA.add(crafts.recipe[sid])


def wanted(e):
    return wotlk_gear(e) or e in EXTRA


sources = collections.defaultdict(list)   # item -> [source]
drops_of = collections.defaultdict(dict)  # item -> {inst: chance} for token detection (any item)
boss_of = collections.defaultdict(dict)   # item -> {inst: boss name} (the likeliest)
HARD_MODES = 2 | 4 | 8 | 16 | 32

for e, keys in cmaps.items():
    c = ctpl.get(e)
    if not c:
        continue
    for ik, tpl in keys.items():
        lid = loot_of(e, tpl)
        if not lid:
            continue
        loot = resolve(CLT.get(lid, []))
        hard = resolve(CLT.get(lid, []), modes=1 | HARD_MODES)
        name = c["name"]
        for it, ch in resolve(CLT.get(lid, []), quest=True).items():
            if ch >= 0.004 and ch > drops_of[it].get(ik, 0):
                drops_of[it][ik] = ch
                boss_of[it][ik] = name
        for it, ch in hard.items():
            normal = loot.get(it, 0)
            if ch < 0.004 or not wanted(it):
                continue
            src = {"k": "D", "i": ik, "n": name, "c": round(max(normal, ch), 4), "rank": c["rank"],
                   "sum": e in SUMMONED or e in SUMMONED_HEROIC}
            if normal < 0.004:
                src["hard"] = True   # a hard mode's only (Ulduar)
            if e in BOSS_STAGE:
                src["st"] = BOSS_STAGE[e]
            sources[it].append(src)

for e, keys in gmaps.items():
    g = gtpl.get(e)
    if not g or g["type"] != 3 or not g["Data1"]:
        continue
    loot = resolve(GLT.get(g["Data1"], []))
    hard = resolve(GLT.get(g["Data1"], []), modes=1 | HARD_MODES)
    for ik in keys:
        for it, ch in hard.items():
            if ch < 0.004:
                continue
            if ch > drops_of[it].get(ik, 0):
                drops_of[it][ik] = ch
                boss_of[it][ik] = g["name"]
            if wanted(it):
                src = {"k": "C", "i": ik, "n": g["name"], "c": round(ch, 4)}
                if loot.get(it, 0) < 0.004 or e in HARD_CHESTS:
                    src["hard"] = True
                sources[it].append(src)

# ---------------------------------------------------------------- quests
AREAS, _, _ = dbc_load(os.path.join(BUILD, "dbc", "AreaTable.dbc"))
# an instance's zone -> its key (a dungeon's normal, a raid's 10-player)
QUEST_ZONE = {z: (a[1] if a[1] in DUNGEON_MAPS else RAID_10 + a[1]) for z, a in AREAS.items()
              if a[2] == 0 and (a[1] in DUNGEON_MAPS or a[1] in RAID_MAPS)}
# Reputations whose content opens later: the Ashen Verdict's (earned only in Icecrown Citadel). (mod-individual-
# progression doesn't gate the Argent Tournament: its factions and Champion's Seals are there from stage 13.)
FACTION_STAGE = {1156: 16}
qstarters = collections.defaultdict(list)
for r in R("creature_queststarter"):
    qstarters[r["quest"]].append(r["id"])
gstarters = collections.defaultdict(list)
for r in R("gameobject_queststarter"):
    gstarters[r["quest"]].append(r["id"])
spawn_maps = collections.defaultdict(set)
for r in R("creature"):
    spawn_maps[r["id1"]].add(r["map"])
WRATH_MAPS = {NORTHREND} | set(DUNGEON_MAPS) | set(RAID_MAPS)


def wotlk_quest(q):
    """Northrend's and its instances' quests."""
    zone = q.get("QuestSortID") or 0
    level = q.get("QuestLevel") or 0
    if level == -1:
        level = q.get("MinLevel") or 0
    if level < 68 and (q.get("MinLevel") or 0) < 68:
        return False
    if zone > 0 and zone in AREAS:
        if AREAS[zone][1] == NORTHREND or zone in QUEST_ZONE:
            return True
        # handed in elsewhere for a Wrath raid's drop (Onyxia's head, in the capitals)
        return quest_via(q["ID"])[0] in RAIDS
    maps = set()
    for c in qstarters.get(q["ID"], []):
        maps |= spawn_maps.get(c, set())
    return bool(maps) and maps <= WRATH_MAPS


prev_of = collections.defaultdict(set)
for q in quests.values():
    if q.get("RewardNextQuest"):
        prev_of[q["RewardNextQuest"]].add(q["ID"])
for a in qaddon.values():
    if (a.get("PrevQuestID") or 0) > 0:
        prev_of[a["ID"]].add(a["PrevQuestID"])
    if (a.get("NextQuestID") or 0) > 0:
        prev_of[a["NextQuestID"]].add(a["ID"])

world_drops, _lootcache, _world = set(), {}, collections.defaultdict(set)
for r in R("creature"):
    _world[r["id1"]].add(r["map"])
for e, maps in _world.items():
    c = ctpl.get(e)
    if not c or not c["lootid"] or NORTHREND not in maps:
        continue
    if c["lootid"] not in _lootcache:
        _lootcache[c["lootid"]] = [it for it, ch in resolve(CLT.get(c["lootid"], [])).items() if ch >= 0.0005]
    world_drops.update(_lootcache[c["lootid"]])
sold = {r["item"] for r in R("npc_vendor")}


def raid_only(it):
    where = drops_of.get(it, {})
    return (any(k in RAIDS for k in where) and all(k in RAIDS for k in where) and it not in world_drops
            and it not in sold and not crafts.creates.get(it))


def quest_via(qid, depth=0, seen=None):
    """The raid a quest's required items (or those of the quests before it) drop in, and its stage."""
    seen = seen or set()
    if qid in seen or depth > 6 or qid not in quests:
        return None, 0
    seen.add(qid)
    q = quests[qid]
    via, stage = None, 0
    for ri in [q.get("RequiredItemId%d" % i) for i in range(1, 7)] + [q.get("StartItem")]:
        for ik in (drops_of.get(ri or 0, {}) if raid_only(ri or 0) else {}):
            if ik in RAIDS and (via is None or INSTANCES[ik][3] > stage):
                via, stage = ik, INSTANCES[ik][3]
    if via is None:
        for p in prev_of.get(qid, ()):
            v, st = quest_via(p, depth + 1, seen)
            if v is not None and (via is None or st > stage):
                via, stage = v, st
    return via, stage


def quest_tokens(qid, depth=0, seen=None):
    seen = seen or set()
    if qid in seen or depth > 6 or qid not in quests:
        return set()
    seen.add(qid)
    q = quests[qid]
    out = set()
    for ri in [q.get("RequiredItemId%d" % i) for i in range(1, 7)] + [q.get("StartItem")]:
        if ri and any(ik in RAIDS for ik in drops_of.get(ri, {})):
            out.add(ri)
    if not out:
        for p in prev_of.get(qid, ()):
            out |= quest_tokens(p, depth + 1, seen)
    return out


# mod-individual-progression's gating: conditions on its stage quests (66000 + stage), and the era scripts on
# the quest's giver -> quest: (first stage, stage it goes away at)
ERA_SCRIPTS = {"npc_ipp_wotlk": (13, 255), "gobject_ipp_wotlk": (13, 255), "npc_ipp_wotlk_ulduar": (14, 255),
               "npc_ipp_wotlk_totc": (15, 255), "npc_ipp_wotlk_icc": (16, 255),
               "npc_ipp_pre_wotlk": (0, 13), "gobject_ipp_pre_wotlk": (0, 13)}
quest_era = collections.defaultdict(lambda: [0, 255])
for r in R("conditions"):
    if (r.get("SourceTypeOrReferenceId") == 19 and r.get("ConditionTypeOrReference") == 8 and not r.get("NegativeCondition")
            and 66001 <= (r.get("ConditionValue1") or 0) <= 66018):
        e = quest_era[r["SourceEntry"]]
        e[0] = max(e[0], r["ConditionValue1"] - 66000)
for table, tpl in (("creature_queststarter", ctpl), ("gameobject_queststarter", gtpl)):
    for r in R(table):
        sc = (tpl.get(r["id"]) or {}).get("ScriptName") or ""
        if sc in ERA_SCRIPTS:
            e = quest_era[r["quest"]]
            e[0], e[1] = max(e[0], ERA_SCRIPTS[sc][0]), min(e[1], ERA_SCRIPTS[sc][1])


def era_of(qid, depth=0, seen=None):
    seen = seen or set()
    if qid in seen or depth > 10:
        return None
    seen.add(qid)
    if qid in quest_era:
        return quest_era[qid]
    for p in prev_of.get(qid, ()):
        e = era_of(p, depth + 1, seen)
        if e:
            return e
    return None


def quest_min_level(q):
    return (q.get("MinLevel") or 0) or max(1, (q.get("QuestLevel") or 1) - 4)


HORDE, ALLIANCE = 690, 1101  # race masks
# Quests whose instance the data can't follow: Val'anyr's 30 Fragments (25-player Ulduar) are combined by the item's
# own script into the Unbound Fragments the quest starts from; Quel'Delar's chain starts from the Battered Hilt, a
# drop in the Frozen Halls' dungeons (stage 16), and is finished in Halls of Reflection.
QUEST_VIA = {13629: RAID_25 + 603, **{q: 668 for q in (24795, 24796, 24797, 24798, 24799, 24800, 24801)}}


def chain_start(qid, races=0):
    def fits(p):
        m = quests[p].get("AllowableRaces") or 0
        return not races or not m or (m & races)
    seen, cur, n = {qid}, qid, 1
    while True:
        prevs = [p for p in sorted(prev_of.get(cur, ())) if p in quests and p not in seen and fits(p)]
        if not prevs:
            return cur, n
        a = qaddon.get(cur, {})
        cur = a.get("PrevQuestID") if a.get("PrevQuestID") in prevs else prevs[0]
        seen.add(cur)
        n += 1
        if n > 25:
            return cur, n


def giver_info(qid):
    cs = qstarters.get(qid, [])
    trainer = bool(cs) and all(((ctpl.get(c) or {}).get("npcflag") or 0) & 16 for c in cs)
    return len(cs) + len(gstarters.get(qid, [])), trainer


for q in quests.values():
    if not wotlk_quest(q):
        continue
    rewards = [(q.get("RewardItem%d" % i) or 0) for i in range(1, 5)] + [(q.get("RewardChoiceItemID%d" % i) or 0) for i in range(1, 7)]
    rewards = [x for x in rewards if x and wanted(x)]
    if not rewards:
        continue
    title = q.get("LogTitle") or ""
    if (q.get("QuestSortID") or 0) in (-364, -25, -370, -369, -1001, -1002, -1003, -1005, -1006, -21, -22, -284):
        continue  # world events, battlegrounds
    if re.search(r"\bUNUSED\b|\bNYI\b|\[PH\]|<TXT>|<TEST>|\bDEPRECATED\b|\bOLD\b", title, re.I) or not title:
        continue
    via, stage = quest_via(q["ID"])
    zone = q.get("QuestSortID") or 0
    if via is None and q["ID"] in QUEST_VIA:
        via = QUEST_VIA[q["ID"]]
    if via is None and zone in QUEST_ZONE:
        via = QUEST_ZONE[zone]
    if via is not None:
        stage = max(stage, INSTANCES[via][3])
    stage = max(stage, 13)
    a = qaddon.get(q["ID"], {})
    rep, rlvl = 0, 0
    for f in (q.get("RequiredFactionId1"), q.get("RequiredFactionId2"), a.get("RequiredMinRepFaction")):
        if f in FACTION_STAGE:
            stage = max(stage, FACTION_STAGE[f])
    if a.get("RequiredMinRepFaction"):
        rep, rlvl = a["RequiredMinRepFaction"], {3000: 5, 9000: 6, 21000: 7}.get(a.get("RequiredMinRepValue") or 0, 0)
    if q.get("RequiredFactionId1") and q.get("RequiredFactionValue1"):
        rep, rlvl = q["RequiredFactionId1"], {3000: 4, 9000: 5, 21000: 6, 42000: 7}.get(q["RequiredFactionValue1"], rlvl)
    era = era_of(q["ID"])
    end = 255
    if era:
        stage, end = max(stage, era[0]), era[1]
    if end <= stage:
        continue
    for it in rewards:
        chains = {}
        for side, mask in (("A", ALLIANCE), ("H", HORDE)):
            start, steps = chain_start(q["ID"], mask)
            givers, trainer = giver_info(start)
            chains[side] = (start, quests[start].get("LogTitle") or "", givers, 1 if trainer else 0, steps)
        need = max(quest_min_level(q), min(quest_min_level(quests[chains["A"][0]]), quest_min_level(quests[chains["H"][0]])))
        classes = a.get("AllowableClasses", 0) or 0
        for side in ("A", "H"):
            classes = classes or (qaddon.get(chains[side][0], {}).get("AllowableClasses", 0) or 0)
        sources[it].append({"k": "Q", "q": q["ID"], "n": title, "lvl": (q.get("QuestLevel") or 0), "i": via, "st": stage, "prof": None,
                            "need": need, "chains": chains, "tokens": sorted(quest_tokens(q["ID"])) if via in RAIDS else [],
                            "races": (q.get("AllowableRaces") or 0), "classes": classes, "end": end,
                            "hard": False, "bg": False, "rep": rep, "rlvl": rlvl})

# The Darkmoon Faire's Wrath decks (Prisms, Chaos, Nobles, Undeath), as extract_tbc.py's: a deck starts its quest,
# handed in at the Faire. Its cards come from Northrend's mobs and the Inscription trade (the Auction House is the
# usual way). Hard, and only while the Faire's in town.
DARKMOON_DECKS = (13324, 13325, 13326, 13327)
for qid in DARKMOON_DECKS:
    q = quests.get(qid)
    if not q:
        continue
    title = q.get("LogTitle") or ""
    # (the Greatness card is a choice of four: Strength, Agility, Intellect or Spirit)
    for it in [(q.get("RewardItem%d" % i) or 0) for i in range(1, 5)] + [(q.get("RewardChoiceItemID%d" % i) or 0) for i in range(1, 7)]:
        if not it or not wanted(it):
            continue
        chain = (qid, title, 0, 0, 1)
        sources[it].append({"k": "Q", "q": qid, "n": title, "lvl": (q.get("QuestLevel") or 0), "i": None, "st": 13,
                            "prof": None, "need": max(quest_min_level(q), items[it].get("RequiredLevel") or 0),
                            "chains": {"A": chain, "H": chain}, "tokens": [], "races": 0, "classes": 0, "end": 255,
                            "hard": False, "bg": False, "faire": True, "rep": 0, "rlvl": 0})

# ---------------------------------------------------------------- vendors
# Wrath's vendors: Northrend's, and the Wrath arena seasons' wherever they stand (npc_ipp_wotlk_S5-S8: the season the
# realm runs, IndividualProgression.WotLK.ArenaSeason). The era scripts above say from when a vendor's there.
ARENA_SCRIPTS = {"npc_ipp_wotlk_S5": 5, "npc_ipp_wotlk_S6": 6, "npc_ipp_wotlk_S7": 7, "npc_ipp_wotlk_S8": 8}
SKIP_SCRIPTS = ("npc_ipp_pre_tbc", "npc_ipp_tbc", "npc_ipp_pre_wotlk", "npc_ipp_za", "npc_ipp_naxx40", "npc_ipp_pre_naxx40")


def script_of(r):
    return r.get("ScriptName") or ctpl.get(r["id1"], {}).get("ScriptName") or ""


vendor_maps, vendor_era, vendor_season = collections.defaultdict(set), {}, {}
# Wintergrasp's quartermasters: the battlefield's script spawns them (Stone Keeper's Shards)
for e in (32294, 32296, 39172, 39173):
    vendor_maps[e].add(NORTHREND)
for r in R("creature"):
    sn = script_of(r)
    if sn.startswith(SKIP_SCRIPTS) and sn not in ERA_SCRIPTS:
        continue
    if sn in ARENA_SCRIPTS:
        vendor_season[r["id1"]] = ARENA_SCRIPTS[sn]
        vendor_era[r["id1"]] = (13, 255)
        vendor_maps[r["id1"]].add(NORTHREND)   # wherever it stands, it's Wrath's
        continue
    vendor_maps[r["id1"]].add(r["map"])
    if sn in ERA_SCRIPTS:
        vendor_era[r["id1"]] = ERA_SCRIPTS[sn]

XCOST, _, _ = dbc_load(os.path.join(BUILD, "dbc", "ItemExtendedCost.dbc"))
FTPL, _, _ = dbc_load(os.path.join(BUILD, "dbc", "FactionTemplate.dbc"))


def vendor_side(c):
    g = (FTPL.get(c.get("faction") or 0) or (0, 0, 0, 0))[3]
    return 1 if g & 2 and not g & 4 else (2 if g & 4 and not g & 2 else 0)


vend_rep, vend_era = {}, collections.defaultdict(lambda: [0, 0])
for r in R("conditions"):
    if r.get("SourceTypeOrReferenceId") != 23:
        continue
    key = (r["SourceGroup"], r["SourceEntry"])
    if r.get("ConditionTypeOrReference") == 5 and not r.get("NegativeCondition"):
        mask = r.get("ConditionValue2") or 0
        low = min((b for b in range(8) if mask & (1 << b)), default=0)
        vend_rep[key] = (r["ConditionValue1"], low)
    v = r.get("ConditionValue1") or 0
    if r.get("ConditionTypeOrReference") == 8 and 66001 <= v <= 66018:
        if r.get("NegativeCondition"):
            vend_era[key][1] = v - 66000
        else:
            vend_era[key][0] = max(vend_era[key][0], v - 66000)

tokens = collections.defaultdict(set)  # raid token -> items it buys
_best = {}
for r in R("npc_vendor"):
    it, e, xc = r["item"], r["entry"], r.get("ExtendedCost") or 0
    x = items.get(it)
    # (an item hand-picked by its id may come from Outland too: G'eras's, for Badges of Justice)
    maps = WRATH_MAPS | {530} if it in curated_names else WRATH_MAPS
    if not x or not wanted(it) or e in EVENT_ONLY or not (vendor_maps.get(e, set()) & maps):
        continue
    c = ctpl.get(e, {})
    era = vendor_era.get(e, (13, 255))
    cond = vend_era.get((e, it))
    st = max(13, era[0], cond[0] if cond else 0)
    end = min(era[1], (cond[1] or 255) if cond else 255)
    if end <= st:
        continue
    rep, rlvl = vend_rep.get((e, it), (x["RequiredReputationFaction"] or 0, x["RequiredReputationRank"] or 0))
    st = max(st, FACTION_STAGE.get(rep, 0))
    name = c.get("name", "?")
    sub = c.get("subname") or ""
    cost = XCOST.get(xc)
    if not cost:
        sources[it].append({"k": "V", "n": name, "sub": sub, "price": x["BuyPrice"], "rep": rep, "rank": rlvl, "st": st,
                            "side": vendor_side(c)})
        continue
    honor, arena, rating = cost[1], cost[2], cost[14]
    paid = [(cost[4 + k], cost[9 + k]) for k in range(5) if cost[4 + k]]
    # an emblem's item opens when the emblem drops (Tier 10 from an unscripted vendor: Frost, stage 16)
    st = max([st] + [EMBLEM_STAGE.get(i, 0) for i, n in paid])
    # a raid's token (Helm of the Lost Conqueror, Trophy of the Crusade): the item is that raid's drop
    raid_tokens = [(i, n) for i, n in paid if i not in EMBLEMS and any(k in RAIDS for k in drops_of.get(i, {}))]
    if raid_tokens:
        tk = raid_tokens[0][0]
        tokens[tk].add(it)
        for ik, ch in drops_of[tk].items():
            if ik in RAIDS:
                sources[it].append({"k": "D", "i": ik, "n": boss_of[tk].get(ik, "?") + " (" + items[tk]["name"] + ")",
                                    "c": round(ch, 4), "rank": 3, "sum": False,
                                    "cur": [(i, n) for i, n in paid if i in EMBLEMS]})
        continue
    if honor or arena:
        side = vendor_side(c)
        key = (it, rep, side, vendor_season.get(e, 0))
        src = {"k": "P", "n": name, "sub": sub, "honor": honor, "prank": 0, "rep": rep, "rank": rlvl, "st": st,
               "end": 0 if end == 255 else end, "side": side, "arena": arena, "rating": rating,
               "season": vendor_season.get(e, 0), "marks": sum(n for i, n in paid), "cur": paid}
        if key not in _best or (_best[key]["honor"], _best[key]["arena"]) > (honor, arena):
            _best[key] = src
        continue
    if paid:
        # emblems, Champion's Seals, Stone Keeper's Shards...: what it costs, and the gold too when there's some
        sources[it].append({"k": "V", "n": name, "sub": sub, "price": 0, "rep": rep, "rank": rlvl, "st": st,
                            "cur": paid, "side": vendor_side(c)})
for key, src in sorted(_best.items()):
    sources[key[0]].append(src)

# ---------------------------------------------------------------- crafted
for i in sorted(EXTRA | {i for i in items if wotlk_gear(i)}):
    for skill, rank, sid, recipe in crafts.made_by(i):
        if TBC_CAP < rank <= WOTLK_CAP or (rank <= WOTLK_CAP and i in EXTRA):
            sources[i].append({"k": "X", "skill": skill, "rank": rank, "spell": sid, "recipe": recipe})
            break

# ---------------------------------------------------------------- world drops (hand-picked items only) and raid trash
_fullloot = {}
for i in sorted(curated_ids):
    if sources.get(i):
        continue
    best, lo, hi = 0.0, 99, 0
    rare, rbest = [], 0.0
    for e, mset in _world.items():
        c = ctpl.get(e)
        if not c or not c["lootid"] or NORTHREND not in mset or e in EVENT_ONLY:
            continue
        if c["lootid"] not in _fullloot:
            _fullloot[c["lootid"]] = resolve(CLT.get(c["lootid"], []))
        ch = _fullloot[c["lootid"]].get(i, 0)
        if ch <= 0:
            continue
        if c["rank"] in (2, 4):
            rare.append((ch, c["name"]))
            rbest = max(rbest, ch)
            continue
        best, lo, hi = max(best, ch), min(lo, c["minlevel"]), max(hi, c["maxlevel"])
    rare = [n for ch, n in sorted(rare, key=lambda x: (-x[0], x[1])) if ch > best]
    rare = list(dict.fromkeys(rare))
    if best > 0 or rare:
        sources[i].append({"k": "W", "c": round(best, 6), "lo": lo if best else 0, "hi": hi,
                           "boe": items[i]["bonding"] == 2,
                           "rare": (", ".join(rare[:2]) + (" or " + rare[2] if len(rare) == 3 else "") +
                                    (" and others" if len(rare) > 3 else "")) if rare else "",
                           "rc": round(rbest, 5) if rare else 0})
# raid trash: the hand-picked items', and the recipes' (Icecrown's and Ulduar's patterns: when a craft opens)
for i in sorted(curated_ids | {r for r in EXTRA if items[r]["class"] == 9}):
    if sources.get(i):
        continue
    best = {}
    for e, keys in cmaps.items():
        c = ctpl.get(e)
        if not c or c["rank"] not in (0, 1):
            continue
        for ik, tpl in keys.items():
            if ik not in RAIDS:
                continue
            lid = loot_of(e, tpl)
            if not lid:
                continue
            if lid not in _fullloot:
                _fullloot[lid] = resolve(CLT.get(lid, []))
            ch = _fullloot[lid].get(i, 0)
            if ch > best.get(ik, 0):
                best[ik] = ch
    if not best:
        for e, m in PORTAL_GUARDIANS.items():
            ch = resolve(CLT.get(loot_of(e, 1), [])).get(i, 0)
            if ch > best.get(HEROIC + m, 0):
                best[HEROIC + m] = ch
    if best:
        m = max(best, key=lambda k: (best[k], -k))
        sources[i].append({"k": "T", "i": m, "c": round(best[m], 5), "st": INSTANCES[m][3],
                           "boe": items[i]["bonding"] == 2})

# The yearly events' bosses: { "k": "E", "h": the event (Engine's HOLIDAYS), "n": boss, "c": chance[, "bag": the
# reward bag it comes in: for the day's first win through the Dungeon Finder] }. All of it is level 80 gear.
ILT = group_loot("item_loot_template")
HOLIDAY_LOOT = [
    ("LOVE", "Apothecary Hummel", CLT, 36296, None), ("LOVE", "Apothecary Hummel", ILT, 54537, "Heart-Shaped Box"),
    ("MIDSUMMER", "Ahune", GLT, 28682, None), ("MIDSUMMER", "Ahune", ILT, 54536, "Satchel of Chilled Goods"),
    ("BREWFEST", "Coren Direbrew", CLT, 23872, None), ("BREWFEST", "Coren Direbrew", ILT, 54535, "Keg-Shaped Treasure Chest"),
    ("HALLOWS", "the Headless Horseman", CLT, 23682, None), ("HALLOWS", "the Headless Horseman", ILT, 54516, "Loot-Filled Pumpkin"),
]
for h, boss, table, entry, bag in HOLIDAY_LOOT:
    found = {i: c for i, c in resolve(table.get(entry, [])).items() if wotlk_gear(i) and items[i]["Quality"] >= 4}
    assert found, "no loot for %s (%s)" % (boss, bag)
    for i, c in sorted(found.items()):
        # (the boss's own drop is the better way)
        if not any(s["k"] == "E" for s in sources.get(i, [])):
            sources[i].append({"k": "E", "h": h, "n": boss, "c": round(c, 4), "bag": bag})

instances = {k: v for k, v in INSTANCES.items()}
pickle.dump({"sources": dict(sources), "instances": instances, "extra": sorted(EXTRA),
             "tokens": {k: sorted(v) for k, v in tokens.items()}},
            open(os.path.join(BUILD, "sources_wotlk.pkl"), "wb"))
print("items with sources:", len(sources))
cnt = collections.Counter(s["k"] for v in sources.values() for s in v)
print(cnt)
