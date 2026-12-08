"""Builds The Burning Crusade's gear data for JournalGearGuide from the realm's world DB (db.pkl from sqlload.py):
build/sources_tbc.pkl, for gen.py tbc. The Classic data is extract.py's; this one follows the same shapes, with
heroic dungeons, Badge of Justice and token vendors, and the arena seasons on top."""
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

# ---------------------------------------------------------------- instances (The Burning Crusade)
# key: map id; a dungeon's heroic is HEROIC + map. stage: the progression stage that opens it. Outland and its
# instances open at stage 8 (mod-individual-progression lets no one through the Dark Portal before), Sun's Reach and
# Magisters' Terrace at 12. Zul'Aman's stage is a realm setting (RequiredZulAmanProgression): 9 here, and the
# Journal's server data moves it later on a realm that has it later.
HEROIC = 10000
INSTANCES = {
    543: ("Hellfire Ramparts", False, 5, 8, 60), 542: ("The Blood Furnace", False, 5, 8, 61),
    547: ("The Slave Pens", False, 5, 8, 62), 546: ("The Underbog", False, 5, 8, 63),
    557: ("Mana-Tombs", False, 5, 8, 64), 558: ("Auchenai Crypts", False, 5, 8, 65),
    560: ("Old Hillsbrad Foothills", False, 5, 8, 66), 556: ("Sethekk Halls", False, 5, 8, 67),
    545: ("The Steamvault", False, 5, 8, 68), 555: ("Shadow Labyrinth", False, 5, 8, 69),
    540: ("The Shattered Halls", False, 5, 8, 69), 269: ("The Black Morass", False, 5, 8, 70),
    553: ("The Botanica", False, 5, 8, 70), 554: ("The Mechanar", False, 5, 8, 70), 552: ("The Arcatraz", False, 5, 8, 70),
    585: ("Magisters' Terrace", False, 5, 12, 70),
    532: ("Karazhan", True, 10, 8, 70), 565: ("Gruul's Lair", True, 25, 8, 70), 544: ("Magtheridon's Lair", True, 25, 8, 70),
    548: ("Serpentshrine Cavern", True, 25, 9, 70), 550: ("Tempest Keep", True, 25, 9, 70), 568: ("Zul'Aman", True, 10, 9, 70),
    534: ("Hyjal Summit", True, 25, 10, 70), 564: ("Black Temple", True, 25, 10, 70), 580: ("Sunwell Plateau", True, 25, 12, 70),
}
DUNGEONS = [k for k, v in INSTANCES.items() if not v[1]]
# Heroic: the key it needs (Alliance's, Horde's) and the quest; the keys need Revered with their faction
# (mod-individual-progression's change, Honored in AzerothCore). Magisters' Terrace needs only its quest.
HEROIC_KEYS = {543: (30622, 30637), 542: (30622, 30637), 540: (30622, 30637), 547: (30623, 30623), 546: (30623, 30623),
               545: (30623, 30623), 557: (30633, 30633), 558: (30633, 30633), 556: (30633, 30633), 555: (30633, 30633),
               560: (30635, 30635), 269: (30635, 30635), 554: (30634, 30634), 553: (30634, 30634), 552: (30634, 30634),
               585: (0, 0)}
HEROIC_QUEST = {560: 10277, 269: 10285, 585: 11492}
for m in DUNGEONS:
    name, _, players, stage, _ = INSTANCES[m]
    INSTANCES[HEROIC + m] = (name + " (Heroic)", False, players, stage, 70)
RAIDS = {k for k, v in INSTANCES.items() if v[1]}


def map_of(key):
    return key - HEROIC if key > HEROIC else key


# Bosses a script brings in rather than the realm spawning them: (entry, instance). Karazhan's Opera is one of
# three plays a week: each play's loot counts a third.
SUMMONED = {16152: 532, 17533: 532, 17534: 532, 17521: 532, 18168: 532, 21217: 548,
            17767: 534, 17808: 534, 17888: 534, 17842: 534, 23420: 564,
            24892: 580, 25038: 580, 25840: 580, 25315: 580,
            17879: 269, 17880: 269, 17881: 269, 17848: 560, 17862: 560, 18096: 560, 20912: 552, 17537: 543, 17536: 543, 18478: 558}
