
--!strict
-- Basic usage examples for Farm Merge Developer Toolkit.

local TierUtils = require("../src/TierUtils")
local MergeUtils = require("../src/MergeUtils")
local ConfigValidator = require("../src/ConfigValidator")
local NumberFormat = require("../src/NumberFormat")

-- 1. Tier progression
local tiers = { "Bronze", "Silver", "Gold", "Diamond" }

local nextTier = TierUtils.getNextTier(tiers, "Bronze")
print("Next tier:", nextTier) -- Silver

-- 2. Validate a three-of-a-kind merge
local animals = {
    { name = "Fox", tier = "Bronze" },
    { name = "Fox", tier = "Bronze" },
    { name = "Fox", tier = "Bronze" },
}

local canMerge = MergeUtils.canMerge(
    animals,
    3,
    function(animal)
        return animal.name .. "_" .. animal.tier
    end
)

print("Can merge:", canMerge) -- true

-- 3. Validate animal configuration
local animalConfig = {
    Name = "Fox",
    Price = 100,
}

local errors = ConfigValidator.validate(animalConfig, {
    { field = "Name", expectedType = "string", required = true },
    { field = "Price", expectedType = "number", required = true, min = 0 },
})

print("Configuration valid:", #errors == 0)

-- 4. Format large numbers
print("Formatted price:", NumberFormat.compact(1500000, 1))
-- 1.5M
