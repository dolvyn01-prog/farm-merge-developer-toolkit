--!strict
-- Minimal smoke tests. Adjust require paths for your chosen Luau runner.

local TierUtils = require("../src/TierUtils")
local MergeUtils = require("../src/MergeUtils")
local ConfigValidator = require("../src/ConfigValidator")
local NumberFormat = require("../src/NumberFormat")

local function expect(condition: boolean, message: string)
    if not condition then
        error("Test failed: " .. message)
    end
end

local tiers = { "Bronze", "Silver", "Gold" }
expect(TierUtils.getNextTier(tiers, "Bronze") == "Silver", "next tier")
expect(TierUtils.getNextTier(tiers, "Gold") == nil, "last tier has no next tier")
expect(TierUtils.isValidTier(tiers, "Silver"), "valid tier")
expect(not TierUtils.isValidTier(tiers, "Diamond"), "invalid tier")

local same = {
    { animal = "Fox", id = 1 },
    { animal = "Fox", id = 2 },
    { animal = "Fox", id = 3 },
}
local mixed = {
    { animal = "Fox" },
    { animal = "Cat" },
    { animal = "Fox" },
}
local key = function(item)
    return item.animal
end
expect(MergeUtils.canMerge(same, 3, key), "three matching items can merge")
expect(not MergeUtils.canMerge(mixed, 3, key), "mixed items cannot merge")
expect(not MergeUtils.canMerge(same, 2, key), "wrong count cannot merge")

local errors = ConfigValidator.validate(
    { Price = 10, Name = "Example" },
    {
        { field = "Price", expectedType = "number", required = true, min = 0 },
        { field = "Name", expectedType = "string", required = true },
    }
)
expect(#errors == 0, "valid config")

local invalidErrors = ConfigValidator.validate(
    { Price = -1 },
    {
        { field = "Price", expectedType = "number", required = true, min = 0 },
        { field = "Name", expectedType = "string", required = true },
    }
)
expect(#invalidErrors == 2, "invalid config reports errors")

expect(NumberFormat.compact(1500000, 1) == "1.5M", "compact millions")
expect(NumberFormat.compact(2000, 0) == "2K", "compact thousands")

-- Additional edge-case tests

-- Tier index tests
expect(TierUtils.getTierIndex(tiers, "Bronze") == 1, "first tier index")
expect(TierUtils.getTierIndex(tiers, "Gold") == 3, "last tier index")
expect(TierUtils.getTierIndex(tiers, "Unknown") == nil, "unknown tier index")

-- Merge count tests
expect(MergeUtils.hasRequiredCount(same, 3), "exact required count")
expect(not MergeUtils.hasRequiredCount(same, 2), "incorrect required count")
expect(not MergeUtils.hasRequiredCount({}, 0), "zero required count")

-- Merge key edge case
local missingKey = {
    { animal = nil },
    { animal = nil },
    { animal = nil },
}

expect(
    not MergeUtils.canMerge(missingKey, 3, key),
    "items without a merge key cannot merge"
)

-- Configuration boundary tests
local maxErrors = ConfigValidator.validate(
    { Price = 101 },
    {
        { field = "Price", expectedType = "number", required = true, min = 0, max = 100 },
    }
)

expect(#maxErrors == 1, "value above maximum is rejected")

local optionalErrors = ConfigValidator.validate(
    {},
    {
        { field = "Description", expectedType = "string", required = false },
    }
)

expect(#optionalErrors == 0, "optional missing field is accepted")

-- Number formatting edge cases
expect(NumberFormat.compact(-1500000, 1) == "-1.5M", "negative millions")
expect(NumberFormat.compact(25, 1) == "25", "whole number formatting")

print("All Farm Merge Developer Toolkit smoke tests passed.")
