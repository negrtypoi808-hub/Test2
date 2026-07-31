-- Aimbot на убийцу (MM2)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer
local Camera = workspace.CurrentCamera

RunService.RenderStepped:Connect(function()
    local target = nil
    local dist = math.huge

    for _, v in pairs(Players:GetPlayers()) do
        if v ~= LP and v.Team and v.Team.Name == "Murderer" and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
            local pos = v.Character.HumanoidRootPart.Position
            local mag = (pos - LP.Character.HumanoidRootPart.Position).Magnitude
            if mag < dist then
                dist = mag
                target = pos
            end
        end
    end

    if target and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
        local lookAt = CFrame.new(Camera.CFrame.Position, target)
        Camera.CFrame = lookAt

        -- Авто-выстрел если есть инструмент
        local tool = LP.Character:FindFirstChildOfClass("Tool")
        if tool and tool:FindFirstChild("Handle") then
            tool:Activate()
        end
    end
end)
