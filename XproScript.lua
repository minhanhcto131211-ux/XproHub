local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Settings = {
AimlockEnabled = false,
SilentAim = false,
ESPEnabled = false,
ESPLoading = false,
AimPart = "Head",
FOVRadius = 120,
FOVVisible = true,
Smoothness = 1,
WallCheck = true,
InfiniteJump = false,
FlyEnabled = false,
FlySpeed = 60,
MinecraftFOV = false,
OriginalFOV = Camera.FieldOfView,
GodAim = false,
GodAimRange = 150,
ThirdPersonForced = false,
DashCooldown = false,
BoostFPS = false,
TrailsEnabled = false,
}

local FOVCircle = nil
local drawingSuccess, _ = pcall(function()
FOVCircle = Drawing.new("Circle")
FOVCircle.Color = Color3.fromRGB(0, 255, 127)
FOVCircle.Thickness = 1.5
FOVCircle.NumSides = 64
FOVCircle.Radius = Settings.FOVRadius
FOVCircle.Filled = false
FOVCircle.Visible = Settings.FOVVisible
FOVCircle.Transparency = 0.75
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XProHub"
ScreenGui.ResetOnSpawn = false

pcall(function()
ScreenGui.Parent = CoreGui
end)
if not ScreenGui.Parent then
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local ToggleUIMobile = Instance.new("ImageButton")
ToggleUIMobile.Size = UDim2.new(0, 45, 0, 45)
ToggleUIMobile.Position = UDim2.new(0, 10, 0, 10)
ToggleUIMobile.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ToggleUIMobile.Image = "rbxassetid://6031280882" 
ToggleUIMobile.Parent = ScreenGui
local ToggleUICorner = Instance.new("UICorner")
ToggleUICorner.CornerRadius = UDim.new(0, 10)
ToggleUICorner.Parent = ToggleUIMobile

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 280, 0, 400) 
MainFrame.Position = UDim2.new(0.5, -140, 0.4, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

ToggleUIMobile.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 45)
TitleLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleLabel.Text = "    X-PRO   "
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.SourceSansBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = MainFrame
local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleLabel

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, 0, 1, -45)
ScrollFrame.Position = UDim2.new(0, 0, 0, 45)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1000)
ScrollFrame.Parent = MainFrame

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Parent = ScrollFrame
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder
ContentLayout.Padding = UDim.new(0, 6) 

local function createSlider(text, layoutOrder, min, max, default, callback)
local Container = Instance.new("Frame")
Container.Size = UDim2.new(0.9, 0, 0, 42)
Container.BackgroundTransparency = 1
Container.LayoutOrder = layoutOrder
Container.Parent = ScrollFrame

local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(1, 0, 0.4, 0)
Label.BackgroundTransparency = 1
Label.Text = text .. ": " .. default
Label.TextColor3 = Color3.fromRGB(200, 200, 200)
Label.TextSize = 12
Label.Font = Enum.Font.SourceSansSemibold
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.Parent = Container

local SliderBack = Instance.new("Frame")
SliderBack.Size = UDim2.new(1, 0, 0.35, 0)
SliderBack.Position = UDim2.new(0, 0, 0.6, 0)
SliderBack.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
SliderBack.Parent = Container

local BackCorner = Instance.new("UICorner")
BackCorner.CornerRadius = UDim.new(0, 4)
BackCorner.Parent = SliderBack

local SliderFill = Instance.new("Frame")
local percent = (default - min) / (max - min)
SliderFill.Size = UDim2.new(percent, 0, 1, 0)
SliderFill.BackgroundColor3 = Color3.fromRGB(0, 255, 127)
SliderFill.Parent = SliderBack

local FillCorner = Instance.new("UICorner")
FillCorner.CornerRadius = UDim.new(0, 4)
FillCorner.Parent = SliderFill

local Trigger = Instance.new("TextButton")
Trigger.Size = UDim2.new(1, 0, 1, 0)
Trigger.BackgroundTransparency = 1
Trigger.Text = ""
Trigger.Parent = SliderBack

local dragging = false
Trigger.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end)

