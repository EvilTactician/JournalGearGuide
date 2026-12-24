-- The yearly events' gear, from a made-up Calendar with a realm's dates for 2027: what's on or near on a date, what
-- the lists and Where to go next make of it, and /gear test (a game master's).
--
-- usage: lua5.1 tools/tests/holidays.lua <addon folder> [show]     (show: print the lists' event items too)

local DIR, SHOW = arg[1] or "JournalGearGuide", arg[2] == "show"
local ME = { class = "WARRIOR", level = 80, links = {}, bags = {}, gm = 3 }
local EVENTS = {      -- first day, last day
	{ "Calendar_LoveInTheAir", "Love is in the Air", { 2027, 2, 8 }, { 2027, 2, 22 } },
	{ "Calendar_Midsummer", "Midsummer Fire Festival", { 2027, 6, 21 }, { 2027, 7, 5 } },
	{ "Calendar_Brewfest", "Brewfest", { 2027, 9, 20 }, { 2027, 10, 5 } },
	{ "Calendar_HallowsEnd", "Hallow's End", { 2027, 10, 18 }, { 2027, 11, 1 } },
	{ "Calendar_WinterVeil", "Feast of Winter Veil", { 2026, 12, 15 }, { 2027, 1, 2 } },
}

local frames, now, shownMonth, asked, chat = {}, 0, { 12, 2026 }, 0, {}
local none = setmetatable({}, { __index = function () return function () end end })
function CreateFrame()
	local f = { events = {}, scripts = {} }
	function f:RegisterEvent(e) self.events[e] = true end
	function f:UnregisterEvent(e) self.events[e] = nil end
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
DEFAULT_CHAT_FRAME = { AddMessage = function (_, t) chat[#chat + 1] = t end }
hooksecurefunc = function () end
SlashCmdList = {}
local filter
function ChatFrame_AddMessageEventFilter(_, fn) filter = fn end
function SendChatMessage(text)
	assert(text == ".account")
	fire("CHAT_MSG_SYSTEM", "Welcome: to 5 realms")
	fire("CHAT_MSG_SYSTEM", "Your account level is: " .. ME.gm)
end
function GetTime() return now end
-- the Calendar
local function daysIn(m, y) return ({ 31, (y % 4 == 0) and 29 or 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 })[m] end
local function num(t) return t[1] * 10000 + t[2] * 100 + t[3] end
function OpenCalendar() asked = asked + 1 end
function CalendarGetDate() return 5, 12, 24, 2026 end
function CalendarGetMonth()
	local m, y = shownMonth[1], shownMonth[2]
	return m, y, daysIn(m, y), tonumber(os.date("*t", os.time({ year = y, month = m, day = 1, hour = 12 })).wday)
end
function CalendarSetAbsMonth(m, y) shownMonth = { m, y }; fire("CALENDAR_UPDATE_EVENT_LIST") end
local function eventsOn(day)
	local list, d = { { "Raid night", "PLAYER", "" } }, shownMonth[2] * 10000 + shownMonth[1] * 100 + day
	for _, e in ipairs(EVENTS) do
		if d >= num(e[3]) and d <= num(e[4]) then list[#list + 1] = { e[2], "HOLIDAY", e[1] } end
	end
	return list
end
function CalendarGetNumDayEvents(_, day) return #eventsOn(day) end
function CalendarGetDayEvent(_, day, i) local e = eventsOn(day)[i]; return e[1], 0, 0, e[2], "ONGOING", 0, e[3] end

function UnitClass() return "x", ME.class end
function UnitRace() return "x", "Human" end
function UnitFactionGroup() return "Alliance" end
function UnitLevel() return ME.level end
function GetInventoryItemLink(_, slot) return ME.links[slot] end
function GetContainerNumSlots() return 16 end
function GetContainerItemLink(bag, i) return bag == 0 and ME.bags[i] or nil end
function GetItemInfo(link) return "x", link, 4, 200, 80, "Armor", "x", 1, "INVTYPE_HEAD" end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return "Tree" .. tab, nil, tab == 1 and 51 or 0 end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
for _, n in ipairs({ "GetItemIcon", "GetSpellInfo", "GetTalentInfo", "GetGlyphSocketInfo", "GetSkillLineInfo", "GetFactionInfo" }) do
	_G[n] = function () return nil end
end
for _, n in ipairs({ "GetItemCount", "GetHitModifier", "GetSpellHitModifier", "GetExpertise", "GetArmorPenetration", "GetCombatRating",
	"GetCombatRatingBonus", "GetPVPLifetimeStats", "GetNumTalents", "GetNumSkillLines", "GetNumFactions" }) do _G[n] = function () return 0 end end
Journal = setmetatable({ state = 13, HELLO_PROGRESSION = 1, API = 99, VERSION = 99, Has = function () return true end },
	{ __index = function () return function () end end })
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua",
		"Enhance.lua", "Gear.lua" }) do
	assert(loadfile(DIR .. "/" .. f))("JournalGearGuide", {})
end
local G, bad = JournalGearGuide, 0
local function expect(what, got, want)
	if got ~= want then bad = bad + 1 end
	print((got == want and "ok    " or "WRONG ") .. what .. ": " .. tostring(got) .. (got == want and "" or "  (wanted " .. tostring(want) .. ")"))
end
local function near()
	local t = {}
	for k, d in pairs(G.Holidays()) do t[#t + 1] = k .. (d.on and " on" or " in " .. d.days) .. ", " .. d.from .. " to " .. d.last end
	table.sort(t)
	return table.concat(t, "; ")
end
local function eventItems(v)
	local n, open, all = 0, 0, {}
	for _, r in ipairs(v.rows) do
		for _, c in ipairs(r.steps) do
			if c.src.holiday then n, open = n + 1, open + (c.open and 1 or 0); all[#all + 1] = r.row.key .. " " .. c.role .. " " .. c.item.name .. (c.lock and " [" .. c.lock .. "]" or "") end
		end
	end
	return n, open, all
end
local function test(date) SlashCmdList.JOURNALGEARGUIDE("test " .. date) end

-- the realm's dates take a moment
expect("asked, not heard yet", near(), "")
fire("CALENDAR_UPDATE_EVENT_LIST")
expect("24 December, only Winter Veil on", near(), "")
expect("the Calendar is back on its month", shownMonth[1] .. "/" .. shownMonth[2], "12/2026")
expect("asked once", asked, 1)
local plain = eventItems(G.Build("active", 13))
expect("no event items", plain, 0)

-- not for players
ME.gm = 0
test("10/02/2027")
expect("a player's /gear test", near() .. chat[#chat]:match("game masters") , "game masters")
ME.gm = 3
now = 100
test("24/01/2027"); expect("15 days before", near(), "")
test("25/01/2027"); expect("14 days before", near(), "LOVE in 14, Monday 8th February to Monday 22nd February")
test("07/02/2027"); expect("the day before", near(), "LOVE in 1, Monday 8th February to Monday 22nd February")
test("8/2/2027"); expect("the first day", near(), "LOVE on, Monday 8th February to Monday 22nd February")
test("22/02/2027"); expect("the last day", near(), "LOVE on, Monday 22nd February to Monday 22nd February")
test("23/02/2027"); expect("the day after", near(), "")
test("25/06/2027"); expect("over a month's end", near(), "MIDSUMMER on, Friday 25th June to Monday 5th July")
test("05/10/2027"); expect("one on, the next near", near(), "BREWFEST on, Tuesday 5th October to Tuesday 5th October; HALLOWS in 13, Monday 18th October to Monday 1st November")
expect("the Calendar is back on its month again", shownMonth[1] .. "/" .. shownMonth[2], "12/2026")
expect("the realm's level line isn't shown", filter(nil, nil, "Your account level is: 3"), true)
expect("other lines are", filter(nil, nil, "You receive loot") and true or false, false)
test("nonsense"); expect("the command's help", chat[#chat]:match("day/month/year"), "day/month/year")

-- every class's lists: event items only while an event is on or near, never as best in slot at the end of Wrath
local keys = {}
for k, p in pairs(G.profiles) do if not p.phase or p.phase == 2 then keys[#keys + 1] = k end end
table.sort(keys)
for _, d in ipairs({ { "01/02/2027", false }, { "15/06/2027", false }, { "10/09/2027", false }, { "10/02/2027", true }, { "25/06/2027", true }, { "25/09/2027", true }, { "20/10/2027", true }, { "01/05/2027", nil } }) do
	test(d[1])
	local shown, opened, bis, lines = 0, 0, 0, 0
	for _, k in ipairs(keys) do
		ME.class = G.profiles[k].class
		local v = assert(G.Build(k, 13))
		local n, open, all = eventItems(v)
		shown, opened = shown + n, opened + open
		for _, r in ipairs(v.rows) do for _, c in ipairs(r.steps) do if c.src.holiday and c.role == "bis" then bis = bis + 1 end end end
		local e = v.holidays[1]
		if e then lines = lines + 1 end
		if SHOW then print("   ", d[1], k, e and (e.who .. " " .. e.count .. "/" .. e.steps .. " until " .. e.last) or "-", table.concat(all, " | ")) end
	end
	expect(d[1] .. " lists with event items", shown > 0, d[2] ~= nil)
	expect(d[1] .. " open ones", opened > 0, d[2] == true)
	expect(d[1] .. " the line in Where to go next", lines > 0, d[2] == true)
	expect(d[1] .. " as best in slot", bis, 0)
end

-- owned: counts all year; below 80 there are none
ME.class = "WARRIOR"
test("off")
ME.bags[1] = "item:51808:0"
local v = G.Build("WARRIOR_ARMS", 13)
local found
for _, r in ipairs(v.rows) do for _, c in ipairs(r.candidates) do if c.item.id == 51808 then found = c.open end end end
expect("one in your bags, off season", found, true)
expect("but no line for it", #v.holidays, 0)
ME.bags[1], ME.links[2] = nil, "item:51808:0"
v = G.Build("WARRIOR_ARMS", 13)
for _, r in ipairs(v.rows) do if r.row.key == "NECK" then found = r.owned.value end end
expect("worn, off season, at its worth", found > 250, true)
ME.links[2] = nil
test("10/02/2027")
local seen
for _, r in ipairs(G.Build("WARRIOR_ARMS", 13).rows) do for _, c in ipairs(r.candidates) do if c.item.id == 51808 then seen = c end end end
expect("worn is worth what the list says", math.floor(found), math.floor(seen.value))
expect("source", (G.SourceText(seen.src):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")),
	"Apothecary Hummel in Shadowfang Keep (Love is in the Air)  - about 1 in 5 runs  - until Monday 22nd February")
expect("tooltip", G.HolidayText(seen.src), "Love is in the Air is on now, until Monday 22nd February.")
ME.level = 79
expect("level 79", (eventItems(G.Build("WARRIOR_ARMS", 13))), 0)
print(bad == 0 and "all right" or bad .. " wrong")
os.exit(bad == 0 and 0 or 1)
