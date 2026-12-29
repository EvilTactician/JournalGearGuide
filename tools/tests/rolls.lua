-- The Need or Greed windows: the upgrade arrow and the tooltip lines, with the windows wired as the game wires them
-- (each keeps its own reference to GroupLootFrame_OnShow). With DragonUI's and mod-playerbot-epgp's folders given
-- too, their roll lists as well.
--
-- usage: lua5.1 tools/tests/rolls.lua <addon folder> [DragonUI folder] [PlayerbotEPGP folder]     (exits 1 when something is wrong)

local DIR, DRAGON, EPGPDIR = arg[1] or "JournalGearGuide", arg[2], arg[3]
local ME = { level = 60, links = {} }
local now, checks, wrong, asked = 100, 0, 0, 0
local ITEMS = {}        -- id = { name, equip slot }
local function link(id) return "|cff0070dd|Hitem:" .. id .. ":0:0:0:0:0:0:0:60|h[x]|h|r" end
local function check(ok, what)
	checks = checks + 1
	if not ok then wrong = wrong + 1; print("WRONG: " .. what) end
end

-- frames that do what these addons need of them
local frames = {}
local W = {}
local meta
local function widget(kind, name, parent)
	local w = setmetatable({ kind = kind, name = name, parent = parent, shown = true, scripts = {}, events = {}, made = {} }, meta)
	if name then _G[name] = w end
	return w
end
meta = { __index = function (_, k) return W[k] or (type(k) == "string" and k:match("^%u") and function () end) or nil end }
function W:GetName() return self.name end
function W:GetParent() return self.parent end
function W:SetScript(n, fn) self.scripts[n] = fn end
function W:GetScript(n) return self.scripts[n] end
function W:HookScript(n, fn)
	local old = self.scripts[n]
	self.scripts[n] = function (...) if old then old(...) end fn(...) end
