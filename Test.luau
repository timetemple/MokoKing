local plr = game.Players.LocalPlayer

print("Initializing Mokoking: DEATH PROTOCOL ACTIVATED")
print("Welcome: " .. string.upper(plr.Name))

local function offsetArms(character)
    local torso = character:WaitForChild("UpperTorso")

    local leftShoulder = torso:WaitForChild("LeftShoulder")
    local rightShoulder = torso:WaitForChild("RightShoulder")

    leftShoulder.C0 = leftShoulder.C0 * CFrame.new(-1, 0, 0)
    rightShoulder.C0 = rightShoulder.C0 * CFrame.new(1, 0, 0)

    print("Left arm offset applied")
    print("Right arm offset applied")
    print("DEATH PROTOCOL: ACTIVE")
end

if plr.Character then
    offsetArms(plr.Character)
end

plr.CharacterAdded:Connect(offsetArms)
