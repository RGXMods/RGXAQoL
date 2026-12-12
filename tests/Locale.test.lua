-- Offline coverage test for RGXQoL_Locale.lua.
-- Loads the real locale file once per client locale with a stubbed GetLocale and
-- asserts every block ships the same complete key set with genuine text.

local source = assert(io.open("RGXQoL_Locale.lua", "rb")):read("*a")
local locales = { "zhCN", "zhTW", "ruRU", "koKR", "deDE", "esMX", "esES", "frFR", "itIT", "ptBR", "ptPT" }
local expected = 111
local reference

for _, loc in ipairs(locales) do
    local env = setmetatable({}, { __index = _G })
    env.GetLocale = function() return loc end
    local addon = {}
    local chunk = assert(loadstring(source, "@RGXQoL_Locale.lua"))
    setfenv(chunk, env)
    chunk("RGXQoL", addon)

    local L = addon.L
    assert(type(L) == "table", loc .. ": L table missing")
    assert(L["__missing_key__"] == "__missing_key__", loc .. ": English key fallback broke")

    local count, seen = 0, {}
    for key, value in pairs(L) do
        count = count + 1
        seen[key] = true
        assert(type(value) == "string" and value ~= "", loc .. ": empty value for " .. tostring(key))
        assert(not value:find("\239\191\189", 1, true), loc .. ": replacement character in " .. tostring(key))
        local marks = 0
        for _ in value:gmatch("%?") do marks = marks + 1 end
        assert(marks < 3, loc .. ": question-mark-destroyed value for " .. tostring(key))
    end
    assert(count == expected, loc .. ": expected " .. expected .. " entries, got " .. count)

    if reference then
        for key in pairs(reference) do
            assert(seen[key], loc .. ": missing key " .. tostring(key))
        end
    else
        reference = seen
    end
end

print("LOCALE OK " .. #locales .. " locales x " .. expected .. " entries, native text, full key parity")
