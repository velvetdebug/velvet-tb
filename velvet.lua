-- VELVET TB
-- minimal edition | clean triggerbot
-- by velvet

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ========== НАСТРОЙКИ ==========
local Settings = {
    Enabled = true,
    Active = false,
    ClickDelay = 0.01,
    TeamCheck = false,
    Whitelist = {},
    SkipWelcome = false,
}

local running = true
local shots = 0
local cpsUpdateTime = tick()
local welcomeShown = false

-- ========== ЦВЕТА ==========
local colors = {
    bg = Color3.fromRGB(20, 20, 22),
    card = Color3.fromRGB(28, 28, 32),
    border = Color3.fromRGB(45, 45, 50),
    accent = Color3.fromRGB(180, 140, 160),
    text = Color3.fromRGB(220, 220, 225),
    textDim = Color3.fromRGB(130, 130, 140),
    enemy = Color3.fromRGB(200, 120, 120),
    friend = Color3.fromRGB(140, 170, 150),
}

-- ========== ФУНКЦИИ ==========
local function UpdateCPS()
    if tick() - cpsUpdateTime > 1 then
        cpsUpdateTime = tick()
        shots = 0
    end
end

local function IsFriend(playerName)
    for _, name in ipairs(Settings.Whitelist) do
        if name == playerName then return true end
    end
    return false
end

local function ShouldTarget(player)
    if not player or player == LocalPlayer then return false end
    if Settings.TeamCheck and LocalPlayer.Team and player.Team then
        if LocalPlayer.Team == player.Team then return false end
    end
    if IsFriend(player.Name) then return false end
    return true
end

