local _, addon = ...

-- Forever leveling guide (dps-leveling-tips, reviewed 2026-12-20): talent order as {spellID, target rank}.
local TALENT_ORDER = {
    { 20101, 5 }, { 25956, 2 }, { 1311074, 3 }, { 20375, 1 }, { 26022, 2 }, { 20117, 2 }, { 1311087, 1 },
    { 20111, 3 }, { 20117, 3 }, { 20049, 3 }, { 20066, 1 }, { 9453, 1 }, { 1311084, 5 }, { 1310735, 1 },
    { 20262, 5 }, { 20224, 5 }, { 1237268, 2 }, { 20257, 5 }, { 20189, 2 },
}
-- Swaps the guide allows: talent taken -> guide talent it replaces.
local ALTERNATES = { Deflection = "Benediction", Vindication = "Unyielding Faith", Reverence = "Precision" }
-- Mandatory abilities {level, spellID}; Exorcism is left out because the guide makes it conditional.
local TRAINING = {
    { 1, 20154 }, { 1, 635 }, { 4, 19740 }, { 4, 20271 }, { 6, 679 }, { 6, 21082 }, { 8, 853 }, { 16, 7294 },
    { 18, 1044 }, { 20, 26573 }, { 20, 20375 }, { 20, 19750 }, { 34, 642 }, { 42, 4987 }, { 44, 24275 },
}
local lastSummary

local function Name(spellID)
    local ok, name = pcall(C_Spell.GetSpellName, spellID)
    return ok and type(name) == "string" and not issecretvalue(name) and name or ("spell " .. spellID)
end

local function ExpectedRanks(points)
    local ranks = {}
    for _, step in ipairs(TALENT_ORDER) do
        local id, target = step[1], step[2]
        local take = math.min(target - (ranks[id] or 0), points)
        if take > 0 then ranks[id] = (ranks[id] or 0) + take; points = points - take end
    end
    return ranks
end

-- First talent in the guide order that the character still lacks.
local function NextTalent(actual)
    for _, step in ipairs(TALENT_ORDER) do
        if (actual[step[1]] or 0) < step[2] then return step[1] end
    end
end

-- Ranks per guide talent (allowed swaps counted as the guide talent), total points and node per talent.
local function ActualRanks(talents)
    local byName = {}
    for _, step in ipairs(TALENT_ORDER) do byName[Name(step[1])] = step[1] end
    local actual, nodes, points = {}, {}, 0
    for _, talent in ipairs(talents) do
        local id = byName[ALTERNATES[talent.name] or ""] or talent.spellID
        actual[id] = (actual[id] or 0) + talent.rank
        nodes[id] = nodes[id] or talent.nodeID
        points = points + talent.rank
    end
    return actual, points, nodes
end

