"""Writes JournalGearGuide's Classic data (Data.lua) and spec profiles (Profiles.lua); with "tbc", The Burning
Crusade's data instead (DataTBC.lua, from extract_tbc.py's sources_tbc.pkl and curated_tbc.py); with "wotlk", Wrath
of the Lich King's (DataWotLK.lua, from extract_wotlk.py's sources_wotlk.pkl and curated_wotlk.py)."""
import os
HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.environ.get("GEARBIS_BUILD", os.path.join(HERE, "build"))
import pickle, sys, collections, math
sys.path.insert(0, HERE)
from sqlload import Table  # noqa
from profiles import PROFILES, BY_TREE, BY_TREE_PHASE, CLASS_BIT, WEAPON_SKILL, ARMOR_SKILL
ERA = (sys.argv[1:2] or ["classic"])[0]
assert ERA in ("classic", "tbc", "wotlk"), ERA
# TBC: a later expansion's file (The Burning Crusade's or Wrath's), merged into Classic's tables; WOTLK: Wrath's own
TBC, WOTLK = ERA != "classic", ERA == "wotlk"
SFX = "WotLK" if WOTLK else "TBC"   # its own tables' suffix (itemsTBC, itemsWotLK, ...)
if WOTLK:
    from curated_wotlk import CURATED, CRAFTED, CURATED_NOTES, BOSS_NOTES
elif TBC:
    from curated_tbc import CURATED, CRAFTED, CURATED_NOTES, BOSS_NOTES
else:
    from curated import CURATED, CRAFTED, CURATED_NOTES, BOSS_NOTES
from crafts import PROFESSIONS
# The highest item level a list takes, and below which an item's too weak to keep
MAX_ILVL, MIN_ILVL = (284, 130) if WOTLK else ((164, 80) if TBC else (92, 50))

db = pickle.load(open(os.path.join(BUILD, "db.pkl"), "rb"))
SRC = pickle.load(open(os.path.join(BUILD, {"classic": "sources.pkl", "tbc": "sources_tbc.pkl", "wotlk": "sources_wotlk.pkl"}[ERA]), "rb"))
items = {r["entry"]: r for r in db["item_template"].rows}
sources, INSTANCES = SRC["sources"], SRC["instances"]
byname = collections.defaultdict(list)
for r in items.values():
    byname[r["name"]].append(r["entry"])

STAT = {3: "agi", 4: "str", 5: "int", 6: "spi", 7: "sta", 12: "def", 13: "dodge", 14: "parry", 15: "block",
        16: "mhit", 17: "mhit", 18: "shit", 19: "mcrit", 20: "mcrit", 21: "scrit", 28: "mhaste", 29: "mhaste",
        30: "shaste", 31: "hit", 32: "crit", 36: "haste", 37: "exp", 38: "ap", 39: "rap", 40: "fap", 41: "heal",
        42: "dmg", 43: "mp5", 44: "arp", 45: "sp", 47: "spen", 48: "bv"}

SLOT_OF = {1: "HEAD", 2: "NECK", 3: "SHOULDER", 16: "BACK", 5: "CHEST", 20: "CHEST", 9: "WRIST", 10: "HANDS",
           6: "WAIST", 7: "LEGS", 8: "FEET", 11: "FINGER", 12: "TRINKET", 13: "WEAPON", 17: "WEAPON", 21: "WEAPON",
           22: "WEAPON", 14: "WEAPON", 23: "WEAPON", 15: "RANGED", 25: "RANGED", 26: "RANGED", 28: "RANGED"}


from dbc import load as dbc_load, i32
SPELLS, _spell_str, _ = dbc_load(os.path.join(BUILD, "dbc", "Spell.dbc"))
SCHOOL = {2: "holy", 4: "fire", 8: "nature", 16: "frost", 32: "shadow", 64: "arcane"}
STATS5 = {0: "str", 1: "agi", 2: "sta", 3: "int", 4: "spi"}


def rating_keys(mask):
    out = []
    for bits, both, melee, spell in (((5, 6, 7), "hit", "mhit", "shit"), ((8, 9, 10), "crit", "mcrit", "scrit"),
                                     ((17, 18, 19), "haste", "mhaste", "shaste")):
        have = [b for b in bits if mask & (1 << b)]
        if len(have) == 3:
            out.append(both)
        elif have:
            out.append(spell if have == [bits[2]] else melee)
    for b, k in ((1, "def"), (2, "dodge"), (3, "parry"), (4, "block"), (23, "exp"), (24, "arp")):
        if mask & (1 << b):
            out.append(k)
    if mask & ((1 << 0) | (1 << 20) | (1 << 21) | (1 << 22)):
        out.append("wskill")
    return out


def spell_stats(sid, s):
    r = SPELLS.get(sid)
    if not r:
        return
    feral = r[12] != 0
    eff = [(r[95 + k], i32(r[80 + k]) + 1, i32(r[110 + k])) for k in range(3) if r[71 + k] == 6]
    auras = {a for a, _, _ in eff}
    for aura, val, misc in eff:
        if aura == 189:
            for k in rating_keys(misc):
                s[k] += val
        elif aura == 99:
            s["fap" if feral else "ap"] += val
        elif aura == 124 and 99 not in auras:
            s["rap"] += val
        elif aura == 13 and val > 0:
            if misc & 126 == 126:
                s["sp" if 135 in auras else "dmg"] += val
            else:
                for bit, name in SCHOOL.items():
                    if misc & bit:
                        s[name] += val
        elif aura == 135 and not (13 in auras):
            s["heal"] += val
        elif aura == 85 and misc == 0:
            s["mp5"] += val
        elif aura == 29:
            for st in (STATS5.values() if misc == -1 else [STATS5.get(misc)]):
                if st:
                    s[st] += val
        elif aura == 22 and misc & 1:
            s["armor"] += val
        elif aura == 158:
            s["bv"] += val
        elif aura == 30 and misc == 95:
            s["def"] += val * 1.5
        elif aura == 123 and val < 0:
            s["spen"] += -val
        elif aura == 34:
            s["sta"] += val / 10.0


def stats(it):
    s = collections.defaultdict(float)
    for i in range(1, 11):
        t, v = it.get("stat_type%d" % i) or 0, it.get("stat_value%d" % i) or 0
        if t in STAT and v:
            s[STAT[t]] += v
    for i in range(1, 6):
        if it.get("spellid_%d" % i) and it.get("spelltrigger_%d" % i) == 1:
            spell_stats(it["spellid_%d" % i], s)
    if it.get("armor"):
        s["armor"] += it["armor"]
    if it.get("block"):
        s["bv"] += it["block"]
    if it["class"] == 2 and it.get("delay"):
        dps = ((it.get("dmg_min1") or 0) + (it.get("dmg_max1") or 0)) / 2.0 / (it["delay"] / 1000.0)
        if dps > 0:
            s["wdps"] = round(dps, 1)
            s["speed"] = round(it["delay"] / 1000.0, 1)
    return {k: (round(v, 1) if isinstance(v, float) and v != int(v) else int(v)) for k, v in s.items()}


# Wrath's weapon skills on top of profiles.py's (none now: rogues' one-handed axes, a 3.3.5 rogue's at any level,
# are in WEAPON_SKILL)
WEAPON_SKILL_WOTLK = {}


def usable_mask(it):
    mask = 0
    allow = it["AllowableClass"]
    for cls, bit in CLASS_BIT.items():
        if allow not in (-1, 0) and not (allow & bit) and allow != 32767 and allow != 262143:
            continue
        if it["class"] == 2 and it["subclass"] not in WEAPON_SKILL[cls] | (WEAPON_SKILL_WOTLK.get(cls, set()) if WOTLK else set()):
            continue
        if it["class"] == 4 and it["subclass"] not in ARMOR_SKILL[cls]:
            continue
        mask |= bit
    return mask


def score(st, wts, part):
    s = 0.0
    for k, v in st.items():
        if k in ("wdps", "speed"):
            continue
        s += wts.get(k, 0) * v
    if "wdps" in st:
        s += wts.get(part, 0) * st["wdps"]
        # feral attack power from a main-hand weapon past 54.8 damage per second (as Engine.lua's G.Score)
        if "fap" in wts and part == "dps":
            s += wts["fap"] * max(0, st["wdps"] * 14 - 767)
    return s


def fits(prof, it, slot):
    """Can this profile use the item in this slot ('MH', 'OH', 'RANGED' or an armor slot)?"""
    inv, sub, kind = it["InventoryType"], it["subclass"], prof["weapons"]
    if slot == "RANGED":
        r = prof["ranged"]
        if r == "wand":
            return inv == 26 and it["class"] == 2 and sub == 19
        if r == "relic":
            return inv == 28
        return inv in (15, 25, 26) and it["class"] == 2 and sub != 19
    if slot == "MH":
        if kind == "2h":
            return inv == 17
        if kind == "tg":
            return inv in (13, 17, 21)
        ok = inv in (13, 21) or (inv == 17 and kind in ("caster", "hunter") and not prof.get("onehand"))
        return ok and (prof.get("mh") is None or sub in prof["mh"] or inv == 17)
    if slot == "OH":
        if kind == "tg":
            return inv in (13, 17, 22)
        if kind == "dw" or kind == "hunter":
            return inv in (13, 22) and (prof.get("oh") is None or sub in prof["oh"])
        if kind == "tank":
            return inv == 14
        if kind == "caster":
            return inv in (14, 23)
        return False
    return True


