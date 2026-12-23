"""Spec profiles: stat weights and weapon rules. Shared by the data build (prefilter) and Profiles.lua (runtime)."""

# Stat keys:
# agi str int spi sta ap rap fap hit mhit shit crit mcrit scrit haste mhaste shaste sp heal dmg mp5
# def dodge parry block bv exp arp spen armor   + weapon: dps (main hand) / odps (off hand) / rdps (ranged)
MELEE = dict(ap=1.0, wskill=0.5, hit=1.6, mhit=1.6, crit=1.3, mcrit=1.3, haste=0.8, mhaste=0.8, arp=0.3, exp=1.0, sta=0.1)
CASTER = dict(sp=1.0, dmg=1.0, hit=1.2, shit=1.2, crit=0.6, scrit=0.6, haste=0.6, shaste=0.6, sta=0.1, spen=0.1)
HEALER = dict(sp=1.0, heal=1.0, mp5=1.5, crit=0.4, scrit=0.4, haste=0.4, shaste=0.4, sta=0.05)
# The Burning Crusade's lists (wtbc): ratings per point at level 70, where each is worth less than at 60 and haste
# and expertise matter more; resilience is PvP-only and worth nothing here.
MELEE_TBC = dict(ap=1.0, hit=1.4, mhit=1.4, crit=1.1, mcrit=1.1, haste=1.3, mhaste=1.3, arp=0.25, exp=1.5, sta=0.1)
# The realm's rules are 3.3.5's: The Burning Crusade's +healing and +damage items give spell power, and haste
# speeds casts and channels but not damage over time.
CASTER_TBC = dict(sp=1.0, dmg=1.0, hit=1.3, shit=1.3, crit=0.6, scrit=0.6, haste=0.7, shaste=0.7, sta=0.1, spen=0.1)
HEALER_TBC = dict(sp=1.0, heal=1.0, mp5=1.2, crit=0.5, scrit=0.5, haste=0.6, shaste=0.6, sta=0.05)
# tanks: defense counts only up to the cap (490 skill at 70)
TANK_TBC = dict(sta=1.0, armor=0.06, **{"def": 1.3}, dodge=1.0, parry=0.9, block=0.5, bv=0.4, hit=0.4, mhit=0.4,
                exp=0.5, agi=0.5, str=0.4)
TANK = dict(sta=1.0, armor=0.06, **{"def": 1.2}, dodge=1.0, parry=0.9, block=0.5, bv=0.3, hit=0.3, mhit=0.3, exp=0.4)


HUNTER_W = dict(agi=1.6, rap=1.0, wskill=0.2, ap=0.3, hit=1.4, mhit=1.4, crit=0.9, mcrit=0.9, haste=0.6, mhaste=0.6,
                arp=0.3, int=0.3, sta=0.1, mp5=0.5, rdps=12, dps=0.3, odps=0.2)


# The Burning Crusade's hunters: an item's attack power counts for ranged attacks too. Agility is attack power and
# crit; hit up to the cap; ranged haste multiplies with the quiver's. The melee weapon only carries stats (a little
# for melee weaving).
HUNTER_TBC = dict(agi=2.2, ap=1.0, rap=1.0, hit=1.6, mhit=1.6, crit=1.3, mcrit=1.3, haste=1.1, mhaste=1.1, arp=0.3,
                  int=0.2, sta=0.1, mp5=0.4, rdps=14, dps=0.5, odps=0.3)


# Wrath of the Lich King's lists (wwotlk): ratings per point at level 80. Armor penetration grows with gear (it's
# close to the best stat by Icecrown), hit and expertise count up to their caps (Enhance.lua's caps), haste
# matters for energy and poisons.
MELEE_WOTLK = dict(ap=1.0, hit=1.9, mhit=1.9, crit=1.15, mcrit=1.15, haste=1.35, mhaste=1.35, arp=1.3, exp=1.7, sta=0.1)
# Casters and healers at level 80: spell power is the yardstick, hit counts up to its cap (Enhance.lua's caps).
CASTER_WOTLK = dict(sp=1.0, dmg=1.0, hit=1.6, shit=1.6, crit=0.7, scrit=0.7, haste=0.85, shaste=0.85, sta=0.05, spen=0.05)
HEALER_WOTLK = dict(sp=1.0, heal=1.0, crit=0.5, scrit=0.5, haste=0.7, shaste=0.7, int=0.45, spi=0.4, mp5=0.5, sta=0.05)
# Wrath tanks: flat weights, as The Burning Crusade's (no cap maths): defense (to 540 a raid tank's first need),
# stamina, then avoidance, block value, expertise and hit for threat
TANK_WOTLK = dict(sta=1.0, armor=0.05, **{"def": 1.3}, dodge=1.0, parry=0.9, block=0.5, bv=0.5, hit=0.5, mhit=0.5,
                  exp=0.7, agi=0.5, str=0.5)
