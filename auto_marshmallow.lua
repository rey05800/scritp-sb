-- ==============================================
-- 🟢 JABAR HUB 🟢
-- Auto Marshmallow | Pencet E Langsung
-- Tanpa deteksi kompor / tanpa error posisi
-- ==============================================
if not game:IsLoaded() then game.Loaded:Wait() end

-- Services
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Hapus menu lama
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- GUI Utama
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 360, 0, 350)
Main.Position = UDim2.new(0.5, -180, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = JabarHub
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- Judul
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Position = UDim2.new(0, 0, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "🟢 Jabar Hub Auto Marshmallow"
Title.TextColor3 = Color3.fromRGB(0, 200, 100)
Title.TextSize = 19
Title.Font = Enum.Font.SourceSansBold

local SisaMS = Instance.new("TextLabel", Main)
SisaMS.Size = UDim2.new(1, 0, 0, 30)
SisaMS.Position = UDim2.new(0, 0, 0, 45)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "Sisa MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 0)
SisaMS.TextSize = 16

local Jadi = Instance.new("TextLabel", Main)
Jadi.Size = UDim2.new(1, -20, 0, 25)
Jadi.Position = UDim2.new(0, 10, 0, 80)
Jadi.BackgroundTransparency = 1
Jadi.Text = "MS Sudah Jadi:"
Jadi.TextColor3 = Color3.new(1,1,1)

local Small = Instance.new("TextLabel", Main)
Small.Size = UDim2.new(1, -20, 0, 22)
Small.Position = UDim2.new(0, 10, 0, 105)
Small.BackgroundTransparency = 1
Small.Text = "Small: 0"
Small.TextColor3 = Color3.new(0.8,0.8,0.8)

local Medium = Instance.new("TextLabel", Main)
Medium.Size = UDim2.new(1, -20, 0, 22)
Medium.Position = UDim2.new(0, 10, 0, 127)
Medium.BackgroundTransparency = 1
Medium.Text = "Medium: 0"
Medium.TextColor3 = Color3.new(0.8,0.8,0.8)

local Large = Instance.new("TextLabel", Main)
Large.Size = UDim2.new(1, -20, 0, 22)
Large.Position = UDim2.new(0, 10, 0, 149)
Large.BackgroundTransparency = 1
Large.Text = "Large: 0"
Large.TextColor3 = Color3.new(0.8,0.8,0.8)

local Water = Instance.new("TextLabel", Main)
Water.Size = UDim2.new(1, -20, 0, 22)
Water.Position = UDim2.new(0, 10, 0, 180)
Water.BackgroundTransparency = 1
Water.Text = "Water: 0"
Water.TextColor3 = Color3.fromRGB(150,180,255)

local Sugar = Instance.new("TextLabel", Main)
Sugar.Size = UDim2.new(1, -20, 0, 22)
Sugar.Position = UDim2.new(0, 10, 0, 202)
Sugar.BackgroundTransparency = 1
Sugar.Text = "Sugar Block Bag: 0"
Sugar.TextColor3 = Color3.fromRGB(150,180,255)

local Gelatin = Instance.new("TextLabel", Main)
Gelatin.Size = UDim2.new(1, -20, 0, 22)
Gelatin.Position = UDim2.new(0, 10, 0, 224)
Gelatin.BackgroundTransparency = 1
Gelatin.Text = "Gelatin: 0"
Gelatin.TextColor3 = Color3.fromRGB(150,180,255)

local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -20, 0, 45)
StartBtn.Position = UDim2.new(0, 10, 0, 260)
StartBtn.BackgroundColor3 = Color3.fromRGB(0,180,0)
StartBtn.Text = "Start AutoMS"
StartBtn.TextColor3 = Color3.new(1,1,1)
StartBtn.TextSize = 18
StartBtn.Font = Enum.Font.SourceSansBold
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0,6)

-- Variabel
local Running = false
local TotalMS, SmallC, MediumC, LargeC = 0,0,0,0
local LocalPlayer = Players.LocalPlayer

-- Ambil Karakter
local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

-- Pegang Barang
local function Equip(nama)
    local char = GetChar()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not bag then return false end
    if char:FindFirstChild(nama) then return true end
    local tool = bag:FindFirstChild(nama)
    if not tool then return false end
    hum:EquipTool(tool)
    task.wait(0.4)
    return true
end

-- ✅ FUNGSI: PENCET E LANGSUNG (TANPA DETEKSI APA PUN)
local function PressE()
    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.2)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    task.wait(0.5)
end

-- Update Hitungan Bahan & Hasil
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local w,s,g = 0,0,0
        SmallC, MediumC, LargeC = 0,0,0
        TotalMS = 0

        local function Cek(p)
            if not p then return end
            for _,v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    if v.Name == "Water" then w=w+1
                    elseif v.Name == "Sugar Block Bag" then s=s+1
                    elseif v.Name == "Gelatin" then g=g+1
                    elseif v.Name == "Marshmallow Small" then SmallC+=1 TotalMS+=1
                    elseif v.Name == "Marshmallow Medium" then MediumC+=1 TotalMS+=1
                    elseif v.Name == "Marshmallow Large" then LargeC+=1 TotalMS+=1
                    end
                end
            end
        end

        Cek(LocalPlayer.Backpack)
        Cek(GetChar())

        SisaMS.Text = "Sisa MS: "..TotalMS
        Small.Text = "Small: "..SmallC
        Medium.Text = "Medium: "..MediumC
        Large.Text = "Large: "..LargeC
        Water.Text = "Water: "..w
        Sugar.Text = "Sugar Block Bag: "..s
        Gelatin.Text = "Gelatin: "..g
    end
end)

-- Proses Masak Otomatis
task.spawn(function()
    while task.wait(0.5) do
        if not Running then continue end
        local char = GetChar()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then task.wait(2) continue end

        -- Langkah 1: Water + E + Tunggu 30 detik
        if not Equip("Water") then Running=false break end
        PressE()
        for _ = 1, 30 do if not Running then break end task.wait(1) end

        -- Langkah 2: Sugar + E
        if not Running then continue end
        if not Equip("Sugar Block Bag") then Running=false break end
        PressE()
        task.wait(1)

        -- Langkah 3: Gelatin + E
        if not Running then continue end
        if not Equip("Gelatin") then Running=false break end
        PressE()
        task.wait(1)

        -- Langkah 4: Tunggu 45 detik
        if not Running then continue end
        for _ = 1, 45 do if not Running then break end task.wait(1) end

        -- Langkah 5: Empty Bag + E
        if not Running then continue end
        if not Equip("Empty Bag") then Running=false break end
        PressE()
        task.wait(2)
    end
end)

-- Tombol Kontrol
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    StartBtn.BackgroundColor3 = Running and Color3.fromRGB(180,0,0) or Color3.fromRGB(0,180,0)
    StartBtn.Text = Running and "Stop AutoMS" or "Start AutoMS"
end)

-- Sembunyi/Tampil Menu: Tekan K
UserInputService.InputBegan:Connect(function(i,p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

print("✅ Jabar Hub | Tanpa Deteksi Kompor Siap!")
