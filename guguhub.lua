-- GUGU HUB (Ajjans Style UI + 300 Speed & Inf Jump Working)
-- Developer: raii

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

pcall(function()
    if CoreGui:FindFirstChild("GuguHubAjjans") then
        CoreGui.GuguHubAjjans:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GuguHub"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Floating Red 'A' Logo Button
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Parent = ScreenGui
OpenButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
OpenButton.Position = UDim2.new(0.5, -20, 0.02, 0)
OpenButton.Size = UDim2.new(0, 40, 0, 40)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.Text = "G"
OpenButton.TextColor3 = Color3.fromRGB(255, 50, 50)
OpenButton.TextSize = 20
OpenButton.Active = true
OpenButton.Draggable = true

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 8)
OpenCorner.Parent = OpenButton

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Parent = OpenButton
OpenStroke.Color = Color3.fromRGB(255, 50, 50)
OpenStroke.Thickness = 2

-- Main Window Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 12)
MainFrame.BorderSizePixel = 0
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 680, 0, 440)
MainFrame.Active = true
MainFrame.Draggable = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Parent = MainFrame
MainStroke.Color = Color3.fromRGB(200, 30, 30)
MainStroke.Thickness = 1.5

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(22, 18, 18)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 8)
TopCorner.Parent = TopBar

local TopFix = Instance.new("Frame")
TopFix.Parent = TopBar
TopFix.BackgroundColor3 = Color3.fromRGB(22, 18, 18)
TopFix.BorderSizePixel = 0
TopFix.Position = UDim2.new(0, 0, 0.5, 0)
TopFix.Size = UDim2.new(1, 0, 0.5, 0)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.Size = UDim2.new(0, 150, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "AJJANS"
TitleLabel.TextColor3 = Color3.fromRGB(230, 50, 50)
TitleLabel.TextSize = 13
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

local StatsLabel = Instance.new("TextLabel")
StatsLabel.Parent = TopBar
StatsLabel.BackgroundTransparency = 1
StatsLabel.Position = UDim2.new(0, 200, 0, 0)
StatsLabel.Size = UDim2.new(0, 200, 1, 0)
StatsLabel.Font = Enum.Font.GothamMedium
StatsLabel.Text = "FPS: 60   PING: 45ms   VER: V.4.05"
StatsLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatsLabel.TextSize = 11
StatsLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Sidebar Tabs
local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundTransparency = 1
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.Size = UDim2.new(0, 150, 1, -45)

local function createSidebarBtn(name, text, posY)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = Sidebar
    btn.BackgroundColor3 = Color3.fromRGB(22, 18, 18)
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, 0, 0, posY)
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "     " .. text
    btn.TextColor3 = Color3.fromRGB(170, 170, 170)
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    return btn
end

local TabMain = createSidebarBtn("TabMain", "Main", 10)
local TabAuto = createSidebarBtn("TabAutomation", "Automation", 50)
local TabEvents = createSidebarBtn("TabEvents", "Events", 90)
local TabMisc = createSidebarBtn("TabMisc", "Misc", 130)

-- Content Pages
local function createPageContainer()
    local page = Instance.new("ScrollingFrame")
    page.Parent = MainFrame
    page.BackgroundTransparency = 1
    page.Position = UDim2.new(0, 160, 0, 45)
    page.Size = UDim2.new(0, 510, 1, -55)
    page.CanvasSize = UDim2.new(0, 0, 0, 500)
    page.ScrollBarThickness = 3
    page.Visible = false
    return page
end

local MainPage = createPageContainer()
MainPage.Visible = true
local AutoPage = createPageContainer()
local EventsPage = createPageContainer()
local MiscPage = createPageContainer()

local function switchTab(btn, page)
    for _, b in ipairs({TabMain, TabAuto, TabEvents, TabMisc}) do
        b.TextColor3 = Color3.fromRGB(170, 170, 170)
        b.BackgroundTransparency = 1
    end
    for _, p in ipairs({MainPage, AutoPage, EventsPage, MiscPage}) do
        p.Visible = false
    end
    btn.TextColor3 = Color3.fromRGB(230, 50, 50)
    btn.BackgroundTransparency = 0.8
    btn.BackgroundColor3 = Color3.fromRGB(50, 20, 20)
    page.Visible = true
end

TabMain.MouseButton1Click:Connect(function() switchTab(TabMain, MainPage) end)
TabAuto.MouseButton1Click:Connect(function() switchTab(TabAuto, AutoPage) end)
TabEvents.MouseButton1Click:Connect(function() switchTab(TabEvents, EventsPage) end)
TabMisc.MouseButton1Click:Connect(function() switchTab(TabMisc, MiscPage) end)
switchTab(TabMain, MainPage)

local function createSection(parent, title, posX, posY, sizeX, sizeY)
    local box = Instance.new("Frame")
    box.Parent = parent
    box.BackgroundColor3 = Color3.fromRGB(20, 16, 16)
    box.Position = UDim2.new(posX, 0, 0, posY)
    box.Size = UDim2.new(0, sizeX, 0, sizeY)
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = box
    
    local stroke = Instance.new("UIStroke")
    stroke.Parent = box
    stroke.Color = Color3.fromRGB(45, 25, 25)
    stroke.Thickness = 1
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = box
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 10, 0, 6)
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = title
    lbl.TextColor3 = Color3.fromRGB(220, 50, 50)
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    return box
end

