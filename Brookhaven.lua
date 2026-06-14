--[[
    SCRIPT: BROOKHAVEN ULTIMATE UNLOCKER + GUI
    DESIGN: Modern Gradient + Animation
    ID GAMEPASS: 10991517, 19660651, 10991687, 9066970, 850049439, 82773869, 
    15927395, 1459820822, 13405328, 667983868, 25341106, 48857519
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MarketplaceService = game:GetService("MarketplaceService")
local StarterGui = game:GetService("StarterGui")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- Danh sách Gamepass ID
local GamepassIDs = {
    10991517, 19660651, 10991687, 9066970, 850049439, 82773869,
    15927395, 1459820822, 13405328, 667983868, 25341106, 48857519
}

local GamepassNames = {
    "🔥 VIP Premium Pass",
    "🚗 Super Car Pack",
    "🏰 Mega Mansion",
    "🐉 Legendary Dragon Pet",
    "✨ Rainbow Unicorn",
    "💎 Diamond Bundle",
    "🎵 Radio Music Pass",
    "🕶️ Emote Master Pack",
    "🚁 Flying Vehicle",
    "🏃 Speed Boost",
    "⚡ Thunder Effect",
    "👑 Royal Crown"
}

-- Biến toàn cục
local guiVisible = true
local flying = false
local godMode = false
local speedHack = false
local currentFlySpeed = 80
local bodyVel = nil
local flyConn = nil

-- ==================== TẠO GUI HIỆN ĐẠI ====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrookhavenUltimate"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = CoreGui

-- Main Container
local MainContainer = Instance.new("Frame")
MainContainer.Parent = ScreenGui
MainContainer.Size = UDim2.new(0, 520, 0, 580)
MainContainer.Position = UDim2.new(0.5, -260, 0.5, -290)
MainContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainContainer.BackgroundTransparency = 0.05
MainContainer.BorderSizePixel = 0
MainContainer.ClipsDescendants = true

-- Glassmorphism Effect
local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Parent = MainContainer
BlurEffect.Size = 0

local CornerMain = Instance.new("UICorner")
CornerMain.Parent = MainContainer
CornerMain.CornerRadius = UDim.new(0, 20)

local Stroke = Instance.new("UIStroke")
Stroke.Parent = MainContainer
Stroke.Color = Color3.fromRGB(255, 70, 120)
Stroke.Thickness = 1.5
Stroke.Transparency = 0.6

-- Shadow
local Shadow = Instance.new("UIShadow")
Shadow.Parent = MainContainer

-- Gradient Background
local Gradient = Instance.new("UIGradient")
Gradient.Parent = MainContainer
Gradient.Rotation = 45
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 15, 35)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 25)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 15, 40))
})

-- ==================== HEADER ====================
local Header = Instance.new("Frame")
Header.Parent = MainContainer
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(255, 50, 100)
Header.BackgroundTransparency = 0.15
Header.BorderSizePixel = 0

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.Parent = Header
HeaderCorner.CornerRadius = UDim.new(0, 20)

local HeaderGradient = Instance.new("UIGradient")
HeaderGradient.Parent = Header
HeaderGradient.Rotation = 90
HeaderGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 50, 100)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 100, 50))
})

local Title = Instance.new("TextLabel")
Title.Parent = Header
Title.Size = UDim2.new(1, -80, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔥 BROOKHAVEN ULTIMATE 🔥"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.TextYAlignment = Enum.TextYAlignment.Center

local SubTitle = Instance.new("TextLabel")
SubTitle.Parent = Header
SubTitle.Size = UDim2.new(1, -80, 0, 20)
SubTitle.Position = UDim2.new(0, 22, 0, 38)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Unlock All Gamepass | Admin | Fly"
SubTitle.TextColor3 = Color3.fromRGB(255, 200, 200)
SubTitle.TextSize = 11
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextXAlignment = Enum.TextXAlignment.Left

-- Toggle Button (thu gọn)
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = Header
ToggleBtn.Size = UDim2.new(0, 35, 0, 35)
ToggleBtn.Position = UDim2.new(1, -85, 0.5, -17)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.BackgroundTransparency = 0.2
ToggleBtn.Text = "−"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 24
ToggleBtn.Font = Enum.Font.GothamBold

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.Parent = ToggleBtn
ToggleCorner.CornerRadius = UDim.new(0, 10)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = Header
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -40, 0.5, -17)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
CloseBtn.BackgroundTransparency = 0.2
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold

