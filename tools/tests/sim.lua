-- Regression harness for JournalGearGuide: loads the addon's non-UI files with the WoW API stubbed, builds the
-- list for every class, faction, spec profile, level and stage, and prints it as plain text, one line per
-- slot step, so two versions can be compared with rdiff.py.
--
-- usage: texlua sim.lua <addon folder> [options] > out.txt     (any Lua 5.1+ works: lua sim.lua ...)
--   options: za12   the Journal says Zul'Aman opens at stage 12 (a realm's RequiredZulAmanProgression)
--            set2late  the dungeon set upgrades open at stage 3 (/gear set2 late), not from the start
--            aldor  the player has chosen the Aldor (the Scryers' gear isn't theirs)
--
-- Runs: every spec profile of every class (role variants such as Feral bear included), both factions, levels
-- 30/58/60, stages 0/2/3/6, no gear worn; plus every profile at level 60, stage 6 with PvP rank 18. With
-- DataTBC.lua: every profile at level 64 (a preview) stage 8, and level 70 stages 8/9/10/12. With DataWotLK.lua,
-- for the classes with a Wrath list: level 74 (a preview) stage 13, and level 80 stages 13 to 17.

local DIR = arg[1] or "JournalGearGuide"
local OPT = {}
for i = 2, #arg do OPT[arg[i]] = true end
if OPT.set2late then JournalGearGuideDB = { set2Late = true } end
unpack = unpack or table.unpack

-- the player the stubs describe
local ME = { class = "WARRIOR", race = "Human", faction = "Alliance", level = 60, prank = 0 }

local CLASS_NAME = { WARRIOR = "Warrior", PALADIN = "Paladin", HUNTER = "Hunter", ROGUE = "Rogue", PRIEST = "Priest",
	SHAMAN = "Shaman", MAGE = "Mage", WARLOCK = "Warlock", DRUID = "Druid", DEATHKNIGHT = "Death Knight" }
local RACES = {
	WARRIOR = { Alliance = "Human", Horde = "Orc" }, PALADIN = { Alliance = "Human", Horde = "BloodElf" },
	HUNTER = { Alliance = "Dwarf", Horde = "Orc" }, ROGUE = { Alliance = "Human", Horde = "Orc" },
	PRIEST = { Alliance = "Human", Horde = "Troll" }, SHAMAN = { Alliance = "Draenei", Horde = "Orc" },
	MAGE = { Alliance = "Human", Horde = "Troll" }, WARLOCK = { Alliance = "Human", Horde = "Orc" },
	DRUID = { Alliance = "NightElf", Horde = "Tauren" }, DEATHKNIGHT = { Alliance = "Human", Horde = "Orc" },
}

-- WoW API stubs: a fresh character with nothing worn, no talents, no professions, no glyphs
local frame = setmetatable({}, { __index = function () return function () end end })
function CreateFrame() return frame end
function UnitClass() return CLASS_NAME[ME.class], ME.class end
function UnitRace() return ME.race, ME.race end
function UnitFactionGroup() return ME.faction end
function UnitLevel() return ME.level end
function GetPVPLifetimeStats() return 0, 0, ME.prank end
function GetInventoryItemLink() return nil end
function GetContainerNumSlots() return 0 end
function GetContainerItemLink() return nil end
function GetItemInfo() return nil end
function GetItemIcon() return nil end
function GetSpellInfo() return nil end
function GetItemCount() return 0 end
function GetNumSkillLines() return 0 end
function GetSkillLineInfo() return nil end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, 0 end
function GetNumTalents() return 0 end
function GetTalentInfo() return nil end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
function GetGlyphSocketInfo() return false end
function GetHitModifier() return 0 end
function GetSpellHitModifier() return 0 end
function GetExpertise() return 0 end
function GetArmorPenetration() return 0 end
function GetCombatRating() return 0 end
function GetCombatRatingBonus() return 0 end
if OPT.aldor then
	function GetNumFactions() return 2 end
	function GetFactionInfo(i) return (i == 1 and "The Aldor" or "The Scryers"), nil, (i == 1 and 5 or 2) end
end
-- the Journal's instance list (the realm's stages), as its server data would say
if OPT.za12 then
	Journal = { LoadInstances = function (cb)
		cb(nil, { { id = 1, map = 568, name = "Zul'Aman", raid = true, variants = { { expansion = 1, players = 10, reqState = 12 } } } })
	end }
end

-- the addon's files, in the toc's order, without the tab (Gear.lua) and the arrows (Arrows.lua)
local FILES = { "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua", "Enhance.lua" }
local ADDON = "JournalGearGuide"
local ns = {}
for _, f in ipairs(FILES) do
	local chunk = loadfile(DIR .. "/" .. f)
	-- (DataTBC.lua: only from 1.1.0 on; DataWotLK.lua from 2.1.0)
	if chunk then chunk(ADDON, ns) else assert(f == "DataTBC.lua" or f == "DataWotLK.lua", "can't load " .. f) end