local function IsValidTarget(hit)
    if not hit then return false end
    local model = hit.Parent
    while model and not model:IsA("Model") do model = model.Parent end
    if not model then return false end
    local humanoid = model:FindFirstChildWhichIsA("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return false end
    local player = Players:GetPlayerFromCharacter(model)
    if player then return ShouldTarget(player) end
    return true
end

local function StartSpam()
    while Settings.Active and Settings.Enabled and running do
        if IsValidTarget(Mouse.Target) then
            mouse1click()
            shots = shots + 1
            UpdateCPS()
        end
        wait(Settings.ClickDelay)
    end
end

-- ========== WELCOME PANEL ==========
local function ShowWelcomeScreen(parentFrame)
    if Settings.SkipWelcome or welcomeShown then return end
    welcomeShown = true
    
    local container = parentFrame:FindFirstChild("Content")
    if container then container.Visible = false end
    
    local panel = Instance.new("Frame")
    panel.Name = "Welcome"
    panel.Size = UDim2.new(1, 0, 1, 0)
    panel.BackgroundColor3 = colors.bg
    panel.BackgroundTransparency = 0
    panel.BorderSizePixel = 0
    panel.Parent = parentFrame
    
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, 0, 1, 0)
    scroll.BackgroundTransparency = 1
    scroll.CanvasSize = UDim2.new(0, 0, 0, 460)
    scroll.ScrollBarThickness = 2
    scroll.ScrollBarImageColor3 = colors.accent
    scroll.Parent = panel
    
    local close = Instance.new("TextButton")
    close.Size = UDim2.new(0, 32, 0, 32)
    close.Position = UDim2.new(1, -42, 0, 10)
    close.BackgroundColor3 = colors.card
    close.Text = "✕"
    close.TextColor3 = colors.textDim
    close.Font = Enum.Font.Gotham
    close.TextSize = 18
    close.Parent = panel
    
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 0, 50)
    title.Position = UDim2.new(0, 20, 0, 30)
    title.BackgroundTransparency = 1
    title.Text = "velvet"
    title.TextColor3 = colors.accent
    title.TextSize = 32
    title.Font = Enum.Font.GothamBold
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.Parent = scroll
    
    local msg = Instance.new("TextLabel")
    msg.Size = UDim2.new(1, -60, 0, 180)
    msg.Position = UDim2.new(0, 30, 0, 90)
    msg.BackgroundTransparency = 1
    msg.Text = "thank you for using\n\nlegit & hard to detect\n\nhope you enjoy\n\nenjoy the game, friend"
    msg.TextColor3 = colors.textDim
    msg.TextSize = 13
    msg.Font = Enum.Font.Gotham
    msg.TextXAlignment = Enum.TextXAlignment.Center
    msg.LineHeight = 1.3
    msg.Parent = scroll
    
    local checkFrame = Instance.new("Frame")
    checkFrame.Size = UDim2.new(1, 0, 0, 40)
    checkFrame.Position = UDim2.new(0, 0, 0, 280)
    checkFrame.BackgroundTransparency = 1
    checkFrame.Parent = scroll
    
    local checkBox = Instance.new("TextButton")
    checkBox.Size = UDim2.new(0, 16, 0, 16)
    checkBox.Position = UDim2.new(0.5, -90, 0.5, -8)
    checkBox.BackgroundColor3 = colors.card
    checkBox.Text = ""
    checkBox.BorderSizePixel = 0
    checkBox.Parent = checkFrame
    
    local checkMark = Instance.new("TextLabel")
    checkMark.Size = UDim2.new(1, 0, 1, 0)
    checkMark.BackgroundTransparency = 1
    checkMark.Text = "✓"
    checkMark.TextColor3 = colors.bg
    checkMark.TextSize = 11
    checkMark.Visible = false
    checkMark.Parent = checkBox
    
    local checkLabel = Instance.new("TextLabel")
    checkLabel.Size = UDim2.new(0, 150, 1, 0)
    checkLabel.Position = UDim2.new(0.5, -70, 0, 0)
    checkLabel.BackgroundTransparency = 1
    checkLabel.Text = "don't show again"
    checkLabel.TextColor3 = colors.textDim
    checkLabel.TextSize = 11
    checkLabel.Font = Enum.Font.Gotham
    checkLabel.Parent = checkFrame
    
    local checked = false
    checkBox.MouseButton1Click:Connect(function()
        checked = not checked
        checkMark.Visible = checked
        checkBox.BackgroundColor3 = checked and colors.accent or colors.card
        checkLabel.TextColor3 = checked and colors.accent or colors.textDim
    end)
    
    local gotBtn = Instance.new("TextButton")
    gotBtn.Size = UDim2.new(0, 120, 0, 38)
    gotBtn.Position = UDim2.new(0.5, -60, 0, 340)
    gotBtn.BackgroundColor3 = colors.card
    gotBtn.Text = "got it"
    gotBtn.TextColor3 = colors.accent
    gotBtn.Font = Enum.Font.Gotham
    gotBtn.TextSize = 14
    gotBtn.Parent = scroll
    
    local function CloseWelcome()
        if checked then
            Settings.SkipWelcome = true
            local skipBtn = parentFrame:FindFirstChild("Content"):FindFirstChild("showWelcomeBtn", true)
            if skipBtn then
                skipBtn.BackgroundColor3 = colors.accent
                local mark = skipBtn:FindFirstChild("Mark")
                if mark then mark.Visible = true end
            end
        end
        panel:Destroy()
        if container then container.Visible = true end
    end
    
    close.MouseButton1Click:Connect(CloseWelcome)
    gotBtn.MouseButton1Click:Connect(CloseWelcome)
end

-- ========== GUI ==========
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "velvet"
screenGui.ResetOnSpawn = false
screenGui.Parent = game:GetService("CoreGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 460)
main.Position = UDim2.new(0.5, -150, 0.5, -230)
main.BackgroundColor3 = colors.bg
main.BackgroundTransparency = 0
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = main

-- header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundColor3 = colors.card
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -70, 1, 0)
title.Position = UDim2.new(0, 12, 0, 0)
title.BackgroundTransparency = 1
title.Text = "velvet >"
title.TextColor3 = colors.accent
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.new(0, 28, 0, 28)
minimize.Position = UDim2.new(1, -68, 0.5, -14)
minimize.BackgroundColor3 = colors.card
minimize.Text = "—"
minimize.TextColor3 = colors.textDim
minimize.Font = Enum.Font.Gotham
minimize.TextSize = 20
minimize.Parent = header

local stop = Instance.new("TextButton")
stop.Size = UDim2.new(0, 28, 0, 28)
stop.Position = UDim2.new(1, -36, 0.5, -14)
stop.BackgroundColor3 = colors.card
stop.Text = "✕"
stop.TextColor3 = colors.textDim
stop.Font = Enum.Font.Gotham
stop.TextSize = 14
stop.Parent = header