local CloseCorner = Instance.new("UICorner")
CloseCorner.Parent = CloseBtn
CloseCorner.CornerRadius = UDim.new(0, 10)

-- ==================== TAB MENU ====================
local TabBar = Instance.new("Frame")
TabBar.Parent = MainContainer
TabBar.Size = UDim2.new(1, 0, 0, 45)
TabBar.Position = UDim2.new(0, 0, 0, 65)
TabBar.BackgroundTransparency = 1

local Tabs = {
    {name = "UNLOCK", icon = "🔓", color = Color3.fromRGB(255, 70, 120)},
    {name = "ADMIN", icon = "👑", color = Color3.fromRGB(70, 150, 255)},
    {name = "TP", icon = "📍", color = Color3.fromRGB(70, 255, 150)},
    {name = "SETTINGS", icon = "⚙️", color = Color3.fromRGB(255, 200, 70)}
}

local TabButtons = {}
local CurrentTab = "UNLOCK"

-- Content Frame
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Parent = MainContainer
ContentFrame.Size = UDim2.new(1, -20, 1, -120)
ContentFrame.Position = UDim2.new(0, 10, 0, 115)
ContentFrame.BackgroundTransparency = 1
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.ScrollBarThickness = 5
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 70, 120)

local ContentList = Instance.new("UIListLayout")
ContentList.Parent = ContentFrame
ContentList.Padding = UDim.new(0, 10)
ContentList.SortOrder = Enum.SortOrder.LayoutOrder

-- Tạo tab buttons
for i, tab in ipairs(Tabs) do
    local btn = Instance.new("TextButton")
    btn.Parent = TabBar
    btn.Size = UDim2.new(0.25, -2, 1, 0)
    btn.Position = UDim2.new((i-1)*0.25, 2, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.BackgroundTransparency = 0.3
    btn.Text = tab.icon .. " " .. tab.name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.TextSize = 13
    btn.Font = Enum.Font.GothamBold
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.Parent = btn
    btnCorner.CornerRadius = UDim.new(0, 8)
    
    TabButtons[tab.name] = btn
    
    btn.MouseButton1Click:Connect(function()
        for _, b in pairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            b.BackgroundTransparency = 0.3
            b.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        btn.BackgroundColor3 = tab.color
        btn.BackgroundTransparency = 0.2
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        CurrentTab = tab.name
        LoadTab(tab.name)
    end)
end

-- ==================== HÀM TẠO NÚT ĐẸP ====================
local function CreateModernButton(text, callback, color, icon)
    color = color or Color3.fromRGB(255, 70, 120)
    icon = icon or "▸"
    
    local btn = Instance.new("TextButton")
    btn.Parent = ContentFrame
    btn.Size = UDim2.new(1, 0, 0, 55)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btn.BackgroundTransparency = 0.2
    btn.Text = icon .. "  " .. text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 14
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Font = Enum.Font.Gotham
    btn.AutoButtonColor = false
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.Parent = btn
    btnCorner.CornerRadius = UDim.new(0, 12)
    
    local btnStroke = Instance.new("UIStroke")
    btnStroke.Parent = btn
    btnStroke.Color = color
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.7
    
    local hoverTween = TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.05})
    local leaveTween = TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundTransparency = 0.2})
    
    btn.MouseEnter:Connect(function() hoverTween:Play() end)
    btn.MouseLeave:Connect(function() leaveTween:Play() end)
    btn.MouseButton1Click:Connect(callback)
    
    return btn
end

