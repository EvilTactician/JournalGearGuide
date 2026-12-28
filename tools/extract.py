"""Builds the Classic gear data for JournalGearGuide from the realm's world DB (db.pkl from sqlload.py)."""
import os
HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.environ.get("GEARBIS_BUILD", os.path.join(HERE, "build"))
import pickle, sys, re, json, collections
sys.path.insert(0, HERE)
from sqlload import Table  # noqa: F401 (pickle needs it)

db = pickle.load(open(os.path.join(BUILD, "db.pkl"), "rb"))
R = lambda t: db[t].rows

items = {r["entry"]: r for r in R("item_template")}
ctpl = {r["entry"]: r for r in R("creature_template")}
gtpl = {r["entry"]: r for r in R("gameobject_template")}
quests = {r["ID"]: r for r in R("quest_template")}
qaddon = {r["ID"]: r for r in R("quest_template_addon")}

# ---------------------------------------------------------------- instances (Classic)
# key: map id, or 2291 for Upper Blackrock Spire (map 229). stage = default progression stage that opens it.
INSTANCES = {
    90: ("Gnomeregan", False, 5, 0, 29), 70: ("Uldaman", False, 5, 0, 37), 209: ("Zul'Farrak", False, 5, 0, 39), 349: ("Maraudon", False, 5, 0, 41),
    109: ("Sunken Temple", False, 5, 0, 45), 230: ("Blackrock Depths", False, 5, 0, 48),
    229: ("Lower Blackrock Spire", False, 5, 0, 52), 2291: ("Upper Blackrock Spire", True, 15, 0, 55),
    429: ("Dire Maul", False, 5, 0, 52), 289: ("Scholomance", False, 5, 0, 55), 329: ("Stratholme", False, 5, 0, 55),
    409: ("Molten Core", True, 40, 0, 58), 249: ("Onyxia's Lair", True, 40, 1, 58), 469: ("Blackwing Lair", True, 40, 2, 58),
    309: ("Zul'Gurub", True, 20, 3, 58), 509: ("Ruins of Ahn'Qiraj", True, 20, 4, 58),
    531: ("Temple of Ahn'Qiraj", True, 40, 4, 58), 533: ("Naxxramas", True, 40, 6, 58),
}
UBRS_BOSSES = {"Pyroguard Emberseer", "Solakar Flamewreath", "Jed Runewatcher", "Goraluk Anvilcrack", "Warchief Rend Blackhand",
               "Gyth", "The Beast", "General Drakkisath", "Lord Valthalak", "Father Flame", "Rookery Hatcher"}

# Creatures that only spawn during a world event (the Darkmoon Faire's vendors, the Scourge Invasion's
# bosses such as Balzaphon, which the progression module shows only during stage 6): their loot and wares
# aren't there to get the rest of the time.
event_guids = {r["guid"] for r in R("game_event_creature") if (r.get("eventEntry") or 0) > 0}
_spawns = collections.defaultdict(list)
for r in R("creature"):
    # mod-individual-progression's Scourge Invasion bosses (its 614xxx copies, phased to stage 6 only)
    _spawns[r["id1"]].append(r["guid"] in event_guids or 614000 <= r["id1"] < 615000)
EVENT_ONLY = {e for e, ev in _spawns.items() if ev and all(ev)}

# creature -> instance maps it spawns in
cmaps = collections.defaultdict(set)
for r in R("creature"):
    if r["map"] in INSTANCES and r["id1"] not in EVENT_ONLY:
        cmaps[r["id1"]].add(r["map"])
gmaps = collections.defaultdict(set)
for r in R("gameobject"):
    if r["map"] in INSTANCES:
        gmaps[r["id"]].add(r["map"])

# Bosses the realm summons rather than spawns
SUMMONED = {10584: 229, 10268: 229, 10264: 2291, 10339: 2291, 10813: 329, 10439: 329, 8443: 109, 7273: 209, 7796: 209, 7275: 209,
            11583: 469, 11502: 409, 15517: 531, 15083: 309, 15114: 309, 14515: 309, 10506: 289, 14516: 289}
SUMMONED.update({e: 533 for e in range(351000, 351040)})
# The Ring of Law in Blackrock Depths picks one of six bosses each time: each one's loot counts a sixth.
RING_OF_LAW = {9027, 9028, 9029, 9030, 9031, 9032}
SUMMONED.update({e: 230 for e in RING_OF_LAW})
BY_NAME = {"Gri'lek": 309, "Renataki": 309, "Wushoolay": 309, "Lord Valthalak": 2291, "Mor Grayhoof": 229, "Isalien": 429,
           "Kormok": 289, "Sothos": 329, "Jarien": 329, "Postmaster Malown": 329, "Lord Kri": 531, "Vem": 531,
           "Princess Yauj": 531, "Lord Hel'nurath": 429}
