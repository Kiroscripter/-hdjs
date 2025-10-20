local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local loadingScreen = Instance.new("ScreenGui")
loadingScreen.IgnoreGuiInset = true
loadingScreen.ResetOnSpawn = false
loadingScreen.Name = "DiamondLoading"
loadingScreen.Parent = playerGui

local background = Instance.new("Frame")
background.Size = UDim2.new(1, 0, 1, 0)
background.Position = UDim2.new(0, 0, 0, 0)
background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
background.BorderSizePixel = 0
background.Parent = loadingScreen

local mainText = Instance.new("TextLabel")
mainText.Size = UDim2.new(0, 400, 0, 100)
mainText.Position = UDim2.new(0.5, -200, 0.5, -80)
mainText.BackgroundTransparency = 1
mainText.Text = "Diamond Hub"
mainText.Font = Enum.Font.GothamBlack
mainText.TextSize = 48
mainText.TextColor3 = Color3.new(1, 1, 1)
mainText.TextStrokeTransparency = 0.8
mainText.Parent = loadingScreen

local subText = Instance.new("TextLabel")
subText.Size = UDim2.new(0, 200, 0, 40)
subText.Position = UDim2.new(0.5, -100, 0.5, 20)
subText.BackgroundTransparency = 1
subText.Text = "Loading..."
subText.Font = Enum.Font.GothamBlack
subText.TextSize = 24
subText.TextColor3 = Color3.new(1, 1, 1)
subText.TextStrokeTransparency = 0.8
subText.Parent = loadingScreen

task.delay(6, function()
    loadingScreen:Destroy()
end)

task.wait(2) -- Wait for WindUI to load


WindUI:SetNotificationLower(true)

WindUI:SetFont("rbxasset://fonts/families/Roboto.json")

task.wait(4) 
WindUI:SetTheme("Violet")

local generatorHighlightColor = Color3.fromRGB(255, 0, 0)
local toolHighlightColor = Color3.fromRGB(0, 0, 255)
local survivorHighlightColor = Color3.fromRGB(0, 255, 0)

local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local windUI = playerGui:FindFirstChild("WindUI", true)
local windMain = windUI and windUI:FindFirstChildWhichIsA("ScreenGui", true)

-- Hide original open buttons
if windUI then
    for _, obj in ipairs(windUI:GetDescendants()) do
        if obj:IsA("TextButton") and string.lower(obj.Text):find("open") then
            obj.Visible = false
        end
    end
end

-- Create a new small draggable square button
local toggleButton = Instance.new("ImageButton")
toggleButton.Name = "WindUIToggle"
toggleButton.Size = UDim2.new(0, 40, 0, 40)
toggleButton.Position = UDim2.new(0, 10, 0, 10)
toggleButton.BackgroundTransparency = 1
toggleButton.Image = "https://i.postimg.cc/P5cZCD9z/images-11.jpg" 
toggleButton.Parent = playerGui

-- Make it draggable
local dragging, dragStart, startPos

toggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = toggleButton.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        toggleButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Toggle WindUI visibility
toggleButton.MouseButton1Click:Connect(function()
    if windMain then
        windMain.Enabled = not windMain.Enabled
    end
end)


local InfiniteJumpEnabled = false

local MobileFly = false

local ActiveNoclip = false

local ActiveEspItems = false

local ActiveEspEnemy = false

local ScammerEsp = false

local ChildrenEsp = false

local AlwaysFeed = false

local HPBasedFeed = false

local AutoCook = false

local AutoGrind = false

local AutoEat = false

local AutoEatHP = false

local AutoBiofuel = false

local AutoTreeFarmEnable = false

local AutoStrongholdEnabled = false

local Window = WindUI:CreateWindow({
    Title = "Diamond Hub | 99 n i t f",
    Icon = "gem",
    Author = "Made By Kiro",
    Folder = "DiamondHubOp",
    Size = UDim2.fromOffset(400, 230),
    Transparent = true,
    Theme = "Dark",--balls hurt
    SideBarWidth = 200,
    Background = "",
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function()
            print("clicked")
        end,
    },
    KeySystem = {
        Key = { "22", "yes you sigma" },
        Note = "2 plus 2 (22)?",
        Thumbnail = {
            Image = "rbxassetid://",
            Title = "Sigma",
        },
        URL = "22",
        SaveKey = true,
    },
})







local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local HRP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")

local AutoStrongholdEnabled = false
local FloatHeight = 200
local ChestNames = {"DiamondChest", "RubyChest"}

local function findStronghold()
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj.Name == "Stronghold" then
            return obj
        end
    end
    return nil
end

local function teleportHRPTo(pos)
    if HRP then
        HRP.CFrame = CFrame.new(pos + Vector3.new(0, FloatHeight, 0))
    end
end

local function collectChest(chest)
    if chest then
        teleportHRPTo(chest.Position)
        task.wait(0.2)
        local startTime = tick()
        while tick() - startTime < 5 do
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            end)
            task.wait(0.1)
        end
    end
end

local function getChestInStronghold(stronghold)
    for _, obj in pairs(stronghold:GetDescendants()) do
        if obj:IsA("Model") and table.find(ChestNames, obj.Name) then
            return obj
        end
    end
    return nil
end

local function cultistsAlive()
    for _, obj in pairs(workspace.Characters:GetChildren()) do
        if obj:IsA("Model") and string.find(obj.Name, "Cultist") then
            return true
        end
    end
    return false
end

local function AutoStrongholdFarm(state)
    AutoStrongholdEnabled = state
    HRP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    task.spawn(function()
        while AutoStrongholdEnabled do
            HRP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            local stronghold = findStronghold()
            if stronghold and HRP then
                -- Wait until all cultists are gone
                while cultistsAlive() and AutoStrongholdEnabled do
                    task.wait(1)
                end

                local chest = getChestInStronghold(stronghold)
                if chest then
                    collectChest(chest)
                end
            end
            task.wait(1)
        end
    end)
end


local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local hungerBar = player.PlayerGui.Interface.StatBars.HungerBar
local hungerAmountBar = hungerBar.Bar

local AutoFarmFoodEnabled = false
local ChosenFood = "Morsel"
local FloatHeightFood = 150 
local StopFoodButton
local FoodHRP

local FoodItems = {
    "Morsel", "Steak", "Berry", "Apple", "Carrot", "Corn",
    "Fish", "Pumpkin", "Bread", "Cheese", "Milk", "Meat",
    "Vegetable", "Herb", "Honey", "Egg", "Mushroom", "Fruit"
}

local function updateFoodHRP()
    local char = player.Character
    if char then
        FoodHRP = char:FindFirstChild("HumanoidRootPart")
    end
end

local function dragFoodItem(itemPart)
    if not itemPart or not FoodHRP then return end
    local conn
    conn = RunService.Heartbeat:Connect(function()
        if itemPart and itemPart.Parent then
            itemPart.CFrame = FoodHRP.CFrame * CFrame.new(0, 0, -5)
        else
            conn:Disconnect()
        end
    end)
    task.wait(2)
    if conn then conn:Disconnect() end

    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
    task.wait(0.1)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end

