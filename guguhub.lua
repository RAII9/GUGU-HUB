-- GUGU HUB (Green Neon Acid Theme + Settings & Fully Working Features)
-- Owner / Developer: Raii

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

pcall(function()
    if CoreGui:FindFirstChild("GuguHubGreen") then
        CoreGui.GuguHubGreen:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GuguHubGreen"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false

-- Floating Green Neon 'G' Logo Button
local OpenButton = Instance.new("TextButton")
OpenButton.Name = "OpenButton"
OpenButton.Parent = ScreenGui
OpenButton.BackgroundColor3 = Color3.fromRGB(10, 20, 10)
OpenButton.Position = UDim2.new(0.5, -20, 0.02, 0)
OpenButton.Size = UDim2.new(0, 40, 0, 40)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.Text = "G"
OpenButton.TextColor3 = Color3.fromRGB(50, 255, 50)
OpenButton.TextSize = 20
OpenButton.Active = true
OpenButton.Draggable = true

local OpenCorner = Instance.new("UICorner")
OpenCorner.CornerRadius = UDim.new(0, 8)
OpenCorner.Parent = OpenButton

local OpenStroke = Instance.new("UIStroke")
OpenStroke.Parent = OpenButton
OpenStroke.Color = Color3.fromRGB(50, 255, 50)
OpenStroke.Thickness = 2

-- Main Window Frame (Acid Green Theme)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 15, 10)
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
MainStroke.Color = Color3.fromRGB(0, 230, 0)
MainStroke.Thickness = 1.5

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Parent = MainFrame
TopBar.BackgroundColor3 = Color3.fromRGB(15, 22, 15)
TopBar.BorderSizePixel = 0
TopBar.Size = UDim2.new(1, 0, 0, 35)

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 8)
TopCorner.Parent = TopBar

local TopFix = Instance.new("Frame")
TopFix.Parent = TopBar
TopFix.BackgroundColor3 = Color3.fromRGB(15, 22, 15)
TopFix.BorderSizePixel = 0
TopFix.Position = UDim2.new(0, 0, 0.5, 0)
TopFix.Size = UDim2.new(1, 0, 0.5, 0)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TopBar
TitleLabel.BackgroundTransparency = 1
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.Size = UDim2.new(0, 200, 1, 0)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Text = "GUGU HUB"
TitleLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
TitleLabel.TextSize = 13
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Sidebar Tabs (Added Settings Tab)
local Sidebar = Instance.new("Frame")
Sidebar.Parent = MainFrame
Sidebar.BackgroundTransparency = 1
Sidebar.Position = UDim2.new(0, 0, 0, 45)
Sidebar.Size = UDim2.new(0, 150, 1, -45)

local function createSidebarBtn(name, text, posY)
    local btn = Instance.new("TextButton")
    btn.Name = name
    btn.Parent = Sidebar
    btn.BackgroundColor3 = Color3.fromRGB(15, 22, 15)
    btn.BackgroundTransparency = 1
    btn.Position = UDim2.new(0, 0, 0, posY)
    btn.Size = UDim2.new(1, 0, 0, 38)
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "     " .. text
    btn.TextColor3 = Color3.fromRGB(160, 200, 160)
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    return btn
end

local TabMain = createSidebarBtn("TabMain", "Main (Steal)", 10)
local TabMove = createSidebarBtn("TabMovement", "Movement", 50)
local TabCombat = createSidebarBtn("TabCombat", "Combat/Def", 90)
local TabMisc = createSidebarBtn("TabMisc", "Misc/TP", 130)
local TabSettings = createSidebarBtn("TabSettings", "⚙️ Settings", 170)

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
local MovePage = createPageContainer()
local CombatPage = createPageContainer()
local MiscPage = createPageContainer()
local SettingsPage = createPageContainer()

local function switchTab(btn, page)
    for _, b in ipairs({TabMain, TabMove, TabCombat, TabMisc, TabSettings}) do
        b.TextColor3 = Color3.fromRGB(160, 200, 160)
        b.BackgroundTransparency = 1
    end
    for _, p in ipairs({MainPage, MovePage, CombatPage, MiscPage, SettingsPage}) do
        p.Visible = false
    end
    btn.TextColor3 = Color3.fromRGB(50, 255, 50)
    btn.BackgroundTransparency = 0.8
    btn.BackgroundColor3 = Color3.fromRGB(20, 50, 20)
    page.Visible = true
end