# Wrath's Enhancement (Warcraft Tavern's Standard build): agility and intellect both give attack power (Mental
# Dexterity), haste, hit to the spells' cap, expertise; spell power little next to its Spellhance build
SHAMAN_ENH_WOTLK = dict(MELEE_WOTLK, agi=1.6, str=1.1, int=1.1, haste=1.5, mhaste=1.5, crit=0.9, mcrit=0.9, arp=0.6, exp=1.6,
                        sp=0.4)
# Wrath's Fury, with one-handers or Titan's Grip
WARRIOR_FURY_WOTLK = dict(MELEE_WOTLK, str=2.4, agi=1.4, crit=1.35, mcrit=1.35, arp=1.5, haste=1.0, mhaste=1.0, armor=0.03,
                          dps=8, odps=4.5, rdps=0.3)
# Wrath hunters: ranged attack power is the yardstick. Hit counts up to its cap, armor penetration grows with gear
# (most for Marksmanship), the ranged weapon's damage counts most; the melee weapon only carries stats.
HUNTER_WOTLK = dict(agi=1.4, ap=1.0, rap=1.0, hit=1.9, mhit=1.9, crit=0.95, mcrit=0.95, haste=0.8, mhaste=0.8, arp=1.0,
                    int=0.25, sta=0.05, mp5=0.4, rdps=12, dps=0.3, odps=0.2)


def w(base, **extra):
    d = dict(base)
    d.update(extra)
    return d


