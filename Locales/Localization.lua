local _, MRR = ...

local clientLocale = GetLocale()

MRR.L = setmetatable({}, {
    __index = function(_, key)
        return key
    end,
})

function MRR:RegisterLocale(locale, strings)
    if locale == "enUS" or locale == clientLocale then
        for key, value in pairs(strings) do
            self.L[key] = value
        end
    end
end
