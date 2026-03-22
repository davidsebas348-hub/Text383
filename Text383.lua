--------------------------------------------------
-- TOGGLE
--------------------------------------------------
if getgenv().AUTO_DAMAGE then
	getgenv().AUTO_DAMAGE = false
	return
end

getgenv().AUTO_DAMAGE = true
--------------------------------------------------

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local damageRemote = ReplicatedStorage:WaitForChild("Remotes")
	:WaitForChild("Weapon")
	:WaitForChild("Damage")

local enemiesFolder = workspace:WaitForChild("Enemies")

local timeOfDay = ReplicatedStorage:WaitForChild("GameInfo")
	:WaitForChild("TimeOfDay")

local LocalPlayer = Players.LocalPlayer
local weaponName = "Katana"

--------------------------------------------------
-- LOOP
--------------------------------------------------
task.spawn(function()

	while getgenv().AUTO_DAMAGE do
		task.wait(0.1)

		-- ❌ si es de día no hace nada
		if timeOfDay.Value == "Day" then
			continue
		end

		for _, npc in pairs(enemiesFolder:GetChildren()) do

			if not getgenv().AUTO_DAMAGE then break end

			local humanoid = npc:FindFirstChildOfClass("Humanoid")
			local root = npc:FindFirstChild("HumanoidRootPart")

			if humanoid and root and humanoid.Health > 0 then

				damageRemote:FireServer(
					humanoid,
					weaponName,
					root.Position
				)

			end

		end

	end

end)