# Summoned in a heroic only: Yor, from the stasis chamber in Mana-Tombs.
SUMMONED_HEROIC = {22930: 557}
OPERA = {17533: "Romulo and Julianne", 17534: "Romulo and Julianne", 17521: "The Big Bad Wolf", 18168: "The Crone"}
# Chests a script spawns when the encounter ends: Karazhan's Chess Event.
SCRIPT_CHESTS = {185119: 532}

# Creatures that only spawn during a world event: their loot isn't there to get the rest of the time.
event_guids = {r["guid"] for r in R("game_event_creature") if (r.get("eventEntry") or 0) > 0}
_spawns = collections.defaultdict(list)
for r in R("creature"):
    _spawns[r["id1"]].append(r["guid"] in event_guids)
EVENT_ONLY = {e for e, ev in _spawns.items() if ev and all(ev)}

# creature -> instance keys it's in (normal, heroic: by its spawn mask)
cmaps = collections.defaultdict(set)
for r in R("creature"):
    m = r["map"]
    if m in INSTANCES and r["id1"] not in EVENT_ONLY:
        # (the loaded rows carry no spawn mask: a dungeon's spawns are in both its normal and heroic)
        mask = r.get("spawnMask") or 3
        if INSTANCES[m][1]:
            cmaps[r["id1"]].add(m)
            continue
        if mask & 1:
            cmaps[r["id1"]].add(m)
        if mask & 2:
            cmaps[r["id1"]].add(HEROIC + m)
for e, m in SUMMONED.items():
    cmaps[e].add(m)
    if m in DUNGEONS:
        cmaps[e].add(HEROIC + m)
for e, m in SUMMONED_HEROIC.items():
    cmaps[e].add(HEROIC + m)
gmaps = collections.defaultdict(set)
for r in R("gameobject"):
    m = r["map"]
    if m in INSTANCES:
        mask = r.get("spawnMask") or 3
        if INSTANCES[m][1] or mask & 1:
            gmaps[r["id"]].add(m)
        if not INSTANCES[m][1] and mask & 2:
            gmaps[r["id"]].add(HEROIC + m)
for e, m in SCRIPT_CHESTS.items():
    if e in gtpl:
        gmaps[e].add(m)

# ---------------------------------------------------------------- loot (as extract.py)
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


def loot_of(e, heroic):
    """A creature's loot template id: its heroic version's in a heroic."""
    c = ctpl.get(e) or {}
    if heroic and c.get("difficulty_entry_1"):
        return (ctpl.get(c["difficulty_entry_1"]) or {}).get("lootid") or 0
    return c.get("lootid") or 0


# ---------------------------------------------------------------- which items
EQUIP = {1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22, 23, 25, 26, 28}
TBC_ID = 23728   # the first item of The Burning Crusade
TBC_LEVEL = (58, 70)
TBC_ILVL = (80, 164)


def tbc_item(e):
    """The Burning Crusade's: its ids, and the gear its crafting skills (past 300) make with ids before them
    (Frozen Shadoweave, Primal Mooncloth, Spellfire, Eternium Runed Blade)."""
    return e >= TBC_ID or any(300 < rank <= TBC_CAP for _, rank, _, _ in crafts.made_by(e))


def tbc_gear(e):
    it = items.get(e)
    return (it is not None and it["InventoryType"] in EQUIP and it["Quality"] >= 2
            and TBC_ILVL[0] <= it["ItemLevel"] <= TBC_ILVL[1] and (it["RequiredLevel"] or 0) <= TBC_LEVEL[1]
            and tbc_item(e))


from crafts import Crafts
from curated_tbc import CONSUMABLES, PROFESSION_CONSUMABLES, CURATED, GEMS, consumable_options
crafts = Crafts(BUILD, R, items)
TBC_CAP = 375  # Master: The Burning Crusade's highest skill


def enchant_item(it):
    sp = crafts.spells.get(it.get("spellid_1") or 0)
    return bool(sp) and it.get("spelltrigger_1") == 0 and 53 in sp[71:74]


