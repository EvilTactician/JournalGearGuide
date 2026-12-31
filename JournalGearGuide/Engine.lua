-- JournalGearGuide's logic: which spec list to show, what each item is worth to it, what you own, and for every
-- slot up to three steps from what you wear: what to get now (an easy item first where there is one, then the
-- best you can get), what opens next, and the slot's best in slot. Below the level gearing starts, the list is
-- a preview of your goals at the level cap.
--
-- Profiles.lua has the stat weights, Curated.lua the hand-picked items and Data.lua the items and where they
-- come from. Nothing here draws anything: Gear.lua is the tab.

local G = JournalGearGuide
if not (G and G.items and G.profiles) then return end

local band = bit and bit.band or function (a, b)
	local r, m = 0, 1
	while a > 0 and b > 0 do
		if a % 2 == 1 and b % 2 == 1 then r = r + m end
		a, b, m = math.floor(a / 2), math.floor(b / 2), m * 2
	end
	return r
end
G.band = band

local P  -- this render's player (filled below)

G.CLASS_BIT = { WARRIOR = 1, PALADIN = 2, HUNTER = 4, ROGUE = 8, PRIEST = 16, DEATHKNIGHT = 32, SHAMAN = 64,
	MAGE = 128, WARLOCK = 256, DRUID = 1024 }
G.RACE_BIT = { Human = 1, Orc = 2, Dwarf = 4, NightElf = 8, Scourge = 16, Tauren = 32, Gnome = 64, Troll = 128,
	BloodElf = 512, Draenei = 1024 }
G.STANDINGS = { [0] = "Hated", "Hostile", "Unfriendly", "Neutral", "Friendly", "Honored", "Revered", "Exalted" }
-- The professions, by skill line, as the skill window names them.
G.PROFESSIONS = { [164] = "Blacksmithing", [165] = "Leatherworking", [171] = "Alchemy", [182] = "Herbalism",
	[185] = "Cooking", [186] = "Mining", [197] = "Tailoring", [202] = "Engineering", [333] = "Enchanting",
	[356] = "Fishing", [393] = "Skinning", [129] = "First Aid", [755] = "Jewelcrafting", [773] = "Inscription" }
-- Gear only a profession can wear (Engineering goggles) has to be this much better than the best you can get
-- otherwise: it's often costly and hard to make.
local PROFESSION_GEAR_GAIN = 1.10
G.FACTIONS = {
	[59] = "Thorium Brotherhood", [270] = "Zandalar Tribe", [529] = "Argent Dawn", [576] = "Timbermaw Hold",
	[609] = "Cenarion Circle", [749] = "Hydraxian Waterlords", [809] = "Shen'dralar", [910] = "Brood of Nozdormu",
	[729] = "Frostwolf Clan", [730] = "Stormpike Guard", [509] = "League of Arathor", [510] = "The Defilers",
	[889] = "Warsong Outriders", [890] = "Silverwing Sentinels",
}
-- Battleground reputations, each one side's: a PvP vendor's item with the other side's isn't yours to buy.
local SIDE_REP = { [729] = "Horde", [510] = "Horde", [889] = "Horde", [730] = "Alliance", [509] = "Alliance", [890] = "Alliance",
	-- The Burning Crusade's: Honor Hold and Kurenai, Thrallmar and The Mag'har
	[946] = "Alliance", [978] = "Alliance", [947] = "Horde", [941] = "Horde",
	-- Wrath's: the Alliance Vanguard and its own, the Horde Expedition and its own; the Silver Covenant and the
	-- Sunreavers (the Argent Tournament's, Dalaran's)
	[1037] = "Alliance", [1050] = "Alliance", [1068] = "Alliance", [1094] = "Alliance", [1126] = "Alliance",
	[1052] = "Horde", [1064] = "Horde", [1067] = "Horde", [1085] = "Horde", [1124] = "Horde" }
-- The Classic PvP ranks an item can need (5 to 18), by side.
G.PVP_RANKS = {
	Alliance = { "Private", "Corporal", "Sergeant", "Master Sergeant", "Sergeant Major", "Knight", "Knight-Lieutenant",
		"Knight-Captain", "Knight-Champion", "Lieutenant Commander", "Commander", "Marshal", "Field Marshal", "Grand Marshal" },
	Horde = { "Scout", "Grunt", "Sergeant", "Senior Sergeant", "First Sergeant", "Stone Guard", "Blood Guard", "Legionnaire",
		"Centurion", "Champion", "Lieutenant General", "General", "Warlord", "High Warlord" },
}
-- Your highest PvP rank ever (the game's own number, 5 Private to 18 Grand Marshal; 0 none): what a rank item
-- checks, so the list can't be told wrong by a server's settings.
function G.PvPRank()
	if not GetPVPLifetimeStats then return 0 end
	local _, _, highest = GetPVPLifetimeStats()
	return highest or 0
end

-- The rows of the list, top to bottom. inv: the inventory types that go there; slots: where you wear it
-- (two for rings and trinkets).
G.ROWS = {
	{ key = "HEAD", name = "Head", inv = { [1] = true }, slots = { 1 } },
	{ key = "NECK", name = "Neck", inv = { [2] = true }, slots = { 2 } },
	{ key = "SHOULDER", name = "Shoulders", inv = { [3] = true }, slots = { 3 } },
	{ key = "BACK", name = "Back", inv = { [16] = true }, slots = { 15 } },
	{ key = "CHEST", name = "Chest", inv = { [5] = true, [20] = true }, slots = { 5 } },
	{ key = "WRIST", name = "Wrists", inv = { [9] = true }, slots = { 9 } },
	{ key = "HANDS", name = "Hands", inv = { [10] = true }, slots = { 10 } },
	{ key = "WAIST", name = "Waist", inv = { [6] = true }, slots = { 6 } },
	{ key = "LEGS", name = "Legs", inv = { [7] = true }, slots = { 7 } },
	{ key = "FEET", name = "Feet", inv = { [8] = true }, slots = { 8 } },
	{ key = "FINGER", name = "Rings", inv = { [11] = true }, slots = { 11, 12 }, pair = true },
	{ key = "TRINKET", name = "Trinkets", inv = { [12] = true }, slots = { 13, 14 }, pair = true },
	{ key = "MH", name = "Main hand", weapon = "MH", slots = { 16 } },
	{ key = "OH", name = "Off hand", weapon = "OH", slots = { 17 } },
	{ key = "RANGED", name = "Ranged", weapon = "RANGED", slots = { 18 } },
}

-- Raids in the order they open; dungeons come before them all.
G.RAID_ORDER = { [409] = 1, [249] = 2, [469] = 3, [309] = 4, [509] = 5, [531] = 6, [533] = 7,
	-- The Burning Crusade's
	[532] = 1, [565] = 2, [544] = 3, [548] = 4, [550] = 5, [568] = 6, [534] = 7, [564] = 8, [580] = 9 }
-- Wrath's raids, in the order you'd do them, each by size and mode (DataWotLK.lua's keys: 20000 + map the
-- 10-player, 30000 the 25-player, 40000 and 50000 their heroic modes): Onyxia's lair opens at any stage, but
-- her loot is the Trial of the Crusader's, so she comes after it.
G.WOTLK_RAIDS = { 533, 615, 616, 624, 603, 649, 249, 631, 724 }
G.WOTLK_MODES = { 20000, 30000, 40000, 50000 }
for r, map in ipairs(G.WOTLK_RAIDS) do
	for m, base in ipairs(G.WOTLK_MODES) do G.RAID_ORDER[base + map] = (r - 1) * 4 + m end
end
-- heroic dungeons (and the Badge of Justice gear they pay for) come between the dungeons and the raids
local TIER_EASY, TIER_DUNGEON, TIER_HEROIC, TIER_RAID = 1, 2, 3, 10
-- PvP gear and world bosses after the raids: past The Burning Crusade's nine, Wrath's nine in their four modes
local function tierAfterRaids(n) return TIER_RAID + n + ((P.phase == 2 and 40) or (P.phase == 1 and 10) or 0) end
-- The arena season the realm runs (mod-individual-progression's IndividualProgression.TBC.ArenaSeason and
-- WotLK.ArenaSeason): only its vendors are there.
G.ARENA_SEASON = 1
G.ARENA_SEASON_WOTLK = 5
-- Wrath's emblems, and how hard each is to gather: Heroism and Valor from heroics and the first raids (Medium),
-- Conquest, Triumph and Frost from the later ones (Hard). Champion's Seals (the Argent Tournament's dailies) are
-- Medium.
G.EMBLEMS = { [40752] = 2, [40753] = 2, [45624] = 3, [47241] = 3, [49426] = 3 }
local CHAMPIONS_SEAL = 44990
-- Wintergrasp Marks of Honor: the battle's gear, Medium as PvP is
local WINTERGRASP_MARK = 43589

-- An upgrade beats what you have by MIN_GAIN (any gain is one); what opens next is only worth showing when it's
-- STEP_GAIN better than the best you can get now. A slot shows at most SHOWN steps.
local MIN_GAIN, STEP_GAIN, SHOWN = 1, 1.08, 3
-- In a main hand that can take a two-hander or a one-hander with an off-hand: the way that loses is still shown,
-- as the alternative, when it's worth at least this share of the better one.
local ALT_CLOSE = 0.85
-- Curated items win their tier unless the stat-weighted pick is much better.
local CURATED_BONUS = 1.15
-- Drop chances: at least EASY is easy, at least MEDIUM is medium, below that hard.
G.EASY, G.MEDIUM = 0.15, 0.06

-- The expansion whose lists apply at a level: past an expansion's level cap you're levelling through the next
-- one, so its list takes over (Classic to 60, The Burning Crusade 61 to 70, Wrath of the Lich King from 71).
function G.Phase(level)
	if level >= 71 then return 2 end
	if level >= 61 then return 1 end
	return 0
end

-- Each list's expansion, by phase: the window's title
G.EXPANSION_NAMES = { [0] = "Classic", [1] = "The Burning Crusade", [2] = "Wrath of the Lich King" }

-- Whether a class has a list at a level: Classic's for all; The Burning Crusade's for those G.tbcReady names,
-- Wrath's for those G.wotlkReady names.
function G.HasList(class, level)
	local phase = G.Phase(level)
	if phase == 0 then return true end
	if phase == 2 then return G.itemsWotLK ~= nil and G.wotlkReady ~= nil and G.wotlkReady[class] == true end
	return phase == 1 and G.itemsTBC ~= nil and G.tbcReady ~= nil and G.tbcReady[class] == true
end

-- A list's own table: Wrath's (DataWotLK.lua), The Burning Crusade's (DataTBC.lua) or Classic's, by phase.
local SUFFIX = { [1] = "TBC", [2] = "WotLK" }
function G.Phased(name, phase)
	local sfx = SUFFIX[phase or (P and P.phase) or 0]
	if sfx then return G[name .. sfx] end
	return G[name]
end

-- Each expansion's level cap, and the level gearing for it starts: below that the list is a preview.
G.CAP = { [0] = 60, 70, 80 }
G.READY = { [0] = 55, 65, 75 }
-- What a slot's best in slot is, per list: Classic now; The Burning Crusade's and Wrath's for when they come.
G.BIS_TEXT = { [0] = "Best in Slot until The Burning Crusade", "Best in Slot until Wrath of the Lich King", "Best in Slot" }
-- An item tooltip says it's an upgrade when it's at least this much better than what you have (any gain is).
G.TOOLTIP_GAIN = 1

-----------------------------------------
-- the item table

-- Data.lua's arrays, as named fields.
local function item(id)
	local t = G.items[id] or (G.itemsTBC and G.itemsTBC[id]) or (G.itemsWotLK and G.itemsWotLK[id])
	if not t then return nil end
	if not t.id then
		t.id, t.name, t.inv, t.sub, t.ilvl, t.req, t.quality, t.classes, t.races, t.unique, t.stats, t.sources =
			id, t[1], t[2], t[3], t[4], t[5], t[6], t[7], t[8], (t[9] or 0) >= 1, t[10], t[11]
		-- a ring or trinket sharing a limit category with another (a normal and a heroic version): one of them worn
		t.limit = (t[9] or 0) >= 2 and t[9] or nil
		-- the profession and skill needed to wear it (Engineering goggles)
		t.prof, t.profRank = t[12], t[13]
		t.class, t.subclass = math.floor(t.sub / 100), t.sub % 100
	end
	return t
end
G.Item = item

-- Items by inventory type, filled once per list: Classic's, The Burning Crusade's (DataTBC.lua) or Wrath's
-- (DataWotLK.lua).
local byInvOf = {}
local function itemsByInv()
	local phase = (P.phase ~= 0 and G.Phased("items")) and P.phase or 0
	if byInvOf[phase] then return byInvOf[phase] end
	local byInv = {}
	for id in pairs(G.Phased("items", phase)) do
		local t = item(id)
		byInv[t.inv] = byInv[t.inv] or {}
		table.insert(byInv[t.inv], t)
	end
	byInvOf[phase] = byInv
	return byInv
end

-----------------------------------------
-- profiles

-- The tree a class's list uses before any talent points are spent.
G.DEFAULT_TREE = { ROGUE = 2 }