RunService.RenderStepped:Connect(function()
    if dragging then
        local mousePos = UserInputService:GetMouseLocation().X
        local sliderPos = SliderBack.AbsolutePosition.X
        local sliderSize = SliderBack.AbsoluteSize.X
        local newPercent = math.clamp((mousePos - sliderPos) / sliderSize, 0, 1)
        local value = math.floor(min + (max - min) * newPercent)
        SliderFill.Size = UDim2.new(newPercent, 0, 1, 0)
        Label.Text = text .. ": " .. value
        callback(value)
    end
end)
return Container
end

local function createToggle(text, layoutOrder, default, callback)
local Container = Instance.new("Frame")
Container.Size = UDim2.new(0.9, 0, 0, 40)
Container.BackgroundTransparency = 1
Container.LayoutOrder = layoutOrder
Container.Parent = ScrollFrame

local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(0.7, 0, 1, 0)
Label.BackgroundTransparency = 1
Label.Text = text
Label.TextColor3 = Color3.fromRGB(200, 200, 200)
Label.TextSize = 13
Label.Font = Enum.Font.SourceSansSemibold
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.Parent = Container

local Button = Instance.new("TextButton")
Button.Size = UDim2.new(0.25, 0, 0.7, 0)
Button.Position = UDim2.new(0.75, 0, 0.15, 0)
Button.BackgroundColor3 = default and Color3.fromRGB(0, 255, 127) or Color3.fromRGB(255, 75, 75)
Button.Text = default and "ON" or "OFF"
Button.TextColor3 = Color3.fromRGB(255, 255, 255)
Button.Font = Enum.Font.SourceSansBold
Button.TextSize = 11
Button.Parent = Container

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = Button

local state = default
Button.MouseButton1Click:Connect(function()
    state = not state
    Button.Text = state and "ON" or "OFF"
    TweenService:Create(Button, TweenInfo.new(0.2), {
        BackgroundColor3 = state and Color3.fromRGB(0, 255, 127) or Color3.fromRGB(255, 75, 75)
    }):Play()
    callback(state)
end)

return Button
end

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 10)
Padding.PaddingLeft = UDim.new(0, 15)
Padding.PaddingRight = UDim.new(0, 15)
Padding.Parent = ScrollFrame

local function isPlayerVisible(targetPart, targetCharacter)
if not Settings.WallCheck then return true end
local origin = Camera.CFrame.Position
local destination = targetPart.Position
local direction = destination - origin
local raycastParams = RaycastParams.new()
raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, targetCharacter, Camera}
raycastParams.FilterType = Enum.RaycastFilterType.Exclude
raycastParams.IgnoreWater = true
local raycastResult = Workspace:Raycast(origin, direction, raycastParams)
return raycastResult == nil
end

local function getClosestPlayerInFOV()
local target = nil
local shortestDistance = math.huge
local mouseLocation = UserInputService:GetMouseLocation()

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and player.Character then
        local character = player.Character
        local targetPart = character:FindFirstChild(Settings.AimPart)
        local humanoid = character:FindFirstChildOfClass("Humanoid")

        if targetPart and humanoid and humanoid.Health > 0 then
            local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)

            if onScreen then
                local distanceToMouse = (Vector2.new(screenPos.X, screenPos.Y) - mouseLocation).Magnitude
                if distanceToMouse <= Settings.FOVRadius and distanceToMouse < shortestDistance then
                    if isPlayerVisible(targetPart, character) then
                        shortestDistance = distanceToMouse
                        target = targetPart
                    end
                end
            end
        end
    end
end
return target
end

RunService.RenderStepped:Connect(function()
if drawingSuccess and FOVCircle then
FOVCircle.Visible = Settings.FOVVisible and Settings.AimlockEnabled
FOVCircle.Radius = Settings.FOVRadius
FOVCircle.Position = UserInputService:GetMouseLocation()
end
end)

local currentTarget = nil