local function createStopFoodButton()
    if StopFoodButton then StopFoodButton:Destroy() end
    StopFoodButton = Instance.new("TextButton")
    StopFoodButton.Size = UDim2.new(0, 200, 0, 50)
    StopFoodButton.Position = UDim2.new(0.5, -100, 0.9, 0)
    StopFoodButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    StopFoodButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    StopFoodButton.Font = Enum.Font.SourceSansBold
    StopFoodButton.TextScaled = true
    StopFoodButton.Text = "STOP AutoFarm Food"
    StopFoodButton.Parent = player:WaitForChild("PlayerGui"):FindFirstChildOfClass("ScreenGui") or Instance.new("ScreenGui", player.PlayerGui)

    StopFoodButton.MouseButton1Click:Connect(function()
        AutoFarmFood(false)
    end)
end

local function AutoFarmFood(state)
    AutoFarmFoodEnabled = state
    updateFoodHRP()

    if state then
        createStopFoodButton()
    elseif StopFoodButton then
        StopFoodButton:Destroy()
        StopFoodButton = nil
    end

    task.spawn(function()
        while AutoFarmFoodEnabled do
            updateFoodHRP()
            if not FoodHRP then task.wait(1) continue end

            local hungerPercent = hungerAmountBar.Size.X.Scale
            local threshold = ChosenFood == "Morsel" and 0.05 or ChosenFood == "Steak" and 0.25 or 0.2

            if hungerPercent <= threshold then
                local closestItem, shortestDist = nil, math.huge
                for _, obj in pairs(workspace:WaitForChild("Items"):GetChildren()) do
                    if obj.Name == ChosenFood then
                        local dist = (obj.Position - FoodHRP.Position).Magnitude
                        if dist < shortestDist then
                            closestItem = obj
                            shortestDist = dist
                        end
                    end
                end

                if closestItem then
                    FoodHRP.CFrame = CFrame.new(closestItem.Position + Vector3.new(0, FloatHeightFood, 0))
                    task.wait(0.2)
                    dragFoodItem(closestItem)
                    task.wait(0.2)
                    FoodHRP.Velocity = Vector3.new(0, FloatHeightFood, 0)
                end
            else
                -- Float randomly in X/Z while staying high
                local randomOffset = Vector3.new(
                    math.random(-50, 50),
                    0,
                    math.random(-50, 50)
                )
                FoodHRP.CFrame = CFrame.new(FoodHRP.Position + randomOffset + Vector3.new(0, FloatHeightFood, 0))
            end

            task.wait(0.5)
        end

        if FoodHRP then FoodHRP.Velocity = Vector3.new(0,0,0) end
    end)
end

local UserInputService = game:GetService("UserInputService")

local badTrees = {}
local isMobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled

