local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

local WorldService = {}
local spawnLocations = {}

function WorldService.Initialize()
	local folder = Workspace:FindFirstChild("KingdomSpawns")
	if folder then
		folder:Destroy()
	end

	folder = Instance.new("Folder")
	folder.Name = "KingdomSpawns"
	folder.Parent = Workspace

	for _, kingdom in ipairs(GameConfig.Kingdoms) do
		local pad = Instance.new("Part")
		pad.Name = kingdom.Name .. "SpawnPad"
		pad.Size = Vector3.new(48, 1, 48)
		pad.Anchored = true
		pad.Position = kingdom.Position
		pad.Material = Enum.Material.Slate
		pad.Parent = folder

		local spawn = Instance.new("SpawnLocation")
		spawn.Name = kingdom.Name .. "Spawn"
		spawn.Size = Vector3.new(8, 1, 8)
		spawn.Anchored = true
		spawn.Neutral = true
		spawn.AllowTeamChangeOnTouch = false
		spawn.Position = kingdom.Position + Vector3.new(0, 1, 0)
		spawn.Parent = folder
		spawnLocations[kingdom.Name] = spawn

		local label = Instance.new("BillboardGui")
		label.Name = "KingdomLabel"
		label.Size = UDim2.fromOffset(220, 44)
		label.StudsOffset = Vector3.new(0, 5, 0)
		label.AlwaysOnTop = true
		label.Parent = pad

		local text = Instance.new("TextLabel")
		text.Size = UDim2.fromScale(1, 1)
		text.BackgroundTransparency = 1
		text.Text = kingdom.DisplayName
		text.TextScaled = true
		text.Font = Enum.Font.GothamBold
		text.TextColor3 = Color3.new(1, 1, 1)
		text.Parent = label
	end
end

function WorldService.AssignSpawn(player, kingdomName)
	local spawn = spawnLocations[kingdomName]
	if not spawn then
		warn("No spawn location found for kingdom:", kingdomName)
		return
	end

	player.RespawnLocation = spawn
	if player.Character then
		player.Character:PivotTo(spawn.CFrame + Vector3.new(0, 4, 0))
	end
end

return WorldService
