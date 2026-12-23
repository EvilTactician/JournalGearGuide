-- Opens the Gear tab against stand-in frames and checks the weapon skills it offers: only ones you're missing,
-- taught by your own side's cities; the line in the advice box only in a preview; nothing once you know them all.
--
-- usage: lua5.1 tools/tests/weapons.lua <addon folder>     (from anywhere; exits 1 when something is wrong)

local DIR = arg[1] or "JournalGearGuide"
local ME = { class = "ROGUE", name = "Rogue", race = "Human", side = "Alliance", level = 8, skills = {}, closed = false, scans = 0 }

-- a stand-in for any frame, texture or font string: remembers its text, whether it shows and its handlers
local frames = {}
local function widget()
	local w = { shown = true, events = {}, scripts = {} }
	local own = {}
	function own:SetText(t) w.text_ = tostring(t or "") end
	function own:GetText() return w.text_ or "" end
	function own:GetStringWidth() return #(w.text_ or "") * 5 end
	function own:GetStringHeight() return 12 * (1 + select(2, (w.text_ or ""):gsub("\n", ""))) end
	function own:Show() w.shown = true end
	function own:Hide() w.shown = false end
	function own:IsShown() return w.shown end
	function own:IsVisible() return w.shown end
	function own:SetHeight(h) w.h = h end
	function own:GetHeight() return w.h or 20 end
	function own:GetWidth() return 700 end
	function own:NumLines() return 2 end
	function own:SetScript(n, fn) w.scripts[n] = fn end
	function own:RegisterEvent(e) w.events[e] = true end
	function own:GetParent() return w.parent end
	function own:CreateTexture() return widget() end
	function own:CreateFontString() return widget() end
	setmetatable(w, { __index = function (_, k)
		if own[k] then return own[k] end
		if type(k) == "string" and k:match("^%u") then return function () return nil end end
	end })
	return w