-- content container
local content = Instance.new("ScrollingFrame")
content.Name = "Content"
content.Size = UDim2.new(1, 0, 1, -44)
content.Position = UDim2.new(0, 0, 0, 44)
content.BackgroundTransparency = 1
content.CanvasSize = UDim2.new(0, 0, 0, 620)
content.ScrollBarThickness = 2
content.ScrollBarImageColor3 = colors.accent
content.Parent = main

local y = 8

-- simple section
local function section(name, yPos)
    local s = Instance.new("TextLabel")
    s.Size = UDim2.new(1, -24, 0, 28)
    s.Position = UDim2.new(0, 12, 0, yPos)
    s.BackgroundTransparency = 1
    s.Text = name
    s.TextColor3 = colors.accent
    s.TextXAlignment = Enum.TextXAlignment.Left
    s.Font = Enum.Font.GothamBold
    s.TextSize = 11
    s.Parent = content
    return s
end

-- toggle
local function addToggle(text, setting, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -24, 0, 40)
    frame.Position = UDim2.new(0, 12, 0, yPos)
    frame.BackgroundColor3 = colors.card
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = content
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = colors.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.Parent = frame
    
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 50, 0, 26)
    btn.Position = UDim2.new(1, -62, 0.5, -13)
    btn.BackgroundColor3 = Settings[setting] and colors.accent or colors.bg
    btn.Text = Settings[setting] and "on" or "off"
    btn.TextColor3 = Settings[setting] and colors.bg or colors.textDim
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = frame
    
    btn.MouseButton1Click:Connect(function()
        Settings[setting] = not Settings[setting]
        btn.BackgroundColor3 = Settings[setting] and colors.accent or colors.bg
        btn.Text = Settings[setting] and "on" or "off"
        btn.TextColor3 = Settings[setting] and colors.bg or colors.textDim
        if setting == "Enabled" and not Settings[setting] then Settings.Active = false end
    end)
end

-- slider
local function addSlider(text, setting, minVal, maxVal, yPos)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -24, 0, 60)
    frame.Position = UDim2.new(0, 12, 0, yPos)
    frame.BackgroundColor3 = colors.card
    frame.BackgroundTransparency = 0.3
    frame.BorderSizePixel = 0
    frame.Parent = content
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 0, 24)
    label.Position = UDim2.new(0, 12, 0, 6)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = colors.text
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.Parent = frame
    
    local valLabel = Instance.new("TextLabel")
    valLabel.Size = UDim2.new(0.35, 0, 0, 24)
    valLabel.Position = UDim2.new(0.65, 0, 0, 6)
    valLabel.BackgroundTransparency = 1
    local cps = math.floor(1 / Settings[setting])
    valLabel.Text = cps .. "cps"
    valLabel.TextColor3 = colors.accent
    valLabel.TextXAlignment = Enum.TextXAlignment.Right
    valLabel.Font = Enum.Font.Gotham
    valLabel.TextSize = 11
    valLabel.Parent = frame
    
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0.85, 0, 0, 2)
    bg.Position = UDim2.new(0.075, 0, 0, 42)
    bg.BackgroundColor3 = colors.bg
    bg.BorderSizePixel = 0
    bg.Parent = frame
    
    local percent = 1 - ((Settings[setting] - 0.001) / (0.1 - 0.001))
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(percent, 0, 1, 0)
    fill.BackgroundColor3 = colors.accent
    fill.BorderSizePixel = 0
    fill.Parent = bg
    
    local knob = Instance.new("TextButton")
    knob.Size = UDim2.new(0, 10, 0, 10)
    knob.Position = UDim2.new(percent, -5, 0, -4)
    knob.BackgroundColor3 = colors.accent
    knob.Text = ""
    knob.BorderSizePixel = 0
    knob.Parent = bg
    
    local dragging = false
    knob.MouseButton1Down:Connect(function()
        dragging = true
        local connect
        connect = UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local x = math.clamp((input.Position.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
                local delay = 0.001 + (0.1 - 0.001) * (1 - x)
                Settings[setting] = delay
                valLabel.Text = math.floor(1/delay) .. "cps"
                local newP = 1 - ((delay - 0.001) / (0.1 - 0.001))
                fill.Size = UDim2.new(newP, 0, 1, 0)
                knob.Position = UDim2.new(newP, -5, 0, -4)
            end
        end)
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
                if connect then connect:Disconnect() end
            end
        end)
    end)
end

-- player list
section("friends", y)
y = y + 32

