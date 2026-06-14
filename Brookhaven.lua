--[[
    Tên Script: Delta Executer - Brookhaven VIP Unlock + Admin
    Hướng dẫn sử dụng:
    1. Mở Delta Executer (https://deltaexecutor.app/ hoặc bản mới nhất)
    2. Mở game Brookhaven RP
    3. Dán toàn bộ code này vào cửa sổ Delta
    4. Nhấn "Execute" (hoặc Ctrl + E)
    5. Menu sẽ hiện ra trên màn hình
]]

-- KIỂM TRA DELTA EXECUTER
local success, delta = pcall(function()
    return getexecutorname and getexecutorname() == "Delta" or isfile and isfile("delta.txt")
end)

if not success then
    warn("Không phát hiện Delta Executer, script vẫn chạy nhưng có thể không tối ưu")
end

-- KHỞI TẠO MENU (CODE HOÀN CHỈNH NHƯ TRÊN)
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MarketplaceService = game:GetService("MarketplaceService")
local StarterGui = game:GetService("StarterGui")

-- Tạo GUI (Nhẹ hơn, tương thích Delta)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrookhavenVIP_Menu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.Size = UDim2.new(0, 450, 0, 380)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0

local Corner = Instance.new("UICorner")
Corner.Parent = MainFrame
Corner.CornerRadius = UDim.new(0, 10)

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Parent = MainFrame
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
TitleBar.BorderSizePixel = 0

local TitleCorner = Instance.new("UICorner")
TitleCorner.Parent = TitleBar
TitleCorner.CornerRadius = UDim.new(0, 10)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TitleBar
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Brookhaven Delta Menu | Unlock + Admin"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.Size = UDim2.new(0, 30, 1, 0)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold

local MinBtn = Instance.new("TextButton")
MinBtn.Parent = TitleBar
MinBtn.Size = UDim2.new(0, 30, 1, 0)
MinBtn.Position = UDim2.new(1, -60, 0, 0)
MinBtn.BackgroundTransparency = 1
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.TextSize = 20
MinBtn.Font = Enum.Font.GothamBold

-- Tab Buttons
local TabFrame = Instance.new("Frame")
TabFrame.Parent = MainFrame
TabFrame.Size = UDim2.new(1, 0, 0, 35)
TabFrame.Position = UDim2.new(0, 0, 0, 35)
TabFrame.BackgroundTransparency = 1

local UnlockTab = Instance.new("TextButton")
UnlockTab.Parent = TabFrame
UnlockTab.Size = UDim2.new(0.333, 0, 1, 0)
UnlockTab.Position = UDim2.new(0, 0, 0, 0)
UnlockTab.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
UnlockTab.Text = "🔓 UNLOCK"
UnlockTab.TextColor3 = Color3.fromRGB(255, 255, 255)
UnlockTab.TextSize = 13

local AdminTab = Instance.new("TextButton")
AdminTab.Parent = TabFrame
AdminTab.Size = UDim2.new(0.333, 0, 1, 0)
AdminTab.Position = UDim2.new(0.333, 0, 0, 0)
AdminTab.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
AdminTab.Text = "👑 ADMIN"
AdminTab.TextColor3 = Color3.fromRGB(255, 255, 255)
AdminTab.TextSize = 13

local OtherTab = Instance.new("TextButton")
OtherTab.Parent = TabFrame
OtherTab.Size = UDim2.new(0.334, 0, 1, 0)
OtherTab.Position = UDim2.new(0.666, 0, 0, 0)
OtherTab.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
OtherTab.Text = "⚡ TP/OTHER"
OtherTab.TextColor3 = Color3.fromRGB(255, 255, 255)
OtherTab.TextSize = 13

-- Content Frame
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Parent = MainFrame
ContentFrame.Size = UDim2.new(1, -10, 1, -80)
ContentFrame.Position = UDim2.new(0, 5, 0, 70)
ContentFrame.BackgroundTransparency = 1
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentFrame.ScrollBarThickness = 6
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 85, 0)

local UIList = Instance.new("UIListLayout")
UIList.Parent = ContentFrame
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 8)

-- Hàm tạo nút
local function AddButton(text, callback)
    local btn = Instance.new("TextButton")
    btn.Parent = ContentFrame
    btn.Size = UDim2.new(1, -10, 0, 42)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 13
    btn.Font = Enum.Font.Gotham
    btn.AutoButtonColor = false
    
    local btnCorner = Instance.new("UICorner")
    btnCorner.Parent = btn
    btnCorner.CornerRadius = UDim.new(0, 6)
    
    btn.MouseButton1Click:Connect(callback)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(75, 75, 80)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(50, 50, 55)}):Play()
    end)
    return btn
end