-- A talent that changes the list within a tree: a feral druid tanks with Natural Reaction, Fury with Titan's Grip
-- wields two-handers, Enhancement with Dual Wield wields a one-hander in each hand, a blood death knight tanks with
-- Spell Deflection.
G.ROLE_TALENT = { DRUID_CAT = { "Natural Reaction", "DRUID_BEAR" }, WARRIOR_FURY = { "Titan's Grip", "WARRIOR_FURY_TG" },
	SHAMAN_ENH = { "Dual Wield", "SHAMAN_ENH_DW" }, DEATHKNIGHT_BLOOD = { "Spell Deflection", "DEATHKNIGHT_TANK" } }

-- Lists shown by their own name instead of their tree's: Frost can wield a two-hander too, and this list doesn't.
G.OWN_NAME = { DEATHKNIGHT_FROST = true }

-- A class's profile for each talent tree at a phase (your level's if none given): a phase may have its own (Wrath
-- splits Discipline from Holy).
function G.Trees(class, phase)
	phase = phase or G.Phase(UnitLevel("player"))
	local own = G.byTreePhase and G.byTreePhase[phase]
	return own and own[class] or G.byTree[class]
end

-- The profile for a talent group (1 or 2): the tree with the most points.
function G.TalentProfile(group)
	local _, class = UnitClass("player")
	local trees = G.Trees(class)
	if not trees then return nil end
	local best, bestPoints, name = 1, -1, nil
	for tab = 1, (GetNumTalentTabs and GetNumTalentTabs() or 3) do
		local tabName, _, points = GetTalentTabInfo(tab, false, false, group)
		if (points or 0) > bestPoints then best, bestPoints, name = tab, points or 0, tabName end
	end
	-- No points spent yet: the class's usual pick (a rogue's is Combat).
	if bestPoints <= 0 then return trees[G.DEFAULT_TREE[class] or 1], nil, G.DEFAULT_TREE[class] or 1 end
	-- a tree two roles share: a talent only one of them takes picks it
	local key, swap = trees[best], G.ROLE_TALENT[trees[best]]
	if swap and GetNumTalents then
		for i = 1, GetNumTalents(best, false, false) or 0 do
			local tname, _, _, _, rank = GetTalentInfo(best, i, false, false, group)
			if tname == swap[1] and (rank or 0) > 0 then key = swap[2] end
		end
	end
	return key, name, best
end

-----------------------------------------
-- scoring

function G.Score(stats, weights, part)
	local s = 0
	for k, v in pairs(stats) do
		if k ~= "wdps" and k ~= "speed" then s = s + (weights[k] or 0) * v end
	end
	if stats.wdps then
		s = s + (weights[part or "dps"] or 0) * stats.wdps
		-- In Cat and Bear Form a main-hand weapon counts only for its feral attack power, which the realm gives
		-- any weapon past 54.8 damage per second: 14 for each point above it.
		if weights.fap and (part or "dps") == "dps" then s = s + weights.fap * math.max(0, stats.wdps * 14 - 767) end
	end
	-- rounded: the stats are summed in no set order, and the last bits of the sum mustn't decide between two
	-- items that score the same
	return math.floor(s * 10000 + 0.5) / 10000
end

-- Stats read off an item's tooltip, for items Data.lua doesn't have (or has without their random suffix).
local scan = CreateFrame("GameTooltip", "JournalGearGuideScanTip", nil, "GameTooltipTemplate")
local NAMED = {
	["Agility"] = "agi", ["Strength"] = "str", ["Intellect"] = "int", ["Spirit"] = "spi", ["Stamina"] = "sta",
	["Attack Power"] = "ap", ["Spell Power"] = "sp", ["Critical Strike Rating"] = "crit", ["Hit Rating"] = "hit",
	["Haste Rating"] = "haste", ["Defense Rating"] = "def", ["Dodge Rating"] = "dodge", ["Parry Rating"] = "parry",
	["Block Rating"] = "block", ["Block Value"] = "bv", ["Expertise Rating"] = "exp", ["Armor Penetration Rating"] = "arp",
	["Spell Penetration"] = "spen", ["Healing"] = "heal", ["Spell Damage"] = "dmg", ["Ranged Attack Power"] = "rap",
	["Mana every 5 seconds"] = "mp5", ["mana per 5 sec."] = "mp5",
}
local EQUIP = {
	{ "attack power by (%d+) in Cat", "fap" },
	{ "ranged attack power by (%d+)", "rap" },
	{ "attack power by (%d+)", "ap" },
	{ "spell power by (%d+)", "sp" },
	{ "critical strike rating by (%d+)", "crit" },
	{ "hit rating by (%d+)", "hit" },
	{ "haste rating by (%d+)", "haste" },
	{ "expertise rating by (%d+)", "exp" },
	{ "armor penetration rating by (%d+)", "arp" },
	{ "defense rating by (%d+)", "def" },
	{ "dodge rating by (%d+)", "dodge" },
	{ "parry rating by (%d+)", "parry" },
	{ "shield block rating by (%d+)", "block" },
	{ "block value of your shield by (%d+)", "bv" },
	{ "spell penetration by (%d+)", "spen" },
	{ "Restores (%d+) mana per 5 sec", "mp5" },
}
local tipCache = {}
function G.TooltipStats(link)
	if tipCache[link] then return tipCache[link] end
	scan:SetOwner(WorldFrame, "ANCHOR_NONE")
	scan:ClearLines()
	scan:SetHyperlink(link)
	local n = scan:NumLines()
	if not n or n < 2 then return nil end
	local s = {}
	for i = 2, n do
		local fs = _G["JournalGearGuideScanTipTextLeft" .. i]
		local text = fs and fs:GetText()
		if text then
			local v, name = text:match("^%+(%d+) (.+)$")
			if v and NAMED[name] then
				s[NAMED[name]] = (s[NAMED[name]] or 0) + tonumber(v)
			end
			local armor = text:match("^(%d+) Armor$")
			if armor then s.armor = (s.armor or 0) + tonumber(armor) end
			local dps = text:match("%(([%d%.]+) damage per second%)")
			if dps then s.wdps = tonumber(dps) end
			if text:find("^Equip:") then
				for _, p in ipairs(EQUIP) do
					local x = text:match(p[1])
					if x then
						s[p[2]] = (s[p[2]] or 0) + tonumber(x)
						break
					end
				end
			end
		end
	end
	tipCache[link] = s
	return s
end

-- An item link's stats: Data.lua's when it has the item as it is, else what its tooltip says.
function G.LinkStats(link)
	local id, suffix = link:match("item:(%d+):%-?%d+:%-?%d+:%-?%d+:%-?%d+:%-?%d+:(%-?%d+)")
	id = tonumber(id or link:match("item:(%d+)"))
	local t = id and item(id)
	if t and (suffix == nil or suffix == "0") then return t.stats, t end
	return G.TooltipStats(link) or (t and t.stats) or {}, t
end

-----------------------------------------
-- the player

P = {}  -- this render's player: class, race, level, stage, profile, owned
G.player = P

local function weaponPart(rowKey) return (rowKey == "OH" and "odps") or (rowKey == "RANGED" and "rdps") or "dps" end

-- Titan's Grip: with a two-hander in either hand you do 10% less physical damage, so a two-hander is worth that
-- much less to a "tg" list.
local TITANS_GRIP_COST = 0.9
-- A weapon type's worth for the spec in a hand (Profiles.lua's weaponFactor: Combat's axes in Classic and The
-- Burning Crusade, without Sword Specialization's extra attacks).
local function weaponFactor(prof, t, rowKey)
	if not (t and prof.weaponFactor and (rowKey == "MH" or rowKey == "OH") and t.class == 2) then return 1 end
	return prof.weaponFactor[t.subclass] or 1
end

local function gripCost(prof, twoHand)
	return (prof.weapons == "tg" and twoHand) and TITANS_GRIP_COST or 1
end

-- Can the profile use the item there? (MH, OH, RANGED or an armor row)
function G.Fits(prof, t, rowKey)
	local inv, sub, kind = t.inv, t.subclass, prof.weapons
	if rowKey == "RANGED" then
		if prof.ranged == "wand" then return inv == 26 and t.class == 2 and sub == 19 end
		if prof.ranged == "relic" then return inv == 28 end
		return (inv == 15 or inv == 25 or inv == 26) and t.class == 2 and sub ~= 19
	elseif rowKey == "MH" then
		if kind == "2h" then return inv == 17 end
		if kind == "tg" then return inv == 13 or inv == 17 or inv == 21 end
		if inv == 17 then return (kind == "caster" and not prof.onehand) or kind == "hunter" end
		if inv ~= 13 and inv ~= 21 then return false end
		return not prof.mh or prof.mh[sub] == true
	elseif rowKey == "OH" then
		if kind == "tg" then return inv == 13 or inv == 17 or inv == 22 end
		if kind == "dw" or kind == "hunter" then
			return (inv == 13 or inv == 22) and (not prof.oh or prof.oh[sub] == true)
		end
		if kind == "tank" then return inv == 14 end
		if kind == "caster" then return inv == 14 or inv == 23 end
		return false
	end
	return true
end

local function usable(t)
	if band(t.classes, G.CLASS_BIT[P.class] or 0) == 0 then return false end
	if t.races ~= 0 and band(t.races, P.raceBit) == 0 then return false end
	return true
end

-----------------------------------------
-- weapon skills you haven't learned

-- How many your class can learn: the count is kept with your character once you know them all, and nothing looks
-- again (a skill learned stays learned).
local function learnable()
	local bit, n = G.CLASS_BIT[select(2, UnitClass("player"))] or 0, 0
	for _, s in pairs(G.weaponSkills or {}) do
		if band(s[6], bit) ~= 0 then n = n + 1 end
	end
	return n
end
function G.WeaponSkillsDone()
	local db = JournalGearGuideCharDB
	return db and db.weaponSkillsKnown ~= nil and db.weaponSkillsKnown == learnable()
end

-- Fist Weapons never shows in the skill window, known or not (nor does IsSpellKnown say): a fist weapon's tooltip
-- does, its type in red until you've learned it. true, false, or nil while the client hasn't the item yet.
local FIST_WEAPONS, ROCKFIST = 15590, 11743
local fistKnown
local function knowsFist()
	if fistKnown then return true end
	if not GetItemInfo(ROCKFIST) then
		if Journal.QueryItem then Journal.QueryItem(ROCKFIST) end
		return nil
	end
	scan:SetOwner(WorldFrame, "ANCHOR_NONE")
	scan:ClearLines()
	scan:SetHyperlink("item:" .. ROCKFIST)
	for i = 2, (scan:NumLines() or 0) do
		local fs = _G["JournalGearGuideScanTipTextRight" .. i]
		if fs and fs:IsShown() and (fs:GetText() or ""):find("^Fist Weapon") then
			local _, green = fs:GetTextColor()
			fistKnown = green > 0.5
			return fistKnown
		end
	end
	return nil
end

-- true, false, or nil when there's no telling yet
function G.KnowsWeaponSkill(spell)
	if P.skillNames and P.skillNames[G.weaponSkills[spell][3]] then return true end
	if spell == FIST_WEAPONS then return knowsFist() end
	return (IsSpellKnown and IsSpellKnown(spell)) and true or false
end

-- The ones you're missing, those the profile's list uses first: { { spell, name, cost, level, soon (not the level
-- yet), used, cities } }, and the fewest cities that teach the ones you can learn now: { { city, { names } } }.
-- Goes by the last build's look at your skills; nil when there's nothing to say.
local INV_OF = { [1] = 17, [5] = 17, [6] = 17, [8] = 17, [10] = 17, [2] = 15, [3] = 26, [18] = 26, [16] = 25 }
function G.MissingWeaponSkills(prof)
	if not P.skillNames or not next(P.skillNames) then return nil end
	local bit, masters = G.CLASS_BIT[P.class] or 0, G.weaponMasters[P.faction] or {}
	local out, todo, unsure = {}, {}, false
	for spell, s in pairs(G.weaponSkills) do
		local known = band(s[6], bit) == 0 or G.KnowsWeaponSkill(spell)
		if known == nil then
			unsure = true
		elseif not known then
			local e = { spell = spell, name = s[1], cost = s[4], level = s[5], soon = s[5] > P.realLevel, cities = {} }
			local t = { class = 2, subclass = s[2], inv = INV_OF[s[2]] or 13 }
			e.used = G.Fits(prof, t, "MH") or G.Fits(prof, t, "OH") or G.Fits(prof, t, "RANGED")
			for _, m in ipairs(masters) do
				for _, id in ipairs(m[2]) do
					if id == spell then table.insert(e.cities, m[1]) end
				end
			end
			table.insert(out, e)
			if not e.soon then todo[spell] = e.name end
		end
	end
	if #out == 0 then
		if JournalGearGuideCharDB and not unsure then JournalGearGuideCharDB.weaponSkillsKnown = learnable() end
		return nil
	end
	table.sort(out, function (a, b)
		if (a.used and true or false) ~= (b.used and true or false) then return a.used and true or false end
		return a.name < b.name
	end)
	-- the city that teaches most of them, then the one that teaches most of the rest
	local route = {}
	while next(todo) do
		local best, names
		for _, m in ipairs(masters) do
			local l = {}
			for _, id in ipairs(m[2]) do
				if todo[id] then table.insert(l, todo[id]) end
			end
			if #l > 0 and (not best or #l > #names) then best, names = m, l end
		end
		if not best then break end
		table.insert(route, { best[1], names })
		for _, id in ipairs(best[2]) do todo[id] = nil end
	end
	return out, route