# weapons: "dw" dual wield, "tg" dual wield with two-handers too (Titan's Grip), "2h" two-hander only, "caster" one-hand + held/shield or a staff, "tank" one-hand + shield,
# "hunter" melee stat stick + ranged.  mh/oh = weapon subclasses allowed there (None = any the class can use).
# ranged: "ranged" bows/guns/crossbows/thrown, "wand", "relic".
# speed: per hand ("mh", "oh", "ranged"), (speed, worth per second away from it, "slow" or "fast"[, most it can take]):
# weapons slower ("fast": quicker) than that speed lose that much of their value per second, up to a tenth unless
# given. Hand-picked items are left alone.
PROFILES = {
    "ROGUE_SWORDS": dict(cls="ROGUE", name="Swords & maces", role="Melee damage", weapons="dw",
                         mh={0, 4, 7, 13}, oh={0, 4, 7, 13, 15}, ranged="ranged",
                         # (an axe counts for less than a sword, mace or fist weapon: Sword Specialization's extra
                         # attacks are swords' only; Wrath's Hack and Slash takes axes too)
                         weapon_factor={0: 0.95},
                         speed={"mh": (2.6, 0.08, "slow"), "oh": (1.5, 0.08, "fast")},
                         w=w(MELEE, agi=1.6, str=1.0, dps=9, odps=4, rdps=0.5),
                         wtbc=w(MELEE_TBC, agi=1.7, str=1.0, dps=9, odps=4, rdps=0.5),
                         # Wrath: Combat, with axes (rogues' since 3.2: Hack and Slash) and fist weapons or daggers
                         # (Close Quarters Combat) in either hand
                         wwotlk=w(MELEE_WOTLK, agi=1.8, str=1.1, arp=1.5, dps=4.5, odps=2.6, rdps=0.4),
                         wotlk=dict(name="Combat", mh={0, 4, 7, 13, 15}, oh={0, 4, 7, 13, 15}, weapon_factor={},
                                    speed={"mh": (2.6, 0.08, "slow"), "oh": (1.8, 0.05, "fast")})),
    "ROGUE_DAGGERS": dict(cls="ROGUE", name="Daggers", role="Melee damage", weapons="dw",
                          mh={15}, oh={15}, ranged="ranged",
                          speed={"mh": (1.8, 0.05, "slow"), "oh": (1.4, 0.15, "fast")},
                          w=w(MELEE, agi=1.6, str=1.0, dps=9, odps=4, rdps=0.5),
                          wtbc=w(MELEE_TBC, agi=1.7, str=1.0, dps=9, odps=4, rdps=0.5),
                          # Wrath: Assassination (Mutilate: daggers in both hands; haste and hit for the poisons,
                          # armor penetration worth less than to Combat)
                          wwotlk=w(MELEE_WOTLK, agi=1.6, str=1.05, arp=0.9, haste=1.45, mhaste=1.45, exp=1.5,
                                   dps=2.6, odps=1.8, rdps=0.4),
                          wotlk=dict(name="Assassination")),
    "WARRIOR_ARMS": dict(cls="WARRIOR", name="Arms", role="Melee damage", weapons="2h", ranged="ranged",
                         w=w(MELEE, str=2.0, agi=1.0, dps=12, rdps=0.3),
                         # Armored to the Teeth (3.3.5): armor gives attack power
                         wtbc=w(MELEE_TBC, str=2.2, agi=1.0, armor=0.02, dps=10, rdps=0.3),
                         # Wrath: strength, armor penetration, crit (Deep Wounds), haste next to nothing; hit and
                         # expertise to their caps
                         wwotlk=w(MELEE_WOTLK, str=2.4, agi=1.3, crit=1.3, mcrit=1.3, arp=1.5, haste=0.9, mhaste=0.9,
                                  armor=0.03, dps=10, rdps=0.3)),
    # Whirlwind strikes with both hands and a slow weapon hits harder (a dagger's attack power counts as 1.7
    # speed), so slow weapons in both hands, slightly
    "WARRIOR_FURY": dict(cls="WARRIOR", name="Fury", role="Melee damage", weapons="dw", ranged="ranged",
                         speed={"mh": (2.6, 0.05, "slow"), "oh": (2.6, 0.05, "slow")},
                         w=w(MELEE, str=2.0, agi=1.0, dps=10, odps=5, rdps=0.3),
                         # Improved Berserker Stance (3.3.5): more strength; Precision's hit comes off the cap
                         wtbc=w(MELEE_TBC, str=2.4, agi=1.0, dps=9, odps=5, rdps=0.3),
                         # Wrath: armor penetration, crit (Flurry, Deep Wounds, Bloodsurge), expertise and hit to
                         # their caps, some haste
                         wwotlk=WARRIOR_FURY_WOTLK),
    # Fury with Titan's Grip (its 51st point): a two-hander or a one-hander in each hand (Engine's ROLE_TALENT)
    "WARRIOR_FURY_TG": dict(cls="WARRIOR", name="Fury (Titan's Grip)", role="Melee damage", weapons="tg",
                            ranged="ranged", w=w(MELEE, str=2.0, agi=1.0, dps=10, odps=5, rdps=0.3),
                            wtbc=w(MELEE_TBC, str=2.4, agi=1.0, dps=9, odps=5, rdps=0.3),
                            wwotlk=WARRIOR_FURY_WOTLK),
    "WARRIOR_PROT": dict(cls="WARRIOR", name="Protection", role="Tank", weapons="tank", ranged="ranged",
                         w=w(TANK, str=0.4, agi=0.6, ap=0.1, dps=2, rdps=0.1),
                         # Shield Block leans on block value; Vitality (3.3.5): strength, stamina and expertise
                         wtbc=w(TANK_TBC, str=0.5, agi=0.5, ap=0.15, bv=0.5, exp=0.7, dps=2, rdps=0.1),
                         # Wrath: stamina first, block value and rating (Shield Slam, Shield Block), expertise
                         wwotlk=w(TANK_WOTLK, str=0.6, block=0.6, bv=0.6, exp=0.8, dps=2, rdps=0.1)),
    # Death knights (from level 55): Bladed Armor (Blood) turns armor into attack power, strength is worth more with
    # their talents (Ravenous Dead, Endless Winter, Veteran of the Third War), and a slow weapon hits harder. A tank
    # wields a two-hander and can't block: strength gives parry (Forceful Deflection).
    "DEATHKNIGHT_BLOOD": dict(cls="DEATHKNIGHT", name="Blood (damage)", role="Melee damage", weapons="2h", ranged="relic",
                              w=w(MELEE, str=2.0, agi=1.0, armor=0.02, dps=12),
                              wtbc=w(MELEE_TBC, str=2.2, agi=1.0, armor=0.02, dps=10),
                              # Wrath: strength, armor penetration (Heart Strike, Death Strike), crit, expertise and hit
                              # to their caps
                              wwotlk=w(MELEE_WOTLK, str=2.4, agi=1.2, crit=1.2, mcrit=1.2, arp=1.5, haste=1.0,
                                       mhaste=1.0, armor=0.03, dps=10)),
    # Blood with its tanking talents (Engine's ROLE_TALENT: Spell Deflection)
    "DEATHKNIGHT_TANK": dict(cls="DEATHKNIGHT", name="Blood (tank)", role="Tank", weapons="2h", ranged="relic",
                             w=w(TANK, str=0.6, agi=0.6, ap=0.1, block=0, bv=0, dps=2),
                             wtbc=w(TANK_TBC, str=0.6, agi=0.6, ap=0.15, block=0, bv=0, exp=0.7, dps=2),
                             wwotlk=w(TANK_WOTLK, str=0.6, agi=0.6, block=0, bv=0, exp=0.8, dps=2)),
    "DEATHKNIGHT_FROST": dict(cls="DEATHKNIGHT", name="Frost (dual wield)", role="Melee damage", weapons="dw", ranged="relic",
                              speed={"mh": (2.6, 0.05, "slow"), "oh": (2.6, 0.05, "slow")},
                              w=w(MELEE, str=2.0, agi=1.0, dps=10, odps=5),
                              wtbc=w(MELEE_TBC, str=2.2, agi=1.0, dps=9, odps=5),
                              # Wrath: strength, armor penetration (Obliterate), hit past its cap for the off hand
                              wwotlk=w(MELEE_WOTLK, str=2.5, agi=1.2, arp=1.35, haste=1.1, mhaste=1.1, dps=8, odps=4.5)),
    "DEATHKNIGHT_UNHOLY": dict(cls="DEATHKNIGHT", name="Unholy", role="Melee damage", weapons="2h", ranged="relic",
                               w=w(MELEE, str=2.1, agi=0.9, dps=11),
                               wtbc=w(MELEE_TBC, str=2.3, agi=0.9, arp=0.2, dps=9),
                               # Wrath: strength above all (the ghoul and the gargoyle share it), haste, crit; armor
                               # penetration less: much of its damage is shadow
                               wwotlk=w(MELEE_WOTLK, str=2.6, agi=1.1, arp=1.0, haste=1.3, mhaste=1.3, crit=1.2, mcrit=1.2,
                                        dps=9)),
    "PALADIN_HOLY": dict(cls="PALADIN", name="Holy", role="Healer", weapons="caster", onehand=True, ranged="relic",
                         w=w(HEALER, int=0.9, spi=0.15),
                         # Holy Guidance turns intellect into spell power; Illumination refunds mana on crits
                         wtbc=w(HEALER_TBC, int=1.0, mp5=1.0, crit=0.6, scrit=0.6, haste=0.5, shaste=0.5, spi=0.1),
                         # Wrath: intellect first (Divine Intellect, Illumination, Divine Plea), then spell power,
                         # crit, haste; spirit next to nothing
                         wwotlk=w(HEALER_WOTLK, int=1.1, crit=0.6, scrit=0.6, haste=0.5, shaste=0.5, mp5=0.6, spi=0.05)),
    "PALADIN_PROT": dict(cls="PALADIN", name="Protection", role="Tank", weapons="tank", ranged="relic",
                         w=w(TANK, sp=0.4, dmg=0.4, str=0.3, agi=0.4, int=0.1, dps=2),
                         # Touched by the Light turns strength into spell power, so spell damage gear counts for less
                         wtbc=w(TANK_TBC, sp=0.3, dmg=0.3, int=0.1, dps=2),
                         wwotlk=w(TANK_WOTLK, sp=0.2, dmg=0.2, int=0.05, dps=2)),
    "PALADIN_RET": dict(cls="PALADIN", name="Retribution", role="Melee damage", weapons="2h", ranged="relic",
                        w=w(MELEE, str=2.0, agi=1.0, int=0.2, sp=0.2, dps=12),
                        wtbc=w(MELEE_TBC, str=2.2, agi=0.8, int=0.1, sp=0.2, dps=9),
                        # Wrath: strength (Divine Strength, Kings), hit to its cap, expertise, crit, haste
                        wwotlk=w(MELEE_WOTLK, str=2.3, agi=1.0, int=0.1, sp=0.3, arp=0.8, haste=1.0, mhaste=1.0, dps=9)),
    # Hunters: one gear base, a list per spec for its glyphs and talents. Steady, Aimed and Multi-Shot hit for a
    # whole swing of the ranged weapon, so a slow one, slightly. Survival's talents turn agility into attack power.
    "HUNTER_BM": dict(cls="HUNTER", name="Beast Mastery", role="Ranged damage", weapons="hunter", ranged="ranged",
                      speed={"ranged": (2.8, 0.05, "slow")}, w=HUNTER_W, wtbc=HUNTER_TBC, wwotlk=HUNTER_WOTLK),
    "HUNTER_MM": dict(cls="HUNTER", name="Marksmanship", role="Ranged damage", weapons="hunter", ranged="ranged",
                      speed={"ranged": (2.8, 0.05, "slow")}, w=w(HUNTER_W, arp=0.5, crit=1.0),
                      # Careful Aim (3.3.5): intellect gives ranged attack power
                      wtbc=w(HUNTER_TBC, int=1.1, arp=0.4),
                      wwotlk=w(HUNTER_WOTLK, agi=1.3, arp=1.5, crit=1.0, mcrit=1.0, int=0.35)),
    "HUNTER_SV": dict(cls="HUNTER", name="Survival", role="Ranged damage", weapons="hunter", ranged="ranged",
                      speed={"ranged": (2.8, 0.05, "slow")}, w=w(HUNTER_W, agi=1.9),
                      # Lightning Reflexes (more agility) and Hunter vs. Wild (stamina gives attack power)
                      wtbc=w(HUNTER_TBC, agi=2.5, sta=0.4),
                      # Wrath: Hunter vs. Wild, stamina into attack power; Expose Weakness, agility into attack power
                      wwotlk=w(HUNTER_WOTLK, agi=1.8, arp=0.6, crit=0.9, mcrit=0.9, haste=0.95, mhaste=0.95, sta=0.3)),
    # Classic and The Burning Crusade: one healing list for Holy and Discipline. Wrath's Holy (Warcraft Tavern's
    # priority: spell power, haste, crit, intellect, spirit, mp5) has its own, and Discipline another (phase 2 only).
    "PRIEST_HEAL": dict(cls="PRIEST", name="Holy & Discipline", role="Healer", weapons="caster", ranged="wand",
                        w=w(HEALER, spi=0.6, int=0.5), wtbc=w(HEALER_TBC, spi=0.6, int=0.6),
                        wwotlk=w(HEALER_WOTLK, haste=0.75, shaste=0.75), wotlk=dict(name="Holy")),
    # Wrath's Discipline: haste to its (low) cap, then spell power, crit, haste, intellect, spirit, mp5; Power Word:
    # Shield can't crit, but Penance and the heals feed Divine Aegis and Inspiration
    "PRIEST_DISC": dict(cls="PRIEST", name="Discipline", role="Healer", weapons="caster", ranged="wand", phase=2,
                        w=w(HEALER, spi=0.6, int=0.5), wtbc=w(HEALER_TBC, spi=0.6, int=0.6),
                        wwotlk=w(HEALER_WOTLK, haste=0.6, shaste=0.6, crit=0.55, scrit=0.55, int=0.4, spi=0.35, mp5=0.45)),
    # Twisted Faith turns some spirit into spell power. Wrath's: hit to its cap (Shadow Focus and Misery count
    # towards it), spell power, haste, crit, spirit, intellect.
    "PRIEST_SHADOW": dict(cls="PRIEST", name="Shadow", role="Spell damage", weapons="caster", ranged="wand",
                          w=w(CASTER, int=0.3, spi=0.15, mp5=0.3, sta=0.15, shadow=1.0),
                          wtbc=w(CASTER_TBC, int=0.3, spi=0.25, mp5=0.3, shadow=1.0),
                          wwotlk=w(CASTER_WOTLK, spi=0.35, int=0.25, mp5=0.15, shadow=1.0)),
    "SHAMAN_ELE": dict(cls="SHAMAN", name="Elemental", role="Spell damage", weapons="caster", ranged="relic",
                       w=w(CASTER, int=0.4, mp5=0.6, crit=0.8, scrit=0.8, nature=1.0, fire=0.3, frost=0.3),
                       # 3.3.5's Elemental: Lightning Bolt (nature), Lava Burst and Flame Shock (fire)
                       wtbc=w(CASTER_TBC, int=0.35, mp5=0.6, crit=0.8, scrit=0.8, haste=0.8, shaste=0.8, nature=1.0,
                              fire=0.5, frost=0.3),
                       # Wrath: hit to its cap, then haste, spell power, crit (Lava Burst always crits with Flame Shock up)
                       wwotlk=w(CASTER_WOTLK, haste=1.0, shaste=1.0, crit=0.6, scrit=0.6, int=0.25, mp5=0.3)),
    "SHAMAN_ENH": dict(cls="SHAMAN", name="Enhancement", role="Melee damage", weapons="2h", ranged="relic",
                       w=w(MELEE, str=2.0, agi=1.3, int=0.2, dps=12),
                       # 3.3.5: part of your attack power becomes spell power (Mental Quickness) for shocks and bolts
                       wtbc=w(MELEE_TBC, agi=1.3, str=1.1, int=0.3, sp=0.3, dps=12),
                       wwotlk=w(SHAMAN_ENH_WOTLK, dps=12)),
    # with the Dual Wield talent: a one-hander in each hand, and slow ones: Stormstrike counts a dagger's attack
    # power at 1.7 speed, Windfury and Lava Lash hit for a whole swing, so a quick weapon loses up to a fifth
    "SHAMAN_ENH_DW": dict(cls="SHAMAN", name="Enhancement (Dual Wield)", role="Melee damage", weapons="dw",
                          ranged="relic", speed={"mh": (2.6, 0.2, "slow", 0.2), "oh": (2.6, 0.2, "slow", 0.2)},
                          w=w(MELEE, str=2.0, agi=1.3, int=0.2, dps=10, odps=5),
                          wtbc=w(MELEE_TBC, agi=1.3, str=1.1, int=0.3, sp=0.3, dps=9, odps=7),
                          wwotlk=w(SHAMAN_ENH_WOTLK, dps=9, odps=7)),
    "SHAMAN_RESTO": dict(cls="SHAMAN", name="Restoration", role="Healer", weapons="caster", ranged="relic",
                         w=w(HEALER, int=0.7, spi=0.2, mp5=1.6),
                         wtbc=w(HEALER_TBC, int=0.7, spi=0.2, mp5=1.2, haste=0.7, shaste=0.7, crit=0.5, scrit=0.5),
                         # Wrath: haste first (Chain Heal), then spell power, mana per 5 seconds, crit; spirit does nothing
                         wwotlk=w(HEALER_WOTLK, haste=1.1, shaste=1.1, mp5=0.9, crit=0.5, scrit=0.5, int=0.4, spi=0.0)),
    # Arcane casts arcane (Arcane Blast, Arcane Missiles); Arcane Mind and Mind Mastery make intellect worth more,
    # and Molten Armor's glyph turns spirit into crit. Fire (Fireball or Frostfire Bolt, Living Bomb, Pyroblast)
    # leans on crit through Ignite and Hot Streak; Frost (Frostbolt) on crit through Shatter. Wrath's (Warcraft
    # Tavern): hit to its cap first for all three, then Arcane haste, spell power, crit; Fire spell power, haste,
    # crit; Frost spell power, crit, haste.
    "MAGE_ARCANE": dict(cls="MAGE", name="Arcane", role="Spell damage", weapons="caster", ranged="wand",
                        w=w(CASTER, int=0.5, spi=0.3, crit=0.6, scrit=0.6, arcane=1.0),
                        wtbc=w(CASTER_TBC, int=0.5, spi=0.3, mp5=0.3, haste=0.8, shaste=0.8, arcane=1.0),
                        wwotlk=w(CASTER_WOTLK, haste=1.0, shaste=1.0, crit=0.6, scrit=0.6, int=0.35, spi=0.3, arcane=1.0)),
    "MAGE_FIRE": dict(cls="MAGE", name="Fire", role="Spell damage", weapons="caster", ranged="wand",
                      w=w(CASTER, int=0.3, spi=0.2, crit=0.9, scrit=0.9, fire=1.0),
                      wtbc=w(CASTER_TBC, int=0.3, spi=0.1, mp5=0.2, crit=0.9, scrit=0.9, haste=0.8, shaste=0.8, fire=1.0),
                      wwotlk=w(CASTER_WOTLK, haste=0.85, shaste=0.85, crit=0.8, scrit=0.8, int=0.25, spi=0.2, fire=1.0)),
    "MAGE_FROST": dict(cls="MAGE", name="Frost", role="Spell damage", weapons="caster", ranged="wand",
                       w=w(CASTER, int=0.3, spi=0.2, crit=0.7, scrit=0.7, frost=1.0),
                       wtbc=w(CASTER_TBC, int=0.3, spi=0.1, mp5=0.2, haste=0.8, shaste=0.8, frost=1.0),
                       wwotlk=w(CASTER_WOTLK, crit=0.75, scrit=0.75, haste=0.75, shaste=0.75, int=0.2, spi=0.2, frost=1.0)),
    # Affliction and Demonology cast shadow (Corruption, Shadow Bolt); Destruction fire (Incinerate, Immolate,
    # Conflagrate). Spirit turns into spell power through Life Tap's glyph and Fel Armor.
    "WARLOCK_SHADOW": dict(cls="WARLOCK", name="Affliction & Demonology", role="Spell damage", weapons="caster",
                           ranged="wand", w=w(CASTER, int=0.3, sta=0.3, crit=0.4, scrit=0.4, spi=0.1, shadow=1.0),
                           wtbc=w(CASTER_TBC, int=0.3, sta=0.2, spi=0.2, mp5=0.2, crit=0.5, scrit=0.5, haste=0.8,
                                  shaste=0.8, shadow=1.0),
                           # Wrath's Affliction alone (Warcraft Tavern): hit to its cap, spell power, haste close
                           # behind it (Corruption's ticks), crit, spirit (half of it spell power, through Fel
                           # Armor and Life Tap's glyph)
                           wwotlk=w(CASTER_WOTLK, haste=0.95, shaste=0.95, crit=0.6, scrit=0.6, spi=0.5, int=0.2,
                                    shadow=1.0), wotlk=dict(name="Affliction")),
    # Wrath's Demonology: haste and crit nearer each other; Shadow Bolt, and fire through Molten Core
    "WARLOCK_DEMO": dict(cls="WARLOCK", name="Demonology", role="Spell damage", weapons="caster", ranged="wand",
                         phase=2, w=w(CASTER, int=0.3, sta=0.3, crit=0.4, scrit=0.4, spi=0.1, shadow=1.0),
                         wtbc=w(CASTER_TBC, int=0.3, sta=0.2, spi=0.2, mp5=0.2, crit=0.5, scrit=0.5, haste=0.8,
                                shaste=0.8, shadow=1.0),
                         wwotlk=w(CASTER_WOTLK, haste=0.88, shaste=0.88, crit=0.75, scrit=0.75, spi=0.5, int=0.25,
                                  shadow=1.0)),
    "WARLOCK_FIRE": dict(cls="WARLOCK", name="Destruction", role="Spell damage", weapons="caster", ranged="wand",
                         w=w(CASTER, int=0.3, sta=0.2, crit=0.8, scrit=0.8, spi=0.1, fire=1.0),
                         wtbc=w(CASTER_TBC, int=0.3, sta=0.15, spi=0.2, mp5=0.2, crit=0.8, scrit=0.8, haste=0.8,
                                shaste=0.8, fire=1.0),
                         # Wrath: spell power, haste and crit about level, spirit
                         wwotlk=w(CASTER_WOTLK, haste=0.85, shaste=0.85, crit=0.8, scrit=0.8, spi=0.45, int=0.2,
                                  fire=1.0)),
    "DRUID_BALANCE": dict(cls="DRUID", name="Balance", role="Spell damage", weapons="caster", ranged="relic",
                          w=w(CASTER, int=0.4, spi=0.1, mp5=0.4, nature=0.6, arcane=0.6),
                          # Starfire (arcane) and Wrath (nature) both: each school in full
                          wtbc=w(CASTER_TBC, int=0.4, spi=0.25, mp5=0.3, crit=0.7, scrit=0.7, haste=0.8, shaste=0.8,
                                 nature=1.0, arcane=1.0),
                          # Wrath: haste first (Eclipse turns on crits too), Improved Moonkin Form's spirit as spell power
                          wwotlk=w(CASTER_WOTLK, haste=1.0, shaste=1.0, crit=0.75, scrit=0.75, int=0.3, spi=0.3,
                                   nature=1.0, arcane=1.0)),
    "DRUID_CAT": dict(cls="DRUID", name="Feral (cat)", role="Melee damage", weapons="2h", ranged="relic",
                      w=w(MELEE, str=2.0, agi=1.6, fap=1.0),
                      # 3.3.5's cat: strength gives two attack power, agility one and crit
                      wtbc=w(MELEE_TBC, agi=1.6, str=1.5, fap=1.0),
                      # Wrath: strength two attack power and more with talents, agility one and crit; the weapon's
                      # damage only as feral attack power
                      wwotlk=w(MELEE_WOTLK, str=2.4, agi=1.7, fap=1.0, haste=0.8, mhaste=0.8, exp=1.6)),
    "DRUID_BEAR": dict(cls="DRUID", name="Feral (bear)", role="Tank", weapons="2h", ranged="relic",
                       # bears can't parry or block, and Survival of the Fittest makes them uncrittable without
                       # defense; leather armor counts several times over in Dire Bear Form
                       w=dict(sta=1.0, agi=1.0, armor=0.08, dodge=0.8, **{"def": 0.3}, str=0.4, ap=0.2, fap=0.2,
                              hit=0.4, mhit=0.4, exp=0.4, crit=0.2, mcrit=0.2, haste=0.1, mhaste=0.1, arp=0.1),
                       wtbc=w(TANK_TBC, armor=0.15, agi=1.0, dodge=1.0, **{"def": 0.3}, parry=0, block=0, bv=0,
                              str=0.4, ap=0.15, fap=0.15, crit=0.2, mcrit=0.2),
                       # Wrath: as The Burning Crusade's bear, hit and expertise a little more for threat
                       wwotlk=w(TANK_WOTLK, armor=0.12, agi=1.0, dodge=1.0, **{"def": 0.3}, parry=0, block=0, bv=0,
                                str=0.4, ap=0.2, fap=0.2, exp=0.6, crit=0.2, mcrit=0.2)),
    "DRUID_RESTO": dict(cls="DRUID", name="Restoration", role="Healer", weapons="caster", ranged="relic",
                        w=w(HEALER, spi=0.7, int=0.5),
                        wtbc=w(HEALER_TBC, spi=0.7, int=0.5, mp5=1.0, haste=0.8, shaste=0.8, crit=0.3, scrit=0.3),
                        # Wrath: haste first (Rejuvenation and Lifebloom ticks), spirit for mana, crit little
                        wwotlk=w(HEALER_WOTLK, haste=1.0, shaste=1.0, spi=0.6, int=0.4, crit=0.3, scrit=0.3)),
}

