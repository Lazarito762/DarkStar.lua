--// LOAD
local player = game.Players.LocalPlayer
local rs = game:GetService("RunService")

--// ESTADOS
local AutoFarm = false
local AutoEgg = false

--// FUNÇÕES BASE
local function getRoot()
    local char = player.Character or player.CharacterAdded:Wait()
    return char:FindFirstChild("HumanoidRootPart")
end

local function notify(txt)
    game.StarterGui:SetCore("SendNotification", {
        Title = "🦕 PRIOR EXTINCTION",
        Text = txt,
        Duration = 3
    })
end

--// ===== FÓSSEIS =====

local function getFossils()
    local t = {}
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local n = v.Name:lower()
            if n:find("fossil") then
                table.insert(t, v)
            end
        end
    end
    return t
end

local function farmFossils()
    local root = getRoot()
    if not root then return end

    for _,f in pairs(getFossils()) do
        local name = f.Name:lower()

        if name:find("medium") or name:find("large") then
            root.CFrame = f.CFrame + Vector3.new(0,3,0)
            task.wait(0.4)
        end
    end
end

--// ===== OVOS (PÁSCOA 2026) =====

local function getEggs()
    local eggs = {}

    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            local n = v.Name:lower()

            if n:find("egg") or n:find("easter") then
                table.insert(eggs, v)
            end
        end
    end

    return eggs
end

local function farmEggs()
    local root = getRoot()
    if not root then return end

    for _,egg in pairs(getEggs()) do
        notify("🥚 Ovo encontrado: "..egg.Name)

        root.CFrame = egg.CFrame + Vector3.new(0,3,0)
        task.wait(0.5)
    end
end

--// ===== LOOP =====

task.spawn(function()
    while true do
        if AutoFarm then
            pcall(farmFossils)
        end

        if AutoEgg then
            pcall(farmEggs)
        end

        task.wait(2)
    end
end)

--// ===== UI SIMPLES =====

local gui = Instance.new("ScreenGui", player.PlayerGui)

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,250,0,150)
frame.Position = UDim2.new(0.5,-125,0.5,-75)
frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
frame.Active = true
frame.Draggable = true

local function makeBtn(text, y, callback)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(1,-20,0,40)
    b.Position = UDim2.new(0,10,0,y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(40,40,40)

    b.MouseButton1Click:Connect(callback)
end

makeBtn("AUTO FOSSIL OFF",10,function(btn)
    AutoFarm = not AutoFarm
    btn.Text = AutoFarm and "AUTO FOSSIL ON" or "AUTO FOSSIL OFF"
end)

makeBtn("AUTO OVO OFF",60,function(btn)
    AutoEgg = not AutoEgg
    btn.Text = AutoEgg and "AUTO OVO ON" or "AUTO OVO OFF"
end)

notify("DarkStar Carregado!")
