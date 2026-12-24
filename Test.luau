local Players = game:GetService("Players")
local plr = Players.LocalPlayer

local function offsetShoulder(character, armName, jointName, x)
    local arm = character:WaitForChild(armName, 10)
    local joint = arm and arm:WaitForChild(jointName, 10)

    if joint and joint:IsA("Motor6D") then
        joint.C0 *= CFrame.new(x, 0, 0)
        print(jointName .. " offset applied")
        return true
    end

    warn(jointName .. " Motor6D not found")
    return false
end

local function offsetArms(character)
    local left = offsetShoulder(character, "LeftUpperArm", "LeftShoulder", -1)
    local right = offsetShoulder(character, "RightUpperArm", "RightShoulder", 1)

    if left and right then
        print("DEATH PROTOCOL: ACTIVE")
    end
end

plr.CharacterAdded:Connect(offsetArms)

if plr.Character then
    task.spawn(offsetArms, plr.Character)
end