RunService.RenderStepped:Connect(function()
if Settings.AimlockEnabled then
    currentTarget = getClosestPlayerInFOV()
    if currentTarget then
        local targetCFrame = CFrame.new(Camera.CFrame.Position, currentTarget.Position)
        local smooth = Settings.SilentAim and 0.3 or Settings.Smoothness
        Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, smooth)
    end
else
    currentTarget = nil
end
end)

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "XPro_ESP_Folder"
ESPFolder.Parent = Workspace

local ESP_Cache = {}

local function createESP(player)
    if player == LocalPlayer then return end
    
    local espData = {
        Tracer = Drawing.new("Line"),
        Box = Drawing.new("Square"),
        Name = Drawing.new("Text"),
        HealthBar = Drawing.new("Line"),
        HealthOutline = Drawing.new("Line"),
        Dots = {},
        Highlight = Instance.new("Highlight")
    }
    
    espData.Tracer.Visible = false
    espData.Tracer.Color = Color3.fromRGB(0, 255, 127)
    espData.Tracer.Thickness = 1.5
    espData.Tracer.Transparency = 0.8
    
    espData.Box.Visible = false
    espData.Box.Color = Color3.fromRGB(255, 50, 50)
    espData.Box.Thickness = 2
    espData.Box.Filled = false
    
    espData.Name.Visible = false
    espData.Name.Color = Color3.fromRGB(255, 255, 255)
    espData.Name.Size = 16
    espData.Name.Center = true
    espData.Name.Outline = true
    
    espData.HealthOutline.Visible = false
    espData.HealthOutline.Color = Color3.fromRGB(0, 0, 0)
    espData.HealthOutline.Thickness = 4
    
    espData.HealthBar.Visible = false
    espData.HealthBar.Color = Color3.fromRGB(0, 255, 0)
    espData.HealthBar.Thickness = 2
    
    espData.Highlight.FillColor = Color3.fromRGB(255, 0, 0)
    espData.Highlight.FillTransparency = 0.5
    espData.Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    espData.Highlight.OutlineTransparency = 0
    espData.Highlight.Parent = ESPFolder
    
    local partsToDot = {"Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "LeftHand", "RightHand", "LeftFoot", "RightFoot", "UpperTorso"}
    for _, partName in ipairs(partsToDot) do
        local dot = Drawing.new("Circle")
        dot.Visible = false
        dot.Color = Color3.fromRGB(255, 0, 0)
        dot.Filled = true
        dot.Radius = 3
        espData.Dots[partName] = dot
    end
    
    ESP_Cache[player] = espData
end

local function removeESP(player)
    if ESP_Cache[player] then
        for k, v in pairs(ESP_Cache[player]) do
            if type(v) == "table" then
                for _, dot in pairs(v) do dot:Remove() end
            else
                if v.Remove then v:Remove() end
                if v.Destroy then v:Destroy() end
            end
        end
        ESP_Cache[player] = nil
    end
end

for _, player in ipairs(Players:GetPlayers()) do
    createESP(player)
end
Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)

