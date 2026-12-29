-- The Journal's Gear Guide tab: for your spec, every slot's way from what you wear to the best Classic has, a step at
-- a time, and where to go next for the most upgrades. Engine.lua works it all out; this draws it.
--
-- Your progression stage and the raids' entrances and bosses come from the Journal (EvilTactician's fork) and
-- mod-individual-progression, so a step for a raid you haven't opened shows as what's next, not as a goal.

local J = Journal
local G = JournalGearGuide

if not (J and J.RegisterTab and (J.API or 0) >= 1 and J.CreateInset and J.CreateScrollArea and J.CreatePool
		and G and G.Build) then return end

local rowName
local setShown = J.SetShown or function (f, shown) if shown then f:Show() else f:Hide() end end

local STAGE_QUEST = 66000
local MAX_STAGE = 18
local DIFFICULTY = { "|cff40ff40Easy|r", "|cffffd200Medium|r", "|cffff7f3fHard|r" }

-----------------------------------------
-- your progression stage: the realm's, or a later one the client already knows of

local completed, haveCompleted = {}, false

-- no realm answered the Journal's hello (its NO_SERVER): the lists go ahead with every stage open
local noServer = false

local function stage()
	if not J.Has(J.HELLO_PROGRESSION) then return MAX_STAGE end
	local s = J.state or MAX_STAGE
	if haveCompleted then
		for i = MAX_STAGE, 1, -1 do
			if completed[STAGE_QUEST + i] then
				if i > s then s = i end
				break
			end
		end
	end
	return s
end

-----------------------------------------
-- text

local enchantTooltip, glyphTooltip, professionTooltip, socketTooltip, ENCHANT_COLOURS, CAP_ICONS

local function itemName(t)
	local name, _, quality = GetItemInfo(t.id)
	if not name then J.QueryItem(t.id) end
	local _, _, _, hex = J.QualityColor(quality or t.quality)
	return (hex or "|cffffffff") .. (name or t.name) .. "|r"
end

local function runs(chance)
	if not chance or chance <= 0 then return "" end
	if chance >= 0.9 then return "always drops" end
	return "about 1 in " .. math.max(2, math.floor(1 / chance + 0.5)) .. (chance >= 0.5 and " kills" or " runs")
end

-- A source line's guidance after its "where": " - about 1 in 5 runs", greyed.
local function hint(text)
	return "  |cff9d9d9d- " .. text .. "|r"
end

-- An instance's name and what it is: "Scholomance (dungeon)", "Molten Core (raid)". Dungeon names are blue and
-- raid names purple, like loot; resume is the colour the text after the name goes back to.
local DUNGEON_COLOUR, RAID_COLOUR = "|cff0070dd", "|cffa335ee"
local function place(g, resume)
	if not g then return "" end
	local raid = G.IsRaid(g)
	-- a Wrath raid's size and mode: "Ulduar (25-player raid)", "Icecrown Citadel (10-player heroic raid)"
	if g.size then
		return RAID_COLOUR .. g.name:gsub(" %(.*%)$", "") .. (resume or "|r") .. " (" .. g.size .. "-player "
			.. (g.heroic and "heroic " or "") .. "raid)"
	end
	if g.heroic then
		return DUNGEON_COLOUR .. g.name:gsub(" %(Heroic%)$", "") .. (resume or "|r") .. " (heroic dungeon)"
	end
	return (raid and RAID_COLOUR or DUNGEON_COLOUR) .. g.name .. (resume or "|r") .. (raid and " (raid)" or " (dungeon)")
end

-- What a heroic dungeon needs: its key (and the reputation that buys it), or its quest.
local function heroicNeeds(g)
	if not (g and g.heroic) then return "" end
	local horde = (UnitFactionGroup and UnitFactionGroup("player")) == "Horde"
	local key = G.keyItems and G.keyItems[g.keys and g.keys[horde and 2 or 1] or 0]
	local t = ""
	if key then
		t = hint("needs the " .. key[1] .. " (" .. (G.STANDINGS[key[3]] or "?") .. " with " .. (G.FACTIONS[key[2]] or "a faction") .. ")")
	end
	if (g.quest or 0) > 0 then t = t .. hint(key and "and its attunement quest" or "needs its attunement quest") end
	return t
end

-- What something costs in Wrath's currencies (DataWotLK.lua's currencies): "40 Emblems of Heroism"
local function currencyText(cur)
	local out = {}
	for _, c in ipairs(cur or {}) do
		local name = G.currencies and G.currencies[c[1]] or "?"
		if c[2] > 1 then
			local first, rest = name:match("^(%S+) (of .*)$")
			name = first and (first .. "s " .. rest) or (name .. "s")
		end
		table.insert(out, (c[2] > 1 and (c[2] .. " ") or "") .. name)
	end
	return table.concat(out, " and ")
end
G.CurrencyText = currencyText

-- A vendor's or world boss's creature and zone (Data/DataTBC npcs); a vendor's name carries its title.
local function npcOf(who)
	return G.npcs and who and G.npcs[(who:gsub(" <.*>$", ""))]
end
local function zoneOf(who)
	local n = npcOf(who)
	return (n and n[2] ~= "") and (" in " .. n[2]) or ""
end