end

-- What you wear and carry: { [slot] = { link, id, stats, item } } and the bags' items by inventory type.
local function scanOwned()
	local worn, bags = {}, {}
	for slot = 1, 18 do
		local link = GetInventoryItemLink("player", slot)
		if link then
			local stats, t = G.LinkStats(link)
			local _, _, quality, _, _, _, _, _, equipLoc = GetItemInfo(link)
			worn[slot] = { link = link, id = tonumber(link:match("item:(%d+)")), stats = stats, item = t, quality = quality,
				twoHand = equipLoc == "INVTYPE_2HWEAPON" }
		end
	end
	for bag = 0, 4 do
		for i = 1, (GetContainerNumSlots(bag) or 0) do
			local link = GetContainerItemLink(bag, i)
			local id = link and tonumber(link:match("item:(%d+)"))
			if id then bags[id] = link end
		end
	end
	P.worn, P.bags = worn, bags
	-- your professions and their skill, by skill line
	local byName = {}
	for id, name in pairs(G.PROFESSIONS) do byName[name] = id end
	P.skills = {}
	-- every skill's name, for the weapon skills you're missing: not once you have them all
	P.skillNames = not G.WeaponSkillsDone() and {} or nil
	-- a collapsed header hides its skills: open those while reading, then close them again
	local opened = {}
	local i = 1
	while i <= (GetNumSkillLines and GetNumSkillLines() or 0) do
		local name, header, expanded, rank, _, modifier = GetSkillLineInfo(i)
		if header and not expanded and ExpandSkillHeader then
			opened[name] = true
			ExpandSkillHeader(i)
		elseif not header and byName[name] then
			-- with bonuses from gear and enchants (Finkle's Skinner takes Skinning past 300)
			P.skills[byName[name]] = (rank or 0) + (modifier or 0)
		end
		if not header and name and P.skillNames then P.skillNames[name] = true end
		i = i + 1
	end
	if next(opened) then
		for k = GetNumSkillLines(), 1, -1 do
			local name, header, expanded = GetSkillLineInfo(k)
			if header and expanded and opened[name] and CollapseSkillHeader then CollapseSkillHeader(k) end
		end
	end
	-- your talents: points in each, by name, the tree each is in, and points by tree, tier and column
	P.talents, P.talentTree, P.talentAt = {}, {}, {}
	for tab = 1, (GetNumTalentTabs and GetNumTalentTabs() or 0) do
		for i = 1, (GetNumTalents and GetNumTalents(tab) or 0) do
			local name, _, tier, column, rank = GetTalentInfo(tab, i)
			if name then P.talents[name], P.talentTree[name] = rank or 0, tab end
			if tier then P.talentAt[tab .. ":" .. tier .. ":" .. column] = rank or 0 end
		end
	end
end

-----------------------------------------
-- stages: what's open to you

-- From the Journal's instance list: each instance's page, whether the realm calls it a raid, its group
-- size and the stage that opens it. A map can hold two of the Journal's instances (Lower Blackrock Spire, a
-- dungeon, and Upper Blackrock Spire, a raid): those are matched by name.
local realmStage = {}
function G.LearnInstances()
	local J = Journal
	if not (J and J.LoadInstances) then return end
	J.LoadInstances(function (_, list)
		if not list then return end
		local perMap = {}
		for _, inst in ipairs(list) do
			perMap[inst.map] = (perMap[inst.map] or 0) + 1
		end
		for _, inst in ipairs(list) do
			-- the variants of Classic and The Burning Crusade, and Wrath's apart (Onyxia's Lair and Naxxramas have
			-- both: a Wrath instance (xp = 2) takes only Wrath's)
			local need, players, needW
			for _, v in ipairs(inst.variants or {}) do
				if (v.expansion or 0) <= 1 then
					need = need and math.min(need, v.reqState or 0) or (v.reqState or 0)
					players = math.max(players or 0, v.players or 0)
				elseif v.expansion == 2 then
					needW = needW and math.min(needW, v.reqState or 0) or (v.reqState or 0)
				end
			end
			for key, g in pairs(G.instances) do
				if g.map == inst.map and (perMap[inst.map] == 1 or g.name == inst.name
						or (g.xp == 2 and g.name:find(inst.name, 1, true) == 1)) then
					g.journalId, g.journalRaid = inst.id, inst.raid
					if g.xp == 2 then
						-- (a Wrath raid's size is its key's: the Journal's players are the largest variant's)
						if needW then realmStage[key] = needW end
					else
						if players and players > 0 then g.journalPlayers = players end
						if need then realmStage[key] = need end
					end
				end
			end
		end
	end)
end

function G.InstanceStage(key)
	local g = G.instances[key]
	if not g then return 99 end
	return math.max(g.stage, realmStage[key] or 0)
end

-- An instance's group size and kind as the realm has them.
function G.Players(g) return g.journalPlayers or g.players end
function G.IsRaid(g)
	if g.journalRaid ~= nil then return g.journalRaid end
	return g.raid or (G.Players(g) or 5) > 5
end

-- Aldor or Scryers: a player picks one, and the other's gear isn't theirs. Read from their reputations: the side
-- they stand better with once they differ; nil before they've chosen (both shown).
G.ALDOR, G.SCRYERS = 932, 934
function G.ShattrathSide()
	if not (GetNumFactions and GetFactionInfo) then return nil end
	local aldor, scryers
	for i = 1, GetNumFactions() do
		local name, _, standing = GetFactionInfo(i)
		if name == "The Aldor" then aldor = standing elseif name == "The Scryers" then scryers = standing end
	end
	if not aldor or not scryers or aldor == scryers then return nil end
	return aldor > scryers and G.ALDOR or G.SCRYERS
end
local function otherSide(rep)
	if SIDE_REP[rep] and SIDE_REP[rep] ~= P.faction then return true end
	return P.shattrath and (rep == G.ALDOR or rep == G.SCRYERS) and rep ~= P.shattrath
end

-- The yearly events whose bosses drop gear (level 80's), by the key the data uses: name, where the boss is, and the
-- word that finds it among the in-game Calendar's holidays (in its picture's name, or its title).
G.HOLIDAYS = {
	LOVE = { name = "Love is in the Air", place = "Shadowfang Keep", match = "love" },
	MIDSUMMER = { name = "Midsummer Fire Festival", place = "the Slave Pens", match = "midsummer" },
	BREWFEST = { name = "Brewfest", place = "Blackrock Depths", match = "brewfest" },
	HALLOWS = { name = "Hallow's End", place = "Scarlet Monastery", match = "hallow" },
}

