local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.GameConfig)
local CharacterGenerator = require(ReplicatedStorage.Shared.CharacterGenerator)

local ProfileService = {}
local store = DataStoreService:GetDataStore("BCC_Character_v1")
local profiles = {}
local saving = {}

local function chooseKingdom(random)
	local kingdoms = GameConfig.Kingdoms
	return kingdoms[random:NextInteger(1, #kingdoms)].Name
end

local function createProfile()
	local random = Random.new()
	return {
		SchemaVersion = GameConfig.SchemaVersion,
		Kingdom = chooseKingdom(random),
		Age = GameConfig.StartingAge,
		AgeProgressSeconds = 0,
		Traits = CharacterGenerator.Generate(random),
		HasGrimoire = false,
		MagicAttribute = nil,
	}
end

local function applyProfile(player, profile)
	player:SetAttribute("Kingdom", profile.Kingdom)
	player:SetAttribute("Age", profile.Age)
	player:SetAttribute("HasGrimoire", profile.HasGrimoire)
	player:SetAttribute("MagicAttribute", profile.MagicAttribute or "")
	for traitName, value in pairs(profile.Traits) do
		player:SetAttribute(traitName, value)
	end
end

local function awardGrimoireIfEligible(profile)
	if profile.Age >= GameConfig.GrimoireAge and not profile.HasGrimoire then
		profile.HasGrimoire = true
		profile.MagicAttribute = GameConfig.FirstMagicAttribute
	end
end

local function loadPlayer(player)
	local key = "Player_" .. player.UserId
	local success, data = pcall(function()
		return store:GetAsync(key)
	end)

	if not success then
		player:Kick("Your character data could not be loaded. Please rejoin in a moment.")
		warn("Data load failed for", player.UserId, data)
		return
	end

	local profile
	if type(data) == "table" and data.SchemaVersion ~= GameConfig.SchemaVersion then
		player:Kick("Your character data needs an update. Please contact the game developers.")
		warn("Unsupported character schema for", player.UserId, data.SchemaVersion)
		return
	elseif type(data) == "table" and data.SchemaVersion == GameConfig.SchemaVersion then
		profile = data
		profile.Traits = type(profile.Traits) == "table" and profile.Traits or CharacterGenerator.Generate()
		profile.Age = math.max(0, tonumber(profile.Age) or GameConfig.StartingAge)
		profile.AgeProgressSeconds = math.max(0, tonumber(profile.AgeProgressSeconds) or 0)
		profile.HasGrimoire = profile.HasGrimoire == true
	else
		profile = createProfile()
	end

	awardGrimoireIfEligible(profile)
	profiles[player] = profile
	applyProfile(player, profile)

	local WorldService = require(script.Parent.WorldService)
	WorldService.AssignSpawn(player, profile.Kingdom)

	player.CharacterAdded:Connect(function()
		WorldService.AssignSpawn(player, profile.Kingdom)
	end)
end

local function savePlayer(player)
	local profile = profiles[player]
	if not profile or saving[player] then
		return
	end
	saving[player] = true

	local key = "Player_" .. player.UserId
	local snapshot = table.clone(profile)
	snapshot.Traits = table.clone(profile.Traits)

	local success, err = pcall(function()
		store:UpdateAsync(key, function()
			return snapshot
		end)
	end)

	saving[player] = nil
	if not success then
		warn("Data save failed for", player.UserId, err)
	end
end

function ProfileService.GetProfile(player)
	return profiles[player]
end

function ProfileService.Initialize()
	Players.PlayerAdded:Connect(loadPlayer)
	Players.PlayerRemoving:Connect(function(player)
		savePlayer(player)
		profiles[player] = nil
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		task.spawn(loadPlayer, player)
	end

	task.spawn(function()
		while true do
			task.wait(1)
			for player, profile in pairs(profiles) do
				profile.AgeProgressSeconds += 1
				if profile.AgeProgressSeconds >= GameConfig.SecondsPerGameYear then
					profile.AgeProgressSeconds -= GameConfig.SecondsPerGameYear
					profile.Age += 1
					awardGrimoireIfEligible(profile)
					player:SetAttribute("Age", profile.Age)
					player:SetAttribute("HasGrimoire", profile.HasGrimoire)
					player:SetAttribute("MagicAttribute", profile.MagicAttribute or "")
				end
			end
		end
	end)

	game:BindToClose(function()
		for _, player in ipairs(Players:GetPlayers()) do
			savePlayer(player)
		end
		task.wait(2)
	end)
end

return ProfileService