RunService.RenderStepped:Connect(function()
    for player, esp in pairs(ESP_Cache) do
        if Settings.ESPEnabled and player.Character and player.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local char = player.Character
            local hrp = char.HumanoidRootPart
            local hum = char.Humanoid
            local head = char:FindFirstChild("Head")
            
            local vector, onScreen = Camera:WorldToViewportPoint(hrp.Position)
            local headVector = head and Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0)) or vector
            local legVector = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
            
            if onScreen then
                local boxHeight = math.abs(headVector.Y - legVector.Y)
                local boxWidth = boxHeight * 0.6
                
                esp.Box.Size = Vector2.new(boxWidth, boxHeight)
                esp.Box.Position = Vector2.new(vector.X - boxWidth / 2, headVector.Y)
                esp.Box.Visible = true
                
                esp.Tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                esp.Tracer.To = Vector2.new(vector.X, vector.Y)
                esp.Tracer.Visible = true
                
                esp.Name.Text = player.Name .. " [" .. math.floor(hum.Health) .. " HP]"
                esp.Name.Position = Vector2.new(vector.X, headVector.Y - 20)
                esp.Name.Visible = true
                
                local healthY = headVector.Y + boxHeight
                local healthHeight = (hum.Health / hum.MaxHealth) * boxHeight
                
                esp.HealthOutline.From = Vector2.new(vector.X - boxWidth / 2 - 5, headVector.Y)
                esp.HealthOutline.To = Vector2.new(vector.X - boxWidth / 2 - 5, headVector.Y + boxHeight)
                esp.HealthOutline.Visible = true
                
                esp.HealthBar.From = Vector2.new(vector.X - boxWidth / 2 - 5, healthY)
                esp.HealthBar.To = Vector2.new(vector.X - boxWidth / 2 - 5, healthY - healthHeight)
                esp.HealthBar.Color = Color3.fromRGB(255 - (hum.Health / hum.MaxHealth) * 255, (hum.Health / hum.MaxHealth) * 255, 0)
                esp.HealthBar.Visible = true
                
                esp.Highlight.Adornee = char
                
                for partName, dot in pairs(esp.Dots) do
                    local part = char:FindFirstChild(partName)
                    if part then
                        local pVector, pScreen = Camera:WorldToViewportPoint(part.Position)
                        if pScreen then
                            dot.Position = Vector2.new(pVector.X, pVector.Y)
                            dot.Visible = true
                        else
                            dot.Visible = false
                        end
                    else
                        dot.Visible = false
                    end
                end
                
            else
                esp.Box.Visible = false
                esp.Tracer.Visible = false
                esp.Name.Visible = false
                esp.HealthBar.Visible = false
                esp.HealthOutline.Visible = false
                esp.Highlight.Adornee = nil
                for _, dot in pairs(esp.Dots) do dot.Visible = false end
            end
        else
            esp.Box.Visible = false
            esp.Tracer.Visible = false
            esp.Name.Visible = false
            esp.HealthBar.Visible = false
            esp.HealthOutline.Visible = false
            esp.Highlight.Adornee = nil
            for _, dot in pairs(esp.Dots) do dot.Visible = false end
        end
    end
end)

createToggle("Aimlock", 2, Settings.AimlockEnabled, function(state)
Settings.AimlockEnabled = state
end)

createToggle("Silent Aim", 3, Settings.SilentAim, function(state)
Settings.SilentAim = state
end)

createToggle("ESP", 4, Settings.ESPEnabled, function(state)
Settings.ESPEnabled = state
end)

local TargetPartBtn = Instance.new("TextButton")
TargetPartBtn.Size = UDim2.new(0.9, 0, 0, 38)
TargetPartBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
TargetPartBtn.Text = "ĐIỂM NGẮM: " .. string.upper(Settings.AimPart)
TargetPartBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TargetPartBtn.Font = Enum.Font.SourceSansBold
TargetPartBtn.TextSize = 13
TargetPartBtn.LayoutOrder = 5
TargetPartBtn.Parent = ScrollFrame
local TargetPartCorner = Instance.new("UICorner")
TargetPartCorner.CornerRadius = UDim.new(0, 6)
TargetPartCorner.Parent = TargetPartBtn
TargetPartBtn.MouseButton1Click:Connect(function()
if Settings.AimPart == "Head" then
Settings.AimPart = "HumanoidRootPart"
TargetPartBtn.Text = "ĐIỂM NGẮM: THÂN NGƯỜI"
else
Settings.AimPart = "Head"
TargetPartBtn.Text = "ĐIỂM NGẮM: ĐẦU"
end
end)

createToggle("Bật Nhảy Vô Hạn (Inf Jump)", 6, Settings.InfiniteJump, function(state)
Settings.InfiniteJump = state
end)

UserInputService.JumpRequest:Connect(function()
if Settings.InfiniteJump then
local character = LocalPlayer.Character
if character then
local humanoid = character:FindFirstChildOfClass("Humanoid")
if humanoid then
humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
end
end
end
end)

local function startFly()
local character = LocalPlayer.Character
if not character or not character:FindFirstChild("HumanoidRootPart") then return end
local hrp = character.HumanoidRootPart

