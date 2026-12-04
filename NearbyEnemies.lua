local _, RPGBB = ...

local nearby = {}
RPGBB.nearbyEnemies = nearby

local listener = CreateFrame("Frame")
local watchers, pool, ranked = {}, {}, {}
local mask, sequence = 0, 0
local dirty, scheduled, rebind = true, false, false
local bits = RPGBB.classificationBits
local ranks = { worldboss = 1, rareelite = 2, rare = 3, elite = 4 }

local membershipEvents = {
    "UNIT_CLASSIFICATION_CHANGED",
    "UNIT_FACTION",
    "UNIT_FLAGS",
    "UNIT_NAME_UPDATE",
    "UNIT_TARGETABLE_CHANGED",
}

local function Flush()
    local refreshIdentity = rebind
    scheduled, rebind = false, false
    if mask ~= 0 then RPGBB:RefreshNearbyRoster(refreshIdentity) end
end

local function Invalidate(unit, identityChanged)
    if unit ~= "target" then dirty = true end
    -- The same token can refer to a new occupant before this batch is displayed.
    if identityChanged and RPGBB.health_bars[unit] then rebind = true end
    if not scheduled then
        scheduled = true
        C_Timer.After(0, Flush)
    end
end

local function MatchRank(unit)
    if
        not UnitExists(unit)
        or UnitPlayerControlled(unit)
        or not UnitCanAttack("player", unit)
    then
        return nil
    end

    local classification = UnitClassification(unit)
    local flag = bits[classification]
    local boss = UnitIsBossMob(unit)
    if
        not (
            (boss and bit.band(mask, bits.boss) ~= 0)
            or (flag and bit.band(mask, flag) ~= 0)
        )
    then
        return nil
    end

    return boss and 1 or ranks[classification] or 5
end

local function UpdateLife(watcher)
    local rank = watcher.match
    if rank and UnitIsDeadOrGhost(watcher.unit) then rank = nil end
    if watcher.rank ~= rank then
        watcher.rank = rank
        Invalidate(watcher.unit)
    end
end

local function UpdateMatch(watcher)
    local match = MatchRank(watcher.unit)
    if (watcher.match == nil) ~= (match == nil) then
        -- A matching unit can die or revive even while it has no display slot.
        if match then
            watcher:RegisterUnitEvent("UNIT_HEALTH", watcher.unit)
        else
            watcher:UnregisterEvent("UNIT_HEALTH")
        end
    end

    watcher.match = match
    UpdateLife(watcher)
end

local function OnUnitEvent(watcher, event)
    if event == "UNIT_HEALTH" then
        UpdateLife(watcher)
    else
        UpdateMatch(watcher)
    end
end

local function WatchUnit(unit)
    local watcher = watchers[unit]
    if not watcher then
        watcher = table.remove(pool)
        if not watcher then
            watcher = CreateFrame("Frame")
            watcher:SetScript("OnEvent", OnUnitEvent)
        end

        sequence = sequence + 1
        watcher.unit, watcher.order = unit, sequence
        watchers[unit] = watcher
        for _, event in ipairs(membershipEvents) do
            watcher:RegisterUnitEvent(event, unit)
        end
    end

    UpdateMatch(watcher)
end

local function IsNameplateToken(unit)
    return not issecretvalue(unit)
        and type(unit) == "string"
        and unit:match("^nameplate%d+$") ~= nil
end

local function AddNameplate(unit)
    if not IsNameplateToken(unit) then return end

    WatchUnit(unit)
    if RPGBB.health_bars[unit] then Invalidate(unit, true) end
end

local function Release(watcher)
    watchers[watcher.unit] = nil
    watcher:UnregisterAllEvents()
    watcher.unit, watcher.match, watcher.rank = nil, nil, nil
    table.insert(pool, watcher)
end

local function Clear()
    for _, watcher in pairs(watchers) do
        Release(watcher)
    end

    wipe(ranked)
    sequence, dirty = 0, true
end

function nearby:Rescan()
    Clear()
    if mask == 0 then return end

    WatchUnit("target")
    for _, plate in pairs(C_NamePlate.GetNamePlates()) do
        if not plate:IsForbidden() and plate.GetUnit then
            AddNameplate(plate:GetUnit())
        end
    end
end

listener:SetScript("OnEvent", function(_, event, unit)
    if event == "NAME_PLATE_UNIT_ADDED" then
        AddNameplate(unit)
    elseif event == "NAME_PLATE_UNIT_REMOVED" then
        local watcher = IsNameplateToken(unit) and watchers[unit]
        if watcher then
            if watcher.rank or RPGBB.health_bars[unit] then
                Invalidate(unit, true)
            end
            Release(watcher)
        end
    elseif event == "PLAYER_TARGET_CHANGED" then
        UpdateMatch(watchers.target)
        if watchers.target.rank or RPGBB.health_bars.target then
            Invalidate("target", true)
        end
    else
        -- The player's faction changed; existing units may now be attackable.
        for _, watcher in pairs(watchers) do
            UpdateMatch(watcher)
        end
    end
end)

function nearby:SetMask(value)
    if mask == value then return end

    local wasEnabled = mask ~= 0
    mask = value
    if mask == 0 then
        listener:UnregisterAllEvents()
        Clear()
    elseif not wasEnabled then
        listener:RegisterEvent("NAME_PLATE_UNIT_ADDED")
        listener:RegisterEvent("NAME_PLATE_UNIT_REMOVED")
        listener:RegisterEvent("PLAYER_TARGET_CHANGED")
        listener:RegisterUnitEvent("UNIT_FACTION", "player")
        self:Rescan()
    else
        for _, watcher in pairs(watchers) do
            UpdateMatch(watcher)
        end
    end
end

local function ByPriority(a, b)
    if a.rank ~= b.rank then return a.rank < b.rank end
    return a.order < b.order
end

function nearby:AppendUnits(units, limit)
    if mask == 0 then return false end

    if dirty then
        wipe(ranked)
        for _, watcher in pairs(watchers) do
            if watcher.rank and watcher.unit ~= "target" then
                table.insert(ranked, watcher)
            end
        end

        table.sort(ranked, ByPriority)
        dirty = false
    end

    local needsTarget = watchers.target.rank ~= nil
    for _, watcher in ipairs(ranked) do
        local unit = watcher.unit
        local include = true
        if needsTarget then
            local same = UnitIsUnit(unit, "target")
            -- Prefer the target over a plate whose identity cannot be compared.
            include = not issecretvalue(same) and same ~= nil
            if include and same then needsTarget = false end
        end

        if include then
            units[#units + 1] = unit
            if #units == limit then break end
        end
    end

    -- Leave ranked plates in place unless one slot is needed for the hard target.
    if needsTarget then units[math.min(#units + 1, limit)] = "target" end
    return true
end