# Talent tree (1, 2, 3) -> profile. Combat rogues use swords and maces; Assassination and Subtlety, daggers.
BY_TREE = {
    "WARRIOR": ["WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_PROT"],
    "PALADIN": ["PALADIN_HOLY", "PALADIN_PROT", "PALADIN_RET"],
    "HUNTER": ["HUNTER_BM", "HUNTER_MM", "HUNTER_SV"],
    "ROGUE": ["ROGUE_DAGGERS", "ROGUE_SWORDS", "ROGUE_DAGGERS"],
    "PRIEST": ["PRIEST_HEAL", "PRIEST_HEAL", "PRIEST_SHADOW"],
    "SHAMAN": ["SHAMAN_ELE", "SHAMAN_ENH", "SHAMAN_RESTO"],
    "MAGE": ["MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST"],
    "WARLOCK": ["WARLOCK_SHADOW", "WARLOCK_SHADOW", "WARLOCK_FIRE"],
    "DRUID": ["DRUID_BALANCE", "DRUID_CAT", "DRUID_RESTO"],
    "DEATHKNIGHT": ["DEATHKNIGHT_BLOOD", "DEATHKNIGHT_FROST", "DEATHKNIGHT_UNHOLY"],
}

# Where a phase splits a tree's list off (Wrath's Discipline and Demonology): that phase's trees, by class.
BY_TREE_PHASE = {2: {"PRIEST": ["PRIEST_DISC", "PRIEST_HEAL", "PRIEST_SHADOW"],
                     "WARLOCK": ["WARLOCK_SHADOW", "WARLOCK_DEMO", "WARLOCK_FIRE"]}}