for c in ctpl.values():
    if c["name"] in BY_NAME and c["lootid"] and c["maxlevel"] <= 63:
        SUMMONED.setdefault(c["entry"], BY_NAME[c["name"]])
GO_BY_NAME = {"Cache of the Firelord": 409}
for g in gtpl.values():
    if g["name"] in GO_BY_NAME and g["type"] == 3:
        gmaps[g["entry"]].add(GO_BY_NAME[g["name"]])
# Chests a script spawns when the encounter ends: Dire Maul's Gordok Tribute, and the 40-player Four Horsemen
# Chest (the Wrath ones share its name, so by entry).
for e, m in {179564: 429, 361000: 533}.items():
    if e in gtpl:
        gmaps[e].add(m)

# ---------------------------------------------------------------- loot
def group_loot(table):
    by = collections.defaultdict(list)
    for r in R(table):
        r.setdefault("Reference", 0); r.setdefault("LootMode", 1); r.setdefault("QuestRequired", 0)
        r.setdefault("GroupId", 0); r.setdefault("MaxCount", 1)
        by[r["Entry"]].append(r)
    return by

CLT, RLT, GLT = group_loot("creature_loot_template"), group_loot("reference_loot_template"), group_loot("gameobject_loot_template")


def resolve(rows, depth=0, quest=False):
    """item -> chance (0..1) for one loot template's rows, references followed. quest: quest items too."""
    out = collections.defaultdict(float)
    if depth > 4:
        return out
    groups = collections.defaultdict(list)
    for r in rows:
        if (r.get("QuestRequired") and not quest) or not (r.get("LootMode", 1) & 1):
            continue
        groups[r.get("GroupId", 0)].append(r)
    for gid, rs in groups.items():
        if gid == 0:
            for r in rs:
                ch = (r["Chance"] or 100) / 100.0 if r["Reference"] else abs(r["Chance"]) / 100.0
                if r["Reference"]:
                    rolls = max(1, r.get("MaxCount") or 1)
                    for it, c in resolve(RLT.get(r["Reference"], []), depth + 1, quest).items():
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
                    for it, c in resolve(RLT.get(r["Reference"], []), depth + 1, quest).items():
                        out[it] = min(1.0, out[it] + ch * c)
                else:
                    out[r["Item"]] = min(1.0, out[r["Item"]] + ch)
    return out


def inst_key(mapid, name):
    if mapid == 229 and name in UBRS_BOSSES:
        return 2291
    return mapid


EQUIP = {1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22, 23, 25, 26, 28}


def classic_gear(e):
    """Classic's own gear: ids below The Burning Crusade's (later patches added a few Azeroth quest rewards)."""
    it = items.get(e)
    return (it is not None and e < 23728 and it["InventoryType"] in EQUIP and it["Quality"] >= 2 and it["ItemLevel"] <= 92
            and it["RequiredLevel"] <= 60 and it["ItemLevel"] >= 35)


# Beyond gear, the items extras.py needs sources for: enchants that come as an item (arcanums, signets, armor
# kits, scopes), the curated consumables, gear only a profession can wear (Engineering goggles and trinkets), and
# the recipes that make them. Classic items only: ids below The Burning Crusade's.
from crafts import Crafts, CLASSIC_CAP
from curated import CONSUMABLES, PROFESSION_CONSUMABLES, CURATED, consumable_options
crafts = Crafts(BUILD, R, items)
CLASSIC_ID = 23728


def enchant_item(it):
    sp = crafts.spells.get(it.get("spellid_1") or 0)
    return bool(sp) and it.get("spelltrigger_1") == 0 and 53 in sp[71:74]


def profession_gear(it):
    return (it["InventoryType"] in EQUIP and (it.get("RequiredSkill") or 0) in (164, 165, 197, 202) and it["Quality"] >= 2
            and it["ItemLevel"] <= 92 and it["RequiredLevel"] <= 60 and it["ItemLevel"] >= 35)


consumable_names = {o[0] for lst in list(CONSUMABLES.values()) + list(PROFESSION_CONSUMABLES.values())
                    for e in lst for o in consumable_options(e)}
# hand-picked gear, whatever its level (Manual Crowd Pummeler is level 34)
curated_names = {e if isinstance(e, str) else e[0] for lst in CURATED.values() for e in lst}
curated_ids = {i for i, it in items.items() if i < CLASSIC_ID and (it["name"] in curated_names or i in curated_names)
               and it["InventoryType"] in EQUIP}
