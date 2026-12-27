--!strict
-- Small reusable validators for data-driven entity configuration.

local ConfigValidator = {}

export type Rule = {
    field: string,
    expectedType: string?,
    required: boolean?,
    min: number?,
    max: number?,
}

function ConfigValidator.validate(config: {[string]: any}, rules: {Rule}): {string}
    local errors: {string} = {}

    for _, rule in ipairs(rules) do
        local value = config[rule.field]

        if value == nil then
            if rule.required then
                table.insert(errors, rule.field .. " is required")
            end
        else
            if rule.expectedType and typeof(value) ~= rule.expectedType then
                table.insert(errors, rule.field .. " must be " .. rule.expectedType)
            elseif typeof(value) == "number" then
                if rule.min ~= nil and value < rule.min then
                    table.insert(errors, rule.field .. " must be >= " .. tostring(rule.min))
                end
                if rule.max ~= nil and value > rule.max then
                    table.insert(errors, rule.field .. " must be <= " .. tostring(rule.max))
                end
            end
        end
    end

    return errors
end

return ConfigValidator