end
function W:RegisterEvent(e) self.events[e] = true end
function W:Show() local was = self.shown; self.shown = true; if not was and self.scripts.OnShow then self.scripts.OnShow(self) end end
function W:Hide() self.shown = false end
function W:IsShown() return self.shown end
function W:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
function W:CreateTexture() local t = widget("Texture", nil, self); self.made[#self.made + 1] = t; return t end
function W:CreateFontString() return widget("FontString", nil, self) end
function W:SetTexture(t) self.texture = t end
function W:SetWidth(v) self.width = v end
function W:GetHeight() return 20 end
function W:GetWidth() return 1000 end
function W:GetLeft() return 0 end
function W:GetBottom() return 0 end
function W:GetStringHeight() return 10 end
function W:SetPoint(_, to) self.on = to end
UIParent, WorldFrame = widget("Frame"), widget("Frame")
function CreateFrame(kind, name, parent)
	local f = widget(kind, name, parent)
	frames[#frames + 1] = f
	return f
end
local function fire(event, ...)
	for _, f in ipairs(frames) do if f.events[event] and f.scripts.OnEvent then f.scripts.OnEvent(f, event, ...) end end
end
function hooksecurefunc(t, name, fn)
	if type(t) == "string" then t, name, fn = _G, t, name end
	local old = t[name]
	t[name] = function (...) old(...); fn(...) end
end

-- the game's roll windows
local opened = 0
function GroupLootFrame_OnShow() opened = opened + 1 end
NUM_GROUP_LOOT_FRAMES = 4
for i = 1, 4 do
	local f = CreateFrame("Frame", "GroupLootFrame" .. i, UIParent)
	f.shown, f.scripts.OnShow = false, GroupLootFrame_OnShow
	function f:GetID() return i end
	CreateFrame("Button", "GroupLootFrame" .. i .. "IconFrame", f)
end
local ROLLS = {}
function GetLootRollItemLink(id) return ROLLS[id] and link(ROLLS[id]) end
function GetLootRollItemInfo(id) return "tex", ROLLS[id] and "Item", 1, 3, nil, 1, 1, 1 end
function RollOnLoot() end

-- a tooltip that doesn't say which item it is while a roll fills it
local tip = CreateFrame("GameTooltip", "GameTooltip")
ItemRefTooltip = CreateFrame("GameTooltip")
tip.lines = {}
function tip:GetItem() return self.item and "x", self.item end
function tip:AddLine(t) self.lines[#self.lines + 1] = (t:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")) end
local function fill(self, item, silent)
	self.lines, self.item, self.shown = {}, nil, true
	self.scripts.OnTooltipCleared(self)
	if not silent then self.item = item end
	self.scripts.OnTooltipSetItem(self)
end
function tip:SetLootRollItem(id) fill(self, GetLootRollItemLink(id), true) end
function tip:SetHyperlink(l) fill(self, l) end

DEFAULT_CHAT_FRAME = { AddMessage = function () end }
SlashCmdList = {}
ITEM_QUALITY_COLORS, RAID_CLASS_COLORS, ChatTypeInfo = {}, {}, {}
function GetTime() return now end
function UnitName() return "Me" end
function UnitClass() return "Rogue", "ROGUE" end
function UnitRace() return "Orc", "Orc" end
function UnitFactionGroup() return "Horde" end
function UnitLevel() return ME.level end
function GetInventoryItemLink(_, slot) return ME.links[slot] end
function GetContainerItemLink() end
function GetItemInfo(l)
	local id = tonumber(l) or tonumber(tostring(l):match("item:(%d+)"))
	if ITEMS[id] then return ITEMS[id][1], link(id), 3, 60, 50, "Armor", "Leather", 1, ITEMS[id][2], "tex" end
end
function GetItemQualityColor() return 1, 1, 1, "|cffffffff" end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, tab == 2 and 51 or 0 end
function strsplit(sep, s, most)
	local out, at = {}, 1
	while not most or #out < most - 1 do
		local i = s:find(sep, at, true)
		if not i then break end
		out[#out + 1], at = s:sub(at, i - 1), i + 1
	end
	out[#out + 1] = s:sub(at)
	return unpack(out)
end
function strtrim(s) return s:match("^%s*(.-)%s*$") end
for _, n in ipairs({ "GetItemIcon", "GetSpellInfo", "GetTalentInfo", "GetGlyphSocketInfo", "GetSkillLineInfo", "GetFactionInfo",
	"SetItemButtonTexture", "LootFrame_Update", "MerchantFrame_UpdateMerchantInfo", "MerchantFrame_UpdateBuybackInfo", "PlaySound",
	"RaidNotice_AddMessage", "GameTooltip_Hide", "GetRaidRosterInfo" }) do _G[n] = function () end end
for _, n in ipairs({ "GetItemCount", "GetHitModifier", "GetSpellHitModifier", "GetExpertise", "GetArmorPenetration", "GetCombatRating",
	"GetCombatRatingBonus", "GetPVPLifetimeStats", "GetNumTalents", "GetNumSkillLines", "GetNumFactions", "GetContainerNumSlots",
	"GetNumRaidMembers", "GetNumPartyMembers", "GetNumLootItems" }) do _G[n] = function () return 0 end end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
local nothing = function () end
Journal = setmetatable({ state = 0, HELLO_PROGRESSION = 1, API = 99, VERSION = 99, Has = function () return true end,
	On = nothing, RegisterTab = nothing }, { __index = function () return nothing end })

-- Pawn, for what the list can't judge
function PawnShouldItemLinkHaveUpgradeArrow(l) asked = asked + 1; return l:find("item:900001:", 1, true) ~= nil end

local ns = {}
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua",
		"Enhance.lua", "Gear.lua", "Arrows.lua" }) do
	assert(loadfile(DIR .. "/" .. f))("JournalGearGuide", ns)
end
local G = JournalGearGuide
local function frame()
	now = now + 0.02
	for _, f in ipairs(frames) do if f.shown and f.scripts.OnUpdate and f ~= tip then f.scripts.OnUpdate(f, 0.02) end end
end
local function arrow(f) return f.gearGuideArrow ~= nil and f.gearGuideArrow.shown end
local function roll(i, id, item)
	local f = _G["GroupLootFrame" .. i]
	f:Hide()
	ROLLS[id], f.rollID = item, id
	f:Show()
	return _G["GroupLootFrame" .. i .. "IconFrame"]
end
fire("PLAYER_ENTERING_WORLD")
frame()

-- 16713 Shadowcraft Belt, 22002 Darkmantle Belt: on the list; 900001, 900002: only Pawn knows them, the first is better
for id, e in pairs({ [16713] = { "Shadowcraft Belt", "INVTYPE_WAIST" }, [22002] = { "Darkmantle Belt", "INVTYPE_WAIST" },
	[16685] = { "Magister's Belt", "INVTYPE_WAIST" }, [900001] = { "Good Legs", "INVTYPE_LEGS" }, [900002] = { "Bad Legs", "INVTYPE_LEGS" } }) do ITEMS[id] = e end

check(arrow(roll(1, 1, 16713)), "an upgrade on the list has no arrow")
check(opened == 1, "the game's own part didn't run")
check(arrow(roll(2, 2, 900001)), "Pawn's upgrade has no arrow")
check(not arrow(roll(3, 3, 900002)), "an arrow on what Pawn says is worse")
check(not arrow(roll(1, 4, 900002)), "the window's next item kept the last one's arrow")
check(arrow(roll(1, 5, 16713)), "and the one after has none")

-- changed gear while the roll runs
ME.links = { [6] = link(22002) }
fire("PLAYER_EQUIPMENT_CHANGED", 6)
check(not arrow(GroupLootFrame1IconFrame), "still an arrow once something better is worn")
ME.links = {}
fire("PLAYER_EQUIPMENT_CHANGED", 6)
check(arrow(GroupLootFrame1IconFrame), "no arrow once it's off again")

-- the tooltip: filled every frame while you hover, without saying which item it is
local WANT = "On your gear list: Roll Need / Keep this: upgrades to Darkmantle Belt / Trade in with Shadowcraft Gloves: Just Compensation"
for i = 1, 3 do
	tip:SetLootRollItem(5)
	check(table.concat(tip.lines, " / ") == WANT, "roll tooltip: " .. table.concat(tip.lines, " / "))
	frame()
	check(table.concat(tip.lines, " / ") == WANT, "a frame later: " .. table.concat(tip.lines, " / "))
end
tip:SetLootRollItem(3)
check(#tip.lines == 0, "a line on an item that's not on the list: " .. table.concat(tip.lines, " / "))

-- below 55 Pawn decides, and no line
ME.level = 50
fire("PLAYER_LEVEL_UP", 50)
check(arrow(GroupLootFrame2IconFrame), "level 50: no arrow from Pawn")
tip:SetLootRollItem(5)
check(#tip.lines == 0, "level 50: " .. table.concat(tip.lines, " / "))

-- asked once an item, however often a list draws itself
local list = CreateFrame("Frame", nil, UIParent)
list.icon = list:CreateTexture()
asked = 0
for _ = 1, 100 do G.IconArrow(list, list.icon, link(900001), 10) end
check(asked == 1 and arrow(list) and list.gearGuideArrow.width == 10 and list.gearGuideArrow.on == list.icon, "asked " .. asked .. " times for one item")
G.IconArrow(list, list.icon, nil)
check(not arrow(list), "no item, still an arrow")

local function find(owner, item)
	for _, f in ipairs(frames) do if f.shown and f.gearGuideArrow and owner(f) and f:IsVisible() then return arrow(f) end end
	return false
end
if DRAGON then
	local ds = { L = {}, db = { profile = { lootroll = {} } }, package = { Subscribe = nothing } }
	assert(loadfile(DRAGON .. "/modules/lootroll_votes.lua"))("DragonUI", ds)
	ROLLS = { [11] = 900001 }
	fire("START_LOOT_ROLL", 11, 60000)
	local mine = function (f) return f.parent == DragonUI_LootRollTracker end
	check(DragonUI_LootRollTracker.shown and find(mine), "DragonUI's list: no arrow on an upgrade")
	asked = 0
	for _ = 1, 200 do frame() end
	check(asked == 0, "DragonUI's list asked again " .. asked .. " times")
end
if EPGPDIR then
	PlayerbotEPGPDB = {}
	PlayerbotEPGP = { handlers = {}, connected = true, OFFSPEC = 2, Ask = nothing, ColoredName = function (n) return n end }
	assert(loadfile(EPGPDIR .. "/Rolls.lua"))("PlayerbotEPGP", {})
	local E = PlayerbotEPGP.handlers
	local card = function (f) return f.parent and f.parent.parent == PlayerbotEPGPRolls end
	E.ROLL("1:900001:0:O:45:69:17:1:1:Me::0:4.45:4.45")
	E.BEND("1:0")
	check(find(card), "EPGP's list: no arrow on an upgrade")
	E.GONE("1")
	E.ROLL("2:900001:0:O:45:69:17:0:1:Me::0:4.45:4.45")
	E.BEND("2:0")
	check(not find(card), "EPGP's list: an arrow on what your class can't use")
	E.GONE("2")
	for i = 3, 8 do E.ROLL(i .. ":900001:0:Q:45:69:17:1:0::Me:1:4.45:4.45"); E.BEND(i .. ":0") end
	local lines = 0
	for _, f in ipairs(frames) do if f.gearGuideArrow and f.gearGuideArrow.width == 10 and f:IsVisible() and arrow(f) then lines = lines + 1 end end
	check(lines == 6, "EPGP's one-line items: " .. lines .. " arrows of 6")
	check(not (PlayerbotEPGPApproval and PlayerbotEPGPApproval.gearGuideArrow), "an arrow in the approval window")
end
print(checks .. " checks, " .. wrong .. " wrong")
os.exit(wrong == 0 and 0 or 1)
