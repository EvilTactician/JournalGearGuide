-- Checks the upgrade arrow on armor where Pawn decides (Arrows.lua): heavier than what you wear counts, lighter only
-- from level 55, and never armor your class can't wear yet.
--
-- usage: lua5.1 tools/tests/arrows.lua <addon folder>     (from anywhere; exits 1 when something is wrong)

local DIR = arg[1] or "JournalGearGuide"
local ME = { class = "PALADIN", level = 25 }
local none = setmetatable({}, { __index = function () return function () end end })
function CreateFrame() return none end
function hooksecurefunc() end
function GetTime() return 0 end
MerchantFrame = none
function UnitClass() return "x", ME.class end
function UnitLevel() return ME.level end
-- (another language's names: the order is what counts)
local TYPES = { [0] = "Verschiedenes", "Stoff", "Leder", "Schwere Ruestung", "Platte" }
function GetAuctionItemSubClasses() return TYPES[0], TYPES[1], TYPES[2], TYPES[3], TYPES[4], "Schilde" end
-- an item here is "type:score:slot"
local function parts(link) local t, s, loc = link:match("^(%d):([%d.]+):(.+)$"); return tonumber(t), tonumber(s), loc end
function GetItemInfo(link) local t, _, loc = parts(link); return link, link, 2, 20, 20, "Ruestung", TYPES[t], 1, loc end
function GetInventoryItemLink() return ME.worn end
local SCALE = '"Wowhead":Test'
local function data(link) local _, s = parts(link); return { Values = { { SCALE, s } } } end
PawnGetItemData = data
function PawnGetItemDataForInventorySlot() return data(ME.worn) end
JournalGearGuide = { IsUpgrade = function () end, Knows = function () return false end }
assert(loadfile(DIR .. "/Arrows.lua"))()

local wrong, checks = 0, 0
local function check(class, level, worn, new, want, slot)
	ME.class, ME.level, ME.worn = class, level, worn and (worn .. ":" .. (slot or "INVTYPE_SHOULDER"))
	local got = JournalGearGuide.ShowsArrow(new .. ":" .. (slot or "INVTYPE_SHOULDER"), true)
	checks = checks + 1
	if got ~= want then
		wrong = wrong + 1
		print(("WRONG: %s %d wearing %s, new %s: %s"):format(class, level, tostring(worn), new, tostring(got)))
	end
end
check("PALADIN", 25, "2:1.1", "3:3.7", true)    -- mail over leather
check("PALADIN", 25, "2:3.7", "3:1.1", false)   -- heavier, but scores lower
check("PALADIN", 25, "3:1.1", "3:3.7", true)
check("PALADIN", 25, "3:1.1", "2:3.7", false)   -- lighter while levelling
check("PALADIN", 54, "4:1.1", "1:3.7", false)
check("PALADIN", 55, "4:1.1", "1:3.7", true)    -- lighter from 55
check("WARRIOR", 62, "4:1.1", "2:3.7", true)
check("WARRIOR", 62, "4:3.7", "2:1.1", false)
check("PALADIN", 39, "3:1.1", "4:3.7", false)   -- plate before 40
check("PALADIN", 40, "3:1.1", "4:3.7", true)
check("PALADIN", 39, nil, "4:3.7", false)       -- nor in an empty slot
check("PALADIN", 39, nil, "3:3.7", true)
check("SHAMAN", 39, "2:1.1", "3:3.7", false)
check("HUNTER", 40, "2:1.1", "3:3.7", true)
check("ROGUE", 80, "2:1.1", "3:3.7", false)
check("PRIEST", 70, "1:1.1", "2:3.7", false)
check("DEATHKNIGHT", 55, "3:1.1", "4:3.7", true)
check("PALADIN", 25, "0:0.1", "3:3.7", true)    -- over something that's none of the four
check("PRIEST", 25, "1:1.1", "1:3.7", true, "INVTYPE_CLOAK")
check("PALADIN", 25, "1:1.1", "1:3.7", true, "INVTYPE_CLOAK")
print(checks .. " checks, " .. wrong .. " wrong")
os.exit(wrong == 0 and 0 or 1)
