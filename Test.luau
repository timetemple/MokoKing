local plr = game.Players.LocalPlayer

print("Initializing Mokoking: DEATH PROTOCOL ACTIVATED")
print("Welcome: " .. string.upper(plr.Name))

local function offsetArms(character)
    print("Searching for arm joints...")

    local leftShoulder
    local rightShoulder

    for _, obj in ipairs(character:GetDescendants()) do
        if obj:IsA("Motor6D") then
            if obj.Name == "LeftShoulder" or obj.Name == "Left Shoulder" then
                leftShoulder = obj
            elseif obj.Name == "RightShoulder" or obj.Name == "Right Shoulder" then
                rightShoulder = obj
            end
        end
    end

    if leftShoulder then
        leftShoulder.C0 = leftShoulder.C0 * CFrame.new(-1, 0, 0)
        print("Left arm offset applied")
    else
        warn("Mokoking: Left shoulder not found!")
    end

    if rightShoulder then
        rightShoulder.C0 = rightShoulder.C0 * CFrame.new(1, 0, 0)
        print("Right arm offset applied")
    else
        warn("Mokoking: Right shoulder not found!")
    end

    print("DEATH PROTOCOL: ACTIVE")
end

if plr.Character then
    offsetArms(plr.Character)
end

plr.CharacterAdded:Connect(offsetArms)
