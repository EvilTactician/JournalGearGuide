-- The dungeon set upgrades (Dungeon Set 2): every blue piece's trade-in, each class's and faction's, the "Keep this"
-- line's answers, and /gear set2's early and late.
--
-- usage: lua5.1 tools/tests/set2.lua <addon folder>     (exits 1 when something is wrong)

local DIR = arg[1] or "JournalGearGuide"
local ME = { class = "ROGUE", race = "Human", faction = "Alliance", level = 60, tree = 1, links = {}, bags = {} }
local RACES = { WARRIOR = { "Human", "Orc" }, PALADIN = { "Human", "BloodElf" }, HUNTER = { "Dwarf", "Orc" },
	ROGUE = { "Human", "Orc" }, PRIEST = { "Human", "Troll" }, SHAMAN = { "Draenei", "Orc" }, MAGE = { "Human", "Troll" },
	WARLOCK = { "Human", "Orc" }, DRUID = { "NightElf", "Tauren" } }
local SLOT = { [1] = 1, [3] = 3, [5] = 5, [20] = 5, [6] = 6, [7] = 7, [8] = 8, [9] = 9, [10] = 10 }

local frames, none = {}, setmetatable({}, { __index = function () return function () end end })
function CreateFrame()
	local f = { scripts = {}, events = {} }
	function f:RegisterEvent(e) self.events[e] = true end
	function f:SetScript(n, fn) self.scripts[n] = fn end
	setmetatable(f, { __index = function () return function () end end })
	frames[#frames + 1] = f
	return f
end
local chat = {}
DEFAULT_CHAT_FRAME = { AddMessage = function (_, t) chat[#chat + 1] = t end }
-- a tooltip that keeps its lines, and what hooks it
local tip = { lines = {}, hooks = {} }
function tip:HookScript(n, fn) self.hooks[n] = fn end
function tip:GetItem() return "x", self.link end
function tip:IsShown() return true end
function tip:AddLine(t) self.lines[#self.lines + 1] = (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
function tip:Show() end
setmetatable(tip, { __index = function () return function () end end })
GameTooltip, ItemRefTooltip, WorldFrame, UIParent = tip, none, none, none
hooksecurefunc = function (t, name, fn)
	if t ~= tip then return end
	local old = rawget(tip, name)
	tip[name] = function (...) old(...); fn(...) end
end
-- filling it as the game does: cleared, then the item's lines and its script
function tip:SetBagItem(_, _, id)
	self.lines, self.link = {}, "|cff0070dd|Hitem:" .. id .. ":0:0:0:0:0:0:0:60|h[x]|h|r"
	self.hooks.OnTooltipCleared(self)
	self.hooks.OnTooltipSetItem(self)
end
SlashCmdList = {}
function GetTime() return 0 end
function UnitClass() return "x", ME.class end
function UnitRace() return "x", ME.race end
function UnitFactionGroup() return ME.faction end
function UnitLevel() return ME.level end
function GetInventoryItemLink(_, slot) return ME.links[slot] end
function GetContainerNumSlots(bag) return bag == 0 and 16 or 0 end
function GetContainerItemLink(_, i) return ME.bags[i] end
function GetItemInfo(link) if type(link) == "string" then return "x", link, 3, 60, 55, "Armor", "x", 1, "INVTYPE_HEAD" end end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, tab == ME.tree and 51 or 0 end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
for _, n in ipairs({ "GetItemIcon", "GetSpellInfo", "GetTalentInfo", "GetGlyphSocketInfo", "GetSkillLineInfo", "GetFactionInfo" }) do
	_G[n] = function () return nil end
end
for _, n in ipairs({ "GetItemCount", "GetHitModifier", "GetSpellHitModifier", "GetExpertise", "GetArmorPenetration", "GetCombatRating",
	"GetCombatRatingBonus", "GetPVPLifetimeStats", "GetNumTalents", "GetNumSkillLines", "GetNumFactions" }) do _G[n] = function () return 0 end end
local nothing = function () end
Journal = setmetatable({ state = 0, HELLO_PROGRESSION = 1, API = 99, VERSION = 99, Has = function () return true end,
	On = nothing, RegisterTab = nothing }, { __index = function () return nothing end })
local ns = {}
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua",
		"Enhance.lua", "Gear.lua" }) do
	assert(loadfile(DIR .. "/" .. f))("JournalGearGuide", ns)
end
local G = JournalGearGuide

local wrong, checks = 0, 0
local function check(ok, what)
	checks = checks + 1
	if not ok then wrong = wrong + 1; print("WRONG: " .. what) end
end
local function link(id) return "|cff0070dd|Hitem:" .. id .. ":0:0:0:0:0:0:0:60|h[x]|h|r" end
local function be(class, side, tree)
	ME.class, ME.race, ME.faction, ME.tree = class, RACES[class][side], side == 1 and "Alliance" or "Horde", tree
	ME.links, ME.bags = {}, {}
end
-- what the game's tooltip says for an item
local function says(id)
	tip.lines, tip.link = {}, link(id)
	tip.hooks.OnTooltipCleared(tip)
	tip.hooks.OnTooltipSetItem(tip)
	for _, f in ipairs(frames) do if f.scripts.OnUpdate then pcall(f.scripts.OnUpdate, f, 0) end end
	return table.concat(tip.lines, " / ")
end
hooksecurefunc(tip, "SetBagItem", function () tip:AddLine("Pawn") end)
G.set2Says = says

-- the data: 72 pieces, 8 a class, each upgrade in the data with a quest for each faction
local n, per = 0, {}
for id, e in pairs(G.set2) do
	n = n + 1
	per[e[4]] = (per[e[4]] or 0) + 1
	local up = G.Item(e[2])
	check(up, e[3] .. " isn't in the data")
	for _, other in ipairs(e[8]) do check(G.set2[other] and G.set2[other][5] == e[5] and G.set2[other][6] == e[6], e[1] .. "'s partners") end
	local quests = {}
	for _, s in ipairs(up and up.sources or {}) do if s[1] == "Q" then quests[s[2]] = true end end
	check(quests[e[6]] and quests[e[7]], e[3] .. " needs both factions' quests")
	check(#G.TradedFor(e[2]) == #e[8] + 1 and G.TradedFor(e[2])[1] == e[1], e[3] .. "'s trade")
	check(not G.tokens[id], e[1] .. " is still a raid token")
end
check(n == 72, n .. " pieces")
for c, k in pairs(per) do check(k == 8, "class " .. c .. ": " .. k) end

for class in pairs(RACES) do
	for side = 1, 2 do
		for tree = 1, 3 do
			be(class, side, tree)
			local bit = G.CLASS_BIT[class]
			for id, e in pairs(G.set2) do
				local v = G.Build("active", 0)
				local k = G.Keep(v, id)
				local who = class .. side .. tree .. " " .. e[1]
				if e[4] ~= bit then
					check(not k, who .. ": another class's piece")
				else
					check(k and k.name == e[3] and not k.stage, who .. ": nothing worn")
					-- its upgrade already in the bags: done
					if tree == 1 then
						ME.bags = { link(e[2]) }
						check(not G.Keep(G.Build("active", 0), id), who .. ": already upgraded")
						ME.bags = {}
					end
					-- its quest done
					check(not G.Keep(v, id, { [side == 1 and e[6] or e[7]] = true }), who .. ": quest done")
				end
			end
			-- every upgrade starts at that class's first quest, open from the start
			for id, e in pairs(G.set2) do
				if e[4] == bit then
					for _, s in ipairs(G.Item(e[2]).sources) do
						local src = G.ReadSource(s)
						if src then
							check(src.startName == "An Earnest Proposition" and src.open, class .. side .. " " .. e[3] .. " starts at " .. src.startName)
							check(src.chain == ({ 1, 8, 17, 29 })[e[5]], e[3] .. ": " .. src.chain .. " quests")
						end
					end
				end
			end
		end
	end
end

-- the tooltip itself
be("ROGUE", 2, 2)
ME.links = { [5] = link(16721) }
check(says(16721) == "Keep this: upgrades to Darkmantle Tunic / Trade in with Shadowcraft Cap: Saving the Best for Last", says(16721))
check(says(16710):find("Trade in: An Earnest Proposition", 1, true), says(16710))
-- bracers no trade could better, but the rest of the chain could: kept for that; nothing left to better: no line
local best = {}
for _, r in ipairs(G.Build("active", 6).rows) do
	for _, c in ipairs(r.candidates) do
		if not best[r.row.key] or c.value > best[r.row.key].value then best[r.row.key] = c end
	end
end
local KEYS = { HEAD = 1, SHOULDER = 3, CHEST = 5, WAIST = 6, LEGS = 7, FEET = 8, WRIST = 9, HANDS = 10 }
ME.links = { [9] = link(best.WRIST.item.id) }
SlashCmdList.JOURNALGEARGUIDE("set2 early")
check(says(16710):find("upgrades to Darkmantle Bracers / Trade in: An Earnest Proposition / Needed on the way to Darkmantle Belt", 1, true)
	or says(16710):find("Needed on the way to Darkmantle Gloves", 1, true), "on the way: " .. says(16710))
for key, slot in pairs(KEYS) do ME.links[slot] = link(best[key].item.id) end
SlashCmdList.JOURNALGEARGUIDE("set2 early")
check(says(16710) == "", "nothing left: " .. says(16710))
ME.links = {}
SlashCmdList.JOURNALGEARGUIDE("set2 early")
-- filled again and again while you hover: the lines are there at once, once, after another addon's
for i = 1, 3 do
	tip:SetBagItem(0, 1, 16713)
	local at = table.concat(tip.lines, " / ")
	check(at:find("^Pawn / .*Keep this: upgrades to Darkmantle Belt / Trade in with [^/]*$"), "filled again: " .. at)
	for _, f in ipairs(frames) do if f.scripts.OnUpdate then pcall(f.scripts.OnUpdate, f, 0) end end
	check(table.concat(tip.lines, " / ") == at, "and a frame later: " .. table.concat(tip.lines, " / "))
end
-- an answer is kept only while it's true: the upgrade arrives in the bags, and goes again
local function fire(event, ...)
	for _, f in ipairs(frames) do if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end end
end
check(says(16713):find("Keep this", 1, true), "before the upgrade: " .. says(16713))
ME.bags = { link(22002) }
fire("BAG_UPDATE", 0)
check(says(16713) == "On your gear list: Roll Need" or says(16713) == "", "the upgrade's in the bags: " .. says(16713))
ME.bags = {}
fire("BAG_UPDATE", 0)
check(says(16713):find("Keep this", 1, true), "it's gone again: " .. says(16713))
ME.links = { [6] = link(22002) }
fire("PLAYER_EQUIPMENT_CHANGED", 6)
check(not says(16713):find("Keep this", 1, true), "wearing the upgrade: " .. says(16713))
ME.links = {}
fire("PLAYER_EQUIPMENT_CHANGED", 6)
SlashCmdList.JOURNALGEARGUIDE("set2 late")
check(says(16713):find("Opens at Stage 3", 1, true), says(16713))
check(JournalGearGuideDB.set2Late, "late isn't saved")
SlashCmdList.JOURNALGEARGUIDE("set2 early")
check(not says(16713):find("Opens", 1, true), says(16713))
ME.level = 54
check(says(16713) == "", "below level 55: " .. says(16713))
ME.level = 62
check(not says(16713):find("Keep", 1, true), "past Classic: " .. says(16713))
ME.level = 60
if arg[2] == "show" then
	for _, id in ipairs({ 16710, 16713, 16711, 16721, 16666 }) do print(id, says(id)) end
	be("MAGE", 2, 1)
	ME.links = { [5] = link(16688) }
	SlashCmdList.JOURNALGEARGUIDE("set2 early")
	for _, id in ipairs({ 16683, 16685, 16688, 22062, 16713 }) do print(id, says(id)) end
	be("HUNTER", 2, 1)
	SlashCmdList.JOURNALGEARGUIDE("set2 early")      -- (a new character: a list built afresh)
	for id, e in pairs(G.set2) do if e[4] == 4 then ME.links[SLOT[G.Item(id).inv] or 1] = link(id) end end
	for id, e in pairs(G.set2) do if e[4] == 4 then print(e[1], says(id)) end end
end
local t0
be("ROGUE", 2, 2)
SlashCmdList.JOURNALGEARGUIDE("set2 early")
says(16713)
t0 = os.clock()
for i = 1, 200 do says(16713) end
if arg[2] == "show" then print(string.format("%.2f ms an item tooltip", (os.clock() - t0) * 5)) end
print(checks .. " checks, " .. wrong .. " wrong")
os.exit(wrong == 0 and 0 or 1)