local oldBV = hrp:FindFirstChild("XPro_FlyVelocity")
local oldBG = hrp:FindFirstChild("XPro_FlyGyro")
if oldBV then oldBV:Destroy() end
if oldBG then oldBG:Destroy() end

local BodyGyro = Instance.new("BodyGyro")
BodyGyro.Name = "XPro_FlyGyro"
BodyGyro.P = 9e4
BodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
BodyGyro.cframe = hrp.CFrame
BodyGyro.Parent = hrp

local BodyVelocity = Instance.new("BodyVelocity")
BodyVelocity.Name = "XPro_FlyVelocity"
BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
BodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
BodyVelocity.Parent = hrp

task.spawn(function()
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    while Settings.FlyEnabled and character and hrp and humanoid and humanoid.Parent do
        RunService.RenderStepped:Wait()
        local camCFrame = Camera.CFrame
        local moveDirection = humanoid.MoveDirection
        local velocity = Vector3.new(0, 0, 0)
        
        if moveDirection.Magnitude > 0 then
            local lookVectors = camCFrame.LookVector * moveDirection.Z * -1
            local rightVectors = camCFrame.RightVector * moveDirection.X
            velocity = (lookVectors + rightVectors).Unit * Settings.FlySpeed 
        end
        
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            velocity = velocity + Vector3.new(0, Settings.FlySpeed, 0)
        elseif UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            velocity = velocity + Vector3.new(0, -Settings.FlySpeed, 0)
        end
        
        BodyVelocity.velocity = velocity
        BodyGyro.cframe = camCFrame
    end
    if BodyVelocity then BodyVelocity:Destroy() end
    if BodyGyro then BodyGyro:Destroy() end
end)
end

createToggle("Bật Chế Độ Bay (Fly)", 7, Settings.FlyEnabled, function(state)
Settings.FlyEnabled = state
if state then
startFly()
end
end)

createSlider("Tốc độ Bay", 8, 20, 250, Settings.FlySpeed, function(value)
Settings.FlySpeed = value
end)
createSlider("Tầm nhìn Camera (FOV)", 9, 70, 120, 70, function(value)
Camera.FieldOfView = value
end)
createSlider("Độ rộng Vòng Ngắm", 10, 50, 600, Settings.FOVRadius, function(value)
Settings.FOVRadius = value
end)

createToggle("Góc Nhìn Thứ 3", 11, Settings.ThirdPersonForced, function(state)
    Settings.ThirdPersonForced = state
    if state then
        LocalPlayer.CameraMaxZoomDistance = 128
        LocalPlayer.CameraMinZoomDistance = 10
    else
        LocalPlayer.CameraMinZoomDistance = 0.5
    end
end)

RunService.RenderStepped:Connect(function()
    if Settings.ThirdPersonForced then
        if (Camera.Focus.Position - Camera.CFrame.Position).Magnitude < 9 then
            Camera.CFrame = Camera.CFrame * CFrame.new(0, 0, 10)
        end
    end
end)

createToggle("God Aim", 12, Settings.GodAim, function(state)
    Settings.GodAim = state
end)

local lastShootTime = 0
RunService.Heartbeat:Connect(function()
    if Settings.GodAim and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(60), 0)
        
        local targetToShoot = nil
        local closestDist = Settings.GodAimRange
        
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
                local dist = (hrp.Position - p.Character.HumanoidRootPart.Position).Magnitude
                if dist < closestDist and isPlayerVisible(p.Character.HumanoidRootPart, p.Character) then
                    closestDist = dist
                    targetToShoot = p.Character.HumanoidRootPart
                end
            end
        end
        
        if targetToShoot and tick() - lastShootTime > 0.15 then
            lastShootTime = tick()
            local screenPoint, onScreen = Camera:WorldToViewportPoint(targetToShoot.Position)
            if onScreen then
                VirtualUser:Button1Down(Vector2.new(screenPoint.X, screenPoint.Y), Camera.CFrame)
                task.wait(0.05)
                VirtualUser:Button1Up(Vector2.new(screenPoint.X, screenPoint.Y), Camera.CFrame)
            end
        end
    end