local playerFrame = Instance.new("Frame")
playerFrame.Size = UDim2.new(1, -24, 0, 180)
playerFrame.Position = UDim2.new(0, 12, 0, y)
playerFrame.BackgroundColor3 = colors.card
playerFrame.BackgroundTransparency = 0.3
playerFrame.BorderSizePixel = 0
playerFrame.Parent = content

local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, 0, 1, 0)
playerList.BackgroundTransparency = 1
playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
playerList.ScrollBarThickness = 2
playerList.Parent = playerFrame

local function updatePlayers()
    for _, child in ipairs(playerList:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
    
    local py = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            local isFriend = IsFriend(p.Name)
            
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -8, 0, 34)
            row.Position = UDim2.new(0, 4, 0, py)
            row.BackgroundColor3 = colors.bg
            row.BackgroundTransparency = 0.5
            row.BorderSizePixel = 0
            row.Parent = playerList
            
            local name = Instance.new("TextLabel")
            name.Size = UDim2.new(0.45, 0, 1, 0)
            name.Position = UDim2.new(0, 8, 0, 0)
            name.BackgroundTransparency = 1
            name.Text = p.Name
            name.TextColor3 = colors.text
            name.TextXAlignment = Enum.TextXAlignment.Left
            name.Font = Enum.Font.Gotham
            name.TextSize = 11
            name.Parent = row
            
            local status = Instance.new("TextLabel")
            status.Size = UDim2.new(0.25, 0, 1, 0)
            status.Position = UDim2.new(0.45, 0, 0, 0)
            status.BackgroundTransparency = 1
            status.Text = isFriend and "friend" or "enemy"
            status.TextColor3 = isFriend and colors.friend or colors.enemy
            status.TextXAlignment = Enum.TextXAlignment.Center
            status.Font = Enum.Font.Gotham
            status.TextSize = 10
            status.Parent = row
            
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0, 55, 0, 26)
            btn.Position = UDim2.new(1, -63, 0.5, -13)
            btn.BackgroundColor3 = isFriend and colors.friend or colors.enemy
            btn.Text = isFriend and "friend" or "enemy"
            btn.TextColor3 = colors.bg
            btn.Font = Enum.Font.Gotham
            btn.TextSize = 9
            btn.Parent = row
            
            btn.MouseButton1Click:Connect(function()
                if isFriend then
                    for i, name in ipairs(Settings.Whitelist) do
                        if name == p.Name then table.remove(Settings.Whitelist, i) break end
                    end
                    isFriend = false
                    status.Text = "enemy"
                    status.TextColor3 = colors.enemy
                    btn.Text = "enemy"
                    btn.BackgroundColor3 = colors.enemy
                else
                    table.insert(Settings.Whitelist, p.Name)
                    isFriend = true
                    status.Text = "friend"
                    status.TextColor3 = colors.friend
                    btn.Text = "friend"
                    btn.BackgroundColor3 = colors.friend
                end
            end)
            
            py = py + 38
        end
    end
    playerList.CanvasSize = UDim2.new(0, 0, 0, py + 4)
end

y = y + 190

section("config", y)
y = y + 32

addToggle("triggerbot", "Enabled", y)
y = y + 48
addToggle("team check", "TeamCheck", y)
y = y + 48
addSlider("fire rate", "ClickDelay", 0.001, 0.1, y)
y = y + 68

section("stats", y)
y = y + 32

local statsFrame = Instance.new("Frame")
statsFrame.Size = UDim2.new(1, -24, 0, 80)
statsFrame.Position = UDim2.new(0, 12, 0, y)
statsFrame.BackgroundColor3 = colors.card
statsFrame.BackgroundTransparency = 0.3
statsFrame.BorderSizePixel = 0
statsFrame.Parent = content

-- shots (левая сторона)
local shotsLabel = Instance.new("TextLabel")
shotsLabel.Size = UDim2.new(0.5, -10, 0, 28)
shotsLabel.Position = UDim2.new(0, 12, 0, 8)
shotsLabel.BackgroundTransparency = 1
shotsLabel.Text = "shots: 0"
shotsLabel.TextColor3 = colors.text
shotsLabel.TextXAlignment = Enum.TextXAlignment.Left
shotsLabel.Font = Enum.Font.Gotham
shotsLabel.TextSize = 11
shotsLabel.Parent = statsFrame