task.spawn(function()
    while true do
        if AutoTreeFarmEnabled then
            local trees = {}
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj.Name == "Trunk" and obj.Parent and obj.Parent.Name == "Small Tree" then
                    local distance = (obj.Position - ignoreDistanceFrom).Magnitude
                    if distance > minDistance and not badTrees[obj:GetFullName()] then
                        table.insert(trees, obj)
                    end
                end
            end

            table.sort(trees, function(a, b)
                return (a.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <
                       (b.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
            end)

            for _, trunk in ipairs(trees) do
                if not AutoTreeFarmEnabled then break end
                LocalPlayer.Character:PivotTo(trunk.CFrame + Vector3.new(0, 3, 0))
                task.wait(0.2)
                local startTime = tick()

                while AutoTreeFarmEnabled and trunk and trunk.Parent and trunk.Parent.Name == "Small Tree" do
                    if isMobile then
                        UserInputService.TouchTap:Fire(Vector2.new(trunk.Position.X, trunk.Position.Y))
                    else
                        mouse1click()
                    end

                    task.wait(0.2)
                    if tick() - startTime > 12 then
                        badTrees[trunk:GetFullName()] = true
                        break
                    end
                end
                task.wait(0.3)
            end
        end
        task.wait(1.5)
    end
end)


local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera
local VirtualInputManager = game:GetService("VirtualInputManager")

local AutoLogFarmEnabled = false
local LogBagType = "Auto"
local LogDropType = "Auto"


local function getBagPickupCount()
    if LogBagType == "Old Sack" then
        return 5
    elseif LogBagType == "Good Sack" then
        return 15
    elseif LogBagType == "Infernal Sack" then
        return 20
    elseif LogBagType == "Giant Sack" then
        return 25
    elseif LogBagType == "Auto" then
        local bag = getBagType() -- your existing function to detect current bag
        if bag == "Old Sack" then return 5 end
        if bag == "Good Sack" then return 15 end
        if bag == "Infernal Sack" then return 20 end
        if bag == "Giant Sack" then return 25 end
    end
    return 0
end

local function pressKey(key)
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
end

local function playNotificationSound()
    local url = "https://github.com/Kiroscripter/Creamy-sound/raw/refs/heads/main/new-notification-010-352755.mp3"
    local f = "tmp_github_sound.mp3"
    writefile(f, game:HttpGet(url))
    local s = Instance.new("Sound", workspace)
    s.SoundId = (getcustomasset or getsynasset)(f)
    s.Volume = 10
    s:Play()
end

local function notify(title, content)
    playNotificationSound()
    WindUI:Notify({
        Title = title,
        Content = content,
        Duration = 3,
        Icon = "info"
    })
end

local function getClosestLog()
    local closest, shortest = nil, math.huge
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj.Name == "Log" and obj:IsA("Model") then
            local cf = nil
            if pcall(function() cf = obj:GetPivot() end) then
            else
                local part = obj:FindFirstChildWhichIsA("BasePart")
                if part then cf = part.CFrame end
            end
            if cf then
                local dist = (cf.Position - hrp.Position).Magnitude
                if dist < shortest then
                    closest = obj
                    shortest = dist
                end
            end
        end
    end
    return closest
end

task.spawn(function()
    while true do
        if AutoLogFarmEnabled then
            local pickupCount = getBagPickupCount()
            if pickupCount == 0 then
                notify("Auto Log Farm", "No sack type selected or found!")
                AutoLogFarmEnabled = false
                continue
            end

            local log = getClosestLog()
            if log then
                local cf = nil
                if pcall(function() cf = log:GetPivot() end) then
                else
                    local part = log:FindFirstChildWhichIsA("BasePart")
                    if part then cf = part.CFrame end
                end

                if cf then
                    LocalPlayer.Character:PivotTo(CFrame.new(cf.Position + Vector3.new(0, 2, 0)))
                    task.wait(0.5)

                    local footPos = LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(0, 3, 0)
                    local screen = camera:WorldToScreenPoint(footPos)
                    VirtualInputManager:SendMouseMoveEvent(screen.X, screen.Y, game)
                    task.wait(0.25)

                    for i = 1, pickupCount do
                        pressKey("F")
                        pressKey("E")
                        task.wait(0.13)
                    end

                    if Positions[LogDropType] then
                        local pos = Positions[LogDropType]()
                        if pos then
                            LocalPlayer.Character:PivotTo(CFrame.new(pos + Vector3.new(0, 3, 0)))
                        end
                    end

                    task.wait(2)
                end
            else
                notify("Auto Log Farm", "No log found!")
                task.wait(3)
            end
        end
        task.wait(1)
    end
end)

local function pressKey(key)
    key = typeof(key) == "EnumItem" and key or Enum.KeyCode[key]
    VirtualInputManager:SendKeyEvent(true, key, false, game)
    task.wait(0.07)
    VirtualInputManager:SendKeyEvent(false, key, false, game)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local velocityHandlerName = "MobileFlyVelocity"
local gyroHandlerName = "MobileFlyGyro"
local iyflyspeed = 2
local FLYING = false
local mfly1, mfly2

local function UnMobileFly()
    local char = Players.LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local root = char.HumanoidRootPart
        if root:FindFirstChild(velocityHandlerName) then
            root[velocityHandlerName]:Destroy()
        end
        if root:FindFirstChild(gyroHandlerName) then
            root[gyroHandlerName]:Destroy()
        end
    end
end

local function MobileFly(state)
    MobileFly = state
    if state then
        UnMobileFly()
        FLYING = true

        -- sound + notification (one line)
        do local url="https://github.com/Kiroscripter/Creamy-sound/raw/refs/heads/main/new-notification-010-352755.mp3";local f="tmp_github_sound.mp3";writefile(f,game:HttpGet(url));local s=Instance.new("Sound",workspace);s.SoundId=(getcustomasset or getsynasset)(f);s.Volume=7;s:Play() end;WindUI:Notify({Title="INFORMATION",Content="Mobile Fly Enabled!!!",Duration=3,Icon="info"})

        local root = Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
        local camera = workspace.CurrentCamera
        local v3none = Vector3.new()
        local v3zero = Vector3.new(0, 0, 0)
        local v3inf = Vector3.new(9e9, 9e9, 9e9)

        local controlModule = require(Players.LocalPlayer.PlayerScripts:WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
        local bv = Instance.new("BodyVelocity")
        bv.Name = velocityHandlerName
        bv.Parent = root
        bv.MaxForce = v3zero
        bv.Velocity = v3zero

        local bg = Instance.new("BodyGyro")
        bg.Name = gyroHandlerName
        bg.Parent = root
        bg.MaxTorque = v3inf
        bg.P = 1000
        bg.D = 50

        mfly1 = Players.LocalPlayer.CharacterAdded:Connect(function()
            local newRoot = Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
            local bv = Instance.new("BodyVelocity")
            bv.Name = velocityHandlerName
            bv.Parent = newRoot
            bv.MaxForce = v3zero
            bv.Velocity = v3zero

            local bg = Instance.new("BodyGyro")
            bg.Name = gyroHandlerName
            bg.Parent = newRoot
            bg.MaxTorque = v3inf
            bg.P = 1000
            bg.D = 50
        end)

        mfly2 = RunService.RenderStepped:Connect(function()
            root = Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")
            camera = workspace.CurrentCamera
            if Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid") and root and root:FindFirstChild(velocityHandlerName) and root:FindFirstChild(gyroHandlerName) then
                local humanoid = Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
                local VelocityHandler = root:FindFirstChild(velocityHandlerName)
                local GyroHandler = root:FindFirstChild(gyroHandlerName)

                VelocityHandler.MaxForce = v3inf
                GyroHandler.MaxTorque = v3inf
                humanoid.PlatformStand = true
                GyroHandler.CFrame = camera.CoordinateFrame
                VelocityHandler.Velocity = v3none

                local direction = controlModule:GetMoveVector()
                if direction.X > 0 then
                    VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * ((iyflyspeed) * 50))
                elseif direction.X < 0 then
                    VelocityHandler.Velocity = VelocityHandler.Velocity + camera.CFrame.RightVector * (direction.X * ((iyflyspeed) * 50))
                end
                if direction.Z > 0 then
                    VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * ((iyflyspeed) * 50))
                elseif direction.Z < 0 then
                    VelocityHandler.Velocity = VelocityHandler.Velocity - camera.CFrame.LookVector * (direction.Z * ((iyflyspeed) * 50))
                end
            end
        end)

    else
        UnMobileFly()
        FLYING = false
        if mfly1 then mfly1:Disconnect() mfly1 = nil end
        if mfly2 then mfly2:Disconnect() mfly2 = nil end
    end
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer


local function SetNoclip(state)
    ActiveNoclip = state
    task.spawn(function()
        while ActiveNoclip do
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
            task.wait(0.1)
        end
        -- restore when disabled
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") and not part.CanCollide then
                    part.CanCollide = true
                end
            end
        end
    end)
end

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer


local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer


local connection


local function InfiniteJump(state)
    InfiniteJumpEnabled = state

    if InfiniteJumpEnabled and not connection then
        local m = LocalPlayer:GetMouse()
        connection = m.KeyDown:Connect(function(k)
            if InfiniteJumpEnabled and k:byte() == 32 then -- space key
                local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid:ChangeState("Jumping")
                    task.wait()
                    humanoid:ChangeState("Seated")
                end
            end
        end)
    elseif not InfiniteJumpEnabled and connection then
        connection:Disconnect()
        connection = nil
    end
end


local function ToggleEspItems(state)
    ActiveEspItems = state
    if ActiveEspItems then
        task.spawn(function()
            while ActiveEspItems do
                for _, obj in pairs(workspace.Items:GetChildren()) do
                    if obj:IsA("Model") and obj.PrimaryPart then
                        if not obj:FindFirstChildOfClass("Highlight") and not obj.PrimaryPart:FindFirstChild("BillboardGui") then
                            -- Highlight
                            local highlight = Instance.new("Highlight")
                            highlight.FillColor = Color3.fromRGB(255,255,0)
                            highlight.OutlineColor = Color3.fromRGB(255,255,0)
                            highlight.Adornee = obj
                            highlight.Parent = obj
                            
                            -- Billboard
                            local billboard = Instance.new("BillboardGui")
                            billboard.Size = UDim2.new(0, 200, 0, 50)
                            billboard.AlwaysOnTop = true
                            billboard.Parent = obj.PrimaryPart
                            
                            local text = Instance.new("TextLabel")
                            text.Size = UDim2.new(1, 0, 1, 0)
                            text.BackgroundTransparency = 1
                            text.TextColor3 = Color3.fromRGB(255, 255, 0)
                            text.TextScaled = true
                            text.Font = Enum.Font.SourceSansBold
                            text.Text = obj.Name
                            text.Parent = billboard
                            
                            -- Update text if model.Name changes
                            obj:GetPropertyChangedSignal("Name"):Connect(function()
                                text.Text = obj.Name
                            end)
                        end
                    end
                end
                task.wait(0.2)
            end
            
            -- Cleanup when off
            for _, obj in pairs(workspace.Items:GetChildren()) do
                if obj:IsA("Model") and obj.PrimaryPart then
                    local h = obj:FindFirstChildOfClass("Highlight")
                    if h then h:Destroy() end
                    local b = obj.PrimaryPart:FindFirstChild("BillboardGui")
                    if b then b:Destroy() end
                end
            end
        end)
    end
end

local function EnemyEsp(state)
    ActiveEspEnemy = state

    if ActiveEspEnemy then
        -- ESP ON
        task.spawn(function()
            while ActiveEspEnemy do
                for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
                    if Obj:IsA("Model") and Obj.PrimaryPart and 
                       (Obj.Name ~= "Lost Child" and Obj.Name ~= "Lost Child2" and Obj.Name ~= "Lost Child3" and Obj.Name ~= "Lost Child4" and Obj.Name ~= "Pelt Trader") and 
                       not Obj:FindFirstChildOfClass("Highlight") and 
                       not Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui") then
                        
                        -- Create ESP (Highlight + BillboardGui)
                        CreateEsp(Obj, Color3.fromRGB(255, 0, 0), Obj.Name, Obj.PrimaryPart)
                    end
                end
                task.wait(0.1)
            end
        end)

    else
        -- ESP OFF -> remove highlights & billboards
        for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
            if Obj:IsA("Model") and Obj.PrimaryPart then
                local highlight = Obj:FindFirstChildOfClass("Highlight")
                local billboard = Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui")
                if highlight then highlight:Destroy() end
                if billboard then billboard:Destroy() end
            end
        end
    end
end

local function ChildrensEsp(state)
    ChildrenEsp = state
    local notified = false -- make sure notification appears only once

    if state then
        task.spawn(function()
            while ActiveEspChildren do
                local foundChild = false

                for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
                    if Obj:IsA("Model") and Obj.PrimaryPart and (
                        Obj.Name == "Lost Child" or 
                        Obj.Name == "Lost Child2" or 
                        Obj.Name == "Lost Child3" or 
                        Obj.Name == "Lost Child4"
                    ) then
                        foundChild = true
                        if not Obj:FindFirstChildOfClass("Highlight") and not Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui") then
                            CreateEsp(Obj, Color3.fromRGB(0,255,0), Obj.Name, Obj.PrimaryPart)
                        else
                            KeepEsp(Obj, Obj.PrimaryPart)
                        end
                    end
                end

                if not foundChild and not notified then
                    notified = true -- prevent multiple notifications

                    local url = "https://github.com/Kiroscripter/Creamy-sound/raw/refs/heads/main/new-notification-010-352755.mp3"
                    local f = "tmp_github_sound.mp3"
                    writefile(f, game:HttpGet(url))

                    local s = Instance.new("Sound", workspace)
                    s.SoundId = (getcustomasset or getsynasset)(f)
                    s.Volume = 7
                    s:Play()

                    WindUI:Notify({
                        Title = "INFORMATION",
                        Content = "Upgrade your campfire!",
                        Duration = 3,
                        Icon = "info"
                    })
                end

                task.wait(0.5)
            end
        end)
    else
        for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
            if Obj:IsA("Model") and Obj.PrimaryPart and (
                Obj.Name == "Lost Child" or 
                Obj.Name == "Lost Child2" or 
                Obj.Name == "Lost Child3" or 
                Obj.Name == "Lost Child4"
            ) then
                if Obj:FindFirstChildOfClass("Highlight") then
                    Obj:FindFirstChildOfClass("Highlight"):Destroy()
                end
                if Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui") then
                    Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui"):Destroy()
                end
            end
        end
    end
end

local function PeltTraderEsp(state)
    ScammerEsp = state
    local notified = false -- make sure notification appears only once

    if state then
        task.spawn(function()
            while ActiveEspPeltTrader do
                local foundTrader = false

                for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
                    if Obj:IsA("Model") and Obj.PrimaryPart and Obj.Name == "Pelt Trader" then
                        foundTrader = true
                        notified = false
                        if not Obj:FindFirstChildOfClass("Highlight") and not Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui") then
                            CreateEsp(Obj, Color3.fromRGB(0,255,255), Obj.Name, Obj.PrimaryPart)
                        else
                            KeepEsp(Obj, Obj.PrimaryPart)
                        end
                    end
                end

                if not foundTrader and not notified then
                    notified = true -- prevent multiple notifications
                    
                    local url = "https://github.com/Kiroscripter/Creamy-sound/raw/refs/heads/main/new-notification-010-352755.mp3"
                    local f = "tmp_github_sound.mp3"
                    writefile(f, game:HttpGet(url))

                    local s = Instance.new("Sound", workspace)
                    s.SoundId = (getcustomasset or getsynasset)(f)
                    s.Volume = 7
                    s:Play()

                    WindUI:Notify({
                        Title = "INFORMATION",
                        Content = "No Pelt Trader was found!",
                        Duration = 3,
                        Icon = "info"
                    })
                end

                task.wait(0.5)
            end
        end)
    else
        for _, Obj in pairs(game.Workspace.Characters:GetChildren()) do
            if Obj:IsA("Model") and Obj.PrimaryPart and Obj.Name == "Pelt Trader" then
                if Obj:FindFirstChildOfClass("Highlight") then
                    Obj:FindFirstChildOfClass("Highlight"):Destroy()
                end
                if Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui") then
                    Obj.PrimaryPart:FindFirstChildOfClass("BillboardGui"):Destroy()
                end
            end
        end
    end
end


local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local HRP = localPlayer.Character:WaitForChild("HumanoidRootPart")
local itemFolder = workspace:WaitForChild("Items")

-- Default target position function
_G.BringTargetPositionFunc = function()
    return HRP.Position
end

-- Positions table
local Positions = {
    ["Campfire"] = function() return Vector3.new(0.28, 13.68, 0.22) end,
    ["Workbench"] = function() return Vector3.new(20.68, 13.69, -5.97) end,
    ["player"] = function()
        local char = localPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            return char.HumanoidRootPart.Position
        end
        return nil
    end
}

-- Bring loop function
function BringLoop(itemNames, folder, flagName)
    -- Initialize the _G flag
    if _G[flagName] == nil then
        _G[flagName] = true
    end

    -- Reset brought items each time the loop starts
    local loopBroughtItems = {}

    task.spawn(function()
        while _G[flagName] do
            for _, item in pairs(folder:GetChildren()) do
                if table.find(itemNames, item.Name) and not loopBroughtItems[item] then
                    local targetPart
                    for _, child in ipairs(item:GetDescendants()) do
                        if child:IsA("MeshPart") or child:IsA("Part") or child:IsA("UnionOperation") then
                            targetPart = child
                            break
                        end
                    end
                    if targetPart and _G.BringTargetPositionFunc then
                        local targetPos = _G.BringTargetPositionFunc()
                        if targetPos then
                            targetPart.CFrame = CFrame.new(targetPos + Vector3.new(0,3,-5))
                            -- Mark as brought for this loop only
                            loopBroughtItems[item] = true
                        end
                    end
                end
            end
            task.wait(0.2)
        end
    end)
end









local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local localPlayer = Players.LocalPlayer
local HRP = localPlayer.Character:WaitForChild("HumanoidRootPart")
local itemFolder = workspace:WaitForChild("Items")

local function getModelPart(model)
    if model.PrimaryPart then
        return model.PrimaryPart
    end
    for _, part in pairs(model:GetChildren()) do
        if part:IsA("BasePart") then
            return part
        end
    end
    return nil
end

local function teleportToNearest(itemNames)
    local closestItem, closestDist
    for _, item in pairs(itemFolder:GetChildren()) do
        if table.find(itemNames, item.Name) then
            local part = getModelPart(item)
            if part then
                local dist = (HRP.Position - part.Position).Magnitude
                if not closestDist or dist < closestDist then
                    closestDist = dist
                    closestItem = part
                end
            end
        end
    end
    if closestItem then
        HRP.CFrame = closestItem.CFrame * CFrame.new(0, 3, 0)
        dragItem(closestItem)
    end
end

function dragItem(itemPart)
    if not itemPart then return end
    local conn
    conn = RunService.Heartbeat:Connect(function()
        if itemPart and itemPart.Parent then
            itemPart.CFrame = HRP.CFrame * CFrame.new(0, 0, -5)
        else
            conn:Disconnect()
        end
    end)
    task.wait(2)
    if conn then conn:Disconnect() end
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

local characterFolder = workspace:WaitForChild("Characters")

-- Helper to find main part of model
local function getMainPart(model)
    if model.PrimaryPart then
        return model.PrimaryPart
    end
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            return part
        end
    end
    return nil
end

-- Teleport + stack mobs at player
local function teleportCharacter(characterName)
    local stackOffsetY = 3
    local count = 0

    for _, model in ipairs(characterFolder:GetChildren()) do
        if model.Name == characterName then
            local mainPart = getMainPart(model)
            if mainPart and rootPart then
                local targetCFrame = rootPart.CFrame + Vector3.new(0, count * stackOffsetY, 0)
                if model.PrimaryPart then
                    model:SetPrimaryPartCFrame(targetCFrame)
                else
                    mainPart.CFrame = targetCFrame
                end
                count = count + 1
            else
                warn("No main part found for character:", model:GetFullName())
            end
        end
    end
end

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local player = Players.LocalPlayer

-- Supported tools and their damage IDs
local toolsDamageIDs = {
    ["Old Axe"] = "1_8982038982",
    ["Good Axe"] = "112_8982038982",
    ["Strong Axe"] = "116_8982038982",
    ["Chainsaw"] = "647_8992824875",
    ["Spear"] = "196_8999010016"
}

-- Variables
local killAuraActive = false
local radius = 200
local loopTask

-- Helper: find any supported tool
local function getAnyToolWithDamageID()
    for toolName, damageID in pairs(toolsDamageIDs) do
        local tool = player.Inventory:FindFirstChild(toolName)
        if tool then
            return tool, damageID
        end
    end
    return nil, nil
end

-- Equip & Unequip
local function equipTool(tool)
    if tool then
        RemoteEvents.EquipItemHandle:FireServer("FireAllClients", tool)
    end
end

local function unequipTool(tool)
    if tool then
        RemoteEvents.UnequipItemHandle:FireServer("FireAllClients", tool)
    end
end

-- KillAura function
local function killaura(state)
    killAuraActive = state

    if killAuraActive then
        -- Start loop
        loopTask = task.spawn(function()
            local lastEquipTime = 0
            while killAuraActive do
                local character = player.Character or player.CharacterAdded:Wait()
                local hrp = character:FindFirstChild("HumanoidRootPart")

                if hrp then
                    local tool, damageID = getAnyToolWithDamageID()
                    if tool and damageID then
                        -- Equip & unequip continuously every 0.8 seconds
                        if tick() - lastEquipTime >= 0.8 then
                            equipTool(tool)
                            task.wait(0.4) -- half interval before unequip
                            unequipTool(tool)
                            lastEquipTime = tick()
                        end

                        -- KillAura logic
                        for _, mob in ipairs(Workspace.Characters:GetChildren()) do
                            if mob:IsA("Model") then
                                local part = mob:FindFirstChildWhichIsA("BasePart")
                                if part and (part.Position - hrp.Position).Magnitude <= radius then
                                    pcall(function()
                                        RemoteEvents.ToolDamageObject:InvokeServer(
                                            mob,
                                            tool,
                                            damageID,
                                            CFrame.new(part.Position)
                                        )
                                    end)
                                end
                            end
                        end
                    end
                end

                task.wait(0.1)
            end

            -- Cleanup
            local tool, _ = getAnyToolWithDamageID()
            unequipTool(tool)
        end)
    else
        -- Stop loop
        if loopTask then
            task.cancel(loopTask)
            loopTask = nil
        end
    end
end

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Function to display a temporary radius circle around feet
local function radiusCircle(value)
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    -- Create the circle
    local circle = Instance.new("Part")
    circle.Anchored = true
    circle.CanCollide = false
    circle.Material = Enum.Material.Neon
    circle.Color = Color3.fromRGB(255, 0, 0)
    circle.Transparency = 0.5
    circle.Shape = Enum.PartType.Cylinder
    circle.Size = Vector3.new(value * 2, 0.2, value * 2) -- X,Z = radius*2, Y = thickness
    circle.Parent = workspace

    -- Flat on ground
    circle.Orientation = Vector3.new(0, 0, 0)

    local startTime = tick()
    local conn
    conn = RunService.RenderStepped:Connect(function()
        if hrp and hrp.Parent then
            circle.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - (hrp.Size.Y / 2), hrp.Position.Z)
            -- Fade out
            local elapsed = tick() - startTime
            if elapsed <= 2 then
                circle.Transparency = 0.5 + (elapsed / 2) * 0.5
            else
                conn:Disconnect()
                circle:Destroy()
            end
        end
    end)