-- When the Darkmoon Faire is in town (where a Darkmoon deck is handed in): read from the in-game Calendar's holidays,
-- whose dates the realm sends. The Calendar only fills in the days of the month it shows, so this shows this month and
-- the next two for a moment and goes straight back to the month it was on. It marks the days the Faire is open (not
-- the days it's being built), and its holiday icon names where.
local FAIRE_PLACES = { Elwynn = "Elwynn Forest", Mulgore = "Mulgore", Terokkar = "Terokkar Forest" }
local WEEKDAYS = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" }
local MONTHS = { "January", "February", "March", "April", "May", "June", "July", "August", "September", "October",
	"November", "December" }
-- the realm sends the Calendar's dates when it's asked for them (once): calendarHeard when they've come
local calendarAsked, calendarHeard
local function askCalendar()
	if calendarAsked or not OpenCalendar then return end
	calendarAsked = GetTime()
	OpenCalendar()
end
-- today, or the date a game master is testing with (/gear test)
local pretend
local function today()
	if pretend then return pretend[2], pretend[1], pretend[3] end
	local _, month, day, year = CalendarGetDate()
	return month, day, year
end
local function faireOn(day)
	for i = 1, (CalendarGetNumDayEvents(0, day) or 0) do
		local _, _, _, calendarType, _, _, texture = CalendarGetDayEvent(0, day, i)
		local where = calendarType == "HOLIDAY" and type(texture) == "string" and texture:match("DarkmoonFaire(%a+)")
		if where then return FAIRE_PLACES[where] or where end
	end
end
-- "Sunday 6th December"
local function dayName(firstWeekday, d, m)
	local th = (d % 10 == 1 and d ~= 11) and "st" or (d % 10 == 2 and d ~= 12) and "nd"
		or (d % 10 == 3 and d ~= 13) and "rd" or "th"
	return WEEKDAYS[(firstWeekday + d - 2) % 7 + 1] .. " " .. d .. th .. " " .. MONTHS[m]
end
-- today, then the rest of this month and the next two: where it's in town first, from and until when
local function faireDates(month, day, year)
	local where, fromNow, from, last
	for n = 0, 2 do
		local m, y = (month + n - 1) % 12 + 1, year + math.floor((month + n - 1) / 12)
		CalendarSetAbsMonth(m, y)
		local _, _, numDays, firstWeekday = CalendarGetMonth(0)
		if not numDays then break end
		for d = (n == 0) and day or 1, numDays do
			local here = faireOn(d)
			if where then
				if here ~= where then return where, fromNow, from, last end
				last = dayName(firstWeekday, d, m)
			elseif here then
				where, fromNow, from = here, n == 0 and d == day, dayName(firstWeekday, d, m)
				last = from
			end
		end
	end
	return where, fromNow, from, last
end
function G.FaireText()
	local text = "The deck can only be handed in while the Darkmoon Faire is in town."
	local later = text .. " See the in-game Calendar for when it's next in town."
	if not (CalendarGetDate and CalendarGetMonth and CalendarSetAbsMonth and CalendarGetNumDayEvents
		and CalendarGetDayEvent) then
		return later
	end
	askCalendar()
	local month, day, year = today()
	local shownMonth, shownYear = CalendarGetMonth(0)
	if not (month and shownMonth) then return later end
	local ok, where, fromNow, from, last = pcall(faireDates, month, day, year)
	CalendarSetAbsMonth(shownMonth, shownYear)
	if not (ok and where) then return later end
	if fromNow then return text .. " It's in " .. where .. " now, until " .. last .. "." end
	return text .. " It's next in " .. where .. ", from " .. from .. "."
end

-- The yearly events with gear to get (G.HOLIDAYS), from the same Calendar: the ones on now, or starting within
-- SOON_DAYS: { [key] = { on, days (until it starts), from, last (its first day shown, its last) } }
local SOON_DAYS = 14
local function holidaysOn(day)
	local on = {}
	for i = 1, (CalendarGetNumDayEvents(0, day) or 0) do
		local title, _, _, calendarType, _, _, texture = CalendarGetDayEvent(0, day, i)
		if calendarType == "HOLIDAY" then
			local text = (tostring(texture or "") .. " " .. tostring(title or "")):lower()
			for key, h in pairs(G.HOLIDAYS) do
				if text:find(h.match, 1, true) then on[key] = true end
			end
		end
	end
	return on
end
local function holidayDates(month, day, year)
	local found, i = {}, 0
	for n = 0, 2 do
		local m, y = (month + n - 1) % 12 + 1, year + math.floor((month + n - 1) / 12)
		CalendarSetAbsMonth(m, y)
		local _, _, numDays, firstWeekday = CalendarGetMonth(0)
		if not numDays then break end
		for d = (n == 0) and day or 1, numDays do
			local on, going = holidaysOn(d), false
			for key in pairs(G.HOLIDAYS) do
				local f = found[key]
				if on[key] and not f and i <= SOON_DAYS then
					f = { on = i == 0, days = i, from = dayName(firstWeekday, d, m) }
					found[key] = f
				end
				if f and not f.over then
					if on[key] then f.last, going = dayName(firstWeekday, d, m), true else f.over = true end
				end
			end
			if i >= SOON_DAYS and not going then return found end
			i = i + 1
		end
	end
	return found
end
local holidays, holidaysOf, holidaysAt
function G.Holidays()
	if not (CalendarGetDate and CalendarGetMonth and CalendarSetAbsMonth and CalendarGetNumDayEvents
		and CalendarGetDayEvent) then
		return {}
	end
	askCalendar()
	local now = GetTime()
	-- (still on their way)
	if not calendarHeard and now - (calendarAsked or 0) < 5 then return holidays or {} end
	local month, day, year = today()
	local shownMonth, shownYear = CalendarGetMonth(0)
	if not (month and shownMonth) then return holidays or {} end
	-- kept for a minute, and while the Calendar is open (reading it changes the month it shows for a moment)
	local key = day .. "/" .. month .. "/" .. year
	if holidays and holidaysOf == key and (now - holidaysAt < 60 or (CalendarFrame and CalendarFrame:IsShown())) then
		return holidays
	end
	local ok, found = pcall(holidayDates, month, day, year)
	CalendarSetAbsMonth(shownMonth, shownYear)
	holidays, holidaysOf, holidaysAt = ok and found or {}, key, now
	return holidays
end
-- everything that counts them, again
local function holidaysAgain()
	holidays = nil
	G.MarkTipsDirty()
	if G.RefreshTab then G.RefreshTab() end
end
local calendarEvents = CreateFrame("Frame")
calendarEvents:RegisterEvent("CALENDAR_UPDATE_EVENT_LIST")
calendarEvents:SetScript("OnEvent", function ()
	if calendarAsked and not calendarHeard then
		calendarHeard = true
		holidaysAgain()
	end
end)
-- An event's dates, for its items' tooltips.
function G.HolidayText(src)
	local name, d = G.HOLIDAYS[src.holiday].name, src.dates
	if not d then return "Only during " .. name .. "." end
	if d.on then return name .. " is on now, until " .. d.last .. "." end
	return name .. " starts on " .. d.from .. (d.days == 1 and ", tomorrow," or (", in " .. d.days .. " days,"))
		.. " and lasts until " .. d.last .. "."
end

-- /gear test 10/02/2027: a game master's look at the events: everything that asks the Calendar what's on takes
-- that for today's date, until /gear test off or a reload. Whether you are one is the realm's answer to .account.
local function say(text) DEFAULT_CHAT_FRAME:AddMessage("|cffffd200Gear Guide:|r " .. text) end
local isGM, testDate, testAsked
local function accountLevel(msg) return type(msg) == "string" and tonumber(msg:match(": (%d+)%s*$")) or nil end
local function startTest(date)
	pretend = date
	holidaysAgain()
	say(date and string.format("taking %02d/%02d/%d for today's date. /gear test off, or a reload, ends it.", date[1], date[2], date[3])
		or "back to today's date.")
end
local gmCheck = CreateFrame("Frame")
gmCheck:SetScript("OnEvent", function (self, _, msg)
	local level = accountLevel(msg)
	if not level or not testDate then return end
	local date = testDate
	testDate = nil
	self:UnregisterEvent("CHAT_MSG_SYSTEM")
	isGM = level > 0
	if isGM then startTest(date) else say("/gear test is for game masters.") end
end)
-- (the realm's own lines aren't shown: the level, and a game master's e-mail address after it)
if ChatFrame_AddMessageEventFilter then
	ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", function (_, _, msg)
		return testAsked and GetTime() - testAsked < 3 and (accountLevel(msg) ~= nil or (type(msg) == "string" and msg:find("@", 1, true) ~= nil))
	end)
end
function G.TestDate(text)
	if text == "off" then return startTest(nil) end
	local d, m, y = text:match("^(%d%d?)/(%d%d?)/(%d%d%d%d)$")
	d, m, y = tonumber(d), tonumber(m), tonumber(y)
	if not d or d < 1 or d > 31 or m < 1 or m > 12 then
		return say("/gear test 10/02/2027 shows the list as on that date (day/month/year); /gear test off ends it.")
	end
	if isGM then return startTest({ d, m, y }) end
	testDate, testAsked = { d, m, y }, GetTime()
	gmCheck:RegisterEvent("CHAT_MSG_SYSTEM")
	SendChatMessage(".account", "SAY")
end

-- How to get it, in one line.
-- (short: a profession's own enchant, where the line under it says who can use it)
function G.SourceText(src, short)
	local g = src.inst and G.instances[src.inst]
	if src.kind == "D" or src.kind == "C" then
		-- a boss to know about first (summoned, or one of several that take turns): its tag
		local note = G.sourceNotes and G.sourceNotes[src.who]
		-- Wrath's: a hard mode's (or a big ask's) loot, and the emblems a token's item costs as well
		local extra = (src.hard and hint("hard mode") or "") .. (src.cur and hint("plus " .. currencyText(src.cur)) or "")
		return src.who .. " in " .. place(g) .. hint(runs(src.chance)) .. heroicNeeds(g) .. extra .. (note and hint(note[1]) or "")
	elseif src.kind == "Q" and src.faire then
		-- a Darkmoon deck (The Burning Crusade's): its quest starts from the deck
		local suit = src.who:match("^Darkmoon (%a+) Deck$")
		return "Quest: " .. src.who .. hint("hand the deck in at the Darkmoon Faire")
			.. hint("combine the eight " .. (suit and (suit .. " ") or "") .. "cards: Aces drop from dungeon bosses, "
				.. "the rest from Outland's mobs, or buy them at the Auction House")
	elseif src.kind == "Q" then
		local t = (src.chain or 1) > 1 and ("Quest chain starting with " .. src.startName) or ("Quest: " .. src.who)
		if src.bg then
			t = t .. hint("in Alterac Valley |cff9d9d9d(battleground)|r")
		elseif src.trainer then
			t = t .. hint("from your class trainer")
		elseif (src.givers or 1) > 1 and not g then
			t = t .. hint("from several quest givers")
		elseif (src.givers or 1) == 0 and not g then
			t = t .. hint("starts from an item")
		end
		if (src.rep or 0) > 0 then
			t = t .. hint("needs " .. (G.STANDINGS[src.rank] or "?") .. " with " .. (G.FACTIONS[src.rep] or "a faction"))
		end
		if g and G.IsRaid(g) then return t .. hint("needs an item from " .. place(g, "|cff9d9d9d")) end
		if g then return t .. hint(place(g, "|cff9d9d9d")) end
		return t
	elseif src.kind == "W" then
		local function oneIn(c) return "about 1 in " .. math.max(2, math.floor(1 / c + 0.5)) .. " kills" end
		local t
		if src.chance > 0 then
			t = "World drop from level " .. src.lo .. (src.hi > src.lo and ("-" .. src.hi) or "") .. " mobs"
				.. hint(oneIn(src.chance))
			if src.rare then t = t .. hint("or from a rare spawn: " .. src.rare .. ", " .. oneIn(src.rareChance)) end
		else
			t = "World drop from a rare spawn: " .. src.rare .. hint(oneIn(src.rareChance))
		end
		if src.boe then t = t .. hint("or buy it at the Auction House") end
		return t
	elseif src.kind == "B" then
		return src.who .. " in " .. (src.zone or "?") .. " |cff9d9d9d(world boss, " .. ((G.player and (G.player.phase or 0) >= 1) and 25 or 40) .. " players)|r"
			.. hint("about 1 in " .. math.max(2, math.floor(1 / src.chance + 0.5)) .. " kills")
	elseif src.kind == "E" then
		-- a yearly event's boss, or the bag for the day's first win over it
		local h = G.HOLIDAYS[src.holiday]
		local till = (src.dates and src.dates.on) and hint("until " .. src.dates.last) or ""
		if src.bag then
			return src.bag .. " |cff9d9d9d(" .. h.name .. ")|r" .. hint("the Dungeon Finder's reward for your first win over " .. src.who
				.. " each day") .. hint(runs(src.chance):gsub(" runs$", "")) .. till
		end
		return src.who:gsub("^the ", "The ") .. " in " .. DUNGEON_COLOUR .. h.place .. "|r |cff9d9d9d(" .. h.name .. ")|r" .. hint(runs(src.chance)) .. till
	elseif src.kind == "T" then
		local t = "Trash in " .. place(g) .. hint("about 1 in " .. math.max(2, math.floor(1 / src.chance + 0.5)) .. " kills")
		if src.boe then t = t .. hint("or buy it at the Auction House") end
		return t
	elseif src.kind == "P" then
		local t = "Sold by " .. src.who .. zoneOf(src.who)
		if (src.honor or 0) > 0 then t = t .. hint(src.honor .. " honor") end
		if (src.arena or 0) > 0 then t = t .. hint(src.arena .. " arena points") end
		if (src.rating or 0) > 0 then t = t .. hint("personal arena rating " .. src.rating) end
		if (src.prank or 0) > 0 then
			local side = G.P and G.P.faction == "Horde" and "Horde" or ((UnitFactionGroup and UnitFactionGroup("player")) == "Horde" and "Horde" or "Alliance")
			local names = G.PVP_RANKS[side]
			local mine = G.PvPRank()
			t = t .. hint("PvP rank " .. (src.prank - 4) .. " (" .. (names[src.prank - 4] or "?") .. ")"
				.. ((mine >= src.prank and ", you have it") or (mine >= 5 and (", you're rank " .. (mine - 4))) or ", you have no rank yet"))
		end
		if (src.rep or 0) > 0 then
			t = t .. hint((G.STANDINGS[src.rank] or "?") .. " with " .. (G.FACTIONS[src.rep] or "a faction"))
		end
		return t
	elseif src.kind == "V" then
		local t = "Sold by " .. src.who .. zoneOf(src.who)
		if (src.rep or 0) > 0 then
			t = t .. hint((G.STANDINGS[src.rank] or "?") .. " with " .. (G.FACTIONS[src.rep] or "a faction"))
		end
		if (src.badges or 0) > 0 then t = t .. hint(src.badges .. " Badges of Justice") end
		if src.cur then t = t .. hint(currencyText(src.cur)) end
		if (src.price or 0) > 0 and J.Money then t = t .. "  " .. J.Money(src.price) end
		return t
	elseif src.kind == "X" then
		-- (a discovery any skill can make has no number to show)
		local t = src.who .. ((src.rank or 0) > 0 and (" (" .. src.rank .. ")") or "")
		if src.where then t = t .. hint(src.where) end
		if src.bop then t = t .. hint(short and "binds on pickup" or "binds on pickup: you make it yourself") end
		return t
	end
	return ""
end

-- The world map opened on the zone a place is in, found in the Journal's answer ("... in Shattrath City").
local function openMapAt(where)
	if not (where and WorldMapFrame and GetMapContinents and GetMapZones and SetMapZoom) then return end
	local best, bc, bz = 0
	for c = 1, select("#", GetMapContinents()) do
		for z, name in ipairs({ GetMapZones(c) }) do
			if #name > best and where:find(name, 1, true) then best, bc, bz = #name, c, z end
		end
	end
	if not bc then return end
	if not WorldMapFrame:IsShown() then ShowUIPanel(WorldMapFrame) end
	SetMapZoom(bc, bz)
end

-- Gear Guide's flag on the world map, for the vendor or world boss last clicked: shown while the map shows its
-- zone, at its spot (Data/DataTBC npcs: x, y across that zone's map).
local flag
local function zoneShown()
	local c, z = GetCurrentMapContinent and GetCurrentMapContinent(), GetCurrentMapZone and GetCurrentMapZone()
	if not (c and z and c > 0 and z > 0) then return nil end
	return (select(z, GetMapZones(c)))
end
local function placeFlag()
	if not flag then return end
	local here = WorldMapFrame and WorldMapFrame:IsShown() and zoneShown()
	if here and here == flag.zone then
		local w, h = WorldMapDetailFrame:GetWidth(), WorldMapDetailFrame:GetHeight()
		flag:ClearAllPoints()
		flag:SetPoint("BOTTOM", WorldMapDetailFrame, "TOPLEFT", flag.x * w, -flag.y * h)
		flag:Show()
	else
		flag:Hide()
	end
end
local function showFlag(n, name)
	if not (WorldMapButton and WorldMapDetailFrame) then return end
	if not flag then
		flag = CreateFrame("Frame", nil, WorldMapButton)
		flag:SetSize(22, 22)
		flag:SetFrameLevel(WorldMapButton:GetFrameLevel() + 20)
		flag.tex = flag:CreateTexture(nil, "OVERLAY")
		flag.tex:SetAllPoints(flag)
		flag.tex:SetTexture("Interface\\WorldStateFrame\\HordeFlag")
		flag:EnableMouse(true)
		flag:SetScript("OnEnter", function (self)
			local tip = WorldMapTooltip or GameTooltip
			tip:SetOwner(self, "ANCHOR_RIGHT")
			tip:SetText(self.name, 1, 1, 1)
			tip:AddLine("Flagged by Gear Guide", 0.6, 0.6, 0.6)
			tip:Show()
		end)
		flag:SetScript("OnLeave", function () (WorldMapTooltip or GameTooltip):Hide() end)
		local events = CreateFrame("Frame")
		events:RegisterEvent("WORLD_MAP_UPDATE")
		events:SetScript("OnEvent", placeFlag)
		WorldMapFrame:HookScript("OnShow", placeFlag)
	end
	flag.zone, flag.name, flag.x, flag.y = n[2], name, n[3], n[4]
	placeFlag()
end

-- A vendor or world boss: the world map opened on their zone, with a flag where they stand. In an instance (no
-- map of its own here), just where they are.
local function flagNpc(who)
	local n = npcOf(who)
	if not n or n[2] == "" then return false end
	local name = who:gsub(" <.*>$", "")
	if (n[3] or 0) == 0 and (n[4] or 0) == 0 then
		DEFAULT_CHAT_FRAME:AddMessage("|cffffd200Gear Guide:|r " .. name .. " is in " .. n[2] .. ".")
		return true
	end
	DEFAULT_CHAT_FRAME:AddMessage(string.format("|cffffd200Gear Guide:|r %s is in %s (%d, %d), flagged on your map.",
		name, n[2], n[3] * 100 + 0.5, n[4] * 100 + 0.5))
	openMapAt(n[2])
	showFlag(n, name)
	return true
end

local function gainText(c, owned)
	if owned <= 0 then return "|cff40ff40new|r" end
	local pct = math.floor((c.value / owned - 1) * 100 + 0.5)
	-- (past +300% the number says nothing: what you wear barely counts for your spec)
	if pct > 300 then return "|cff40ff40Major upgrade|r" end
	return "|cff40ff40+" .. math.max(1, pct) .. "%|r"
end

-----------------------------------------
-- opening a step's source in the Journal

-- The Journal can open a quest in its Quests tab (Journal.API 2, on a realm with the Quests tab).
local function canOpenQuest()
	return (J.API or 0) >= 2 and J.OpenQuest and J.Has(J.HELLO_QUESTS)
end

-- What clicking a step does, for its tooltip; nil when it does nothing.
local function clickText(c)
	local src = c.src
	local g = src.inst and G.instances[src.inst]
	if src.kind == "Q" and canOpenQuest() then
		return "Click to open the quest in the Journal."
	elseif (src.kind == "D" or src.kind == "C") and g then
		return "Click to open " .. src.who:gsub(",.*", "") .. "'s loot in the Journal."
	elseif src.kind == "Q" and g then
		return "Click to open " .. g.name .. "'s quests in the Journal."
	elseif src.kind == "Q" and (src.givers or 1) ~= 1 then
		return nil
	elseif src.kind == "Q" and J.Has(J.HELLO_MAP_PINS) and J.ShowOnMap then
		return "Click to mark where the quest starts on your map."
	elseif (src.kind == "V" or src.kind == "P" or src.kind == "B") and npcOf(src.who) then
		return "Click to flag " .. src.who:gsub(" <.*>$", "") .. " on your map."
	end
	return nil
end

local openSource

-- A quest opens in the Journal's Quests tab; when the tab doesn't list it, or the realm can't open
-- quests, the click does what it did before (the instance's quests, or the chain's start on the map).
local function openQuest(c)
	return canOpenQuest() and J.OpenQuest(c.src.quest, function (shown)
		if not shown then openSource(c, true) end
	end)
end

function openSource(c, notInQuestsTab)
	local src = c.src
	local g = src.inst and G.instances[src.inst]
	if src.kind == "Q" and not notInQuestsTab and openQuest(c) then return end
	if src.kind == "Q" and not g then
		-- One giver can be marked; with several (a trainer in every city) the Journal can't pick yours.
		if (src.givers or 1) == 1 and J.Has(J.HELLO_MAP_PINS) and J.ShowOnMap then
			DEFAULT_CHAT_FRAME:AddMessage("|cffffd200Gear Guide:|r marked where " .. ((src.chain or 1) > 1 and "the quest chain" or "the quest")
				.. " |cffffffff" .. src.startName .. "|r starts on your map.")
			J.ShowOnMap("Q", src.start or src.quest)
		end
		return
	end
	if (src.kind == "V" or src.kind == "P" or src.kind == "B") and flagNpc(src.who) then return end
	if not g then return end
	local function open(extra)
		if g.journalId then J.OpenInstance(g.journalId, extra) end
	end
	if src.kind == "Q" then
		open({ tab = "quests" })
	elseif J.Search then
		-- The Journal's own loot search knows the boss; without it, the instance's loot.
		local name = GetItemInfo(c.item.id) or c.item.name
		J.Search(name, function (results)
			for _, r in ipairs(results or {}) do
				if r.kind == "L" and r.item == c.item.id then
					J.OpenInstance(r.instance, { boss = r.boss, variant = r.variant, tab = "loot" })
					return
				end
			end
			open({ tab = "loot" })
		end)
	else
		open({ tab = "loot" })
	end
end

-----------------------------------------
-- the tab

local function build(panel)
	JournalGearGuideCharDB = JournalGearGuideCharDB or {}
	local db = JournalGearGuideCharDB
	local view

	local status = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	status:SetPoint("CENTER", panel, "CENTER", 0, 20)
	status:SetWidth(540)
	local statusSub = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	statusSub:SetPoint("TOP", status, "BOTTOM", 0, -10)
	statusSub:SetWidth(540)

	local body = CreateFrame("Frame", nil, panel)
	body:SetAllPoints(panel)

	-- top: the list's title, whose talents it's for, and the choice of list

	-- The title reads "Gear Guide: <spec> <class>  <role>" (the window's title names the expansion). The spec is a button: click it for any of your
	-- class's lists (a gold arrow after it says so), the one your talents pick marked.
	local title = body:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	title:SetPoint("TOPLEFT", body, "TOPLEFT", 8, -8)
	title:SetJustifyH("LEFT")
	title:SetText("Gear Guide:")
	local specButton = CreateFrame("Button", nil, body)
	specButton:SetHeight(20)
	specButton:SetPoint("LEFT", title, "RIGHT", 5, 0)
	specButton.text = specButton:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	specButton.text:SetPoint("LEFT", specButton, "LEFT", 0, 0)
	specButton.arrow = specButton:CreateTexture(nil, "OVERLAY")
	specButton.arrow:SetSize(14, 14)
	specButton.arrow:SetPoint("LEFT", specButton.text, "RIGHT", 2, -1)
	specButton.arrow:SetTexture("Interface\\Buttons\\Arrow-Down-Up")
	local specGlow = specButton:CreateTexture(nil, "HIGHLIGHT")
	specGlow:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
	specGlow:SetBlendMode("ADD")
	specGlow:SetVertexColor(1, 0.82, 0, 0.35)
	specGlow:SetAllPoints(specButton)
	local titleTail = body:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
	titleTail:SetJustifyH("LEFT")
	-- what each role's called on the title
	local ROLE_LABEL = { ["Melee damage"] = "Melee DPS", ["Spell damage"] = "Ranged DPS", ["Ranged damage"] = "Ranged DPS" }
	-- roles that share a tree (Feral cat and bear), and a list whose name says more than the tree's: their own names
	local function sharedRole(k)
		if G.OWN_NAME[k] then return true end
		for from, swap in pairs(G.ROLE_TALENT or {}) do
			if k == from or k == swap[2] then return true end
		end
		return false
	end
	local note = body:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	note:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
	note:SetPoint("RIGHT", body, "RIGHT", -230, 0)
	note:SetJustifyH("LEFT")
	note:SetTextColor(0.8, 0.8, 0.8)

	local render
	-- every list for your class: each talent tree by name, and a role that shares one (Feral bear) after it
	local function specChoices()
		local _, class = UnitClass("player")
		local active = GetActiveTalentGroup and GetActiveTalentGroup() or 1
		local mine, _, mineTree = G.TalentProfile(active)
		local out = {}
		for i, k in ipairs(G.Trees(class) or {}) do
			local tabName = GetTalentTabInfo(i)
			local swap = G.ROLE_TALENT[k]
			table.insert(out, { label = sharedRole(k) and G.profiles[k].name or tabName, value = "tree:" .. i,
				mine = (i == mineTree and mine == k) })
			if swap then
				table.insert(out, { label = G.profiles[swap[2]].name, value = swap[2],
					mine = (i == mineTree and mine == swap[2]) })
			end
		end
		return out
	end
	local specMenu = CreateFrame("Frame", "JournalGearGuideSpecMenu", UIParent, "UIDropDownMenuTemplate")
	local function openSpecMenu(self)
		local list = { { text = "Show the list for", isTitle = true, notCheckable = true } }
		local current = db.choice or "active"
		local function add(text, value)
			table.insert(list, { text = text, checked = current == value, func = function ()
				db.choice = value
				G.MarkTipsDirty()
				CloseDropDownMenus()
				render()
			end })
		end
		for _, c in ipairs(specChoices()) do
			if c.mine then
				add(c.label .. "  |cff9d9d9d(your talents)|r", "active")
			else
				add(c.label, c.value)
			end
		end
		if (GetNumTalentGroups and GetNumTalentGroups() or 1) > 1 then
			local active = GetActiveTalentGroup and GetActiveTalentGroup() or 1
			local _, otree = G.TalentProfile(active == 1 and 2 or 1)
			add("My other talents (" .. (otree or "none yet") .. ")", "other")
		end
		EasyMenu(list, specMenu, self, 0, 0, "MENU")
	end
	specButton:SetScript("OnClick", function (self)
		if self.choices then openSpecMenu(self) end
	end)
	specButton:SetScript("OnEnter", function (self)
		if not self.choices then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
		GameTooltip:AddLine("Click to see another list for your class.", 1, 1, 1, true)
		GameTooltip:Show()
	end)
	specButton:SetScript("OnLeave", function () GameTooltip:Hide() end)

	-- A level 80 talent build for the list's spec, saved to DragonUI's talent builds: only with a DragonUI that
	-- offers other addons a way to save one (DragonUI.API.SaveTalentBuild).
	local function dragonAPI()
		local api = _G.DragonUI and _G.DragonUI.API
		if type(api) == "table" and type(api.SaveTalentBuild) == "function" then return api end
		return nil
	end
	-- the build's ranks by DragonUI's talent order (the client's): { [tree] = { [talent index] = rank } }
	local function buildRanks(b)
		local ranks = {}
		for tab, list in ipairs(b.ranks) do
			local at = {}
			for i = 1, (GetNumTalents(tab) or 0) do
				local _, _, tier, column = GetTalentInfo(tab, i)
				if tier then at[tier .. ":" .. column] = i end
			end
			ranks[tab] = {}
			for _, x in ipairs(list) do
				local i = at[x[1] .. ":" .. x[2]]
				if not i then return nil end
				ranks[tab][i] = x[3]
			end
		end
		return ranks
	end
	local function talentSaved(b)
		local api, ranks = dragonAPI(), buildRanks(b)
		return api and ranks and type(api.HasTalentBuild) == "function" and api.HasTalentBuild(b.class, b.name, ranks)
	end
	-- one book per build: most lists have one, a few a second (Fire mage: Torment the Weak and Frostfire Bolt)
	local function newTalentButton(icon)
		local talentButton = CreateFrame("Button", nil, body)
		talentButton:SetSize(20, 20)
		talentButton.icon = talentButton:CreateTexture(nil, "ARTWORK")
		talentButton.icon:SetAllPoints(talentButton)
		talentButton.icon:SetTexture(icon)
		talentButton:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
		talentButton:SetScript("OnEnter", function (self)
			local b = self.build
			if not b then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:AddLine("Talent build: " .. b.name)
			if talentSaved(b) then
				GameTooltip:AddLine("Already in DragonUI's talent builds.", 0.25, 1, 0.25, true)
			else
				GameTooltip:AddLine("Click to save this level 80 build to DragonUI's talent builds, where you can "
					.. "follow it as a plan. Below level 80, spend your points along it as far as they go.", 1, 1, 1, true)
			end
			GameTooltip:AddLine("From Warcraft Tavern's guide for the spec.", 0.6, 0.6, 0.6, true)
			GameTooltip:Show()
		end)
		talentButton:SetScript("OnLeave", function () GameTooltip:Hide() end)
		talentButton:SetScript("OnClick", function (self)
			local b, api = self.build, dragonAPI()
			if not b or not api then return end
			local ranks = buildRanks(b)
			local tag = "|cffffd100Gear Guide:|r "
			if not ranks then
				DEFAULT_CHAT_FRAME:AddMessage(tag .. "this build doesn't fit your talent trees, so it wasn't saved.")
				return
			end
			local result, err = api.SaveTalentBuild(b.class, b.name, ranks, 80)
			if result == "exists" then
				DEFAULT_CHAT_FRAME:AddMessage(tag .. b.name .. " is already in DragonUI's talent builds.")
			elseif result then
				DEFAULT_CHAT_FRAME:AddMessage(tag .. "Saved " .. b.name .. " to DragonUI's talent builds.")
			else
				DEFAULT_CHAT_FRAME:AddMessage(tag .. "DragonUI didn't save the build" .. (err and (": " .. err) or "") .. ".")
			end
			if GameTooltip:IsOwned(self) then self:GetScript("OnEnter")(self) end
			self.icon:SetDesaturated(talentSaved(b) and true or false)
		end)
		return talentButton
	end
	local talentButtons = { newTalentButton("Interface\\Icons\\INV_Misc_Book_11"),
		newTalentButton("Interface\\Icons\\INV_Misc_Book_09") }

	-- Hunter pets: Warcraft Tavern's Ferocity build for the pet out (20 points with Beast Mastery's last talent, 16
	-- without), saved to DragonUI's pet builds where DragonUI offers that (DragonUI.API.version 2).
	local function dragonPetAPI()
		local api = dragonAPI()
		if api and (tonumber(api.version) or 0) >= 2 and type(api.SavePetTalentBuild) == "function" then return api end
		return nil
	end
	-- the pet's tree from its background art, the same in every client language: "Ferocity", "Tenacity", "Cunning"
	local function petTree()
		if not UnitExists("pet") or (GetNumTalentTabs(false, true) or 0) < 1 then return nil end
		local _, _, _, art = GetTalentTabInfo(1, false, true)
		return type(art) == "string" and art:match("^HunterPet(%a+)$") or nil
	end
	-- the build's talents in English, by tier and column, when no Ferocity pet is out to name them
	local PET_TALENT_NAMES = { ["1:1"] = "Cobra Reflexes", ["1:2"] = "Dash (Dive for a flying pet)",
		["2:2"] = "Bloodthirsty", ["2:3"] = "Spiked Collar", ["2:4"] = "Boar's Speed", ["3:1"] = "Culling the Herd",
		["4:3"] = "Spider's Bite", ["5:1"] = "Rabid", ["5:3"] = "Call of the Wild", ["6:1"] = "Shark Attack",
		["6:3"] = "Wild Hunt" }
	local function petBuild(v)
		local points = v.profileKey == "HUNTER_BM" and 20 or 16
		local cells = G.petBuilds and G.petBuilds[points]
		if not cells then return nil end
		local family = UnitExists("pet") and UnitCreatureFamily and UnitCreatureFamily("pet") or nil
		local extra = points == 20 and "Beast Mastery" or nil
		local inside = family and (extra and (family .. ", " .. extra) or family) or extra
		return { points = points, cells = cells, tree = "Ferocity",
			name = "Gear Guide: Ferocity" .. (inside and (" (" .. inside .. ")") or "") }
	end
	-- the pet's Ferocity talents by tier and column: { ["tier:column"] = { id, name } }; nil for another tree
	local function petCells()
		if petTree() ~= "Ferocity" then return nil end
		local at = {}
		for i = 1, (GetNumTalents(1, false, true) or 0) do
			local name, _, tier, column = GetTalentInfo(1, i, false, true)
			local link = GetTalentLink(1, i, false, true)
			local id = link and tonumber(link:match("Htalent:(%d+)"))
			if tier and id then at[tier .. ":" .. column] = { id, name } end
		end
		return at
	end
	-- the build by the pet's own talent ids: { [id] = rank }; nil without a Ferocity pet out
	local function petTalents(b)
		local at = petCells()
		if not (at and b) then return nil end
		local out = {}
		for _, x in ipairs(b.cells) do
			local cell = at[x[1] .. ":" .. x[2]]
			if not cell then return nil end
			out[cell[1]] = x[3]
		end
		return out
	end
	local function petHasBuild(b)
		local at = petCells()
		if not at then return false end
		local want, got = {}, 0
		for _, x in ipairs(b.cells) do
			local cell = at[x[1] .. ":" .. x[2]]
			if not cell then return false end
			want[cell[1]] = x[3]
		end
		for i = 1, (GetNumTalents(1, false, true) or 0) do
			local _, _, _, _, rank = GetTalentInfo(1, i, false, true)
			local link = GetTalentLink(1, i, false, true)
			local id = link and tonumber(link:match("Htalent:(%d+)"))
			if id and (rank or 0) ~= (want[id] or 0) then return false end
		end
		return true
	end
	local function petSaved(b)
		local api, talents = dragonPetAPI(), petTalents(b)
		return api and talents and type(api.HasPetTalentBuild) == "function" and api.HasPetTalentBuild(b.tree, b.name, talents)
	end
	local function savePetBuild(b)
		local api, tag = dragonPetAPI(), "|cffffd100Gear Guide:|r "
		if not (api and b) then return end
		local talents = petTalents(b)
		if not talents then
			DEFAULT_CHAT_FRAME:AddMessage(tag .. "call a Ferocity pet (a wolf, say) to save its build.")
			return
		end
		local result, err = api.SavePetTalentBuild(b.tree, b.name, talents)
		if result == "exists" then
			DEFAULT_CHAT_FRAME:AddMessage(tag .. b.name .. " is already in DragonUI's pet builds.")
		elseif result then
			DEFAULT_CHAT_FRAME:AddMessage(tag .. "Saved " .. b.name .. " to DragonUI's pet builds.")
		else
			DEFAULT_CHAT_FRAME:AddMessage(tag .. "DragonUI didn't save the build" .. (err and (": " .. err) or "") .. ".")
		end
		if render then render() end
	end
	local function petBuildTip(owner, b)
		GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
		GameTooltip:AddLine("Pet talent build: " .. b.name)
		if not petCells() then
			GameTooltip:AddLine("Call a Ferocity pet (a wolf, say) to save its build: it's saved for that pet's talents.",
				1, 0.4, 0.4, true)
		elseif petSaved(b) then
			GameTooltip:AddLine("Already in DragonUI's pet builds.", 0.25, 1, 0.25, true)
		else
			GameTooltip:AddLine("Click to save this build to DragonUI's pet builds, then load it onto your pet from "
				.. "the pet's talent page.", 1, 1, 1, true)
		end
		GameTooltip:AddLine("From Warcraft Tavern's guide for the spec.", 0.6, 0.6, 0.6, true)
		GameTooltip:Show()
	end
	local petButton = CreateFrame("Button", nil, body)
	petButton:SetSize(20, 20)
	petButton.icon = petButton:CreateTexture(nil, "ARTWORK")
	petButton.icon:SetAllPoints(petButton)
	petButton.icon:SetTexture("Interface\\Icons\\Ability_Hunter_BeastTraining")
	petButton:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	petButton:SetScript("OnEnter", function (self) if self.build then petBuildTip(self, self.build) end end)
	petButton:SetScript("OnLeave", function () GameTooltip:Hide() end)
	petButton:SetScript("OnClick", function (self) savePetBuild(self.build) end)
	petButton:Hide()

	-- The Pet section's rows (a Hunter's lists): your pet's level and happiness, its talents (Wrath: the build),
	-- which pet to have, and where to tame one near your level. The realm runs Wrath's pet rules everywhere.
	local HAPPINESS = { "|cffff6060Unhappy: 25% less damage|r", "|cffffd200Content|r", "|cff40ff40Happy: 25% more damage|r" }
	local PET_FOOD = { [1] = "Kibler's Bits", [2] = "Spiced Mammoth Treats" }
	local function wolfText(list, most)
		local out = {}
		for k = #list, math.max(1, #list - most + 1), -1 do
			local w = list[k]
			table.insert(out, string.format("%s |cff9d9d9d(%s)|r, %s", w[1], w[2] == w[3] and w[2] or (w[2] .. "-" .. w[3]), w[4]))
		end
		return table.concat(out, ";  ")
	end
	local function petRows(v)
		local rows, wrath, level = {}, v.phase == 2, UnitLevel("player")
		local has = UnitExists("pet") and true or false
		local tree = petTree()
		local family = has and UnitCreatureFamily and UnitCreatureFamily("pet") or nil
		local todo = 0
		-- your pet
		local r = { num = "Yours", icon = "Interface\\Icons\\Ability_Hunter_BeastCall" }
		if has then
			local pl = UnitLevel("pet") or 0
			local kind = {}
			if family and family ~= UnitName("pet") then table.insert(kind, family) end
			if tree then table.insert(kind, tree) end
			r.portrait = true
			r.name = "|cffffffff" .. (UnitName("pet") or "?") .. "|r" .. (#kind > 0 and ("  |cff9d9d9d(" .. table.concat(kind, ", ") .. ")|r") or "")
			local food = PET_FOOD[v.phase or 0]
			r.source = "Happy pets do 25% more damage and unhappy ones 25% less: feed it to keep it happy"
				.. (food and (" (" .. food .. " add a buff too).") or ".")
			if pl >= level then
				r.state = "|cff40ff40Level " .. pl .. "|r"
			else
				r.state = "|cffff9933" .. (level - pl) .. (level - pl == 1 and " level" or " levels") .. " below you|r"
				todo = todo + 1
			end
			local happy = GetPetHappiness and GetPetHappiness()
			r.how = happy and HAPPINESS[happy] or ""
			if happy and happy < 3 then todo = todo + 1 end
			r.tip = { "Your pet", "A pet below your level gains experience as you do, faster the further behind it is.",
				"Happiness: happy pets do 25% more damage, content ones normal damage, unhappy ones 25% less. Feeding raises it." }
		else
			r.name = "|cffffffffNo pet out|r"
			r.source = "Call your pet to see its level, happiness and talents here."
			r.state = "|cff9d9d9dNo pet|r"
			r.tip = { "Your pet", "Call your pet to see its level, happiness and talents here." }
		end
		table.insert(rows, r)
		-- its talents
		local t = { num = "Talents", icon = "Interface\\Icons\\Ability_Hunter_BeastTraining" }
		local applied = false
		local unspent = has and GetUnspentTalentPoints and GetUnspentTalentPoints(false, true) or 0
		if wrath then
			local b = petBuild(v)
			local at = petCells() or {}
			local parts = {}
			for _, x in ipairs(b and b.cells or {}) do
				local key = x[1] .. ":" .. x[2]
				table.insert(parts, ((at[key] and at[key][2]) or PET_TALENT_NAMES[key] or "?") .. " " .. x[3])
			end
			t.name = "|cffffffffFerocity, " .. (b and b.points or 16) .. " points|r"
			t.source = table.concat(parts, ", ")
			t.tip = { "Pet talents", "Warcraft Tavern's Ferocity build: "
				.. (b and b.points == 20 and "20 points, with Beast Mastery's last talent (it gives your pet 4 more)."
					or "16 points, a pet's at level 80 (Beast Mastery's last talent gives 4 more)."),
				"A pet gets its first talent point at level 20 and another every 4 levels." }
			if b and dragonPetAPI() then
				table.insert(t.tip, "The pet book by the title saves it to DragonUI's pet builds (with a Ferocity pet out): "
					.. "load it onto your pet from its talent page.")
			end
			applied = has and b and petHasBuild(b)
		else
			t.name = "|cffffffffPet talents|r"
			t.source = "Your pet gets a talent point at level 20 and another every 4 levels: spend them on its talent page."
			t.tip = { "Pet talents", "Your pet gets a talent point at level 20 and another every 4 levels.",
				"A Ferocity pet's damage talents first: Cobra Reflexes, Spiked Collar, then Culling the Herd and Spider's Bite." }
		end
		if has then
			if unspent > 0 then
				t.state = "|cffff9933" .. unspent .. " to spend|r"
				todo = todo + 1
			elseif applied then
				t.state = "|cff40ff40Applied|r"
			elseif (UnitLevel("pet") or 0) >= 20 then
				t.state = "|cff40ff40All spent|r"
			else
				t.state = "|cff9d9d9dFrom pet level 20|r"
			end
		end
		table.insert(rows, t)
		-- which pet
		local p = { num = "Pick", icon = "Interface\\Icons\\Ability_Hunter_Pet_Wolf" }
		if wrath then
			p.name = "|cffffffffA wolf|r"
			p.source = "Its Furious Howl gives you and your group more attack power: every spec's pick."
			p.tip = { "Which pet", "A wolf: its Furious Howl gives you and your group more attack power, so it's every spec's pick." }
			if v.profileKey == "HUNTER_BM" then
				p.source = p.source .. " Or a spirit beast: about the same damage, without Furious Howl."
				table.insert(p.tip, "Beast Mastery can tame exotic pets: a spirit beast does about as much damage, but has no Furious Howl.")
			end
			p.good = family == "Wolf" or (v.profileKey == "HUNTER_BM" and family == "Spirit Beast")
		else
			p.name = "|cffffffffA wolf or a cat|r"
			p.source = "Ferocity pets do the most damage while you level; a Tenacity pet (a bear, say) takes hits better when you solo hard fights."
			p.tip = { "Which pet", "A Ferocity pet (a wolf or a cat) does the most damage while you level.",
				"A Tenacity pet (a bear, say) takes hits better when you solo hard fights." }
			p.good = tree == "Ferocity"
		end
		if has then p.state = p.good and "|cff40ff40Yours is one|r" or "|cffff9933Yours isn't|r" end
		table.insert(rows, p)
		-- where to tame one: wolves near your level (a pet can't be above yours), the rares, the spirit beasts
		local near, rare, spirit = {}, {}, {}
		for _, w in ipairs(G.petWolves or {}) do
			if w[2] <= level then
				if w[5] == "spirit" then table.insert(spirit, w)
				elseif w[5] == "rare" then table.insert(rare, w)
				elseif w[3] >= level - 12 then table.insert(near, w) end
			end
		end
		if #near > 0 then
			table.insert(rows, { num = "Tame", icon = "Interface\\Icons\\Ability_Hunter_BeastTaming",
				name = "|cffffffffWolves near your level|r", source = wolfText(near, 6),
				tip = { "Wolves near your level", "Tame one at or below your level: it levels up with you from there." } })
		end
		if #rare > 0 then
			table.insert(rows, { num = "Rare", icon = "Interface\\Icons\\Ability_Hunter_BeastTaming",
				name = "|cffffffffRare wolves|r", source = wolfText(rare, #rare),
				tip = { "Rare wolves", "Rare wolves with a look of their own: the same Furious Howl as any wolf." } })
		end
		if wrath and v.profileKey == "HUNTER_BM" and #spirit > 0 then
			table.insert(rows, { num = "Exotic", icon = "Interface\\Icons\\Ability_Druid_PrimalPrecision",
				name = "|cffffffffSpirit beasts|r", source = wolfText(spirit, #spirit),
				tip = { "Spirit beasts", "Rare spirit beasts of Northrend: Beast Mastery's exotic pets. They roam, and others hunt them too." } })
		end
		return rows, todo
	end

	-- consumables: a row of icons at the top right, each with how to get it on hover
	local consumables = CreateFrame("Frame", nil, body)
	consumables:SetSize(10, 20)
	consumables.label = consumables:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
	consumables.label:SetPoint("BOTTOMRIGHT", consumables, "TOPRIGHT", 0, 3)
	consumables.label:SetText("Recommended consumables")
	local consumableIcons = {}
	-- A profession's own consumables (Engineering's explosives): one icon, the items in its tooltip.
	local PROFESSION_ICONS = { [202] = "Interface\\Icons\\Trade_Engineering" }
	function professionTooltip(owner, c)
		local name = G.PROFESSIONS[c.skill]
		GameTooltip:SetOwner(owner, "ANCHOR_BOTTOMLEFT")
		GameTooltip:AddLine(name)
		GameTooltip:AddLine("Extras only " .. name:lower() .. " can use: not needed, but they help.", 0.8, 0.8, 0.8, true)
		for _, it in ipairs(c.items) do
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine((GetItemInfo(it.id)) or it.name or "?", 1, 1, 1)
			GameTooltip:AddLine(it.note, 0.8, 0.8, 0.8, true)
			if not it.usable then
				GameTooltip:AddLine("Needs " .. name .. " " .. it.rank .. " to use.", 1, 0.4, 0.4, true)
			end
			if it.sources[1] then GameTooltip:AddLine(G.SourceText(it.sources[1]), 0.5, 0.85, 1, true) end
			if it.count > 0 then GameTooltip:AddLine("You have " .. it.count .. ".", 0.25, 1, 0.25) end
		end
		GameTooltip:Show()
	end

	local function consumableIcon(i)
		if consumableIcons[i] then return consumableIcons[i] end
		local b = CreateFrame("Button", nil, consumables)
		b:SetSize(20, 20)
		b:SetPoint("LEFT", consumables, "LEFT", (i - 1) * 22, 0)
		b.icon = b:CreateTexture(nil, "ARTWORK")
		b.icon:SetAllPoints(b)
		b:SetScript("OnEnter", function (self)
			local c = self.entry
			if not c then return end
			if c.skill then return professionTooltip(self, c) end
			if c.spell then
				-- a spell of your own: nothing to carry
				GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
				GameTooltip:SetHyperlink("spell:" .. c.spell)
				if c.note then GameTooltip:AddLine(c.note, 0.5, 0.85, 1, true) end
				if c.imbue then
					GameTooltip:AddLine("Your own spell, in place of an oil or a sharpening stone.", 1, 0.82, 0, true)
				end
				if c.known then
					GameTooltip:AddLine("You know it.", 0.25, 1, 0.25)
				else
					GameTooltip:AddLine("You don't know it yet: your class trainer teaches it.", 1, 0.4, 0.4, true)
				end
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine("Shift-click links it in chat.", 0.5, 0.85, 1, true)
				GameTooltip:Show()
				return
			end
			J.ShowItemTooltip(self, c.id)
			if c.note then GameTooltip:AddLine(c.note, 0.5, 0.85, 1, true) end
			-- elixirs: one battle and one guardian at a time; a flask counts as both. The list is best first, so one
			-- that clashes with an earlier one is that one's cheaper stand-in.
			local kind = G.elixirs and G.elixirs[c.id]
			local covered = {}  -- (what this says of a pair, the best-and-cheaper lines below don't say again)
			if kind then
				local before, after, seen = {}, {}, false
				for _, o in ipairs(self.list or {}) do
					if o == c then
						seen = true
					else
						local ok = o.id and G.elixirs[o.id]
						if ok and G.band(ok, kind) ~= 0 then
							covered[o.id] = true
							table.insert(seen and after or before, (GetItemInfo(o.id)) or o.name or "?")
						end
					end
				end
				GameTooltip:AddLine(kind == 3 and "A flask: it counts as both a battle and a guardian elixir."
					or (kind == 1 and "A battle elixir: one at a time." or "A guardian elixir: one at a time."), 1, 0.82, 0, true)
				if #before == 0 then
					if #after > 0 then
						GameTooltip:AddLine("The best choice. " .. table.concat(after, " or ") .. " is cheaper, but they don't stack: use one.",
							0.25, 1, 0.25, true)
					end
				else
					GameTooltip:AddLine("The cheaper choice: use it instead of " .. table.concat(before, " or ")
						.. ", not with it. They don't stack.", 1, 0.6, 0.2, true)
				end
			end
			-- a best-and-cheaper pair (the hunter's ammo): both shown, each saying which it is
			local function nameOf(id)
				for _, o in ipairs(self.list or {}) do
					if o.id == id then return (GetItemInfo(id)) or o.name or "?" end
				end
				return (GetItemInfo(id)) or "?"
			end
			if c.cheaperOf and c.feast then
				-- (a group feast after the spec's own food: not cheaper, just what to eat when it's set out)
				GameTooltip:AddLine(nameOf(c.cheaperOf) .. " is the stronger choice, but if someone sets out a "
					.. nameOf(c.id) .. " you can eat from it instead.", 1, 0.6, 0.2, true)
			elseif c.cheaperOf then
				if not covered[c.cheaperOf] then GameTooltip:AddLine("The cheaper choice: use it when you can't get " .. nameOf(c.cheaperOf) .. ".",
					1, 0.6, 0.2, true) end
			else
				for _, o in ipairs(self.list or {}) do
					if o.cheaperOf == c.id and o.feast then
						GameTooltip:AddLine("The stronger choice. If someone sets out a " .. nameOf(o.id)
							.. ", you can eat from that instead.", 0.25, 1, 0.25, true)
					elseif o.cheaperOf == c.id and not covered[o.id] then
						GameTooltip:AddLine("The best choice, but it takes effort. " .. nameOf(o.id) .. " is the cheaper choice.",
							0.25, 1, 0.25, true)
					end
				end
			end
			if c.count > 0 then GameTooltip:AddLine("You have " .. c.count .. ".", 0.25, 1, 0.25) end
			if #c.sources > 0 then
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine("Where to get it", 1, 0.82, 0)
				-- the ways open to you now; the locked ones only when there are none
				local anyOpen = c.sources[1].open
				local shown = 0
				for _, src in ipairs(c.sources) do
					if shown >= 3 then break end
					if src.open or not anyOpen then
						local t = G.SourceText(src)
						if not src.open then t = t .. "  |cffff6060(Opens at Stage " .. src.stage .. ")|r" end
						GameTooltip:AddLine(t, 1, 1, 1, true)
						shown = shown + 1
					end
				end
			end
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine("Shift-click links it in chat.", 0.5, 0.85, 1, true)
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function () GameTooltip:Hide() end)
		b:SetScript("OnClick", function (self)
			if self.entry and self.entry.spell then
				local link = GetSpellLink and GetSpellLink(self.entry.spell)
				if link and IsModifiedClick("CHATLINK") and ChatEdit_InsertLink then ChatEdit_InsertLink(link) end
			elseif self.entry and self.entry.id then J.HandleItemClick(self.entry.id, GetItemInfo(self.entry.id)) end
		end)
		consumableIcons[i] = b
		return b
	end

	-- weapon skills you haven't learned: an icon with how many, left of the consumables; gone once you know them all
	local weaponButton = CreateFrame("Button", nil, body)
	weaponButton:SetSize(20, 20)
	weaponButton.icon = weaponButton:CreateTexture(nil, "ARTWORK")
	weaponButton.icon:SetAllPoints(weaponButton)
	weaponButton.icon:SetTexture("Interface\\Icons\\INV_Sword_04")
	weaponButton.count = weaponButton:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
	weaponButton.count:SetPoint("BOTTOMRIGHT", weaponButton, "BOTTOMRIGHT", 1, 0)
	weaponButton.count:SetTextColor(1, 0.25, 0.25)
	local function weaponTooltip(self)
		local missing = weaponButton.missing
		if not missing then return end
		GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
		GameTooltip:AddLine("Weapon skills to learn")
		local lead
		for _, e in ipairs(missing) do
			local want = e.used and "Used by this list" or "Others you can learn"
			if want ~= lead then
				lead = want
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine(want, 1, 0.82, 0)
			end
			GameTooltip:AddDoubleLine(e.name .. (e.soon and ("  |cffff6060Level " .. e.level .. "|r") or ""),
				table.concat(e.cities, ", "), 1, 1, 1, 0.5, 0.85, 1)
		end
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine("A city's weapon master teaches them:", 0.8, 0.8, 0.8)
		-- by price, cheapest first (Polearms cost more)
		local prices, seen = {}, {}
		for _, e in ipairs(missing) do
			if not seen[e.cost] then
				seen[e.cost] = {}
				table.insert(prices, e.cost)
			end
			table.insert(seen[e.cost], e.name)
		end
		table.sort(prices)
		for i, p in ipairs(prices) do
			local who = (#seen[p] == 1) and seen[p][1] or (i == 1 and "Each weapon skill" or table.concat(seen[p], ", "))
			GameTooltip:AddDoubleLine(who, GetCoinTextureString(p), 0.8, 0.8, 0.8, 1, 1, 1)
		end
		GameTooltip:Show()
	end
	weaponButton:SetScript("OnEnter", weaponTooltip)
	weaponButton:SetScript("OnLeave", function () GameTooltip:Hide() end)

	-- where to go next

	local advice = J.CreateInset(body)
	advice:SetPoint("TOPLEFT", body, "TOPLEFT", 0, -44)
	advice:SetPoint("RIGHT", body, "RIGHT", 0, 0)
	advice:SetHeight(88)
	local adviceTitle = advice:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	adviceTitle:SetPoint("TOPLEFT", advice, "TOPLEFT", 10, -8)
	adviceTitle:SetText("Where to go next")
	local stageText = advice:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	stageText:SetPoint("TOPRIGHT", advice, "TOPRIGHT", -10, -8)
	-- Three lines (Best now, Also good, Raid), each a label and up to two places; a place's items show on
	-- hover. A yearly event with an upgrade for you comes before them, on a line of its own.
	local adviceLines = {}
	local adviceNote = advice:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	adviceNote:SetPoint("TOPLEFT", advice, "TOPLEFT", 10, -31)
	adviceNote:SetPoint("RIGHT", advice, "RIGHT", -10, 0)
	adviceNote:SetJustifyH("LEFT")
	local function adviceEntry()
		local b = CreateFrame("Button", nil, advice)
		b:SetHeight(18)
		b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		b.text:SetPoint("LEFT", b, "LEFT", 0, 0)
		b.text:SetJustifyH("LEFT")
		local hl = b:CreateTexture(nil, "HIGHLIGHT")
		hl:SetAllPoints(b)
		hl:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
		hl:SetBlendMode("ADD")
		hl:SetVertexColor(1, 1, 1, 0.2)
		b:SetScript("OnClick", function (self)
			local g = self.entry and self.entry.g
			if g and g.journalId then J.OpenInstance(g.journalId) end
		end)
		b:SetScript("OnEnter", function (self)
			local e = self.entry
			if not e then return end
			GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
			GameTooltip:SetText(e.g and e.g.name or (e.who:gsub("^the ", "The ") .. " in " .. e.place), 1, 0.82, 0)
			GameTooltip:AddLine("Upgrades for you here:", 1, 1, 1)
			for i, c in ipairs(e.items) do
				if i > 10 then break end
				local src
				for _, s in ipairs(c.sources) do
					if e.holiday and s.holiday == e.holiday or (not e.holiday and s.inst == e.inst) then src = s break end
				end
				GameTooltip:AddDoubleLine(itemName(c.item), src and runs(src.chance) or "", 1, 1, 1, 0.6, 0.6, 0.6)
			end
			if e.holiday then GameTooltip:AddLine(G.HOLIDAYS[e.holiday].name .. " is on until " .. e.last .. ".", 1, 0.82, 0) end
			if e.g and e.g.journalId then GameTooltip:AddLine("Click to open it in the Journal.", 0.5, 0.85, 1) end
			GameTooltip:Show()
		end)
		b:SetScript("OnLeave", function () GameTooltip:Hide() end)
		return b
	end
	for i = 1, 4 do
		local line = {}
		line.lead = advice:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		line.lead:SetPoint("LEFT", advice, "TOPLEFT", 10, -19 - i * 18)
		line[1] = adviceEntry()
		line[1]:SetPoint("LEFT", line.lead, "RIGHT", 4, 0)
		line[2] = adviceEntry()
		line[2]:SetPoint("LEFT", line[1], "RIGHT", 0, 0)
		adviceLines[i] = line
	end

	-- before there's any advice, under its note: the weapon skills to learn meanwhile, by city
	local weaponLine = CreateFrame("Button", nil, advice)
	weaponLine:SetPoint("TOPLEFT", adviceNote, "BOTTOMLEFT", 0, -6)
	weaponLine:SetPoint("RIGHT", advice, "RIGHT", -10, 0)
	weaponLine.text = weaponLine:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
	weaponLine.text:SetPoint("TOPLEFT", weaponLine, "TOPLEFT", 0, 0)
	weaponLine.text:SetPoint("RIGHT", weaponLine, "RIGHT", 0, 0)
	weaponLine.text:SetJustifyH("LEFT")
	weaponLine:SetScript("OnEnter", weaponTooltip)
	weaponLine:SetScript("OnLeave", function () GameTooltip:Hide() end)

	-- the slots

	local list = J.CreateInset(body)
	list:SetPoint("TOPLEFT", advice, "BOTTOMLEFT", 0, -6)
	list:SetPoint("BOTTOMRIGHT", body, "BOTTOMRIGHT", 0, 0)
	local area = J.CreateScrollArea(list)
	area:SetPoint("TOPLEFT", list, "TOPLEFT", 8, -8)
	area:SetPoint("BOTTOMRIGHT", list, "BOTTOMRIGHT", -30, 8)
	area:SetScript("OnMouseWheel", function (self, delta)
		local max = math.max(0, self.content:GetHeight() - self:GetHeight())
		self:SetVerticalScroll(math.max(0, math.min(max, self:GetVerticalScroll() - delta * 60)))
	end)
	local c = area.content

	-- An enchant's tooltip: what's on now, the best you can get and how, and a better one that opens later.
	function enchantTooltip(owner, e)
		if not e then return end
		GameTooltip:SetOwner(owner, "ANCHOR_RIGHT")
		GameTooltip:AddLine("Enchant")
		local function effect(o) return G.enchantNames[o.e] and not o.rune and ("  |cff9d9d9d(" .. G.enchantNames[o.e] .. ")|r") or "" end
		local now = e.current ~= 0 and (G.enchantNames[e.current] or "an enchant this list doesn't know") or "nothing"
		GameTooltip:AddLine((e.rings and "On the ring that needs it most: " or "On it now: ") .. now, 1, 1, 1, true)
		local function ways(o)
			for i, w in ipairs(o.ways) do
				if i > 3 then break end
				GameTooltip:AddLine(G.SourceText(w, o.self), 0.8, 0.8, 0.8, true)
			end
			if o.self then
				local w = o.ways[1]
				GameTooltip:AddLine("You need " .. ((w and G.PROFESSIONS[w.skill]) or "the profession") .. " " .. (w and w.rank or "")
					.. " to use this.", 0.8, 0.8, 0.8, true)
			elseif o.rune then
				GameTooltip:AddLine("It gives " .. o.rune .. ".", 0.8, 0.8, 0.8, true)
				GameTooltip:AddLine("A rune takes a weapon enchant's place, costs nothing and can be changed whenever you like.", 0.8, 0.8, 0.8, true)
			elseif o.spell then
				GameTooltip:AddLine("An enchanter with the recipe can put it on for you.", 0.8, 0.8, 0.8, true)
			end
			if o.level > (UnitLevel("player") or 0) then
				GameTooltip:AddLine("Requires level " .. o.level .. ".", 1, 0.4, 0.4, true)
			end
		end
		if e.pre then
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine("|cffffd200Before raids:|r " .. G.EnchantName(e.pre) .. effect(e.pre), 1, 1, 1, true)
			if e.current == e.pre.e then GameTooltip:AddLine("You have it.", 0.25, 1, 0.25) else ways(e.pre) end
		end
		if e.now then
			GameTooltip:AddLine(" ")
			local verdict = e.state == "good" and "|cff40ff40You have the best you can get now.|r"
				or (e.state == "weak" and "|cffffd200A better one you can get now:|r" or "|cffff6060Worth putting on:|r")
			GameTooltip:AddLine(verdict, 1, 1, 1, true)
			if e.state ~= "good" or e.current ~= e.now.e then
				GameTooltip:AddLine(G.EnchantName(e.now) .. effect(e.now), 1, 1, 1, true)
				ways(e.now)
			end
		end
		local function locked(label, o)
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine("|cff9d9d9d" .. label .. "|r " .. G.EnchantName(o) .. effect(o), 1, 1, 1, true)
			local w = o.ways[1]
			if w and w.needSkill then
				GameTooltip:AddLine("You need " .. (G.PROFESSIONS[w.skill] or "the profession") .. " " .. w.rank .. " to use this.", 1, 0.4, 0.4, true)
			elseif w and not w.open then
				local g = w.inst and G.instances[w.inst]
				GameTooltip:AddLine(g and ("Opens with " .. g.name .. " (Stage " .. w.stage .. ").") or ("Opens at Stage " .. w.stage .. "."),
					1, 0.4, 0.4, true)
			end
			ways(o)
		end
		if e.socket then
			GameTooltip:AddLine(" ")
			local gem = e.socket.gem and GetItemInfo(e.socket.gem)
			GameTooltip:AddLine("|cffffd200Also, as a blacksmith:|r " .. G.EnchantName(e.socket) .. ", beside the enchant"
				.. (gem and (", with " .. gem .. " in it") or "") .. ".", 1, 1, 1, true)
		end
		if e.next then locked("Next:", e.next) end
		if e.later then locked(e.next and "Best later:" or "Better later:", e.later) end
		GameTooltip:Show()
	end

	-- A glyph's tooltip: the glyph, how to get it, and why it's this one.
	function glyphTooltip(owner, e)
		local g = e.glyph
		J.ShowItemTooltip(owner, g.item)
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine("Where to get it", 1, 0.82, 0)
		GameTooltip:AddLine("Crafted: Inscription (" .. g.rank .. "), or bought from someone who makes it.", 1, 1, 1, true)
		if e.locked then
			GameTooltip:AddLine("This glyph slot opens at level " .. e.unlock .. ".", 1, 0.4, 0.4, true)
		end
		if e.hint then GameTooltip:AddLine(e.hint .. ".", 0.8, 0.8, 0.8, true) end
		if e.swap then
			GameTooltip:AddLine("Better than your " .. e.swap .. (e.swapOffList and ", which isn't among the best for your spec"
				or ", which is lower on this list") .. ": put this one in its socket.", 1, 0.82, 0, true)
		end
		if e.waits then
			GameTooltip:AddLine("Your socket for this one opens at level " .. e.unlock .. ". Until then, swap it out for "
				.. e.swapFor .. ", and put it back in at level " .. e.unlock .. ".", 1, 0.82, 0, true)
		end
		GameTooltip:AddLine(" ")
		GameTooltip:AddLine("Shift-click links it in chat.", 0.5, 0.85, 1, true)
		GameTooltip:Show()
	end

	local function makeHeader()
		local h = CreateFrame("Button", nil, c)
		h:SetHeight(24)
		if J.dragon then
			h.band = h:CreateTexture(nil, "BACKGROUND")
			h.band:SetAllPoints(h)
			h.band:SetTexture(0.2, 0.14, 0.04, 0.9)
			h.rule = h:CreateTexture(nil, "BORDER")
			h.rule:SetHeight(1)
			h.rule:SetPoint("BOTTOMLEFT", h, "BOTTOMLEFT")
			h.rule:SetPoint("BOTTOMRIGHT", h, "BOTTOMRIGHT")
			h.rule:SetTexture(1, 0.82, 0, 0.55)
		else
			J.CreateHeaderBand(h)
		end
		h.slot = h:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		h.slot:SetPoint("LEFT", h, "LEFT", 6, 0)
		h.slot:SetWidth(80)
		h.slot:SetJustifyH("LEFT")
		h.icon = h:CreateTexture(nil, "ARTWORK")
		h.icon:SetSize(16, 16)
		h.icon:SetPoint("LEFT", h.slot, "RIGHT", 4, 0)
		h.have = h:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		h.have:SetPoint("LEFT", h.icon, "RIGHT", 4, 0)
		h.have:SetJustifyH("LEFT")
		h.state = h:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		h.state:SetPoint("RIGHT", h, "RIGHT", -6, 0)
		h.state:SetJustifyH("RIGHT")
		-- the enchant for what you wear: its icon in a frame coloured by how you stand
		h.ench = CreateFrame("Button", nil, h)
		h.ench:SetSize(18, 18)
		h.ench:SetPoint("LEFT", h.have, "RIGHT", 8, 0)
		h.ench.frame = h.ench:CreateTexture(nil, "BACKGROUND")
		h.ench.frame:SetAllPoints(h.ench)
		h.ench.icon = h.ench:CreateTexture(nil, "ARTWORK")
		h.ench.icon:SetPoint("TOPLEFT", h.ench, "TOPLEFT", 2, -2)
		h.ench.icon:SetPoint("BOTTOMRIGHT", h.ench, "BOTTOMRIGHT", -2, 2)
		h.ench:SetScript("OnEnter", function (self) enchantTooltip(self, self.enchant) end)
		h.ench:SetScript("OnLeave", function () GameTooltip:Hide() end)
		-- the sockets of what you wear (The Burning Crusade on): an icon each, framed as the enchant is
		h.sock = {}
		for k = 1, 3 do
			local b = CreateFrame("Button", nil, h)
			b:SetSize(18, 18)
			b.frame = b:CreateTexture(nil, "BACKGROUND")
			b.frame:SetAllPoints(b)
			b.icon = b:CreateTexture(nil, "ARTWORK")
			b.icon:SetPoint("TOPLEFT", b, "TOPLEFT", 2, -2)
			b.icon:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", -2, 2)
			b:SetScript("OnEnter", socketTooltip)
			b:SetScript("OnLeave", function () GameTooltip:Hide() end)
			b:Hide()
			h.sock[k] = b
		end
		h:SetScript("OnEnter", function (self)
			-- a stat cap's line: its breakdown
			if self.capTip then
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetText(self.capTip[1], 1, 1, 1)
				for k = 2, #self.capTip do GameTooltip:AddLine(self.capTip[k], 0.8, 0.8, 0.8, true) end
				GameTooltip:Show()
				return
			end
			if not self.link then return end
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetHyperlink(self.link:match("(item:[%-%d:]+)") or self.link)
			GameTooltip:Show()
		end)
		h:SetScript("OnLeave", function () GameTooltip:Hide() end)
		h:SetScript("OnClick", function (self)
			if self.link and IsModifiedClick("CHATLINK") then
				if not ChatEdit_InsertLink(self.link) then ChatFrame_OpenChat(self.link) end
			end
		end)
		return h
	end

	local function makeStep()
		local r = CreateFrame("Button", nil, c)
		r:SetHeight(34)
		r.num = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
		r.num:SetPoint("TOPLEFT", r, "TOPLEFT", 4, -4)
		r.num:SetWidth(50)
		r.num:SetJustifyH("LEFT")
		r.icon = r:CreateTexture(nil, "ARTWORK")
		r.icon:SetSize(28, 28)
		r.icon:SetPoint("TOPLEFT", r, "TOPLEFT", 52, -3)
		r.name = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
		r.name:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 6, -1)
		r.name:SetJustifyH("LEFT")
		r.source = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.source:SetPoint("TOPLEFT", r.name, "BOTTOMLEFT", 0, -3)
		r.source:SetJustifyH("LEFT")
		r.source:SetTextColor(0.75, 0.75, 0.75)
		r.state = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.state:SetPoint("TOPRIGHT", r, "TOPRIGHT", -6, -5)
		r.state:SetJustifyH("RIGHT")
		r.how = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
		r.how:SetPoint("TOPRIGHT", r.state, "BOTTOMRIGHT", 0, -3)
		r.how:SetJustifyH("RIGHT")
		r.band = r:CreateTexture(nil, "BACKGROUND")
		r.band:SetAllPoints(r)
		local hl = r:CreateTexture(nil, "HIGHLIGHT")
		hl:SetTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
		hl:SetBlendMode("ADD")
		hl:SetVertexColor(1, 1, 1, 0.15)
		hl:SetAllPoints(r)
		r:SetScript("OnClick", function (self)
			local e = self.entry
			if e and e.pet then
				if e.pet.click then e.pet.click() end
				return
			end
			if not e or e.cap then return end
			if e.glyph then
				J.HandleItemClick(e.glyph.item, GetItemInfo(e.glyph.item))
				return
			end
			if J.HandleItemClick(e.item.id, GetItemInfo(e.item.id), e.item.quality) then return end
			openSource(e)
		end)
		r:SetScript("OnEnter", function (self)
			local e = self.entry
			if not e then return end
			if e.glyph then return glyphTooltip(self, e) end
			-- a pet row: what it says, a line at a time
			if e.pet then
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				local tip = e.pet.tip or {}
				GameTooltip:SetText(tip[1] or "", 1, 1, 1)
				for k = 2, #tip do GameTooltip:AddLine(tip[k], 0.8, 0.8, 0.8, true) end
				GameTooltip:Show()
				return
			end
			-- a stat cap's row: its breakdown
			if e.cap then
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetText(e.cap.tip[1], 1, 1, 1)
				for k = 2, #e.cap.tip do GameTooltip:AddLine(e.cap.tip[k], 0.8, 0.8, 0.8, true) end
				GameTooltip:Show()
				return
			end
			J.ShowItemTooltip(self, e.item.id)
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine("Where to get it", 1, 0.82, 0)
			for i, s in ipairs(e.sources) do
				if i > 4 then break end
				GameTooltip:AddLine(G.SourceText(s), 1, 1, 1, true)
				local note = s.kind == "D" and G.sourceNotes and G.sourceNotes[s.who]
				if note then GameTooltip:AddLine(note[2], 1, 0.82, 0, true) end
			end
			-- gear with only so many uses, unless a hand-written note already says so
			local uses = G.charges and G.charges[e.item.id]
			if uses and not (G.curatedNotes and G.curatedNotes[e.item.id]) then
				GameTooltip:AddLine("Its use effect works " .. uses .. " times; after that it's just its stats.", 1, 0.82, 0, true)
			end
			if e.src.kind == "Q" and (e.src.chain or 1) > 1 then
				GameTooltip:AddLine("It's a quest chain: start with " .. e.src.startName .. " and work through it to "
					.. e.src.who .. ".", 0.8, 0.8, 0.8, true)
			end
			local blue = e.src.kind == "Q" and G.TradedFor(e.item.id)
			if blue then
				GameTooltip:AddLine("Its last quest takes your " .. table.concat(blue, ", "):gsub(", ([^,]*)$", " and %1") .. ".",
					1, 0.82, 0, true)
			end
			if e.src.faire then GameTooltip:AddLine(G.FaireText(), 1, 0.82, 0, true) end
			if e.src.holiday then GameTooltip:AddLine(G.HolidayText(e.src), 1, 0.82, 0, true) end
			if e.src.kind == "Q" and e.src.trainer then
				GameTooltip:AddLine("Your class trainer in any capital city gives you the first quest.", 0.8, 0.8, 0.8, true)
			elseif e.src.kind == "Q" and (e.src.givers or 1) > 1 and not e.src.inst then
				GameTooltip:AddLine("Several quest givers offer the first quest.", 0.8, 0.8, 0.8, true)
			end
			if e.lock then
				GameTooltip:AddLine(e.lock .. ".", 1, 0.4, 0.4, true)
			elseif e.availableAt then
				GameTooltip:AddLine("Requires level " .. e.availableAt .. ".", 1, 0.4, 0.4, true)
			end
			if e.role == "bis" then
				GameTooltip:AddLine(G.BIS_TEXT[(G.shownView and G.shownView.phase) or 0] or G.BIS_TEXT[0], 1, 0.82, 0, true)
			elseif e.role == "alt" then
				GameTooltip:AddLine("The other way to fill your hands, close behind the best in slot below it.", 1, 0.82, 0, true)
			end
			if e.curated then GameTooltip:AddLine("A hand-picked item for this spec.", 0.5, 0.85, 1, true) end
			local note = G.curatedNotes and G.curatedNotes[e.item.id]
			if note then GameTooltip:AddLine(note, 1, 0.82, 0, true) end
			-- its sockets (The Burning Crusade): the gems to put in, as the best in slot's plan has them, or (an item
			-- you'll replace) the cheaper ones
			local v = G.shownView
			local sockets = G.player and G.player.gems and G.sockets and G.sockets[e.item.id]
			if sockets then
				local plan = v and v.bisGems and v.bisGems[e.item.id]
				local isBis = plan ~= nil
				if not plan then plan = (G.GemPlan({ { id = e.item.id, best = false } }, false))[1] or {} end
				local function gemName(id) return id and ((GetItemInfo(id)) or (G.extraItems[id] and G.extraItems[id][1])) or "?" end
				GameTooltip:AddLine(" ")
				GameTooltip:AddLine("Gems:", 0.5, 0.85, 1)
				for k, col in ipairs(sockets) do
					local id = plan[k]
					local text = gemName(id)
					if col == 1 and isBis and v.bisMet == false then text = text .. " |cffff6060(requirements unmet)|r" end
					local note = id and G.GemNote(id)
					if note then text = text .. " |cff9d9d9d" .. note .. "|r" end
					GameTooltip:AddLine("|T" .. G.SocketIcon(col) .. ":14:14|t " .. text, 1, 1, 1, true)
				end
			end
			GameTooltip:AddLine(" ")
			local click = clickText(e)
			if click then GameTooltip:AddLine(click, 0.5, 0.85, 1, true) end
			GameTooltip:AddLine("Shift-click links it in chat. Ctrl-click tries it on.", 0.5, 0.85, 1, true)
			GameTooltip:Show()
		end)
		r:SetScript("OnLeave", function () GameTooltip:Hide() end)
		return r
	end

	local headers = J.CreatePool(makeHeader)
	local steps = J.CreatePool(makeStep)

	local empty = list:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	empty:SetPoint("TOP", list, "TOP", 0, -60)
	empty:SetWidth(520)

	local function showProblem(problem, sub)
		body:Hide()
		status:SetText(problem)
		statusSub:SetText(sub or "")
		status:Show()
		statusSub:Show()
	end

	local function stepState(e, r)
		if e.equipped then return "|cff40ff40Equipped|r" end
		if e.inBags then return "|cff40ff40In your bags: wear it|r" end
		if not e.open then return "|cffff6060" .. (e.lock or "Locked") .. "|r" end
		if e.availableAt then return "|cffff6060Requires level " .. e.availableAt .. "|r" end
		if view and view.preview then return "" end
		return gainText(e, r.owned.value)
	end
	-- A row's name for this list: "Two-hand" when the list only has two-handers (that's why there's no off-hand
	-- row), and "Relic" or "Wand" for the ranged slot of classes that use those.
	function rowName(row, prof, twoHandOnly)
		if row.key == "MH" then
			-- Two-hand only when the list has no off-hand row (every step a two-hander, and you don't wear a
			-- one-hander that still needs one)
			if prof.weapons == "2h" or twoHandOnly then return "Two-hand" end
		elseif row.key == "RANGED" then
			if prof.ranged == "relic" then return "Relic" end
			if prof.ranged == "wand" then return "Wand" end
		end
		return row.name
	end
	local ROLE = { get = "|cff40ff40Now|r", next = "|cffff6060Next|r", bis = "|cffffd200BiS|r", alt = "|cffc8a060Alt|r" }
	-- a Now or Next you're not the level for yet
	local SOON = "|cffff9933Soon|r"
	-- an enchant icon's frame: the best on, a weaker one, none, or only one that opens later
	-- A socket's tooltip: the gem to put in, the one in it now, and why.
	local SOCKET_NAMES = { [1] = "Meta socket", [2] = "Red socket", [4] = "Yellow socket", [8] = "Blue socket" }
	-- the colour words of a meta gem's requirement, each in its colour
	local COLOUR_WORDS = { [2] = "|cffff4040red|r", [3] = "|cffffd200yellow|r", [4] = "|cff4f9bffblue|r" }
	local function requirementText(meta)
		local parts = {}
		for _, m in ipairs(meta) do
			if m[2] == 5 then
				table.insert(parts, m[4] .. " " .. (COLOUR_WORDS[m[1]] or "?"))
			elseif m[2] == 3 then
				table.insert(parts, "more " .. (COLOUR_WORDS[m[1]] or "?") .. " than " .. (COLOUR_WORDS[m[3]] or "?"))
			end
		end
		local text = #parts > 1 and (table.concat(parts, ", ", 1, #parts - 1) .. " and " .. parts[#parts]) or (parts[1] or "")
		return "Requires having " .. text .. " gems equipped in other slots."
	end
	-- the coloured gems you have in what you wear now, by colour bit
	local function wornGemCounts()
		local count = { [2] = 0, [4] = 0, [8] = 0 }
		for slot = 1, 18 do
			local link = GetInventoryItemLink("player", slot)
			for k = 1, 3 do
				local gem = link and GetItemGem and select(2, GetItemGem(link, k))
				local id = gem and tonumber(gem:match("item:(%d+)"))
				local info = id and G.gemInfo and G.gemInfo[id]
				for b in pairs(count) do
					if info and G.band(info[1], b) ~= 0 then count[b] = count[b] + 1 end
				end
			end
		end
		return count
	end
	function socketTooltip(self)
		local function name(id) return id and ((GetItemInfo(id)) or (G.extraItems[id] and G.extraItems[id][1])) end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetText("|T" .. G.SocketIcon(self.col) .. ":16:16|t " .. (SOCKET_NAMES[self.col] or "Socket"), 1, 1, 1)
		local note = self.want and G.GemNote(self.want)
		GameTooltip:AddLine("Put in: " .. (name(self.want) or "?") .. (note and (" |cff9d9d9d" .. note .. "|r") or ""), 0.25, 1, 0.25, true)
		GameTooltip:AddLine("Now: " .. (self.now and (name(self.now) or "a gem") or "empty"), 0.8, 0.8, 0.8, true)
		local info = self.col == 1 and self.want and G.gemInfo[self.want]
		if info and info.meta then
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(requirementText(info.meta), 1, 1, 1, true)
			local count = wornGemCounts()
			local met = true
			for _, m in ipairs(info.meta) do
				if not G.MetaConditionMet(m, count) then met = false end
			end
			GameTooltip:AddLine(string.format("You have %d |cffff4040red|r, %d |cffffd200yellow|r and %d |cff4f9bffblue|r now: %s",
				count[2], count[4], count[8], met and "|cff40ff40met|r" or "|cffff6060not met yet|r"), 0.8, 0.8, 0.8, true)
			if self.metaMet then
				GameTooltip:AddLine("The gems Gear Guide suggests for your other slots meet it.", 0.6, 0.6, 0.6, true)
			end
		elseif self.col ~= 1 then
			GameTooltip:AddLine(" ")
			GameTooltip:AddLine(self.matched and "Matching the socket colours is worth it here, for the socket bonus."
				or "The socket bonus isn't worth matching here: the best gem goes in every socket.", 0.6, 0.6, 0.6, true)
			GameTooltip:AddLine("A gem can't be taken out: a new one replaces it. Items you'll replace get the cheaper gems.",
				0.6, 0.6, 0.6, true)
		end
		GameTooltip:Show()
	end

	-- each stat cap's icon, on its row
	CAP_ICONS = { mhit = "Interface\\Icons\\Ability_Marksmanship", shit = "Interface\\Icons\\Spell_Holy_MagicalSentry",
		exp = "Interface\\Icons\\INV_Sword_27", def = "Interface\\Icons\\Ability_Defend" }

	ENCHANT_COLOURS = { good = { 0.25, 1, 0.25 }, weak = { 1, 0.82, 0 }, none = { 1, 0.3, 0.3 }, later = { 0.5, 0.5, 0.5 } }

	render = function ()
		if not panel:IsVisible() then return end
		local level = UnitLevel("player")
		G.SetWindowTitle(true)
		local _, class = UnitClass("player")
		-- The Burning Crusade's and Wrath's lists, for the classes that have one so far (G.tbcReady, G.wotlkReady)
		if G.Phase(level) >= 1 and not G.HasList(class, level) then
			local wrath = G.Phase(level) == 2
			showProblem("On to " .. (wrath and "Wrath of the Lich King" or "The Burning Crusade"),
				"This version has the Classic and The Burning Crusade lists, for levels up to 70"
					.. ((wrath and next(G.wotlkReady or {})) and ", and Wrath of the Lich King's for some classes" or "")
					.. ". Your class's list for " .. (wrath and "Wrath of the Lich King" or "The Burning Crusade")
					.. " comes in a later version.")
			return
		end
		-- Your progression stage comes with the realm's hello, a moment after a reload: until it (or word that no
		-- realm answers) arrives, every stage would count as open (Sunwell's Haste Potion, then gone again)
		if J.serverReady == false and not noServer then
			showProblem("Reading your progression", "One moment: the realm is sending your progression stage.")
			return
		end
		status:Hide()
		statusSub:Hide()
		body:Show()

		local s = stage()
		local v = G.Build(db.choice or "active", s)
		G.shownView = v
		if not v then
			showProblem("No list for this class", "")
			return
		end
		view = v

		local prof = v.profile
		local className = UnitClass("player")
		local picked = db.choice and db.choice ~= "active" and db.choice ~= "other"
		local noTalents = not v.treeName and not picked
		-- no points spent: the class's usual list, its name in grey (the line below asks for talents)
		local treeName = v.treeName or (v.treeIndex and GetTalentTabInfo(v.treeIndex))
		local spec = (not sharedRole(v.profileKey) and treeName) or prof.name
		if noTalents then spec = "|cff9d9d9d" .. spec .. "|r" end
		local choices = (v.groups > 1) or #specChoices() > 1
		specButton.choices = choices
		specButton.text:SetText(spec)
		setShown(specButton.arrow, choices)
		specButton:SetWidth(specButton.text:GetStringWidth() + (choices and 16 or 0))
		specButton:EnableMouse(choices)
		titleTail:ClearAllPoints()
		titleTail:SetPoint("LEFT", specButton, "RIGHT", spec == "" and -5 or 5, 0)
		titleTail:SetText(className .. "  |cff9d9d9d" .. (ROLE_LABEL[prof.role] or prof.role) .. "|r")
		local lines
		if v.preview then
			lines = "A preview of your gear goals at level " .. v.cap .. ". From level " .. v.readyLevel
				.. ", the list compares them with what you're wearing."
		elseif noTalents then
			lines = "You have no talent points assigned. Please assign your talent points so that this list doesn't guess."
		elseif db.choice == "other" and v.groups > 1 then
			lines = "Your other talents (" .. (v.treeName or "none yet") .. "), compared with the gear you're wearing now, which is likely your active talents' gear."
		elseif db.choice and db.choice ~= "active" and db.choice ~= "other" then
			lines = "The list you picked, compared with the gear you're wearing and carrying."
		else
			lines = "For your talents" .. (v.treeName and (" (" .. v.treeName .. ")") or "")
				.. ", compared with the gear you're wearing and carrying."
		end
		note:SetText(lines)
		-- worded and coloured as the Progression tab has it
		stageText:SetText(J.Has(J.HELLO_PROGRESSION) and ("Your progression stage: |cffffffff" .. s .. "|r")
			or "|cff9d9d9dProgression isn't on for you here|r")
		-- the talent build button: after the menu, or after the title without one
		local _, cls = UnitClass("player")
		-- a second build is stored as KEY/2, its book right after the first
		local builds = G.talentBuilds or {}
		local key = builds[v.profileKey] and v.profileKey or (cls .. ":" .. (v.treeIndex or 0))
		local anchor = titleTail
		for i, talentButton in ipairs(talentButtons) do
			local b = builds[i == 1 and key or (key .. "/" .. i)]
			talentButton.build = (b and b.class == cls and dragonAPI()) and b or nil
			setShown(talentButton, talentButton.build ~= nil)
			talentButton:ClearAllPoints()
			talentButton:SetPoint("LEFT", anchor, "RIGHT", i == 1 and 8 or 4, 0)
			if talentButton.build then
				talentButton.icon:SetDesaturated(talentSaved(talentButton.build) and true or false)
				anchor = talentButton
			end
		end
		-- a Hunter's pet build, after them (Wrath's list, with a DragonUI that keeps pet builds)
		local pb = (cls == "HUNTER" and v.phase == 2 and dragonPetAPI()) and petBuild(v) or nil
		petButton.build = pb
		setShown(petButton, pb ~= nil)
		petButton:ClearAllPoints()
		petButton:SetPoint("LEFT", anchor, "RIGHT", anchor == titleTail and 8 or 4, 0)
		if pb then petButton.icon:SetDesaturated(petSaved(pb) and true or false) end

		-- consumables, left of the menu when it's there
		local list = {}
		for _, c in ipairs(v.consumables or {}) do table.insert(list, c) end
		for _, p in ipairs(v.professionConsumables or {}) do
			if #p.items > 0 and PROFESSION_ICONS[p.skill] then table.insert(list, p) end
		end
		consumables:ClearAllPoints()
		consumables:SetPoint("TOPRIGHT", body, "TOPRIGHT", -10, -19)
		consumables:SetWidth(math.max(1, #list * 22 - 2))
		for i, c in ipairs(list) do
			local b = consumableIcon(i)
			b.entry, b.list = c, list
			b.icon:SetTexture(c.skill and PROFESSION_ICONS[c.skill] or (c.spell and select(3, GetSpellInfo(c.spell)))
				or (GetItemIcon and GetItemIcon(c.id) or J.ItemIcon(c.id)))
			b:Show()
		end
		for i = #list + 1, #consumableIcons do consumableIcons[i]:Hide() end
		setShown(consumables, #list > 0)

		local missing, route = G.MissingWeaponSkills(prof)
		weaponButton.missing = missing
		setShown(weaponButton, missing ~= nil)
		if missing then
			weaponButton.count:SetText(#missing)
			weaponButton:ClearAllPoints()
			if #list > 0 then
				weaponButton:SetPoint("RIGHT", consumables, "LEFT", -12, 0)
			else
				weaponButton:SetPoint("TOPRIGHT", body, "TOPRIGHT", -10, -19)
			end
		end

		-- where to go next: two dungeons a line, then the raids
		local groups = {}
		local function group(lead, a, b)
			if a then table.insert(groups, { lead = lead, a, b }) end
		end
		-- (a yearly event first: it's gone soon)
		local event = v.holidays and v.holidays[1]
		if event then group("|cff40ff40" .. G.HOLIDAYS[event.holiday].name .. ":|r", event) end
		-- (dungeons, then raids in the order you'd do them: G.Advice)
		local advice = G.Advice(v.dungeons, v.raids)
		group("|cff40ff40Best now:|r", advice[1][1], advice[1][2])
		group("|cff40ff40Also good:|r", advice[2][1], advice[2][2])
		group("|cff40ff40Raid:|r", advice[3][1], advice[3][2])
		for i = 1, 4 do
			local line, g = adviceLines[i], groups[i]
			setShown(line.lead, g ~= nil)
			if g then line.lead:SetText(g.lead) end
			for k = 1, 2 do
				local b, e = line[k], g and g[k]
				b.entry = e
				if e then
					local kind = e.raid and ("raid, " .. e.players .. " players") or "dungeon"
					local what = e.count .. (e.count == 1 and " upgrade" or " upgrades")
						.. (e.steps > 0 and (" (" .. e.steps .. " on your list)") or "")
					local gap = (k == 1 and g[2]) and "     |cff9d9d9d|||r" or ""
					if e.holiday then
						b.text:SetText(DUNGEON_COLOUR .. e.who:gsub("^the ", "The ") .. "|r |cff9d9d9d(" .. e.place .. ")|r  -  " .. what
							.. "  -  until " .. e.last)
					else
						b.text:SetText((e.raid and RAID_COLOUR or DUNGEON_COLOUR) .. e.g.name .. "|r |cff9d9d9d(" .. kind
							.. ")|r  -  " .. what .. gap)
					end
					b:SetWidth(b.text:GetStringWidth() + (gap ~= "" and 16 or 0))
					b:Show()
				else
					b:Hide()
				end
			end
		end
		adviceNote:SetText(#groups == 0 and ("|cff9d9d9d" .. (v.adviceNote or "") .. "|r") or "")
		setShown(adviceNote, #groups == 0)
		-- (this render's own frames: advice is G.Advice's answer here)
		local box, meanwhile = weaponLine:GetParent(), v.preview and route and #route > 0
		setShown(weaponLine, meanwhile and true or false)
		if meanwhile then
			local t = {}
			for _, r in ipairs(route) do table.insert(t, "|cffffd200" .. r[1] .. ":|r " .. table.concat(r[2], ", ")) end
			weaponLine.text:SetText("|cff40ff40Meanwhile, learn your missing weapon skills:|r\n" .. table.concat(t, "\n"))
			local tall = math.ceil(weaponLine.text:GetStringHeight())
			weaponLine:SetHeight(tall)
			box:SetHeight(math.max(88, 31 + math.ceil(adviceNote:GetStringHeight()) + 6 + tall + 10))
		else
			box:SetHeight(#groups > 3 and 106 or 88)
		end

		-- the slots
		headers:Reset()
		steps:Reset()
		local width = math.max(300, area:GetWidth() - 8)
		local y = 0
		for _, r in ipairs(v.rows) do
			if not r.hidden then
				local h = headers:Get()
				h:ClearAllPoints()
				h:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
				h:SetWidth(width)
				h.slot:SetText(rowName(r.row, v.profile, r.twoHandOnly))
				local have = r.owned.weak or r.owned.strong
				h.link, h.capTip = have and have.worn.link, nil
				if have then
					h.icon:SetTexture(GetItemIcon and GetItemIcon(have.id) or J.ItemIcon(have.id))
					h.icon:Show()
					local text = have.worn.link:gsub("[%[%]]", "")
					-- rings and trinkets: both you wear
					if r.row.pair and #r.owned.all == 2 then
						text = r.owned.all[1].worn.link:gsub("[%[%]]", "") .. ", " .. r.owned.all[2].worn.link:gsub("[%[%]]", "")
					end
					h.have:SetText(text)
				else
					h.icon:Hide()
					h.have:SetText("|cff9d9d9dNothing equipped|r")
				end
				local ench = r.enchant
				h.ench.enchant = ench
				if ench then
					local o = ench.now or ench.next or ench.later
					h.ench.icon:SetTexture(G.EnchantIcon(o))
					h.ench.icon:SetDesaturated(ench.state == "later")
					local c = ENCHANT_COLOURS[ench.state]
					h.ench.frame:SetTexture(c[1], c[2], c[3], 0.9)
					h.ench:Show()
				else
					h.ench:Hide()
					for _, b in ipairs(h.sock) do b:Hide() end
				end
				-- the sockets of what you wear, with the gem each should hold
				local P = G.player
				local sockets = have and v.gems and G.sockets and G.sockets[have.id]
				local matched = sockets and select(2, G.GemFill({ id = have.id }, P.profile.weights))
				local anchor = h.ench:IsShown() and h.ench or h.have
				for k = 1, 3 do
					local b, col = h.sock[k], sockets and sockets[k]
					if col then
						local gemLink = GetItemGem and select(2, GetItemGem(have.worn.link, k))
						b.col, b.matched = col, matched
						b.now = gemLink and tonumber(gemLink:match("item:(%d+)"))
						b.want = v.wornGems and v.wornGems[have.id] and v.wornGems[have.id][k]
		b.metaMet = v.wornMet
						b.icon:SetTexture(b.now and (GetItemIcon and GetItemIcon(b.now) or J.ItemIcon(b.now)) or G.SocketIcon(col))
						local state = not b.now and "none" or ((b.want == nil or b.now == b.want) and "good" or "weak")
						local cc = ENCHANT_COLOURS[state]
						b.frame:SetTexture(cc[1], cc[2], cc[3], 0.9)
						b:ClearAllPoints()
						b:SetPoint("LEFT", anchor, "RIGHT", anchor == h.have and 8 or 3, 0)
						anchor = b
						b:Show()
					else
						b:Hide()
					end
				end
				local open = 0
				for _, e in ipairs(r.steps) do if e.open then open = open + 1 end end
				if r.withOneHander then
					-- the main hand mixes one- and two-handers: an off-hand only goes with the one-handers
					h.state:SetText("|cff9d9d9dWith a one-hander only|r")
				elseif v.preview then
					h.state:SetText("")
				elseif r.best and have then
					h.state:SetText("|cff40ff40" .. (G.BIS_TEXT[v.phase or 0] or G.BIS_TEXT[0]) .. "|r")
				elseif open == 0 and #r.steps > 0 then
					h.state:SetText("|cff40ff40Best you can get now|r")
				elseif open > 0 then
					h.state:SetText(open .. (open == 1 and " upgrade now" or " upgrades now"))
				else
					h.state:SetText("")
				end
				y = y + 26

				for i, e in ipairs(r.steps) do
					local st = steps:Get()
					st.entry = e
					st:ClearAllPoints()
					st:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
					st:SetWidth(width)
					st.num:SetText((e.soon and e.role ~= "bis" and e.role ~= "alt" and SOON) or ROLE[e.role] or "")
					st.icon:SetTexture(GetItemIcon and GetItemIcon(e.item.id) or J.ItemIcon(e.item.id))
					st.icon:SetDesaturated(not e.open)
					-- the main hand mixes one- and two-handers: which this one is
					-- (a long name like Atiesh's gets the shorter wording, so "better" isn't cut off)
					st.name:SetWidth(width - 244)
					st.name:SetText(itemName(e.item))
					if r.mixedHands or e.handsCompare then
						local cmp = e.handsCompare
						local wins = cmp and ((e.item.inv == 17) == cmp.twoWins)
						local kind = e.item.inv == 17 and "two-hand" or "one-hand"
						-- (Titan's Grip: either hand takes either, so a one-hander needs nothing with it)
						local tries = { (e.item.inv == 17 and "two-hand" or (r.eitherHand and "one-hand" or "one-hand, with an off-hand"))
								.. (wins and ": the better choice" or ""),
							kind .. (wins and ": better" or ""), wins and "better" or kind }
						for _, t in ipairs(tries) do
							st.name:SetText(itemName(e.item) .. "  |cff9d9d9d(" .. t .. ")|r")
							if st.name:GetStringWidth() <= width - 244 then break end
						end
					end
					-- an optional extra (Manual Crowd Pummeler) says so on its line too, not just in its tooltip
					local note = G.curatedNotes and G.curatedNotes[e.item.id]
					st.source:SetText(G.SourceText(e.src) .. ((note and note:find("^Optional")) and hint("optional") or ""))
					st.source:SetWidth(width - 244)
					-- a source that wraps makes its row taller, and the rows below move down
					local extra = math.max(0, math.ceil(st.source:GetStringHeight()) - 13)
					st:SetHeight(34 + extra)
					st.state:SetText(stepState(e, r))
					st.how:SetText(DIFFICULTY[G.Difficulty(e.src)] or "")
					if e.open then st.band:SetTexture(1, 1, 1, 0.03) else st.band:SetTexture(0.5, 0.1, 0.1, 0.12) end
					y = y + 36 + extra
				end
				if #r.steps == 0 and not r.best then
					-- nothing listed: an empty slot with no candidates (a relic, say)
					y = y + 2
				end
				y = y + 6
			end
		end
		-- stat caps under The Burning Crusade's list: a header, then a row each (as the items' rows), its verdict on
		-- the right and its breakdown in the tooltip
		local caps = v.capLines or {}
		if #caps > 0 then
			local h = headers:Get()
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
			h:SetWidth(width)
			h.slot:SetText("Stat caps")
			h.link, h.ench.enchant, h.capTip = nil, nil, nil
			h.icon:Hide()
			h.ench:Hide()
			for _, b in ipairs(h.sock) do b:Hide() end
			h.have:SetText("")
			h.state:SetText("")
			y = y + 26
			for _, cl in ipairs(caps) do
				local st = steps:Get()
				st.entry = { cap = cl }
				st:ClearAllPoints()
				st:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
				st:SetWidth(width)
				st:SetHeight(34)
				st.num:SetText("")
				st.icon:SetTexture(CAP_ICONS[cl.key] or "Interface\\Icons\\INV_Misc_QuestionMark")
				st.icon:SetDesaturated(false)
				st.name:SetWidth(width - 244)
				st.name:SetText("|cffffffff" .. cl.name .. "|r")
				st.source:SetWidth(width - 244)
				st.source:SetText(string.format("You: |cffffffff%d|r   This list: |cffffffff%d|r   Cap: |cffffffff%d|r", cl.now, cl.list, cl.need)
					.. (cl.dual and string.format("   Auto attacks: |cffffffff%d|r", cl.dual) or ""))
				-- the verdict is on what you have now (the list's total is there to read, not judged): top, against the
				-- cap; under it, for a dual-wielder's hit, against the auto attacks' cap
				local diff, near = cl.now - cl.need, math.max(5, cl.need * 0.05)
				if math.abs(diff) <= near then
					st.state:SetText("|cff40ff40At the cap|r")
				elseif diff < 0 then
					st.state:SetText("|cffff6060" .. -diff .. " short|r")
				else
					st.state:SetText("|cffffd200" .. diff .. (cl.dual and " over|r" or " over: wasted|r"))
				end
				if cl.dual then
					local dualDiff = cl.now - cl.dual
					if math.abs(dualDiff) <= math.max(5, cl.dual * 0.05) then
						st.how:SetText("|cff40ff40At auto attacks' cap|r")
					elseif dualDiff < 0 then
						st.how:SetText("|cff9d9d9d" .. -dualDiff .. " short of auto attacks' cap|r")
					else
						st.how:SetText("|cffffd200Past auto attacks' cap: wasted|r")
					end
				else
					st.how:SetText("")
				end
				st.band:SetTexture(1, 1, 1, 0.03)
				y = y + 36
			end
			y = y + 6
		end
		-- glyphs: the best of each kind for your spec, in the order the slots open
		if #v.rows > 0 then
			local h = headers:Get()
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
			h:SetWidth(width)
			h.slot:SetText("Glyphs")
			h.link, h.ench.enchant, h.capTip = nil, nil, nil
			h.icon:Hide()
			h.ench:Hide()
			for _, b in ipairs(h.sock) do b:Hide() end
			local missing = 0
			for _, kind in ipairs({ "major", "minor" }) do
				for _, gs in ipairs(v.glyphs and v.glyphs[kind] or {}) do
					if not gs.equipped and not gs.locked then missing = missing + 1 end
				end
			end
			if not v.glyphs then
				h.have:SetText("|cff9d9d9dHand-picked glyphs for this spec come in a later version.|r")
				h.state:SetText("")
			else
				h.have:SetText("")
				h.state:SetText(missing == 0 and "|cff40ff40All set|r" or (missing .. (missing == 1 and " to get" or " to get")))
			end
			y = y + 26
			for _, kind in ipairs({ "major", "minor" }) do
				for _, gs in ipairs(v.glyphs and v.glyphs[kind] or {}) do
					local g = gs.glyph
					local st = steps:Get()
					st.entry = gs
					st:ClearAllPoints()
					st:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
					st:SetWidth(width)
					st.num:SetText(kind == "major" and "Major" or "Minor")
					st.icon:SetTexture(GetItemIcon and GetItemIcon(g.item) or J.ItemIcon(g.item))
					st.icon:SetDesaturated(gs.locked)
					local name = GetItemInfo(g.item)
					if not name then J.QueryItem(g.item) end
					st.name:SetText("|cffffffff" .. (name or g.name) .. "|r")
					st.name:SetWidth(width - 244)
					st.source:SetText("Crafted: Inscription (" .. g.rank .. ")" .. (gs.hint and hint(gs.hint) or ""))
					st.source:SetWidth(width - 244)
					-- a source that wraps makes its row taller, and the rows below move down
					local extra = math.max(0, math.ceil(st.source:GetStringHeight()) - 13)
					st:SetHeight(34 + extra)
					if gs.locked then
						st.state:SetText("|cffff6060Requires level " .. gs.unlock .. "|r")
					elseif gs.equipped then
						st.state:SetText("|cff40ff40Equipped|r")
					elseif gs.swap then
						st.state:SetText("|cffff9933Swap in|r")
					else
						st.state:SetText("|cffff9933Missing|r")
					end
					-- a swap: which one to take out, and which one waits for its socket
					if gs.swap then
						st.how:SetText("|cffff9933Instead of " .. gs.swap .. "|r")
					elseif gs.waits then
						st.how:SetText("|cffff6060Its socket opens at level " .. gs.unlock .. "|r")
					else
						st.how:SetText("")
					end
					if gs.locked then st.band:SetTexture(0.5, 0.1, 0.1, 0.12) else st.band:SetTexture(1, 1, 1, 0.03) end
					y = y + 36 + extra
				end
			end
			y = y + 6
		end
		-- a Hunter's pet
		if class == "HUNTER" and #v.rows > 0 then
			local h = headers:Get()
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
			h:SetWidth(width)
			h.slot:SetText("Pet")
			h.link, h.ench.enchant, h.capTip = nil, nil, nil
			h.icon:Hide()
			h.ench:Hide()
			for _, b in ipairs(h.sock) do b:Hide() end
			local prow, todo = petRows(v)
			h.have:SetText("")
			h.state:SetText(UnitExists("pet") and (todo == 0 and "|cff40ff40All set|r" or (todo .. " to see to")) or "")
			y = y + 26
			for _, pr in ipairs(prow) do
				local st = steps:Get()
				st.entry = { pet = pr }
				st:ClearAllPoints()
				st:SetPoint("TOPLEFT", c, "TOPLEFT", 0, -y)
				st:SetWidth(width)
				st.num:SetText(pr.num)
				if pr.portrait then SetPortraitTexture(st.icon, "pet") else st.icon:SetTexture(pr.icon) end
				st.icon:SetDesaturated(false)
				st.name:SetWidth(width - 244)
				st.name:SetText(pr.name)
				st.source:SetWidth(width - 244)
				st.source:SetText(pr.source or "")
				local extra = math.max(0, math.ceil(st.source:GetStringHeight()) - 13)
				st:SetHeight(34 + extra)
				st.state:SetText(pr.state or "")
				st.how:SetText(pr.how or "")
				st.band:SetTexture(1, 1, 1, 0.03)
				y = y + 36 + extra
			end
			y = y + 6
		end
		area:SetContentHeight(y)
		setShown(empty, #v.rows == 0)
	end

	local function load()
		-- The lists work without the realm's help; the stage and the Journal links need it.
		G.LearnInstances()
		if QueryQuestsCompleted and not haveCompleted then QueryQuestsCompleted() end
		render()
	end

	local function shown() return panel:IsVisible() end
	local function later(delay)
		J.Debounce("gearbis-render", delay or 0.3, function () if shown() then render() end end)
	end

	-- what changes the list; enchanting what you wear (UNIT_INVENTORY_CHANGED) and glyphs too, only while the
	-- tab shows
	local events = CreateFrame("Frame")
	for _, e in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "BAG_UPDATE", "PLAYER_LEVEL_UP", "ACTIVE_TALENT_GROUP_CHANGED",
			"CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "QUEST_QUERY_COMPLETE", "UNIT_INVENTORY_CHANGED",
			"GLYPH_ADDED", "GLYPH_REMOVED", "GLYPH_UPDATED", "UNIT_PET", "PET_TALENT_UPDATE", "UNIT_HAPPINESS" }) do
		events:RegisterEvent(e)
	end
	events:RegisterEvent("SKILL_LINES_CHANGED")
	-- a weapon skill you were missing, now in the skill list (every skill-up sends the event, and so does a build)
	local function learnedWeapon()
		for _, e in ipairs(weaponButton.missing or {}) do
			if G.KnowsWeaponSkill(e.spell) then return true end
			for i = 1, (GetNumSkillLines() or 0) do
				local name, header = GetSkillLineInfo(i)
				if not header and name == G.weaponSkills[e.spell][3] then return true end
			end
		end
		return false
	end
	events:SetScript("OnEvent", function (self, event, unit)
		if event == "UNIT_INVENTORY_CHANGED" and unit ~= "player" then return end
		if event == "SKILL_LINES_CHANGED" and not (weaponButton.missing and shown() and learnedWeapon()) then return end
		if event == "QUEST_QUERY_COMPLETE" then
			local done = {}
			if GetQuestsCompleted then GetQuestsCompleted(done) end
			completed, haveCompleted = done, true
		end
		if shown() then later(event == "BAG_UPDATE" and 0.8 or 0.3) end
	end)
	G.RefreshTab = function () if shown() then later() end end
	J.On("ITEM_INFO", function () if shown() then later(0.5) end end)
	J.On("READY", function () noServer = false; if shown() then load() end end)
	J.On("NO_SERVER", function () noServer = true; if shown() then load() end end)
	J.On("QUESTS_CHANGED", function ()
		if shown() then J.Debounce("gearbis-completed", 3.0, function () if QueryQuestsCompleted then QueryQuestsCompleted() end end) end
	end)

	return load
end

-----------------------------------------
-- item tooltips everywhere: "On your gear list: Roll Need" on an item that's an upgrade for you, and on a
-- token that becomes one; "Keep this: upgrades to ..." on a dungeon set's blue piece worth trading in. Worked out for your active talents (or the role you picked), and kept until your
-- gear, bags, level, talents, professions or stage change.

local tipView, tipDirty = nil, true
-- A build takes long enough to feel, and most of what these events say changes nothing on the list (loot that
-- isn't gear): so they only ask for a look, at the next question, at what the list was built from.
local look = {}      -- bags, worn, skills, sides
local tipState       -- the Journal's progression stage at the build
local tipWait        -- something you wear the client didn't know yet, so its stats are missing: its link

-- The bags count only for the gear the list knows (which of it you carry), not for what else is in them.
local function bagsDiffer(view)
	local now = {}
	for bag = 0, 4 do
		for i = 1, (GetContainerNumSlots(bag) or 0) do
			local link = GetContainerItemLink(bag, i)
			local id = link and tonumber(link:match("item:(%d+)"))
			if id and not now[id] and G.Item(id) then
				if not view.bags[id] then return true end
				now[id] = true
			end
		end
	end
	for id in pairs(view.bags) do
		if not now[id] and G.Item(id) then return true end
	end
	return false
end
-- By link: an enchant or a gem put in something you wear changes it too.
local function wornDiffer(view)
	for slot = 1, 18 do
		local was = view.worn[slot]
		if GetInventoryItemLink("player", slot) ~= (was and was.link or nil) then return true end
	end
	return false
end
-- Your professions, as far as the skill list shows them: the build opens its closed headers to read them, which
-- sends the same event again, so a look mustn't (CHAT_MSG_SKILL covers a closed one).
local professionByName = {}
for id, name in pairs(G.PROFESSIONS) do professionByName[name] = id end
local function skillsDiffer(view)
	local seen, closed = {}, false
	for i = 1, (GetNumSkillLines and GetNumSkillLines() or 0) do
		local name, header, expanded, rank, _, modifier = GetSkillLineInfo(i)
		if header then
			closed = closed or not expanded
		elseif professionByName[name] then
			local id = professionByName[name]
			if view.skills[id] ~= (rank or 0) + (modifier or 0) then return true end
			seen[id] = true
		end
	end
	if closed then return false end
	for id in pairs(view.skills) do
		if not seen[id] then return true end
	end
	return false
end

local function tipsStale(view)
	if view.level ~= UnitLevel("player") or tipState ~= J.state then return true end
	if tipWait and GetItemInfo(tipWait) then return true end
	if look.worn then
		if wornDiffer(view) then return true end
		look.worn = nil
	end
	if look.bags then
		if bagsDiffer(view) then return true end
		look.bags = nil
	end
	if look.skills then
		if skillsDiffer(view) then return true end
		look.skills = nil
	end
	if look.sides then
		if view.phase == 1 and G.ShattrathSide() ~= view.shattrath then return true end
		look.sides = nil
	end
	return false
end

local function viewForTips()
	-- below the level gearing starts at, the list is a preview, which judges nothing: no build for that
	local level = UnitLevel("player")
	if level < G.READY[G.Phase(level)] then return nil end
	if tipDirty or not tipView or tipsStale(tipView) then
		local db = JournalGearGuideCharDB or {}
		local choice = (db.choice == "other") and "active" or db.choice
		if not G.learned then
			G.learned = true
			G.LearnInstances()
		end
		local _, class = UnitClass("player")
		if not G.HasList(class, level) then
			tipView = nil
		else
			tipView = G.Build(choice or "active", stage())
		end
		tipDirty, tipState, tipWait = false, J.state, nil
		look.bags, look.worn, look.skills, look.sides = nil, nil, nil, nil
		for _, w in pairs(tipView and tipView.worn or {}) do
			if not w.quality then tipWait = w.link end
		end
	end
	return tipView
end

-- The lines go in after every other addon's (Pawn's included). The game fills a bag slot's or a worn item's tooltip
-- again several times a second while you hover over it, so they go in as part of each filling (hooks on what fills it,
-- set once everything has loaded, so they run after the other addons'), or they'd blink; on the next frame for
-- anything else.
local pending = {}
local written = {}      -- the tooltips that have them since they were last cleared
local function write(tip, e)
	written[tip] = true
	if e.need then tip:AddLine("|cffffd200On your gear list:|r |cff00ff00Roll Need|r") end
	if e.becomes then
		local names = {}
		for _, other in ipairs(e.becomes) do
			table.insert(names, GetItemInfo(other) or (G.Item(other) and G.Item(other).name) or ("item " .. other))
		end
		tip:AddLine("Exchange it for: " .. table.concat(names, ", "), 1, 1, 1, true)
	end
	local k = e.keep
	if k then
		tip:AddLine("|cffffd200Keep this:|r |cff00ff00upgrades to " .. (GetItemInfo(k.up) or k.name) .. "|r")
		local with = table.concat(k.with, " and ")
		tip:AddLine((with ~= "" and ("Trade in with " .. with .. ": ") or "Trade in: ") .. k.title, 1, 1, 1, true)
		if k.needed then tip:AddLine("Needed on the way to " .. k.needed, 1, 1, 1, true) end
		if k.stage then tip:AddLine("Opens at Stage " .. k.stage, 1, 0.4, 0.4) end
	end
	tip:Show()
end

local FILLERS = { "SetBagItem", "SetInventoryItem", "SetHyperlink", "SetLootItem", "SetLootRollItem", "SetMerchantItem",
	"SetBuybackItem", "SetQuestItem", "SetQuestLogItem", "SetAuctionItem", "SetAuctionSellItem", "SetGuildBankItem",
	"SetInboxItem", "SetSendMailItem", "SetTradePlayerItem", "SetTradeTargetItem", "SetTradeSkillItem" }
-- These don't always let the tooltip say which item it is while they fill it: then the game is asked for the link.
local LINKS = {
	SetLootRollItem = function (roll) return GetLootRollItemLink(roll) end,
	SetLootItem = function (slot) return GetLootSlotLink(slot) end,
	SetQuestItem = function (kind, i) return GetQuestItemLink(kind, i) end,
	SetQuestLogItem = function (kind, i) return GetQuestLogItemLink(kind, i) end,
}
local linesFor
local function filled(tip, link)
	if not tip:IsShown() then return end
	local e = pending[tip]
	pending[tip] = nil
	if not e and link and not written[tip] then e = linesFor(link) end
	if e then write(tip, e) end
end
local hooked = false
local adder = CreateFrame("Frame")
adder:Hide()
adder:SetScript("OnUpdate", function (self)
	self:Hide()
	if not hooked then
		hooked = true
		for _, tip in ipairs({ GameTooltip, ItemRefTooltip }) do
			for _, name in ipairs(FILLERS) do
				local getLink = LINKS[name]
				if tip[name] then
					hooksecurefunc(tip, name, function (self, ...) filled(self, getLink and getLink(...)) end)
				end
			end
		end
	end
	for tip, e in pairs(pending) do
		pending[tip] = nil
		local _, link = tip:GetItem()
		if tip:IsShown() and link == e.link then write(tip, e) end
	end
end)

-- What a tooltip says about an item, kept while the list it was worked out from stands: the same item is asked about
-- several times a second while you hover over it.
local answers, answersFor = {}, nil
local NOTHING = {}
local function answerFor(id)
	local view = viewForTips()
	if view ~= answersFor then answers, answersFor = {}, view end
	if not view then return NOTHING end
	local a = answers[id]
	if not a then
		local row, becomes = G.Verdict(view, id)
		local keep = G.Keep(view, id, haveCompleted and completed or nil)
		a = (row or becomes or keep) and { need = row or becomes, becomes = becomes, keep = keep } or NOTHING
		answers[id] = a
	end
	return a
end

-- What to write for an item, or nil.
linesFor = function (link)
	local id = link and tonumber(link:match("item:(%d+)"))
	if not id then return nil end
	local ok, a = pcall(answerFor, id)
	if not ok or a == NOTHING then return nil end
	return { link = link, need = a.need, becomes = a.becomes, keep = a.keep }
end

local function onTooltipItem(tip)
	local _, link = tip:GetItem()
	local e = linesFor(link)
	if not e then return end
	pending[tip] = e
	adder:Show()
end
local function onTooltipCleared(tip) pending[tip], written[tip] = nil, nil end

for _, tip in ipairs({ GameTooltip, ItemRefTooltip }) do
	if tip then
		tip:HookScript("OnTooltipSetItem", onTooltipItem)
		tip:HookScript("OnTooltipCleared", onTooltipCleared)
	end
end

local tipEvents = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_EQUIPMENT_CHANGED", "PLAYER_LEVEL_UP", "ACTIVE_TALENT_GROUP_CHANGED",
		"CHARACTER_POINTS_CHANGED", "PLAYER_TALENT_UPDATE", "QUEST_QUERY_COMPLETE", "PLAYER_ENTERING_WORLD",
		"BAG_UPDATE", "UNIT_INVENTORY_CHANGED", "SKILL_LINES_CHANGED", "CHAT_MSG_SKILL", "UPDATE_FACTION" }) do
	tipEvents:RegisterEvent(e)
end
local LOOKS = { BAG_UPDATE = "bags", UNIT_INVENTORY_CHANGED = "worn", SKILL_LINES_CHANGED = "skills", UPDATE_FACTION = "sides" }
tipEvents:SetScript("OnEvent", function (self, event, arg)
	-- (everything has loaded: the hooks above go in on the next frame)
	if event == "PLAYER_ENTERING_WORLD" then adder:Show() end
	if event == "UNIT_INVENTORY_CHANGED" and arg ~= "player" then return end
	if LOOKS[event] then
		look[LOOKS[event]] = true
	elseif event == "CHAT_MSG_SKILL" then
		-- (a weapon skill's too: only a profession's counts)
		for name in pairs(professionByName) do
			if arg and arg:find(name, 1, true) then tipDirty = true end
		end
	else
		tipDirty = true
	end
end)
J.On("READY", function () tipDirty = true end)
G.MarkTipsDirty = function () tipDirty = true end

-- For other addons (DialogueUI) and the upgrade arrows: the same answer as the tooltip line, for your active
-- talents (or the list picked in the tab) at your progression stage.
-- G.IsUpgrade(item[, carried]): item is an id or a link. Returns the row it's an upgrade for, or nil plus, for
-- a token, the items it becomes that are upgrades. carried: it's in your bags, so the question is whether it
-- beats what you wear (without it, an item you already have is never an upgrade).
-- G.Knows(item): true when the list can judge the item at all (from level 55, an item or token it knows);
-- where it can't, an arrow may fall back to Pawn.
local function itemId(item)
	if type(item) == "number" then return item end
	return item and tonumber(tostring(item):match("item:(%d+)"))
end
function G.IsUpgrade(item, carried)
	local id = itemId(item)
	if not id then return nil end
	local ok, row, becomes = pcall(function () return G.Verdict(viewForTips(), id, carried) end)
	if not ok then return nil end
	return row, becomes
end
function G.Knows(item)
	local id = itemId(item)
	-- (any expansion's item: Classic's, The Burning Crusade's or Wrath's, so the list judges them, not Pawn)
	if not id or not (G.Item(id) or (G.tokens and G.tokens[id])) then return false end
	local ok, view = pcall(viewForTips)
	return ok and view ~= nil and not view.preview
end
G.Stage = stage

local load
Journal.RegisterTab({
	key = "gear", name = "Gear Guide", order = 23, icon = "Interface\\Icons\\INV_Chest_Plate16",
	build = function (panel) load = build(panel) end,
	onShow = function () if load then load() end end,
})

-- DragonUI's micro menu: a Gear Guide button that opens the tab, when DragonUI can take one
-- (DragonUI.RegisterMicroButton), right of Progression's when that's there too (it loads first: OptionalDeps).
-- DragonUI's micro menu options show or hide it.
local D = _G.DragonUI
if D and D.RegisterMicroButton and not _G.JournalGearGuideMicroButton then
	local ART = "Interface\\AddOns\\JournalGearGuide\\Textures\\MicroButton"
	-- Four 64x82 states across the top of a 256x256 sheet, as DragonUI's Professions button.
	local function cell(i) return { (i - 1) * 0.25, i * 0.25, 0, 0.3203125, ART } end

	local btn = CreateFrame("Button", "JournalGearGuideMicroButton", UIParent)
	btn:SetSize(32, 40)
	btn:Hide()
	btn:SetNormalTexture(ART)
	btn:SetPushedTexture(ART)
	btn:SetDisabledTexture(ART)
	btn:SetHighlightTexture(ART)
	btn:RegisterForClicks("LeftButtonUp")
	btn:SetScript("OnClick", function () J.ToggleSection("gear") end)
	btn:SetScript("OnEnter", function (self)
		if SHOW_NEWBIE_TIPS == "1" then
			GameTooltip_SetDefaultAnchor(GameTooltip, self)
		else
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		end
		GameTooltip:SetText("Gear Guide", 1, 1, 1)
		GameTooltip:AddLine("Your best gear, slot by slot, and where to get it.", NORMAL_FONT_COLOR.r, NORMAL_FONT_COLOR.g,
			NORMAL_FONT_COLOR.b, true)
		GameTooltip:Show()
	end)
	btn:SetScript("OnLeave", function () GameTooltip:Hide() end)
	-- the lighter helmet drawn over the one showing (normal or pressed), exactly on it: not added to it, and not
	-- moved by the pressed offset (which showed two helmets)
	local function alignHighlight(self)
		local hl = self:GetHighlightTexture()
		local shown = (self:GetButtonState() == "PUSHED") and self:GetPushedTexture() or self:GetNormalTexture()
		if not (hl and shown) then return end
		hl:SetBlendMode("BLEND")
		hl:ClearAllPoints()
		-- (the pressed art sits one art pixel lower right: half a pixel at the button's size)
		local d = (self:GetButtonState() == "PUSHED") and 0.5 or 0
		hl:SetPoint("TOPLEFT", shown, "TOPLEFT", d, -d)
		hl:SetPoint("BOTTOMRIGHT", shown, "BOTTOMRIGHT", d, -d)
	end
	btn:HookScript("OnEnter", function (self)
		alignHighlight(self)
		if J.Debounce then J.Debounce("gearguide-micro-hl", 0.01, function () alignHighlight(self) end) end
	end)

	D.RegisterMicroButton(btn, { after = "LFD", label = "Gear Guide",
		art = { Up = cell(1), Down = cell(2), Mouseover = cell(3), Disabled = cell(4) } })

	-- Pressed while the journal shows the tab, as the stock buttons are while their window is open: locked
	-- (so letting go of the mouse doesn't undo it), and checked a moment later, once the Journal has switched.
	local function apply()
		local on = JournalFrame and JournalFrame:IsShown() and J.view and J.view.section == "gear"
		if on then btn:SetButtonState("PUSHED", 1) else btn:SetButtonState("NORMAL") end
	end
	local function sync()
		if J.Debounce then J.Debounce("gearguide-micro", 0.05, apply) else apply() end
	end
	hooksecurefunc(J, "Show", sync)
	if J.ToggleSection then hooksecurefunc(J, "ToggleSection", sync) end
	if JournalFrame then
		JournalFrame:HookScript("OnShow", sync)
		JournalFrame:HookScript("OnHide", sync)
	end
end

-- The window's title names the expansion of the list (the Journal names it after the tab). Set on each render,
-- and again a moment after the Journal shows or switches to the tab (/gear, the micro button), since the Journal
-- sets its own title after the tab has drawn.
function G.SetWindowTitle(rendering)
	if not (JournalFrame and JournalFrame.title) then return end
	if not rendering and not (JournalFrame:IsShown() and J.view and J.view.section == "gear") then return end
	JournalFrame.title:SetText("Gear Guide: " .. (G.EXPANSION_NAMES[G.Phase(UnitLevel("player"))] or "Classic"))
end
do
	local function retitle()
		if J.Debounce then J.Debounce("gearguide-title", 0.05, function () G.SetWindowTitle() end) else G.SetWindowTitle() end
	end
	if J.Show then hooksecurefunc(J, "Show", retitle) end
	if J.ToggleSection then hooksecurefunc(J, "ToggleSection", retitle) end
	if JournalFrame then JournalFrame:HookScript("OnShow", retitle) end
end

SLASH_JOURNALGEARGUIDE1 = "/gear"
SLASH_JOURNALGEARGUIDE2 = "/bis"
SlashCmdList.JOURNALGEARGUIDE = function (msg)
	local test = (msg or ""):lower():match("^%s*test%s*(.-)%s*$")
	if test then return G.TestDate(test) end
	local set2 = (msg or ""):lower():match("^%s*set2%s*(.-)%s*$")
	if set2 then
		if set2 == "early" or set2 == "late" then
			JournalGearGuideDB = JournalGearGuideDB or {}
			JournalGearGuideDB.set2Late = set2 == "late" or nil
			tipDirty = true
			if G.RefreshTab then G.RefreshTab() end
		end
		return DEFAULT_CHAT_FRAME:AddMessage("|cffffd200Gear Guide:|r the dungeon set upgrades (Darkmantle and the like) open "
			.. (G.Set2Stage() > 0 and "at stage 3. /gear set2 early: from the start." or "from the start. /gear set2 late: at stage 3."))
	end
	J.ToggleSection("gear")
end