end
function CreateFrame(_, _, parent)
	local f = widget()
	f.parent = parent
	frames[#frames + 1] = f
	return f
end
local tip = {}
GameTooltip = widget()
function GameTooltip:AddLine(t) tip[#tip + 1] = t end
function GameTooltip:AddDoubleLine(a, b) tip[#tip + 1] = a .. " = " .. b end
ItemRefTooltip, WorldFrame, UIParent = widget(), widget(), widget()
hooksecurefunc, SetPortraitTexture = function () end, function () end
SlashCmdList = {}
function GetTime() return 0 end
function GetCoinTextureString(c) return c .. "c" end
function UnitClass() return ME.name, ME.class end
function UnitRace() return ME.race, ME.race end
function UnitFactionGroup() return ME.side end
function UnitLevel() return ME.level end
function UnitExists() return false end
function GetContainerNumSlots() return 0 end
function GetNumSkillLines()
	if ME.closed then return 1 end
	ME.scans = ME.scans + 1
	return #ME.skills + 1
end
function GetSkillLineInfo(i)
	if i == 1 then return "Weapon Skills", true, not ME.closed end
	return ME.skills[i - 1], nil, nil, 1, 0, 0
end
function ExpandSkillHeader() ME.closed = false end
function CollapseSkillHeader() ME.closed = true end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, tab == 2 and 1 or 0 end
function GetNumFactions() return 0 end
for _, n in ipairs({ "GetNumTalents", "GetItemCount", "GetHitModifier", "GetSpellHitModifier", "GetExpertise", "GetArmorPenetration",
	"GetCombatRating", "GetCombatRatingBonus", "GetPVPLifetimeStats" }) do _G[n] = function () return 0 end end
for _, n in ipairs({ "GetActiveTalentGroup", "GetNumTalentGroups" }) do _G[n] = function () return 1 end end
-- Fist Weapons: only a fist weapon's tooltip tells (its type red until learned)
function GetItemInfo(id) if id == 11743 and ME.cached then return "Rockfist" end end
JournalGearGuideScanTipTextRight2 = widget()
JournalGearGuideScanTipTextRight2.GetText = function () return "Fist Weapon" end
JournalGearGuideScanTipTextRight2.GetTextColor = function () if ME.fist then return 1, 1, 1 end return 1, 0.13, 0.13 end
for _, n in ipairs({ "GetItemIcon", "GetSpellInfo", "GetTalentInfo", "GetGlyphSocketInfo", "GetInventoryItemLink",
	"GetContainerItemLink", "IsSpellKnown" }) do _G[n] = function () return nil end end

local tab, ready = nil, {}
Journal = setmetatable({ state = 0, HELLO_PROGRESSION = 1, API = 99, VERSION = 99,
	Has = function () return true end,
	SetShown = function (f, shown) if shown then f:Show() else f:Hide() end end,
	Money = function (n) return n .. "c" end,
	On = function (e, fn) ready[e] = fn end,
	Debounce = function (_, _, fn) fn() end,
	RegisterTab = function (t) tab = t end,
	CreateInset = function (p) return CreateFrame("Frame", nil, p) end,
	CreateScrollArea = function (p)
		local f = CreateFrame("Frame", nil, p)
		f.content = CreateFrame("Frame", nil, f)
		return f
	end,
	CreatePool = function (make)
		local pool = { used = {}, free = {} }
		function pool:Get()
			local w = table.remove(self.free) or make()
			self.used[#self.used + 1] = w
			w:Show()
			return w
		end
		function pool:Reset()
			for _, w in ipairs(self.used) do self.free[#self.free + 1] = w end
			self.used = {}
		end
		return pool
	end }, { __index = function () return function () return nil end end })

local ns = {}
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua",
		"Enhance.lua", "Gear.lua" }) do
	assert(loadfile(DIR .. "/" .. f))("JournalGearGuide", ns)
end
local G = JournalGearGuide

local bad = 0
local function check(what, ok, got)
	if not ok then bad = bad + 1 end
	print((ok and "ok    " or "WRONG ") .. what .. (ok and "" or ("  got: " .. tostring(got))))
end
local panel = CreateFrame("Frame")
tab.build(panel)
local open = tab.onShow
local function show()
	open()
	local icon, line
	for _, f in ipairs(frames) do
		if f.scripts.OnEnter and rawget(f, "missing") ~= nil then icon = f end
		if f.text and (f.text:GetText()):find("Meanwhile, learn", 1, true) then line = f end
	end
	return icon and icon.shown and icon or nil, line and line.shown and line or nil
end
local function hover(f)
	for i = #tip, 1, -1 do tip[i] = nil end
	f.scripts.OnEnter(f)
	return table.concat(tip, "\n")
end
local function learn(...) for _, n in ipairs({ ... }) do ME.skills[#ME.skills + 1] = n end end
local function fire(e) for _, f in ipairs(frames) do if f.events[e] and f.scripts.OnEvent then f.scripts.OnEvent(f, e) end end end

learn("Daggers", "Thrown", "Defense", "Unarmed")
local icon, line = show()
check("a fist weapon the client hasn't seen: no word on Fist Weapons", icon and icon.count:GetText() == "6"
	and not hover(icon):find("Fist", 1, true), icon and icon.count:GetText())
ME.cached = true
icon, line = show()
check("a level 8 human rogue: seven missing", icon and icon.count:GetText() == "7", icon and icon.count:GetText())
local t = icon and hover(icon) or ""
check("swords from Stormwind and the Exodar", t:find("One-Handed Swords = Stormwind, The Exodar", 1, true), t)
check("nothing known, nothing of the Horde's", not t:find("Daggers", 1, true) and not t:find("Orgrimmar", 1, true), t)
check("the line under the advice note", line ~= nil)
check("the note stays", G.shownView.adviceNote
	== "Dungeon advice starts at level 55.", G.shownView.adviceNote)
ME.closed = true
icon = show()
check("the same with the skill window's header closed", icon and icon.count:GetText() == "7" and ME.closed)
ME.closed = false
learn("Swords"); fire("SKILL_LINES_CHANGED")
check("one learned with the tab open: six", icon.count:GetText() == "6", icon.count:GetText())
ME.level = 56
icon, line = show()
check("level 56: the icon stays, the line goes", icon and not line)
learn("Maces", "Axes", "Bows", "Guns", "Crossbows"); icon = show()
check("one left", icon and icon.count:GetText() == "1", icon and icon.count:GetText())
ME.fist = true; fire("SKILL_LINES_CHANGED")
icon = show()
check("all known: gone, and remembered", not icon and JournalGearGuideCharDB.weaponSkillsKnown == 9, JournalGearGuideCharDB.weaponSkillsKnown)
show()
check("nothing collected any more", G.player.skillNames == nil)

-- a Horde warrior, level 12: Polearms wait for 20, and are left out of the line
JournalGearGuideCharDB.weaponSkillsKnown = nil
ME.class, ME.name, ME.race, ME.side, ME.level, ME.skills = "WARRIOR", "Warrior", "Orc", "Horde", 12, { "Axes", "Two-Handed Axes", "Swords" }
icon, line = show()
t = icon and hover(icon) or ""
check("Polearms: level 20", t:find("Polearms  |cffff6060Level 20", 1, true), t)
check("and not on the line", line and not line.text:GetText():find("Polearms", 1, true))
check("no Alliance city", not t:find("Stormwind", 1, true))
ME.class, ME.name, ME.race, ME.side, ME.level, ME.skills = "MAGE", "Mage", "Human", "Alliance", 80, { "Staves", "Wands" }
icon, line = show()
check("a level 80 mage: Daggers and swords, icon only", icon and icon.count:GetText() == "2" and not line, icon and icon.count:GetText())
ME.skills = {}
icon = show()
check("skills not read yet: nothing said", not icon)
print(bad == 0 and "all right" or (bad .. " wrong"))
os.exit(bad == 0 and 0 or 1)
