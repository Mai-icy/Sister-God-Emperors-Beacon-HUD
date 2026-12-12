-- Read the same visual count as the native HUD. Radiance's backing stack buff
-- includes a permanent base stack (26 raw stacks = 25 displayed stacks).
local Tracker = {}
local TALENT = "dauntless_keystone_radiance"

function Tracker.is_eligible(profile)
    if not profile or not profile.archetype or profile.archetype.name ~= "dauntless" then
        return false
    end
    local rank = profile.talents and profile.talents[TALENT]
    -- Native TalentLayoutParser stores { tier = n, node_name = ... },
    -- rather than a bare number. A missing/zero tier is not equipped.
    if type(rank) == "table" then
        rank = rank.tier
    end
    return rank == true or (type(rank) == "number" and rank > 0)
end

function Tracker.clear(state)
    state.available = false
    state.id = nil
    state.name_key = nil
    state.count = 0
    state.max = 25
    state.full = false
    return state
end

function Tracker.read(buffs, state)
    Tracker.clear(state)
    if not buffs then return state end

    for i = 1, #buffs do
        local buff = buffs[i]
        local template = buff and buff:template()
        if template and template.name == TALENT then
            local count = buff:visual_stack_count()
            if type(count) == "number" and count == count and count ~= math.huge and count ~= -math.huge then
                local maximum = template.radiance_max_stacks or 25
                state.available = true
                state.id = "radiance"
                state.name_key = "loc_dauntless_keystone_radiance_name"
                state.max = maximum
                state.count = math.max(0, math.min(maximum, math.floor(count)))
                state.full = state.count >= maximum
                return state
            end
        end
    end
    return state
end

return Tracker
