-- Checks the list item tooltips and upgrade arrows use (Gear.lua's viewForTips): it's built only when something it
-- was built from changed, and its answers always match a list built afresh.
--
-- usage: lua5.1 tools/tests/tips.lua <addon folder>     (from anywhere; exits 1 when something is wrong)

local DIR = arg[1] or "JournalGearGuide"
local ME = { level = 80, talents = 1, links = {}, bags = {}, skills = {}, closed = false, cached = true, aldor = 4, scryers = 4 }

-- frames that keep their events and scripts; everything else on them does nothing
local frames = {}
local none = setmetatable({}, { __index = function () return function () end end })
function CreateFrame()
	local f = { events = {}, scripts = {} }
	function f:RegisterEvent(e) self.events[e] = true end
	function f:SetScript(n, fn) self.scripts[n] = fn end
	setmetatable(f, { __index = function () return function () end end })
	frames[#frames + 1] = f
	return f
end
local function fire(event, ...)
	for _, f in ipairs(frames) do
		if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end
	end
end
GameTooltip, ItemRefTooltip, WorldFrame, UIParent = none, none, none, none
hooksecurefunc = function () end
SlashCmdList = {}
function GetTime() return 0 end
function UnitClass() return "Druid", "DRUID" end
function UnitRace() return "Night Elf", "NightElf" end
function UnitFactionGroup() return "Alliance" end
function UnitLevel() return ME.level end
function GetInventoryItemLink(_, slot) return ME.links[slot] end
function GetContainerNumSlots(bag) return 20 end
function GetContainerItemLink(bag, i) return ME.bags[bag * 20 + i] end
function GetItemInfo(link)
	if not ME.cached then return nil end
	return "x", link, 4, 200, 80, "Armor", "Leather", 1, "INVTYPE_HEAD"
end
function GetNumSkillLines() return ME.closed and 1 or #ME.skills + 1 end
function GetSkillLineInfo(i)
	if i == 1 then return "Professions", true, not ME.closed end
	local s = ME.skills[i - 1]
	return s[1], nil, nil, s[2], 0, 0
end
function ExpandSkillHeader() ME.closed = false; fire("SKILL_LINES_CHANGED") end
function CollapseSkillHeader() ME.closed = true; fire("SKILL_LINES_CHANGED") end
function GetNumFactions() return 2 end
function GetFactionInfo(i) return (i == 1 and "The Aldor" or "The Scryers"), nil, (i == 1 and ME.aldor or ME.scryers) end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, tab == ME.talents and 51 or 0 end
function GetNumTalents() return 0 end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
for _, n in ipairs({ "GetItemIcon", "GetSpellInfo", "GetTalentInfo", "GetGlyphSocketInfo" }) do _G[n] = function () return nil end end
for _, n in ipairs({ "GetItemCount", "GetHitModifier", "GetSpellHitModifier", "GetExpertise", "GetArmorPenetration", "GetCombatRating",
	"GetCombatRatingBonus", "GetPVPLifetimeStats" }) do _G[n] = function () return 0 end end
local on = {}
local nothing = function () end
Journal = setmetatable({ state = 16, HELLO_PROGRESSION = 1, API = 99, VERSION = 99, Has = function () return true end,
	On = function (e, fn) on[e] = on[e] or {}; table.insert(on[e], fn) end,
	RegisterTab = nothing }, { __index = function () return nothing end })

local ns = {}
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua",
		"Enhance.lua", "Gear.lua" }) do
	assert(loadfile(DIR .. "/" .. f))("JournalGearGuide", ns)
end
local G = JournalGearGuide

local builds, build = 0, G.Build
local depth = 0
function G.Build(...)
	-- (a build may build again, for hit past the cap: one)
	if depth == 0 then builds = builds + 1 end
	depth = depth + 1
	local v, why = build(...)
	depth = depth - 1
	return v, why
end