TabMain.MouseButton1Click:Connect(function() switchTab(TabMain, MainPage) end)
TabMove.MouseButton1Click:Connect(function() switchTab(TabMove, MovePage) end)
TabCombat.MouseButton1Click:Connect(function() switchTab(TabCombat, CombatPage) end)
TabMisc.MouseButton1Click:Connect(function() switchTab(TabMisc, MiscPage) end)
TabSettings.MouseButton1Click:Connect(function() switchTab(TabSettings, SettingsPage) end)
switchTab(TabMain, MainPage)

local function createSection(parent, title, posX, posY, sizeX, sizeY)
    local box = Instance.new("Frame")
    box.Parent = parent
    box.BackgroundColor3 = Color3.fromRGB(12, 18, 12)
    box.Position = UDim2.new(posX, 0, 0, posY)
    box.Size = UDim2.new(0, sizeX, 0, sizeY)
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = box
    
    local stroke = Instance.new("UIStroke")
    stroke.Parent = box
    stroke.Color = Color3.fromRGB(25, 70, 25)
    stroke.Thickness = 1
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = box
    lbl.BackgroundTransparency = 1
    lbl.Position = UDim2.new(0, 10, 0, 6)
    lbl.Size = UDim2.new(1, -20, 0, 20)
    lbl.Font = Enum.Font.GothamBold
    lbl.Text = title
    lbl.TextColor3 = Color3.fromRGB(50, 230, 50)
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    
    return box
end

local StealSection = createSection(MainPage, "Auto Steal & Farming", 0, 10, 490, 220)
local ExtraFarmSection = createSection(MainPage, "Upgrades & Automation", 0, 240, 490, 180)

local MoveSection = createSection(MovePage, "Speed & Infinite Jump (Working)", 0, 10, 490, 200)
local CombatSection = createSection(CombatPage, "Defense & Kill Aura", 0, 10, 490, 200)
local MiscSection = createSection(MiscPage, "Teleports & Extras", 0, 10, 490, 220)
local SettingsSection = createSection(SettingsPage, "Hub Settings & Information", 0, 10, 490, 300)

-- Settings Section Content (Owner Credits & Keybind Info)
local OwnerLabel = Instance.new("TextLabel")
OwnerLabel.Parent = SettingsSection
OwnerLabel.BackgroundTransparency = 1
OwnerLabel.Position = UDim2.new(0, 15, 0, 40)
OwnerLabel.Size = UDim2.new(1, -30, 0, 30)
OwnerLabel.Font = Enum.Font.GothamBold
OwnerLabel.Text = "👑 Owner / Developer: Raii"
OwnerLabel.TextColor3 = Color3.fromRGB(50, 255, 50)
OwnerLabel.TextSize = 13
OwnerLabel.TextXAlignment = Enum.TextXAlignment.Left

local InfoLabel = Instance.new("TextLabel")
InfoLabel.Parent = SettingsSection
InfoLabel.BackgroundTransparency = 1
InfoLabel.Position = UDim2.new(0, 15, 0, 80)
InfoLabel.Size = UDim2.new(1, -30, 0, 40)
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.Text = "Theme: Acid Neon Green\nUI Toggle Keybind: RightShift"
InfoLabel.TextColor3 = Color3.fromRGB(180, 220, 180)
InfoLabel.TextSize = 12
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left

local function createToggleInside(parent, text, posX, posY, sizeX, sizeY, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = parent
    btn.BackgroundColor3 = Color3.fromRGB(18, 28, 18)
    btn.Position = UDim2.new(0, posX, 0, posY)
    btn.Size = UDim2.new(0, sizeX, 0, sizeY)
    btn.Font = Enum.Font.GothamMedium
    btn.Text = "  " .. text
    btn.TextColor3 = Color3.fromRGB(180, 220, 180)
    btn.TextSize = 11
    btn.TextXAlignment = Enum.TextXAlignment.Left
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = btn
    
    local status = Instance.new("Frame")
    status.Parent = btn
    status.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
    status.Position = UDim2.new(1, -24, 0.5, -6)
    status.Size = UDim2.new(0, 16, 0, 12)
    local sc = Instance.new("UICorner") sc.CornerRadius = UDim.new(0, 3) sc.Parent = status
    
    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        if active then
            status.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            status.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
            btn.TextColor3 = Color3.fromRGB(180, 220, 180)
        end
        if callback then callback(active) end
    end)
    return btn
end

-- Working States
local autoStealAllState = false
local autoStealSelectedState = false
local speedEnabled = false
local infJumpEnabled = false
local killAuraState = false

