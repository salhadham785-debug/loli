-- [[ Fox Script UI - Complete & Ultra Fixed ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

if CoreGui:FindFirstChild("FoxScriptUI") then CoreGui.FoxScriptUI:Destroy() end
if CoreGui:FindFirstChild("FoxFlyGUI") then CoreGui.FoxFlyGUI:Destroy() end

-- 1. الواجهة الرئيسية
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FoxScriptUI"
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderColor3 = Color3.fromRGB(255, 60, 60)
MainFrame.BorderSizePixel = 2
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
MainFrame.Size = UDim2.new(0, 300, 0, 420)
MainFrame.Active = true
MainFrame.Draggable = true

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 10)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "fox script"
Title.TextColor3 = Color3.fromRGB(255, 60, 60)
Title.TextSize = 22

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
CloseBtn.BorderSizePixel = 0
CloseBtn.Position = UDim2.new(1, -30, 0, 10)
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local MinBtn = Instance.new("TextButton")
MinBtn.Parent = MainFrame
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
MinBtn.BorderSizePixel = 0
MinBtn.Position = UDim2.new(1, -55, 0, 10)
MinBtn.Size = UDim2.new(0, 20, 0, 20)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local MaxBtn = Instance.new("TextButton")
MaxBtn.Parent = MainFrame
MaxBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
MaxBtn.BorderSizePixel = 0
MaxBtn.Position = UDim2.new(1, -80, 0, 10)
MaxBtn.Size = UDim2.new(0, 20, 0, 20)
MaxBtn.Text = "+"
MaxBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Parent = MainFrame
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.Position = UDim2.new(0, 10, 0, 50)
ScrollingFrame.Size = UDim2.new(1, -20, 1, -60)
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 400)
ScrollingFrame.ScrollBarThickness = 4

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = ScrollingFrame
UIListLayout.Padding = UDim.new(0, 10)

local function CreateButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = ScrollingFrame
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btn.BorderColor3 = Color3.fromRGB(60, 60, 80)
    btn.Size = UDim2.new(1, 0, 0, 40)
    btn.Font = Enum.Font.GothamSemibold
    btn.Text = name .. " [OFF]"
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 14
    
    local toggled = false
    btn.MouseButton1Click:Connect(function()
        toggled = not toggled
        if toggled then
            btn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Text = name .. " [ON]"
        else
            btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
            btn.TextColor3 = Color3.fromRGB(200, 200, 200)
            btn.Text = name .. " [OFF]"
        end
        callback(toggled)
    end)
end

--------------------------------------------------
-- 2. نافذة الطيران المستقلة (CFrame Fly - مضمون 100%)
--------------------------------------------------
local FlyGui = Instance.new("ScreenGui")
FlyGui.Name = "FoxFlyGUI"
FlyGui.Parent = CoreGui

local FlyFrame = Instance.new("Frame")
FlyFrame.Parent = FlyGui
FlyFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
FlyFrame.BorderColor3 = Color3.fromRGB(255, 60, 60)
FlyFrame.BorderSizePixel = 2
FlyFrame.Position = UDim2.new(0, 20, 0.4, 0)
FlyFrame.Size = UDim2.new(0, 180, 0, 110)
FlyFrame.Active = true
FlyFrame.Draggable = true

local FlyTitle = Instance.new("TextLabel")
FlyTitle.Parent = FlyFrame
FlyTitle.BackgroundTransparency = 1
FlyTitle.Size = UDim2.new(1, 0, 0, 25)
FlyTitle.Font = Enum.Font.GothamBold
FlyTitle.Text = "Fox Fly Control"
FlyTitle.TextColor3 = Color3.fromRGB(255, 60, 60)
FlyTitle.TextSize = 14

local FlySpeedBox = Instance.new("TextBox")
FlySpeedBox.Parent = FlyFrame
FlySpeedBox.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
FlySpeedBox.BorderColor3 = Color3.fromRGB(70, 70, 90)
FlySpeedBox.Position = UDim2.new(0, 10, 0, 30)
FlySpeedBox.Size = UDim2.new(1, -20, 0, 30)
FlySpeedBox.Font = Enum.Font.Gotham
FlySpeedBox.PlaceholderText = "سرعة الطيران"
FlySpeedBox.Text = "1"
FlySpeedBox.TextColor3 = Color3.fromRGB(255, 255, 255)
FlySpeedBox.TextSize = 12

