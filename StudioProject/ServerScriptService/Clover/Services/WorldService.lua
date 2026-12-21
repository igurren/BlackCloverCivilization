-- Builds the first simple test world: four kingdom home regions and a shared frontier.
-- This is intentionally made from Parts so it works without external assets.

local WorldService = {}

local function makePart(parent, name, size, position, color, material)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = position
	part.Anchored = true
	part.TopSurface = Enum.SurfaceType.Smooth
	part.BottomSurface = Enum.SurfaceType.Smooth
	part.Color = color
	part.Material = material or Enum.Material.SmoothPlastic
	part.Parent = parent
	return part
end

local function addBillboard(adornee, text, width, height, offset)
	local gui = Instance.new("BillboardGui")
	gui.Name = "WorldLabel"
	gui.Adornee = adornee
	gui.Size = UDim2.fromOffset(width or 220, height or 48)
	gui.StudsOffset = offset or Vector3.new(0, 8, 0)
	gui.AlwaysOnTop = true
	gui.MaxDistance = 450
	gui.Parent = adornee

	local label = Instance.new("TextLabel")
	label.Name = "Text"
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.TextStrokeTransparency = 0.35
	label.Font = Enum.Font.GothamBold
	label.TextScaled = true
	label.Parent = gui
	return label
end

