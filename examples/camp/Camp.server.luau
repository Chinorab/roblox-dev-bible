-- Script → ServerScriptService. Baseplate lab only.
local Players = game:GetService("Players")
local Storage = game:GetService("ReplicatedStorage")
local Cell = require(Storage:WaitForChild("Cell", 10) or error("Missing Cell ModuleScript"))
local Budget = require(script.Parent:WaitForChild("Budget", 10) or error("Missing Budget ModuleScript"))
local floor = assert(workspace:FindFirstChild("Baseplate"), "Missing Baseplate")
assert(floor:IsA("BasePart") and floor.Anchored and floor.CFrame.UpVector.Y > 0.99999)
assert(not Storage:FindFirstChild("CampRequest"), "Another lab is already active")
local request = Instance.new("RemoteEvent")
request.Name = "CampRequest"
local y = floor.Position.Y + floor.Size.Y / 2
local owners, sites, limits = {}, {}, {}
local rays = RaycastParams.new()
rays.RespectCanCollide = true
local box = OverlapParams.new()
box.RespectCanCollide = true
box.MaxParts = 1

local function tentAt(x, z)
    local model = Instance.new("Model")
    model.Name = "Tent"
    for _, sign in {-1, 1} do
        local side = Instance.new("Part")
        side.Name = "Canvas"
        side.Size = Vector3.new(5, 0.16, 6)
        side.Color = if sign < 0 then Color3.fromRGB(37, 111, 95) else Color3.fromRGB(246, 145, 57)
        side.Anchored = true
        side.CanCollide = false -- decorative; server registry reserves the cell
        side.CFrame = CFrame.new(x + sign * 1.5, y + 2, z)
            * CFrame.Angles(0, 0, -sign * math.atan2(4, 3))
        side.Parent = model
    end
    return model
end

local function place(player, i, j)
    if owners[player] then return false, "Your tent is already placed." end
    local avatar = player.Character
    local root = avatar and avatar:FindFirstChild("HumanoidRootPart")
    local body = avatar and avatar:FindFirstChildOfClass("Humanoid")
    if not (root and body and body.Health > 0) then return false, "Character unavailable." end
    local pos = root.Position
    local key, x, z = Cell(i, j, pos.X, pos.Z)
    if not key or (pos - Vector3.new(x, y, z)).Magnitude > 16 then
        return false, "Move closer to the cell."
    end
    if sites[key] then return false, "Cell reserved." end
    -- The lab permits only one flat surface, never roofs or other floors.
    for _, offset in {Vector2.zero, Vector2.new(-3, -3), Vector2.new(3, -3),
        Vector2.new(-3, 3), Vector2.new(3, 3)} do
        local start = Vector3.new(x + offset.X, y + 5, z + offset.Y)
        local hit = workspace:Raycast(start, Vector3.new(0, -6, 0), rays)
        if not hit or hit.Instance ~= floor then return false, "Clear ground required." end
    end
    local occupied = workspace:GetPartBoundsInBox(
        CFrame.new(x, y + 2.3, z), Vector3.new(6.4, 4.5, 6.4), box)
    if #occupied > 0 then return false, "Cell obstructed." end
    -- No yield between check and reservation; one server script.
    local model = tentAt(x, z)
    sites[key] = model
    owners[player] = key
    local ok = pcall(function() model.Parent = workspace end)
    if not ok then
        sites[key], owners[player] = nil, nil
        model:Destroy()
        return false, "Cannot place. Kit preserved."
    end
    return true, "Tent pitched!"
end

Players.PlayerRemoving:Connect(function(player)
    limits[player] = nil
    local key = owners[player]
    if key then
        sites[key]:Destroy()
        sites[key], owners[player] = nil, nil
    end
end)
request.OnServerEvent:Connect(function(player, i, j)
    if player.Parent ~= Players then return end
    local now = os.clock()
    limits[player] = limits[player] or Budget(3, 1, now)
    if not limits[player](now) then return end
    local ok, reason = place(player, i, j)
    request:FireClient(player, ok, reason)
end)
request.Parent = Storage
