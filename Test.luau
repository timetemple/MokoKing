local Players = game:GetService("Players")
local plr = Players.LocalPlayer

print("Initializing Mokoking: DEATH PROTOCOL ACTIVATED")
print("Welcome: " .. string.upper(plr.Name))

local function offsetShoulder(character, armName, jointName, x)
    local arm = character:WaitForChild(armName, 10)
    local joint = arm and arm:WaitForChild(jointName, 10)

    if not joint then
        warn(jointName .. " not found")
        return false
    end

    local offset = CFrame.new(x, 0, 0)

    if joint:IsA("Motor6D") then
        joint.C0 *= offset
    elseif joint:IsA("AnimationConstraint") and joint.Attachment0 then
        joint.Attachment0.CFrame *= offset
    else
        warn(jointName .. " is an unsupported joint: " .. joint.ClassName)
        return false
    end

    print(jointName .. " offset applied (" .. joint.ClassName .. ")")
    return true
end

local function offsetArms(character)
    task.wait(1) -- let avatar scaling finish so it doesn't overwrite the offset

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