EXTRA = {i for i, it in items.items() if i < CLASSIC_ID and not it["name"].startswith(("Monster", "Test", "Deprecated"))
         and (enchant_item(it) or profession_gear(it) or it["name"] in consumable_names)} | curated_ids
# a consumable a list names, whatever its id: Wrath of the Lich King added Clamlette Magnifique (level 35) to Classic's
EXTRA |= {i for i, it in items.items() if i >= CLASSIC_ID and it["name"] in consumable_names and (it["RequiredLevel"] or 0) <= 60}
for sid, ench in [(sid, e) for e, sids in crafts.enchants.items() for sid in sids] + [(sid, None) for i in list(EXTRA) for sid in crafts.creates.get(i, [])]:
    if sid in crafts.recipe and (crafts.rank(sid) or 0) <= CLASSIC_CAP:
        EXTRA.add(crafts.recipe[sid])


def wanted(e):
    return classic_gear(e) or e in EXTRA


sources = collections.defaultdict(list)   # item -> [source]
drops_of = collections.defaultdict(dict)  # item -> {inst: chance} for token detection (any item)

for e, maps in list(cmaps.items()) + [(k, {v}) for k, v in SUMMONED.items()]:
    c = ctpl.get(e)
    if not c or not c["lootid"]:
        continue
    loot = resolve(CLT.get(c["lootid"], []))
    if e in RING_OF_LAW:
        loot = {it: ch / 6 for it, ch in loot.items()}
    for m in maps:
        ik = inst_key(m if m != 2291 else 229, c["name"]) if m != 2291 else 2291
        for it, ch in resolve(CLT.get(c["lootid"], []), quest=True).items():
            if it not in loot and ch >= 0.004:
                drops_of[it][ik] = max(drops_of[it].get(ik, 0), ch)
        for it, ch in loot.items():
            if ch < 0.004:
                continue
            drops_of[it][ik] = max(drops_of[it].get(ik, 0), ch)
            if wanted(it):
                sources[it].append({"k": "D", "i": ik, "n": c["name"] + (" (Ring of Law)" if e in RING_OF_LAW else ""),
                                    "c": round(ch, 4), "rank": c["rank"], "sum": e in SUMMONED})

# World bosses, out in the world for a 40-player raid, respawning after days: Azuregos and Lord Kazzak from the
# start, the four Emerald dragons once past Onyxia (mod-individual-progression phases them in then).
WORLD_BOSSES = {6109: ("Azshara", 0), 12397: ("the Blasted Lands", 0),
                14887: ("the Great Trees", 2), 14888: ("the Great Trees", 2),
                14889: ("the Great Trees", 2), 14890: ("the Great Trees", 2)}
_wb = collections.defaultdict(dict)  # item -> {boss name: (chance, zone, stage)}
for e, (zone, st) in WORLD_BOSSES.items():
    c = ctpl.get(e)
    if not c or not c["lootid"]:
        continue
    for it, ch in resolve(CLT.get(c["lootid"], [])).items():
        # (their own loot, not the shared world-epic table every one of them rolls too)
        if ch >= 0.05 and wanted(it):
            _wb[it][c["name"]] = (ch, zone, st)
for it, bosses in _wb.items():
    names = sorted(bosses)
    ch = max(v[0] for v in bosses.values())
    zone, st = bosses[names[0]][1], max(v[2] for v in bosses.values())
    who = names[0] if len(names) == 1 else ", ".join(names[:-1]) + " or " + names[-1]
    sources[it].append({"k": "B", "n": who, "z": zone, "c": round(ch, 4), "st": st})

for e, maps in gmaps.items():
    g = gtpl.get(e)
    if not g or g["type"] != 3 or not g["Data1"]:
        continue
    loot = resolve(GLT.get(g["Data1"], []))
    for m in maps:
        for it, ch in loot.items():
            if ch < 0.004:
                continue
            drops_of[it][m] = max(drops_of[it].get(m, 0), ch)
            if wanted(it):
                sources[it].append({"k": "C", "i": m, "n": g["name"], "c": round(ch, 4)})

# Item containers (e.g. tier bags / Cache of the Firelord style items that are opened)
for e, rows in group_loot("item_loot_template").items():
    loot = resolve(rows)
    origin = drops_of.get(e)
    if not origin:
        continue
    for it, ch in loot.items():
        for ik, och in origin.items():
            drops_of[it][ik] = max(drops_of[it].get(ik, 0), ch * och)
            if wanted(it) and ch * och >= 0.004:
                sources[it].append({"k": "D", "i": ik, "n": items[e]["name"], "c": round(ch * och, 4)})