def profession_gear(it):
    return (it["InventoryType"] in EQUIP and (it.get("RequiredSkill") or 0) in (164, 165, 197, 202, 755) and it["Quality"] >= 2
            and TBC_ILVL[0] <= it["ItemLevel"] <= TBC_ILVL[1] and (it["RequiredLevel"] or 0) <= 70)


WRATH_GEMS = 36000  # Wrath's gems (the Dragon's Eyes need only skill 350 here) start past this id


def gem(it):
    """A gem The Burning Crusade's sockets take (not Wrath's: those need level 71 or skill past 375)."""
    return (it["class"] == 3 and (it.get("GemProperties") or 0) and it["Quality"] >= 2 and 23000 <= it["entry"] < WRATH_GEMS
            and (it["RequiredLevel"] or 0) <= 70 and (it.get("RequiredSkillRank") or 0) <= TBC_CAP and it["ItemLevel"] <= 100)


consumable_names = {o[0] for lst in list(CONSUMABLES.values()) + list(PROFESSION_CONSUMABLES.values())
                    for e in lst for o in consumable_options(e)}
curated_names = {e if isinstance(e, str) else e[0] for lst in CURATED.values() for e in lst}
gem_names = {o[0] for g in GEMS.values() for lst in g.values() for e in lst for o in consumable_options(e)}
curated_ids = {i for i, it in items.items() if (it["name"] in curated_names or i in curated_names)
               and it["InventoryType"] in EQUIP and tbc_item(i)}
# (the hand-picked consumables and gems by name: some of The Burning Crusade's have ids below its first gear)
EXTRA = {i for i, it in items.items() if not it["name"].startswith(("Monster", "Test", "Deprecated"))
         and ((i >= TBC_ID and (enchant_item(it) or profession_gear(it) or gem(it)))
              or it["name"] in consumable_names or it["name"] in gem_names)} | curated_ids
# (and the recipes for crafted gear: where a pattern's sold says when and for which reputation it opens)
_crafted_gear = [i for i in items if tbc_gear(i)]
for sid, ench in [(sid, e) for e, sids in crafts.enchants.items() for sid in sids] + [(sid, None) for i in list(EXTRA) + _crafted_gear for sid in crafts.creates.get(i, [])]:
    if sid in crafts.recipe and (crafts.rank(sid) or 0) <= TBC_CAP:
        EXTRA.add(crafts.recipe[sid])


def wanted(e):
    return tbc_gear(e) or e in EXTRA


sources = collections.defaultdict(list)   # item -> [source]
drops_of = collections.defaultdict(dict)  # item -> {inst: chance} for token detection (any item)
boss_of = collections.defaultdict(dict)   # item -> {inst: boss name} (the likeliest)

for e, keys in cmaps.items():
    c = ctpl.get(e)
    if not c:
        continue
    for ik in keys:
        heroic = ik > HEROIC
        lid = loot_of(e, heroic)
        if not lid:
            continue
        loot = resolve(CLT.get(lid, []))
        third = e in OPERA
        name = OPERA.get(e, c["name"])
        for it, ch in resolve(CLT.get(lid, []), quest=True).items():
            ch = ch / 3 if third else ch
            if ch >= 0.004 and ch > drops_of[it].get(ik, 0):
                drops_of[it][ik] = ch
                boss_of[it][ik] = name
        for it, ch in loot.items():
            ch = ch / 3 if third else ch
            if ch < 0.004 or not wanted(it):
                continue
            sources[it].append({"k": "D", "i": ik, "n": name + (" (Opera, one play in three)" if third else ""),
                                "c": round(ch, 4), "rank": c["rank"], "sum": e in SUMMONED or e in SUMMONED_HEROIC})

for e, keys in gmaps.items():
    g = gtpl.get(e)
    if not g or g["type"] != 3 or not g["Data1"]:
        continue
    loot = resolve(GLT.get(g["Data1"], []))
    for ik in keys:
        for it, ch in loot.items():
            if ch < 0.004:
                continue
            if ch > drops_of[it].get(ik, 0):
                drops_of[it][ik] = ch
                boss_of[it][ik] = g["name"]
            if wanted(it):
                sources[it].append({"k": "C", "i": ik, "n": g["name"], "c": round(ch, 4)})

