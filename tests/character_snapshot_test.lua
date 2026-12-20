local addon = {}
local secret = {}
function issecretvalue(value) return value == secret end
local records = {}
function addon.Trace(feature, state, values) records[#records + 1] = { feature = feature, state = state, values = values or {} } end
function UnitLevel() return 42 end
function UnitStat(_, index) return 10, index == 3 and secret or 100 + index end
function UnitAttackPower() return 500, 50, -10 end
function GetCritChance() return 7.5 end
function GetSpellBonusDamage() error("unsupported") end
function GetInventoryItemID(_, slot) return slot == 16 and 12345 or nil end
function GetInventoryItemLink() return "|cff|Hitem:12345|h[Test Blade]|h|r" end
C_ClassTalents = { GetActiveConfigID = function() return 7 end }
C_Spell = { GetSpellName = function(id) return id == 1310735 and "Unsealed Wrath" or "Other" end }
C_Traits = {
    GetConfigInfo = function() return { treeIDs = { 9 } } end,
    GetTreeNodes = function() return { 1, 2 } end,
    GenerateImportString = function() return "EXPORT" end,
    GetNodeInfo = function(_, nodeID)
        return { activeRank = nodeID == 1 and 1 or 0, maxRanks = 1, activeEntry = { entryID = 50 } }
    end,
    GetEntryInfo = function() return { definitionID = 60 } end,
    GetDefinitionInfo = function() return { spellID = 1310735 } end,
}
assert(loadfile("MyPaladin/PlayerState.lua"))("MyPaladin", addon)
addon.TraceCharacter()
local function find(state, detail)
    for _, record in ipairs(records) do
        if record.state == state and (not detail or record.values.detail == detail) then return record.values end
    end
end
assert(find("level").count == 42)
assert(find("stat", "Strength").count == 101)
assert(find("stat", "Stamina").count == nil, "Secret stats must not be recorded")
assert(find("stat", "Attack Power").count == 540)
assert(find("stat", "Holy spell damage").count == nil, "Failing APIs must not stop the snapshot")
assert(find("equip").spell == 12345 and find("equip").count == 16 and find("equip").detail == "Test Blade")
assert(find("talent_export").detail == "EXPORT")
local talent = find("talent")
assert(talent.spell == 1310735 and talent.count == 1 and talent.detail == "Unsealed Wrath 1/1")
local talents = 0
for _, record in ipairs(records) do if record.state == "talent" then talents = talents + 1 end end
assert(talents == 1, "Unranked talents must be skipped")
C_Traits = nil
records = {}
addon.TraceCharacter()
assert(find("talent").detail == "Talent tree unavailable")
print("character snapshot tests passed")
