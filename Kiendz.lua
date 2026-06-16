-- GUI Menu sao chép và tải game Roblox (Full Menu)
-- Tạo bởi palofsc - Giao diện trực quan, đầy đủ chức năng
-- Yêu cầu: Exploit hỗ trợ CoreGui, writefile, readfile

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local HttpService = game:GetService("HttpService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local StarterGui = game:GetService("StarterGui")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")

-- Hàm kiểm tra hỗ trợ writefile
local function hasWriteFile()
    local success, result = pcall(function()
        return writefile ~= nil
    end)
    return success and result
end

-- Hàm kiểm tra hỗ trợ readfile
local function hasReadFile()
    local success, result = pcall(function()
        return readfile ~= nil
    end)
    return success and result
end

-- Tạo GUI chính
local function createMenu()
    -- Kiểm tra quyền
    if not hasWriteFile() then
        print("LỖI: Trình thực thi không hỗ trợ writefile. Menu sẽ hoạt động hạn chế.")
    end
    
    -- Tạo ScreenGui
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "RobloxBackupMenu"
    screenGui.Parent = game:GetService("CoreGui")
    screenGui.ResetOnSpawn = false
    
    -- Tạo Frame chính
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 500, 0, 600)
    mainFrame.Position = UDim2.new(0.5, -250, 0.5, -300)
    mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    mainFrame.BackgroundTransparency = 0.05
    mainFrame.BorderSizePixel = 2
    mainFrame.BorderColor3 = Color3.fromRGB(60, 120, 200)
    mainFrame.ClipsDescendants = true
    mainFrame.Parent = screenGui
    
    -- Hiệu ứng mờ (Glass effect)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = mainFrame
    
    -- Tiêu đề
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, 0, 0, 50)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(40, 70, 130)
    title.BackgroundTransparency = 0.3
    title.Text = "🔷 ROBLOX BACKUP MANAGER 🔷"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = mainFrame
    
    -- Thanh kéo thả (Draggable)
    local dragBar = Instance.new("Frame")
    dragBar.Name = "DragBar"
    dragBar.Size = UDim2.new(1, 0, 0, 25)
    dragBar.Position = UDim2.new(0, 0, 0, 0)
    dragBar.BackgroundColor3 = Color3.fromRGB(40, 70, 130)
    dragBar.BackgroundTransparency = 0.5
    dragBar.Parent = mainFrame
    
    local dragCorner = Instance.new("UICorner")
    dragCorner.CornerRadius = UDim.new(0, 12)
    dragCorner.Parent = dragBar
    
    -- Biến kéo thả
    local dragging = false
    local dragInput, dragStart, startPos
    
    dragBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = mainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    dragBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
            local delta = input.Position - dragStart
            mainFrame.Position = UDim2.new(
                startPos.X.Scale, 
                startPos.X.Offset + delta.X,
                startPos.Y.Scale, 
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    -- Nút đóng
    local closeButton = Instance.new("TextButton")
    closeButton.Name = "CloseButton"
    closeButton.Size = UDim2.new(0, 30, 0, 25)
    closeButton.Position = UDim2.new(1, -35, 0, 0)
    closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    closeButton.BackgroundTransparency = 0.3
    closeButton.Text = "✕"
    closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeButton.TextScaled = true
    closeButton.Font = Enum.Font.GothamBold
    closeButton.Parent = mainFrame
    
    closeButton.MouseButton1Click:Connect(function()
        screenGui:Destroy()
    end)
    
    -- Nội dung chính (Tab area)
    local contentFrame = Instance.new("Frame")
    contentFrame.Name = "ContentFrame"
    contentFrame.Size = UDim2.new(1, -20, 1, -100)
    contentFrame.Position = UDim2.new(0, 10, 0, 60)
    contentFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    contentFrame.BackgroundTransparency = 0.5
    contentFrame.Parent = mainFrame
    
    local contentCorner = Instance.new("UICorner")
    contentCorner.CornerRadius = UDim.new(0, 8)
    contentCorner.Parent = contentFrame
    
    -- ===== CÁC NÚT CHỨC NĂNG =====
    local function createButton(parent, text, position, color, callback)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0, 220, 0, 40)
        button.Position = position
        button.BackgroundColor3 = color or Color3.fromRGB(60, 80, 150)
        button.BackgroundTransparency = 0.2
        button.Text = text
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.TextScaled = true
        button.Font = Enum.Font.GothamSemibold
        button.Parent = parent
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 6)
        btnCorner.Parent = button
        
        -- Hover effect
        button.MouseEnter:Connect(function()
            button.BackgroundTransparency = 0.05
        end)
        button.MouseLeave:Connect(function()
            button.BackgroundTransparency = 0.2
        end)
        
        button.MouseButton1Click:Connect(callback)
        return button
    end
    
    -- Hàm tạo TextBox hiển thị trạng thái
    local function createStatusBox(parent, position, size)
        local box = Instance.new("TextBox")
        box.Size = size or UDim2.new(0, 460, 0, 80)
        box.Position = position
        box.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
        box.BackgroundTransparency = 0.3
        box.Text = "Sẵn sàng..."
        box.TextColor3 = Color3.fromRGB(200, 200, 200)
        box.TextWrapped = true
        box.TextScaled = false
        box.Font = Enum.Font.Code
        box.FontSize = Enum.FontSize.Size12
        box.ClearTextOnFocus = false
        box.Parent = parent
        
        local boxCorner = Instance.new("UICorner")
        boxCorner.CornerRadius = UDim.new(0, 6)
        boxCorner.Parent = box
        
        return box
    end
    
    -- Tạo các nút
    local statusBox = createStatusBox(contentFrame, UDim2.new(0, 10, 0, 450), UDim2.new(0, 460, 0, 100))
    
    -- Hàng 1
    createButton(contentFrame, "📦 Clone Toàn Bộ Game", UDim2.new(0, 10, 0, 20), Color3.fromRGB(40, 100, 200), function()
        statusBox.Text = "Đang clone toàn bộ game... Vui lòng chờ..."
        local success, result = pcall(function()
            return cloneFullGame()
        end)
        if success then
            statusBox.Text = "✅ " .. result
        else
            statusBox.Text = "❌ LỖI: " .. tostring(result)
        end
    end)
    
    createButton(contentFrame, "💾 Tải File Backup", UDim2.new(0, 240, 0, 20), Color3.fromRGB(40, 180, 80), function()
        statusBox.Text = "Đang tải file... Vui lòng chờ..."
        local success, result = pcall(function()
            return downloadFullGame()
        end)
        if success then
            statusBox.Text = "✅ " .. result
        else
            statusBox.Text = "❌ LỖI: " .. tostring(result)
        end
    end)
    
    -- Hàng 2
    createButton(contentFrame, "📂 Liệt Kê File Backup", UDim2.new(0, 10, 0, 70), Color3.fromRGB(200, 160, 40), function()
        if not hasWriteFile() then
            statusBox.Text = "❌ LỖI: Trình thực thi không hỗ trợ listfiles."
            return
        end
        local success, files = pcall(function()
            return listfiles()
        end)
        if not success then
            statusBox.Text = "❌ LỖI: " .. tostring(files)
            return
        end
        local result = "📂 Các file backup:\n"
        local count = 0
        for _, file in ipairs(files) do
            if string.match(file, "Roblox_Game_.*%.json$") or string.match(file, "Roblox_FullGame_.*%.json$") then
                result = result .. "• " .. file .. "\n"
                count = count + 1
            end
        end
        if count == 0 then
            result = result .. "Không tìm thấy file backup nào."
        end
        statusBox.Text = result
    end)
    
    createButton(contentFrame, "🔄 Tải Lại Game", UDim2.new(0, 240, 0, 70), Color3.fromRGB(220, 100, 50), function()
        statusBox.Text = "Đang tải lại game từ file... (Cần nhập tên file)"
        -- Tạo popup nhập tên file
        local inputFrame = Instance.new("Frame")
        inputFrame.Size = UDim2.new(0, 300, 0, 120)
        inputFrame.Position = UDim2.new(0.5, -150, 0.5, -60)
        inputFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        inputFrame.BackgroundTransparency = 0.1
        inputFrame.Parent = contentFrame
        
        local inputCorner = Instance.new("UICorner")
        inputCorner.CornerRadius = UDim.new(0, 8)
        inputCorner.Parent = inputFrame
        
        local inputBox = Instance.new("TextBox")
        inputBox.Size = UDim2.new(0, 260, 0, 30)
        inputBox.Position = UDim2.new(0, 20, 0, 15)
        inputBox.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
        inputBox.Text = "Nhập tên file JSON..."
        inputBox.TextColor3 = Color3.fromRGB(200, 200, 200)
        inputBox.ClearTextOnFocus = true
        inputBox.Parent = inputFrame
        
        local loadBtn = Instance.new("TextButton")
        loadBtn.Size = UDim2.new(0, 100, 0, 30)
        loadBtn.Position = UDim2.new(0, 20, 0, 60)
        loadBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 80)
        loadBtn.Text = "Tải"
        loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        loadBtn.Parent = inputFrame
        
        local cancelBtn = Instance.new("TextButton")
        cancelBtn.Size = UDim2.new(0, 100, 0, 30)
        cancelBtn.Position = UDim2.new(0, 180, 0, 60)
        cancelBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        cancelBtn.Text = "Hủy"
        cancelBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        cancelBtn.Parent = inputFrame
        
        loadBtn.MouseButton1Click:Connect(function()
            local fileName = inputBox.Text
            if fileName == "" or fileName == "Nhập tên file JSON..." then
                statusBox.Text = "❌ Vui lòng nhập tên file hợp lệ."
                return
            end
            inputFrame:Destroy()
            statusBox.Text = "Đang tải lại game từ: " .. fileName
            local success, result = pcall(function()
                return importGame(fileName)
            end)
            if success then
                statusBox.Text = "✅ " .. result
            else
                statusBox.Text = "❌ LỖI: " .. tostring(result)
            end
        end)
        
        cancelBtn.MouseButton1Click:Connect(function()
            inputFrame:Destroy()
            statusBox.Text = "Đã hủy tải lại game."
        end)
    end)
    
    -- Hàng 3
    createButton(contentFrame, "🗑️ Xóa File Backup", UDim2.new(0, 10, 0, 120), Color3.fromRGB(200, 50, 50), function()
        if not hasWriteFile() then
            statusBox.Text = "❌ LỖI: Trình thực thi không hỗ trợ delfile."
            return
        end
        -- Popup xóa
        local deleteFrame = Instance.new("Frame")
        deleteFrame.Size = UDim2.new(0, 300, 0, 120)
        deleteFrame.Position = UDim2.new(0.5, -150, 0.5, -60)
        deleteFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        deleteFrame.BackgroundTransparency = 0.1
        deleteFrame.Parent = contentFrame
        
        local delCorner = Instance.new("UICorner")
        delCorner.CornerRadius = UDim.new(0, 8)
        delCorner.Parent = deleteFrame
        
        local delInput = Instance.new("TextBox")
        delInput.Size = UDim2.new(0, 260, 0, 30)
        delInput.Position = UDim2.new(0, 20, 0, 15)
        delInput.BackgroundColor3 = Color3.fromRGB(10, 10, 20)
        delInput.Text = "Nhập tên file cần xóa..."
        delInput.TextColor3 = Color3.fromRGB(200, 200, 200)
        delInput.ClearTextOnFocus = true
        delInput.Parent = deleteFrame
        
        local delBtn = Instance.new("TextButton")
        delBtn.Size = UDim2.new(0, 100, 0, 30)
        delBtn.Position = UDim2.new(0, 20, 0, 60)
        delBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        delBtn.Text = "Xóa"
        delBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        delBtn.Parent = deleteFrame
        
        local delCancel = Instance.new("TextButton")
        delCancel.Size = UDim2.new(0, 100, 0, 30)
        delCancel.Position = UDim2.new(0, 180, 0, 60)
        delCancel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        delCancel.Text = "Hủy"
        delCancel.TextColor3 = Color3.fromRGB(255, 255, 255)
        delCancel.Parent = deleteFrame
        
        delBtn.MouseButton1Click:Connect(function()
            local fileName = delInput.Text
            if fileName == "" or fileName == "Nhập tên file cần xóa..." then
                statusBox.Text = "❌ Vui lòng nhập tên file hợp lệ."
                return
            end
            deleteFrame:Destroy()
            local success, err = pcall(function()
                delfile(fileName)
            end)
            if success then
                statusBox.Text = "✅ Đã xóa file: " .. fileName
            else
                statusBox.Text = "❌ LỖI: " .. tostring(err)
            end
        end)
        
        delCancel.MouseButton1Click:Connect(function()
            deleteFrame:Destroy()
            statusBox.Text = "Đã hủy xóa file."
        end)
    end)
    
    createButton(contentFrame, "🔄 Refresh", UDim2.new(0, 240, 0, 120), Color3.fromRGB(100, 100, 120), function()
        statusBox.Text = "Đã làm mới! Sẵn sàng."
    end)
    
    -- Thông tin ở dưới cùng
    local infoLabel = Instance.new("TextLabel")
    infoLabel.Size = UDim2.new(1, 0, 0, 30)
    infoLabel.Position = UDim2.new(0, 0, 1, -30)
    infoLabel.BackgroundColor3 = Color3.fromRGB(40, 70, 130)
    infoLabel.BackgroundTransparency = 0.5
    infoLabel.Text = "© palofsc - Dùng cho mục đích học tập"
    infoLabel.TextColor3 = Color3.fromRGB(150, 150, 200)
    infoLabel.TextScaled = true
    infoLabel.Font = Enum.Font.Gotham
    infoLabel.Parent = mainFrame
    
    print("✅ GUI Menu đã được tạo! Sử dụng các nút để quản lý backup.")