CLASS_BIT = {"WARRIOR": 1, "PALADIN": 2, "HUNTER": 4, "ROGUE": 8, "PRIEST": 16, "DEATHKNIGHT": 32, "SHAMAN": 64,
             "MAGE": 128, "WARLOCK": 256, "DRUID": 1024}
WEAPON_SKILL = {
    "WARRIOR": {0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 13, 15, 16, 18}, "PALADIN": {0, 1, 4, 5, 6, 7, 8},
    "HUNTER": {0, 1, 2, 3, 6, 7, 8, 10, 13, 15, 16, 18}, "ROGUE": {0, 2, 3, 4, 7, 13, 15, 16, 18},
    "PRIEST": {4, 10, 15, 19}, "SHAMAN": {0, 1, 4, 5, 10, 13, 15}, "MAGE": {7, 10, 15, 19},
    "WARLOCK": {7, 10, 15, 19}, "DRUID": {4, 5, 6, 10, 13, 15},
    "DEATHKNIGHT": {0, 1, 4, 5, 6, 7, 8},
}
ARMOR_SKILL = {
    "WARRIOR": {0, 1, 2, 3, 4, 6}, "PALADIN": {0, 1, 2, 3, 4, 6, 7}, "HUNTER": {0, 1, 2, 3},
    "ROGUE": {0, 1, 2}, "PRIEST": {0, 1}, "SHAMAN": {0, 1, 2, 3, 6, 9}, "MAGE": {0, 1},
    "WARLOCK": {0, 1}, "DRUID": {0, 1, 2, 8},
    "DEATHKNIGHT": {0, 1, 2, 3, 4, 10},
}
