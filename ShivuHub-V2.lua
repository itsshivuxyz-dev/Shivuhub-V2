-- Anti duplicate
if game.CoreGui:FindFirstChild("ShivuHub") then
    game.CoreGui.ShivuHub:Destroy()
end

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local LocalPlayer = Players.LocalPlayer

-- Notification
pcall(function()
    game.StarterGui:SetCore("SendNotification", {
        Title = "Shivu Hub V2",
        Text = "Loaded Successfully",
        Duration = 5
    })
end)

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "ShivuHub"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0,0,0,0)
Main.Position = UDim2.new(0.5,0,0.5,0)
Main.AnchorPoint = Vector2.new(0.5,0.5)
Main.BackgroundColor3 = Color3.fromRGB(10,10,10)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main)

TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back), {
    Size = UDim2.new(0,420,0,260)
}):Play()

-- TopBar
local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1,0,0,40)
TopBar.BackgroundColor3 = Color3.fromRGB(20,20,20)
Instance.new("UICorner", TopBar)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1,0,1,0)
Title.BackgroundTransparency = 1
Title.Text = "Shivu Hub V2"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

-- Minimize
local Minimize = Instance.new("TextButton", TopBar)
Minimize.Size = UDim2.new(0,30,0,30)
Minimize.Position = UDim2.new(1,-35,0.5,-15)
Minimize.Text = "-"
Minimize.BackgroundColor3 = Color3.fromRGB(30,30,30)
Minimize.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", Minimize)

-- Tabs
local TabHolder = Instance.new("Frame", Main)
TabHolder.Size = UDim2.new(0,100,1,-40)
TabHolder.Position = UDim2.new(0,0,0,40)
TabHolder.BackgroundColor3 = Color3.fromRGB(15,15,15)

local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1,-100,1,-40)
Content.Position = UDim2.new(0,100,0,40)
Content.BackgroundTransparency = 1

local function createTab(name, pos)
    local btn = Instance.new("TextButton", TabHolder)
    btn.Size = UDim2.new(1,0,0,40)
    btn.Position = UDim2.new(0,0,0,pos)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(25,25,25)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    Instance.new("UICorner", btn)

    local page = Instance.new("Frame", Content)
    page.Size = UDim2.new(1,0,1,0)
    page.Visible = false

    btn.MouseButton1Click:Connect(function()
        for _,v in pairs(Content:GetChildren()) do
            v.Visible = false
        end
        page.Visible = true
    end)

    return page
end

local Combat = createTab("Combat",0)
local PlayerTab = createTab("Player",40)
local Settings = createTab("Settings",80)

Combat.Visible = true

-- Auto Block
local enabled = false
local blockDistance = 9
local lastBlock = 0

local AutoBlockBtn = Instance.new("TextButton", Combat)
AutoBlockBtn.Size = UDim2.new(0,200,0,40)
AutoBlockBtn.Position = UDim2.new(0.5,-100,0.2,0)
AutoBlockBtn.Text = "Auto Block: OFF"
AutoBlockBtn.BackgroundColor3 = Color3.fromRGB(25,25,25)
AutoBlockBtn.TextColor3 = Color3.fromRGB(255,255,255)
Instance.new("UICorner", AutoBlockBtn)

local function IsFacing(e,m)
    return e.CFrame.LookVector:Dot((m.Position - e.Position).Unit) > 0.5
end

local function AutoBlock()
    while enabled do
        task.wait(0.05)
        local my = LocalPlayer.Character
        if not my or not my:FindFirstChild("HumanoidRootPart") then continue end
        local myHRP = my.HumanoidRootPart

        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local e = plr.Character.HumanoidRootPart
                local dist = (e.Position - myHRP.Position).Magnitude

                if dist < blockDistance and IsFacing(e,myHRP) then
                    if tick() - lastBlock > 0.8 then
                        lastBlock = tick()
                        VIM:SendKeyEvent(true,"F",false,game)
                        task.wait(0.15)
                        VIM:SendKeyEvent(false,"F",false,game)
                    end
                end
            end
        end
    end
end

AutoBlockBtn.MouseButton1Click:Connect(function()
    enabled = not enabled
    AutoBlockBtn.Text = enabled and "Auto Block: ON" or "Auto Block: OFF"
    if enabled then task.spawn(AutoBlock) end
end)

-- WalkSpeed Slider
local WalkBtn = Instance.new("TextButton", PlayerTab)
WalkBtn.Size = UDim2.new(0,200,0,40)
WalkBtn.Position = UDim2.new(0.5,-100,0.2,0)
WalkBtn.Text = "Speed: 16"

WalkBtn.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.WalkSpeed += 5
        WalkBtn.Text = "Speed: "..hum.WalkSpeed
    end
end)

-- JumpPower
local JumpBtn = Instance.new("TextButton", PlayerTab)
JumpBtn.Size = UDim2.new(0,200,0,40)
JumpBtn.Position = UDim2.new(0.5,-100,0.4,0)
JumpBtn.Text = "Jump: 50"

JumpBtn.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then
        hum.JumpPower += 10
        JumpBtn.Text = "Jump: "..hum.JumpPower
    end
end)

-- Mini Icon
local MiniIcon = Instance.new("Frame", ScreenGui)
MiniIcon.Size = UDim2.new(0,50,0,50)
MiniIcon.Position = UDim2.new(0.1,0,0.5,0)
MiniIcon.BackgroundColor3 = Color3.fromRGB(20,20,20)
MiniIcon.Visible = false
MiniIcon.Active = true
MiniIcon.Draggable = true
Instance.new("UICorner", MiniIcon)

local Logo = Instance.new("ImageLabel", MiniIcon)
Logo.Size = UDim2.new(1,0,1,0)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://PUT_ID"

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    MiniIcon.Visible = true
end)

MiniIcon.InputBegan:Connect(function()
    Main.Visible = true
    MiniIcon.Visible = false
end)

-- Toggle
UIS.InputBegan:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)