local FlyToggleBtn = Instance.new("TextButton")
FlyToggleBtn.Parent = FlyFrame
FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
FlyToggleBtn.BorderColor3 = Color3.fromRGB(70, 70, 90)
FlyToggleBtn.Position = UDim2.new(0, 10, 0, 70)
FlyToggleBtn.Size = UDim2.new(1, -20, 0, 30)
FlyToggleBtn.Font = Enum.Font.GothamSemibold
FlyToggleBtn.Text = "Fly [OFF]"
FlyToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
FlyToggleBtn.TextSize = 13

local Flying = false
local FlySpeed = 1
local flyConnection

FlySpeedBox.FocusLost:Connect(function()
    local val = tonumber(FlySpeedBox.Text)
    if val then FlySpeed = val end
end)

FlyToggleBtn.MouseButton1Click:Connect(function()
    Flying = not Flying
    if Flying then
        FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        FlyToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        FlyToggleBtn.Text = "Fly [ON]"
        
        flyConnection = RunService.RenderStepped:Connect(function()
            local character = LocalPlayer.Character
            if character and character:FindFirstChild("HumanoidRootPart") then
                local hrp = character.HumanoidRootPart
                local moveDirection = Vector3.new(0,0,0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    moveDirection = moveDirection + Camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    moveDirection = moveDirection - Camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    moveDirection = moveDirection - Camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    moveDirection = moveDirection + Camera.CFrame.RightVector
                end
                
                if moveDirection.Magnitude > 0 then
                    hrp.CFrame = hrp.CFrame + (moveDirection.Unit * FlySpeed)
                end
                hrp.Velocity = Vector3.new(0,0,0)
            end
        end)
    else
        FlyToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        FlyToggleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        FlyToggleBtn.Text = "Fly [OFF]"
        if flyConnection then
            flyConnection:Disconnect()
        end
    end
end)

--------------------------------------------------
-- 3. باقي المزايا (Noclip, ESP, InfJump, ClickTP, LockCam)
--------------------------------------------------
local NoclipRunning = false
RunService.Stepped:Connect(function()
    if NoclipRunning and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
    end
end)
CreateButton("Noclip", function(state) NoclipRunning = state end)

local EspEnabled = false
CreateButton("ESP", function(state)
    EspEnabled = state
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = p.Character:FindFirstChild("FoxESP")
            if EspEnabled then
                if not h then
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "FoxESP"
                    highlight.Adornee = p.Character
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    highlight.FillTransparency = 0.5
                    highlight.Parent = p.Character
                end
            else
                if h then h:Destroy() end
            end
        end
    end
end)

local InfJumpEnabled = false
UserInputService.JumpRequest:Connect(function()
    if InfJumpEnabled and LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then humanoid:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)
CreateButton("Infinite Jump", function(state) InfJumpEnabled = state end)

local ClickTpEnabled = false
local Mouse = LocalPlayer:GetMouse()
CreateButton("Click TP (Tool)", function(state)
    ClickTpEnabled = state
    if ClickTpEnabled then
        local tool = Instance.new("Tool")
        tool.Name = "Fox Click TP"
        tool.RequiresHandle = false
        tool.Activated:Connect(function()
            if ClickTpEnabled and Mouse.Target and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 3, 0))
            end
        end)
        tool.Parent = LocalPlayer.Backpack
    else
        if LocalPlayer.Backpack:FindFirstChild("Fox Click TP") then LocalPlayer.Backpack["Fox Click TP"]:Destroy() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Fox Click TP") then LocalPlayer.Character["Fox Click TP"]:Destroy() end
    end
end)

CreateButton("Lock Cam", function(state)
    if state then LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
    else LocalPlayer.CameraMode = Enum.CameraMode.Classic end
end)

--------------------------------------------------
-- 4. إغلاق وتحكم الواجهة (- / + / ×)
--------------------------------------------------
MinBtn.MouseButton1Click:Connect(function()
    ScrollingFrame.Visible = false
    MainFrame.Size = UDim2.new(0, 300, 0, 45)
end)

MaxBtn.MouseButton1Click:Connect(function()
    ScrollingFrame.Visible = true
    MainFrame.Size = UDim2.new(0, 300, 0, 420)
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    FlyGui:Destroy()
    if flyConnection then flyConnection:Disconnect() end
    NoclipRunning = false
end)
