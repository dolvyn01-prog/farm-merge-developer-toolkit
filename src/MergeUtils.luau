--!strict
-- Pure helpers for validating groups before a server performs a merge.
-- Always verify ownership and inventory state on the server.

local MergeUtils = {}

function MergeUtils.hasRequiredCount(items: {any}, requiredCount: number): boolean
    return requiredCount > 0 and #items == requiredCount
end

function MergeUtils.canMerge(items: {any}, requiredCount: number, getKey: (any) -> any): boolean
    if requiredCount <= 0 or #items ~= requiredCount then
        return false
    end

    if #items == 0 then
        return false
    end

    local firstKey = getKey(items[1])
    if firstKey == nil then
        return false
    end

    for index = 2, #items do
        if getKey(items[index]) ~= firstKey then
            return false
        end
    end

    return true
end

return MergeUtils
