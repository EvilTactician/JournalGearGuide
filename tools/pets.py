"""Hunter pets for the Gear tab's Pet section: the Ferocity talent build, and where to tame a wolf.

The realm runs Wrath of the Lich King's pet rules at every stage (pet talents from pet level 20, no loyalty or
training points), so these hold in every expansion's list.

Builds: Warcraft Tavern's Ferocity build (the guide's 20 points for Beast Mastery, whose Beast Mastery talent gives
the pet 4 more; the other specs' 16 leave out Boar's Speed, Shark Attack and Wild Hunt's second point). Stored by
tier and column from 1, like the class builds (talentbuilds.py), and checked against Talent.dbc's Ferocity tree:
3 points per tier above a talent, the talents it needs first, ranks within their maximum.

Wolves: every tameable wolf with at least 5 spawns in the open world, in the zone most of them stand in (cities
left out: their map's bounds take in the land around them); the rares and the spirit beasts by hand, with the zones
they roam (one or few spawns sit badly with the map bounds).
"""
import os, struct, collections
from dbc import load

HERE = os.path.dirname(os.path.abspath(__file__))
BUILD = os.environ.get("GEARBIS_BUILD", os.path.join(HERE, "build"))

FEROCITY_TAB = 410
# (tier, column, rank), from 1
_BASE = [(1, 1, 2), (1, 2, 1), (2, 2, 1), (2, 3, 3), (3, 1, 3), (4, 3, 3), (5, 1, 1), (5, 3, 1)]
PET_BUILDS = {
    16: _BASE + [(6, 3, 1)],
    20: _BASE + [(2, 4, 1), (6, 1, 2), (6, 3, 2)],
}

RARE_WOLVES = [("Timber", "Dun Morogh"), ("Gorefang", "Silverpine Forest"), ("Mist Howler", "Ashenvale"),
               ("Lupos", "Duskwood"), ("Barnabus", "Badlands"), ("Snarler", "Feralas"),
               ("Old Cliff Jumper", "Hillsbrad Foothills"), ("Death Howl", "Felwood"), ("Deathmaw", "Burning Steppes")]
SPIRIT_BEASTS = [("Arcturis", "Grizzly Hills"), ("Loque'nahak", "Sholazar Basin"), ("Gondria", "Zul'Drak"),
                 ("Skoll", "The Storm Peaks")]
CITIES = {"Shattrath City", "Undercity", "Thunder Bluff", "Orgrimmar", "Stormwind City", "Ironforge", "Darnassus",
          "Dalaran", "Silvermoon City", "The Exodar"}


def _tree(tab):
    T, _, _ = load(os.path.join(BUILD, "dbc", "Talent.dbc"))
    rows = {}
    for t in T.values():
        if t[1] == tab:
            # Dash and Dive share a cell (each family has one): either will do here
            rows.setdefault((t[2] + 1, t[3] + 1), {"id": t[0], "max": len([r for r in t[4:13] if r]),
                                                   "prereq": t[13]})
    return rows


def pet_builds():
    """points -> [(tier, column, rank)], each checked; raises on a bad one."""
    cells = _tree(FEROCITY_TAB)
    byid = {c["id"]: k for k, c in cells.items()}
    for points, build in PET_BUILDS.items():
        rank = {(t, c): r for t, c, r in build}
        errs = []
        for (t, c), r in rank.items():
            cell = cells.get((t, c))
            if not cell or r > cell["max"]:
                errs.append("no such talent, or rank over max")
                continue
            if sum(v for (tt, _), v in rank.items() if tt < t) < 3 * (t - 1):
                errs.append("tier not open")
            need = byid.get(cell["prereq"])
            if need and rank.get(need, 0) < cells[need]["max"]:
                errs.append("needs another talent first")
        if sum(rank.values()) != points:
            errs.append("%d points, not %d" % (sum(rank.values()), points))
        if errs:
            raise SystemExit("pet build %d: %s" % (points, ", ".join(sorted(set(errs)))))
    return {p: sorted(b) for p, b in PET_BUILDS.items()}


def _zones():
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


def wolves(db):
    """[(name, min level, max level, zone, kind)]: kind "" a common wolf, "rare", or "spirit" (a spirit beast)."""
    zones = _zones()
    names = load(os.path.join(BUILD, "dbc", "AreaTable.dbc"))

    def zone(m, x, y):
        fits = [(abs((z[3] - z[2]) * (z[5] - z[4])), z) for z in zones
                if z[0] == m and z[2] <= y <= z[3] and z[4] <= x <= z[5]]
        if not fits:
            return None
        row = names[0].get(min(fits)[1][1])
        return names[1](row[11]) if row else None

    ct = {r["entry"]: r for r in db["creature_template"].rows}
    where = collections.defaultdict(collections.Counter)
    for r in db["creature"].rows:
        t = ct.get(r["id1"])
        if not t or t.get("family") not in (1, 46) or not (t.get("type_flags") or 0) & 1:
            continue
        if r["map"] not in (0, 1, 530, 571):
            continue
        z = zone(r["map"], r.get("position_x") or 0, r.get("position_y") or 0)
        if z:
            where[r["id1"]][z] += 1
    by_name = {}
    for e in where:
        by_name.setdefault(ct[e]["name"], []).append(e)
    out = []
    hand = {n for n, _ in RARE_WOLVES} | {n for n, _ in SPIRIT_BEASTS}
    seen = set()
    for e, c in where.items():
        t = ct[e]
        total = sum(c.values())
        if t["name"] in hand or t["family"] != 1 or total < 5:
            continue
        top = c.most_common(1)[0][1]
        for z, n in c.most_common():
            if z in CITIES or (n < 0.25 * total and n != top):
                continue
            key = (t["name"], z)
            if key not in seen:
                seen.add(key)
                out.append((t["name"], t["minlevel"], t["maxlevel"], z, ""))
    for kind, lst in (("rare", RARE_WOLVES), ("spirit", SPIRIT_BEASTS)):
        for n, z in lst:
            es = by_name.get(n)
            if not es:
                raise SystemExit("pet: no tameable %s on the realm" % n)
            t = ct[es[0]]
            out.append((n, t["minlevel"], t["maxlevel"], z, kind))
    out.sort(key=lambda w: (w[1], w[0], w[3]))
    return out