# World bosses: Doom Lord Kazzak and Doomwalker, out in Outland for a 25-player raid.
WORLD_BOSSES = {18728: ("Hellfire Peninsula", 8), 17711: ("Shadowmoon Valley", 8)}
for e, (zone, st) in WORLD_BOSSES.items():
    c = ctpl.get(e)
    if not c or not c["lootid"]:
        continue
    for it, ch in resolve(CLT.get(c["lootid"], [])).items():
        if ch >= 0.05 and wanted(it):
            sources[it].append({"k": "B", "n": c["name"], "z": zone, "c": round(ch, 4), "st": st})

# ---------------------------------------------------------------- quests
AREAS, _, _ = dbc_load(os.path.join(BUILD, "dbc", "AreaTable.dbc"))
OUTLAND = 530
QUEL_DANAS = 4080          # Isle of Quel'Danas: Sun's Reach opens at stage 12
QUEST_ZONE = {z: m for z, a in AREAS.items() for m in INSTANCES if a[1] == m and a[2] == 0}
QUEST_ZONE[2562] = 532     # Karazhan's door, in Deadwind Pass: the Violet Eye's quests
CAVERNS_OF_TIME = 1941     # in Tanaris: the Scale of the Sands' rings (their reputation sets the stage)
# Reputations whose content opens later: the Ashtongue Deathsworn and the Scale of the Sands (Black Temple, Hyjal),
# the Shattered Sun Offensive (Sun's Reach).
FACTION_STAGE = {1012: 10, 990: 10, 1077: 12}
qstarters = collections.defaultdict(list)
for r in R("creature_queststarter"):
    qstarters[r["quest"]].append(r["id"])
gstarters = collections.defaultdict(list)
for r in R("gameobject_queststarter"):
    gstarters[r["quest"]].append(r["id"])
spawn_maps = collections.defaultdict(set)
for r in R("creature"):
    spawn_maps[r["id1"]].add(r["map"])


isle_givers = {r["id1"] for r in R("creature") if r["map"] == OUTLAND and (r.get("position_x") or 0) > 11000}


def tbc_quest(q):
    """Outland's and its instances' quests, and the Isle of Quel'Danas'; not Wrath's (Northrend, 571)."""
    zone = q.get("QuestSortID") or 0
    # a quest at -1 takes your level (Vanquish the Raven God): its minimum level stands in
    level = q.get("QuestLevel") or 0
    if level == -1:
        level = q.get("MinLevel") or 0
    if (q.get("MinLevel") or 0) > 70 or level > 73 or level < 58:
        return False
    if zone > 0 and zone in AREAS:
        return AREAS[zone][1] == OUTLAND or zone in QUEST_ZONE or zone == CAVERNS_OF_TIME
    maps = set()
    for c in qstarters.get(q["ID"], []):
        maps |= spawn_maps.get(c, set())
    return bool(maps) and maps <= {OUTLAND} | set(INSTANCES)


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
    if not c or not c["lootid"] or OUTLAND not in maps:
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
ERA_SCRIPTS = {"npc_ipp_pre_tbc": (0, 8), "gobject_ipp_pre_tbc": (0, 8), "npc_ipp_tbc": (8, 255), "gobject_ipp_tbc": (8, 255),
               "npc_ipp_tbc_pvp": (8, 13), "npc_ipp_tbc_pre_t3": (8, 10), "npc_ipp_tbc_t3": (10, 255),
               "npc_ipp_tbc_pre_t4": (8, 12), "npc_ipp_tbc_t4": (12, 255), "npc_ipp_za": (9, 255),
               "npc_ipp_pre_wotlk": (0, 13), "gobject_ipp_pre_wotlk": (0, 13),
               # Anwehu, Shattrath's Sunwell-era badge vendor: there once you've done the Isle's "Making Ready"
               "npc_ioq_making_ready": (12, 255)}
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
    if not tbc_quest(q):
        continue
    rewards = [(q.get("RewardItem%d" % i) or 0) for i in range(1, 5)] + [(q.get("RewardChoiceItemID%d" % i) or 0) for i in range(1, 7)]
    rewards = [x for x in rewards if x and wanted(x)]
    if not rewards:
        continue
    title = q.get("LogTitle") or ""
    if (q.get("QuestSortID") or 0) in (-364, -25, 3277, 3358, 3820):
        continue  # world events, battlegrounds
    if re.search(r"\bUNUSED\b|\bNYI\b|\[PH\]|<TXT>|<TEST>|\bDEPRECATED\b|\bOLD\b", title, re.I) or not title:
        continue
    via, stage = quest_via(q["ID"])
    zone = q.get("QuestSortID") or 0
    if zone in (2562, CAVERNS_OF_TIME) and title.endswith(" No More"):
        continue  # the Violet Eye's and the Scale of the Sands' path switches: each path's own quest gives its ring
    if via is None and zone in QUEST_ZONE:
        via = QUEST_ZONE[zone]
    if via is not None:
        stage = max(stage, INSTANCES[via][3])
    stage = max(stage, 8, 12 if zone == QUEL_DANAS or any(c in isle_givers for c in qstarters.get(q["ID"], [])) else 0)
    a = qaddon.get(q["ID"], {})
    rep, rlvl = 0, 0
    for f in (q.get("RequiredFactionId1"), q.get("RequiredFactionId2"), a.get("RequiredMinRepFaction")):
        if f in FACTION_STAGE:
            stage = max(stage, FACTION_STAGE[f])
    if a.get("RequiredMinRepFaction"):
        rep, rlvl = a["RequiredMinRepFaction"], {3000: 5, 9000: 6, 21000: 7}.get(a.get("RequiredMinRepValue") or 0, 0)
    if q.get("RequiredFactionId1") and q.get("RequiredFactionValue1"):
        # the standing it takes to hand in (the add-on's value is the one to be offered it)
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