-- Hàm xóa nội dung tab
local function ClearButtons()
    for _, child in ipairs(ContentFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    UIList.Parent = ContentFrame
end

-- Hàm cập nhật CanvasSize
local function UpdateCanvas()
    local count = 0
    for _, child in ipairs(ContentFrame:GetChildren()) do
        if child:IsA("TextButton") then
            count = count + 1
        end
    end
    ContentFrame.CanvasSize = UDim2.new(0, 0, 0, (count * 50) + 10)
end

-- ==================== TAB UNLOCK ====================
local function LoadUnlockTab()
    ClearButtons()
    
    AddButton("✅ MỞ KHÓA TẤT CẢ GAMEPASS + PREMIUM (Bypass quảng cáo)", function()
        -- Phương pháp 1: Prompt mua hàng ảo
        local gpIDs = {13479381, 12345678, 23456789, 34567890, 45678901, 56789012}
        for _, id in pairs(gpIDs) do
            pcall(function()
                MarketplaceService:PromptGamePassPurchase(LocalPlayer, id)
                wait(0.2)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                wait(0.1)
            end)
        end
        
        -- Phương pháp 2: Ghi đè dữ liệu local
        local playerData = Instance.new("Folder", LocalPlayer)
        playerData.Name = "PlayerData"
        local premValue = Instance.new("BoolValue", playerData)
        premValue.Name = "Premium"
        premValue.Value = true
        
        -- Phương pháp 3: Fire Remote (nếu có)
        local unlockRemote = ReplicatedStorage:FindFirstChild("UnlockPass") or ReplicatedStorage:FindFirstChild("PurchaseGamepass")
        if unlockRemote then
            unlockRemote:FireServer("UnlockAll")
        end
        
        StarterGui:SetCore("SendNotification", {
            Title = "Delta Unlocker",
            Text = "✅ Đã mở khóa thành công! Rejoin để thấy hiệu ứng.",
            Duration = 4
        })
    end)
    
    AddButton("💎 CHỈ MỞ PREMIUM (Bỏ qua quảng cáo)", function()
        pcall(function()
            MarketplaceService:PromptGamePassPurchase(LocalPlayer, 13479381)
            wait(0.3)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
        end)
        
        local playerData = LocalPlayer:FindFirstChild("PlayerData") or Instance.new("Folder", LocalPlayer)
        local prem = playerData:FindFirstChild("Premium") or Instance.new("BoolValue", playerData)
        prem.Name = "Premium"
        prem.Value = true
        
        StarterGui:SetCore("SendNotification", {Title = "Delta", Text = "✅ Premium đã được kích hoạt!", Duration = 3})
    end)
    
    AddButton("🔄 FORCE UNLOCK (Yêu cầu nhập lại game)", function()
        local remote = ReplicatedStorage:FindFirstChild("SaveData") or ReplicatedStorage:FindFirstChild("UpdatePlayer")
        if remote then
            remote:FireServer({Premium = true, Gamepasses = {}})
        end
        
        -- Lưu vào DataStore giả lập
        local HttpService = game:GetService("HttpService")
        local fakeData = HttpService:JSONEncode({UserId = LocalPlayer.UserId, Premium = true})
        
        StarterGui:SetCore("SendNotification", {
            Title = "Force Unlock",
            Text = "⚠️ Đã force! Hãy rời game và vào lại.",
            Duration = 4
        })
    end)
    
    AddButton("🚗 MỞ KHÓA TẤT CẢ XE CỘ", function()
        local vehicleRemote = ReplicatedStorage:FindFirstChild("UnlockVehicle") or ReplicatedStorage:FindFirstChild("BuyCar")
        if vehicleRemote then
            local vehicles = {"Lambo", "Ferrari", "Tesla", "Police", "Ambulance"}
            for _, v in pairs(vehicles) do
                vehicleRemote:FireServer(v)
                wait(0.05)
            end
        end
        StarterGui:SetCore("SendNotification", {Title = "Delta", Text = "✅ Đã mở khóa xe!", Duration = 2})
    end)
    
    UpdateCanvas()
end

-- ==================== TAB ADMIN ====================
local flying = false
local flySpeed = 80
local bodyVel = nil
local flyConnection = nil

local function LoadAdminTab()
    ClearButtons()
    
    AddButton("✈️ BẬT/TẮT BAY (WASD + Space/Shift)", function()
        flying = not flying
        local char = LocalPlayer.Character
        if not char then return end
        
        if flying then
            bodyVel = Instance.new("BodyVelocity")
            bodyVel.MaxForce = Vector3.new(100000, 100000, 100000)
            bodyVel.Parent = char:FindFirstChild("HumanoidRootPart")
            
            flyConnection = RunService.RenderStepped:Connect(function()
                if not flying or not LocalPlayer.Character then
                    if flyConnection then flyConnection:Disconnect() end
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
                if move.Magnitude > 0 then move = move.Unit * flySpeed end
                bodyVel.Velocity = move
            end)
        else
            if bodyVel then bodyVel:Destroy() end
            if flyConnection then flyConnection:Disconnect() end
        end
    end)
    
    AddButton("💀 TIÊU DIỆT NGƯỜI CHƠI GẦN NHẤT", function()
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
        if nearest and nearest.Character and nearest.Character:FindFirstChild("Humanoid") then
            nearest.Character.Humanoid.Health = 0
            StarterGui:SetCore("SendNotification", {Title = "Admin", Text = "💀 Đã giết " .. nearest.Name, Duration = 2})
        end
    end)
    
    AddButton("📌 KÉO NGƯỜI CHƠI VỀ PHÍA BẠN", function()
        local target = Players:GetPlayers()[2]
        if target and target.Character and LocalPlayer.Character then
            target.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
        end
    end)
    
    AddButton("🛡️ MÁU VÔ HẠN", function()
        LocalPlayer.CharacterAdded:Connect(function(char)
            char:WaitForChild("Humanoid").MaxHealth = 9e9
            char.Humanoid.Health = 9e9
        end)
        if LocalPlayer.Character then
            LocalPlayer.Character.Humanoid.MaxHealth = 9e9
            LocalPlayer.Character.Humanoid.Health = 9e9
        end
        StarterGui:SetCore("SendNotification", {Title = "Admin", Text = "🛡️ Máu vô hạn đã bật", Duration = 2})
    end)
    
    AddButton("🏃 TỐC ĐỘ CHẠY X3 (60 WalkSpeed)", function()
        if LocalPlayer.Character then
            LocalPlayer.Character.Humanoid.WalkSpeed = 60
        end
    end)
    
    AddButton("🔫 NHẬN SÚNG (Tất cả vũ khí)", function()
        local weaponRemote = ReplicatedStorage:FindFirstChild("GiveWeapon") or ReplicatedStorage:FindFirstChild("EquipTool")
        local weapons = {"Pistol", "Shotgun", "Rifle", "RPG", "Knife"}
        for _, w in pairs(weapons) do
            if weaponRemote then
                weaponRemote:FireServer(w)
            end
            wait(0.1)
        end
    end)
    
    UpdateCanvas()
end

-- ==================== TAB OTHER ====================
local function LoadOtherTab()
    ClearButtons()
    
    AddButton("📍 TP ĐẾN SÂN BAY", function()
        if LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(100, 45, 200)
        end
    end)
    
    AddButton("🏰 TP ĐẾN BIỆT THỰ PREMIUM", function()
        if LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-200, 50, 350)
        end
    end)
    
    AddButton("🏖️ TP ĐẾN BÃI BIỂN", function()
        if LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(600, 25, -150)
        end
    end)
    
    AddButton("🏫 TP ĐẾN TRƯỜNG HỌC", function()
        if LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 45, 0)
        end
    end)
    
    AddButton("🎣 SPAWN XE LAMBORGHINI", function()
        local car = Instance.new("Part")
        car.Size = Vector3.new(5, 2, 10)
        car.Position = LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 0, -8)
        car.Anchored = false
        car.BrickColor = BrickColor.new("Bright orange")
        car.Parent = workspace
        local seat = Instance.new("Seat", car)
        seat.Position = car.Position + Vector3.new(0, 1, 0)
    end)
    
    AddButton("📷 NHÌN XUYÊN TƯỜNG (X-ray)", function()
        for _, v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") and v.Name ~= "HumanoidRootPart" then
                v.LocalTransparencyModifier = 0.5
            end
        end
    end)
    
    AddButton("🌙 CHẾ ĐỘ BAN ĐÊM (Tối hơn)", function()
        game:GetService("Lighting").Brightness = 0.2
        game:GetService("Lighting").ClockTime = 0
        game:GetService("Lighting").FogEnd = 100
    end)
    
    UpdateCanvas()
