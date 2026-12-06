
-- ASYX Anti-AFK
-- Made by ASYX Store

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local Player = Players.LocalPlayer
if not Player then return end

local PlayerGui = Player:WaitForChild("PlayerGui")

-- Remove previous GUI
local OldGui = PlayerGui:FindFirstChild("ASYX_AntiAFK")
if OldGui then
    OldGui:Destroy()
end

local Enabled = true
local IdleConnection

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "ASYX_AntiAFK"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(230, 125)
Main.Position = UDim2.new(0.5, -115, 0.5, -62)
Main.BackgroundColor3 = Color3.fromRGB(15, 20, 35)
Main.BorderSizePixel = 0
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(40, 120, 255)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundTransparency = 1
Title.Text = "ASYX Anti-AFK"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 17
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

local Status = Instance.new("TextLabel")
Status.Position = UDim2.fromOffset(0, 38)
Status.Size = UDim2.new(1, 0, 0, 22)
Status.BackgroundTransparency = 1
Status.Text = "Status: ENABLED"
Status.TextColor3 = Color3.fromRGB(80, 220, 130)
Status.TextSize = 12
Status.Font = Enum.Font.Gotham
Status.Parent = Main

local Toggle = Instance.new("TextButton")
Toggle.Position = UDim2.fromOffset(25, 66)
Toggle.Size = UDim2.new(1, -50, 0, 30)
Toggle.BackgroundColor3 = Color3.fromRGB(35, 110, 230)
Toggle.Text = "Disable"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 13
Toggle.Font = Enum.Font.GothamBold
Toggle.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = Toggle

local Footer = Instance.new("TextLabel")
Footer.Position = UDim2.fromOffset(0, 101)
Footer.Size = UDim2.new(1, 0, 0, 18)
Footer.BackgroundTransparency = 1
Footer.Text = "Made by ASYX Store"
Footer.TextColor3 = Color3.fromRGB(130, 145, 170)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham
Footer.Parent = Main

-- Anti-AFK
local function StartAntiAFK()
    if IdleConnection then
        IdleConnection:Disconnect()
        IdleConnection = nil
    end

    IdleConnection = Player.Idled:Connect(function()
        if not Enabled then return end

        pcall(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new(0, 0))
        end)
    end)
end

local function UpdateStatus()
    if Enabled then
        Status.Text = "Status: ENABLED"
        Status.TextColor3 = Color3.fromRGB(80, 220, 130)
        Toggle.Text = "Disable"
        Toggle.BackgroundColor3 = Color3.fromRGB(35, 110, 230)
    else
        Status.Text = "Status: DISABLED"
        Status.TextColor3 = Color3.fromRGB(255, 100, 100)
        Toggle.Text = "Enable"
        Toggle.BackgroundColor3 = Color3.fromRGB(180, 55, 55)
    end
end

Toggle.MouseButton1Click:Connect(function()
    Enabled = not Enabled
    UpdateStatus()

    if Enabled then
        StartAntiAFK()
    elseif IdleConnection then
        IdleConnection:Disconnect()
        IdleConnection = nil
    end
end)

StartAntiAFK()
UpdateStatus()