# Skinned from a boss (Pristine Hide of the Beast): the skill it needs, by the creature's level.
SLT = group_loot("skinning_loot_template")
skin_need = {}  # item -> skinning skill


def skinning_skill(level):
    return 1 if level < 10 else ((level - 10) * 10 if level < 20 else level * 5)


for e, maps in list(cmaps.items()) + [(k, {v}) for k, v in SUMMONED.items()]:
    c = ctpl.get(e)
    if not c or not c.get("skinloot"):
        continue
    for it, ch in resolve(SLT.get(c["skinloot"], []), quest=True).items():
        if ch < 0.004 or it in drops_of:
            continue
        for m in maps:
            ik = inst_key(m if m != 2291 else 229, c["name"]) if m != 2291 else 2291
            drops_of[it][ik] = max(drops_of[it].get(ik, 0), ch)
        skin_need[it] = max(skin_need.get(it, 0), skinning_skill(c["maxlevel"]))

# ---------------------------------------------------------------- quests
RAIDS = {k for k, v in INSTANCES.items() if v[1]}

# Items you can get outside a raid too: world drops (creatures out in the world), dungeon drops, vendors and
# crafting. A quest only needs a raid when one of its items comes from nowhere else (Black Diamonds and
# librams drop in Molten Core, but also in Blackrock Depths and the world).
world_drops, _lootcache, _world = set(), {}, collections.defaultdict(set)
for r in R("creature"):
    _world[r["id1"]].add(r["map"])
for e, maps in _world.items():
    c = ctpl.get(e)
    if not c or not c["lootid"] or not (maps & {0, 1}):
        continue
    if c["lootid"] not in _lootcache:
        _lootcache[c["lootid"]] = [it for it, ch in resolve(CLT.get(c["lootid"], [])).items() if ch >= 0.0005]
    world_drops.update(_lootcache[c["lootid"]])
sold = {r["item"] for r in R("npc_vendor")}


def raid_only(it):
    where = drops_of.get(it, {})
    return (any(k in RAIDS for k in where) and all(k in RAIDS for k in where) and it not in world_drops
            and it not in sold and not crafts.creates.get(it))
# Quests filed under an instance (their zone is the instance's area): they're done there.
QUEST_ZONE = {19: 309, 2717: 409, 2677: 469, 2159: 249, 3429: 509, 3428: 531, 3456: 533, 2017: 329, 2057: 289,
              1584: 230, 1583: 229, 2557: 429, 1477: 109, 2100: 349, 1176: 209, 1337: 70}
# Quests behind a world boss event.
SKIP_QUESTS = {8736}
SILITHUS = 1377
FACTION_STAGE = {270: 3, 609: 4, 910: 4}
qstarters = collections.defaultdict(list)
for r in R("creature_queststarter"):
    qstarters[r["quest"]].append(r["id"])


# Zones in Outland and Northrend (The Burning Crusade and Wrath), from the client's AreaTable.dbc: their
# quests aren't Classic, even the few with quest ids below 9500 (Hellfire Peninsula has some).
from dbc import load as dbc_load
AREAS, _, _ = dbc_load(os.path.join(BUILD, "dbc", "AreaTable.dbc"))
LATER_MAPS = {530, 571}
spawn_maps = collections.defaultdict(set)
for r in R("creature"):
    spawn_maps[r["id1"]].add(r["map"])


def later_expansion(q):
    zone = q.get("QuestSortID") or 0
    if zone > 0 and zone in AREAS and AREAS[zone][1] in LATER_MAPS:
        return True
    maps = set()
    for c in qstarters.get(q["ID"], []):
        maps |= spawn_maps.get(c, set())
    return bool(maps) and maps <= LATER_MAPS


# The dungeon set upgrades (Dungeon Set 2): the four quests that take the blue pieces for the better ones, in order.
SET2_TITLES = ("An Earnest Proposition", "Just Compensation", "Anthion's Parting Words", "Saving the Best for Last")
# ... and Draenei Shamans' and Blood Elf Paladins' versions of them, numbered with The Burning Crusade's quests
SET2_LATER = set(range(10492, 10500))


def quest_ok(q):
    if q["ID"] in SET2_LATER:
        return True
    if not (q["ID"] < 9500 or q["ID"] >= 100000) or later_expansion(q):
        return False
    if (q.get("MinLevel") or 0) > 60 or (q.get("QuestLevel") or 0) > 63:
        return False
    return True


