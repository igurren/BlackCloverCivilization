local ReplicatedStorage = game:GetService("ReplicatedStorage")

local tool = script.Parent
local attackRemote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("SwordAttack")

tool.Activated:Connect(function()
	attackRemote:FireServer()
end)