# The Darkmoon Faire's decks (Blessings, Storms, Furies, Lunacy): a deck starts its own quest, handed in at the Faire
# for its trinket. Its eight cards: the Ace from dungeon bosses, the rest from Outland's mobs (rarely: the Auction
# House is the usual way). Hard, and only while the Faire's in town (the add-on reads when from the Calendar).
DARKMOON_DECKS = (10938, 10939, 10940, 10941)
for qid in DARKMOON_DECKS:
    q = quests.get(qid)
    if not q:
        continue
    title = q.get("LogTitle") or ""
    for it in [(q.get("RewardItem%d" % i) or 0) for i in range(1, 5)]:
        if not it or not wanted(it):
            continue
        chain = (qid, title, 0, 0, 1)
        sources[it].append({"k": "Q", "q": qid, "n": title, "lvl": (q.get("QuestLevel") or 0), "i": None, "st": 8,
                            "prof": None, "need": max(quest_min_level(q), items[it].get("RequiredLevel") or 0),
                            "chains": {"A": chain, "H": chain}, "tokens": [], "races": 0, "classes": 0, "end": 255,
                            "hard": False, "bg": False, "faire": True, "rep": 0, "rlvl": 0})

# ---------------------------------------------------------------- vendors
# Spawns as The Burning Crusade has them: not those mod-individual-progression shows only before it (npc_ipp_pre_tbc)
# or from Wrath on (npc_ipp_wotlk...). The era scripts above say from when to when a vendor's there; an arena
# season's vendors (npc_ipp_tbc_S1-S4) are there in the season the realm runs (IndividualProgression.TBC.ArenaSeason).
ARENA_SCRIPTS = {"npc_ipp_tbc_S1": 1, "npc_ipp_tbc_S2": 2, "npc_ipp_tbc_S3": 3, "npc_ipp_tbc_S4": 4}


def script_of(r):
    return r.get("ScriptName") or ctpl.get(r["id1"], {}).get("ScriptName") or ""


# The Isle of Quel'Danas (Sun's Reach, stage 12): the far east of Outland's map, past Eversong Woods.
ISLE_X = 11000


def on_isle(r):
    return r["map"] == OUTLAND and (r.get("position_x") or 0) > ISLE_X