prev_of = collections.defaultdict(set)
for q in quests.values():
    if q.get("RewardNextQuest"):
        prev_of[q["RewardNextQuest"]].add(q["ID"])
for a in qaddon.values():
    if (a.get("PrevQuestID") or 0) > 0:
        prev_of[a["ID"]].add(a["PrevQuestID"])
    if (a.get("NextQuestID") or 0) > 0:
        prev_of[a["NextQuestID"]].add(a["ID"])


def in_set2(qid, depth=0):
    """Whether a quest is one of the dungeon set upgrades' four trade-ins, or comes after one in its chain."""
    if (quests.get(qid) or {}).get("LogTitle") in SET2_TITLES:
        return True
    return depth < 40 and any(in_set2(p, depth + 1) for p in prev_of.get(qid, ()) if p in quests)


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
    """The raid drops a quest (or the quests before it) asks you to hand in: tier tokens, Head of Onyxia."""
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


# mod-individual-progression's quest gating, as the Journal reads it: conditions on its stage quests
# (66000 + stage), and the era scripts on the quest's giver. -> quest: (first stage, stage it goes away at)
ERA_SCRIPTS = {"npc_ipp_preaq": (3, 255), "gobject_ipp_preaq": (3, 255), "npc_ipp_we": (3, 4), "npc_ipp_aqwewar": (3, 5),
               "npc_ipp_aqwar": (4, 5), "gobject_ipp_aqwar": (4, 5), "npc_ipp_aq": (5, 255), "npc_ipp_si": (6, 7),
               "gobject_ipp_si": (6, 7), "npc_ipp_naxx40": (6, 255), "gobject_ipp_naxx40": (6, 255),
               "npc_ipp_pre_naxx40": (0, 6), "npc_ipp_pre_tbc": (0, 8), "gobject_ipp_pre_tbc": (0, 8),
               "npc_ipp_tbc": (8, 255), "gobject_ipp_tbc": (8, 255), "npc_ipp_zg": (3, 255), "npc_ipp_ds2": (3, 255)}
quest_era = collections.defaultdict(lambda: [0, 255])
for r in R("conditions"):
    if (r.get("SourceTypeOrReferenceId") == 19 and r.get("ConditionTypeOrReference") == 8 and not r.get("NegativeCondition")
            and 66001 <= (r.get("ConditionValue1") or 0) <= 66018):
        e = quest_era[r["SourceEntry"]]
        e[0] = max(e[0], r["ConditionValue1"] - 66000)
for r in R("creature_queststarter"):
    sc = (ctpl.get(r["id"]) or {}).get("ScriptName") or ""
    if sc in ERA_SCRIPTS:
        e = quest_era[r["quest"]]
        e[0], e[1] = max(e[0], ERA_SCRIPTS[sc][0]), min(e[1], ERA_SCRIPTS[sc][1])
for r in R("gameobject_queststarter"):
    sc = (gtpl.get(r["id"]) or {}).get("ScriptName") or ""
    if sc in ERA_SCRIPTS:
        e = quest_era[r["quest"]]
        e[0], e[1] = max(e[0], ERA_SCRIPTS[sc][0]), min(e[1], ERA_SCRIPTS[sc][1])

# Quests that need an epic quest item from outside the instances (world bosses' dragon heads and the like)
# aren't something to point a player at. Epic crafting materials (Nexus Crystals) don't count.
instance_items = set(drops_of)


def era_of(qid, depth=0, seen=None):
    """A quest's (first stage, stage it goes away at): its own, or the chain's before it."""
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
gstarters = collections.defaultdict(list)
for r in R("gameobject_queststarter"):
    gstarters[r["quest"]].append(r["id"])


def chain_start(qid, races=0):
    """The first quest of a quest's chain for a faction (races: its race mask, 0 for either), and how many
    quests the chain has up to and including it."""
    classes = qaddon.get(qid, {}).get("AllowableClasses") or 0

    def fits(p):
        m = quests[p].get("AllowableRaces") or 0
        c = qaddon.get(p, {}).get("AllowableClasses") or 0
        return (not races or not m or (m & races)) and (not classes or not c or (c & classes))
    seen, cur, n = {qid}, qid, 1
    while True:
        prevs = [p for p in sorted(prev_of.get(cur, ())) if p in quests and p not in seen and fits(p)]
        if not prevs:
            return cur, n
        a = qaddon.get(cur, {})
        cur = a.get("PrevQuestID") if a.get("PrevQuestID") in prevs else prevs[0]
        seen.add(cur)
        n += 1
        if n > 40:
            return cur, n


