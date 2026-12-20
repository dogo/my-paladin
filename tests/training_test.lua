local addon = {}
function issecretvalue() return false end
function InCombatLockdown() return false end
local level = 34
function UnitLevel() return level end
local names = { [20101] = "Benediction", [25956] = "Improved Judgement", [1311074] = "Sanctified Judgement",
    [20375] = "Seal of Command", [26022] = "Pursuit of Justice", [20117] = "Conviction", [1311087] = "Sacred Arbiter",
    [20111] = "Two-Handed Weapon Specialization", [20049] = "Vengeance", [20066] = "Repentance",
    [9453] = "Unyielding Faith", [20262] = "Divine Strength", [642] = "Divine Shield", [4987] = "Cleanse" }
C_Spell = { GetSpellName = function(id) return names[id] or ("Spell" .. id) end }
local learned = {}
function addon.GetLearnedSpell(name) return name ~= "Divine Shield" and name ~= "Cleanse" or learned[name] end
-- The live character on 2026-12-20: 25 points, 5 of them in Divine Strength by mistake.
local talents = {
    { spellID = 9453, rank = 1 }, { spellID = 20375, rank = 1 }, { spellID = 20111, rank = 2 },
    { spellID = 26022, rank = 2 }, { spellID = 1311087, rank = 1 }, { spellID = 1311074, rank = 3 },
    { spellID = 20117, rank = 3 }, { spellID = 25956, rank = 2 }, { spellID = 20101, rank = 5 },
    { spellID = 20262, rank = 5 },
}
for index, talent in ipairs(talents) do talent.name = names[talent.spellID]; talent.nodeID = 100 + index end
local stagedRequested
function addon.GetTalentRanks(staged) stagedRequested = staged; return talents end
local unspent = 1
C_Traits = { GetTreeCurrencyInfo = function() return { { quantity = unspent } } end }
assert(loadfile("MyPaladin/Training.lua"))("MyPaladin", addon)

local summary, details = addon.GetTrainingReport()
assert(summary == "Train: Divine Shield. Talents: 5 point(s) differ from the guide", summary)
local text = table.concat(details, "\n")
assert(text:find("Talents outside the guide order: Divine Strength +5", 1, true), text)
assert(text:find("Guide expects instead: Repentance +1, Two-Handed Weapon Specialization +1, Vengeance +3", 1, true), text)
assert(text:find("Next talent point in the guide: Two-Handed Weapon Specialization", 1, true), text)

-- Glow: with a free point, the first guide talent the character lacks (Two-Handed, node 103).
assert(addon.GetTalentToGlow(1, 2) == 103 and stagedRequested == true, "Glow must follow staged clicks")
unspent = 0
assert(addon.GetTalentToGlow(1, 2) == nil, "No glow without unspent points")
unspent = 1
addon.AttachTalentGlow() -- talent window not loaded: must not fail

local said = {}
local function say(line) said[#said + 1] = line end
addon.CheckTraining(say)
addon.CheckTraining(say)
assert(#said == 1, "Unchanged summary must be announced once")

-- Following the guide exactly: 25 points as the guide orders them, Deflection allowed for Benediction.
names[20050] = "Deflection"
talents = { { spellID = 20050, rank = 5, name = "Deflection" }, { spellID = 25956, rank = 2 }, { spellID = 1311074, rank = 3 },
    { spellID = 20375, rank = 1 }, { spellID = 26022, rank = 2 }, { spellID = 20117, rank = 3 }, { spellID = 1311087, rank = 1 },
    { spellID = 20111, rank = 3 }, { spellID = 20049, rank = 3 }, { spellID = 20066, rank = 1 }, { spellID = 9453, rank = 1 } }
for _, talent in ipairs(talents) do talent.name = talent.name or names[talent.spellID] end
learned["Divine Shield"] = true
summary, details = addon.GetTrainingReport()
assert(summary == nil, summary)
assert(table.concat(details, "\n"):find("Next talent point in the guide: Spell1311084", 1, true))

level = 42
summary = addon.GetTrainingReport()
assert(summary and summary:find("Train: Cleanse", 1, true), "Abilities unlock by level")
level = 60
summary, details = addon.GetTrainingReport()
assert(summary == nil and details == nil, "The leveling guide stops at 60")
print("training tests passed")
