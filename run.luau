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

print("All Farm Merge Developer Toolkit smoke tests passed.")