end

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function radiusCircle(value)
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local circle = Instance.new("Part")
    circle.Anchored = true
    circle.CanCollide = false
    circle.Material = Enum.Material.Neon
    circle.Color = Color3.fromRGB(255, 0, 0)
    circle.Transparency = 0.5
    circle.Shape = Enum.PartType.Cylinder
    circle.Size = Vector3.new(treeAuraDisplayRadius * 2, 0.2, treeAuraDisplayRadius * 2) -- <-- use variable here
    circle.Parent = workspace

    circle.Orientation = Vector3.new(0, 0, 0)

    local startTime = tick()
    local conn
    conn = RunService.RenderStepped:Connect(function()
        if hrp and hrp.Parent then
            circle.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - (hrp.Size.Y / 2), hrp.Position.Z)
            local elapsed = tick() - startTime
            if elapsed <= 2 then
                circle.Transparency = 0.5 + (elapsed / 2) * 0.5
            else
                conn:Disconnect()
                circle:Destroy()
            end
        end
    end)
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function jumppowerslider(value)
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.JumpPower = value
        end
    end
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Function to set speed multiplier
local function speedmulti(value)
    local character = player.Character
    if character then
        local humanoid = character:FindFirstChild("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = value
        end
    end
end

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local player = Players.LocalPlayer

local treeToolsDamageIDs = {
    ["Old Axe"] = "1_8982038982",
    ["Good Axe"] = "112_8982038982",
    ["Strong Axe"] = "116_8982038982",
    ["Chainsaw"] = "647_8992824875"
}

local TreeAuraActive = false
local treeAuraRadius = 200
local treeAuraLoopTask

local function getAnyTreeTool()
    for toolName, damageID in pairs(treeToolsDamageIDs) do
        local tool = player.Inventory:FindFirstChild(toolName)
        if tool then
            return tool, damageID
        end
    end
    return nil, nil
end

local function equipTreeTool(tool)
    if tool then
        RemoteEvents.EquipItemHandle:FireServer("FireAllClients", tool)
    end
end

local function unequipTreeTool(tool)
    if tool then
        RemoteEvents.UnequipItemHandle:FireServer("FireAllClients", tool)
    end
end

local function TreeAura(state)
    TreeAuraActive = state

    if TreeAuraActive then
        treeAuraLoopTask = task.spawn(function()
            local lastEquipTime = 0
            while TreeAuraActive do
                local character = player.Character or player.CharacterAdded:Wait()
                local hrp = character:FindFirstChild("HumanoidRootPart")

                if hrp then
                    local tool, damageID = getAnyTreeTool()
                    if tool and damageID then
                        if tick() - lastEquipTime >= 0.8 then
                            equipTreeTool(tool)
                            task.wait(0.4)
                            unequipTreeTool(tool)
                            lastEquipTime = tick()
                        end

                        for _, trunk in ipairs(Workspace:GetDescendants()) do
                            if trunk.Name == "Trunk" and trunk.Parent and trunk.Parent.Name == "Small Tree" then
                                local part = trunk:FindFirstChildWhichIsA("BasePart")
                                if part and (part.Position - hrp.Position).Magnitude <= treeAuraRadius then
                                    pcall(function()
                                        RemoteEvents.ToolDamageObject:InvokeServer(
                                            trunk,
                                            tool,
                                            damageID,
                                            CFrame.new(part.Position)
                                        )
                                    end)
                                end
                            end
                        end
                    end
                end

                task.wait(0.1)
            end

            local tool, _ = getAnyTreeTool()
            unequipTreeTool(tool)
        end)
    else
        if treeAuraLoopTask then
            task.cancel(treeAuraLoopTask)
            treeAuraLoopTask = nil
        end
    end
end










    














Window:Tag({
    Title = "BETA",
    Color = Color3.fromHex("#30ff6a"),
    Radius = 7, -- from 0 to 13
})
local Tab = Window:Tab({
    Title = "Enemy Cleaning",
    Icon = "brush-cleaning",
    Locked = false,
})
local Toggle = Tab:Toggle({
    Title = "Tree Aura",
    Desc = "Automatically chops nearby trees",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        AutoTreeFarmEnabled = state
    end
})
local Slider = Tab:Slider({
    Title = "Tree Aura Radius",
    Step = 1,
    Value = {
        Min = 20,
        Max = 500,
        Default = 100,
    },
    Callback = function(value)
        treeAuraRadius = value          
        treeAuraDisplayRadius = value   
    end
})
local Toggle = Tab:Toggle({
    Title = "Kill Aura",
    Desc = "Kills everyone who is near",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state)
        killaura(state)
    end
})
local Slider = Tab:Slider({
    Title = "Kill Aura Radius",
    Step = 1,
    Value = {
        Min = 50,   -- minimum radius
        Max = 500,  -- maximum radius
        Default = 200,
    },
    Callback = function(value)
        -- Update the Kill Aura radius and show circle
        radiusCircle(value)
    end
})
local Tab = Window:Tab({
    Title = "Bring Stuffs",
    Icon = "arrow-big-up-dash",
    Locked = false,
})
local Section = Tab:Section({ 
    Title = "Stuffs Without anticheat",
    TextXAlignment = "Left",
    TextSize = 17,
})
local Dropdown = Tab:Dropdown({
    Title = "Bring Items To",
    Values = {"Campfire", "Workbench", "player"},
    Value = "player",
    Callback = function(option)
        LogDropType = option      
        _G.BringTargetPositionFunc = Positions[option]
    end
})
local Button = Tab:Button({
    Title = "Stop All Bringing",
    Desc = "Stops all active Bring loops",
    Locked = false,
    Callback = function()
        for k, v in pairs(_G) do
            if typeof(v) == "boolean" and k:sub(1,5) == "Bring" then
                _G[k] = false
            end
        end
    end
})
local Button = Tab:Button({
    Title = "Bring All Revolver",
    Desc = "Automatically brings all Revolvers",
    Locked = false,
    Callback = function()
        _G.BringRevolver = true
        BringLoop({"Revolver"}, itemFolder, "Revolver", "BringRevolver")
    end
})
local Button = Tab:Button({
    Title = "Bring All Medkit",
    Desc = "Automatically brings all Medkits",
    Locked = false,
    Callback = function()
        _G.BringMedkit = true
        BringLoop({"Medkit"}, itemFolder, "Medkit", "BringMedkit")
    end
})