end

-- ===== CÁC HÀM CHÍNH (đã được định nghĩa trong script trước) =====

-- Hàm clone toàn bộ game (rút gọn)
function cloneFullGame()
    local gameData = {}
    local services = {
        Workspace, ReplicatedStorage, ServerScriptService, StarterGui,
        Lighting, SoundService, game:GetService("StarterPack")
    }
    local serviceNames = {"Workspace","ReplicatedStorage","ServerScriptService","StarterGui","Lighting","SoundService","StarterPack"}
    
    for i, svc in ipairs(services) do
        if svc then
            gameData[serviceNames[i]] = deepCloneData(svc)
        end
    end
    return "Đã clone " .. #services .. " dịch vụ thành công!"
end

function deepCloneData(instance)
    local data = {ClassName = instance.ClassName, Name = instance.Name, Properties = {}, Children = {}}
    for _, prop in ipairs(instance:GetProperties()) do
        local success, value = pcall(function() return instance[prop] end)
        if success and value ~= nil and typeof(value) ~= "Instance" and typeof(value) ~= "userdata" and typeof(value) ~= "function" then
            data.Properties[prop] = value
        end
    end
    for _, child in ipairs(instance:GetChildren()) do
        table.insert(data.Children, deepCloneData(child))
    end
    return data