def giver_info(qid):
    """How many quest givers start a quest, and whether they're all trainers (a class quest from any trainer)."""
    cs = qstarters.get(qid, [])
    trainer = bool(cs) and all(((ctpl.get(c) or {}).get("npcflag") or 0) & 16 for c in cs)
    return len(cs) + len(gstarters.get(qid, [])), trainer


def needs_world_epic(q, depth=0):
    for ri in [q.get("RequiredItemId%d" % i) for i in range(1, 7)] + [q.get("StartItem")]:
        it = items.get(ri or 0)
        if it and it["Quality"] >= 4 and it["class"] == 12 and ri not in instance_items:
            return True
    if depth < 6:
        for p in prev_of.get(q["ID"], ()):
            if p in quests and needs_world_epic(quests[p], depth + 1):
                return True
    # a quest an item starts: that item's own quest chain
    return False


# Legendary-class quest chains whose epic quest items are made along the way or drop in a raid, rather than a
# world boss's: Quel'Serrar (Foror's Compendium, its blade tempered in Onyxia's breath) and Thunderfury (the
# Bindings of the Windseeker from Garr and Baron Geddon). Each is that raid's step.
# ... and the hunter's Rhok'delar chain (the Ancient Petrified Leaf from Molten Core's cache, the sinew from Onyxia).
RAID_CHAINS = {7509: 249, 7787: 409, 7635: 249, 7636: 409}
# Quests the database leaves open to every class whose script lets one class only: Atiesh's four last quests
# (priest, druid, mage, warlock).
QUEST_CLASSES = {9257: 16, 9269: 1024, 9270: 128, 9271: 256}
# Rewards a script hands out when the quest's items are turned in, not the quest itself: Rhok'delar for the
# enchanted sinew (and the stave), Lok'delar for the stave.
SCRIPTED_REWARDS = {7635: [18713], 7636: [18715]}

for q in quests.values():
    if not quest_ok(q) or (needs_world_epic(q) and q["ID"] not in RAID_CHAINS):
        continue
    rewards = [(q.get("RewardItem%d" % i) or 0) for i in range(1, 5)] + [(q.get("RewardChoiceItemID%d" % i) or 0) for i in range(1, 7)]
    rewards = [x for x in rewards + SCRIPTED_REWARDS.get(q["ID"], []) if x and wanted(x)]
    if not rewards:
        continue
    title = q.get("LogTitle") or ""
    if q["ID"] in SKIP_QUESTS or (q.get("QuestSortID") or 0) in (-364, -25, 3277, 3358):
        continue  # world events, the Darkmoon Faire, battlegrounds (Alterac Valley's quests are in: Bloodseeker)
    # placeholder markers as whole words ("NYI" inside "Unyielding", "old" ending "Gold" don't count)
    if re.search(r"\bUNUSED\b|\bNYI\b|\[PH\]|<TXT>|<TEST>|\bDEPRECATED\b|\bOLD\b", title, re.I) or not title:
        continue
    via, stage = quest_via(q["ID"])
    if title not in SET2_TITLES and in_set2(q["ID"]):
        via, stage = None, 0  # (every class's quest: only some classes' pieces, handed in before it, drop in a raid)
    if q["ID"] in RAID_CHAINS:
        via = RAID_CHAINS[q["ID"]]
        stage = max(stage, INSTANCES[via][3])
    if via is None and (q.get("QuestSortID") or 0) in QUEST_ZONE:
        via = QUEST_ZONE[q["QuestSortID"]]
        stage = max(stage, INSTANCES[via][3])
    if (q.get("QuestSortID") or 0) == SILITHUS:
        stage = max(stage, 4)
    a = qaddon.get(q["ID"], {})
    for f in (q.get("RequiredFactionId1"), q.get("RequiredFactionId2"), a.get("RequiredMinRepFaction")):
        if f in FACTION_STAGE:
            stage = max(stage, FACTION_STAGE[f])
    era = era_of(q["ID"])
    end = 255
    if era:
        stage, end = max(stage, era[0]), era[1]
    if end <= 8 and end <= stage:
        continue
    for it in rewards:
        chains = {}
        for side, mask in (("A", ALLIANCE), ("H", HORDE)):
            start, steps = chain_start(q["ID"], mask)
            givers, trainer = giver_info(start)
            chains[side] = (start, quests[start].get("LogTitle") or "", givers, 1 if trainer else 0, steps)
        need = max(quest_min_level(q), min(quest_min_level(quests[chains["A"][0]]), quest_min_level(quests[chains["H"][0]])))
        # the classes that can do it: the quest's own, or its chain's first quest's (a class quest chain)
        classes = a.get("AllowableClasses", 0) or QUEST_CLASSES.get(q["ID"], 0)
        for side in ("A", "H") if not in_set2(q["ID"]) else ():  # (every class has its own start of that one)
            classes = classes or (qaddon.get(chains[side][0], {}).get("AllowableClasses", 0) or 0)
        # a quest that needs something skinned: only for skinners
        prof = None
        for ri in [q.get("RequiredItemId%d" % i) for i in range(1, 7)]:
            if ri in skin_need:
                prof = [393, skin_need[ri]]
        sources[it].append({"k": "Q", "q": q["ID"], "n": (q.get("LogTitle") or ""), "lvl": (q.get("QuestLevel") or 0), "i": via, "st": stage, "prof": prof,
                            "need": need, "chains": chains, # (a dungeon set's blue pieces aren't raid tokens: gen.py's set2)
                            "tokens": sorted(quest_tokens(q["ID"])) if via in RAIDS and not in_set2(q["ID"]) else [],
                            "races": (q.get("AllowableRaces") or 0), "classes": classes, "end": end,
                            "hard": q["ID"] in RAID_CHAINS, "bg": (q.get("QuestSortID") or 0) == 2597})