end)

createToggle("Boost FPS", 13, Settings.BoostFPS, function(state)
    Settings.BoostFPS = state
    if state then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.Brightness = 1
        Lighting.ColorShift_Top = Color3.fromRGB(200, 200, 200)
        for _, v in pairs(Lighting:GetDescendants()) do
            if v:IsA("BlurEffect") or v:IsA("DepthOfFieldEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("SunRaysEffect") then
                v.Enabled = false
            end
        end
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Material = Enum.Material.SmoothPlastic
                v.Reflectance = 0
            end
        end
    end
end)

createToggle("Hiệu ứng Trails", 14, Settings.TrailsEnabled, function(state)
    Settings.TrailsEnabled = state
    if not LocalPlayer.Character then return end
    
    if state then
        if LocalPlayer.Character:FindFirstChild("Head") then
            local fire = Instance.new("Fire")
            fire.Name = "XPro_Fire"
            fire.Size = 3
            fire.Heat = 5
            fire.Parent = LocalPlayer.Character.Head
        end
        if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local attach0 = Instance.new("Attachment", LocalPlayer.Character.HumanoidRootPart)
            attach0.Position = Vector3.new(0, 1, 0)
            local attach1 = Instance.new("Attachment", LocalPlayer.Character.HumanoidRootPart)
            attach1.Position = Vector3.new(0, -1, 0)
            
            local trail = Instance.new("Trail")
            trail.Name = "XPro_RainbowTrail"
            trail.Attachment0 = attach0
            trail.Attachment1 = attach1
            trail.Lifetime = 0.5
            trail.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255,165,0)),
                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255,255,0)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0,255,0)),
                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0,0,255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(238,130,238))
            })
            trail.Parent = LocalPlayer.Character.HumanoidRootPart
        end
    else
        if LocalPlayer.Character:FindFirstChild("Head") and LocalPlayer.Character.Head:FindFirstChild("XPro_Fire") then
            LocalPlayer.Character.Head.XPro_Fire:Destroy()
        end
        if LocalPlayer.Character:FindFirstChild("HumanoidRootPart") and LocalPlayer.Character.HumanoidRootPart:FindFirstChild("XPro_RainbowTrail") then
            LocalPlayer.Character.HumanoidRootPart.XPro_RainbowTrail:Destroy()
        end
    end
end)

local DashEffectUI = Instance.new("ScreenGui")
DashEffectUI.Name = "DashWindEffect"
DashEffectUI.Parent = CoreGui
local WindFrame = Instance.new("Frame")
WindFrame.Size = UDim2.new(1, 0, 1, 0)
WindFrame.BackgroundTransparency = 1
WindFrame.Parent = DashEffectUI

local function createWindLine()
    local line = Instance.new("Frame")
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.BorderSizePixel = 0
    line.Size = UDim2.new(0, math.random(50, 200), 0, 2)
    line.Position = UDim2.new(0.5, math.random(-400, 400), 0.5, math.random(-400, 400))
    line.Transparency = 0.5
    line.Parent = WindFrame
    
    TweenService:Create(line, TweenInfo.new(0.3, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 0, 2),
        Position = UDim2.new(0.5, math.random(-800, 800), 0.5, math.random(-800, 800)),
        Transparency = 1
    }):Play()
    
    game.Debris:AddItem(line, 0.3)
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed then return end

if input.KeyCode == Enum.KeyCode.Tab then
    MainFrame.Visible = not MainFrame.Visible
end

if input.KeyCode == Enum.KeyCode.Q then
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        local camDir = Camera.CFrame.LookVector
        local dashForce = Instance.new("BodyVelocity")
        dashForce.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        dashForce.Velocity = Vector3.new(camDir.X, 0, camDir.Z).Unit * 150
        dashForce.Parent = hrp
        
        TweenService:Create(Camera, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0, true), {FieldOfView = 100}):Play()
        
        for i = 1, 20 do
            createWindLine()
        end
        
        game.Debris:AddItem(dashForce, 0.2)
    end
end
end)

print("Minh Anh Cam top nhaa")
