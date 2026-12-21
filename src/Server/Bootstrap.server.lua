local ReplicatedStorage = game:GetService("ReplicatedStorage")

local WorldService = require(script.Parent.WorldService)
local ProfileService = require(script.Parent.ProfileService)
local CombatService = require(script.Parent.CombatService)

WorldService.Initialize()
CombatService.Initialize()
ProfileService.Initialize()

print("[Black Clover Civilization] v0.1 server systems initialized.")
