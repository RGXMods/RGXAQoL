-- Forever UnitGUID is SecretWhenUnitIdentityRestricted. Gossip automation must
-- use the framework access predicate before splitting NPC identity.
local function check(value, message) assert(value, message) end
local file = assert(io.open("RGXQoL.lua"))
local source = file:read("*a")
file:close()

local first = assert(source:find("local function AccessibleValue", 1, true))
local last = assert(source:find("-- WoW Forever beta safety", first, true)) - 1
local code = source:sub(first, last) .. "\nreturn AccessibleNpcID\n"

local gossipStart = assert(source:find("local function OnGossipShow(event)", 1, true))
local gossipStop = assert(source:find("local function isNpcBlocked", gossipStart, true))
local gossipBody = source:sub(gossipStart, gossipStop)
check(gossipBody:find('AccessibleNpcID("npc")', 1, true), "GOSSIP_SHOW uses the guarded NPC identity helper")
check(not gossipBody:find('strsplit("-", npcGuid)', 1, true), "GOSSIP_SHOW no longer splits a raw GUID")

local blockedStop = assert(source:find("local function", gossipStop + 30, true))
local blockedBody = source:sub(gossipStop, blockedStop)
check(blockedBody:find('AccessibleNpcID("npc")', 1, true), "quest NPC exclusions use the guarded helper")
check(not blockedBody:find('strsplit("-", npcGuid)', 1, true), "quest NPC exclusions no longer split a raw GUID")

local guid, accessible = nil, false
local splits = 0
local env = {
    UnitGUID = function() return guid end,
    RGX = { API = { CanAccessValue = function() return accessible end } },
    strsplit = function() splits = splits + 1; error("restricted GUID reached string conversion") end,
}
local chunk = assert(loadstring(code))
setfenv(chunk, setmetatable(env, { __index = _G }))
local npcID = chunk()

guid = "Creature-0-0-0-0-15192-0000000000"
check(npcID("npc") == nil, "a restricted NPC GUID never reaches strsplit")
check(splits == 0, "no conversion was attempted for the restricted GUID")

accessible = true
env.strsplit = function(sep, value)
    splits = splits + 1
    local parts = {}
    for part in string.gmatch(value, "([^-]+)") do parts[#parts + 1] = part end
    return unpack(parts)
end
check(npcID("npc") == "15192", "an accessible GUID still yields its NPC ID")
check(splits == 1, "the accessible path splits exactly once")

guid = nil
check(npcID("npc") == nil, "a missing GUID remains nil")

print("GossipSecretGuid OK")
