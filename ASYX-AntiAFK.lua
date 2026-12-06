
--========================================--
--          ASYX ANTI-AFK v2.1            --
--           Made by ASYX Store           --
--========================================--

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")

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
local Dragging = false
local DragStart
local StartPosition

--========================================--
--                 GUI                    --
--========================================--

local Gui = Instance.new("ScreenGui")
Gui.Name = "ASYX_AntiAFK"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(300, 180)
Main.Position = UDim2.new(0.5, -150, 0.5, -90)
Main.BackgroundColor3 = Color3.fromRGB(13, 18, 32)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(35, 115, 255)
Stroke.Thickness = 2
Stroke.Parent = Main

local FixedScale = Instance.new("UIScale")
FixedScale.Scale = 1
FixedScale.Parent = Main

--========================================--
--                HEADER                  --
--========================================--

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 48)
Header.BackgroundColor3 = Color3.fromRGB(20, 35, 65)
Header.BorderSizePixel = 0
Header.Active = true
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.fromOffset(15, 0)
Title.BackgroundTransparency = 1
Title.Text = "ASYX Anti-AFK"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

--========================================--
--                 STATUS                 --
--========================================--

local Status = Instance.new("TextLabel")
Status.Position = UDim2.fromOffset(0, 65)
Status.Size = UDim2.new(1, 0, 0, 25)
Status.BackgroundTransparency = 1
Status.Text = "●  Anti-AFK Enabled"
Status.TextColor3 = Color3.fromRGB(70, 220, 130)
Status.TextSize = 14
Status.Font = Enum.Font.GothamMedium
Status.Parent = Main

--========================================--
--              TOGGLE BUTTON             --
--========================================--

local Toggle = Instance.new("TextButton")
Toggle.Position = UDim2.fromOffset(35, 103)
Toggle.Size = UDim2.new(1, -70, 0, 38)
Toggle.BackgroundColor3 = Color3.fromRGB(35, 110, 230)
Toggle.Text = "Disable Anti-AFK"
Toggle.TextColor3 = Color3.new(1, 1, 1)
Toggle.TextSize = 14
Toggle.Font = Enum.Font.GothamBold
Toggle.AutoButtonColor = true
Toggle.Parent = Main

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = Toggle

--========================================--
--                 FOOTER                 --
--========================================--

local Footer = Instance.new("TextLabel")
Footer.Name = "ASYX_Branding"
Footer.Position = UDim2.fromOffset(0, 151)
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.BackgroundTransparency = 1
Footer.Text = "Made by ASYX Store"
Footer.TextColor3 = Color3.fromRGB(115, 135, 165)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham
Footer.Parent = Main

--========================================--
--          BRAND PROTECTION              --
--========================================--

local OriginalFooterText = "Made by ASYX Store"
local ProtectingFooter = false

local function RestoreFooter()
    if ProtectingFooter then return end
    ProtectingFooter = true

    pcall(function()
        if Footer.Parent ~= Main then
            Footer.Parent = Main
        end

        if Footer.Text ~= OriginalFooterText then
            Footer.Text = OriginalFooterText
        end

        if not Footer.Visible then
            Footer.Visible = true
        end

        Footer.Position = UDim2.fromOffset(0, 151)
        Footer.Size = UDim2.new(1, 0, 0, 20)
    end)

    ProtectingFooter = false
end

Footer:GetPropertyChangedSignal("Text"):Connect(RestoreFooter)
Footer:GetPropertyChangedSignal("Visible"):Connect(RestoreFooter)
Footer:GetPropertyChangedSignal("Position"):Connect(RestoreFooter)
Footer:GetPropertyChangedSignal("Size"):Connect(RestoreFooter)
Footer.AncestryChanged:Connect(RestoreFooter)

RestoreFooter()

--========================================--
--               DRAG SYSTEM              --
--========================================--

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        Dragging = true
        DragStart = input.Position
        StartPosition = Main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                Dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if Dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then

        local Delta = input.Position - DragStart

        Main.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + Delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + Delta.Y
        )
    end
end)

--========================================--
--          WINDOW RESIZE SYSTEM          --
--========================================--

local function KeepMenuVisible()
    local Camera = workspace.CurrentCamera
    if not Camera then return end

    local Viewport = Camera.ViewportSize
    local MenuWidth = Main.AbsoluteSize.X
    local MenuHeight = Main.AbsoluteSize.Y

    local CurrentX = Main.AbsolutePosition.X
    local CurrentY = Main.AbsolutePosition.Y

    local MaxX = math.max(0, Viewport.X - MenuWidth)
    local MaxY = math.max(0, Viewport.Y - MenuHeight)

    CurrentX = math.clamp(CurrentX, 0, MaxX)
    CurrentY = math.clamp(CurrentY, 0, MaxY)

    Main.Position = UDim2.fromOffset(CurrentX, CurrentY)
end

local Camera = workspace.CurrentCamera

if Camera then
    Camera:GetPropertyChangedSignal("ViewportSize"):Connect(
        KeepMenuVisible
    )
end

--========================================--
--                ANTI-AFK                --
--========================================--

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

--========================================--
--              UPDATE STATUS             --
--========================================--

local function UpdateStatus()
    if Enabled then
        Status.Text = "●  Anti-AFK Enabled"
        Status.TextColor3 = Color3.fromRGB(70, 220, 130)
        Toggle.Text = "Disable Anti-AFK"
        Toggle.BackgroundColor3 = Color3.fromRGB(35, 110, 230)
    else
        Status.Text = "●  Anti-AFK Disabled"
        Status.TextColor3 = Color3.fromRGB(255, 90, 90)
        Toggle.Text = "Enable Anti-AFK"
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

--========================================--
--                  START                 --
--========================================--

StartAntiAFK()
UpdateStatus()
KeepMenuVisible()