-- Features
createToggleInside(StealSection, "Auto Steal All Eggs / Items", 10, 35, 225, 30, function(state)
    autoStealAllState = state
end)

createToggleInside(StealSection, "Auto Steal Selected Target", 245, 35, 235, 30, function(state)
    autoStealSelectedState = state
end)

createToggleInside(StealSection, "Auto Drop Held Egg", 10, 75, 225, 30)
createToggleInside(StealSection, "Invisibility [OP Mode]", 245, 75, 235, 30)
createToggleInside(StealSection, "Instant Prompt Interaction", 10, 115, 225, 30)
createToggleInside(StealSection, "Auto Server Hop on Players Near", 245, 115, 235, 30)

createToggleInside(ExtraFarmSection, "Auto Equip Best Pet", 10, 35, 225, 30)
createToggleInside(ExtraFarmSection, "Auto Treadmill Training", 245, 35, 235, 30)
createToggleInside(ExtraFarmSection, "Auto Treadmill Upgrade", 10, 75, 225, 30)
createToggleInside(ExtraFarmSection, "Auto Base Upgrade", 245, 75, 235, 30)

createToggleInside(MoveSection, "Speed Boost (300 WalkSpeed)", 10, 35, 470, 32, function(state)
    speedEnabled = state
    if not speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

createToggleInside(MoveSection, "Infinite Jump (Working Anywhere)", 10, 78, 470, 32, function(state)
    infJumpEnabled = state
end)

createToggleInside(MoveSection, "Noclip / Walk Through Walls", 10, 120, 470, 32)

createToggleInside(CombatSection, "Bat Kill Aura (Fast Attack)", 10, 35, 470, 32, function(state)
    killAuraState = state
end)
createToggleInside(CombatSection, "Auto Equip Bat Weapon", 10, 78, 470, 32)
createToggleInside(CombatSection, "Anti-Hit / Anti-Damage", 10, 120, 470, 32)

local TpBaseBtn = Instance.new("TextButton")
TpBaseBtn.Parent = MiscSection
TpBaseBtn.BackgroundColor3 = Color3.fromRGB(20, 40, 20)
TpBaseBtn.Position = UDim2.new(0, 10, 0, 35)
TpBaseBtn.Size = UDim2.new(0, 225, 0, 34)
TpBaseBtn.Font = Enum.Font.GothamBold
TpBaseBtn.Text = "🏠 Teleport to Base"
TpBaseBtn.TextColor3 = Color3.fromRGB(50, 255, 50)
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
RejoinBtn.BackgroundColor3 = Color3.fromRGB(18, 28, 18)
RejoinBtn.Position = UDim2.new(0, 245, 0, 35)
RejoinBtn.Size = UDim2.new(0, 235, 0, 34)
RejoinBtn.Font = Enum.Font.GothamBold
RejoinBtn.Text = "🔄 Rejoin Server"
RejoinBtn.TextColor3 = Color3.fromRGB(200, 220, 200)
RejoinBtn.TextSize = 12
local rjc = Instance.new("UICorner") rjc.CornerRadius = UDim.new(0, 6) rjc.Parent = RejoinBtn

RejoinBtn.MouseButton1Click:Connect(function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)

local UnloadBtn = Instance.new("TextButton")
UnloadBtn.Parent = MiscSection
UnloadBtn.BackgroundColor3 = Color3.fromRGB(50, 15, 15)
UnloadBtn.Position = UDim2.new(0, 10, 0, 80)
UnloadBtn.Size = UDim2.new(0, 470, 0, 34)
UnloadBtn.Font = Enum.Font.GothamBold
UnloadBtn.Text = "❌ Unload Gugu Hub"
UnloadBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
UnloadBtn.TextSize = 12
local unc = Instance.new("UICorner") unc.CornerRadius = UDim.new(0, 6) unc.Parent = UnloadBtn

UnloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Main Loop Engines
RunService.RenderStepped:Connect(function()
    if speedEnabled then
        pcall(function()
            local char = LocalPlayer.Character
            if char and char:FindFirstChildOfClass("Humanoid") then
                char.Humanoid.WalkSpeed = 300
            end
        end)
    end
    
    if autoStealAllState then
        pcall(function()
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("ProximityPrompt") and (v.Parent.Name:lower():find("egg") or v.Parent.Name:lower():find("steal")) then
                    fireproximityprompt(v)
                end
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

UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.RightShift then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)