local function CreateToggleButton(text, toggleVar, callback, color)
    color = color or Color3.fromRGB(255, 70, 120)
    
    local container = Instance.new("Frame")
    container.Parent = ContentFrame
    container.Size = UDim2.new(1, 0, 0, 55)
    container.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    container.BackgroundTransparency = 0.2
    container.BorderSizePixel = 0
    
    local containerCorner = Instance.new("UICorner")
    containerCorner.Parent = container
    containerCorner.CornerRadius = UDim.new(0, 12)
    
    local containerStroke = Instance.new("UIStroke")
    containerStroke.Parent = container
    containerStroke.Color = color
    containerStroke.Thickness = 1
    containerStroke.Transparency = 0.7
    
    local label = Instance.new("TextLabel")
    label.Parent = container
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Parent = container
    toggleBtn.Size = UDim2.new(0, 50, 0, 30)
    toggleBtn.Position = UDim2.new(1, -60, 0.5, -15)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    toggleBtn.Text = "OFF"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.TextSize = 12
    toggleBtn.Font = Enum.Font.GothamBold
    
    local toggleCorner = Instance.new("UICorner")
    toggleCorner.Parent = toggleBtn
    toggleCorner.CornerRadius = UDim.new(0, 8)
    
    local function UpdateToggle()
        if toggleVar then
            toggleBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
            toggleBtn.Text = "ON"
        else
            toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
            toggleBtn.Text = "OFF"
        end
    end
    
    UpdateToggle()
    
    toggleBtn.MouseButton1Click:Connect(function()
        toggleVar = not toggleVar
        UpdateToggle()
        if callback then callback(toggleVar) end
    end)
    
    return container, function() return toggleVar end
end