-- Returns a short summary (nil when everything matches) and the detail lines.
function addon.GetTrainingReport()
    local level = UnitLevel("player")
    if type(level) ~= "number" or issecretvalue(level) or level >= 60 then return nil, nil end
    local missingSpells = {}
    for _, entry in ipairs(TRAINING) do
        if entry[1] <= level and not addon.GetLearnedSpell(Name(entry[2])) then
            missingSpells[#missingSpells + 1] = Name(entry[2])
        end
    end
    local details, parts = {}, {}
    if #missingSpells > 0 then
        parts[#parts + 1] = "Train: " .. table.concat(missingSpells, ", ")
        details[#details + 1] = "Train (leveling guide, level " .. level .. "): " .. table.concat(missingSpells, ", ")
    end
    local talents = addon.GetTalentRanks()
    if not talents then
        details[#details + 1] = "Talents: tree unavailable"
        return #parts > 0 and table.concat(parts, ". ") or nil, details
    end
    local actual, points = ActualRanks(talents)
    local expected, nextTalent = ExpectedRanks(points), NextTalent(actual)
    local extra, missing, off = {}, {}, 0
    for id, rank in pairs(actual) do
        if rank > (expected[id] or 0) then
            extra[#extra + 1] = Name(id) .. " +" .. (rank - (expected[id] or 0)); off = off + rank - (expected[id] or 0)
        end
    end
    for id, rank in pairs(expected) do
        if rank > (actual[id] or 0) then missing[#missing + 1] = Name(id) .. " +" .. (rank - (actual[id] or 0)) end
    end
    table.sort(extra); table.sort(missing)
    if off > 0 then
        parts[#parts + 1] = "Talents: " .. off .. " point(s) differ from the guide"
        details[#details + 1] = "Talents outside the guide order: " .. table.concat(extra, ", ")
        details[#details + 1] = "Guide expects instead: " .. table.concat(missing, ", ")
    end
    if nextTalent then details[#details + 1] = "Next talent point in the guide: " .. Name(nextTalent) end
    return #parts > 0 and table.concat(parts, ". ") or nil, details
end

-- Announces only when the summary changes; `verbose` prints the full detail (/mp training).
function addon.CheckTraining(say, verbose)
    if InCombatLockdown() then return end
    local summary, details = addon.GetTrainingReport()
    if verbose and not details then
        say("The leveling guide check applies below level 60.")
    elseif verbose then
        say(summary and "Leveling guide check:" or "Talents and training match the leveling guide.")
        for _, line in ipairs(details) do say(line) end
    elseif summary and summary ~= lastSummary then
        say(summary .. ". /mp training for details.")
    end
    lastSummary = summary
end

-- Guide talent to glow in Blizzard's talent window: only with unspent points, counting staged clicks.
function addon.GetTalentToGlow(configID, treeID)
    local level = UnitLevel("player")
    if type(level) ~= "number" or issecretvalue(level) or level >= 60 or not C_Traits then return end
    local ok, currencies = pcall(C_Traits.GetTreeCurrencyInfo, configID, treeID, false)
    local unspent = ok and type(currencies) == "table" and type(currencies[1]) == "table" and currencies[1].quantity
    if type(unspent) ~= "number" or issecretvalue(unspent) or unspent <= 0 then return end
    local talents = addon.GetTalentRanks(true)
    if not talents then return end
    local actual, _, nodes = ActualRanks(talents)
    local id = NextTalent(actual)
    return id and nodes[id]
end

function addon.AttachTalentGlow()
    local frame = PlayerSpellsFrame and PlayerSpellsFrame.TalentsFrame
    if not frame or frame.myPaladinGlow or not addon.ProcGlow then return end
    local glow = addon.ProcGlow(frame)
    if not glow then return end
    frame.myPaladinGlow = glow
    local driver, elapsed = CreateFrame("Frame", nil, frame), 0
    -- Throttled poll while the window is open; it follows staged clicks without depending on trait events.
    driver:SetScript("OnUpdate", function(_, delta)
        elapsed = elapsed + delta
        if elapsed < 0.25 then return end
        elapsed = 0
        local okConfig, configID = pcall(frame.GetConfigID, frame)
        local okTree, treeID = pcall(frame.GetTalentTreeID, frame)
        local nodeID = okConfig and okTree and configID and treeID and addon.GetTalentToGlow(configID, treeID)
        local okButton, button = pcall(frame.GetTalentButtonByNodeID, frame, nodeID)
        if not nodeID or not okButton or not button or not button:IsVisible() then
            glow.anim:Stop(); glow:Hide(); return
        end
        if glow.target ~= button then
            glow.target = button
            glow:ClearAllPoints()
            glow:SetPoint("CENTER", button, "CENTER")
            glow:SetSize(button:GetWidth() * 1.4, button:GetHeight() * 1.4)
            glow:SetFrameLevel(button:GetFrameLevel() + 5)
        end
        if not glow.anim:IsPlaying() then glow:Show(); glow.anim:Play() end
    end)
end
