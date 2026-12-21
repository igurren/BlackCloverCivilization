local GameConfig = require(script.Parent.GameConfig)

local CharacterGenerator = {}

local function randomTrait(random, range)
	return random:NextInteger(range.Min, range.Max)
end

function CharacterGenerator.Generate(random)
	random = random or Random.new()

	local traits = {}
	for traitName, range in pairs(GameConfig.Traits) do
		traits[traitName] = randomTrait(random, range)
	end

	return traits
end

return CharacterGenerator