local Button = Tab:Button({
    Title = "Bring All Alien Chest",
    Desc = "Automatically brings all Alien Chests",
    Locked = false,
    Callback = function()
        _G.BringAlienChest = true
        BringLoop({"Alien Chest"}, itemFolder, "Alien Chest", "BringAlienChest")
    end
})

local Button = Tab:Button({
    Title = "Bring All Berry",
    Desc = "Automatically brings all Berries",
    Locked = false,
    Callback = function()
        _G.BringBerry = true
        BringLoop({"Berry"}, itemFolder, "Berry", "BringBerry")
    end
})

local Button = Tab:Button({
    Title = "Bring All Bolt",
    Desc = "Automatically brings all Bolts",
    Locked = false,
    Callback = function()
        _G.BringBolt = true
        BringLoop({"Bolt"}, itemFolder, "Bolt", "BringBolt")
    end
})
local Button = Tab:Button({
    Title = "Bring All Broken Fan",
    Desc = "Automatically brings all Broken Fans",
    Locked = false,
    Callback = function()
        _G.BringBrokenFan = true
        BringLoop({"Broken Fan"}, itemFolder, "Broken Fan", "BringBrokenFan")
    end
})
local Button = Tab:Button({
    Title = "Bring All Carrot",
    Desc = "Automatically brings all Carrots",
    Locked = false,
    Callback = function()
        _G.BringCarrot = true
        BringLoop({"Carrot"}, itemFolder, "Carrot", "BringCarrot")
    end
})
local Button = Tab:Button({
    Title = "Bring All Coal",
    Desc = "Automatically brings all Coals",
    Locked = false,
    Callback = function()
        _G.BringCoal = true
        BringLoop({"Coal"}, itemFolder, "Coal", "BringCoal")
    end
})
local Button = Tab:Button({
    Title = "Bring All Coin Stack",
    Desc = "Automatically brings all Coin Stacks",
    Locked = false,
    Callback = function()
        _G.BringCoinStack = true
        BringLoop({"Coin Stack"}, itemFolder, "Coin Stack", "BringCoinStack")
    end
})
local Button = Tab:Button({
    Title = "Bring All Hologram Emitter",
    Desc = "Automatically brings all Hologram Emitters",
    Locked = false,
    Callback = function()
        _G.BringHologramEmitter = true
        BringLoop({"Hologram Emitter"}, itemFolder, "Hologram Emitter", "BringHologramEmitter")
    end
})
local Button = Tab:Button({
    Title = "Bring All Item Chest",
    Desc = "Automatically brings all Item Chests",
    Locked = false,
    Callback = function()
        _G.BringItemChest = true
        BringLoop({"Item Chest"}, itemFolder, "Item Chest", "BringItemChest")
    end
})
local Button = Tab:Button({
    Title = "Bring All Laser Fence Blueprint",
    Desc = "Automatically brings all Laser Fence Blueprints",
    Locked = false,
    Callback = function()
        _G.BringLaserFenceBlueprint = true
        BringLoop({"Laser Fence Blueprint"}, itemFolder, "Laser Fence Blueprint", "BringLaserFenceBlueprint")
    end
})
local Section = Tab:Section({ 
    Title = "Stuffs With anticheat [beta]",
    TextXAlignment = "Left",
    TextSize = 17, -- Default Size
})
local Dropdown = Tab:Dropdown({
    Title = "Select Sack Type",
    Values = {"Old Sack", "Good Sack", "Auto"},
    Value = "Auto",
    Callback = function(option)
        LogBagType = option
    end
})
local Button = Tab:Button({
    Title = "Bring All Log",
    Desc = "Automatically brings all Logs",
    Locked = false,
    Callback = function()
        getClosestLog()
    end
})
local Section = Tab:Section({ 
    Title = "Stuffs Without anticheat",
    TextXAlignment = "Left",
    TextSize = 17, -- Default Size
})
local Button = Tab:Button({
    Title = "Bring All Old Flashlight",
    Desc = "Automatically brings all Old Flashlights",
    Locked = false,
    Callback = function()
        _G.BringOldFlashlight = true
        BringLoop({"Old Flashlight"}, itemFolder, "Old Flashlight", "BringOldFlashlight")
    end
})
local Button = Tab:Button({
    Title = "Bring All Old Radio",
    Desc = "Automatically brings all Old Radios",
    Locked = false,
    Callback = function()
        _G.BringOldRadio = true
        BringLoop({"Old Radio"}, itemFolder, "Old Radio", "BringOldRadio")
    end
})
local Button = Tab:Button({
    Title = "Bring All Sheet Metal",
    Desc = "Automatically brings all Sheet Metals",
    Locked = false,
    Callback = function()
        _G.BringSheetMetal = true
        BringLoop({"Sheet Metal"}, itemFolder, "Sheet Metal", "BringSheetMetal")
    end
})
local Button = Tab:Button({
    Title = "Bring All Bandage",
    Desc = "Automatically brings all Bandages",
    Locked = false,
    Callback = function()
        _G.BringBandage = true
        BringLoop({"Bandage"}, itemFolder, "Bandage", "BringBandage")
    end
})
local Button = Tab:Button({
    Title = "Bring All Rifle",
    Desc = "Automatically brings all Rifles",
    Locked = false,
    Callback = function()
        _G.BringRifle = true
        BringLoop({"Rifle"}, itemFolder, "Rifle", "BringRifle")
    end
})
local Button = Tab:Button({
    Title = "Bring All Cake",
    Desc = "Automatically brings all Cakes",
    Locked = false,
    Callback = function()
        _G.BringCake = true
        BringLoop({"Cake"}, itemFolder, "Cake", "BringCake")
    end
})
local Button = Tab:Button({
    Title = "Bring All Morsel",
    Desc = "Automatically brings all Morsels",
    Locked = false,
    Callback = function()
        _G.BringMorsel = true
        BringLoop({"Morsel"}, itemFolder, "Morsel", "BringMorsel")
    end
})
local Button = Tab:Button({
    Title = "Bring All Meat",
    Desc = "Automatically brings all Meats",
    Locked = false,
    Callback = function()
        _G.BringMeat = true
        BringLoop({"Meat"}, itemFolder, "Meat", "BringMeat")
    end
})
local Button = Tab:Button({
    Title = "Bring All Sandwich",
    Desc = "Automatically brings all Sandwiches",
    Locked = false,
    Callback = function()
        _G.BringSandwich = true
        BringLoop({"Sandwich"}, itemFolder, "Sandwich", "BringSandwich")
    end
})
local Button = Tab:Button({
    Title = "Bring All Leather Body",
    Desc = "Automatically brings all Leather Bodies",
    Locked = false,
    Callback = function()
        _G.BringLeatherBody = true
        BringLoop({"Leather Body"}, itemFolder, "Leather Body", "BringLeatherBody")
    end
})
local Button = Tab:Button({
    Title = "Bring All Iron Body",
    Desc = "Automatically brings all Iron Bodies",
    Locked = false,
    Callback = function()
        _G.BringIronBody = true
        BringLoop({"Iron Body"}, itemFolder, "Iron Body", "BringIronBody")
    end
})
local Section = Tab:Section({ 
    Title = "Characters",
    TextXAlignment = "Left",
    TextSize = 17, -- Default Size
})