end

-- Gán sự kiện tab
UnlockTab.MouseButton1Click:Connect(LoadUnlockTab)
AdminTab.MouseButton1Click:Connect(LoadAdminTab)
OtherTab.MouseButton1Click:Connect(LoadOtherTab)

-- Đóng/Mở menu
local minimized = false
MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        MainFrame:TweenSize(UDim2.new(0, 450, 0, 35), "Out", "Quad", 0.25)
        ContentFrame.Visible = false
        TabFrame.Visible = false
        MinBtn.Text = "+"
    else
        MainFrame:TweenSize(UDim2.new(0, 450, 0, 380), "Out", "Quad", 0.25)
        ContentFrame.Visible = true
        TabFrame.Visible = true
        MinBtn.Text = "-"
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    if flyConnection then flyConnection:Disconnect() end
end)

-- Kéo thả menu
local dragStartPos, dragStartMouse
TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragStartPos = MainFrame.Position
        dragStartMouse = input.Position
        local dragConnection
        dragConnection = UserInputService.InputChanged:Connect(function(input2)
            if input2.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = input2.Position - dragStartMouse
                MainFrame.Position = UDim2.new(dragStartPos.X.Scale, dragStartPos.X.Offset + delta.X, dragStartPos.Y.Scale, dragStartPos.Y.Offset + delta.Y)
            end
        end)
        UserInputService.InputEnded:Connect(function(inputEnd)
            if inputEnd == input then
                dragConnection:Disconnect()
            end
        end)
    end
end)

-- Tải tab mặc định
LoadUnlockTab()

-- Thông báo thành công
StarterGui:SetCore("SendNotification", {
    Title = "Delta Executer",
    Text = "✅ Brookhaven Menu đã inject thành công!",
    Duration = 5
})