-- a spread of druid gear of each expansion, and things that aren't gear
local ids = {}
for _, t in ipairs({ G.items, G.itemsTBC, G.itemsWotLK }) do
	local l = {}
	for id in pairs(t) do l[#l + 1] = id end
	table.sort(l)
	for i = 1, #l, 23 do ids[#ids + 1] = l[i] end
end
local gear = {}
for _, id in ipairs(ids) do
	local t = G.Item(id)
	if math.floor(t.classes / 1024) % 2 == 1 and t.races == 0 then gear[#gear + 1] = id end
end
local function link(id, enchant) return "|cffffffff|Hitem:" .. id .. ":" .. (enchant or 0) .. ":0:0:0:0:0:0:80|h[x]|h|r" end

local bad, checks = 0, 0
local function ask() for _, id in ipairs({ gear[1], gear[2], gear[3] }) do G.IsUpgrade(link(id)); G.Knows(id) end end
local function check(what)
	local got = {}
	for _, id in ipairs(ids) do
		local r = G.IsUpgrade(link(id)); local c = G.IsUpgrade(link(id), true)
		got[id] = tostring(r and r.row.key) .. tostring(c and c.row.key) .. tostring(G.Knows(id))
	end
	local v = build("active", G.Stage())
	for _, id in ipairs(ids) do
		local r, c = G.Verdict(v, id), G.Verdict(v, id, true)
		local want = tostring(r and r.row.key) .. tostring(c and c.row.key) .. tostring(not v.preview)
		checks = checks + 1
		if got[id] ~= want then
			bad = bad + 1
			if bad < 10 then print("WRONG", what, id, got[id], want) end
		end
	end
end
-- what: how many builds it should take (nil: not checked), and the answers right after
local function step(what, want, ...)
	local n = builds
	ask()
	for i = 1, select("#", ...) do
		local e = select(i, ...)
		if type(e) == "table" then fire(unpack(e)) else fire(e) end
		ask()
	end
	n = builds - n
	if want and n ~= want then bad = bad + 1; print("BUILDS", what, n, "expected", want) else print("ok", what, n .. " build(s)") end
	check(what)
end

ask()
ME.bags[1] = link(6948); step("loot that isn't gear, four events", 0, "BAG_UPDATE", "BAG_UPDATE", "BAG_UPDATE", "BAG_UPDATE")
local loot = gear[#gear]
ME.bags[2] = link(loot); step("loot gear the list knows", 1, "BAG_UPDATE", "BAG_UPDATE")
ME.bags[2], ME.bags[45] = nil, link(loot); step("move it to another bag", 0, "BAG_UPDATE", "BAG_UPDATE")
ME.bags[45] = nil
local slot = ({ [1] = 1, [2] = 2, [3] = 3, [5] = 5, [20] = 5, [6] = 6, [7] = 7, [8] = 8, [9] = 9, [10] = 10, [11] = 11, [12] = 13,
	[16] = 15, [28] = 18, [17] = 16, [13] = 16, [21] = 16, [23] = 17 })[G.Item(loot).inv]
ME.links[slot] = link(loot); step("equip it", nil, { "PLAYER_EQUIPMENT_CHANGED", slot }, "BAG_UPDATE")
ME.links[slot] = link(loot, 3820); step("enchant it", 1, { "UNIT_INVENTORY_CHANGED", "player" })
step("someone else's gear", 0, { "UNIT_INVENTORY_CHANGED", "party1" })
step("the same gear again", 0, { "UNIT_INVENTORY_CHANGED", "player" })
ME.skills = { { "Leatherworking", 440 }, { "Maces", 300 } }; step("learn a profession", 1, "SKILL_LINES_CHANGED")
ME.skills[2][2] = 301; step("a weapon skill goes up", 0, { "CHAT_MSG_SKILL", "Your skill in Maces has increased to 301." }, "SKILL_LINES_CHANGED")
ME.skills[1][2] = 441; step("a profession goes up", 1, "SKILL_LINES_CHANGED")
ME.closed = true; step("close the skill headers", 0, "SKILL_LINES_CHANGED", "SKILL_LINES_CHANGED")
ME.skills[1][2] = 442; step("a profession goes up, headers closed", 1, { "CHAT_MSG_SKILL", "Your skill in Leatherworking has increased to 442." }, "SKILL_LINES_CHANGED")
ME.closed = false; ME.skills = {}; step("forget it", 1, "SKILL_LINES_CHANGED")
Journal.state = 17; step("the stage changes, no event", 1)
ME.talents = 3; step("respec", 1, "PLAYER_TALENT_UPDATE")
step("reputation from a kill", 0, "UPDATE_FACTION")
ME.level = 70; Journal.state = 9; step("another level", 1)
ME.aldor = 5; step("choose the Aldor", 1, "UPDATE_FACTION")
ME.cached = false; ME.links[slot] = link(loot); step("something worn the client doesn't know yet", 1, { "PLAYER_EQUIPMENT_CHANGED", slot })
ME.cached = true; step("it arrives", 1)
for _, l in ipairs({ 20, 54, 64, 74 }) do
	ME.level = l
	step("level " .. l .. ": a preview, never built", 0, "PLAYER_LEVEL_UP", "BAG_UPDATE", "PLAYER_EQUIPMENT_CHANGED")
end
ME.level = 55; step("level 55 (asked before its event too)", 2, "PLAYER_LEVEL_UP")

-- at random: whatever happens, with its events, the answers are a fresh list's
math.randomseed(7)
Journal.state = 16; ME.level = 80
for i = 1, 60 do
	local k = math.random(4)
	if k == 1 then ME.bags[math.random(100)] = link(gear[math.random(#gear)]); fire("BAG_UPDATE")
	elseif k == 2 then ME.bags[math.random(100)] = nil; fire("BAG_UPDATE")
	elseif k == 3 then
		local id = gear[math.random(#gear)]
		local s = G.Item(id).inv
		if s <= 10 and s ~= 4 then ME.links[s] = link(id); fire("PLAYER_EQUIPMENT_CHANGED", s) end
	else ME.skills = { { "Leatherworking", math.random(450) } }; fire("SKILL_LINES_CHANGED") end
	check("random " .. i)
end
print(checks .. " answers checked, " .. bad .. " wrong")
os.exit(bad == 0 and 0 or 1)
