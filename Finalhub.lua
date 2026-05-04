--// QUANTUM ULTIMATE v2.5 - PHYSICAL FRUIT SPAWNER (All Seas)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

print("🔥 Quantum Ultimate v2.5 Loading...")

-- Strong Bypass
local mt = getrawmetatable(game)
setreadonly(mt, false)
mt.__namecall = newcclosure(function(self, ...)
    if getnamecallmethod() == "Kick" then return end
    return mt.__namecall(self, ...)
end)
setreadonly(mt, true)

-- Clean old GUI
if player.PlayerGui:FindFirstChild("QuantumUltimate") then
    player.PlayerGui.QuantumUltimate:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "QuantumUltimate"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0, 480, 0, 680)
main.Position = UDim2.new(0.5, -240, 0.5, -340)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

local titleBar = Instance.new("Frame", main)
titleBar.Size = UDim2.new(1, 0, 0, 60)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 60, 0)
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1, -180, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.Text = "🔥 Quantum Ultimate v2.5"
title.TextColor3 = Color3.new(1,1,1)
title.Font = Enum.Font.GothamBold
title.TextSize = 22

-- Draggable + Minimize (standard code - omitted for brevity, same as before)

local scroll = Instance.new("ScrollingFrame", main)
scroll.Size = UDim2.new(0.95, 0, 0, 300)
scroll.Position = UDim2.new(0.025, 0, 0, 75)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 8

local function addLog(text, color)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -12, 0, 48)
    f.BackgroundColor3 = color or Color3.fromRGB(30,30,40)
    Instance.new("UICorner", f).CornerRadius = UDim.new(0,8)
    f.Parent = scroll
    scroll.CanvasPosition = Vector2.new(0, scroll.AbsoluteCanvasSize.Y)

    local lbl = Instance.new("TextLabel", f)
    lbl.Size = UDim2.new(1, -20, 1, 0)
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Text = text
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 14
    lbl.TextWrapped = true
end

local commF = ReplicatedStorage:FindFirstChild("Remotes", true):FindFirstChild("CommF_", true)

local function fire(args)
    if commF then
        pcall(function()
            commF:FireServer(unpack(args))
        end)
    end
end

-- === PHYSICAL FRUIT SPAWNER (More Powerful) ===
local function spawnPhysicalFruit(fruitName)
    addLog("🌴 Attempting to spawn " .. fruitName .. " (Physical)", Color3.fromRGB(255, 140, 0))
    
    local methods = {
        {"SpawnFruit", fruitName},
        {"DropFruit", fruitName},
        {"CreateFruit", fruitName},
        {"SummonFruit", fruitName},
        {"FruitSpawn", fruitName},
        {"GiveFruit", fruitName, "Physical"},
        {fruitName, "Spawn"},
        {"RequestFruit", fruitName},
        {"Event", "SpawnFruit", fruitName}
    }
    
    for _, args in ipairs(methods) do
        fire(args)
        task.wait(0.15)
    end
    
    -- Extra global spawn attempts
    fire({"FruitRain", fruitName})
    fire({"Spawn", fruitName})
    addLog("✅ Sent physical spawn for " .. fruitName, Color3.fromRGB(0, 255, 140))
end

-- Fruit Input Box
local inputFrame = Instance.new("Frame", main)
inputFrame.Size = UDim2.new(0.9, 0, 0, 60)
inputFrame.Position = UDim2.new(0.05, 0, 0, 390)
inputFrame.BackgroundColor3 = Color3.fromRGB(30,30,40)
Instance.new("UICorner", inputFrame).CornerRadius = UDim.new(0,10)

local input = Instance.new("TextBox", inputFrame)
input.Size = UDim2.new(0.7, 0, 1, 0)
input.Position = UDim2.new(0, 10, 0, 0)
input.PlaceholderText = "Dragon / Leopard / Kitsune / Buddha ..."
input.BackgroundTransparency = 1
input.TextColor3 = Color3.new(1,1,1)
input.TextSize = 16

local spawnBtn = Instance.new("TextButton", inputFrame)
spawnBtn.Size = UDim2.new(0.25, 0, 1, 0)
spawnBtn.Position = UDim2.new(0.73, 0, 0, 0)
spawnBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
spawnBtn.Text = "SPAWN PHYSICAL"
spawnBtn.TextColor3 = Color3.new(1,1,1)
spawnBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", spawnBtn).CornerRadius = UDim.new(0,8)
spawnBtn.MouseButton1Click:Connect(function()
    if input.Text and input.Text \~= "" then
        spawnPhysicalFruit(input.Text)
    end
end)

-- Quick Buttons
local y = 460
local function addBtn(text, callback, color)
    local btn = Instance.new("TextButton", main)
    btn.Size = UDim2.new(0.9, 0, 0, 52)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.BackgroundColor3 = color or Color3.fromRGB(0, 170, 255)
    btn.Text = text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 16
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
    btn.MouseButton1Click:Connect(callback)
    y = y + 60
end

addBtn("🍎 Spawn Dragon (Physical)", function() spawnPhysicalFruit("Dragon") end, Color3.fromRGB(255, 100, 0))
addBtn("🐆 Spawn Leopard", function() spawnPhysicalFruit("Leopard") end, Color3.fromRGB(255, 100, 0))
addBtn("🦊 Spawn Kitsune", function() spawnPhysicalFruit("Kitsune") end, Color3.fromRGB(255, 100, 0))
addBtn("🌌 Spawn Random Mythical", function()
    local mythicals = {"Dragon", "Leopard", "Kitsune", "Mammoth", "Dough"}
    for _, f in ipairs(mythicals) do
        spawnPhysicalFruit(f)
        task.wait(1.2)
    end
end, Color3.fromRGB(180, 0, 180))

addBtn("🌧️ Fruit Rain (All Seas)", function()
    addLog("🌧️ Triggering Fruit Rain...", Color3.fromRGB(255, 215, 0))
    for i = 1, 8 do
        fire({"FruitRain"})
        fire({"SpawnAllFruits"})
        task.wait(0.8)
    end
end, Color3.fromRGB(255, 140, 0))

addLog("✅ v2.5 Loaded - Physical Fruit Mode", Color3.fromRGB(0, 255, 120))
addLog("Best in Private Server | Type fruit name + SPAWN", Color3.fromRGB(255, 200, 0))