# ---------------------------------------------------------------- vendors (Eastern Kingdoms / Kalimdor only)
# Only spawns you can see in Classic: mod-individual-progression shows some only from The Burning Crusade or Wrath
# on (their spawn's or template's script, npc_ipp_tbc..., npc_ipp_wotlk...), such as the honor quartermasters in
# Orgrimmar's and Stormwind's officers' halls, which stand where Classic's reagent and food vendors do.
def classic_spawn(r):
    sn = r.get("ScriptName") or ctpl.get(r["id1"], {}).get("ScriptName") or ""
    return not (sn.startswith("npc_ipp_tbc") or sn.startswith("npc_ipp_wotlk"))
continent = collections.defaultdict(set)
for r in R("creature"):
    if classic_spawn(r):
        continent[r["id1"]].add(r["map"])
for r in R("npc_vendor"):
    it, e = r["item"], r["entry"]
    if not wanted(it) or r.get("ExtendedCost"):
        continue
    if not (continent.get(e, set()) & {0, 1}) or e in EVENT_ONLY:
        continue
    x = items[it]
    if x["requiredhonorrank"]:
        continue
    c = ctpl.get(e, {})
    sources[it].append({"k": "V", "n": c.get("name", "?"), "sub": c.get("subname") or "", "price": x["BuyPrice"],
                        "rep": x["RequiredReputationFaction"], "rank": x["RequiredReputationRank"],
                        "st": FACTION_STAGE.get(x["RequiredReputationFaction"], 0)})

# ---------------------------------------------------------------- PvP vendors (honor, PvP rank, battleground reputation)
# Gear bought with honor: Alterac Valley's and the other battlegrounds' quartermasters (with that side's reputation,
# from the item or, for Alterac Valley, the vendor's conditions) and the PvP rank gear mod-individual-progression
# sells again (each item needing the rank: 5 is Private, 18 Grand Marshal). One per item and reputation: the
# cheapest, so a side's two quartermasters count once.
XCOST, _, _ = dbc_load(os.path.join(BUILD, "dbc", "ItemExtendedCost.dbc"))
# the vendor's side (the faction template's group: 2 Alliance, 4 Horde), as the rank gear isn't race-limited itself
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
    # the stage it's sold from, or (not having done that stage) until: the Classic rank sets give way to the
    # revamped ones with Ahn'Qiraj
    v = r.get("ConditionValue1") or 0
    if r.get("ConditionTypeOrReference") == 8 and 66001 <= v <= 66018:
        if r.get("NegativeCondition"):
            vend_era[key][1] = v - 66000
        else:
            vend_era[key][0] = max(vend_era[key][0], v - 66000)
_pvp = {}
for r in R("npc_vendor"):
    it, e, xc = r["item"], r["entry"], r.get("ExtendedCost") or 0
    x = items.get(it)
    if not x or not wanted(it) or e in EVENT_ONLY or not (continent.get(e, set()) & {0, 1, 30}):
        continue
    cost = XCOST.get(xc)
    honor = cost[1] if cost else 0
    if not honor and not x["requiredhonorrank"]:
        continue
    rep, rlvl = vend_rep.get((e, it), (x["RequiredReputationFaction"] or 0, x["RequiredReputationRank"] or 0))
    st, end = vend_era[(e, it)] if (e, it) in vend_era else (0, 0)
    c = ctpl.get(e, {})
    side = vendor_side(c)
    key = (it, rep, side)
    if key in _pvp and (_pvp[key]["honor"], -_pvp[key]["rank"]) <= (honor, -rlvl):
        continue
    _pvp[key] = {"k": "P", "n": c.get("name", "?"), "sub": c.get("subname") or "", "honor": honor,
                 "prank": x["requiredhonorrank"] or 0, "rep": rep, "rank": rlvl, "st": st, "end": end,
                 "side": side}