local StealSection = createSection(MainPage, "Steal Eggs", 0, 10, 240, 260)
local MovementSection = createSection(MainPage, "Movement (Speed & Jump)", 0, 280, 240, 140)
local DefenseSection = createSection(MainPage, "Defense", 250, 10, 240, 220)
local UpgradesSection = createSection(MainPage, "Upgrades", 250, 240, 240, 180)

local function createToggleInside(parent, text, posY, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundColor3 = Color3.fromRGB(28, 22, 22)
    btn.Position = UDim2.new(0, 10, 0, posY)
    btn.Size = UDim2.new(1, -20, 0, 28)
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(180, 180, 180)
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn
    
    local status = Instance.new("Frame")
    status.Parent = btn
    status.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
    status.Position = UDim2.new(1, -24, 0.5, -6)
    status.Size = UDim2.new(0, 16, 0, 12)
    local sc = Instance.new("UICorner") sc.CornerRadius = UDim.new(0, 3) sc.Parent = status
    
    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        if active then
            status.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            status.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
            btn.TextColor3 = Color3.fromRGB(180, 180, 180)
        end
        if callback then callback(active) end
    end)
    return btn
end

-- Working States
local speedEnabled = false
local infJumpEnabled = false

-- Movement Toggles (300 Speed & Inf Jump)
createToggleInside(MovementSection, "Speed Boost (300 Speed)", 30, function(state)
    speedEnabled = state
    if not speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

createToggleInside(MovementSection, "Infinite Jump", 70, function(state)
    infJumpEnabled = state
end)

-- Main Page Toggles
createToggleInside(StealSection, "Auto Steal Selected", 35)
createToggleInside(StealSection, "Auto Steal All", 70)
createToggleInside(StealSection, "Auto Drop Held Egg", 105)
createToggleInside(StealSection, "Invisibility [OP]", 140)
createToggleInside(StealSection, "Enable Server Hop", 175)

createToggleInside(DefenseSection, "Bat Kill Aura", 30)
createToggleInside(DefenseSection, "Auto Equip Bat", 75)
createToggleInside(DefenseSection, "Anti-Hit", 110)
createToggleInside(DefenseSection, "Anti-Trap", 145)

createToggleInside(UpgradesSection, "Auto Equip Best Pet", 30)
createToggleInside(UpgradesSection, "Auto Treadmill Training", 65)
createToggleInside(UpgradesSection, "Auto Treadmill Upgrade", 100)

-- Misc Page (Teleport Base, Rejoin, Unload)
local MiscSection = createSection(MiscPage, "Hub Controls & Extras", 0, 10, 490, 200)

local TpBaseBtn = Instance.new("TextButton")
TpBaseBtn.Parent = MiscSection
TpBaseBtn.BackgroundColor3 = Color3.fromRGB(35, 15, 15)
TpBaseBtn.Position = UDim2.new(0, 10, 0, 35)
TpBaseBtn.Size = UDim2.new(0, 220, 0, 32)
TpBaseBtn.Font = Enum.Font.GothamBold
TpBaseBtn.Text = "🏠 Teleport to Base"
TpBaseBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
TpBaseBtn.TextSize = 12
local tpc = Instance.new("UICorner") tpc.CornerRadius = UDim.new(0, 6) tpc.Parent = TpBaseBtn

TpBaseBtn.MouseButton1Click:Connect(function()
    pcall(function()
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if (obj.Name:lower():find("base") or obj.Name:lower():find("plot")) and (obj:IsA("BasePart") or obj:IsA("Model")) then
                    local targetPart = obj:IsA("Model") and (obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")) or obj
                    if targetPart then
                        char.HumanoidRootPart.CFrame = targetPart.CFrame + Vector3.new(0, 5, 0)
                        break
                    end
                end
            end
        end
    end)
end)

local RejoinBtn = Instance.new("TextButton")
RejoinBtn.Parent = MiscSection
RejoinBtn.BackgroundColor3 = Color3.fromRGB(28, 22, 22)
RejoinBtn.Position = UDim2.new(0, 240, 0, 35)
RejoinBtn.Size = UDim2.new(0, 230, 0, 32)
RejoinBtn.Font = Enum.Font.GothamBold
RejoinBtn.Text = "🔄 Rejoin Server"
RejoinBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
RejoinBtn.TextSize = 12
local rjc = Instance.new("UICorner") rjc.CornerRadius = UDim.new(0, 6) rjc.Parent = RejoinBtn

RejoinBtn.MouseButton1Click:Connect(function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)

local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Parent = MiscSection
UnloadBtn.BackgroundColor3 = Color3.fromRGB(50, 15, 15)
UnloadBtn.Position = UDim2.new(0, 10, 0, 80)
UnloadBtn.Size = UDim2.new(0, 460, 0, 32)
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.Text = "❌ Unload Script"
UnloadBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
UnloadBtn.TextSize = 12
local unc = Instance.new("UICorner") unc.CornerRadius = UDim.new(0, 6) unc.Parent = UnloadBtn

UnloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Background Engine for 300 Speed & Infinite Jump
RunService.RenderStepped:Connect(function()
    if speedEnabled then
        pcall(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChildOfClass("Humanoid") then
                char.Humanoid.WalkSpeed = 300
            end
        end)
    end
end)

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled then
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then hum:ChangeState(Enum.HumanoidState.Jumping) end
            end
        end)
    end
end)

-- UI Toggle Keybind (RightShift)
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