vendor_maps, vendor_era, vendor_season = collections.defaultdict(set), {}, {}
for r in R("creature"):
    sn = script_of(r)
    if sn.startswith(("npc_ipp_pre_tbc", "npc_ipp_wotlk")):
        continue
    vendor_maps[r["id1"]].add(r["map"])
    if on_isle(r):
        vendor_era[r["id1"]] = (12, 255)
        continue
    if sn in ARENA_SCRIPTS:
        vendor_season[r["id1"]] = ARENA_SCRIPTS[sn]
        vendor_era[r["id1"]] = (8, 13)
    elif sn in ERA_SCRIPTS:
        vendor_era[r["id1"]] = ERA_SCRIPTS[sn]

XCOST, _, _ = dbc_load(os.path.join(BUILD, "dbc", "ItemExtendedCost.dbc"))
FTPL, _, _ = dbc_load(os.path.join(BUILD, "dbc", "FactionTemplate.dbc"))
BADGE = 29434  # Badge of Justice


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
    if not x or not wanted(it) or e in EVENT_ONLY or not (vendor_maps.get(e, set()) & ({0, 1, OUTLAND} | set(INSTANCES))):
        continue
    c = ctpl.get(e, {})
    era = vendor_era.get(e, (8, 255))
    cond = vend_era.get((e, it))
    st = max(8, era[0], cond[0] if cond else 0)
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
    # a raid's token (Helm of the Fallen Champion): the item is that raid's drop
    raid_tokens = [(i, n) for i, n in paid if i != BADGE and any(k in RAIDS for k in drops_of.get(i, {}))]
    if raid_tokens:
        tk = raid_tokens[0][0]
        tokens[tk].add(it)
        for ik, ch in drops_of[tk].items():
            if ik in RAIDS:
                sources[it].append({"k": "D", "i": ik, "n": boss_of[tk].get(ik, "?") + " (" + items[tk]["name"] + ")",
                                    "c": round(ch, 4), "rank": 3, "sum": False})
        continue
    if honor or arena:
        side = vendor_side(c)
        key = (it, rep, side, vendor_season.get(e, 0))
        src = {"k": "P", "n": name, "sub": sub, "honor": honor, "prank": 0, "rep": rep, "rank": rlvl, "st": st,
               "end": 0 if end == 255 else end, "side": side, "arena": arena, "rating": rating,
               "season": vendor_season.get(e, 0), "marks": sum(n for i, n in paid)}
        if key not in _best or (_best[key]["honor"], _best[key]["arena"]) > (honor, arena):
            _best[key] = src
        continue
    if paid and all(i == BADGE for i, n in paid):
        sources[it].append({"k": "V", "n": name, "sub": sub, "price": x["BuyPrice"] if not xc else 0, "rep": rep, "rank": rlvl,
                            "st": st, "badges": sum(n for i, n in paid), "side": vendor_side(c)})
for key, src in sorted(_best.items()):
    sources[key[0]].append(src)

# ---------------------------------------------------------------- crafted
for i in sorted(EXTRA | {i for i in items if tbc_gear(i)}):
    for skill, rank, sid, recipe in crafts.made_by(i):
        if rank <= TBC_CAP:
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
        if not c or not c["lootid"] or OUTLAND not in mset or e in EVENT_ONLY:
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
# raid trash: the hand-picked items', and the recipes' (Sunwell Plateau's patterns: when a craft opens)
for i in sorted(curated_ids | {r for r in EXTRA if items[r]["class"] == 9}):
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

instances = {k: v for k, v in INSTANCES.items()}
heroic = {HEROIC + m: {"keys": HEROIC_KEYS[m], "quest": HEROIC_QUEST.get(m, 0)} for m in DUNGEONS}
pickle.dump({"sources": dict(sources), "instances": instances, "heroic": heroic, "extra": sorted(EXTRA),
             "tokens": {k: sorted(v) for k, v in tokens.items()}},
            open(os.path.join(BUILD, "sources_tbc.pkl"), "wb"))
print("items with sources:", len(sources))
cnt = collections.Counter(s["k"] for v in sources.values() for s in v)
print(cnt)
