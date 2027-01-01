-- Checks that no slot shows only raid items when there's an upgrade you can get without raiding (Engine.lua's
-- withoutRaid): every spec at 60, 70 and 80, with nothing worn and with the best easy item in each slot.
--
-- usage: lua5.1 tools/tests/noraid.lua <addon folder>     (from anywhere; exits 1 when something is wrong)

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

local CLASS = "ROGUE"
function UnitClass() return CLASS, CLASS end
function GetItemInfo(link) return "x", link, 4, 60, 60, "Armor", "x", 1, "INVTYPE_HEAD" end
local function link(id) return "|cffffffff|Hitem:" .. id .. ":0:0:0:0:0:0:0:60|h[x]|h|r" end
local function rowOf(v, key) for _, r in ipairs(v.rows) do if r.row.key == key then return r end end end

local checks, wrong, most = 0, 0, 0
local function check(key, r, worn)
	if not r or r.hidden or not r.steps or not r.upgrades then return end
	local open, noRaid = 0, false
	for _, c in ipairs(r.steps) do
		if c.open then
			open = open + 1
			if not c.src.raid then noRaid = true end
		end
	end
	most = math.max(most, #r.steps)
	if open == 0 then return end
	checks = checks + 1
	local seen = {}
	for _, c in ipairs(r.steps) do
		if seen[c] then wrong = wrong + 1; print("WRONG: " .. key .. " " .. r.row.key .. " shows " .. c.item.name .. " twice") end
		seen[c] = true
	end
	if noRaid then return end
	for _, c in ipairs(r.upgrades) do
		if not c.src.raid then
			wrong = wrong + 1
			print("WRONG: " .. key .. " " .. ME.level .. " " .. r.row.key .. " wearing " .. worn .. ": hides " .. c.item.name)
			return
		end
	end
end

for _, at in ipairs({ { 60, 0 }, { 60, 4 }, { 70, 8 }, { 80, 13 } }) do
	ME.level = at[1]
	for key, p in pairs(G.profiles) do
		CLASS, ME.links = p.class, {}
		local ok, v = pcall(G.Build, key, at[2])
		if ok and v then
			for _, r in ipairs(v.rows) do check(key, r, "nothing") end
			-- everything easy worn at once
			for _, r in ipairs(v.rows) do
				local best
				for _, c in ipairs(r.upgrades or {}) do
					if not c.src.raid and G.Difficulty(c.src) == 1 and (not best or c.value > best.value) then best = c end
				end
				if best and r.row.slots then for _, slot in ipairs(r.row.slots) do ME.links[slot] = link(best.item.id) end end
			end
			v = G.Build(key, at[2])
			for _, r in ipairs(v.rows) do check(key, r, "the best easy item") end
		end
	end
end
print(checks .. " rows with something to get now, " .. wrong .. " wrong; at most " .. most .. " steps in a row")
os.exit((wrong == 0 and checks > 0) and 0 or 1)
