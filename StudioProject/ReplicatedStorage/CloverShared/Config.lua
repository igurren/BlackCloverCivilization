-- Clover Civilization prototype configuration.
-- Place this ModuleScript at ReplicatedStorage/CloverShared/Config.

local Config = {}

Config.World = {
	Name = "CloverWorld",
	GroundSize = 700,
	GroundThickness = 4,
	KingdomZoneSize = 132,
	KingdomOffset = 225,
}

Config.Kingdoms = {
	{
		Id = "Clover",
		DisplayName = "Clover Kingdom",
		TeamColor = "Bright green",
		Color = Color3.fromRGB(104, 151, 92),
		Center = Vector3.new(-225, 0, -225),
	},
	{
		Id = "Diamond",
		DisplayName = "Diamond Kingdom",
		TeamColor = "Bright blue",
		Color = Color3.fromRGB(105, 132, 164),
		Center = Vector3.new(225, 0, -225),
	},
	{
		Id = "Heart",
		DisplayName = "Heart Kingdom",
		TeamColor = "Bright violet",
		Color = Color3.fromRGB(104, 153, 126),
		Center = Vector3.new(-225, 0, 225),
	},
	{
		Id = "Spade",
		DisplayName = "Spade Kingdom",
		TeamColor = "Really red",
		Color = Color3.fromRGB(151, 105, 111),
		Center = Vector3.new(225, 0, 225),
	},
}

Config.Resources = {
	WoodPerHarvest = 5,
	StonePerHarvest = 5,
	HitsPerNode = 4,
	RespawnSeconds = 45,
	PlayerHarvestCooldown = 0.65,
	PromptDistance = 11,
	NodePositions = {
		{ Type = "Wood", Position = Vector3.new(-55, 0, -75) },
		{ Type = "Wood", Position = Vector3.new(55, 0, -75) },
		{ Type = "Wood", Position = Vector3.new(-115, 0, 5) },
		{ Type = "Wood", Position = Vector3.new(115, 0, 5) },
		{ Type = "Wood", Position = Vector3.new(-55, 0, 85) },
		{ Type = "Wood", Position = Vector3.new(55, 0, 85) },
		{ Type = "Wood", Position = Vector3.new(0, 0, 145) },
		{ Type = "Wood", Position = Vector3.new(0, 0, -155) },
		{ Type = "Stone", Position = Vector3.new(-95, 0, -145) },
		{ Type = "Stone", Position = Vector3.new(95, 0, -145) },
		{ Type = "Stone", Position = Vector3.new(-145, 0, 95) },
		{ Type = "Stone", Position = Vector3.new(145, 0, 95) },
		{ Type = "Stone", Position = Vector3.new(-20, 0, 145) },
		{ Type = "Stone", Position = Vector3.new(20, 0, -145) },
	},
}

Config.Villages = {
	WoodCost = 25,
	StoneCost = 15,
	SitePositions = {
		Vector3.new(-145, 0, -25),
		Vector3.new(145, 0, -25),
		Vector3.new(-145, 0, 25),
		Vector3.new(145, 0, 25),
		Vector3.new(-95, 0, 115),
		Vector3.new(95, 0, 115),
		Vector3.new(-95, 0, -115),
		Vector3.new(95, 0, -115),
	},
}

return Config
