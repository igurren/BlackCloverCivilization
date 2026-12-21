-- Assigns new players to the least-populated kingdom and creates starter leaderstats.

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")

local KingdomService = {}

local function getOrCreateTeam(kingdom)
	local team = Teams:FindFirstChild(kingdom.Id)
	if not team then
		team = Instance.new("Team")
		team.Name = kingdom.Id
		team.Parent = Teams
	end

	team.TeamColor = BrickColor.new(kingdom.TeamColor)
	team.AutoAssignable = false
	team:SetAttribute("DisplayName", kingdom.DisplayName)
	return team
end

local function ensureLeaderstats(player)
	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then
		leaderstats = Instance.new("Folder")
		leaderstats.Name = "leaderstats"
		leaderstats.Parent = player
	end

	local function ensureValue(name, className, defaultValue)
		local value = leaderstats:FindFirstChild(name)
		if not value then
			value = Instance.new(className)
			value.Name = name
			value.Value = defaultValue
			value.Parent = leaderstats
		end
		return value
	end

	ensureValue("Wood", "IntValue", 0)
	ensureValue("Stone", "IntValue", 0)
	ensureValue("Village", "StringValue", "None")
end

local function countPlayersOnTeam(team)
	local count = 0
	for _, player in ipairs(Players:GetPlayers()) do
		if player.Team == team then
			count += 1
		end
	end
	return count
end

local function moveCharacterToSpawn(character, spawnLocation)
	local root = character:WaitForChild("HumanoidRootPart", 10)
	if root and spawnLocation and spawnLocation.Parent then
		character:PivotTo(spawnLocation.CFrame + Vector3.new(0, 5, 0))
	end
end

function KingdomService.Start(config, worldData)
	local kingdomEntries = {}

	for _, kingdom in ipairs(config.Kingdoms) do
		table.insert(kingdomEntries, {
			Definition = kingdom,
			Team = getOrCreateTeam(kingdom),
			Spawn = worldData.SpawnLocations[kingdom.Id],
		})
	end

	local function assignPlayer(player)
		ensureLeaderstats(player)

		local selected = kingdomEntries[1]
		local selectedCount = math.huge
		for _, entry in ipairs(kingdomEntries) do
			local count = countPlayersOnTeam(entry.Team)
			if count < selectedCount then
				selected = entry
				selectedCount = count
			end
		end

		player.Team = selected.Team
		player.Neutral = false
		player.RespawnLocation = selected.Spawn
		player:SetAttribute("Kingdom", selected.Definition.Id)
		player:SetAttribute("HasVillage", false)
		player:SetAttribute("VillageName", "")

		player.CharacterAdded:Connect(function(character)
			task.defer(moveCharacterToSpawn, character, selected.Spawn)
		end)

		if player.Character then
			task.defer(moveCharacterToSpawn, player.Character, selected.Spawn)
		end
	end

	Players.PlayerAdded:Connect(assignPlayer)
	for _, player in ipairs(Players:GetPlayers()) do
		assignPlayer(player)
	end
end

return KingdomService
