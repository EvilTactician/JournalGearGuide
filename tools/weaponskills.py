"""Weapon skills for the Gear tab: what each class can learn, and which weapon masters teach it.

The masters' lists are read from the realm's trainer tables; who can learn what is profiles.py's WEAPON_SKILL (the
same table that decides which weapons a class's list may hold). mod-individual-progression leaves the masters alone.
"""
import os, re
from sqlload import AC

# spell: (name, weapon subclass, the skill window's name)
SKILLS = {
    196: ("One-Handed Axes", 0, "Axes"), 197: ("Two-Handed Axes", 1, "Two-Handed Axes"), 264: ("Bows", 2, "Bows"),
    266: ("Guns", 3, "Guns"), 198: ("One-Handed Maces", 4, "Maces"), 199: ("Two-Handed Maces", 5, "Two-Handed Maces"),
    200: ("Polearms", 6, "Polearms"), 201: ("One-Handed Swords", 7, "Swords"),
    202: ("Two-Handed Swords", 8, "Two-Handed Swords"), 227: ("Staves", 10, "Staves"),
    15590: ("Fist Weapons", 13, "Fist Weapons"), 1180: ("Daggers", 15, "Daggers"), 2567: ("Thrown", 16, "Thrown"),
    5011: ("Crossbows", 18, "Crossbows"),
}
# city: its masters, each side's nearest first (Silvermoon City's list is Eversong Woods' master's too)
MASTERS = [("Alliance", "Stormwind", [11867]), ("Alliance", "Ironforge", [11865, 13084]), ("Alliance", "Darnassus", [11866]),
           ("Alliance", "The Exodar", [16773]),
           ("Horde", "Orgrimmar", [2704, 11868]), ("Horde", "Undercity", [11870]), ("Horde", "Thunder Bluff", [11869]),
           ("Horde", "Silvermoon City", [16621])]


def _rows(table):
    s = open(os.path.join(AC, table + ".sql"), encoding="utf-8").read()
    return [tuple(int(x) for x in r.split(",")) for r in re.findall(r"^\((-?\d+(?:,-?\d+)+)\)[,;]", s, re.M)]


def weapon_skills():
    """({ spell: (name, subclass, window name, cost, level) }, [(side, city, [spells])])"""
    trainer = dict(r[:2] for r in _rows("creature_default_trainer"))
    teaches = {}
    for r in _rows("trainer_spell"):
        teaches.setdefault(r[0], {})[r[1]] = (r[2], r[8])
    cities, terms = [], {}
    for side, city, npcs in MASTERS:
        spells = set()
        for n in npcs:
            assert n in trainer and teaches.get(trainer[n]), "no weapon master %d" % n
            for sp, t in teaches[trainer[n]].items():
                assert sp in SKILLS, "weapon master %d teaches %d" % (n, sp)
                assert terms.setdefault(sp, t) == t, "spell %d's price differs by master" % sp
                spells.add(sp)
        cities.append((side, city, sorted(spells, key=lambda x: SKILLS[x][0])))
    for side in ("Alliance", "Horde"):
        missing = set(SKILLS) - set().union(*[set(c[2]) for c in cities if c[0] == side])
        assert not missing, "%s can't learn %s" % (side, missing)
    return {sp: SKILLS[sp] + terms[sp] for sp in SKILLS}, cities


if __name__ == "__main__":
    s, c = weapon_skills()
    print(s)
    for x in c:
        print(x[0], x[1], [s[i][0] for i in x[2]])
