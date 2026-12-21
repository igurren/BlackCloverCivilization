local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GameConfig = require(ReplicatedStorage.Shared.GameConfig)

local CombatService = {}
local lastAttackAt = {}

function CombatService.Initialize()
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if not remotes then
		remotes = Instance.new("Folder")
		remotes.Name = "Remotes"
		remotes.Parent = ReplicatedStorage
	end

	local attackRemote = remotes:FindFirstChild("SwordAttack")
	if not attackRemote then
		attackRemote = Instance.new("RemoteEvent")
		attackRemote.Name = "SwordAttack"
		attackRemote.Parent = remotes
	end

	attackRemote.OnServerEvent:Connect(function(player)
		local now = os.clock()
		if now - (lastAttackAt[player] or 0) < GameConfig.Combat.SwordCooldown then
			return
		end

		local character = player.Character
		if not character or not character:FindFirstChild("TrainingSword") then
			return
		end

		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then
			return
		end

		local targetHumanoid
		local nearestDistance = GameConfig.Combat.SwordRange
		for _, targetPlayer in ipairs(Players:GetPlayers()) do
			if targetPlayer ~= player and targetPlayer.Character then
				local targetCharacter = targetPlayer.Character
				local humanoid = targetCharacter:FindFirstChildOfClass("Humanoid")
				local targetRoot = targetCharacter:FindFirstChild("HumanoidRootPart")
				if humanoid and targetRoot and humanoid.Health > 0 then
					local distance = (targetRoot.Position - root.Position).Magnitude
					if distance <= nearestDistance then
						nearestDistance = distance
						targetHumanoid = humanoid
					end
				end
			end
		end

		lastAttackAt[player] = now
		if targetHumanoid then
			targetHumanoid:TakeDamage(GameConfig.Combat.SwordDamage)
		end
	end)

	Players.PlayerRemoving:Connect(function(player)
		lastAttackAt[player] = nil
	end)
end

return CombatService
