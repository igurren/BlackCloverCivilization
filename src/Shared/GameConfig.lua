-- Shared configuration. Tune prototype pacing here without editing service logic.
local GameConfig = {}

GameConfig.SchemaVersion = 1

GameConfig.Kingdoms = {
	{ Name = "Clover", DisplayName = "Clover Kingdom", Position = Vector3.new(0, 4, 0) },
	{ Name = "Diamond", DisplayName = "Diamond Kingdom", Position = Vector3.new(250, 4, 0) },
	{ Name = "Heart", DisplayName = "Heart Kingdom", Position = Vector3.new(0, 4, 250) },
	{ Name = "Spade", DisplayName = "Spade Kingdom", Position = Vector3.new(250, 4, 250) },
}

-- PROTOTYPE DEFAULTS: these values are intentionally easy to change during testing.
GameConfig.StartingAge = 14
GameConfig.SecondsPerGameYear = 3600
GameConfig.GrimoireAge = 15
GameConfig.FirstMagicAttribute = "Fire"

GameConfig.Traits = {
	HeightCm = { Min = 145, Max = 190 },
	Strength = { Min = 1, Max = 10 },
	Endurance = { Min = 1, Max = 10 },
	Intelligence = { Min = 1, Max = 10 },
	ManaPotential = { Min = 1, Max = 10 },
	ManaControl = { Min = 1, Max = 10 },
}

GameConfig.Combat = {
	SwordDamage = 20,
	SwordRange = 8,
	SwordCooldown = 0.8,
}

return GameConfig