-- One way to get an item: { kind, inst, chance, who, quest, stage, tier, order, open, why, ... }
-- carried: you have the item in your bags (an event's then counts all year)
-- The dungeon set upgrades (Dungeon Set 2) open at stage 3 by mod-individual-progression's default, or from the start
-- with its AllowEarlyDungeonSet2, which an addon can't see: from the start, unless /gear set2 late said otherwise.
function G.Set2Stage()
	return JournalGearGuideDB and JournalGearGuideDB.set2Late and 3 or 0
end

local function readSource(s, carried)
	local kind = s[1]
	local src = { kind = kind }
	if kind == "D" or kind == "C" then
		src.inst, src.chance, src.who = s[2], s[3], s[4]
		local g = G.instances[src.inst]
		if not g then return nil end
		src.stage = G.InstanceStage(src.inst)
		src.raid = G.IsRaid(g)
		src.heroic = g.heroic
		-- Wrath's: the stage the boss opens at (Vault of Archavon's: one a stage), a hard mode or a big ask (Ulduar's
		-- hard modes, Algalon, the Tribute Chests), and the emblems a token's item costs as well
		src.stage = math.max(src.stage, s[5] or 0)
		src.hard = s[6] == 1 or nil
		src.cur = s[7]
		src.size = g.size
		src.tier = src.raid and (TIER_RAID + (G.RAID_ORDER[src.inst] or 0)) or (g.heroic and TIER_HEROIC or TIER_DUNGEON)
	elseif kind == "Q" then
		src.quest, src.who, src.inst, src.stage, src.races, src.qlevel = s[2], s[3], s[4] ~= 0 and s[4] or nil, s[5], s[6], s[7]
		-- the chain as your faction starts it: { first quest, title, quest givers, all trainers, quests in it }
		local chain = (P.faction == "Horde" and s[10] or s[9]) or {}
		if G.set2Quests[src.quest] then src.stage = G.Set2Stage() end
		src.need = s[8] or 0
		src.start, src.startName, src.givers, src.trainer, src.chain = chain[1] or s[2], chain[2] or s[3], chain[3] or 1,
			chain[4] == 1, chain[5] or 1
		-- a quest that needs something only a profession gets (a hide skinned from a boss)
		src.prof, src.profRank = s[12] ~= 0 and s[12] or nil, s[13]
		-- a legendary-class chain (Thunderfury, Quel'Serrar): rare raid drops, many runs
		-- or a Darkmoon deck (The Burning Crusade's): eight cards, handed in only while the Faire's in town
		src.faire = s[14] == 3
		src.hard = s[14] == 1 or src.faire
		-- an Alterac Valley quest: a battleground's worth of time
		src.bg = s[14] == 2
		-- The Burning Crusade's: the reputation it needs
		src.rep, src.rank = s[15], s[16]
		if otherSide(src.rep) then return nil end
		if src.races ~= 0 and band(src.races, P.raceBit) == 0 then return nil end
		local classes = s[11] or 0
		if classes ~= 0 and band(classes, G.CLASS_BIT[P.class] or 0) == 0 then return nil end
		if src.inst then
			local g = G.instances[src.inst]
			src.stage = math.max(src.stage, G.InstanceStage(src.inst))
			src.raid = g and G.IsRaid(g)
			src.tier = src.raid and (TIER_RAID + (G.RAID_ORDER[src.inst] or 0)) or TIER_DUNGEON
		else
			-- an Alterac Valley quest goes with the PvP gear, not with the easy quests out in the world
			src.tier = src.bg and tierAfterRaids(8) or TIER_EASY
		end
	elseif kind == "W" then
		-- a world drop: { "W", best chance, lowest level, highest level of the mobs, 1 when it binds on equip,
		-- rare spawns with a better chance, their best chance }; how hard it is goes by the ordinary mobs
		src.chance, src.lo, src.hi, src.boe = s[2], s[3], s[4], s[5] == 1
		src.rare, src.rareChance = s[6], s[7]
		src.stage, src.tier = 0, TIER_DUNGEON
	elseif kind == "B" then
		-- a world boss: { "B", who, where, chance, stage }: a 40-player raid out in the world, days between spawns
		src.who, src.zone, src.chance, src.stage = s[2], s[3], s[4], s[5]
		src.raid, src.tier = true, tierAfterRaids(9)
	elseif kind == "T" then
		-- raid trash (Wrath's: a heroic dungeon's too): { "T", instance, best chance per kill, 1 when it binds on equip }
		src.inst, src.chance, src.boe = s[2], s[3], s[4] == 1
		local g = G.instances[src.inst]
		src.stage = G.InstanceStage(src.inst)
		src.raid = g and G.IsRaid(g)
		src.heroic = g and g.heroic
		src.tier = src.raid and (TIER_RAID + (G.RAID_ORDER[src.inst] or 0)) or TIER_DUNGEON
	elseif kind == "P" then
		-- a PvP vendor: { "P", who, honor, PvP rank needed (5-18, 0 none), reputation's faction, its standing,
		-- stage it's sold from, stage it's no longer sold at (0: never), vendor's side (1 Alliance, 2 Horde, 0 either) }
		src.who, src.honor, src.prank, src.rep, src.rank = s[2], s[3], s[4], s[5], s[6]
		if SIDE_REP[src.rep] and SIDE_REP[src.rep] ~= P.faction then return nil end
		local side = (s[9] == 1 and "Alliance") or (s[9] == 2 and "Horde") or nil
		if side and side ~= P.faction then return nil end
		if (s[8] or 0) > 0 and P.stage >= s[8] then return nil end
		-- The Burning Crusade's: arena points, personal rating, arena season (0: honor gear); Wrath's what else it
		-- costs (Stone Keeper's Shards, marks)
		src.arena, src.rating, src.season = s[10] or 0, s[11] or 0, s[12] or 0
		src.cur = s[13]
		if src.season ~= 0 and src.season ~= (P.phase == 2 and G.ARENA_SEASON_WOTLK or G.ARENA_SEASON) then return nil end
		src.stage, src.tier = s[7] or 0, tierAfterRaids(8)
	elseif kind == "V" then
		src.who, src.price, src.rep, src.rank, src.stage = s[2], s[3], s[4], s[5], s[6]
		if otherSide(src.rep) then return nil end
		-- the other side's vendor (The Burning Crusade's: 1 Alliance, 2 Horde)
		if (s[8] == 1 and P.faction ~= "Alliance") or (s[8] == 2 and P.faction ~= "Horde") then return nil end
		-- Badges of Justice (The Burning Crusade): heroics' worth of them; Wrath's: what it costs ({ { currency,
		-- count } }: emblems, Champion's Seals, ...)
		src.badges = (s[7] or 0) > 0 and s[7] or nil
		src.cur = s[9]
		src.tier = (src.badges or (src.cur and G.EMBLEMS[src.cur[1][1]])) and TIER_HEROIC or TIER_EASY
	elseif kind == "X" then
		-- crafted: { "X", "Crafted: Alchemy", profession, skill, stage, "where the recipe comes from", its instance,
		-- 1 when it binds on pickup (only a crafter with the skill can have it) }
		src.who, src.skill, src.rank, src.stage, src.tier = s[2], s[3], s[4], s[5] or 0, TIER_EASY
		src.where = s[6] ~= "" and s[6] or nil
		src.recipeInst = s[7] ~= 0 and s[7] or nil
		src.bop = s[8] == 1
		-- a recipe that drops in a raid (Lionheart Helm's plans: Onyxia, Ragnaros): the craft is that raid's step
		local g = src.recipeInst and G.instances[src.recipeInst]
		if g and G.IsRaid(g) then
			src.inst, src.raid = src.recipeInst, true
			src.tier = TIER_RAID + (G.RAID_ORDER[src.inst] or 0)
		end
	elseif kind == "E" then
		-- a yearly event's boss: { "E", event, boss, chance, the reward bag it comes in }: only while the event is on
		-- (P.holidays: Gear.lua reads the Calendar), or, still locked, in the days before it
		local dates = P.holidays and P.holidays[s[2]]
		if not dates and not carried then return nil end
		src.holiday, src.who, src.chance, src.bag = s[2], s[3], s[4], s[5]
		src.dates, src.stage, src.tier = dates, P.stage, TIER_DUNGEON
		-- (a reward bag's: a small chance once a day)
		src.hard = src.bag and true or nil
		if dates and not dates.on and not carried then src.opens = G.HOLIDAYS[s[2]].name .. " starts " .. dates.from end
	else
		return nil
	end
	src.open = src.stage <= P.stage and not src.opens
	-- usable now: open, and you're the level its quest needs
	src.ok = src.open and (src.need or 0) <= P.level
	return src
end

-- How far up the way to gear a candidate is: 0 without raiding (quests, dungeons, crafts, vendors), 1 a small
-- raid, the usual last stop before the big raids, 2 a big raid. The small raids are named, not found by group
-- size: Upper Blackrock Spire in Classic, Karazhan and Zul'Aman (the 10-player raids) in The Burning Crusade, so
-- Where to go next shows them beside the best big raid ("list": only while your list has something from it). In
-- Wrath every raid has a 10-player size, so none counts as a stop on the way.
G.SMALL_RAIDS = { [2291] = true, [532] = "list", [568] = "list" }
local function rung(c)
	if (c.tier or 0) < TIER_RAID then return 0 end
	if c.src and c.src.inst and G.SMALL_RAIDS[c.src.inst] then return 1 end
	return 2
end
G.Rung = rung

-- How hard a source is: 1 easy, 2 medium, 3 hard.
function G.Difficulty(src)
	-- the dungeon set upgrades past the first (the bracers): a long chain through several dungeons, with materials
	if src.kind == "Q" and G.set2Quests[src.quest] and (src.chain or 1) > 1 then return 2 end
	if src.kind == "Q" and not src.rep then return src.hard and 3 or ((src.inst or src.bg) and 2 or 1) end
	if src.kind == "V" or (src.kind == "Q" and src.rep) then
		-- Wrath's: by the reputation (Revered Medium, Exalted Hard) and by what it costs (an emblem's, Champion's
		-- Seals); anything else bought (a Kirin Tor ring for the one before it) Easy
		if P.phase == 2 then
			local d = ((src.rank or 0) >= 7 and 3) or ((src.rank or 0) >= 6 and 2) or 1
			for _, c in ipairs(src.cur or {}) do
				d = math.max(d, G.EMBLEMS[c[1]] or ((c[1] == CHAMPIONS_SEAL or c[1] == WINTERGRASP_MARK) and 2) or 1)
			end
			return d
		end
		-- The Burning Crusade's reputations take longer to reach: Revered and Badges of Justice are Medium, Exalted Hard
		if P.phase == 1 then return ((src.rank or 0) >= 7 and 3) or (((src.rank or 0) >= 6 or src.badges) and 2) or 1 end
		return (src.rank or 0) >= 6 and 3 or ((src.rank or 0) >= 5 and 2 or 1)
	end
	-- PvP: battlegrounds' worth of honor; Hard for rank 12 (General, Marshal) and up, or Revered and up
	if src.kind == "P" then return ((src.prank or 0) >= 16 or (src.rank or 0) >= 6 or (src.arena or 0) > 0) and 3 or 2 end
	if src.kind == "X" then return src.raid and 3 or 2 end
	-- a yearly event's boss: one easy fight
	if src.kind == "E" then return src.bag and 3 or 1 end
	local c = src.chance or 0
	-- a world drop: by how long it takes, at about two kills a minute (half an hour or less is easy)
	-- raid trash: many runs' worth of trash for one drop; a world boss: days between kills
	-- (Wrath's heroic dungeons stay Medium, as their bosses do)
	if src.kind == "T" and P.phase == 2 and src.heroic then return 2 end
	if src.kind == "T" or src.kind == "B" then return 3 end
	if src.kind == "W" then
		if c >= 1 / 60 then return 1 end
		if c >= 1 / 240 then return 2 end
		return 3
	end
	-- Wrath's: by the order you'd go through it, as The Burning Crusade's heroic keys made it there: its normal
	-- dungeons Easy, its heroics Medium, its raids Hard (a hard mode or heroic mode too, as a big ask), however
	-- likely the drop is.
	if P.phase == 2 and (src.kind == "D" or src.kind == "C") then
		if src.raid or src.hard then return 3 end
		return src.heroic and 2 or 1
	end
	if src.raid then
		if c >= G.EASY then return 2 end
		return 3
	end
	-- a heroic dungeon: Medium (the key takes Revered), Hard for a rare drop
	if src.heroic then return c >= G.MEDIUM and 2 or 3 end
	if c >= G.EASY then return 1 end
	if c >= G.MEDIUM then return 2 end
	return 3
end

-- An item's sources you can use, the easiest first; and whether any is open.
G.ReadSource = readSource

local function sourcesOf(t)
	local list = {}
	for _, s in ipairs(t.sources) do
		local src = readSource(s, P.bags and P.bags[t.id] ~= nil)
		if src then table.insert(list, src) end
	end
	table.sort(list, function (a, b)
		if a.ok ~= b.ok then return a.ok end
		if a.open ~= b.open then return a.open end
		if a.tier ~= b.tier then return a.tier < b.tier end
		return (a.chance or 1) > (b.chance or 1)
	end)
	return list
end

-- A yearly event's item: a list can't have hand-picked it (it's only there two weeks a year), so it counts as if it
-- were, or the hand-picked items' bonus would put it behind weaker ones.
local function holidayItem(t)
	local s = t and t.sources and t.sources[1]
	return s and s[1] == "E" or nil
end

-----------------------------------------
-- the steps

local curatedValue, curatedOH = {}, {}
local function curatedFor(profileKey)
	local key = ((P.phase == 2 and "wotlk:") or (P.phase == 1 and "tbc:") or "") .. profileKey
	if curatedValue[key] then return curatedValue[key], curatedOH[key] end
	local map, oh = {}, {}
	for _, e in ipairs((G.Phased("curated") or {})[profileKey] or {}) do
		map[e[1]] = (e[2] and e[2] > 0) and e[2] or true
		-- (Wrath: a weapon's own value in the off hand)
		if e[3] then oh[e[1]] = e[3] end
	end
	curatedValue[key], curatedOH[key] = map, oh
	return map, oh
end

-- A candidate: { item, value, sources, src (the one shown), tier, open, lock }
-- How much of a weapon's value its speed keeps in a hand, by the profile's preference: { speed, per second,
-- "slow" or "fast" }; at most a tenth off.
-- Best value first; equal values by item id, so a list doesn't change with the order items were read in.
-- (A candidate has its item; what you wear has only its id: two worn trinkets of no value, a Carrot on a Stick
-- and a Nifty Stopwatch, tie.)
local function byValue(a, b)
	if a.value ~= b.value then return a.value > b.value end
	return (a.item and a.item.id or a.id) < (b.item and b.item.id or b.id)
end

local function speedFactor(pref, speed)
	if not pref or not speed or speed <= 0 then return 1 end
	local off = pref[3] == "slow" and (pref[1] - speed) or (speed - pref[1])
	if off <= 0 then return 1 end
	return 1 - math.min(pref[4] or 0.1, off * pref[2])
end

-- A caster's weapon (intellect, spell power, spirit, no fighting stats): never a melee or tank pick, however
-- much damage it does (a rogue with Verimonde's Last Resort, a cat with Finkle's Lava Dredger).
local CASTER_STATS = { int = true, sp = true, spi = true, mp5 = true, heal = true, shadow = true, fire = true,
	frost = true, arcane = true, nature = true, holy = true, spen = true, scrit = true }
local FIGHTING_STATS = { agi = true, str = true, ap = true, rap = true, fap = true, crit = true, mcrit = true,
	hit = true, mhit = true, exp = true, arp = true, haste = true, mhaste = true, dodge = true, parry = true,
	def = true, block = true, bv = true }
local function casterWeapon(stats)
	local caster, fighting = false, false
	for k in pairs(stats) do
		if CASTER_STATS[k] then caster = true end
		if FIGHTING_STATS[k] then fighting = true end
	end
	return caster and not fighting
end

-----------------------------------------
-- gems (The Burning Crusade)

-- Socket colours (bits, as DataTBC.lua's sockets) and the gem lists' names for them.
local SOCKET_LIST = { [2] = "red", [4] = "yellow", [8] = "blue", [1] = "meta" }
G.SOCKET_LIST = SOCKET_LIST
-- each socket colour's icon, as in the item's own tooltip
local SOCKET_ICONS = { [1] = "Meta", [2] = "Red", [4] = "Yellow", [8] = "Blue" }
function G.SocketIcon(col)
	return "Interface\\ItemSocketingFrame\\UI-EmptySocket-" .. (SOCKET_ICONS[col] or "Prismatic")
end

-- Why a gem isn't one you can get yet, briefly: "(Jewelcrafting 350)", "(stage 12)"; nil when you can.
local SKILL_NAMES = { [755] = "Jewelcrafting" }
function G.GemNote(id)
	local info = G.gemInfo and G.gemInfo[id]
	if info and info.skill and (P.skills[info.skill] or 0) < (info.rank or 0) then
		return "(" .. (SKILL_NAMES[info.skill] or "a profession") .. " " .. info.rank .. ")"
	end
	local x = G.extraItems and G.extraItems[id]
	local stage
	for _, s in ipairs(x and x[4] or {}) do
		local src = readSource(s)
		if src and src.open then return nil end
		if src and src.stage and (not stage or src.stage < stage) then stage = src.stage end
	end
	return stage and stage > (P.stage or 0) and ("(stage " .. stage .. ")") or nil
end

local function gemOpen(id)
	local x = G.extraItems and G.extraItems[id]
	for _, s in ipairs(x and x[4] or {}) do
		local src = readSource(s)
		if src and src.open then return true end
	end
	return false
end

-- The gem a spec puts in each colour of socket, its worth, and the best of them for any socket: the first of
-- its list that's open at your stage, or the first in a preview (a Cheaper pair's cheaper gem isn't the pick).
local function pickGems(profileKey, weights)
	-- (Wrath's lists: G.gemsWotLK; The Burning Crusade's are G.gems)
	local all = P.phase == 2 and G.gemsWotLK or G.gems
	local lists = all and all[profileKey]
	if not lists then return nil end
	-- what a gem's worth: counting the caps your gear's already reached (Enhance.lua), as enchants do
	local room = G.CapRoom and G.CapWorth and G.CapRoom()
	local function worth(stats) return room and G.CapWorth(stats, room) or G.Score(stats, weights) end
	-- id: the gem for each colour; cheap: its Cheaper partner (for items you'll replace); worth: every gem's worth
	local pick = { id = {}, cheap = {}, value = {}, worth = {}, best = 0, bestId = nil }
	for bit, col in pairs(SOCKET_LIST) do
		local first, chosen
		-- the first open in the list's order (a Cheaper pair: the better gem, then the cheaper one); a gem that
		-- needs a profession (Wrath's Dragon's Eyes: Jewelcrafting) only with it
		for _, e in ipairs(lists[col] or {}) do
			local info = G.gemInfo[e[1]]
			if info and (not info.skill or (P.skills[info.skill] or 0) >= (info.rank or 0)) then
				first = first or e[1]
				if not P.preview and gemOpen(e[1]) then chosen = e[1]; break end
			end
		end
		chosen = chosen or first
		if chosen then
			pick.cheap[bit] = chosen
			for _, e in ipairs(lists[col] or {}) do
				if e[4] == chosen and G.gemInfo[e[1]] then pick.cheap[bit] = e[1] end
			end
			for _, id in ipairs({ chosen, pick.cheap[bit] }) do pick.worth[id] = worth(G.gemInfo[id][3]) end
			pick.id[bit], pick.value[bit] = chosen, worth(G.gemInfo[chosen][3])
			if bit ~= 1 and pick.value[bit] > pick.best then pick.best, pick.bestId, pick.bestBit = pick.value[bit], chosen, bit end
		end
	end
	return pick
end
G.PickGems = pickGems

-- What an item's sockets add, filled with the spec's gems: each with its colour's gem and the socket bonus, or
-- every one with the best gem when the bonus isn't worth matching. The meta gem counts unless the list's gems
-- don't meet its requirement (P.metaOff). Also which way won, for showing the gems.
function G.GemFill(t, weights)
	local sk = P.gems and G.sockets and G.sockets[t.id]
	if not sk then return 0, nil end
	local matched, any = 0, 0
	for _, col in ipairs(sk) do
		if col == 1 then
			local v = P.metaOff and 0 or (P.gems.value[1] or 0)
			matched, any = matched + v, any + v
		else
			matched = matched + (P.gems.value[col] or 0)
			any = any + P.gems.best
		end
	end
	local bonus = G.enchantStats and G.enchantStats[sk.bonus]
	matched = matched + (bonus and G.Score(bonus, weights) or 0)
	if matched >= any then return matched, true end
	return any, false
end

-- Meta gem requirements: { colour (2 red, 3 yellow, 4 blue), comparator (5: at least count, 3: more than the other
-- colour), other colour, count }. Met by colour counts (bits), or the colour (bit) still needed.
local CONDITION_BIT = { [2] = 2, [3] = 4, [4] = 8 }
G.CONDITION_BIT = CONDITION_BIT
local function conditionMet(m, count)
	local have = count[CONDITION_BIT[m[1]] or 0] or 0
	return not ((m[2] == 5 and have < m[4]) or (m[2] == 3 and have <= (count[CONDITION_BIT[m[3]] or 0] or 0)))
end
local function metaNeeds(meta, count)
	for _, m in ipairs(meta) do
		if not conditionMet(m, count) then return CONDITION_BIT[m[1]] end
	end
	return nil
end
G.MetaConditionMet = conditionMet

-- The gems for some items' sockets: { { id =, best = } ... } -> plan[i][k] = gem, met (nil: no meta gem among them).
-- Each item as its worth counts it (its colour's gems and the bonus, or the best gem in every socket); the best
-- gems in a best-in-slot item, the cheaper of each pair in one you'll replace. With a meta gem among them whose
-- requirement isn't met, gems that give the colours it needs go in where they cost least (socket bonuses
-- counted), until it is or nothing's left to swap. balance = false: no swapping (one item on its own).
function G.GemPlan(list, balance)
	local pick = P.gems
	if not pick then return {}, nil end
	local plan, metaAt = {}, false
	local function itemWorth(i, gems)
		local sk, total, all = G.sockets[list[i].id], 0, true
		for k, col in ipairs(sk) do
			local id = gems[k]
			if col ~= 1 then
				total = total + (id and pick.worth[id] or 0)
				if not (id and band(G.gemInfo[id][1], col) ~= 0) then all = false end
			end
		end
		local bonus = all and G.enchantStats and G.enchantStats[sk.bonus]
		return total + (bonus and G.Score(bonus, P.profile.weights) or 0)
	end
	for i, it in ipairs(list) do
		local sk = G.sockets and G.sockets[it.id]
		plan[i] = {}
		if sk then
			local ids = it.best and pick.id or pick.cheap
			local _, matched = G.GemFill({ id = it.id }, P.profile.weights)
			local anyGem = it.best and pick.bestId or pick.cheap[pick.bestBit or 0] or pick.bestId
			for k, col in ipairs(sk) do
				if col == 1 then
					plan[i][k], metaAt = pick.id[1], true
				else
					plan[i][k] = matched and ids[col] or anyGem
				end
			end
		end
	end
	local meta = metaAt and pick.id[1] and G.gemInfo[pick.id[1]] and G.gemInfo[pick.id[1]].meta
	if not meta then return plan, metaAt and true or nil end
	-- coloured gems by colour bit, with some sockets swapped (swap["i:k"] = gem)
	local function counts(swap)
		local count = { [2] = 0, [4] = 0, [8] = 0 }
		for i in ipairs(list) do
			local sk = G.sockets[list[i].id]
			for k, col in ipairs(sk or {}) do
				local id = swap and swap[i .. ":" .. k] or plan[i][k]
				if col ~= 1 and id then
					for b in pairs(count) do
						if band(G.gemInfo[id][1], b) ~= 0 then count[b] = count[b] + 1 end
					end
				end
			end
		end
		return count
	end
	local now = counts()
	if not metaNeeds(meta, now) then return plan, true end
	if balance == false then return plan, false end
	-- the colours still missing, and how many: only gems giving one of them are worth swapping in, and no more
	-- swaps than that (plus one, for a swap that also costs a colour)
	local missing, short = {}, 0
	for _, m in ipairs(meta) do
		local b = CONDITION_BIT[m[1]] or 0
		local gap = m[2] == 5 and (m[4] - (now[b] or 0)) or (m[2] == 3 and ((now[CONDITION_BIT[m[3]] or 0] or 0) + 1 - (now[b] or 0)) or 0)
		if gap > 0 then missing[b], short = true, short + gap end
	end
	-- Every set of swaps (one per socket, up to four) to another of the item's gems; the cheapest that meets the
	-- requirement wins, each item's worth counted with all its swaps (so socket bonuses lost or gained count).
	-- the moves: one socket to a gem giving a missing colour, or a whole item to its matching gems (its socket
	-- bonus in one move); each move is { i = item, set = { [socket] = gem } }
	local function gives(g)
		for b in pairs(missing) do
			if band(G.gemInfo[g][1], b) ~= 0 then return true end
		end
		return false
	end
	local cands = {}
	for i, it in ipairs(list) do
		local ids = it.best and pick.id or pick.cheap
		local sk = G.sockets[it.id] or {}
		local match, differs = {}, false
		for k, col in ipairs(sk) do
			if col ~= 1 then
				local seen = {}
				for _, bit in ipairs({ 2, 4, 8 }) do
					local g = ids[bit]
					if g and g ~= plan[i][k] and not seen[g] and gives(g) then
						seen[g] = true
						table.insert(cands, { i = i, set = { [k] = g } })
					end
				end
				match[k] = ids[col]
				if ids[col] and ids[col] ~= plan[i][k] then differs = true end
			end
		end
		if differs then table.insert(cands, { i = i, set = match }) end
	end
	local base = {}
	for i in ipairs(list) do base[i] = itemWorth(i, plan[i]) end
	-- the counts as swaps go in and out (one gem's colours off, the other's on), so each combination is cheap
	local count = counts()
	local function shift(id, by)
		local bits = G.gemInfo[id][1]
		for b in pairs(count) do
			if band(bits, b) ~= 0 then count[b] = count[b] + by end
		end
	end
	local swapAt, chosen = {}, {}
	for i in ipairs(list) do swapAt[i] = {} end
	local bestCost, bestSet
	local function cost()
		local touched, total = {}, 0
		for _, c in ipairs(chosen) do touched[c.i] = true end
		for i in pairs(touched) do
			local trial = {}
			for k, v in pairs(plan[i]) do trial[k] = swapAt[i][k] or v end
			total = total + base[i] - itemWorth(i, trial)
		end
		return total
	end
	local MAX_SWAPS = math.min(3, short + 1)
	local function search(from)
		if #chosen > 0 and not metaNeeds(meta, count) then
			local c = cost()
			if not bestCost or c < bestCost then
				bestCost, bestSet = c, {}
				for n, x in ipairs(chosen) do bestSet[n] = x end
			end
		end
		if #chosen == MAX_SWAPS then return end
		for n = from, #cands do
			local c = cands[n]
			local free = true
			for k in pairs(c.set) do
				if swapAt[c.i][k] then free = false end
			end
			if free then
				for k, g in pairs(c.set) do
					swapAt[c.i][k] = g
					if plan[c.i][k] then shift(plan[c.i][k], -1) end
					shift(g, 1)
				end
				chosen[#chosen + 1] = c
				search(n + 1)
				chosen[#chosen] = nil
				for k, g in pairs(c.set) do
					shift(g, -1)
					if plan[c.i][k] then shift(plan[c.i][k], 1) end
					swapAt[c.i][k] = nil
				end
			end
		end
	end
	search(1)
	if not bestSet then return plan, false end
	for _, c in ipairs(bestSet) do
		for k, g in pairs(c.set) do plan[c.i][k] = g end
	end
	return plan, true
end

-- The best in slot's items (each row's last step), for its gem plan.
local function bisItems(rows)
	local list = {}
	for _, r in ipairs(rows) do
		local c = r.steps and r.steps[#r.steps]
		if c and G.sockets and G.sockets[c.item.id] then table.insert(list, { id = c.item.id, best = true, row = r.row.key }) end
	end
	return list
end

-- Does the best in slot's gem plan switch its meta gem on (or has it none)?
local function metaMet(rows)
	local _, met = G.GemPlan(bisItems(rows))
	return met ~= false
end

local function candidate(t, prof, rowKey, curated)
	if t.prof and (P.skills[t.prof] or 0) < (t.profRank or 0) then return nil end
	if (rowKey == "MH" or rowKey == "OH") and (prof.role == "Melee damage" or prof.role == "Tank")
		and not curated[t.id] and casterWeapon(t.stats) then
		return nil
	end
	local srcs = sourcesOf(t)
	-- Bind on Pickup crafts, and quests that need something only a profession gets: only for someone with
	-- that profession (locked until the skill's there)
	local craftLock
	for i = #srcs, 1, -1 do
		local s = srcs[i]
		local skill, rank = s.bop and s.skill, s.rank
		if not skill and s.prof then skill, rank = s.prof, s.profRank end
		if skill then
			local have = P.skills[skill]
			if not have then
				table.remove(srcs, i)
			elseif have < (rank or 0) then
				craftLock = "Needs " .. (G.PROFESSIONS[skill] or "the profession") .. " " .. rank
			end
		end
		-- a Darkmoon card's worth is its effect, not its stats: only on the lists that hand-pick it
		if s.faire and not curated[t.id] then table.remove(srcs, i) end
	end
	if #srcs == 0 then return nil end
	-- (the second pass's weights, with hit worth less, for the items picked by their stats; hand-picked ones
	-- keep theirs, so the guides' best in slot stays)
	local listWeights = (P.scaledWeights and not curated[t.id]) and P.scaledWeights or prof.weights
	local value = (G.Score(t.stats, listWeights, weaponPart(rowKey)) + G.GemFill(t, listWeights)) * gripCost(prof, t.inv == 17)
		* weaponFactor(prof, t, rowKey)
	local pick = curated[t.id] or holidayItem(t)
	if pick then
		-- a hand-picked weapon's worth is for the main hand; in the off hand, as much less as off-hand damage is,
		-- unless it has an off-hand value of its own
		local ohPick = rowKey == "OH" and select(2, curatedFor(P.profileKey))[t.id]
		if ohPick then
			pick = ohPick
		elseif type(pick) == "number" and rowKey == "OH" and (prof.weights.dps or 0) > 0 then
			pick = pick * (prof.weights.odps or 0) / prof.weights.dps
		end
		if type(pick) == "number" then value = math.max(value, pick) end
		value = value * CURATED_BONUS
	elseif prof.speed and (rowKey == "MH" or rowKey == "OH" or rowKey == "RANGED") then
		-- the right speed for the hand (hand-picked items already are)
		value = value * speedFactor(prof.speed[rowKey == "MH" and "mh" or (rowKey == "OH" and "oh" or "ranged")], t.stats.speed)
	end
	if value <= 0 then return nil end
	local src = srcs[1]
	local c = { item = t, value = value, sources = srcs, src = src, tier = src.tier, curated = curated[t.id] and true or false }
	local need = math.max(t.req, src.need or 0)
	c.stage, c.need = src.stage, need
	c.open = src.open and need <= P.level and not craftLock
	-- Soon: open at your stage, but you're not the level for it yet
	c.soon = src.open and need > P.realLevel
	-- open at your stage but your profession's skill isn't there yet: shown on the way up as Soon, with the
	-- skill it needs, rather than dropped
	if craftLock and src.open then c.skillLocked, c.soon = true, true end
	if craftLock then
		c.lock = craftLock
	elseif need > P.level and src.open then
		c.lock = "Requires level " .. need
	elseif src.opens then
		c.lock = src.opens
	elseif not src.open then
		local g = src.inst and G.instances[src.inst]
		if g then
			c.lock = "Opens with " .. g.name .. " (Stage " .. src.stage .. ")"
		else
			c.lock = "Opens at Stage " .. src.stage
		end
	end
	-- In a preview, the level you can first get it at.
	if P.preview and need > P.realLevel then c.availableAt = need end
	return c
end

-- Candidates for a row, by tier.
local function candidates(row, prof, curated)
	local out = {}
	local byI = itemsByInv()
	for inv, list in pairs(byI) do
		local ok
		if row.weapon then
			ok = inv == 13 or inv == 14 or inv == 15 or inv == 17 or inv == 21 or inv == 22 or inv == 23
				or inv == 25 or inv == 26 or inv == 28
		else
			ok = row.inv[inv]
		end
		if ok then
			for _, t in ipairs(list) do
				if usable(t) and (not row.weapon or G.Fits(prof, t, row.weapon)) then
					local c = candidate(t, prof, row.key, curated)
					if c then table.insert(out, c) end
				end
			end
		end
	end
	-- Profession gear only when it's clearly better than the best you can get without it.
	local best = 0
	for _, c in ipairs(out) do
		if c.open and not c.item.prof and c.value > best then best = c.value end
	end
	for i = #out, 1, -1 do
		if out[i].item.prof and out[i].value < best * PROFESSION_GEAR_GAIN then table.remove(out, i) end
	end
	return out
end

-- What you have for a row: its value and what it is. For rings and trinkets, the weaker of the two
-- (the one an upgrade replaces), with the stronger kept too.
local function ownedFor(row, prof, curated)
	local part = weaponPart(row.key)
	local list = {}
	for _, slot in ipairs(row.slots) do
		local w = P.worn[slot]
		if w then
			-- (with its sockets filled as a candidate's would be)
			local weights = P.scaledWeights or prof.weights
			local value = (G.Score(w.stats, weights, part) + (w.item and G.GemFill(w.item, weights) or 0))
				* gripCost(prof, w.twoHand) * weaponFactor(prof, w.item, row.key)
			-- valued as the same item would be in the list
			local pick = curated[w.id] or holidayItem(w.item)
			if pick then
				if type(pick) == "number" then value = math.max(value, pick) end
				value = value * CURATED_BONUS
			end
			table.insert(list, { worn = w, value = value, id = w.id })
		end
	end
	local o
	if row.pair then
		table.sort(list, byValue)
		if #list < 2 then
			o = { value = 0, weak = nil, strong = list[1], all = list }
		else
			o = { value = list[2].value, weak = list[2], strong = list[1], all = list }
		end
	else
		o = { value = list[1] and list[1].value or 0, weak = list[1], strong = list[1], all = list }
	end
	-- A preview shows what you wear, but its goals are for the level cap, so nothing you have counts yet.
	if P.preview then o.value = 0 end
	return o
end


-- A yearly event's item that starts within days (locked till then), as good news on its way: the best one that beats
-- the easy way in you have now (floor), since once it's on it's the easy way in. It gets a row of its own, so what
-- opens next at your stage still shows.
local function soonItem(pool, floor, final)
	local best
	for _, c in ipairs(pool) do
		if c.src.opens and not c.src.hard and not final[c] and c.value > floor * STEP_GAIN + 0.5
			and (not best or c.value > best.value) then
			best = c
		end
	end
	return best
end

-- Whether a source is a big ask: a legendary-class chain, a world boss or Hard PvP gear (a high rank, Revered), and a
-- legendary item, whatever its way.
local function bigAsk(c)
	local src = c.src
	return src.hard or src.kind == "B" or (src.kind == "P" and G.Difficulty(src) == 3) or c.item.quality == 5
end

-- When the best you can get now comes from a raid: the best you can get without one, so a crafted or dungeon item
-- isn't hidden just because it's no easier on paper. A big ask only when there's nothing else. pool: the row's
-- upgrades; top: the best you can get now (nil when one of them needs no raid: that's the one).
local function withoutRaid(pool, top)
	local least
	for _, c in ipairs(top) do
		if not c.src.raid then return nil end
		if not least or c.value < least then least = c.value end
	end
	local best, bestBig
	for _, c in ipairs(pool) do
		if (c.open or c.skillLocked) and not c.src.raid and least and c.value < least then
			local big = bigAsk(c) and true or false
			if not best or (bestBig and not big) or (big == bestBig and c.value > best.value) then best, bestBig = c, big end
		end
	end
	return best
end

-- The steps for one row: { owned, steps = { candidate... } (each with .role "get", "next" or "bis"), best (true
-- when what you have beats everything Classic has), upgrades (open candidates better than yours) }.
-- exclude: items another row already shows (the main hand's, for the off hand).
function G.BuildRow(row, prof, profileKey, ohRef, exclude)
	local curated = curatedFor(profileKey)
	local owned = ownedFor(row, prof, curated)
	local cands = candidates(row, prof, curated)

	-- A one-hander in the main hand comes with an off-hand; a two-hander doesn't.
	local base = owned.value
	if row.key == "MH" and (prof.weapons == "caster" or prof.weapons == "hunter") then
		for _, c in ipairs(cands) do
			if c.item.inv ~= 17 then
				-- a one-hander that adds next to nothing itself (a stamina-only quest sword) is no step up: it
				-- would only look like one for the off-hand counted with it
				c.weak = not c.curated and c.value < (ohRef or 0) * 0.25
				c.value = c.value + (ohRef or 0)
			end
		end
		local w = not P.preview and P.worn[16]
		if w and not w.twoHand then base = base + (ohRef or 0) end
	end
	owned.value = base

	-- What you wear isn't offered again, nor what another row already shows.
	local wornIds = {}
	if not P.preview then
		for _, o in ipairs(owned.all) do wornIds[o.id] = true end
	end
	local pool = {}
	for _, c in ipairs(cands) do
		if not wornIds[c.item.id] and not (exclude and exclude[c.item.id]) and not c.weak
			and c.value > owned.value * MIN_GAIN + 0.5 then
			table.insert(pool, c)
		end
	end

	local prev = owned.value

	-- What opens after that, soonest first: by progression stage, then level, then raid order.
	local locked = {}
	for _, c in ipairs(pool) do
		if not c.open and not c.skillLocked and not c.src.opens then table.insert(locked, c) end
	end
	table.sort(locked, function (a, b)
		if a.stage ~= b.stage then return a.stage < b.stage end
		if a.need ~= b.need then return a.need < b.need end
		if a.tier ~= b.tier then return a.tier < b.tier end
		if a.value ~= b.value then return a.value > b.value end
		return a.item.id < b.item.id
	end)
	-- (better than the best you can get now)
	local chain, prevL = {}, prev
	for _, c in ipairs(pool) do
		if (c.open or c.skillLocked) and c.value > prevL then prevL = c.value end
	end
	for _, c in ipairs(locked) do
		if c.value > prevL * STEP_GAIN + 0.5 then
			table.insert(chain, c)
			prevL = c.value
		end
	end

	-- The slot's best in slot: the best of everything, open or not.
	local final
	for _, c in ipairs(pool) do
		if not final or c.value > final.value then final = c end
	end

	-- Shown: what to get now (the easy way in and the best you can get), then what opens next (one: you
	-- can't get it yet anyway), then the best in slot; three at most.
	-- The second is the best you can get now, however little it beats the step before (the steps above only
	-- decide the easy way in).
	-- a legendary-class chain, a world boss or Hard PvP gear (a high rank, Revered): the best of the rest is
	-- shown as what to aim for, and the big ask after it as a row of its own
	-- (and a legendary item: always more effort than the rest, so the best of the rest shows beside it, the
	-- Warglaives of Azzinoth say)
	local second, extra
	for _, c in ipairs(pool) do
		if c.open or c.skillLocked then
			if bigAsk(c) then
				if not extra or c.value > extra.value then extra = c end
			elseif not second or c.value > second.value then
				second = c
			end
		end
	end
	if extra and second and extra.value <= second.value then extra = nil end
	if not second then second, extra = extra, nil end
	-- The first: the best of the easiest upgrades between what you wear and the best you can get now (Easy,
	-- else Medium, else Hard), when it's easier to get than that best (once you have it, the next takes its place).
	local first
	if second then
		local top = G.Difficulty(second.src)
		local band
		for _, c in ipairs(pool) do
			if (c.open or c.skillLocked) and c ~= second and c ~= extra and c.value < second.value then
				local d = G.Difficulty(c.src)
				if d < top and (not band or d < band or (d == band and c.value > first.value)) then
					first, band = c, d
				end
			end
		end
	end
	local easy = first or (second and G.Difficulty(second.src) == 1 and second) or nil
	local soon = soonItem(pool, easy and easy.value or owned.value, { [final or 0] = true })
	-- (a row of its own too, so it doesn't push out what opens next)
	local noRaid = second and withoutRaid(pool, { second }) or nil
	if noRaid == first or noRaid == extra then noRaid = nil end
	local most = SHOWN + (extra and 1 or 0) + (soon and 1 or 0) + (noRaid and 1 or 0)
	local shown = {}
	if first then table.insert(shown, first) end
	if noRaid then table.insert(shown, (first and noRaid.value < first.value) and 1 or #shown + 1, noRaid) end
	if second then table.insert(shown, second) end
	if extra then table.insert(shown, extra) end
	local best = shown[#shown]
	if soon then table.insert(shown, soon) end
	for _, c in ipairs(chain) do
		if #shown < most - 1 and c ~= final then table.insert(shown, c) end
		break
	end
	local last = shown[#shown]
	if last == soon then last = best end
	if final then
		local present = false
		for _, c in ipairs(shown) do if c == final then present = true end end
		if not present and (not last or final.value > last.value) then
			if #shown >= most then table.remove(shown, #shown) end
			table.insert(shown, final)
		end
	end
	local wearing = {}
	for _, o in ipairs(owned.all) do wearing[o.id] = true end
	for _, c in ipairs(shown) do
		c.role = (c == final) and "bis" or ((c.open or c.skillLocked) and "get" or "next")
		c.equipped = wearing[c.item.id] == true
		c.inBags = not c.equipped and P.bags[c.item.id] ~= nil
	end

	-- Every open candidate that beats what you have (for the dungeon advice).
	local upgrades = {}
	for _, c in ipairs(pool) do
		if c.open then table.insert(upgrades, c) end
	end

	return {
		row = row, owned = owned, steps = shown, upgrades = upgrades, final = final,
		best = final == nil, openSteps = (first and 1 or 0) + (second and 1 or 0) + (extra and 1 or 0) + (noRaid and 1 or 0), candidates = cands, ohRef = row.key == "MH" and ohRef or nil,
	}
end

-- Rings and trinkets: two of them, each unique. Up to two you can get now (better than the weaker one you
-- wear), the one that opens next, and the two best in slot.
function G.BuildPairRow(row, prof, profileKey)
	local curated = curatedFor(profileKey)
	local owned = ownedFor(row, prof, curated)
	local cands = candidates(row, prof, curated)
	local mine = {}
	if not P.preview then
		for _, o in ipairs(owned.all) do mine[o.id] = true end
	end
	local pool = {}
	for _, c in ipairs(cands) do
		if not mine[c.item.id] and c.value > owned.value * MIN_GAIN + 0.5 then table.insert(pool, c) end
	end
	table.sort(pool, byValue)

	-- the two best in slot; the two best you can get now (you wear two), and before them the best of the easiest
	-- ones (Easy, else Medium, else Hard) when it's easier to get than both
	-- (never two that share a limit category: a normal and a heroic Deathbringer's Will can't be worn together)
	local function clash(list, c)
		if not c.item.limit then return false end
		for _, o in ipairs(list) do
			if o.item.limit == c.item.limit then return true end
		end
		return false
	end
	local finals, now, top = {}, {}, {}
	for _, c in ipairs(pool) do
		if #finals < 2 and not clash(finals, c) then table.insert(finals, c) end
		if c.open and #top < 2 and not clash(top, c) then table.insert(top, c) end
	end
	local first, band
	if #top > 0 then
		local d0 = G.Difficulty(top[1].src)
		if top[2] then d0 = math.min(d0, G.Difficulty(top[2].src)) end
		for _, c in ipairs(pool) do
			if c.open and c ~= top[1] and c ~= top[2] then
				local d = G.Difficulty(c.src)
				if d < d0 and (not band or d < band) then first, band = c, d end
			end
		end
	end
	if first then table.insert(now, first) end
	local noRaid = withoutRaid(pool, top)
	if noRaid and noRaid ~= first then table.insert(now, (first and noRaid.value < first.value) and 1 or #now + 1, noRaid) end
	for _, c in ipairs(top) do table.insert(now, c) end
	local isFinal = {}
	for _, c in ipairs(finals) do isFinal[c] = true end

	-- what opens next: the soonest locked one better than the weaker of what you'd have then
	-- (the second best of what you'd wear: your better one and the ones you can get now)
	local values = {}
	if owned.strong and not P.preview then table.insert(values, owned.strong.value) end
	for _, c in ipairs(now) do table.insert(values, c.value) end
	table.sort(values, function (a, b) return a > b end)
	local floor = values[2] or owned.value
	local nextLocked
	local locked = {}
	for _, c in ipairs(pool) do
		if not c.open and not isFinal[c] and not c.src.opens and c.value > floor * STEP_GAIN + 0.5 then table.insert(locked, c) end
	end
	table.sort(locked, function (a, b)
		if a.stage ~= b.stage then return a.stage < b.stage end
		if a.need ~= b.need then return a.need < b.need end
		if a.value ~= b.value then return a.value > b.value end
		return a.item.id < b.item.id
	end)
	nextLocked = locked[1]
	-- No Next when one of the best in slot opens as soon: that one is what's next.
	for _, c in ipairs(finals) do
		if nextLocked and not c.open and c.stage <= nextLocked.stage then nextLocked = nil end
	end

	-- what you can get now first (a best in slot you can get among them, still as best in slot), then what
	-- opens next, then the best in slot still to open
	local shown, inShown = {}, {}
	for _, c in ipairs(now) do table.insert(shown, c); inShown[c] = true end
	-- (a yearly event's about to start: against the easy one, else an easy one among the two best)
	local easy = first
	for _, c in ipairs(top) do
		if not first and G.Difficulty(c.src) == 1 then easy = c end
	end
	local soon = soonItem(pool, easy and easy.value or owned.value, isFinal)
	if soon then table.insert(shown, soon) end
	if nextLocked then table.insert(shown, nextLocked) end
	for _, c in ipairs(finals) do
		if not inShown[c] then table.insert(shown, c) end
	end

	local wearing = {}
	for _, o in ipairs(owned.all) do wearing[o.id] = true end
	for _, c in ipairs(shown) do
		c.role = isFinal[c] and "bis" or (c.open and "get" or "next")
		c.equipped = wearing[c.item.id] == true
		c.inBags = not c.equipped and P.bags[c.item.id] ~= nil
	end
	local upgrades = {}
	for _, c in ipairs(pool) do
		if c.open then table.insert(upgrades, c) end
	end
	return {
		row = row, owned = owned, steps = shown, upgrades = upgrades, final = finals[1],
		best = #finals == 0, openSteps = #now, candidates = cands,
	}
end

-- Where to go next: the dungeons with the most for you, and the raids (Upper Blackrock Spire is a small one,
-- shown before the big ones while it has upgrades; the Journal has Lower Blackrock Spire as a dungeon, though
-- the two share a map). Each upgrade counts by how
-- likely it is to drop and how big it is, against what you wear (an empty slot against the best you can get
-- now, so a weak item isn't a full upgrade). Items your list shows count fully, hand-picked ones a bit
-- more, other upgrades a quarter; a place with lots of likely upgrades can still come first.
local OTHER_UPGRADE, CURATED_STEP = 0.25, 1.25
function G.Recommend(rows)
	local score, items, steps, stepItem = {}, {}, {}, {}
	for _, r in ipairs(rows) do
		if not r.hidden then
			local isStep = {}
			for _, c in ipairs(r.steps) do isStep[c] = true end
			local perInst = {}
			local base = r.owned.value
			if base <= 0 then
				for _, c in ipairs(r.upgrades) do base = math.max(base, c.value) end
			end
			base = math.max(base, 1)
			for _, c in ipairs(r.upgrades) do
				for _, src in ipairs(c.sources) do
					if src.open and (src.kind == "D" or src.kind == "C") then
						local gain = math.min(1, (c.value - r.owned.value) / base)
						local v = gain * (src.chance or 0) * (isStep[c] and (c.curated and CURATED_STEP or 1) or OTHER_UPGRADE)
						local cur = perInst[src.inst]
						if not cur or v > cur.v then perInst[src.inst] = { v = v, c = c, step = isStep[c] } end
					end
				end
			end
			for inst, e in pairs(perInst) do
				score[inst] = (score[inst] or 0) + e.v
				items[inst] = items[inst] or {}
				local seen = false
				for _, c in ipairs(items[inst]) do
					if c.item.id == e.c.item.id then seen = true end
				end
				if not seen then table.insert(items[inst], e.c) end
				if e.step then
					steps[inst] = (steps[inst] or 0) + 1
					stepItem[inst] = stepItem[inst] or {}
					stepItem[inst][e.c.item.id] = true
				end
			end
		end
	end
	local dungeons, raids = {}, {}
	for inst, s in pairs(score) do
		local g = G.instances[inst]
		if g and P.level + 3 >= g.level then
			local e = { inst = inst, score = s, count = #items[inst], steps = steps[inst] or 0, items = items[inst], g = g,
				players = G.Players(g), raid = G.IsRaid(g) }
			-- the ones your list shows first
			local mine = stepItem[inst] or {}
			table.sort(e.items, function (a, b)
				if (mine[a.item.id] or false) ~= (mine[b.item.id] or false) then return mine[a.item.id] == true end
				if a.value ~= b.value then return a.value > b.value end
				return a.item.id < b.item.id
			end)
			table.insert(e.raid and raids or dungeons, e)
		end
	end
	local function byScore(a, b) return a.score > b.score end
	table.sort(dungeons, byScore)
	table.sort(raids, byScore)
	return dungeons, raids
end

-- The yearly events on now with an upgrade for you: { { holiday, who, place, last, count, steps, items } }, the items
-- your list shows first (Where to go next's first line: they're gone in two weeks).
function G.HolidayAdvice(rows)
	local by, out = {}, {}
	for _, r in ipairs(rows) do
		if not r.hidden then
			local isStep = {}
			for _, c in ipairs(r.steps) do isStep[c] = true end
			for _, c in ipairs(r.upgrades) do
				for _, src in ipairs(c.sources) do
					if src.kind == "E" and src.dates and src.dates.on and not P.bags[c.item.id] then
						local e = by[src.holiday]
						if not e then
							e = { holiday = src.holiday, who = src.who, place = G.HOLIDAYS[src.holiday].place,
								last = src.dates.last, count = 0, steps = 0, items = {}, seen = {} }
							by[src.holiday] = e
							table.insert(out, e)
						end
						local was = e.seen[c.item.id]
						if not was then
							e.count = e.count + 1
							table.insert(e.items, c)
						end
						if isStep[c] and was ~= "step" then e.steps = e.steps + 1 end
						e.seen[c.item.id] = (isStep[c] or was == "step") and "step" or "other"
					end
				end
			end
		end
	end
	for _, e in ipairs(out) do
		table.sort(e.items, function (a, b)
			local x, y = e.seen[a.item.id] == "step", e.seen[b.item.id] == "step"
			if x ~= y then return x end
			if a.value ~= b.value then return a.value > b.value end
			return a.item.id < b.item.id
		end)
	end
	table.sort(out, function (a, b) return a.holiday < b.holiday end)
	return out
end

-- The raids in the order you'd do them: Upper Blackrock Spire, then Classic's, then The Burning Crusade's (where
-- Zul'Aman comes after Tempest Keep whatever stage the realm opens it at).
G.RAID_SEQUENCE = { [2291] = 0, [409] = 1, [249] = 2, [469] = 3, [309] = 4, [509] = 5, [531] = 6, [533] = 7,
	[532] = 11, [565] = 12, [544] = 13, [548] = 14, [550] = 15, [568] = 16, [534] = 17, [564] = 18, [580] = 19 }
-- then Wrath's (G.WOTLK_RAIDS' order), each raid's 10-player before its 25-player and the heroic modes after them
for r, map in ipairs(G.WOTLK_RAIDS) do
	for m, base in ipairs(G.WOTLK_MODES) do G.RAID_SEQUENCE[base + map] = 20 + r + (m - 1) / 10 end
end
-- a raid is worth going to with an item your list shows, or this many upgrades over what you wear (Karazhan for
-- a fresh 70 whose list has moved on to Serpentshrine Cavern)
local RAID_WORTH = 4

-- Where to go next, six places in three lines: "Best now" and "Also good" are the dungeons with items your list
-- shows, best first, then the raids worth going to in their order; the "Raid" line the next two raids in order.
-- Places left over fill with whatever else has an upgrade for you (dungeons, then raids, by how much).
function G.Advice(dungeons, raids)
	local top, raidLine, used = {}, {}, {}
	local function add(list, e, max)
		if #list < max and not used[e] then table.insert(list, e); used[e] = true end
	end
	local worth = {}
	for _, e in ipairs(raids) do
		if e.steps > 0 or e.count >= RAID_WORTH then table.insert(worth, e) end
	end
	table.sort(worth, function (a, b)
		local x, y = G.RAID_SEQUENCE[a.inst] or 99, G.RAID_SEQUENCE[b.inst] or 99
		if x ~= y then return x < y end
		return a.score > b.score
	end)
	for _, e in ipairs(dungeons) do
		if e.steps > 0 then add(top, e, 4) end
	end
	for _, e in ipairs(worth) do add(top, e, 4) end
	for _, e in ipairs(worth) do add(raidLine, e, 2) end
	for _, e in ipairs(dungeons) do add(top, e, 4) end
	for _, e in ipairs(raids) do add(top, e, 4) end
	for _, e in ipairs(raids) do add(raidLine, e, 2) end
	return { { top[1], top[2] }, { top[3], top[4] }, { raidLine[1], raidLine[2] } }
end

-----------------------------------------
-- everything for one render

-- choice: "active", "other" or a profile key. Returns a view, or nil and why not.
function G.Build(choice, stage)
	local _, class = UnitClass("player")
	local _, race = UnitRace("player")
	P.class, P.race, P.raceBit = class, race, G.RACE_BIT[race] or 0
	P.faction = UnitFactionGroup and UnitFactionGroup("player") or "Alliance"
	P.realLevel = UnitLevel("player")
	local phase = G.Phase(P.realLevel)
	P.phase = phase
	P.shattrath = phase == 1 and G.ShattrathSide() or nil
	P.metaOff, G.metaRetry = G.metaRetry or false, nil
	P.hitScale, G.hitRetry = G.hitRetry, nil
	P.preview = P.realLevel < G.READY[phase]
	-- A preview is the list as it will be at the level cap.
	P.level = P.preview and G.CAP[phase] or P.realLevel
	P.stage = stage or 18
	-- the yearly events on or near (level 80's gear and quests)
	P.holidays = P.realLevel >= 80 and G.Holidays and G.Holidays() or nil
	if not G.byTree[class] then return nil, "class" end
	scanOwned()

	local active = GetActiveTalentGroup and GetActiveTalentGroup() or 1
	local groups = GetNumTalentGroups and GetNumTalentGroups() or 1
	local profileKey, treeName, which, treeIndex
	if choice == "other" and groups > 1 then
		which = active == 1 and 2 or 1
		profileKey, treeName, treeIndex = G.TalentProfile(which)
	elseif type(choice) == "string" and choice:match("^tree:%d$") then
		-- a talent tree picked from the menu: its list, under its name
		treeIndex = tonumber(choice:sub(6))
		profileKey = G.Trees(class, phase)[treeIndex]
		treeName = GetTalentTabInfo(treeIndex)
		which = nil
	elseif choice and G.profiles[choice] and G.profiles[choice].class == class then
		profileKey, which = choice, nil
		-- the tree it's for: in this phase's trees, else another phase's (a list kept from another level)
		local function treeOf(key)
			for _, trees in ipairs({ G.Trees(class, phase), G.byTree[class] }) do
				for i, k in ipairs(trees) do
					if k == key then return i end
				end
			end
			for _, by in pairs(G.byTreePhase or {}) do
				for i, k in ipairs(by[class] or {}) do
					if k == key then return i end
				end
			end
		end
		treeIndex = treeOf(choice)
		-- a role that shares a tree (Feral bear): that tree's
		for from, swap in pairs(G.ROLE_TALENT) do
			if swap[2] == choice then treeIndex = treeOf(from) end
		end
	else
		which = active
		profileKey, treeName, treeIndex = G.TalentProfile(active)
	end
	-- a list of another phase's only (Wrath's Discipline below level 71): this phase's for that tree
	if G.profiles[profileKey] and G.profiles[profileKey].phase and G.profiles[profileKey].phase ~= phase and treeIndex then
		profileKey = G.Trees(class, phase)[treeIndex]
	end
	local prof = G.profiles[profileKey]
	if not prof then return nil, "class" end
	-- The Burning Crusade's list weighs stats at level 70's ratings, Wrath's at level 80's
	if phase == 1 and prof.weightsTBC then prof = setmetatable({ weights = prof.weightsTBC }, { __index = prof }) end
	if phase == 2 then
		-- Wrath's weights (else The Burning Crusade's), and its own name and weapon rules where it has them
		-- (Combat's axes)
		local over = { weights = prof.weightsWotLK or prof.weightsTBC or prof.weights }
		for k, v in pairs(prof.wotlk or {}) do over[k] = v end
		prof = setmetatable(over, { __index = prof })
	end
	P.profileKey, P.profile, P.treeIndex = profileKey, prof, treeIndex
	P.gems = phase >= 1 and pickGems(profileKey, prof.weights) or nil
	-- the second pass (P.hitScale): hit worth less, for the items picked by their stats
	P.scaledWeights = nil
	if P.hitScale then
		P.scaledWeights = {}
		for k, x in pairs(prof.weights) do P.scaledWeights[k] = x end
		for _, k in ipairs(P.hitScale.keys) do
			if P.scaledWeights[k] then P.scaledWeights[k] = P.scaledWeights[k] * P.hitScale.scale end
		end
	end

	-- The off-hand you'd pair with a one-hander: yours, or the best you can get.
	local ohRef = 0
	local rows = {}
	local ohRow
	for _, row in ipairs(G.ROWS) do
		if row.key == "OH" then ohRow = row end
	end
	if ohRow and (prof.weapons == "caster" or prof.weapons == "hunter") then
		local oh = G.BuildRow(ohRow, prof, profileKey, 0)
		ohRef = oh.owned.value
		if ohRef == 0 then
			for _, c in ipairs(oh.candidates) do
				if c.open and c.value > ohRef then ohRef = c.value end
			end
		end
	end

	local showOH = prof.weapons ~= "2h"
	local mhShown = {}
	for _, row in ipairs(G.ROWS) do
		local r
		if row.key == "OH" and not showOH then
			r = nil
		elseif row.pair then
			r = G.BuildPairRow(row, prof, profileKey)
		else
			r = G.BuildRow(row, prof, profileKey, ohRef, row.key == "OH" and mhShown or nil)
		end
		if r and row.key == "MH" then
			for _, c in ipairs(r.steps) do mhShown[c.item.id] = true end
		end
		if r then table.insert(rows, r) end
	end
	-- Titan's Grip: either hand takes either kind, so a hand whose steps mix them says which each is.
	if prof.weapons == "tg" then
		for _, r in ipairs(rows) do
			if r.row.key == "MH" or r.row.key == "OH" then
				local one, two = false, false
				for _, c in ipairs(r.steps) do
					if c.item.inv == 17 then two = true else one = true end
				end
				if one and two then r.mixedHands, r.eitherHand = true, true end
			end
		end
	end
	-- A caster or hunter with a two-hander as the main hand's goal has no use for the off-hand row.
	if prof.weapons == "caster" or prof.weapons == "hunter" then
		local mh, ohRow
		for _, r in ipairs(rows) do
			if r.row.key == "MH" then mh = r end
			if r.row.key == "OH" then ohRow = r end
		end
		-- With a two-hander as the goal, the best one-hander is a goal too (the two-hander may be a long way
		-- off: Atiesh), so the off-hand row stays for it.
		if mh and mh.final and mh.final.item.inv == 17 then
			local alt
			local shown = {}
			for _, c in ipairs(mh.steps) do shown[c] = true end
			-- (one the row already shows counts too: beside a legendary, the best of the rest is often it)
			for _, c in ipairs(mh.candidates) do
				if c.item.inv ~= 17 and c.value > mh.owned.value * MIN_GAIN + 0.5
					and (not alt or c.value > alt.value) then
					alt = c
				end
			end
			-- the one-hander to compare with: the best one still to get, or the one you wear
			local wornOne
			if not alt and not P.preview and P.worn[16] and not P.worn[16].twoHand then
				wornOne = { item = { name = (GetItemInfo(P.worn[16].link)) or "your one-hander" }, value = mh.owned.value }
			end
			if alt and not shown[alt] then
				table.insert(mh.steps, #mh.steps, alt)
			end
			local one = alt or wornOne
			if one then
				if alt then
					alt.role, alt.oneHandGoal = "bis", true
					alt.equipped = false
					alt.inBags = P.bags[alt.item.id] ~= nil
				end
				-- which wins in the end: the two-hander, or the one-hander with the best off-hand
				-- the best off-hand: the row's best in slot, or what you wear when nothing beats it
				local ohName, ohValue = nil, 0
				if ohRow and ohRow.final then
					ohName, ohValue = ohRow.final.item.name, ohRow.final.value
				elseif ohRow and ohRow.owned.strong then
					local w = ohRow.owned.strong.worn
					ohName, ohValue = w and w.link and GetItemInfo(w.link) or nil, ohRow.owned.value
				end
				local pairValue = one.value - (ohRef or 0) + ohValue
				local cmp = { one = one.item.name, off = ohName,
					twoWins = mh.final.value >= pairValue }
				mh.final.handsCompare = cmp
				if alt then
					alt.handsCompare = cmp
					-- the better of the two goes last, as the row's best in slot; the other stays just above it as
					-- the alternative when it's close (within ALT_CLOSE), and goes when it isn't
					local two = mh.final
					local winner, loser = alt, two
					if cmp.twoWins then winner, loser = two, alt end
					local high = math.max(two.value, pairValue)
					local low = math.min(two.value, pairValue)
					for k = #mh.steps, 1, -1 do
						if mh.steps[k] == winner or mh.steps[k] == loser then table.remove(mh.steps, k) end
					end
					if low >= high * ALT_CLOSE then
						loser.role = "alt"
						table.insert(mh.steps, loser)
					end
					winner.role = "bis"
					table.insert(mh.steps, winner)
				end
				-- the off-hand row is for the one-hander (yours, or the one to get), not the two-hander
				if ohRow then ohRow.withOneHander = true end
			end
		end
		-- Mixed: each step says which it is, and the off-hand row says it's only for the one-handers.
		local one, two = false, false
		for _, c in ipairs(mh and mh.steps or {}) do
			if c.item.inv == 17 then two = true else one = true end
		end
		if one and two then
			mh.mixedHands = true
			if ohRow then ohRow.withOneHander = true end
		end
		local twoHand = mh and #mh.steps > 0
		for _, c in ipairs(mh and mh.steps or {}) do
			if c.item.inv ~= 17 then twoHand = false end
		end
		if mh and #mh.steps == 0 then twoHand = not P.preview and P.worn[16] and P.worn[16].twoHand end
		-- you wear a one-hander now: its off-hand still counts until you have the two-hander
		if twoHand and not P.preview and P.worn[16] and not P.worn[16].twoHand then twoHand = false end
		-- the row's name follows: Two-hand only when there's no off-hand row
		if mh then mh.twoHandOnly = twoHand end
		if twoHand then
			for i, r in ipairs(rows) do
				if r.row.key == "OH" then
					r.hidden = true
					r.why = "Your main-hand goal is a two-hander."
				end
			end
		end
	end

	-- Where to go next, or why there's nowhere: a preview has no advice; otherwise, all done or out of range.
	local dungeons, raids, adviceNote = {}, {}, nil
	if P.preview then
		adviceNote = "Dungeon advice starts at level " .. G.READY[phase] .. "."
	else
		dungeons, raids = G.Recommend(rows)
		if #dungeons == 0 and #raids == 0 then
			local done = true
			for _, r in ipairs(rows) do
				if not r.best and not r.hidden then done = false end
			end
			adviceNote = done and "You have the best in slot everywhere. Well done!"
				or "No dungeon or raid open to you, near your level, has an upgrade for you right now."
		end
	end
	-- a meta gem whose requirement the list's gems don't meet is worth nothing: the list again without it
	-- more hit than the cap: the list again, with hit worth what it adds on average (once)
	if phase >= 1 and not P.hitScale and G.HitScale then
		local scale, keys = G.HitScale({ rows = rows })
		if scale then
			G.hitRetry = { scale = scale, keys = keys }
			return G.Build(choice, stage)
		end
	end
	if P.gems and not P.metaOff and not metaMet(rows) then
		G.metaRetry, G.hitRetry = true, P.hitScale
		return G.Build(choice, stage)
	end
	-- the gems to put in: for the best in slot (its tooltips), and for what you wear (the slots' socket icons),
	-- each by item; best gems in a best-in-slot item, the cheaper ones in what you'll replace
	local bisGems, bisMet, wornGems, wornMet = {}, nil, {}, nil
	if P.gems then
		local list = bisItems(rows)
		local plan
		plan, bisMet = G.GemPlan(list)
		for i, it in ipairs(list) do bisGems[it.id] = plan[i] end
		local worn = {}
		for _, r in ipairs(rows) do
			local last = r.steps and r.steps[#r.steps]
			for _, o in ipairs(r.owned and r.owned.all or {}) do
				if o.id and G.sockets and G.sockets[o.id] then
					table.insert(worn, { id = o.id, best = (r.best or (last and last.item.id == o.id)) and true or false })
				end
			end
		end
		plan, wornMet = G.GemPlan(worn)
		for i, it in ipairs(worn) do wornGems[it.id] = plan[i] end
	end
	return {
		profileKey = profileKey, profile = prof, treeName = treeName, treeIndex = treeIndex, group = which, active = active, groups = groups,
		gems = P.gems, metaOff = P.metaOff, shattrath = P.shattrath,
		bisGems = bisGems, bisMet = bisMet, wornGems = wornGems, wornMet = wornMet, hitScale = P.hitScale,
		rows = rows, dungeons = dungeons, raids = raids, holidays = P.holidays and G.HolidayAdvice(rows) or {}, class = class, adviceNote = adviceNote,
		preview = P.preview, readyLevel = G.READY[phase], cap = G.CAP[phase], phase = phase,
		worn = P.worn, bags = P.bags, skills = P.skills, level = P.realLevel,
	}
end

-----------------------------------------
-- item tooltips: is this on your gear list?

-- The rows an item is an upgrade for, in a view: you don't own it (worn or in your bags), you can wear it
-- within a couple of levels, and it's clearly better than what you have there. Tokens go by what they become.
local function owns(view, id)
	if view.bags[id] then return true end
	for _, w in pairs(view.worn) do
		if w.id == id then return true end
	end
	return false
end

-- carried: the item is in your bags, so only wearing it already counts as having it
local function upgradeRow(view, id, carried)
	if carried then
		for _, w in pairs(view.worn) do
			if w.id == id then return nil end
		end
	elseif owns(view, id) then
		return nil
	end
	-- Weapons for a caster or hunter go as a pair, against the pair you wear (not the off-hand the list plans
	-- with): a two-hander against your main hand and off-hand together; a one-hander or off-hand while you wear a
	-- two-hander together with the best item for the other hand in your bags (or else the best you can get now).
	local mhRow, ohRow
	if view.profile.weapons == "caster" or view.profile.weapons == "hunter" then
		for _, r in ipairs(view.rows) do
			if r.row.key == "MH" then mhRow = r elseif r.row.key == "OH" then ohRow = r end
		end
	end
	local pairOf
	if mhRow then
		local ohRef = mhRow.ohRef or 0
		local main = view.worn[16]
		local twoOn = main and main.twoHand
		local ohWorn = ohRow and ohRow.owned.value or 0
		local mhOwn = main and (twoOn and mhRow.owned.value or (mhRow.owned.value - ohRef)) or 0
		local current = twoOn and mhOwn or (mhOwn + ohWorn)
		local function bestCarried(row, own)
			local best
			for _, c in ipairs(row and row.candidates or {}) do
				if view.bags[c.item.id] and (row ~= mhRow or c.item.inv ~= 17) then best = math.max(best or 0, own(c)) end
			end
			return best
		end
		local mhOnly = function (c) return c.value - ohRef end
		local mhOpen
		for _, c in ipairs(mhRow.candidates) do
			if c.open and c.item.inv ~= 17 and not c.weak then mhOpen = math.max(mhOpen or 0, mhOnly(c)) end
		end
		pairOf = function (r, c)
			if r == mhRow and c.item.inv == 17 then return c.value, current end
			if r == mhRow then
				local partner = twoOn and (bestCarried(ohRow, function (o) return o.value end) or ohRef) or ohWorn
				return mhOnly(c) + partner, current
			end
			if r == ohRow and twoOn then
				return c.value + (bestCarried(mhRow, mhOnly) or mhOpen or 0), current
			end
		end
	end
	for _, r in ipairs(view.rows) do
		if not r.hidden or (pairOf and r == ohRow) then
			for _, c in ipairs(r.candidates) do
				if c.item.id == id and c.item.req <= view.level + 2 then
					local value, base = c.value, r.owned.value
					if pairOf then
						local v, b = pairOf(r, c)
						if v then value, base = v, b end
					end
					if value >= base * G.TOOLTIP_GAIN + 0.5 then return r end
				end
			end
		end
	end
	return nil
end

-- A dungeon set's blue piece your class can trade for a better one: { up, name (the upgrade), title (the quest),
-- with (the names of what's handed in with it), stage (when the chain opens, if it hasn't), needed (the upgrade it's
-- on the way to, when its own is no better than what you wear) }; nil when it's no use to you: its trade-in's done,
-- or neither it nor a later one of the chain (which needs this one done first) has an upgrade for you.
-- done: the quests you've completed, when known.
function G.Keep(view, id, done)
	local p = G.set2[id]
	if not p or not view or view.preview or view.phase ~= 0 then return nil end
	if band(p[4], G.CLASS_BIT[P.class] or 0) == 0 or owns(view, p[2]) then return nil end
	local function quest(e) return P.faction == "Horde" and e[7] or e[6] end
	if done and done[quest(p)] then return nil end
	local needed
	if not upgradeRow(view, p[2]) then
		local step
		for other, e in pairs(G.set2) do
			if e[4] == p[4] and e[5] >= p[5] and not (done and done[quest(e)]) and upgradeRow(view, e[2]) then
				-- the soonest one, and of those the same one each time
				if not step or e[5] < step or (e[5] == step and e[2] < needed) then step, needed = e[5], e[2] end
			end
		end
		if not needed then return nil end
		for _, e in pairs(G.set2) do
			if e[2] == needed then needed = e[3]; break end
		end
	end
	local with = {}
	for _, other in ipairs(p[8]) do table.insert(with, G.set2[other][1]) end
	local opens = G.Set2Stage()
	return { up = p[2], name = p[3], title = G.set2Titles[p[5]], with = with, needed = needed,
		stage = opens > P.stage and opens or nil }
end

-- What a dungeon set's better piece is traded for: the names of the blue pieces its quest takes, its own first.
function G.TradedFor(id)
	for _, e in pairs(G.set2) do
		if e[2] == id then
			local names = { e[1] }
			for _, other in ipairs(e[8]) do table.insert(names, G.set2[other][1]) end
			return names
		end
	end
	return nil
end

-- For an item: the row it's an upgrade for, or nil. For a token: the items it becomes that are, or nil.
-- carried: asked for an item in your bags (better than what you wear?).
function G.Verdict(view, id, carried)
	if not view or view.preview then return nil end
	local r = upgradeRow(view, id, carried)
	if r then return r, nil end
	local becomes = G.tokens and G.tokens[id]
	if not becomes then return nil end
	local list = {}
	for _, other in ipairs(becomes) do
		if upgradeRow(view, other, carried) then table.insert(list, other) end
	end
	if #list == 0 then return nil end
	return nil, list
end