-- cps (правая сторона)
local cpsLabel = Instance.new("TextLabel")
cpsLabel.Size = UDim2.new(0.5, -10, 0, 28)
cpsLabel.Position = UDim2.new(0.5, 0, 0, 8)
cpsLabel.BackgroundTransparency = 1
cpsLabel.Text = "cps: 0"
cpsLabel.TextColor3 = colors.accent
cpsLabel.TextXAlignment = Enum.TextXAlignment.Right
cpsLabel.Font = Enum.Font.Gotham
cpsLabel.TextSize = 11
cpsLabel.Parent = statsFrame

-- friends count (отдельная строка)
local friendLabel = Instance.new("TextLabel")
friendLabel.Size = UDim2.new(1, -24, 0, 24)
friendLabel.Position = UDim2.new(0, 12, 0, 38)
friendLabel.BackgroundTransparency = 1
friendLabel.Text = "friends: 0"
friendLabel.TextColor3 = colors.friend
friendLabel.TextXAlignment = Enum.TextXAlignment.Left
friendLabel.Font = Enum.Font.Gotham
friendLabel.TextSize = 10
friendLabel.Parent = statsFrame

-- status (отдельная строка)
local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(1, -24, 0, 24)
statusLabel.Position = UDim2.new(0, 12, 0, 58)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "hold rmb to fire"
statusLabel.TextColor3 = colors.textDim
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Font = Enum.Font.Gotham
statusLabel.TextSize = 9
statusLabel.Parent = statsFrame

y = y + 90

-- show welcome button
local showWelcomeBtn = Instance.new("TextButton")
showWelcomeBtn.Name = "showWelcomeBtn"
showWelcomeBtn.Size = UDim2.new(0.8, 0, 0, 32)
showWelcomeBtn.Position = UDim2.new(0.1, 0, 0, y)
showWelcomeBtn.BackgroundColor3 = colors.card
showWelcomeBtn.Text = "show welcome"
showWelcomeBtn.TextColor3 = colors.accent
showWelcomeBtn.Font = Enum.Font.Gotham
showWelcomeBtn.TextSize = 11
showWelcomeBtn.Parent = content

local bottomPad = Instance.new("Frame")
bottomPad.Size = UDim2.new(1, 0, 0, 20)
bottomPad.Position = UDim2.new(0, 0, 0, y + 40)
bottomPad.BackgroundTransparency = 1
bottomPad.Parent = content

-- ========== UPDATES ==========
task.spawn(function()
    while running and screenGui.Parent do
        shotsLabel.Text = "shots: " .. shots
        local cps = math.floor(shots / (tick() - cpsUpdateTime + 0.001))
        cpsLabel.Text = "cps: " .. cps
        friendLabel.Text = "friends: " .. #Settings.Whitelist
        
        if Settings.Active then
            statusLabel.Text = "> firing"
            statusLabel.TextColor3 = colors.enemy
        elseif not Settings.Enabled then
            statusLabel.Text = "disabled | press end"
            statusLabel.TextColor3 = colors.textDim
        else
            statusLabel.Text = "hold rmb to fire"
            statusLabel.TextColor3 = colors.accent
        end
        wait(0.3)
    end
end)

-- ========== EVENTS ==========
updatePlayers()
Players.PlayerAdded:Connect(updatePlayers)
Players.PlayerRemoving:Connect(updatePlayers)

local minimized = false
minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        main.Size = UDim2.new(0, 300, 0, 44)
        content.Visible = false
        minimize.Text = "□"
    else
        main.Size = UDim2.new(0, 300, 0, 460)
        content.Visible = true
        minimize.Text = "—"
    end
end)

stop.MouseButton1Click:Connect(function()
    running = false
    screenGui:Destroy()
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        if Settings.Enabled and running then
            Settings.Active = true
            task.spawn(StartSpam)
        end
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        Settings.Active = false
    end
end)

UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.End then
        Settings.Enabled = not Settings.Enabled
        if not Settings.Enabled then Settings.Active = false end
    end
end)

showWelcomeBtn.MouseButton1Click:Connect(function()
    local existing = main:FindFirstChild("Welcome")
    if existing then existing:Destroy() end
    welcomeShown = false
    ShowWelcomeScreen(main)
end)

local dragging = false
local dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- launch
task.spawn(function()
    wait(0.5)
    ShowWelcomeScreen(main)
end)

print("[velvet] minimal edition loaded")
print("[velvet] hold rmb to fire | end to toggle")
