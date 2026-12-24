-- A death knight's own parts: the rune each weapon should carry, by hand and level, and which Blood list opens.
-- usage: lua5.1 tools/tests/runes.lua JournalGearGuide
local DIR = arg[1] or "JournalGearGuide"
local LEVEL, WORN, TALENT = 80, {}, nil
local frame = setmetatable({}, { __index = function () return function () end end })
function CreateFrame() return frame end
function UnitClass() return "Death Knight", "DEATHKNIGHT" end
function UnitRace() return "Human", "Human" end
function UnitFactionGroup() return "Alliance" end
function UnitLevel() return LEVEL end
function GetPVPLifetimeStats() return 0, 0, 0 end
function GetInventoryItemLink(_, slot) return WORN[slot] end
function GetContainerNumSlots() return 0 end
function GetContainerItemLink() return nil end
-- a two-hander 1, a one-hander 2
function GetItemInfo(link)
	local id = tonumber(tostring(link):match("item:(%d+)") or link)
	if id == 40384 then return "Betrayer of Humanity", link, 4, 226, 80, "Weapon", "Two-Handed Axes", 1, "INVTYPE_2HWEAPON" end
	if id == 40189 then return "Angry Dread", link, 4, 213, 80, "Weapon", "One-Handed Maces", 1, "INVTYPE_WEAPON" end
end
function GetItemIcon() end
function GetSpellInfo(id) return "spell " .. tostring(id) end
function GetItemCount() return 0 end
function GetNumSkillLines() return 0 end
function GetSkillLineInfo() end
function GetNumTalentTabs() return 3 end
function GetTalentTabInfo(tab) return ({ "Blood", "Frost", "Unholy" })[tab], nil, tab == 1 and 51 or 10 end
function GetNumTalents(tab) return (tab == 1 and TALENT) and 1 or 0 end
function GetTalentInfo() return TALENT, nil, 1, 1, 1 end
function GetActiveTalentGroup() return 1 end
function GetNumTalentGroups() return 1 end
function GetGlyphSocketInfo() return false end
function GetHitModifier() return 0 end
function GetSpellHitModifier() return 0 end
function GetExpertise() return 0 end
function GetArmorPenetration() return 0 end
function GetCombatRating() return 0 end
function GetCombatRatingBonus() return 0 end
for _, f in ipairs({ "Data.lua", "Profiles.lua", "Curated.lua", "Engine.lua", "Extras.lua", "DataTBC.lua", "DataWotLK.lua", "Enhance.lua" }) do
	loadfile(DIR .. "/" .. f)("JournalGearGuide", {})
end
local G, bad = JournalGearGuide, 0
local function expect(what, got, want)
	if got ~= want then bad = bad + 1 end
	print((got == want and "ok    " or "WRONG ") .. what .. ": " .. tostring(got) .. (got == want and "" or " (wanted " .. tostring(want) .. ")"))
end
local function rune(profile, level, key, link)
	LEVEL, WORN = level, { [16] = link, [17] = key == "OH" and link or nil }
	local v = G.Build(profile, 13)
	for _, r in ipairs(v.rows) do
		if r.row.key == key then
			local e = r.enchant
			return e and e.now and (G.enchantNames[e.now.e] .. " " .. e.state) or "nothing", e and e.later and G.enchantNames[e.later.e]
		end
	end
end
local TWO, ONE = "item:40384:0", "item:40189:0"
for _, t in ipairs({
	{ "DEATHKNIGHT_BLOOD", 55, "MH", TWO, "Rune of Razorice none", "Rune of the Fallen Crusader" },
	{ "DEATHKNIGHT_BLOOD", 70, "MH", TWO, "Rune of the Fallen Crusader none" },
	{ "DEATHKNIGHT_BLOOD", 80, "MH", "item:40384:3368", "Rune of the Fallen Crusader good" },
	{ "DEATHKNIGHT_BLOOD", 80, "MH", "item:40384:3370", "Rune of the Fallen Crusader weak" },
	{ "DEATHKNIGHT_UNHOLY", 55, "MH", TWO, "Rune of Cinderglacier none", "Rune of the Fallen Crusader" },
	{ "DEATHKNIGHT_UNHOLY", 80, "MH", TWO, "Rune of the Fallen Crusader none" },
	{ "DEATHKNIGHT_FROST", 60, "MH", ONE, "Rune of Razorice none" },
	{ "DEATHKNIGHT_FROST", 60, "OH", ONE, "Rune of Cinderglacier none", "Rune of the Fallen Crusader" },
	{ "DEATHKNIGHT_FROST", 80, "MH", ONE, "Rune of Razorice none" },
	{ "DEATHKNIGHT_FROST", 80, "OH", ONE, "Rune of the Fallen Crusader none" },
	{ "DEATHKNIGHT_TANK", 58, "MH", TWO, "Rune of Spellshattering none", "Rune of the Stoneskin Gargoyle" },
	{ "DEATHKNIGHT_TANK", 70, "MH", TWO, "Rune of Swordshattering none", "Rune of the Stoneskin Gargoyle" },
	{ "DEATHKNIGHT_TANK", 80, "MH", TWO, "Rune of the Stoneskin Gargoyle none" },
}) do
	local now, later = rune(t[1], t[2], t[3], t[4])
	expect(t[1] .. " level " .. t[2] .. " " .. t[3], now, t[5])
	expect("  better later", later, t[6])
end
WORN = {}
expect("Blood without Spell Deflection", (G.TalentProfile(1)), "DEATHKNIGHT_BLOOD")
TALENT = "Spell Deflection"
expect("Blood with Spell Deflection", (G.TalentProfile(1)), "DEATHKNIGHT_TANK")
for _, l in ipairs({ 55, 60, 61, 70, 71, 80 }) do expect("a list at level " .. l, G.HasList("DEATHKNIGHT", l), true) end
print(bad == 0 and "all right" or bad .. " wrong")
os.exit(bad == 0 and 0 or 1)
