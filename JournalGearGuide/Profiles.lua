-- Spec profiles for JournalGearGuide: what each stat is worth, and which weapons a spec uses. Edit freely.
--
--   weights: per point of a stat, in the profile's own units (attack power for melee and hunters, spell power
--            for casters and healers, stamina for tanks). Ratings are per rating point.
--            dps / odps / rdps: per point of main hand / off hand / ranged weapon damage per second.
--   weapons: "dw" two one-handers, "tg" a two-hander or one-hander in each hand (Titan's Grip), "2h" a
--            two-hander, "caster" a one-hander and held item or shield, or a staff, "tank" a one-hander and
--            shield, "hunter" melee stat stick and a bow, gun or crossbow.
--   onehand: a caster without the two-hander (a holy paladin): a one-hander and held item or shield only.
--   weaponFactor: a weapon type's worth for the spec (subclass: factor), where a talent favours others.
--   wotlk:   Wrath of the Lich King's own name, mh, oh, speed and weaponFactor, where its list differs.
--   mh / oh: weapon subclasses allowed in that hand (4 mace, 7 sword, 13 fist, 15 dagger); none = any.
--   ranged:  "ranged" bows, guns, crossbows and thrown; "wand"; "relic" (libram, idol or totem).
--   speed:   per hand (mh, oh, ranged), { speed, worth per second away from it, "slow" or "fast"[, most] }: a weapon
--            quicker ("fast": slower) than that loses that much of its value per second, up to a tenth unless
--            given. Not hand-picked items.

local G = JournalGearGuide

G.profiles = {
	ROGUE_SWORDS = { class = "ROGUE", name = "Swords & maces", role = "Melee damage", weapons = "dw", ranged = "ranged", mh = { [0] = true, [4] = true, [7] = true, [13] = true }, oh = { [0] = true, [4] = true, [7] = true, [13] = true, [15] = true }, weaponFactor = { [0] = 0.95 }, speed = { mh = { 2.6, 0.08, "slow" }, oh = { 1.5, 0.08, "fast" } }, wotlk = { name = "Combat", weaponFactor = {  }, mh = { [0] = true, [4] = true, [7] = true, [13] = true, [15] = true }, oh = { [0] = true, [4] = true, [7] = true, [13] = true, [15] = true }, speed = { mh = { 2.6, 0.08, "slow" }, oh = { 1.8, 0.05, "fast" } } },
		weights = { agi = 1.6, ap = 1, arp = 0.3, crit = 1.3, dps = 9, exp = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, odps = 4, rdps = 0.5, sta = 0.1, str = 1, wskill = 0.5 },
		weightsTBC = { agi = 1.7, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, odps = 4, rdps = 0.5, sta = 0.1, str = 1 },
		weightsWotLK = { agi = 1.8, ap = 1, arp = 1.5, crit = 1.15, dps = 4.5, exp = 1.7, haste = 1.35, hit = 1.9, mcrit = 1.15, mhaste = 1.35, mhit = 1.9, odps = 2.6, rdps = 0.4, sta = 0.1, str = 1.1 } },
	ROGUE_DAGGERS = { class = "ROGUE", name = "Daggers", role = "Melee damage", weapons = "dw", ranged = "ranged", mh = { [15] = true }, oh = { [15] = true }, speed = { mh = { 1.8, 0.05, "slow" }, oh = { 1.4, 0.15, "fast" } }, wotlk = { name = "Assassination" },
		weights = { agi = 1.6, ap = 1, arp = 0.3, crit = 1.3, dps = 9, exp = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, odps = 4, rdps = 0.5, sta = 0.1, str = 1, wskill = 0.5 },
		weightsTBC = { agi = 1.7, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, odps = 4, rdps = 0.5, sta = 0.1, str = 1 },
		weightsWotLK = { agi = 1.6, ap = 1, arp = 0.9, crit = 1.15, dps = 2.6, exp = 1.5, haste = 1.45, hit = 1.9, mcrit = 1.15, mhaste = 1.45, mhit = 1.9, odps = 1.8, rdps = 0.4, sta = 0.1, str = 1.05 } },
	WARRIOR_ARMS = { class = "WARRIOR", name = "Arms", role = "Melee damage", weapons = "2h", ranged = "ranged",
		weights = { agi = 1, ap = 1, arp = 0.3, crit = 1.3, dps = 12, exp = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, rdps = 0.3, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1, ap = 1, armor = 0.02, arp = 0.25, crit = 1.1, dps = 10, exp = 1.5, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, rdps = 0.3, sta = 0.1, str = 2.2 } },
	WARRIOR_FURY = { class = "WARRIOR", name = "Fury", role = "Melee damage", weapons = "dw", ranged = "ranged", speed = { mh = { 2.6, 0.05, "slow" }, oh = { 2.6, 0.05, "slow" } },
		weights = { agi = 1, ap = 1, arp = 0.3, crit = 1.3, dps = 10, exp = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, odps = 5, rdps = 0.3, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, odps = 5, rdps = 0.3, sta = 0.1, str = 2.4 } },
	WARRIOR_FURY_TG = { class = "WARRIOR", name = "Fury (Titan's Grip)", role = "Melee damage", weapons = "tg", ranged = "ranged",
		weights = { agi = 1, ap = 1, arp = 0.3, crit = 1.3, dps = 10, exp = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, odps = 5, rdps = 0.3, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, odps = 5, rdps = 0.3, sta = 0.1, str = 2.4 } },
	WARRIOR_PROT = { class = "WARRIOR", name = "Protection", role = "Tank", weapons = "tank", ranged = "ranged",
		weights = { agi = 0.6, ap = 0.1, armor = 0.06, block = 0.5, bv = 0.3, def = 1.2, dodge = 1, dps = 2, exp = 0.4, hit = 0.3, mhit = 0.3, parry = 0.9, rdps = 0.1, sta = 1, str = 0.4 },
		weightsTBC = { agi = 0.5, ap = 0.15, armor = 0.06, block = 0.5, bv = 0.5, def = 1.3, dodge = 1, dps = 2, exp = 0.7, hit = 0.4, mhit = 0.4, parry = 0.9, rdps = 0.1, sta = 1, str = 0.5 } },
	PALADIN_HOLY = { class = "PALADIN", name = "Holy", role = "Healer", weapons = "caster", ranged = "relic", onehand = true,
		weights = { crit = 0.4, haste = 0.4, heal = 1, int = 0.9, mp5 = 1.5, scrit = 0.4, shaste = 0.4, sp = 1, spi = 0.15, sta = 0.05 },
		weightsTBC = { crit = 0.6, haste = 0.5, heal = 1, int = 1, mp5 = 1, scrit = 0.6, shaste = 0.5, sp = 1, spi = 0.1, sta = 0.05 },
		weightsWotLK = { crit = 0.6, haste = 0.5, heal = 1, int = 1.1, mp5 = 0.6, scrit = 0.6, shaste = 0.5, sp = 1, spi = 0.05, sta = 0.05 } },
	PALADIN_PROT = { class = "PALADIN", name = "Protection", role = "Tank", weapons = "tank", ranged = "relic",
		weights = { agi = 0.4, armor = 0.06, block = 0.5, bv = 0.3, def = 1.2, dmg = 0.4, dodge = 1, dps = 2, exp = 0.4, hit = 0.3, int = 0.1, mhit = 0.3, parry = 0.9, sp = 0.4, sta = 1, str = 0.3 },
		weightsTBC = { agi = 0.5, armor = 0.06, block = 0.5, bv = 0.4, def = 1.3, dmg = 0.3, dodge = 1, dps = 2, exp = 0.5, hit = 0.4, int = 0.1, mhit = 0.4, parry = 0.9, sp = 0.3, sta = 1, str = 0.4 },
		weightsWotLK = { agi = 0.5, armor = 0.05, block = 0.5, bv = 0.5, def = 1.3, dmg = 0.2, dodge = 1, dps = 2, exp = 0.7, hit = 0.5, int = 0.05, mhit = 0.5, parry = 0.9, sp = 0.2, sta = 1, str = 0.5 } },
	PALADIN_RET = { class = "PALADIN", name = "Retribution", role = "Melee damage", weapons = "2h", ranged = "relic",
		weights = { agi = 1, ap = 1, arp = 0.3, crit = 1.3, dps = 12, exp = 1, haste = 0.8, hit = 1.6, int = 0.2, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, sp = 0.2, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 0.8, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, int = 0.1, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, sp = 0.2, sta = 0.1, str = 2.2 },
		weightsWotLK = { agi = 1, ap = 1, arp = 0.8, crit = 1.15, dps = 9, exp = 1.7, haste = 1, hit = 1.9, int = 0.1, mcrit = 1.15, mhaste = 1, mhit = 1.9, sp = 0.3, sta = 0.1, str = 2.3 } },
	HUNTER_BM = { class = "HUNTER", name = "Beast Mastery", role = "Ranged damage", weapons = "hunter", ranged = "ranged", speed = { ranged = { 2.8, 0.05, "slow" } },
		weights = { agi = 1.6, ap = 0.3, arp = 0.3, crit = 0.9, dps = 0.3, haste = 0.6, hit = 1.4, int = 0.3, mcrit = 0.9, mhaste = 0.6, mhit = 1.4, mp5 = 0.5, odps = 0.2, rap = 1, rdps = 12, sta = 0.1, wskill = 0.2 },
		weightsTBC = { agi = 2.2, ap = 1, arp = 0.3, crit = 1.3, dps = 0.5, haste = 1.1, hit = 1.6, int = 0.2, mcrit = 1.3, mhaste = 1.1, mhit = 1.6, mp5 = 0.4, odps = 0.3, rap = 1, rdps = 14, sta = 0.1 },
		weightsWotLK = { agi = 1.4, ap = 1, arp = 1, crit = 0.95, dps = 0.3, haste = 0.8, hit = 1.9, int = 0.25, mcrit = 0.95, mhaste = 0.8, mhit = 1.9, mp5 = 0.4, odps = 0.2, rap = 1, rdps = 12, sta = 0.05 } },
	HUNTER_MM = { class = "HUNTER", name = "Marksmanship", role = "Ranged damage", weapons = "hunter", ranged = "ranged", speed = { ranged = { 2.8, 0.05, "slow" } },
		weights = { agi = 1.6, ap = 0.3, arp = 0.5, crit = 1, dps = 0.3, haste = 0.6, hit = 1.4, int = 0.3, mcrit = 0.9, mhaste = 0.6, mhit = 1.4, mp5 = 0.5, odps = 0.2, rap = 1, rdps = 12, sta = 0.1, wskill = 0.2 },
		weightsTBC = { agi = 2.2, ap = 1, arp = 0.4, crit = 1.3, dps = 0.5, haste = 1.1, hit = 1.6, int = 1.1, mcrit = 1.3, mhaste = 1.1, mhit = 1.6, mp5 = 0.4, odps = 0.3, rap = 1, rdps = 14, sta = 0.1 },
		weightsWotLK = { agi = 1.3, ap = 1, arp = 1.5, crit = 1, dps = 0.3, haste = 0.8, hit = 1.9, int = 0.35, mcrit = 1, mhaste = 0.8, mhit = 1.9, mp5 = 0.4, odps = 0.2, rap = 1, rdps = 12, sta = 0.05 } },
	HUNTER_SV = { class = "HUNTER", name = "Survival", role = "Ranged damage", weapons = "hunter", ranged = "ranged", speed = { ranged = { 2.8, 0.05, "slow" } },
		weights = { agi = 1.9, ap = 0.3, arp = 0.3, crit = 0.9, dps = 0.3, haste = 0.6, hit = 1.4, int = 0.3, mcrit = 0.9, mhaste = 0.6, mhit = 1.4, mp5 = 0.5, odps = 0.2, rap = 1, rdps = 12, sta = 0.1, wskill = 0.2 },
		weightsTBC = { agi = 2.5, ap = 1, arp = 0.3, crit = 1.3, dps = 0.5, haste = 1.1, hit = 1.6, int = 0.2, mcrit = 1.3, mhaste = 1.1, mhit = 1.6, mp5 = 0.4, odps = 0.3, rap = 1, rdps = 14, sta = 0.4 },
		weightsWotLK = { agi = 1.8, ap = 1, arp = 0.6, crit = 0.9, dps = 0.3, haste = 0.95, hit = 1.9, int = 0.25, mcrit = 0.9, mhaste = 0.95, mhit = 1.9, mp5 = 0.4, odps = 0.2, rap = 1, rdps = 12, sta = 0.3 } },
	PRIEST_HEAL = { class = "PRIEST", name = "Holy & Discipline", role = "Healer", weapons = "caster", ranged = "wand", wotlk = { name = "Holy" },
		weights = { crit = 0.4, haste = 0.4, heal = 1, int = 0.5, mp5 = 1.5, scrit = 0.4, shaste = 0.4, sp = 1, spi = 0.6, sta = 0.05 },
		weightsTBC = { crit = 0.5, haste = 0.6, heal = 1, int = 0.6, mp5 = 1.2, scrit = 0.5, shaste = 0.6, sp = 1, spi = 0.6, sta = 0.05 },
		weightsWotLK = { crit = 0.5, haste = 0.75, heal = 1, int = 0.45, mp5 = 0.5, scrit = 0.5, shaste = 0.75, sp = 1, spi = 0.4, sta = 0.05 } },
	PRIEST_DISC = { class = "PRIEST", name = "Discipline", role = "Healer", weapons = "caster", ranged = "wand", phase = 2,
		weights = { crit = 0.4, haste = 0.4, heal = 1, int = 0.5, mp5 = 1.5, scrit = 0.4, shaste = 0.4, sp = 1, spi = 0.6, sta = 0.05 },
		weightsTBC = { crit = 0.5, haste = 0.6, heal = 1, int = 0.6, mp5 = 1.2, scrit = 0.5, shaste = 0.6, sp = 1, spi = 0.6, sta = 0.05 },
		weightsWotLK = { crit = 0.55, haste = 0.6, heal = 1, int = 0.4, mp5 = 0.45, scrit = 0.55, shaste = 0.6, sp = 1, spi = 0.35, sta = 0.05 } },
	PRIEST_SHADOW = { class = "PRIEST", name = "Shadow", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { crit = 0.6, dmg = 1, haste = 0.6, hit = 1.2, int = 0.3, mp5 = 0.3, scrit = 0.6, shadow = 1, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.15, sta = 0.15 },
		weightsTBC = { crit = 0.6, dmg = 1, haste = 0.7, hit = 1.3, int = 0.3, mp5 = 0.3, scrit = 0.6, shadow = 1, shaste = 0.7, shit = 1.3, sp = 1, spen = 0.1, spi = 0.25, sta = 0.1 },
		weightsWotLK = { crit = 0.7, dmg = 1, haste = 0.85, hit = 1.6, int = 0.25, mp5 = 0.15, scrit = 0.7, shadow = 1, shaste = 0.85, shit = 1.6, sp = 1, spen = 0.05, spi = 0.35, sta = 0.05 } },
	SHAMAN_ELE = { class = "SHAMAN", name = "Elemental", role = "Spell damage", weapons = "caster", ranged = "relic",
		weights = { crit = 0.8, dmg = 1, fire = 0.3, frost = 0.3, haste = 0.6, hit = 1.2, int = 0.4, mp5 = 0.6, nature = 1, scrit = 0.8, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, sta = 0.1 },
		weightsTBC = { crit = 0.8, dmg = 1, fire = 0.5, frost = 0.3, haste = 0.8, hit = 1.3, int = 0.35, mp5 = 0.6, nature = 1, scrit = 0.8, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, sta = 0.1 } },
	SHAMAN_ENH = { class = "SHAMAN", name = "Enhancement", role = "Melee damage", weapons = "2h", ranged = "relic",
		weights = { agi = 1.3, ap = 1, arp = 0.3, crit = 1.3, dps = 12, exp = 1, haste = 0.8, hit = 1.6, int = 0.2, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1.3, ap = 1, arp = 0.25, crit = 1.1, dps = 12, exp = 1.5, haste = 1.3, hit = 1.4, int = 0.3, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, sp = 0.3, sta = 0.1, str = 1.1 } },
	SHAMAN_ENH_DW = { class = "SHAMAN", name = "Enhancement (Dual Wield)", role = "Melee damage", weapons = "dw", ranged = "relic", speed = { mh = { 2.6, 0.2, "slow", 0.2 }, oh = { 2.6, 0.2, "slow", 0.2 } },
		weights = { agi = 1.3, ap = 1, arp = 0.3, crit = 1.3, dps = 10, exp = 1, haste = 0.8, hit = 1.6, int = 0.2, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, odps = 5, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1.3, ap = 1, arp = 0.25, crit = 1.1, dps = 9, exp = 1.5, haste = 1.3, hit = 1.4, int = 0.3, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, odps = 7, sp = 0.3, sta = 0.1, str = 1.1 } },
	SHAMAN_RESTO = { class = "SHAMAN", name = "Restoration", role = "Healer", weapons = "caster", ranged = "relic",
		weights = { crit = 0.4, haste = 0.4, heal = 1, int = 0.7, mp5 = 1.6, scrit = 0.4, shaste = 0.4, sp = 1, spi = 0.2, sta = 0.05 },
		weightsTBC = { crit = 0.5, haste = 0.7, heal = 1, int = 0.7, mp5 = 1.2, scrit = 0.5, shaste = 0.7, sp = 1, spi = 0.2, sta = 0.05 } },
	MAGE_ARCANE = { class = "MAGE", name = "Arcane", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { arcane = 1, crit = 0.6, dmg = 1, haste = 0.6, hit = 1.2, int = 0.5, scrit = 0.6, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.3, sta = 0.1 },
		weightsTBC = { arcane = 1, crit = 0.6, dmg = 1, haste = 0.8, hit = 1.3, int = 0.5, mp5 = 0.3, scrit = 0.6, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.3, sta = 0.1 },
		weightsWotLK = { arcane = 1, crit = 0.6, dmg = 1, haste = 1, hit = 1.6, int = 0.35, scrit = 0.6, shaste = 1, shit = 1.6, sp = 1, spen = 0.05, spi = 0.3, sta = 0.05 } },
	MAGE_FIRE = { class = "MAGE", name = "Fire", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { crit = 0.9, dmg = 1, fire = 1, haste = 0.6, hit = 1.2, int = 0.3, scrit = 0.9, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.2, sta = 0.1 },
		weightsTBC = { crit = 0.9, dmg = 1, fire = 1, haste = 0.8, hit = 1.3, int = 0.3, mp5 = 0.2, scrit = 0.9, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.1, sta = 0.1 },
		weightsWotLK = { crit = 0.8, dmg = 1, fire = 1, haste = 0.85, hit = 1.6, int = 0.25, scrit = 0.8, shaste = 0.85, shit = 1.6, sp = 1, spen = 0.05, spi = 0.2, sta = 0.05 } },
	MAGE_FROST = { class = "MAGE", name = "Frost", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { crit = 0.7, dmg = 1, frost = 1, haste = 0.6, hit = 1.2, int = 0.3, scrit = 0.7, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.2, sta = 0.1 },
		weightsTBC = { crit = 0.6, dmg = 1, frost = 1, haste = 0.8, hit = 1.3, int = 0.3, mp5 = 0.2, scrit = 0.6, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.1, sta = 0.1 },
		weightsWotLK = { crit = 0.75, dmg = 1, frost = 1, haste = 0.75, hit = 1.6, int = 0.2, scrit = 0.75, shaste = 0.75, shit = 1.6, sp = 1, spen = 0.05, spi = 0.2, sta = 0.05 } },
	WARLOCK_SHADOW = { class = "WARLOCK", name = "Affliction & Demonology", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { crit = 0.4, dmg = 1, haste = 0.6, hit = 1.2, int = 0.3, scrit = 0.4, shadow = 1, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.1, sta = 0.3 },
		weightsTBC = { crit = 0.5, dmg = 1, haste = 0.8, hit = 1.3, int = 0.3, mp5 = 0.2, scrit = 0.5, shadow = 1, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.2, sta = 0.2 } },
	WARLOCK_FIRE = { class = "WARLOCK", name = "Destruction", role = "Spell damage", weapons = "caster", ranged = "wand",
		weights = { crit = 0.8, dmg = 1, fire = 1, haste = 0.6, hit = 1.2, int = 0.3, scrit = 0.8, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.1, sta = 0.2 },
		weightsTBC = { crit = 0.8, dmg = 1, fire = 1, haste = 0.8, hit = 1.3, int = 0.3, mp5 = 0.2, scrit = 0.8, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.2, sta = 0.15 } },
	DRUID_BALANCE = { class = "DRUID", name = "Balance", role = "Spell damage", weapons = "caster", ranged = "relic",
		weights = { arcane = 0.6, crit = 0.6, dmg = 1, haste = 0.6, hit = 1.2, int = 0.4, mp5 = 0.4, nature = 0.6, scrit = 0.6, shaste = 0.6, shit = 1.2, sp = 1, spen = 0.1, spi = 0.1, sta = 0.1 },
		weightsTBC = { arcane = 1, crit = 0.7, dmg = 1, haste = 0.8, hit = 1.3, int = 0.4, mp5 = 0.3, nature = 1, scrit = 0.7, shaste = 0.8, shit = 1.3, sp = 1, spen = 0.1, spi = 0.25, sta = 0.1 } },
	DRUID_CAT = { class = "DRUID", name = "Feral (cat)", role = "Melee damage", weapons = "2h", ranged = "relic",
		weights = { agi = 1.6, ap = 1, arp = 0.3, crit = 1.3, exp = 1, fap = 1, haste = 0.8, hit = 1.6, mcrit = 1.3, mhaste = 0.8, mhit = 1.6, sta = 0.1, str = 2, wskill = 0.5 },
		weightsTBC = { agi = 1.6, ap = 1, arp = 0.25, crit = 1.1, exp = 1.5, fap = 1, haste = 1.3, hit = 1.4, mcrit = 1.1, mhaste = 1.3, mhit = 1.4, sta = 0.1, str = 1.5 } },
	DRUID_BEAR = { class = "DRUID", name = "Feral (bear)", role = "Tank", weapons = "2h", ranged = "relic",
		weights = { agi = 1, ap = 0.2, armor = 0.08, arp = 0.1, crit = 0.2, def = 0.3, dodge = 0.8, exp = 0.4, fap = 0.2, haste = 0.1, hit = 0.4, mcrit = 0.2, mhaste = 0.1, mhit = 0.4, sta = 1, str = 0.4 },
		weightsTBC = { agi = 1, ap = 0.15, armor = 0.15, block = 0, bv = 0, crit = 0.2, def = 0.3, dodge = 1, exp = 0.5, fap = 0.15, hit = 0.4, mcrit = 0.2, mhit = 0.4, parry = 0, sta = 1, str = 0.4 } },
	DRUID_RESTO = { class = "DRUID", name = "Restoration", role = "Healer", weapons = "caster", ranged = "relic",
		weights = { crit = 0.4, haste = 0.4, heal = 1, int = 0.5, mp5 = 1.5, scrit = 0.4, shaste = 0.4, sp = 1, spi = 0.7, sta = 0.05 },
		weightsTBC = { crit = 0.3, haste = 0.8, heal = 1, int = 0.5, mp5 = 1, scrit = 0.3, shaste = 0.8, sp = 1, spi = 0.7, sta = 0.05 } },
}

-- The profile for each talent tree (1, 2, 3), by class.
G.byTree = {
	WARRIOR = { "WARRIOR_ARMS", "WARRIOR_FURY", "WARRIOR_PROT" },
	PALADIN = { "PALADIN_HOLY", "PALADIN_PROT", "PALADIN_RET" },
	HUNTER = { "HUNTER_BM", "HUNTER_MM", "HUNTER_SV" },
	ROGUE = { "ROGUE_DAGGERS", "ROGUE_SWORDS", "ROGUE_DAGGERS" },
	PRIEST = { "PRIEST_HEAL", "PRIEST_HEAL", "PRIEST_SHADOW" },
	SHAMAN = { "SHAMAN_ELE", "SHAMAN_ENH", "SHAMAN_RESTO" },
	MAGE = { "MAGE_ARCANE", "MAGE_FIRE", "MAGE_FROST" },
	WARLOCK = { "WARLOCK_SHADOW", "WARLOCK_SHADOW", "WARLOCK_FIRE" },
	DRUID = { "DRUID_BALANCE", "DRUID_CAT", "DRUID_RESTO" },
}
-- A phase's own (Wrath's Discipline): G.Trees picks them.
G.byTreePhase = {
	[2] = { PRIEST = { "PRIEST_DISC", "PRIEST_HEAL", "PRIEST_SHADOW" } },
}