for (it, rep, side), src in sorted(_pvp.items()):
    sources[it].append(src)

# ---------------------------------------------------------------- crafted (the extras: consumables, kits, profession gear)
for i in sorted(EXTRA):
    for skill, rank, sid, recipe in crafts.made_by(i):
        if rank <= CLASSIC_CAP:
            sources[i].append({"k": "X", "skill": skill, "rank": rank, "spell": sid, "recipe": recipe})

# ---------------------------------------------------------------- world drops (hand-picked items only)
# A hand-picked item with no other way to get it: the creatures out in the world that drop it, their level
# range and the best chance (however rare: a 1 in 5,000 drop is still worth knowing about).
_fullloot = {}
for i in sorted(curated_ids):
    if sources.get(i):
        continue
    # Rare spawns (Dire Maul's Circle of Blood: Skarr the Unbreakable) are counted apart: one kill now and then
    # at a much better chance, named on their own, while the chance and how hard it is come from the rest.
    best, lo, hi = 0.0, 99, 0
    rare, rbest = [], 0.0
    for e, mset in _world.items():
        c = ctpl.get(e)
        if not c or not c["lootid"] or not (mset & {0, 1}) or e in EVENT_ONLY:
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

# ---------------------------------------------------------------- raid trash (hand-picked items only)
# A hand-picked item still with no way to get it that raid trash drops (Nightslayer Bracelets in Molten Core,
# Neretzek in Ahn'Qiraj): the raid where it's likeliest, and the chance per kill there.
for i in sorted(curated_ids):
    if sources.get(i):
        continue
    best = {}
    for e, mset in _world.items():
        c = ctpl.get(e)
        if not c or not c["lootid"] or c["rank"] not in (0, 1) or e in EVENT_ONLY:
            continue
        raids = mset & RAIDS
        if not raids:
            continue
        if c["lootid"] not in _fullloot:
            _fullloot[c["lootid"]] = resolve(CLT.get(c["lootid"], []))
        ch = _fullloot[c["lootid"]].get(i, 0)
        for m in raids:
            if ch > best.get(m, 0):
                best[m] = ch
    if best:
        m = max(best, key=lambda k: best[k])
        sources[i].append({"k": "T", "i": m, "c": round(best[m], 5), "st": INSTANCES[m][3],
                           "boe": items[i]["bonding"] == 2})

# ---------------------------------------------------------------- the dungeon set upgrades (Dungeon Set 2)
# blue piece: { its upgrade, class, which of the four trade-ins, the quests (both factions'), what goes in with it },
# and every quest of the chain that gives gear: they open together (AllowEarlyDungeonSet2, or stage 3)
SET2, SET2_QUESTS = {}, set()
for q in quests.values():
    if q.get("LogTitle") not in SET2_TITLES or not q.get("RewardItem1") or not quest_ok(q):
        continue
    slot = lambda i: {20: 5}.get(items[i]["InventoryType"], items[i]["InventoryType"])
    blue = {slot(i): i for i in (q.get("RequiredItemId%d" % k) for k in range(1, 7)) if i and items[i]["InventoryType"]}
    better = {slot(i): i for i in (q.get("RewardItem%d" % k) for k in range(1, 5)) if i}
    assert set(blue) == set(better), q["ID"]
    for sl, i in blue.items():
        e = SET2.setdefault(i, {"up": better[sl], "class": qaddon[q["ID"]]["AllowableClasses"],
                                "step": SET2_TITLES.index(q["LogTitle"]) + 1, "quests": [],
                                "with": sorted(x for x in blue.values() if x != i)})
        assert e["up"] == better[sl]
        e["quests"].append(q["ID"])


for ss in sources.values():
    SET2_QUESTS |= {s["q"] for s in ss if s["k"] == "Q" and in_set2(s["q"])}

pickle.dump({"sources": dict(sources), "instances": INSTANCES, "extra": sorted(EXTRA), "set2": SET2,
             "set2_quests": sorted(SET2_QUESTS), "set2_titles": SET2_TITLES}, open(os.path.join(BUILD, "sources.pkl"), "wb"))
print("items with sources:", len(sources))
cnt = collections.Counter(s["k"] for v in sources.values() for s in v)
print(cnt)
