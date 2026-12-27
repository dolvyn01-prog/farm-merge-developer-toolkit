--!strict
-- Compact display formatting. This is presentation-only, not arithmetic.

local NumberFormat = {}

local SUFFIXES = {
    { value = 1e12, suffix = "T" },
    { value = 1e9, suffix = "B" },
    { value = 1e6, suffix = "M" },
    { value = 1e3, suffix = "K" },
}

function NumberFormat.compact(value: number, decimals: number?): string
    if value ~= value then
        return "NaN"
    end
    if value == math.huge then
        return "Infinity"
    end
    if value == -math.huge then
        return "-Infinity"
    end

    local places = math.max(0, decimals or 1)
    local absolute = math.abs(value)

    for _, entry in ipairs(SUFFIXES) do
        if absolute >= entry.value then
            local scaled = value / entry.value
            local formatted = string.format("%." .. tostring(places) .. "f", scaled)
            formatted = string.gsub(formatted, "%.?0+$", "")
            return formatted .. entry.suffix
        end
    end

    if value % 1 == 0 then
        return tostring(value)
    end

    local formatted = string.format("%." .. tostring(places) .. "f", value)
    return string.gsub(formatted, "%.?0+$", "")
end

return NumberFormat