local Button = Tab:Button({
    Title = "Bring Alpha Wolf",
    Desc = "Brings all Alpha Wolves to you",
    Callback = function()
        teleportCharacter("Alpha Wolf")
    end
})

local Button = Tab:Button({
    Title = "Bring Bear",
    Desc = "Brings all Bears to you",
    Callback = function()
        teleportCharacter("Bear")
    end
})

local Button = Tab:Button({
    Title = "Bring Lost Child",
    Desc = "Brings all Lost Children",
    Callback = function()
        teleportCharacter("Lost Child")
    end
})

local Button = Tab:Button({
    Title = "Bring Lost Child2",
    Desc = "Brings Lost Child2",
    Callback = function()
        teleportCharacter("Lost Child2")
    end
})

local Button = Tab:Button({
    Title = "Bring Lost Child3",
    Desc = "Brings Lost Child3",
    Callback = function()
        teleportCharacter("Lost Child3")
    end
})

local Button = Tab:Button({
    Title = "Bring Lost Child4",
    Desc = "Brings Lost Child4",
    Callback = function()
        teleportCharacter("Lost Child4")
    end
})

local Button = Tab:Button({
    Title = "Bring Wolf",
    Desc = "Brings all Wolves to you",
    Callback = function()
        teleportCharacter("Wolf")
    end
})