end
local G = JournalGearGuide
if G.LearnInstances then G.LearnInstances() end

-----------------------------------------
-- printing

local out = {}
local function emit(s) out[#out + 1] = s end
local function num(v)
	if type(v) ~= "number" then return tostring(v) end
	-- sums of stats come out in a different order each run (Lua's table order): 23 or 22.9999999
	local r = math.floor(v + 0.5)
	if math.abs(v - r) < 1e-6 and math.abs(v) < 1e15 then return string.format("%d", r) end
	local s = string.format("%.3f", math.floor(v * 1e6 + 0.5) / 1e6)
	return s == "-0.000" and "0.000" or s
end
local function keys(t)
	local k = {}
	for key in pairs(t) do k[#k + 1] = key end
	table.sort(k, function (a, b)
		if type(a) == type(b) and (type(a) == "number" or type(a) == "string") then return a < b end
		return type(a) < type(b)
	end)
	return k
end
-- A small table as text: items as their id, instances by name, nested tables to a few levels.
local function show(v, depth)
	depth = depth or 0
	if type(v) ~= "table" then
		if type(v) == "string" then return string.format("%q", v):gsub("\\\n", "\\n") end
		return num(v)
	end
	if v.id and v.inv and v.stats then return "item#" .. v.id end
	if v.map and v.level and v.name then return "inst#" .. v.name end
	if depth >= 3 then return "{...}" end
	local parts = {}
	for _, k in ipairs(keys(v)) do
		local x = v[k]
		if type(x) ~= "function" then
			parts[#parts + 1] = tostring(k) .. "=" .. show(x, depth + 1)
		end
	end
	return "{" .. table.concat(parts, ",") .. "}"
end
-- one way to get an item, briefly
local function src(s)
	local p = { s.kind or "?" }
	if s.inst then p[#p + 1] = (G.instances[s.inst] and G.instances[s.inst].name or tostring(s.inst)) end
	if s.who then p[#p + 1] = tostring(s.who) end
	if s.chance then p[#p + 1] = num(s.chance) end
	if s.stage then p[#p + 1] = "st" .. num(s.stage) end
	if s.prank and s.prank > 0 then p[#p + 1] = "rank" .. s.prank end
	if s.tier then p[#p + 1] = "tier" .. num(s.tier) end
	if s.open ~= nil then p[#p + 1] = s.open and "open" or "shut" end
	local ok, d = pcall(G.Difficulty, s)
	if ok and d then p[#p + 1] = tostring(d) end
	return table.concat(p, "/")
end
-- a row's flags worth comparing
local ROW_FLAGS = { "hidden", "why", "best", "mixedHands", "eitherHand", "twoHandOnly", "withOneHander", "ohRef" }
local STEP_FLAGS = { "role", "open", "curated", "oneHandGoal", "equipped", "inBags", "big" }

local function dumpView(v, tag)
	emit(tag .. " profile=" .. tostring(v.profileKey) .. " preview=" .. tostring(v.preview) .. " phase=" .. tostring(v.phase)
		.. " advice=" .. tostring(v.adviceNote))
	for _, r in ipairs(v.rows) do
		local f = {}
		for _, k in ipairs(ROW_FLAGS) do
			if r[k] ~= nil and r[k] ~= false then f[#f + 1] = k .. "=" .. show(r[k]) end
		end
		local key = r.row.key
		emit(tag .. " " .. key .. " owned=" .. num(r.owned and r.owned.value or 0) .. " " .. table.concat(f, " "))
		for i, c in ipairs(r.steps or {}) do
			local sf = {}
			for _, k in ipairs(STEP_FLAGS) do
				if c[k] ~= nil and c[k] ~= false then sf[#sf + 1] = k .. "=" .. show(c[k]) end
			end
			local ss = {}
			for _, s in ipairs(c.sources or {}) do ss[#ss + 1] = src(s) end
			-- the arrow: is this step an upgrade on the list, and for which row
			local vr = G.Verdict(v, c.item.id)
			emit(string.format("%s %s step%d %d %q value=%s %s arrow=%s src=[%s]", tag, key, i, c.item.id, c.item.name,
				num(c.value), table.concat(sf, " "), vr and vr.row.key or "-", table.concat(ss, "; ")))
		end
		if r.enchant then emit(tag .. " " .. key .. " enchant=" .. show(r.enchant)) end
		-- the gems for its best in slot (The Burning Crusade)
		local last = r.steps and r.steps[#r.steps]
		if v.gems and last and G.sockets and G.sockets[last.item.id] then
			local val, matched = G.GemFill(last.item, v.profile.weights)
			emit(tag .. " " .. key .. " gems=" .. show(G.sockets[last.item.id]) .. " fill=" .. num(val) .. (matched and " matched" or " any")
				.. " plan=" .. show(v.bisGems and v.bisGems[last.item.id]))
		end
	end
	for _, which in ipairs({ "dungeons", "raids" }) do
		local names = {}
		for _, e in ipairs(v[which] or {}) do
			names[#names + 1] = e.g.name .. ":" .. num(e.score) .. ":" .. e.count .. "/" .. e.steps
		end
		emit(tag .. " " .. which .. "=" .. table.concat(names, ", "))
	end
	-- Where to go next's three lines (an older version's: the four best dungeons, a small raid and a big one)
	local advice = G.Advice and G.Advice(v.dungeons or {}, v.raids or {})
	if not advice then
		local d, small, big = v.dungeons or {}, nil, nil
		for _, e in ipairs(v.raids or {}) do
			local kind = G.SMALL_RAIDS and G.SMALL_RAIDS[e.inst]
			if not kind then big = big or e elseif kind ~= "list" or e.steps > 0 then small = small or e end
		end
		advice = { { d[1], d[2] }, { d[3], d[4] }, { small or big, small and big } }
	end
	local lines = {}
	for i, g in ipairs(advice) do
		lines[i] = (g[1] and g[1].g.name or "-") .. " + " .. (g[2] and g[2].g.name or "-")
	end
	emit(tag .. " advice=" .. table.concat(lines, " | "))
	for _, cl in ipairs(v.capLines or {}) do emit(tag .. " cap=" .. cl.text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "") .. " tip=" .. table.concat(cl.tip, "; ")) end
	if v.gems then emit(tag .. " gempick=" .. show(v.gems.id) .. " cheap=" .. show(v.gems.cheap) .. " metaOff=" .. tostring(v.metaOff)
		.. " bisMet=" .. tostring(v.bisMet) .. " hitScale=" .. (v.hitScale and num(v.hitScale.scale) or "-")) end
	emit(tag .. " glyphs=" .. show(v.glyphs))
	emit(tag .. " consumables=" .. show(v.consumables))
	emit(tag .. " professionConsumables=" .. show(v.professionConsumables))
end

-----------------------------------------
-- the runs

local classes = {}
for c in pairs(G.byTree) do classes[#classes + 1] = c end
table.sort(classes)
local runs, errors = 0, 0
local function run(class, faction, profileKey, level, stage, prank)
	-- a list of one phase's only (Wrath's Discipline): at its levels only
	local ph = G.profiles[profileKey].phase
	if ph and ph ~= G.Phase(level) then return end
	ME.class, ME.faction, ME.race, ME.level, ME.prank = class, faction, RACES[class][faction], level, prank
	local tag = table.concat({ class, faction, profileKey, "L" .. level, "S" .. stage, "R" .. prank }, ":")
	local ok, v, why = pcall(G.Build, profileKey, stage)
	runs = runs + 1
	if not ok then
		errors = errors + 1
		emit(tag .. " ERROR " .. tostring(v))
	elseif not v then
		emit(tag .. " NOVIEW " .. tostring(why))
	else
		dumpView(v, tag)
	end
end
for _, class in ipairs(classes) do
	local profs = {}
	for k, p in pairs(G.profiles) do
		if p.class == class then profs[#profs + 1] = k end
	end
	table.sort(profs)
	for _, faction in ipairs({ "Alliance", "Horde" }) do
		for _, pk in ipairs(profs) do
			-- (a death knight starts at 55)
			for _, level in ipairs({ class == "DEATHKNIGHT" and 55 or 30, 58, 60 }) do
				for _, stage in ipairs({ 0, 2, 3, 6 }) do
					run(class, faction, pk, level, stage, 0)
				end
			end
			run(class, faction, pk, 60, 6, 18)
			if G.itemsTBC then
				run(class, faction, pk, 64, 8, 0)
				for _, stage in ipairs({ 8, 9, 10, 12 }) do run(class, faction, pk, 70, stage, 0) end
			end
			-- Wrath's, for the classes with a list: a preview at 74, then level 80 at each of its stages
			if G.itemsWotLK and G.wotlkReady and G.wotlkReady[class] then
				run(class, faction, pk, 74, 13, 0)
				for _, stage in ipairs({ 13, 14, 15, 16, 17 }) do run(class, faction, pk, 80, stage, 0) end
			end
		end
	end
end
io.write(table.concat(out, "\n"), "\n")
io.stderr:write(string.format("runs: %d, errors: %d, lines: %d\n", runs, errors, #out))
