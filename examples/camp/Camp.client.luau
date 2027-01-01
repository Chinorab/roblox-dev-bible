-- LocalScript → StarterPlayerScripts. Incliner la caméra vers le sol au centre de l'écran.
local Players = game:GetService("Players")
local Storage = game:GetService("ReplicatedStorage")
local Run = game:GetService("RunService")
local player = Players.LocalPlayer
local remote = Storage:WaitForChild("CampRequest", 15) or error("Vérifier Output côté serveur")
local Cell = require(Storage:WaitForChild("Cell"))
local gui = Instance.new("ScreenGui")
gui.Name = "AtelierCamp"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local function button(text, position)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.43, 0, 0, 42)
    b.AnchorPoint = Vector2.new(0.5, 1)
    b.Position = UDim2.new(position, 0, 1, -14)
    b.BackgroundColor3 = Color3.fromRGB(19, 53, 61)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 17
    b.Text = text
    b.Parent = gui
    return b
end
local confirm = button("Poser", 0.27)
local cancel = button("Annuler", 0.73)
local label = Instance.new("TextLabel")
label.AnchorPoint = Vector2.new(0.5, 0)
label.Position = UDim2.fromScale(0.5, 0.04)
label.Size = UDim2.new(0.9, 0, 0, 54)
label.TextColor3 = Color3.new(1, 1, 1)
label.BackgroundColor3 = confirm.BackgroundColor3
label.TextSize = 17
label.TextWrapped = true
label.Parent = gui
local preview = Instance.new("Part")
preview.Name = "EmpreinteLocale"
preview.Anchored = true
preview.CanCollide, preview.CanTouch, preview.CanQuery = false, false, false
preview.Size = Vector3.new(6.4, 0.08, 6.4)
preview.Transparency = 0.4
local filter = RaycastParams.new()
local i, j, render, answer
local lockedUntil, noteUntil = 0, 0
local function finish(message)
    render:Disconnect()
    answer:Disconnect()
    preview:Destroy()
    confirm:Destroy()
    cancel:Destroy()
    label.Text = message
    task.delay(3, function() gui:Destroy() end)
end
answer = remote.OnClientEvent:Connect(function(ok, reason)
    if ok then finish(reason) return end
    lockedUntil, noteUntil = 0, os.clock() + 1.8
    label.Text = reason
end)
cancel.Activated:Connect(function()
    if os.clock() >= lockedUntil then finish("Aperçu fermé.") end
end)
confirm.Activated:Connect(function()
    if i and os.clock() >= lockedUntil then
        lockedUntil = os.clock() + 3
        label.Text = "Validation…"
        remote:FireServer(i, j)
    end
end)
render = Run.RenderStepped:Connect(function()
    local now = os.clock()
    if now < lockedUntil then return end
    local avatar = player.Character
    local root = avatar and avatar:FindFirstChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera
    local floor = workspace:FindFirstChild("Baseplate")
    i, j = nil, nil
    local hint = "Vise le sol au centre de l’écran."
    if root and cam and floor then
        filter.ExcludeInstances = {avatar}
        local hit = workspace:Raycast(cam.CFrame.Position, cam.CFrame.LookVector * 120, filter)
        if hit and hit.Instance == floor then
            local a, b = math.round(hit.Position.X / 8), math.round(hit.Position.Z / 8)
            local p = root.Position
            local location = Vector3.new(a * 8, floor.Position.Y + floor.Size.Y / 2, b * 8)
            local key = Cell(a, b, p.X, p.Z)
            if key and (p - location).Magnitude <= 16 then
                i, j = a, b
                hint = "Case " .. key .. " • Poser pour vérifier la place"
            else
                hint = "Rapproche-toi ou reviens vers le centre."
            end
            preview.Position = location + Vector3.new(0, 0.05, 0)
            preview.Color = if key and i then Color3.fromRGB(50, 201, 171) else Color3.fromRGB(242, 105, 75)
            preview.Parent = workspace
        else
            preview.Parent = nil
        end
    else
        preview.Parent = nil
    end
    if now >= noteUntil then label.Text = hint end
end)