local Button = Tab:Button({
    Title = "Bring Bunny",
    Desc = "Brings all Bunnies to you",
    Callback = function()
        teleportCharacter("Bunny")
    end
})

local Button = Tab:Button({
    Title = "Bring Cultist",
    Desc = "Brings all Cultists to you",
    Callback = function()
        teleportCharacter("Cultist")
    end
})

local Button = Tab:Button({
    Title = "Bring Alien",
    Desc = "Brings all Aliens to you",
    Callback = function()
        teleportCharacter("Alien")
    end
})
local Tab = Window:Tab({
    Title = "Visuals",
    Icon = "eye",
    Locked = false,
})
local Paragraph = Tab:Paragraph({
    Title = "Important",
    Desc = "Extremley laggy",
    Color = "Red",
    Image = "",
    ImageSize = 0,
    Thumbnail = "",
    ThumbnailSize = 6,
    Locked = false,
})
local Toggle = Tab:Toggle({
    Title = "Esp Items",
    Desc = "Items Esp",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        ToggleEspItems(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "Esp Enemy",
    Desc = "Enemy Esp",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        EnemyEsp(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "Children esp",
    Desc = "Children Esp",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        ChildrensEsp(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "Pelt Trader Esp",
    Desc = "Pelt Trader Esp",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        PeltTraderEsp(state)
    end
})
local Tab = Window:Tab({
    Title = "Telepot",
    Icon = "swords",
    Locked = false,
})
local Button = Tab:Button({
    Title = "Teleport to Nearest Food",
    Desc = "Teleports you to the closest food item",
    Locked = false,
    Callback = function()
        teleportToNearest({"Cake","Carrot","Morsel","Meat","Sandwich"})
    end
})

local Button = Tab:Button({
    Title = "Teleport to Nearest Body",
    Desc = "Teleports you to the closest body item",
    Locked = false,
    Callback = function()
        teleportToNearest({"Leather Body","Iron Body"})
    end
})
local Button = Tab:Button({
    Title = "Teleport to Nearest Bandage",
    Desc = "Teleports you to the closest bandage",
    Locked = false,
    Callback = function()
        teleportToNearest({"Bandage"})
    end
})
local Button = Tab:Button({
    Title = "Teleport to Nearest Medkit",
    Desc = "Teleports you to the closest medkit",
    Locked = false,
    Callback = function()
        teleportToNearest({"MedKit"})
    end
})

local Button = Tab:Button({
    Title = "Teleport to Nearest Coin",
    Desc = "Teleports you to the closest coin stack",
    Locked = false,
    Callback = function()
        teleportToNearest({"Coin Stack"})
    end
})
local Tab = Window:Tab({
    Title = "Automation",
    Icon = "laugh",
    Locked = false,
})
local Toggle = Tab:Toggle({
    Title = "Always Feed Campfire",
    Desc = "Keeps feeding selected items to the campfire",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state)
        alwaysFeedRunning = state
        coroutine.wrap(function()
            while alwaysFeedRunning do
                for itemName, enabled in pairs(alwaysFeedEnabledItems) do
                    if enabled then
                        for _, item in ipairs(itemsFolder:GetChildren()) do
                            if item.Name == itemName then
                                moveItemToPos(item, campfireDropPos)
                            end
                        end
                    end
                end
                task.wait(2)
            end
        end)()
    end
})

local Toggle = Tab:Toggle({
    Title = "HP-Based Feeding Campfire",
    Desc = "Feeds campfire when its health is low",
    Icon = "heart",
    Type = "Checkbox",
    Default = false,
    Callback = function(state)
        hpFeedRunning = state
        coroutine.wrap(function()
            local campfire = Workspace:WaitForChild("Map"):WaitForChild("Campground"):WaitForChild("MainFire")
            local fillFrame = campfire.Center.BillboardGui.Frame.Background.Fill
            while hpFeedRunning do
                local healthPercent = fillFrame.Size.X.Scale
                if healthPercent < 0.7 then
                    repeat
                        for itemName, enabled in pairs(autoFuelEnabledItems) do
                            if enabled then
                                for _, item in ipairs(itemsFolder:GetChildren()) do
                                    if item.Name == itemName then
                                        moveItemToPos(item, campfireDropPos)
                                    end
                                end
                            end
                        end
                        task.wait(0.5)
                        healthPercent = fillFrame.Size.X.Scale
                    until healthPercent >= 1 or not hpFeedRunning
                end
                task.wait(2)
            end
        end)()
    end
})
local Tab = Window:Tab({
    Title = "Skins",
    Icon = "shirt",
    Locked = false,
})
local Toggle = Tab:Toggle({
    Title = "Sunjin woo skin",
    Desc = "all char",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        CustomCharacter(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "Yuta outfit skin",
    Desc = "all char (cred to soul)",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        YutaIsActivated(state)
    end
})
local Tab = Window:Tab({
    Title = "Settings",
    Icon = "settings",
    Locked = false,
})
local Toggle = Tab:Toggle({
    Title = "Fly go to heaven",
    Desc = "yeah you can fly",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        MobileFly(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "No clip",
    Desc = "You can go through walls",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state)
        SetNoclip(state)
    end
})

local Slider = Tab:Slider({
    Title = "JumpPower slider",
    Step = 2,
    Value = {
        Min = 1,
        Max = 600,
        Default = 50,
    },
    Callback = function(value)
        jumppowerslider(value)
    end
})
local Slider = Tab:Slider({
    Title = "sprinting speed",
    Step = 1,
    Value = {
        Min = 1,
        Max = 10,
        Default = 2,
    },
    Callback = function(value)
        speedmulti(value)
    end
})
local Toggle = Tab:Toggle({
    Title = "Infinite Jump",
    Desc = "You can just jump forever",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        InfiniteJump(state)
    end
})
local Toggle = Tab:Toggle({
    Title = "Auto stronghold [beta]",
    Desc = "You need to on killaura for this to work",
    Icon = "check",
    Type = "Checkbox",
    Default = false,
    Callback = function(state) 
        AutoStrongholdFarm(state)
    end
})
local Tab = Window:Tab({
    Title = "Credits",
    Icon = "github",
    Locked = false,
})
local Button = Tab:Button({
    Title = "Kiro",
    Desc = "basically did everything",
    Locked = false,
    Callback = function()
        print("Owner")
    end
})

















print("Loading Finished!")




--Easter egg
print("Easter Egg is here")

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local resetTimes = {}

player.CharacterAdded:Connect(function()
    local now = tick()
    table.insert(resetTimes, now)

    -- Remove resets older than 45 seconds
    for i = #resetTimes, 1, -1 do
        if now - resetTimes[i] > 45 then
            table.remove(resetTimes, i)
        end
    end

    -- If 5 or more resets within 45 seconds
    if #resetTimes >= 5 then
        pcall(function()
            StarterGui:SetCore("SendNotification", {
                Title = "Ouch!!!",
                Text = "Balls hurt",
                Duration = 2
            })
        end)

        resetTimes = {} -- Reset counter after message
    end
end)