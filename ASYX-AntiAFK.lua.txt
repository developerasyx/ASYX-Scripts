
-- ASYX STORE | ANTI-AFK
-- Rebranded Anti-AFK GUI

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer

-- Remove old GUI
local parent = (gethui and gethui()) or CoreGui

if parent:FindFirstChild("ASYX_AntiAFK") then
    parent.ASYX_AntiAFK:Destroy()
end

local AntiAFK = true
local IdleConnection

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ASYX_AntiAFK"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = parent

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 350, 0, 195)
Main.Position = UDim2.new(0.5, -175, 0.5, -97)
Main.BackgroundColor3 = Color3.fromRGB(20, 23, 32)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(30, 110, 255)
Stroke.Thickness = 1.2
Stroke.Parent = Main

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "Anti-AFK Script"
Title.TextColor3 = Color3.fromRGB(55, 145, 255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- Status
local Status = Instance.new("TextLabel")
Status.Position = UDim2.new(0, 15, 0, 62)
Status.Size = UDim2.new(1, -30, 0, 42)
Status.BackgroundColor3 = Color3.fromRGB(29, 33, 44)
Status.Text = "Status: Active"
Status.TextColor3 = Color3.fromRGB(0, 230, 150)
Status.TextSize = 17
Status.Font = Enum.Font.GothamBold
Status.Parent = Main

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 5)
StatusCorner.Parent = Status

-- Toggle Button
local Button = Instance.new("TextButton")
Button.Position = UDim2.new(0, 15, 0, 115)
Button.Size = UDim2.new(1, -30, 0, 38)
Button.BackgroundColor3 = Color3.fromRGB(38, 43, 56)
Button.Text = "Disable"
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.TextSize = 16
Button.Font = Enum.Font.GothamBold
Button.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 5)
ButtonCorner.Parent = Button

-- Footer
local Footer = Instance.new("TextLabel")
Footer.Position = UDim2.new(0, 0, 0, 160)
Footer.Size = UDim2.new(1, 0, 0, 25)
Footer.BackgroundTransparency = 1
Footer.Text = "Made by ASYX Store"
Footer.TextColor3 = Color3.fromRGB(130, 140, 160)
Footer.TextSize = 12
Footer.Font = Enum.Font.Gotham
Footer.Parent = Main

-- Anti-AFK Function
local function EnableAntiAFK()
    if IdleConnection then
        IdleConnection:Disconnect()
    end

    IdleConnection = Player.Idled:Connect(function()
        if AntiAFK then
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end
    end)
end

local function DisableAntiAFK()
    if IdleConnection then
        IdleConnection:Disconnect()
        IdleConnection = nil
    end
end

-- Toggle
Button.MouseButton1Click:Connect(function()
    AntiAFK = not AntiAFK

    if AntiAFK then
        EnableAntiAFK()
        Status.Text = "Status: Active"
        Status.TextColor3 = Color3.fromRGB(0, 230, 150)
        Button.Text = "Disable"
    else
        DisableAntiAFK()
        Status.Text = "Status: Disabled"
        Status.TextColor3 = Color3.fromRGB(255, 85, 85)
        Button.Text = "Enable"
    end
end)

-- Draggable GUI
local dragging = false
local dragStart
local startPos

Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- Start
EnableAntiAFK()
