--!strict
-- Generic tier progression helpers. Supply the tier order for your own game.

local TierUtils = {}

function TierUtils.getNextTier(tiers: {string}, currentTier: string): string?
    for index, tier in ipairs(tiers) do
        if tier == currentTier then
            return tiers[index + 1]
        end
    end
    return nil
end

function TierUtils.getTierIndex(tiers: {string}, tierName: string): number?
    for index, tier in ipairs(tiers) do
        if tier == tierName then
            return index
        end
    end
    return nil
end

function TierUtils.isValidTier(tiers: {string}, tierName: string): boolean
    return TierUtils.getTierIndex(tiers, tierName) ~= nil
end

return TierUtils