local function makeTree(parent, position, index, config)
	local model = Instance.new("Model")
	model.Name = "Tree_" .. index
	model:SetAttribute("ResourceType", "Wood")
	model:SetAttribute("HitsRemaining", config.Resources.HitsPerNode)
	model:SetAttribute("MaxHits", config.Resources.HitsPerNode)
	model.Parent = parent

	makePart(model, "Trunk", Vector3.new(4, 15, 4), position + Vector3.new(0, 7.5, 0), Color3.fromRGB(105, 73, 46), Enum.Material.Wood)
	local leaves = makePart(model, "Leaves", Vector3.new(16, 16, 16), position + Vector3.new(0, 18, 0), Color3.fromRGB(58, 125, 62), Enum.Material.Grass)
	leaves.Shape = Enum.PartType.Ball

	local interaction = makePart(model, "InteractionPart", Vector3.new(5, 8, 5), position + Vector3.new(0, 4, 0), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
	interaction.Transparency = 1
	interaction.CanCollide = false
	interaction.CanTouch = false
	interaction.CanQuery = false

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "GatherPrompt"
	prompt.ActionText = "Gather Wood"
	prompt.ObjectText = "Tree"
	prompt.HoldDuration = 0.7
	prompt.MaxActivationDistance = config.Resources.PromptDistance
	prompt.RequiresLineOfSight = false
	prompt.Parent = interaction

	return { Model = model, Prompt = prompt, ResourceType = "Wood" }
end

local function makeRock(parent, position, index, config)
	local model = Instance.new("Model")
	model.Name = "StoneDeposit_" .. index
	model:SetAttribute("ResourceType", "Stone")
	model:SetAttribute("HitsRemaining", config.Resources.HitsPerNode)
	model:SetAttribute("MaxHits", config.Resources.HitsPerNode)
	model.Parent = parent

	local rock = makePart(model, "Rock", Vector3.new(13, 9, 12), position + Vector3.new(0, 4.5, 0), Color3.fromRGB(105, 108, 112), Enum.Material.Slate)
	rock.Shape = Enum.PartType.Ball

	local interaction = makePart(model, "InteractionPart", Vector3.new(7, 7, 7), position + Vector3.new(0, 3.5, 0), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
	interaction.Transparency = 1
	interaction.CanCollide = false
	interaction.CanTouch = false
	interaction.CanQuery = false

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "MinePrompt"
	prompt.ActionText = "Mine Stone"
	prompt.ObjectText = "Stone Deposit"
	prompt.HoldDuration = 0.7
	prompt.MaxActivationDistance = config.Resources.PromptDistance
	prompt.RequiresLineOfSight = false
	prompt.Parent = interaction

	return { Model = model, Prompt = prompt, ResourceType = "Stone" }
end

local function makeSettlementSite(parent, position, index)
	local model = Instance.new("Model")
	model.Name = "SettlementSite_" .. index
	model:SetAttribute("SiteId", index)
	model:SetAttribute("Claimed", false)
	model.Parent = parent

	local pad = makePart(model, "SitePad", Vector3.new(32, 1, 32), position + Vector3.new(0, 0.5, 0), Color3.fromRGB(166, 143, 104), Enum.Material.Sand)
	local label = addBillboard(pad, "Unclaimed Settlement", 250, 46, Vector3.new(0, 5, 0))

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "FoundVillagePrompt"
	prompt.ActionText = "Found Village"
	prompt.ObjectText = "Settlement Site"
	prompt.HoldDuration = 2
	prompt.MaxActivationDistance = 12
	prompt.RequiresLineOfSight = false
	prompt.Parent = pad

	return { Model = model, Pad = pad, Prompt = prompt, Label = label }
end

function WorldService.Build(config)
	local oldWorld = workspace:FindFirstChild(config.World.Name)
	if oldWorld then
		oldWorld:Destroy()
	end

	local world = Instance.new("Folder")
	world.Name = config.World.Name
	world.Parent = workspace

	local ground = makePart(
		world,
		"WorldGround",
		Vector3.new(config.World.GroundSize, config.World.GroundThickness, config.World.GroundSize),
		Vector3.new(0, -config.World.GroundThickness / 2, 0),
		Color3.fromRGB(83, 125, 76),
		Enum.Material.Grass
	)
	ground.Locked = true

	local kingdomsFolder = Instance.new("Folder")
	kingdomsFolder.Name = "Kingdoms"
	kingdomsFolder.Parent = world

	local spawnLocations = {}
	for _, kingdom in ipairs(config.Kingdoms) do
		local region = makePart(
			kingdomsFolder,
			kingdom.Id .. "HomeRegion",
			Vector3.new(config.World.KingdomZoneSize, 1, config.World.KingdomZoneSize),
			kingdom.Center + Vector3.new(0, 0.5, 0),
			kingdom.Color,
			Enum.Material.Grass
		)
		region.Transparency = 0.18
		region:SetAttribute("KingdomId", kingdom.Id)
		addBillboard(region, kingdom.DisplayName, 260, 54, Vector3.new(0, 8, 0))

		local spawn = Instance.new("SpawnLocation")
		spawn.Name = kingdom.Id .. "Spawn"
		spawn.Size = Vector3.new(14, 1, 14)
		spawn.Position = kingdom.Center + Vector3.new(0, 1.5, 0)
		spawn.Anchored = true
		spawn.Neutral = false
		spawn.AllowTeamChangeOnTouch = false
		spawn.TeamColor = BrickColor.new(kingdom.TeamColor)
		spawn.Color = kingdom.Color
		spawn.Material = Enum.Material.Neon
		spawn.Duration = 0
		spawn.Parent = kingdomsFolder
		spawnLocations[kingdom.Id] = spawn
	end

	local resourcesFolder = Instance.new("Folder")
	resourcesFolder.Name = "Resources"
	resourcesFolder.Parent = world

	local resourceNodes = {}
	for index, nodeInfo in ipairs(config.Resources.NodePositions) do
		local node
		if nodeInfo.Type == "Wood" then
			node = makeTree(resourcesFolder, nodeInfo.Position, index, config)
		else
			node = makeRock(resourcesFolder, nodeInfo.Position, index, config)
		end
		table.insert(resourceNodes, node)
	end

	local settlementsFolder = Instance.new("Folder")
	settlementsFolder.Name = "SettlementSites"
	settlementsFolder.Parent = world

	local settlementSites = {}
	for index, position in ipairs(config.Villages.SitePositions) do
		table.insert(settlementSites, makeSettlementSite(settlementsFolder, position, index))
	end

	local villagesFolder = Instance.new("Folder")
	villagesFolder.Name = "Villages"
	villagesFolder.Parent = world

	return {
		Folder = world,
		SpawnLocations = spawnLocations,
		ResourceNodes = resourceNodes,
		SettlementSites = settlementSites,
		VillagesFolder = villagesFolder,
	}
end

return WorldService
