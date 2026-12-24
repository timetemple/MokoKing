local Players = game:GetService("Players")
local plr = Players.LocalPlayer

local LENGTH = 2   -- 1 = normal, 2 = twice as long
local OUTWARD = 1  -- studs away from the body

local function stretch(cf)
    return cf + Vector3.new(0, cf.Y * (LENGTH - 1), 0)
end

local function modifyArm(character, side, direction)
    local upper = character:WaitForChild(side .. "UpperArm", 10)
    local lower = character:WaitForChild(side .. "LowerArm", 10)
    local hand = character:WaitForChild(side .. "Hand", 10)

    if not (upper and lower and hand) then
        warn(side .. " arm not found (is this R15?)")
        return
    end

    local shoulder = upper:WaitForChild(side .. "Shoulder", 10)
    local elbow = lower:WaitForChild(side .. "Elbow", 10)
    local wrist = hand:WaitForChild(side .. "Wrist", 10)

    if not (shoulder and elbow and wrist) then
        warn(side .. " arm joints not found")
        return
    end

    local arms = { [upper] = true, [lower] = true }

    -- work out new Motor6D values before changing any parts
    local changes = {}
    for _, joint in { shoulder, elbow, wrist } do
        if joint:IsA("Motor6D") then
            changes[joint] = {
                C0 = arms[joint.Part0] and stretch(joint.C0) or joint.C0,
                C1 = arms[joint.Part1] and stretch(joint.C1) or joint.C1,
            }
        end
    end

    for part in arms do
        part.Size *= Vector3.new(1, LENGTH, 1)
        for _, att in part:GetChildren() do
            if att:IsA("Attachment") then
                att.CFrame = stretch(att.CFrame)
            end
        end
    end

    for joint, value in changes do
        joint.C0 = value.C0
        joint.C1 = value.C1
    end

    local offset = CFrame.new(direction * OUTWARD, 0, 0)
    if shoulder:IsA("Motor6D") then
        shoulder.C0 *= offset
    elseif shoulder:IsA("AnimationConstraint") then
        shoulder.Attachment0.CFrame *= offset
    end
end

local function onCharacter(character)
    task.wait(1)
    modifyArm(character, "Left", -1)
    modifyArm(character, "Right", 1)
end

plr.CharacterAdded:Connect(onCharacter)

if plr.Character then
    task.spawn(onCharacter, plr.Character)
end