-- ==================== NỘI DUNG TABS ====================
local function LoadTab(tabName)
    -- Xóa nội dung cũ
    for _, child in pairs(ContentFrame:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    if tabName == "UNLOCK" then
        -- Unlock All Button
        CreateModernButton("⚡ UNLOCK TẤT CẢ GAMEPASS (12 IDs)", function()
            for i, id in pairs(GamepassIDs) do
                pcall(function()
                    MarketplaceService:PromptGamePassPurchase(LocalPlayer, id)
                    wait(0.2)
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                    wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                    wait(0.1)
                end)
            end
            StarterGui:SetCore("SendNotification", {
                Title = "UNLOCKER", Text = "✅ Đã mở khóa " .. #GamepassIDs .. " gamepass!", Duration = 3
            })
        end, Color3.fromRGB(255, 70, 120), "🔓")
        
        -- Từng gamepass riêng
        for i, id in pairs(GamepassIDs) do
            CreateModernButton("🎮 " .. GamepassNames[i] .. "  [" .. id .. "]", function()
                pcall(function()
                    MarketplaceService:PromptGamePassPurchase(LocalPlayer, id)
                    wait(0.2)
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                    wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                end)
                StarterGui:SetCore("SendNotification", {
                    Title = "UNLOCKER", Text = "✅ Đã mở " .. GamepassNames[i], Duration = 2
                })
            end, Color3.fromRGB(100, 100, 200), "🔓")
        end
        
    elseif tabName == "ADMIN" then
        -- Fly Toggle
        local flyState = false
        local flyContainer, getFlyState = CreateToggleButton("✈️ CHẾ ĐỘ BAY (WASD + Space/Shift)", flyState, function(state)
            flyState = state
            if flyState then
                -- Bật fly
                local char = LocalPlayer.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    bodyVel = Instance.new("BodyVelocity")
                    bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)
                    bodyVel.Parent = char.HumanoidRootPart
                    flyConn = RunService.RenderStepped:Connect(function()
                        if not flyState or not LocalPlayer.Character then
                            if flyConn then flyConn:Disconnect() end
                            return
                        end
                        local cam = workspace.CurrentCamera
                        local move = Vector3.new()
                        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move = move + cam.CFrame.LookVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move = move - cam.CFrame.LookVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move = move - cam.CFrame.RightVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move = move + cam.CFrame.RightVector end
                        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
                        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
                        if move.Magnitude > 0 then move = move.Unit * 80 end
                        bodyVel.Velocity = move
                    end)
                end
            else
                -- Tắt fly
                if bodyVel then bodyVel:Destroy() bodyVel = nil end
                if flyConn then flyConn:Disconnect() flyConn = nil end
            end
        end, Color3.fromRGB(70, 150, 255))
        
        -- God Mode Toggle
        local godState = false
        CreateToggleButton("🛡️ BẤT TỬ (Vô hạn máu)", godState, function(state)
            godState = state
            if godState then
                LocalPlayer.CharacterAdded:Connect(function(char)
                    char:WaitForChild("Humanoid").MaxHealth = math.huge
                    char.Humanoid.Health = math.huge
                end)
                if LocalPlayer.Character then
                    LocalPlayer.Character.Humanoid.MaxHealth = math.huge
                    LocalPlayer.Character.Humanoid.Health = math.huge
                end
            end
        end, Color3.fromRGB(70, 150, 255))
        
        -- Speed Toggle
        local speedState = false
        CreateToggleButton("🏃 TĂNG TỐC ĐỘ (WalkSpeed 60)", speedState, function(state)
            speedState = state
            local speed = state and 60 or 16
            if LocalPlayer.Character then
                LocalPlayer.Character.Humanoid.WalkSpeed = speed
            end
            LocalPlayer.CharacterAdded:Connect(function(char)
                char:WaitForChild("Humanoid").WalkSpeed = speed
            end)
        end, Color3.fromRGB(70, 150, 255))
        
        -- Kill Nearest
        CreateModernButton("💀 GIẾT NGƯỜI CHƠI GẦN NHẤT", function()
            local nearest = nil
            local minDist = math.huge
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local dist = (plr.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                    if dist < minDist then
                        minDist = dist
                        nearest = plr
                    end
                end
            end
            if nearest and nearest.Character then
                nearest.Character.Humanoid.Health = 0
            end
        end, Color3.fromRGB(255, 70, 100), "💀")
        
        -- Bring All
        CreateModernButton("📌 KÉO TẤT CẢ NGƯỜI CHƠI VỀ PHÍA BẠN", function()
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and LocalPlayer.Character then
                    plr.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
                end
            end
        end, Color3.fromRGB(70, 150, 255), "📌")
        
        -- Get All Weapons
        CreateModernButton("🔫 NHẬN TẤT CẢ VŨ KHÍ", function()
            local weaponRemote = ReplicatedStorage:FindFirstChild("GiveWeapon") or ReplicatedStorage:FindFirstChild("EquipTool")
            local weapons = {"Pistol", "Shotgun", "Rifle", "RPG", "Knife", "Sword"}
            for _, w in pairs(weapons) do
                if weaponRemote then weaponRemote:FireServer(w) end
                wait(0.05)
            end
        end, Color3.fromRGB(70, 150, 255), "🔫")
        
    elseif tabName == "TP" then
        local TPLocations = {
            {"🏰 BIỆT THỰ PREMIUM", CFrame.new(-200, 50, 350)},
            {"🏖️ BÃI BIỂN VIP", CFrame.new(600, 25, -150)},
            {"🏫 TRƯỜNG HỌC", CFrame.new(0, 45, 0)},
            {"🛒 TRUNG TÂM MUA SẮM", CFrame.new(300, 45, 200)},
            {"🚗 ĐẠI LÝ XE", CFrame.new(-100, 45, -200)},
            {"🏦 NGÂN HÀNG", CFrame.new(150, 45, -50)},
            {"✈️ SÂN BAY", CFrame.new(100, 45, 200)},
            {"🏥 BỆNH VIỆN", CFrame.new(-50, 45, -300)}
        }
        
        for _, loc in pairs(TPLocations) do
            CreateModernButton(loc[1], function()
                if LocalPlayer.Character then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = loc[2]
                end
            end, Color3.fromRGB(70, 255, 150), "📍")
        end
        
    elseif tabName == "SETTINGS" then
        CreateModernButton("🔄 REJOIN GAME", function()
            game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
        end, Color3.fromRGB(255, 200, 70), "🔄")
        
        CreateModernButton("🔁 RESET NHÂN VẬT", function()
            if LocalPlayer.Character then
                LocalPlayer.Character.Humanoid.Health = 0
            end
        end, Color3.fromRGB(255, 200, 70), "🔁")
        
        CreateModernButton("📋 SAO CHÉP ID GAMEPASS", function()
            local text = table.concat(GamepassIDs, ", ")
            setclipboard(text)
            StarterGui:SetCore("SendNotification", {Title = "SETTINGS", Text = "📋 Đã sao chép " .. #GamepassIDs .. " IDs", Duration = 2})
        end, Color3.fromRGB(255, 200, 70), "📋")
        
        CreateModernButton("👥 DISCORD COMMUNITY", function()
            setclipboard("https://discord.gg/brookhaven")
        end, Color3.fromRGB(100, 100, 200), "💬")
    end
    
    -- Cập nhật Canvas Size
    local count = 0
    for _, child in pairs(ContentFrame:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("Frame") then
            count = count + 1
        end
    end
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, count * 65 + 20)
end

-- ==================== DRAG & TOGGLE ====================
-- Kéo thả
local dragging = false
local dragStart, dragPos

MainContainer.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        dragPos = MainContainer.Position
        local conn
        conn = UserInputService.InputChanged:Connect(function(input2)
            if dragging and input2.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = input2.Position - dragStart
                MainContainer.Position = UDim2.new(dragPos.X.Scale, dragPos.X.Offset + delta.X, dragPos.Y.Scale, dragPos.Y.Offset + delta.Y)
            end
        end)
        UserInputService.InputEnded:Connect(function(inputEnd)
            if inputEnd == input then
                dragging = false
                conn:Disconnect()
            end
        end)
    end
end)

-- Thu gọn/Mở rộng
local minimized = false
ToggleBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        TweenService:Create(MainContainer, TweenInfo.new(0.3), {Size = UDim2.new(0, 520, 0, 65)}):Play()
        ContentFrame.Visible = false
        TabBar.Visible = false
        ToggleBtn.Text = "+"
    else
        TweenService:Create(MainContainer, TweenInfo.new(0.3), {Size = UDim2.new(0, 520, 0, 580)}):Play()
        ContentFrame.Visible = true
        TabBar.Visible = true
        ToggleBtn.Text = "−"
    end
end)

-- Đóng GUI
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    if flyConn then flyConn:Disconnect() end
    if bodyVel then bodyVel:Destroy() end
end)

-- Hiệu ứng glow khi hover vào header
Header.MouseEnter:Connect(function()
    TweenService:Create(Stroke, TweenInfo.new(0.2), {Thickness = 2, Transparency = 0.3}):Play()
end)
Header.MouseLeave:Connect(function()
    TweenService:Create(Stroke, TweenInfo.new(0.2), {Thickness = 1, Transparency = 0.6}):Play()
end)

-- Load tab mặc định
TabButtons["UNLOCK"].BackgroundColor3 = Tabs[1].color
TabButtons["UNLOCK"].BackgroundTransparency = 0.2
TabButtons["UNLOCK"].TextColor3 = Color3.fromRGB(255, 255, 255)
LoadTab("UNLOCK")

-- Thông báo
StarterGui:SetCore("SendNotification", {
    Title = "🔥 BROOKHAVEN ULTIMATE 🔥",
    Text = "Đã tải thành công! Nhấn [-] để thu gọn",
    Duration = 4,
    Icon = "rbxassetid://7733992528"
})

print("===== BROOKHAVEN ULTIMATE LOADED =====")
print("Gamepass IDs: " .. #GamepassIDs .. " đã sẵn sàng")
print("======================================")