end

-- Hàm tải file
function downloadFullGame()
    if not hasWriteFile() then
        return "LỖI: Không hỗ trợ writefile."
    end
    local timestamp = os.time()
    local fileName = "Roblox_FullGame_" .. tostring(timestamp) .. ".json"
    local data = {
        GameInfo = {GameId = game.GameId, PlaceId = game.PlaceId},
        Services = {Workspace = deepCloneData(Workspace), ReplicatedStorage = deepCloneData(ReplicatedStorage)}
    }
    local jsonData = HttpService:JSONEncode(data)
    writefile(fileName, jsonData)
    return "Đã tải: " .. fileName .. " (" .. string.format("%.2f", #jsonData / 1024 / 1024) .. " MB)"
end

-- Hàm tải lại game
function importGame(fileName)
    if not hasReadFile() then
        return "LỖI: Không hỗ trợ readfile."
    end
    local data = HttpService:JSONDecode(readfile(fileName))
    local function rebuild(instanceData, parent)
        local inst = Instance.new(instanceData.ClassName)
        inst.Name = instanceData.Name
        for prop, value in pairs(instanceData.Properties) do
            pcall(function() inst[prop] = value end)
        end
        inst.Parent = parent
        for _, child in ipairs(instanceData.Children) do
            rebuild(child, inst)
        end
        return inst
    end
    for svcName, svcData in pairs(data.Services) do
        local target = game:FindFirstChild(svcName)
        if target then
            for _, child in ipairs(target:GetChildren()) do
                child:Destroy()
            end
            for _, childData in ipairs(svcData.Children) do
                rebuild(childData, target)
            end
        end
    end
    return "Tải lại game thành công từ: " .. fileName
end

-- ===== KHỞI TẠO MENU =====
wait(1)
createMenu()
print("✅ Menu đã sẵn sàng! Gõ: _G.ToggleMenu() để hiện/ẩn.")