def group_keys(srcs):
    # each way to get things keeps its own best few, so PvP gear and world bosses don't push quest rewards out
    keys = set()
    for s in srcs:
        if s["k"] in ("D", "C", "T"):
            keys.add(s["i"])
        elif s["k"] == "Q":
            keys.add(s["i"] if s["i"] else "E")
        elif s["k"] in ("P", "B"):
            # (an arena season's gear and the honor gear apart, in The Burning Crusade)
            keys.add(s["k"] + (s.get("n") if s["k"] == "B" else str(s.get("prank", 0) // 4) + ("S%d" % s.get("season", 0) if TBC else "")))
        elif s["k"] == "E":
            # (a yearly event's: apart, so they take no other item's place)
            keys.add("H")
        elif s["k"] == "V" and s.get("badges"):
            keys.add("J")
        elif s["k"] == "V" and s.get("cur"):
            # (Wrath: what it costs, an emblem's vendors apart from the seals' and the shards')
            keys.add("J%d" % s["cur"][0][0])
        else:
            keys.add("E")
    return keys


# ---------------------------------------------------------------- curated
curated, curated_ids = {}, set()
# (Wrath: a hand-picked weapon's value in the off hand, where the guide's off hand isn't its main hand's pick:
# (prof, item) -> value; written as the entry's third field)
curated_oh = {}
for prof, lst in CURATED.items():
    out = []
    pcls = CLASS_BIT[PROFILES[prof]["cls"]]
    for e in lst:
        name, value, ohv = (e, None, None) if isinstance(e, (str, int)) else (tuple(e) + (None,))[:3]
        # an item id names one item where several share a name (Mark of the Champion: melee and caster)
        placed, usable = False, False
        # (Wrath: one name for an item's normal and heroic versions: a value is the lowest version's, and a higher
        # one's is as much more as its item level makes its stats, so the heroic one still comes first)
        ids = [name] if isinstance(name, int) else byname.get(name, [])
        low = min((items[i]["ItemLevel"] for i in ids if sources.get(i)), default=0)
        for i in ids:
            it = items[i]
            iname = it["name"]
            if it["ItemLevel"] > MAX_ILVL or not (usable_mask(it) & pcls):
                continue
            usable = True
            if not sources.get(i) and iname not in CRAFTED:
                continue
            v, ov = value, ohv
            if WOTLK and low and it["ItemLevel"] > low:
                scale = (it["ItemLevel"] / float(low)) ** 2.5
                v = int(round(value * scale)) if value else value
                ov = int(round(ohv * scale)) if ohv else ohv
            out.append((i, v))
            if ov:
                curated_oh[(prof, i)] = ov
            curated_ids.add(i)
            placed = True
        if not placed and (usable or not byname.get(name)):
            # say so, rather than drop a hand-picked item quietly (one the class can't use, from a list it shares,
            # just falls away)
            print("curated item with no way to get it on the realm (%s): %s" % (prof, name), file=sys.stderr)
    if WOTLK:
        from curated_wotlk import HOLIDAY_TWINS
        have = dict(out)
        for i, (twin, least) in sorted(HOLIDAY_TWINS.items()):
            if twin in have and i not in have:
                out.append((i, have[twin] or (least if PROFILES[prof]["role"] != "Healer" else None)))
                curated_ids.add(i)
    curated[prof] = out

# ---------------------------------------------------------------- prefilter
def era_prof(prof):
    """The profile as this file's list has it: Wrath's own rules (wotlk = { name, mh, oh, speed }) on top."""
    if WOTLK and prof.get("wotlk"):
        p = dict(prof)
        p.update(prof["wotlk"])
        return p
    return prof


def weights_of(prof):
    """The profile's weights for this file: Wrath's, else The Burning Crusade's, else Classic's."""
    if WOTLK:
        return prof.get("wwotlk") or prof.get("wtbc") or prof["w"]
    return (prof.get("wtbc") or prof["w"]) if TBC else prof["w"]



keep = set(curated_ids)
TOP = 6
for pk, prof in PROFILES.items():
    if prof.get("phase") is not None and prof["phase"] != (2 if WOTLK else 1 if TBC else 0):
        continue  # a list of one phase's only (Wrath's Discipline)
    prof = era_prof(prof)
    pcls = CLASS_BIT[prof["cls"]]
    buckets = collections.defaultdict(list)
    for i, srcs in sources.items():
        it = items[i]
        if it["InventoryType"] not in SLOT_OF:
            continue  # consumables, enchants and recipes: extras.py's
        if (it["RequiredLevel"] < 40 or TBC) and it["ItemLevel"] < MIN_ILVL:
            continue
        if not (usable_mask(it) & pcls):
            continue
        st = stats(it)
        slot = SLOT_OF.get(it["InventoryType"])
        if slot == "WEAPON":
            parts = [s for s in ("MH", "OH") if fits(prof, it, s)]
        elif slot == "RANGED":
            parts = ["RANGED"] if fits(prof, it, "RANGED") else []
        else:
            parts = [slot]
        for part in parts:
            sc = score(st, weights_of(prof), {"MH": "dps", "OH": "odps", "RANGED": "rdps"}.get(part, "dps"))
            if part in ("MH", "OH") and it["class"] == 2:
                sc *= (prof.get("weapon_factor") or {}).get(it["subclass"], 1)
            if sc <= 0:
                continue
            for g in group_keys(srcs):
                buckets[(part, g)].append((sc, i))
    for (part, g), lst in buckets.items():
        lst.sort(reverse=True)
        n = TOP + (4 if part in ("FINGER", "TRINKET", "OH", "MH") else 0)
        for sc, i in lst[:n]:
            keep.add(i)
print("items kept:", len(keep), file=sys.stderr)


# ---------------------------------------------------------------- Lua output
def lstr(s):
    return '"' + str(s).replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def lval(v):
    if isinstance(v, str):
        return lstr(v)
    if isinstance(v, float):
        return ("%.3f" % v).rstrip("0").rstrip(".")
    return str(v)


def ltable(d):
    return "{ " + ", ".join("%s = %s" % (k if k.isidentifier() and k not in ("end", "and", "or", "not") else "[%s]" % lstr(k), lval(v))
                            for k, v in sorted(d.items())) + " }"


from crafts import Crafts as _Crafts
early_crafts = _Crafts(BUILD, lambda t: db[t].rows, items, SPELLS)


def stage_of_rank(rank):
    """The stage a profession reaches a skill at: Artisan (300) before 8, Master (375) before 13."""
    return 0 if rank <= 300 else (8 if rank <= 375 else 13)


# crafts a profession finds rather than learns (a chance with each craft)
DISCOVERED = {r["spellId"] for r in db["skill_discovery_template"].rows if r.get("spellId")}


def recipe_way(skill, rank, sid, recipe, label=None, bop=False):
    """{ "X", "Crafted: Alchemy", profession, skill, stage, "where the recipe comes from", the recipe's instance
    (the one that opens first when it drops in more than one), 1 when it binds on pickup }."""
    stage, where, inst = stage_of_rank(rank), "from a trainer", 0
    if WOTLK:
        # (Wrath's crafts are learnt in Northrend, whatever skill they need: the Dragon's Eyes need only 370)
        stage = max(stage, 13)
    srcs = sources.get(recipe, [])
    drops = [s for s in srcs if s["k"] in ("D", "C")]
    for s in srcs:
        if s["k"] == "V":
            stage = max(stage, s["st"])
            where = "recipe sold by %s" % s["n"]
            if s["rep"]:
                where += " (%s)" % ["Hated", "Hostile", "Unfriendly", "Neutral", "Friendly", "Honored", "Revered", "Exalted"][s["rank"]]
            break
        if s["k"] in ("D", "C"):
            # the way is through the soonest open, a dungeon before a raid; the text names each instance (soonest
            # first, up to three) and, when every one has a boss to name (not a chest), up to two bosses in each
            # ("Ragnaros in Molten Core or Onyxia in Onyxia's Lair"); otherwise the instances alone
            key = lambda d: (INSTANCES[d["i"]][3], INSTANCES[d["i"]][1])
            first = min(drops, key=key)
            byinst = collections.OrderedDict()
            for d in sorted(drops, key=key):
                who = byinst.setdefault(d["i"], [])
                if d["k"] == "D" and d.get("n") and d["n"] not in who:
                    who.append(d["n"])
            insts = list(byinst.items())[:3]
            if all(who and len(who) <= 2 for _, who in insts):
                where = "recipe drops from " + " or ".join("%s in %s" % (" or ".join(who), INSTANCES[k][0])
                                                            for k, who in insts)
            else:
                where = "recipe drops in " + " or ".join(INSTANCES[k][0] for k, _ in insts)
            stage, inst = max(stage, INSTANCES[first["i"]][3]), first["i"]
            break
        if s["k"] == "Q":
            where = "recipe from the quest %s" % s["n"]
            stage = max(stage, s["st"])
            break
        if s["k"] == "T":
            where = "recipe drops from trash in %s" % INSTANCES[s["i"]][0]
            stage, inst = max(stage, s["st"]), s["i"]
            break
    else:
        if recipe:
            where = "from a recipe"
        elif sid in early_crafts.quest and sid not in early_crafts.trainer:
            where = "recipe from the quest %s" % early_crafts.quest[sid][1]
        elif sid in DISCOVERED:
            where = "discovered while crafting"
    return "{ \"X\", %s, %d, %d, %d, %s, %d%s }" % (lstr(label or ("Crafted: " + PROFESSIONS[skill])), skill, rank, stage,
                                                   lstr(where), inst, ", 1" if bop else "")


def src_lua(i, crafted=True):
    out = []
    per_inst = collections.defaultdict(list)
    for s in sources.get(i, []):
        if s["k"] in ("D", "C"):
            # (Wrath: a boss with a stage of its own (Vault of Archavon's) and a hard mode's loot go apart)
            per_inst[(s["k"], s["i"]) + ((s.get("st", 0), 1 if s.get("hard") else 0) if WOTLK else ())].append(s)
    for key, lst in per_inst.items():
        k, inst = key[:2]
        names, miss = [], 1.0
        for s in sorted(lst, key=lambda x: -x["c"]):
            if s["n"] not in names:
                names.append(s["n"])
                miss *= (1 - s["c"])
        chance = round(1 - miss, 3)
        # Wrath's add: the stage the boss opens at (0: the instance's), 1 for a hard mode or a big ask (Ulduar's hard
        # modes, Algalon, the Tribute Chests), and the emblems a token's item costs too: { { emblem, count } }
        tail = ""
        if WOTLK:
            cur = next((s["cur"] for s in lst if s.get("cur")), [])
            tail = ", %d, %d" % key[2:] + ((", { %s }" % ", ".join("{ %d, %d }" % c for c in cur)) if cur else "")
        out.append("{ %s, %d, %s, %s%s }" % (lstr(k), inst, lval(chance), lstr(", ".join(names[:3]) + (" and others" if len(names) > 3 else "")), tail))
    seenq = set()
    for s in sources.get(i, []):
        if s["k"] == "Q" and s["q"] not in seenq:
            seenq.add(s["q"])
            ch = lambda c: "{ %d, %s, %d, %d, %d }" % (c[0], lstr(c[1]), c[2], c[3], c[4])
            prof = s.get("prof")
            # ..., classes, profession, its skill, 1 for a legendary-class chain (rare raid drops: Hard), 2 for an
            # Alterac Valley quest (a battleground: Medium), 3 for a Darkmoon deck (Hard, handed in at the Faire)
            # The Burning Crusade's add the reputation it needs: ..., 0, 0, 0, faction, standing
            tail = ((", %d, %d" % (prof[0], prof[1])) if prof else (", 0, 0" if (s.get("hard") or s.get("bg") or s.get("faire")) else "")) + \
                (", 1" if s.get("hard") else (", 2" if s.get("bg") else (", 3" if s.get("faire") else "")))
            if s.get("rep") and s.get("rlvl"):
                tail = ", 0, 0, 0, %d, %d" % (s["rep"], s["rlvl"])
            out.append("{ \"Q\", %d, %s, %d, %d, %d, %d, %d, %s, %s, %d%s }" % (s["q"], lstr(s["n"]), s["i"] or 0, s["st"], s["races"] or 0,
                       s["lvl"] or 0, s["need"], ch(s["chains"]["A"]), ch(s["chains"]["H"]), s["classes"] or 0, tail))
        elif s["k"] == "W":
            # { "W", best chance from ordinary mobs, their lowest and highest level, 1 when it binds on equip,
            #   rare spawns with a better chance, their best chance }
            # (chances to six figures: a world drop can be 1 in 10,000)
            out.append("{ \"W\", %s, %d, %d, %d%s }" % ("%.6g" % s["c"], s["lo"], s["hi"], 1 if s["boe"] else 0,
                       (", %s, %s" % (lstr(s["rare"]), "%.6g" % s["rc"])) if s.get("rare") else ""))
        elif s["k"] == "B":
            # a world boss: { "B", who, where, chance, stage }
            out.append("{ \"B\", %s, %s, %s, %d }" % (lstr(s["n"]), lstr(s["z"]), lval(s["c"]), s["st"]))
        elif s["k"] == "T":
            # raid trash: { "T", instance, best chance per kill, 1 when it binds on equip }
            out.append("{ \"T\", %d, %s, %d }" % (s["i"], lval(s["c"]), 1 if s["boe"] else 0))
        elif s["k"] == "E":
            # a yearly event's boss: { "E", event (Engine's HOLIDAYS), boss, chance[, the reward bag it comes in] }
            out.append("{ \"E\", %s, %s, %s%s }" % (lstr(s["h"]), lstr(s["n"]), lval(s["c"]), (", " + lstr(s["bag"])) if s["bag"] else ""))
        elif s["k"] == "P":
            # a PvP vendor: { "P", who, honor, PvP rank needed (5 Private to 18 Grand Marshal, 0 none), reputation's
            #   faction, its standing, stage it's sold from, stage it's no longer sold at (0: never),
            #   vendor's side (1 Alliance, 2 Horde, 0 either) }
            name = s["n"] + (" <%s>" % s["sub"] if s["sub"] else "")
            # The Burning Crusade's add: arena points, personal rating needed, arena season (0: honor gear)
            # Wrath's add what else it costs: { { currency (Stone Keeper's Shards, Wintergrasp marks), count } }
            ptail = (", %d, %d, %d" % (s["arena"], s["rating"], s["season"])) if TBC else ""
            if WOTLK and s.get("cur"):
                ptail += ", { %s }" % ", ".join("{ %d, %d }" % c for c in s["cur"])
            out.append("{ \"P\", %s, %d, %d, %d, %d, %d, %d, %d%s }" % (lstr(name), s["honor"], s["prank"], s["rep"], s["rank"],
                                                                   s["st"], s["end"], s.get("side", 0), ptail))
        elif s["k"] == "V":
            name = s["n"] + (" <%s>" % s["sub"] if s["sub"] else "")
            # ..., Badges of Justice (The Burning Crusade, 0 none), the vendor's side (1 Alliance, 2 Horde)
            tail = (", %d" % (s.get("badges") or 0)) if s.get("badges") or s.get("side") or s.get("cur") else ""
            tail += (", %d" % s["side"]) if s.get("side") or s.get("cur") else ""
            # Wrath's add what it costs: { { currency (an emblem, Champion's Seals, ...), count } }
            if s.get("cur"):
                tail += ", { %s }" % ", ".join("{ %d, %d }" % c for c in s["cur"])
            out.append("{ \"V\", %s, %d, %d, %d, %d%s }" % (lstr(name), s["price"] or 0, s["rep"] or 0, s["rank"] or 0, s["st"],
                                                            tail))
    if items[i]["name"] in CRAFTED:
        way = next(iter(early_crafts.made_by(i)), None)
        if way:
            # with where its recipe comes from; Bind on Pickup: only a crafter with the skill can have it
            out.append(recipe_way(*way, label=CRAFTED[items[i]["name"]], bop=items[i].get("bonding") == 1))
        else:
            out.append("{ \"X\", %s }" % lstr(CRAFTED[items[i]["name"]]))
    elif crafted:
        for s in sources.get(i, []):
            if s["k"] == "X":
                # (The Burning Crusade's Bind on Pickup crafts: only for a crafter; Classic's go through CRAFTED)
                out.append(recipe_way(s["skill"], s["rank"], s["spell"], s["recipe"], bop=TBC and items[i].get("bonding") == 1))
                break
    return "{ " + ", ".join(out) + " }"


def merge_open(name):
    """A table of id-keyed entries: Classic's own, or The Burning Crusade's merged into Classic's."""
    return "for k, v in pairs({" if TBC else "G.%s = {" % name


def merge_close(name):
    # (an entry Classic already has stays Classic's: Thistle Tea is the same item in both)
    return "}) do if G.%s[k] == nil then G.%s[k] = v end end" % (name, name) if TBC else "}"


# The Burning Crusade's factions, for its reputation gear and heroic keys (Engine.lua has Classic's)
TBC_FACTIONS = {922: "Tranquillien", 932: "The Aldor", 933: "The Consortium", 934: "The Scryers", 935: "The Sha'tar",
                941: "The Mag'har", 942: "Cenarion Expedition", 946: "Honor Hold", 947: "Thrallmar", 967: "The Violet Eye",
                970: "Sporeggar", 978: "Kurenai", 989: "Keepers of Time", 990: "The Scale of the Sands", 1011: "Lower City",
                1012: "Ashtongue Deathsworn", 1015: "Netherwing", 1031: "Sha'tari Skyguard", 1038: "Ogri'la",
                1077: "Shattered Sun Offensive"}
# Wrath's factions, for its reputation gear (G.FACTIONS: Engine.lua has Classic's, DataTBC.lua The Burning Crusade's)
WOTLK_FACTIONS = {1037: "Alliance Vanguard", 1050: "Valiance Expedition", 1052: "Horde Expedition", 1064: "The Taunka",
                  1067: "The Hand of Vengeance", 1068: "Explorers' League", 1073: "The Kalu'ak", 1085: "Warsong Offensive",
                  1090: "Kirin Tor", 1091: "The Wyrmrest Accord", 1094: "The Silver Covenant", 1098: "Knights of the Ebon Blade",
                  1104: "Frenzyheart Tribe", 1105: "The Oracles", 1106: "Argent Crusade", 1119: "The Sons of Hodir",
                  1124: "The Sunreavers", 1126: "The Frostborn", 1156: "The Ashen Verdict"}
L = []
if WOTLK:
    L.append("-- Wrath of the Lich King's gear for JournalGearGuide, generated from the realm's world database")
    L.append("-- (tools/extract_wotlk.py, tools/gen.py wotlk). Don't edit by hand. Loaded after DataTBC.lua: instances, tokens,")
    L.append("-- notes, sockets and the enchants' and items' details go into the shared tables (their ids don't overlap); the")
    L.append("-- items, hand-picked lists, enchant choices, gems and consumables are Wrath's own (itemsWotLK, curatedWotLK, ...).")
    L.append("--   items and sources as in DataTBC.lua, plus:")
    L.append("--     D/C ..., stage the boss opens at (0: the instance's), 1 for a hard mode or big ask[, { { emblem, count } }")
    L.append("--       a token's item costs too ]")
    L.append("--     E, event, boss, chance[, the reward bag it comes in]: a yearly event's, shown while it's on or near")
    L.append("--     V ..., 0, vendor's side, { { currency, count } } (emblems, Champion's Seals, ...)")
    L.append("--     P ..., arena points, personal rating, arena season (0: honor gear)[, { { currency, count } } ]")
    L.append("--   instances: dungeons by map (heroic: 10000 + map, heroic = true); raids by size and mode: 20000 + map (10),")
    L.append("--     30000 + map (25), 40000 + map (10 Heroic), 50000 + map (25 Heroic), with size = 10 or 25, heroic = true;")
    L.append("--     xp = 2 (the Journal's Wrath variants are theirs)")
    L.append("--   currencies[id] = name: what the vendors take")
    L.append("")
    L.append("local G = JournalGearGuide")
    L.append("if not (G and G.instances and G.enchantStats and G.itemsTBC) then return end")
    L.append("")
    for f in sorted(WOTLK_FACTIONS):
        L.append("G.FACTIONS[%d] = %s" % (f, lstr(WOTLK_FACTIONS[f])))
    L.append("")
    for k in sorted(INSTANCES):
        name, raid, players, stage, level, m = INSTANCES[k]
        extra = ""
        if k >= 20000:
            extra = ", size = %d%s" % (players, ", heroic = true" if k >= 40000 else "")
        elif k >= 10000:
            extra = ", heroic = true"
        L.append("G.instances[%d] = { name = %s, raid = %s, players = %d, stage = %d, level = %d, map = %d%s, xp = 2 }" % (
            k, lstr(name), "true" if raid else "false", players, stage, level, m, extra))
    L.append("")
    L.append("G.itemsWotLK = {")
elif TBC:
    L.append("-- The Burning Crusade's gear for JournalGearGuide, generated from the realm's world database (tools/extract_tbc.py,")
    L.append("-- tools/gen.py tbc). Don't edit by hand. Loaded after Engine.lua and Extras.lua: instances, tokens, notes and")
    L.append("-- the enchants' and items' details go into the Classic tables (their ids don't overlap); the items, hand-picked")
    L.append("-- lists, enchant choices, gems and consumables are the TBC list's own (itemsTBC, curatedTBC, ...).")
    L.append("--   items and sources as in Data.lua, plus: V ..., Badges of Justice; P ..., arena points, personal rating,")
    L.append("--   arena season (0: honor gear); Q ..., 0, 0, 0, faction, standing (the reputation it needs)")
    L.append("--   heroic instances: heroic = true, keys = { Alliance's key, Horde's key } (0: none), quest = quest it needs")
    L.append("--   sockets[id] = { colour, ... (1 meta, 2 red, 4 yellow, 8 blue), bonus = enchant }")
    L.append("")
    L.append("local G = JournalGearGuide")
    L.append("if not (G and G.instances and G.enchantStats) then return end")
    L.append("")
    for f in sorted(TBC_FACTIONS):
        L.append("G.FACTIONS[%d] = %s" % (f, lstr(TBC_FACTIONS[f])))
    L.append("")
    HEROICS = SRC.get("heroic", {})
    for k in sorted(INSTANCES):
        name, raid, players, stage, level = INSTANCES[k]
        extra = ""
        if k in HEROICS:
            h = HEROICS[k]
            extra = ", heroic = true, keys = { %d, %d }, quest = %d" % (h["keys"][0], h["keys"][1], h["quest"])
        L.append("G.instances[%d] = { name = %s, raid = %s, players = %d, stage = %d, level = %d, map = %d%s }" % (
            k, lstr(name), "true" if raid else "false", players, stage, level, k % 10000, extra))
    L.append("")
    L.append("-- heroic keys: keyItems[id] = { name, faction, standing }")
    L.append("G.keyItems = {")
    for kid in sorted({x for h in HEROICS.values() for x in h["keys"] if x}):
        it = items[kid]
        L.append("\t[%d] = { %s, %d, %d }," % (kid, lstr(it["name"]), it["RequiredReputationFaction"], it["RequiredReputationRank"]))
    L.append("}")
    L.append("")
    L.append("G.itemsTBC = {")
CL = [] if TBC else L
CL.append("-- Classic gear for JournalGearGuide, generated from the realm's world database (AzerothCore with")
CL.append("-- mod-individual-progression's Classic item and loot changes). Don't edit by hand: Curated.lua and Profiles.lua")
CL.append("-- are the files to change.")
CL.append("--")
CL.append("--   instances[key] = { name, raid, players, stage (progression stage that opens it), level, map }")
CL.append("--   items[id] = { name, inventory type, class*100+subclass, item level, required level, quality,")
CL.append("--                 classes (bit mask of classes that can use it), races (bit mask, 0 = all), unique (1,")
CL.append("--                 or a limit category plus one: one of them worn),")
CL.append("--                 stats = { ... }, sources = { ... } }")
CL.append("--   a source:  { \"D\", instance, chance (all its bosses together), \"who\" }   a drop")
CL.append("--              { \"C\", instance, chance, \"chest\" }                         a chest")
CL.append("--              { \"Q\", quest, \"title\", instance it needs or 0, stage, races, quest level, level needed,")
CL.append("--                     Alliance chain, Horde chain, classes (bit mask, 0 = all) }")
CL.append("--                a chain: { first quest, \"its title\", quest givers, 1 if they're all trainers, quests in it }")
CL.append("--              { \"V\", \"vendor\", price in copper, faction, standing, stage }")
CL.append("--              { \"X\", \"how it's made\", profession, skill }")
CL.append("--   profession gear (Engineering goggles) adds: profession and skill needed to wear it, after sources")
CL.append("")
CL.append("JournalGearGuide = JournalGearGuide or {}")
CL.append("local G = JournalGearGuide")
CL.append("")
CL.append("G.instances = {")
for k in sorted(INSTANCES):
    name, raid, players, stage, level = INSTANCES[k][:5]
    CL.append("\t[%d] = { name = %s, raid = %s, players = %d, stage = %d, level = %d, map = %d }," % (
        k, lstr(name), "true" if raid else "false", players, stage, level, 229 if k == 2291 else k))
CL.append("}")
CL.append("")
if not TBC:
    L.append("G.items = {")
for i in sorted(keep):
    it = items[i]
    races = it["AllowableRace"] if it["AllowableRace"] not in (-1, 0) and (it["AllowableRace"] & 0x2FF) != 0x2FF else 0
    # (Wrath: an item flagged for one faction (FlagsExtra 1 Horde, 2 Alliance) drops only for that side: the Trial
    # of the Crusader's Vereesa's Dexterity and Sylvanas' Cunning)
    if WOTLK and not races and (it.get("FlagsExtra") or 0) & 3 in (1, 2):
        races = 690 if it["FlagsExtra"] & 1 else 1101
    uniq = 1 if (it.get("maxcount") or 0) == 1 else 0
    # (Wrath: a ring or trinket whose normal and heroic versions share a limit category, so only one is worn: its
    # category, plus one, in place of the 1: Deathbringer's Will, the Ashen Verdict's rings)
    if it["InventoryType"] in (11, 12) and (it.get("ItemLimitCategory") or 0):
        uniq = it["ItemLimitCategory"] + 1
    prof = ", %d, %d" % (it["RequiredSkill"], it["RequiredSkillRank"]) if (it.get("RequiredSkill") or 0) else ""
    L.append("\t[%d] = { %s, %d, %d, %d, %d, %d, %d, %d, %d, %s, %s%s }," % (
        i, lstr(it["name"]), it["InventoryType"], it["class"] * 100 + it["subclass"], it["ItemLevel"], it["RequiredLevel"],
        it["Quality"], usable_mask(it), races, uniq, ltable(stats(it)), src_lua(i), prof))
L.append("}")
L.append("")
SOCKET_BONUSES = set()
if TBC:
    # (Wrath's merged into The Burning Crusade's)
    L.append(merge_open("sockets") if WOTLK else "G.sockets = {")
    for i in sorted(keep):
        it = items[i]
        cols = [it.get("socketColor_%d" % k) or 0 for k in (1, 2, 3)]
        cols = [c for c in cols if c]
        if cols:
            SOCKET_BONUSES.add(it.get("socketBonus") or 0)
            L.append("\t[%d] = { %s, bonus = %d }," % (i, ", ".join(str(c) for c in cols), it.get("socketBonus") or 0))
    L.append(merge_close("sockets") if WOTLK else "}")
    L.append("")
if WOTLK:
    # what the vendors take: currencies[id] = name (emblems, Champion's Seals, Stone Keeper's Shards, tokens)
    _cur = {c[0] for i in keep for s in sources.get(i, []) for c in s.get("cur", [])}
    L.append("G.currencies = {")
    for c in sorted(_cur):
        L.append("\t[%d] = %s," % (c, lstr(items[c]["name"])))
    L.append("}")
    L.append("")
# Things to know about a boss before you go: the Ring of Law from the data, summoned bosses by hand. (Classic's
# rare spawns are ordinary spawns in the realm's data, so they get no note: they're always there.)
L.append("-- A boss to know about: sourceNotes[name] = { short tag for the source line, a sentence for the tooltip }.")
L.append(merge_open("sourceNotes"))
_notes = {}
for i in keep:
    for s in sources.get(i, []):
        if s["k"] != "D":
            continue
        n = s["n"]
        if n in BOSS_NOTES:
            _notes[n] = BOSS_NOTES[n]
        elif n.endswith("(Ring of Law)"):
            _notes[n] = ("one of six", "One of six bosses who take turns in the Ring of Law, so about one run in six "
                                       "is his; the chance shown counts that.")
# a summoned boss without a note: say so, so it gets one (or goes on curated.EVENT_BOSSES if it simply turns up)
if WOTLK:
    from curated_wotlk import EVENT_BOSSES
else:
    from curated import EVENT_BOSSES
for n in sorted({s["n"] for i in keep for s in sources.get(i, []) if s["k"] == "D" and s.get("sum")}):
    if n not in _notes and n not in EVENT_BOSSES:
        print("summoned boss with no note:", n, file=sys.stderr)
for n in sorted(_notes):
    L.append("\t[%s] = { %s, %s }," % (lstr(n), lstr(_notes[n][0]), lstr(_notes[n][1])))
L.append(merge_close("sourceNotes"))
L.append("")
# Gear you use, with only so many uses (Manual Crowd Pummeler's 3).
L.append("-- Gear with only so many uses: charges[id] = uses.")
# vendors and world bosses by name -> their creature, for flagging them on the map (the Journal's pointer):
# the spawned one, a vendor for vendors
_ctpl = {r["entry"]: r for r in db["creature_template"].rows}
_spawned = {r["id1"] for r in db["creature"].rows}
_by_name = collections.defaultdict(list)
for e, c in _ctpl.items():
    if e in _spawned:
        _by_name[c["name"]].append(e)
_npc_names = {}
for i in sorted(set(keep) | set(SRC.get("extra", []))):
    for s in SRC["sources"].get(i, []):
        if s["k"] in ("V", "P", "B") and s.get("n"):
            _npc_names[s["n"]] = s["k"]
# ... and the zone they stand in: the smallest world map zone whose bounds hold their spawn
def _world_map_zones():
    import struct
    d = open(os.path.join(BUILD, "dbc", "WorldMapArea.dbc"), "rb").read()
    n, rs = struct.unpack("<I", d[4:8])[0], struct.unpack("<I", d[12:16])[0]
    out = []
    for k in range(n):
        r = d[20 + k * rs:20 + (k + 1) * rs]
        _, m, area = struct.unpack("<3I", r[:12])
        left, right, top, bottom = struct.unpack("<4f", r[16:32])
        if area:
            out.append((m, area, right, left, bottom, top))
    return out


_ZONES = _world_map_zones()
_AREA_NAMES = dbc_load(os.path.join(BUILD, "dbc", "AreaTable.dbc"))
_spawn_at = {}
for r in db["creature"].rows:
    _spawn_at.setdefault(r["id1"], (r["map"], r.get("position_x") or 0, r.get("position_y") or 0))


def npc_zone(e):
    """(zone name, x, y): where on that zone's world map (0-1 across, 0-1 down), 0, 0 when there's no map."""
    m, x, y = _spawn_at.get(e, (None, 0, 0))
    fits = [(abs((z[3] - z[2]) * (z[5] - z[4])), z) for z in _ZONES if z[0] == m and z[2] <= y <= z[3] and z[4] <= x <= z[5]]
    if not fits:
        # (inside an instance: its name)
        return next((v[0] for k, v in INSTANCES.items() if (v[5] if len(v) > 5 else k) == m), ""), 0, 0
    z = min(fits)[1]
    _, area, right, left, bottom, top = z
    row = _AREA_NAMES[0].get(area)
    return (_AREA_NAMES[1](row[11]) if row else ""), round((left - y) / (left - right), 3), round((top - x) / (top - bottom), 3)


L.append("-- npcs[name] = { creature, zone, x, y }: vendors and world bosses, flagged on the zone's world map when clicked")
L.append(merge_open("npcs"))
for n in sorted(_npc_names):
    es = sorted(_by_name.get(n, []), key=lambda e: (not (_ctpl[e].get("npcflag") or 0) & 128, e)) if _npc_names[n] != "B" else sorted(_by_name.get(n, []))
    if es:
        zone, zx, zy = npc_zone(es[0])
        L.append("\t[%s] = { %d, %s, %s, %s }," % (lstr(n), es[0], lstr(zone), zx, zy))
L.append(merge_close("npcs"))
L.append("")
L.append(merge_open("charges"))
for i in sorted(keep):
    it = items[i]
    ch = it.get("spellcharges_1") or 0
    if it.get("spelltrigger_1") == 0 and ch > 0:
        L.append("\t[%d] = %d, -- %s" % (i, ch, it["name"]))
L.append(merge_close("charges"))
L.append("")
L.append("-- Raid drops you hand in for an item (tier tokens, Head of Onyxia): token = { items it can become }.")
tokens = collections.defaultdict(set)
for i in keep:
    for s in sources.get(i, []):
        if s["k"] == "Q":
            for tk in s.get("tokens", []):
                tokens[tk].add(i)
for tk, its in SRC.get("tokens", {}).items():
    tokens[tk] |= {i for i in its if i in keep}
L.append(merge_open("tokens"))
for tk in sorted(tokens):
    if tokens[tk]:
        L.append("\t[%d] = { %s }, -- %s" % (tk, ", ".join(str(x) for x in sorted(tokens[tk])), items[tk]["name"] if tk in items else "?"))
L.append(merge_close("tokens"))
if not TBC:
    L.append("")
    L.append("-- The dungeon set upgrades (Dungeon Set 2): a blue piece and what it's traded for. set2[piece] = { its name, the")
    L.append("-- upgrade, its name, class, which of the four trade-ins (set2Titles), the quest for Alliance, for Horde, { the")
    L.append("-- pieces handed in with it } }; set2Quests: the chain's quests that give gear, which open together.")
    L.append("G.set2Titles = { %s }" % ", ".join(lstr(t) for t in SRC["set2_titles"]))
    L.append("G.set2 = {")
    _quest = {r["ID"]: r for r in db["quest_template"].rows}
    for i, e in sorted(SRC["set2"].items()):
        side = [next(q for q in e["quests"] if _quest[q]["AllowableRaces"] & m) for m in (1101, 690)]
        L.append("\t[%d] = { %s, %d, %s, %d, %d, %d, %d, { %s } }," % (i, lstr(items[i]["name"]), e["up"], lstr(items[e["up"]]["name"]),
                 e["class"], e["step"], side[0], side[1], ", ".join(str(x) for x in e["with"])))
    L.append("}")
    L.append("G.set2Quests = {")
    for k in range(0, len(SRC["set2_quests"]), 8):
        L.append("\t" + " ".join("[%d] = true," % q for q in SRC["set2_quests"][k:k + 8]))
    L.append("}")
    open(os.path.join(HERE, "..", "JournalGearGuide", "Data.lua"), "w").write("\n".join(L) + "\n")

# ---------------------------------------------------------------- Profiles.lua
P = []
P.append("-- Spec profiles for JournalGearGuide: what each stat is worth, and which weapons a spec uses. Edit freely.")
P.append("--")
P.append("--   weights: per point of a stat, in the profile's own units (attack power for melee and hunters, spell power")
P.append("--            for casters and healers, stamina for tanks). Ratings are per rating point.")
P.append("--            dps / odps / rdps: per point of main hand / off hand / ranged weapon damage per second.")
P.append("--   weapons: \"dw\" two one-handers, \"tg\" a two-hander or one-hander in each hand (Titan's Grip), \"2h\" a")
P.append("--            two-hander, \"caster\" a one-hander and held item or shield, or a staff, \"tank\" a one-hander and")
P.append("--            shield, \"hunter\" melee stat stick and a bow, gun or crossbow.")
P.append("--   onehand: a caster without the two-hander (a holy paladin): a one-hander and held item or shield only.")
P.append("--   weaponFactor: a weapon type's worth for the spec (subclass: factor), where a talent favours others.")
P.append("--   wotlk:   Wrath of the Lich King's own name, mh, oh, speed and weaponFactor, where its list differs.")
P.append("--   mh / oh: weapon subclasses allowed in that hand (4 mace, 7 sword, 13 fist, 15 dagger); none = any.")
P.append("--   ranged:  \"ranged\" bows, guns, crossbows and thrown; \"wand\"; \"relic\" (libram, idol or totem).")
P.append("--   speed:   per hand (mh, oh, ranged), { speed, worth per second away from it, \"slow\" or \"fast\"[, most] }: a weapon")
P.append("--            quicker (\"fast\": slower) than that loses that much of its value per second, up to a tenth unless")
P.append("--            given. Not hand-picked items.")
P.append("")
P.append("local G = JournalGearGuide")
P.append("")
P.append("G.profiles = {")
for k, p in PROFILES.items():
    extra = ""
    for hand in ("mh", "oh"):
        if p.get(hand):
            extra += ", %s = { %s }" % (hand, ", ".join("[%d] = true" % x for x in sorted(p[hand])))
    if p.get("onehand"):
        extra += ", onehand = true"
    if p.get("phase") is not None:
        extra += ", phase = %d" % p["phase"]
    if p.get("weapon_factor"):
        extra += ", weaponFactor = { %s }" % ", ".join("[%d] = %s" % (k, v) for k, v in sorted(p["weapon_factor"].items()))
    if p.get("speed"):
        extra += ", speed = { %s }" % ", ".join("%s = { %s }" % (h, ", ".join([str(v[0]), str(v[1]), lstr(v[2])] + [str(x) for x in v[3:]]))
                                                for h, v in sorted(p["speed"].items()))
    if p.get("wotlk"):
        wl = p["wotlk"]
        parts = []
        if wl.get("name"):
            parts.append("name = %s" % lstr(wl["name"]))
        if "weapon_factor" in wl:
            parts.append("weaponFactor = { %s }" % ", ".join("[%d] = %s" % (k, v) for k, v in sorted(wl["weapon_factor"].items())))
        for hand in ("mh", "oh"):
            if wl.get(hand):
                parts.append("%s = { %s }" % (hand, ", ".join("[%d] = true" % x for x in sorted(wl[hand]))))
        if wl.get("speed"):
            parts.append("speed = { %s }" % ", ".join("%s = { %s }" % (h, ", ".join([str(v[0]), str(v[1]), lstr(v[2])] + [str(x) for x in v[3:]]))
                                                      for h, v in sorted(wl["speed"].items())))
        extra += ", wotlk = { %s }" % ", ".join(parts)
    P.append("\t%s = { class = %s, name = %s, role = %s, weapons = %s, ranged = %s%s," % (
        k, lstr(p["cls"]), lstr(p["name"]), lstr(p["role"]), lstr(p["weapons"]), lstr(p["ranged"]), extra))
    P.append("\t\tweights = %s%s%s }," % (ltable(p["w"]), (",\n\t\tweightsTBC = %s" % ltable(p["wtbc"])) if p.get("wtbc") else "",
                                         (",\n\t\tweightsWotLK = %s" % ltable(p["wwotlk"])) if p.get("wwotlk") else ""))
P.append("}")
P.append("")
P.append("-- The profile for each talent tree (1, 2, 3), by class.")
P.append("G.byTree = {")
for c, lst in BY_TREE.items():
    P.append("\t%s = { %s }," % (c, ", ".join(lstr(x) for x in lst)))
P.append("}")
P.append("-- A phase's own (Wrath's Discipline and Demonology): G.Trees picks them.")
P.append("G.byTreePhase = {")
for ph, by in sorted(BY_TREE_PHASE.items()):
    P.append("\t[%d] = { %s }," % (ph, ", ".join("%s = { %s }" % (c, ", ".join(lstr(x) for x in lst)) for c, lst in sorted(by.items()))))
P.append("}")
# (every phase's weights, so by every run: a new Wrath list with its weights left behind reads The Burning Crusade's)
open(os.path.join(HERE, "..", "JournalGearGuide", "Profiles.lua"), "w").write("\n".join(P) + "\n")

# ---------------------------------------------------------------- Curated.lua
C = []
C.append("-- Hand-picked Classic best-in-slot items and key upgrades, by spec profile. These win their raid or dungeon")
C.append("-- tier's step over the stat-weighted pick. { item, value } gives an item whose worth is a proc or use effect")
C.append("-- (Hand of Justice, Kiss of the Spider) a value in the profile's units. Add specs or items freely:")
C.append("-- the item must also be in Data.lua.%s" % ("" if not WOTLK else " { item, value, off-hand value }: a weapon's value in the off hand,"))
if WOTLK:
    C.append("-- where the guide's off hand isn't its main-hand pick (Combat's Scourgeborne Waraxe).")
C.append("")
C.append("local G = JournalGearGuide")
C.append("")
C.append(("G.curated%s = {" % SFX) if TBC else "G.curated = {")
for prof, lst in curated.items():
    C.append("\t%s = {" % prof)
    for i, v in lst:
        ov = curated_oh.get((prof, i))
        C.append("\t\t{ %d%s }, -- %s" % (i, ((", %d" % (v or 0)) if v or ov else "") + ((", %d" % ov) if ov else ""), items[i]["name"]))
    C.append("\t},")
C.append("}")
C.append("")
C.append("-- A line for a hand-picked item's tooltip: optional extras and odd ways to get them.")
C.append(merge_open("curatedNotes"))
for name, note in CURATED_NOTES.items():
    for i in byname.get(name, []):
        if i in curated_ids:
            C.append("\t[%d] = %s, -- %s" % (i, lstr(note), name))
C.append(merge_close("curatedNotes"))
if TBC:
    # the classes with a TBC (Wrath) list: the others still say it's for a later version
    C.append("")
    C.append("G.%sReady = { %s }" % ("wotlk" if WOTLK else "tbc", ", ".join("%s = true" % c for c in sorted({PROFILES[k]["cls"] for k in curated}))))
    L.extend(C[C.index("local G = JournalGearGuide") + 2:])
else:
    open(os.path.join(HERE, "..", "JournalGearGuide", "Curated.lua"), "w").write("\n".join(C) + "\n")
print("done", file=sys.stderr)

# ---------------------------------------------------------------- Extras.lua: enchants, glyphs, consumables
from crafts import Crafts, CLASSIC_CAP
from curated import GLYPHS, RUNES, RUNE_PROCS, consumable_options, Cheaper, Feast
if WOTLK:
    from curated_wotlk import CONSUMABLES, ENCHANT_PROCS, PROFESSION_CONSUMABLES, GEMS
elif TBC:
    from curated_tbc import CONSUMABLES, ENCHANT_PROCS, PROFESSION_CONSUMABLES, GEMS
else:
    from curated import CONSUMABLES, ENCHANT_PROCS, PROFESSION_CONSUMABLES
ENCHANT_PROCS = dict(ENCHANT_PROCS, **RUNE_PROCS)
crafts = early_crafts
ENCH, ench_str, _ = dbc_load(os.path.join(BUILD, "dbc", "SpellItemEnchantment.dbc"))
GLYPH_PROPS = dbc_load(os.path.join(BUILD, "dbc", "GlyphProperties.dbc"))[0]
EXTRA = set(SRC.get("extra", []))
CLASSIC_ID, CLASSIC_SPELL = 23728, 26000  # the first ids of The Burning Crusade's items and profession spells
ARMOR_SLOTS = {1: "HEAD", 3: "SHOULDER", 5: "CHEST", 20: "CHEST", 6: "WAIST", 7: "LEGS", 8: "FEET", 9: "WRIST", 10: "HANDS",
               16: "BACK", 11: "FINGER"}
TWO_HAND, RANGED_GUNS = {1, 5, 6, 8, 10}, {2, 3, 18}


def enchant_stats(e):
    """What an enchant gives, in the profile stat keys; 'proc' names a proc ENCHANT_PROCS can value."""
    r = ENCH.get(e)
    s = collections.defaultdict(float)
    if not r:
        return s, None
    proc = None
    for k in range(3):
        kind, pts, arg = r[2 + k], i32(r[5 + k]), r[11 + k]
        if kind == 5 and arg in STAT:
            s[STAT[arg]] += pts
        elif kind == 3:
            before = dict(s)
            spell_stats(arg, s)
            # an equip spell that gives no stats is a proc (Black Magic, Berserking): named, for ENCHANT_PROCS
            if dict(s) == before:
                proc = ench_str(r[14])
        elif kind == 2:
            s["wdmg"] += pts
        elif kind == 4 and arg == 0:
            s["armor"] += pts
        elif kind == 1:
            proc = ench_str(r[14])
        elif kind == 8:
            # a prismatic socket (Blacksmithing's on bracers and gloves): worth a gem, the addon's own pick
            s["socket"] += 1
    # a proc the stats read as next to nothing (Lightweave Embroidery's equip spell reads as a point of spirit)
    if proc is None and ench_str(r[14]) in ENCHANT_PROCS:
        proc = ench_str(r[14])
    return s, proc


def weapon_mask(sid):
    """The weapon types (subclass bits) an enchanting spell fits, or 0 for any (or not a weapon)."""
    r = SPELLS.get(sid)
    if not r or i32(r[68]) != 2:
        return 0
    return r[69] & 0x1FFFFF


def enchant_slots(sid):
    """The slots a spell can enchant: armor slots, 'SHIELD', 'WEAPON', '2H' (two-handers only) or 'RANGED'."""
    r = SPELLS.get(sid)
    if not r:
        return set()
    cls, sub, inv = i32(r[68]), r[69], r[70]
    if cls == 4:
        out = {name for bit, name in ARMOR_SLOTS.items() if inv & (1 << bit)}
        if sub & (1 << 6) and not inv:
            out.add("SHIELD")
        return out
    if cls == 2:
        subs = {b for b in range(21) if sub & (1 << b)}
        if subs and subs <= RANGED_GUNS:
            return {"RANGED"}
        if subs and subs <= TWO_HAND:
            return {"TWOHAND"}
        return {"WEAPON"}
    return set()


extra_items = set()
options = collections.defaultdict(list)   # slot -> [lua]
known = set()

# enchants an enchanter puts on (the realm's Classic recipes, up to Artisan)
for e in sorted(crafts.enchants):
    # Classic's own recipes: The Burning Crusade and Wrath added a few at 300 and below
    # (The Burning Crusade's list: up to Master, Classic's own enchants included)
    ways = [w for w in crafts.enchanted_by(e) if w[0] == 333 and (w[1] <= (450 if WOTLK else 375) if TBC else (w[1] <= CLASSIC_CAP and w[2] < CLASSIC_SPELL
            and (not w[3] or w[3] < CLASSIC_ID)))]
    if not ways or e not in ENCH:
        continue
    known.add(e)
    skill, rank, sid, recipe = ways[0]
    for slot in enchant_slots(sid):
        # (a ring enchant only an enchanter can put on, and only on their own rings)
        own = WOTLK and slot == "FINGER"
        options[slot].append("{ e = %d, spell = %d, level = %d, sub = %d%s, ways = { %s } }" % (
            e, sid, ENCH[e][37], weapon_mask(sid), ", self = true" if own else "",
            recipe_way(skill, rank, sid, recipe, "Enchanting", bop=own)))

# Wrath: what other professions put on their own gear (Tailoring's embroideries, Leatherworking's fur linings,
# Engineering's tinkers, Inscription's shoulder inscriptions, Blacksmithing's extra sockets): for the crafter alone
SELF_PROFS = {164, 165, 197, 202, 773}
for e in sorted(crafts.enchants) if WOTLK else []:
    ways = [w for w in crafts.enchanted_by(e) if w[0] in SELF_PROFS and 375 < w[1] <= 450]
    if not ways or e not in ENCH:
        continue
    known.add(e)
    skill, rank, sid, recipe = ways[0]
    for slot in enchant_slots(sid):
        options[slot].append("{ e = %d, spell = %d, level = %d, sub = %d, self = true, ways = { %s } }" % (
            e, sid, ENCH[e][37], weapon_mask(sid), recipe_way(skill, rank, sid, recipe, bop=True)))

# a death knight's runes: in place of a weapon enchant, free at a Runeforge (curated.RUNES: spell, level, what it does)
for sid, (level, text) in sorted(RUNES.items()):
    e = SPELLS[sid][110]
    known.add(e)
    options["WEAPON"].append("{ e = %d, spell = %d, level = %d, classes = %d, sub = %d, rune = %s, ways = { { \"X\", "
                             "\"Runeforging\", 0, 0, 0, %s, 0 } } }" % (
        e, sid, level, CLASS_BIT["DEATHKNIGHT"], weapon_mask(sid), lstr(text),
        lstr("your death knight trainer teaches it; any Runeforge in Acherus: The Ebon Hold puts it on")))

# enchants that come as an item (arcanums, signets, armor kits, scopes)
for i in sorted(EXTRA):
    it = items[i]
    sid = it.get("spellid_1") or 0
    sp = SPELLS.get(sid)
    if not sp or it.get("spelltrigger_1") != 0 or 53 not in sp[71:74] or not sources.get(i):
        continue
    e = sp[110 + list(sp[71:74]).index(53)]
    if e not in ENCH:
        continue
    known.add(e)
    extra_items.add(i)
    allow = it["AllowableClass"]
    classes = 0 if allow in (-1, 0, 32767, 262143) else allow
    for slot in enchant_slots(sid):
        options[slot].append("{ e = %d, item = %d, level = %d, classes = %d, sub = %d }" % (
            e, i, max(ENCH[e][37], it["RequiredLevel"] or 0), classes, weapon_mask(sid)))

X = []
XH = [] if TBC else X
XH.append("-- Enchants, glyphs and consumables for JournalGearGuide, generated from the realm's world database and the")
XH.append("-- client's DBC files (tools/gen.py). Don't edit by hand: tools/curated.py has the hand-picked lists.")
XH.append("--")
XH.append("--   enchants[slot] = { { e = enchant, spell = enchanting spell or item = the item that puts it on,")
XH.append("--     sub = the weapon types it fits (subclass bits; 0 for any),")
XH.append("--     rune = what a death knight's rune does (Runeforging),")
XH.append("--                        level = level needed, classes = bit mask (0 = all), ways = { source, ... } } }")
XH.append("--                    slots: armor slots, SHIELD, WEAPON (any weapon), TWOHAND (two-handers) and RANGED (bows, guns)")
XH.append("--   enchantStats[enchant] = { stats } (wdmg = weapon damage), with proc = value by profile for procs")
XH.append("--   extraItems[id] = { name, quality, required level, sources } (sources as in Data.lua)")
XH.append("--   enchantNames[enchant] = \"what it gives\"")
XH.append("--   glyphs[profile] = { major = { { item, glyph spell, Inscription skill, stage, level, \"talent\", \"name\" } },")
XH.append("--                       minor = { ... } }, best first")
XH.append("--   consumables[profile] = { { item, \"note\", later option, cheaper choice for item } }")
XH.append("--   elixirs[item] = 1 battle elixir, 2 guardian elixir, 3 both (a flask): one of each at a time")
XH.append("--   professionConsumables[profession] = { { item, skill needed to use it, \"what it's for\" } }")
XH.append("")
XH.append("local G = JournalGearGuide")
XH.append("")
if TBC:
    X.append("")
X.append(("G.enchants%s = {" % SFX) if TBC else "G.enchants = {")
for slot in sorted(options):
    X.append("\t%s = {" % slot)
    for o in options[slot]:
        X.append("\t\t%s," % o)
    X.append("\t},")
X.append("}")
X.append("")
for b in sorted(SOCKET_BONUSES):
    if b in ENCH:
        known.add(b)
X.append(merge_open("enchantStats"))
for e in sorted(known):
    st, proc = enchant_stats(e)
    st = {k: (round(v, 1) if v != int(v) else int(v)) for k, v in st.items() if v}
    if proc and proc in ENCHANT_PROCS:
        st["proc"] = 1
    X.append("\t[%d] = %s, -- %s" % (e, ltable(st), ench_str(ENCH[e][14])))
X.append(merge_close("enchantStats"))
X.append("")
X.append(merge_open("enchantNames"))
for e in sorted(known):
    X.append("\t[%d] = %s," % (e, lstr(ench_str(ENCH[e][14]))))
X.append(merge_close("enchantNames"))
X.append("")
X.append(merge_open("enchantProcs"))
for e in sorted(known):
    proc = enchant_stats(e)[1]
    if proc in ENCHANT_PROCS:
        X.append("\t[%d] = %s, -- %s" % (e, ltable(ENCHANT_PROCS[proc]), proc))
X.append(merge_close("enchantProcs"))

# glyphs (Classic's file only: they're the level 80 builds', whatever the list)
_glyph_mark = len(X)
X.append("")
X.append("G.glyphs = {")
for prof, kinds in ({} if TBC else GLYPHS).items():
    X.append("\t%s = {" % prof)
    for kind in ("major", "minor"):
        rows = []
        for entry in kinds[kind]:
            name, talent = (entry, "") if isinstance(entry, str) else entry
            for i in byname.get(name, []):
                it = items[i]
                if it["class"] != 16:
                    continue
                sp = SPELLS.get(it.get("spellid_1") or 0)
                gp = sp and next((GLYPH_PROPS.get(sp[110 + k]) for k in range(3) if sp[71 + k] == 74), None)
                ways = crafts.made_by(i)
                if not gp or not ways:
                    continue
                rank = ways[0][1]
                rows.append("{ %d, %d, %d, %d, %d, %s, %s }," % (i, gp[1], rank, stage_of_rank(rank), it["RequiredLevel"], lstr(talent), lstr(name)))
                break
            else:
                print("glyph not found:", name, file=sys.stderr)
        X.append("\t\t%s = {" % kind)
        for row in rows:
            X.append("\t\t\t%s" % row)
        X.append("\t\t},")
    X.append("\t},")
X.append("}")

if TBC:
    del X[_glyph_mark:]

# consumables: flasks and elixirs first (still best first among them), then the rest in the list's order
_groups = collections.defaultdict(int)
for r in db["spell_group"].rows:
    if r["id"] in (1, 2):
        _groups[r["spell_id"]] |= r["id"]
X.append("")
X.append(("G.consumables%s = {" % SFX) if TBC else "G.consumables = {")
for prof, lst in CONSUMABLES.items():
    X.append("\t%s = {" % prof)
    rows = []
    for n, entry in enumerate(lst):
        opts = []
        for name, note in consumable_options(entry):
            # a spell of your own (a Shaman's weapon imbue): its id, negative
            if name.startswith("spell:"):
                opts.append((-int(name[6:]), note, name))
                continue
            # (of two with a name, one the realm sells first: Warden's Arrow)
            ids = sorted([i for i in byname.get(name, []) if i in EXTRA], key=lambda i: not sources.get(i))
            if not ids:
                print("consumable not found:", name, file=sys.stderr)
                continue
            extra_items.add(ids[0])
            opts.append((ids[0], note, name))
        if opts:
            rows.append((0 if opts[0][0] > 0 and _groups.get(items[opts[0][0]].get("spellid_1") or 0) else 1, n, opts))
    # Potions: one per fight (one drunk just before the pull doesn't count). Where a list has two or more, each
    # in-fight one says so: the first the recommended one, a mana potion only for fights heavy on mana.
    def _potion(i):
        return i > 0 and items[i]["class"] == 0 and items[i]["subclass"] == 1
    _pots = [r for r in rows if _potion(r[2][0][0])]
    if len(_pots) >= 2:
        _fight = sorted([r for r in _pots if not r[2][0][1].startswith("Drink it just before the pull")], key=lambda r: r[1])
        for k, r in enumerate(_fight):
            note = ("The recommended one potion per fight." if k == 0 else
                    "One potion per fight. For mana intensive fights only." if "Mana" in r[2][0][2] else
                    "One potion per fight.")
            r[2][:] = [(i, note, name) for i, _, name in r[2]]
    # { id, note, alternative: the entry's later options, shown when the ones before them aren't open yet,
    #   the item it's the cheaper choice for (a Cheaper pair: both shown) }; a negative id is a spell of your own
    for _, n, opts in sorted(rows, key=lambda r: r[0]):
        pair = isinstance(lst[n], Cheaper) and len(opts) == 2
        for k, (i, note, name) in enumerate(opts):
            if pair and k:
                # (a feast after the spec's own food: the one to eat when someone sets it out)
                feast = ", feast = true" if isinstance(lst[n], Feast) else ""
                X.append("\t\t{ %d, %s, false, %d%s }, -- %s" % (i, lstr(note), opts[0][0], feast, name))
            else:
                # a weapon imbue (a spell whose effect is a temporary enchant: 54) takes an oil's or a stone's place
                sp = SPELLS.get(-i) if i < 0 else None
                imbue = ", imbue = true" if sp and 54 in (sp[71], sp[72], sp[73]) else ""
                X.append("\t\t{ %d, %s%s%s }, -- %s" % (i, lstr(note), ", true" if k else "", imbue, name))
    X.append("\t},")
X.append("}")


X.append("")
X.append(merge_open("elixirs"))
_cons = {o[0] for lst in CONSUMABLES.values() for e in lst for o in consumable_options(e)}
for i in sorted(extra_items):
    g = _groups.get(items[i].get("spellid_1") or 0)
    if g and items[i]["name"] in _cons:
        X.append("\t[%d] = %d, -- %s" % (i, g, items[i]["name"]))
X.append(merge_close("elixirs"))
# ammo: 2 arrows (bows and crossbows), 3 bullets (guns), shown only for the ranged weapon you have on
X.append(merge_open("ammo"))
for i in sorted(extra_items):
    if items[i]["class"] == 6 and items[i]["subclass"] in (2, 3) and items[i]["name"] in _cons:
        X.append("\t[%d] = %d, -- %s" % (i, items[i]["subclass"], items[i]["name"]))
X.append(merge_close("ammo"))
# stones and the like: the weapon types they go on (Spell.dbc's weapon subclass mask: a sharpening stone's swords,
# axes, polearms and daggers, a weightstone's maces, staves and fist weapons), shown only for the one you have on
X.append(merge_open("whet"))
for i in sorted(extra_items):
    sp = SPELLS.get(items[i].get("spellid_1") or 0)
    if sp and sp[68] == 2 and sp[69] and items[i]["name"] in _cons:
        X.append("\t[%d] = %d, -- %s" % (i, sp[69], items[i]["name"]))
X.append(merge_close("whet"))
X.append("")
X.append(("G.professionConsumables%s = {" % SFX) if TBC else "G.professionConsumables = {")
for prof, lst in PROFESSION_CONSUMABLES.items():
    skill = next(k for k, v in PROFESSIONS.items() if v == prof)
    X.append("\t[%d] = { -- %s" % (skill, prof))
    for e in lst:
        # (name, note) or (name, note, the roles it's for)
        name, note, roles = (tuple(e) + (None,))[:3]
        ids = [i for i in byname.get(name, []) if i in EXTRA]
        if not ids:
            print("profession consumable not found:", name, file=sys.stderr)
            continue
        extra_items.add(ids[0])
        X.append("\t\t{ %d, %d, %s%s }, -- %s" % (ids[0], items[ids[0]]["RequiredSkillRank"] or 0, lstr(note),
                                                    (", { %s }" % ", ".join("[%s] = true" % lstr(r) for r in roles)) if roles else "",
                                                    name))
    X.append("\t},")
X.append("}")


# gems (The Burning Crusade): what each one gives and its colour, and the picks for each spec
GEM_PROPS = dbc_load(os.path.join(BUILD, "dbc", "GemProperties.dbc"))[0] if TBC else {}


def meta_conditions(e):
    """A meta gem's requirement as { colour, comparator, other colour, count } rows (colours 2 red, 3 yellow, 4 blue;
    comparator 5: at least count of colour, 3: more of colour than of other colour)."""
    import struct
    cid = ENCH[e][34] if e in ENCH else 0
    if not cid:
        return []
    d = open(os.path.join(BUILD, "dbc", "SpellItemEnchantmentCondition.dbc"), "rb").read()
    n = struct.unpack("<I", d[4:8])[0]
    for k in range(n):
        r = d[20 + k * 64:20 + (k + 1) * 64]
        if struct.unpack("<I", r[:4])[0] == cid:
            color, comp, cc, rt = list(r[4:9]), list(r[29:34]), list(r[34:39]), struct.unpack("<5I", r[39:59])
            return [(color[j], comp[j], cc[j], rt[j]) for j in range(5) if color[j]]
    return []


if TBC:
    X.append("")
    X.append("-- gemInfo[id] = { colour bits it matches (1 meta, 2 red, 4 yellow, 8 blue), enchant, stats, meta = { { colour,")
    X.append("--   comparator, other colour, count } } }; gems[profile] = { red = { entries }, yellow, blue, meta }, entries")
    X.append("--   as the consumables' ({ id, note, later option, cheaper choice for })")
    gem_ids = set()
    X.append("G.gemsWotLK = {" if WOTLK else "G.gems = {")
    for prof, cols in GEMS.items():
        X.append("\t%s = {" % prof)
        for col in ("red", "yellow", "blue", "meta"):
            X.append("\t\t%s = {" % col)
            for entry in cols.get(col, []):
                opts = []
                for name, note in consumable_options(entry):
                    ids = [i for i in byname.get(name, []) if i in EXTRA]
                    if not ids:
                        print("gem not found:", name, file=sys.stderr)
                        continue
                    opts.append((ids[0], note, name))
                    gem_ids.add(ids[0])
                pair = isinstance(entry, Cheaper) and len(opts) == 2
                for k, (i, note, name) in enumerate(opts):
                    if pair and k:
                        X.append("\t\t\t{ %d, %s, false, %d }, -- %s" % (i, lstr(note), opts[0][0], name))
                    else:
                        X.append("\t\t\t{ %d, %s%s }, -- %s" % (i, lstr(note), ", true" if k else "", name))
            X.append("\t\t},")
        X.append("\t},")
    X.append("}")
    X.append(merge_open("gemInfo") if WOTLK else "G.gemInfo = {")
    for i in sorted(gem_ids):
        gp = GEM_PROPS.get(items[i].get("GemProperties") or 0)
        if not gp:
            continue
        e = gp[1]
        st, _ = enchant_stats(e)
        st = {k: (round(v, 1) if v != int(v) else int(v)) for k, v in st.items() if v}
        meta = meta_conditions(e)
        extra_items.add(i)
        need = (", skill = %d, rank = %d" % (items[i]["RequiredSkill"], items[i]["RequiredSkillRank"])) if items[i].get("RequiredSkill") else ""
        X.append("\t[%d] = { %d, %d, %s%s%s }, -- %s" % (i, gp[4], e, ltable(st),
                 (", meta = { %s }" % ", ".join("{ %d, %d, %d, %d }" % m for m in meta)) if meta else "", need, items[i]["name"]))
    X.append(merge_close("gemInfo") if WOTLK else "}")


def extra_src_lua(i):
    out = [src_lua(i, False)[2:-2]]
    for s in sources.get(i, []):
        if s["k"] == "X":
            out.append(recipe_way(s["skill"], s["rank"], s["spell"], s["recipe"]))
            break
    return "{ " + ", ".join(o for o in out if o) + " }"


X.append("")
X.append(merge_open("extraItems"))
for i in sorted(extra_items):
    it = items[i]
    X.append("\t[%d] = { %s, %d, %d, %s }," % (i, lstr(it["name"]), it["Quality"], it["RequiredLevel"] or 0, extra_src_lua(i)))
X.append(merge_close("extraItems"))

_talent_mark = len(X)
# level 80 talent builds for DragonUI (tools/talentbuilds.py): per tree, { tier, column, rank }
from talentbuilds import all_builds
X.append("")
X.append("G.talentBuilds = {")
for key, (cls, name, trees) in all_builds().items():
    X.append("\t[%s] = { class = %s, name = %s, ranks = {" % (lstr(key), lstr(cls), lstr(name)))
    for t in trees:
        X.append("\t\t{ " + ", ".join("{ %d, %d, %d }" % x for x in t) + " },")
    X.append("\t} },")
X.append("}")

# hunter pets (tools/pets.py): the Ferocity build by the pet's points, and where to tame a wolf
from pets import pet_builds, wolves
X.append("")
X.append("-- petBuilds[points] = { { tier, column, rank } }: the Ferocity tree's")
X.append("G.petBuilds = {")
for points, b in sorted(pet_builds().items()):
    X.append("\t[%d] = { %s }," % (points, ", ".join("{ %d, %d, %d }" % x for x in b)))
X.append("}")
X.append("-- petWolves = { { name, min level, max level, zone, kind (\"\", \"rare\" or \"spirit\": a spirit beast) } }")
X.append("G.petWolves = {")
for w in wolves(db):
    X.append("\t{ %s, %d, %d, %s, %s }," % (lstr(w[0]), w[1], w[2], lstr(w[3]), lstr(w[4])))
X.append("}")

# weapon skills (tools/weaponskills.py): who can learn which, and where
from weaponskills import weapon_skills
from profiles import WEAPON_SKILL as _WS
_skills, _cities = weapon_skills()
X.append("")
X.append("-- weaponSkills[spell] = { name, weapon subclass, the skill window's name, cost (copper), level, classes (bit mask) }")
X.append("G.weaponSkills = {")
for sp, (name, sub, line, cost, level) in sorted(_skills.items(), key=lambda kv: kv[1][0]):
    X.append("\t[%d] = { %s, %d, %s, %d, %d, %d }," % (sp, lstr(name), sub, lstr(line), cost, level,
                                                    sum(CLASS_BIT[c] for c, subs in _WS.items() if sub in subs)))
X.append("}")
X.append("-- weaponMasters[side] = { { city, { spells taught there } } }")
X.append("G.weaponMasters = {")
for side in ("Alliance", "Horde"):
    X.append("\t%s = {" % side)
    for s_, city, spells in _cities:
        if s_ == side:
            X.append("\t\t{ %s, { %s } }," % (lstr(city), ", ".join(str(x) for x in spells)))
    X.append("\t},")
X.append("}")

# talents that add spell hit, for the hit cap (tools/talentbuilds.py talent_hit)
from talentbuilds import talent_hit
X.append("")
X.append("-- talentHit[class] = { { tree, tier, column, % per rank, school mask, kind } }")
X.append("G.talentHit = {")
for cls, rows in sorted(talent_hit().items()):
    X.append("\t%s = { %s }," % (cls, ", ".join("{ %d, %d, %d, %d, %d, %s }" % (r[:5] + (lstr(r[5]),)) for r in rows)))
X.append("}")
if TBC:
    del X[_talent_mark:]
    L.extend(X)
    open(os.path.join(HERE, "..", "JournalGearGuide", "DataWotLK.lua" if WOTLK else "DataTBC.lua"), "w").write("\n".join(L) + "\n")
else:
    open(os.path.join(HERE, "..", "JournalGearGuide", "Extras.lua"), "w").write("\n".join(X) + "\n")
print("extras: %d enchants, %d items" % (len(known), len(extra_items)), file=sys.stderr)
