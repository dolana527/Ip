
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local GUI = Instance.new("ScreenGui")
GUI.Name = "VOIDER_V2"
GUI.ResetOnSpawn = false
GUI.Parent = player:WaitForChild("PlayerGui")

local PURPLE = Color3.fromRGB(135,95,255)
local BG = Color3.fromRGB(13,13,18)
local BUTTON = Color3.fromRGB(27,27,35)

local function character()
    return player.Character or player.CharacterAdded:Wait()
end

local function humanoid()
    return character():WaitForChild("Humanoid")
end

-- MAIN WINDOW
local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(370,470)
main.Position = UDim2.new(.5,-185,.5,-235)
main.BackgroundColor3 = BG
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = GUI
main.Visible = false

Instance.new("UICorner",main).CornerRadius = UDim.new(0,10)

local outline = Instance.new("UIStroke",main)
outline.Color = PURPLE
outline.Transparency = .45

-- HEADER IMAGE
local header = Instance.new("ImageLabel")
header.Size = UDim2.new(1,0,0,85)
header.BackgroundColor3 = BG
header.Image = "rbxassetid://118363282337478"
header.ScaleType = Enum.ScaleType.Crop
header.Parent = main

-- DRAG
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- NOTIFICATIONS
local holder = Instance.new("Frame")
holder.Size = UDim2.fromOffset(250,300)
holder.Position = UDim2.new(1,-260,0,12)
holder.BackgroundTransparency = 1
holder.Parent = GUI

local toastLayout = Instance.new("UIListLayout")
toastLayout.Padding = UDim.new(0,6)
toastLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
toastLayout.Parent = holder

local function notify(message,state)
    local box = Instance.new("Frame")
    box.Size = UDim2.fromOffset(0,42)
    box.BackgroundColor3 = Color3.fromRGB(26,26,34)
    box.BorderSizePixel = 0
    box.Parent = holder

    Instance.new("UICorner",box).CornerRadius = UDim.new(0,7)

    local color = Instance.new("Frame")
    color.Size = UDim2.new(0,4,1,-10)
    color.Position = UDim2.new(0,5,0,5)
    color.BackgroundColor3 = state and Color3.fromRGB(55,220,130)
        or Color3.fromRGB(230,75,75)
    color.BorderSizePixel = 0
    color.Parent = box

    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1,-20,1,0)
    text.Position = UDim2.new(0,15,0,0)
    text.BackgroundTransparency = 1
    text.Text = message
    text.TextColor3 = Color3.new(1,1,1)
    text.Font = Enum.Font.GothamBold
    text.TextSize = 12
    text.Parent = box

    TweenService:Create(box,TweenInfo.new(.2),{
        Size = UDim2.fromOffset(235,42)
    }):Play()

    task.delay(2.5,function()
        if box.Parent then
            local t = TweenService:Create(box,TweenInfo.new(.2),{
                Size = UDim2.fromOffset(0,42)
            })
            t:Play()
            t.Completed:Wait()
            box:Destroy()
        end
    end)
end

--================================================
-- VOIDER PREMIUM LOGIN
--================================================

local loginComplete = false
local openButton = nil

local loginFrame = Instance.new("Frame")
loginFrame.Name = "VoiderPremiumLogin"
loginFrame.Size = UDim2.fromOffset(430,470)
loginFrame.Position = UDim2.new(0.5,-215,0.5,-235)
loginFrame.BackgroundColor3 = Color3.fromRGB(9,8,15)
loginFrame.BorderSizePixel = 0
loginFrame.ClipsDescendants = true
loginFrame.ZIndex = 20
loginFrame.Parent = GUI

Instance.new("UICorner",loginFrame).CornerRadius = UDim.new(0,18)

local loginOutline = Instance.new("UIStroke",loginFrame)
loginOutline.Color = PURPLE
loginOutline.Thickness = 2
loginOutline.Transparency = 0.08

local loginImage = Instance.new("ImageLabel")
loginImage.Name = "LoginBackground"
loginImage.Size = UDim2.new(1,0,1,0)
loginImage.BackgroundTransparency = 1
loginImage.Image = "rbxassetid://76500082653127"
loginImage.ScaleType = Enum.ScaleType.Crop
loginImage.ZIndex = 20
loginImage.Parent = loginFrame

local imageShade = Instance.new("Frame")
imageShade.Size = UDim2.new(1,0,1,0)
imageShade.BackgroundColor3 = Color3.fromRGB(5,4,12)
imageShade.BackgroundTransparency = 0.22
imageShade.BorderSizePixel = 0
imageShade.ZIndex = 21
imageShade.Parent = loginFrame

Instance.new("UICorner",imageShade).CornerRadius = UDim.new(0,18)

local topLine = Instance.new("Frame")
topLine.Size = UDim2.new(1,-44,0,3)
topLine.Position = UDim2.new(0,22,0,20)
topLine.BackgroundColor3 = PURPLE
topLine.BorderSizePixel = 0
topLine.ZIndex = 22
topLine.Parent = loginFrame

Instance.new("UICorner",topLine).CornerRadius = UDim.new(1,0)

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(1,-50,0,48)
brand.Position = UDim2.new(0,25,0,37)
brand.BackgroundTransparency = 1
brand.Text = "VOIDER"
brand.TextColor3 = Color3.new(1,1,1)
brand.Font = Enum.Font.GothamBlack
brand.TextSize = 31
brand.ZIndex = 22
brand.Parent = loginFrame

local brandGradient = Instance.new("UIGradient")
brandGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
    ColorSequenceKeypoint.new(1,Color3.fromRGB(170,135,255))
})
brandGradient.Parent = brand

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1,-50,0,22)
subtitle.Position = UDim2.new(0,25,0,81)
subtitle.BackgroundTransparency = 1
subtitle.Text = "PREMIUM CONTROL PANEL  •  V2"
subtitle.TextColor3 = Color3.fromRGB(205,190,255)
subtitle.Font = Enum.Font.GothamBold
subtitle.TextSize = 10
subtitle.ZIndex = 22
subtitle.Parent = loginFrame

local loginPanel = Instance.new("Frame")
loginPanel.Size = UDim2.new(1,-44,0,292)
loginPanel.Position = UDim2.new(0,22,1,-315)
loginPanel.BackgroundColor3 = Color3.fromRGB(13,12,21)
loginPanel.BackgroundTransparency = 0.06
loginPanel.BorderSizePixel = 0
loginPanel.ZIndex = 23
loginPanel.Parent = loginFrame

Instance.new("UICorner",loginPanel).CornerRadius = UDim.new(0,13)

local panelStroke = Instance.new("UIStroke",loginPanel)
panelStroke.Color = PURPLE
panelStroke.Thickness = 1.4
panelStroke.Transparency = 0.22

local panelGradient = Instance.new("UIGradient")
panelGradient.Color = ColorSequence.new(
    Color3.fromRGB(24,19,39),
    Color3.fromRGB(10,10,17)
)
panelGradient.Rotation = 90
panelGradient.Parent = loginPanel

local loginTitle = Instance.new("TextLabel")
loginTitle.Size = UDim2.new(1,-30,0,36)
loginTitle.Position = UDim2.new(0,15,0,15)
loginTitle.BackgroundTransparency = 1
loginTitle.Text = "LOGIN / REGISTER"
loginTitle.TextColor3 = Color3.new(1,1,1)
loginTitle.Font = Enum.Font.GothamBold
loginTitle.TextSize = 19
loginTitle.ZIndex = 24
loginTitle.Parent = loginPanel

local loginCaption = Instance.new("TextLabel")
loginCaption.Size = UDim2.new(1,-30,0,20)
loginCaption.Position = UDim2.new(0,15,0,49)
loginCaption.BackgroundTransparency = 1
loginCaption.Text = "Sign in to unlock your control panel"
loginCaption.TextColor3 = Color3.fromRGB(160,153,180)
loginCaption.Font = Enum.Font.Gotham
loginCaption.TextSize = 11
loginCaption.ZIndex = 24
loginCaption.Parent = loginPanel

local passwordLabel = Instance.new("TextLabel")
passwordLabel.Size = UDim2.new(1,-32,0,20)
passwordLabel.Position = UDim2.new(0,16,0,84)
passwordLabel.BackgroundTransparency = 1
passwordLabel.Text = "PASSWORD"
passwordLabel.TextColor3 = Color3.fromRGB(215,205,240)
passwordLabel.TextXAlignment = Enum.TextXAlignment.Left
passwordLabel.Font = Enum.Font.GothamBold
passwordLabel.TextSize = 10
passwordLabel.ZIndex = 24
passwordLabel.Parent = loginPanel

local passwordBox = Instance.new("TextBox")
passwordBox.Size = UDim2.new(1,-32,0,43)
passwordBox.Position = UDim2.new(0,16,0,108)
passwordBox.BackgroundColor3 = Color3.fromRGB(25,23,36)
passwordBox.BorderSizePixel = 0
passwordBox.PlaceholderText = "Enter your access key"
passwordBox.Text = ""
passwordBox.ClearTextOnFocus = false
passwordBox.TextColor3 = Color3.new(1,1,1)
passwordBox.PlaceholderColor3 = Color3.fromRGB(125,120,145)
passwordBox.Font = Enum.Font.Gotham
passwordBox.TextSize = 13
passwordBox.TextXAlignment = Enum.TextXAlignment.Left
passwordBox.ZIndex = 24
passwordBox.Parent = loginPanel

Instance.new("UICorner",passwordBox).CornerRadius = UDim.new(0,8)

local passwordPadding = Instance.new("UIPadding")
passwordPadding.PaddingLeft = UDim.new(0,12)
passwordPadding.Parent = passwordBox

local passwordStroke = Instance.new("UIStroke",passwordBox)
passwordStroke.Color = Color3.fromRGB(75,65,105)
passwordStroke.Transparency = 0.35

local injectButton = Instance.new("TextButton")
injectButton.Size = UDim2.new(1,-32,0,45)
injectButton.Position = UDim2.new(0,16,0,166)
injectButton.BackgroundColor3 = PURPLE
injectButton.BorderSizePixel = 0
injectButton.Text = "UNLOCK VOIDER  →"
injectButton.TextColor3 = Color3.new(1,1,1)
injectButton.Font = Enum.Font.GothamBold
injectButton.TextSize = 13
injectButton.AutoButtonColor = true
injectButton.ZIndex = 24
injectButton.Parent = loginPanel

Instance.new("UICorner",injectButton).CornerRadius = UDim.new(0,8)

local buttonGradient = Instance.new("UIGradient")
buttonGradient.Color = ColorSequence.new(
    Color3.fromRGB(166,125,255),
    Color3.fromRGB(94,59,190)
)
buttonGradient.Parent = injectButton

local progressBack = Instance.new("Frame")
progressBack.Size = UDim2.new(1,-32,0,4)
progressBack.Position = UDim2.new(0,16,0,224)
progressBack.BackgroundColor3 = Color3.fromRGB(42,38,55)
progressBack.BorderSizePixel = 0
progressBack.Visible = false
progressBack.ZIndex = 24
progressBack.Parent = loginPanel

Instance.new("UICorner",progressBack).CornerRadius = UDim.new(1,0)

local progressFill = Instance.new("Frame")
progressFill.Size = UDim2.new(0,0,1,0)
progressFill.BackgroundColor3 = Color3.fromRGB(177,145,255)
progressFill.BorderSizePixel = 0
progressFill.ZIndex = 25
progressFill.Parent = progressBack

Instance.new("UICorner",progressFill).CornerRadius = UDim.new(1,0)

local loginStatus = Instance.new("TextLabel")
loginStatus.Size = UDim2.new(1,-32,0,24)
loginStatus.Position = UDim2.new(0,16,0,235)
loginStatus.BackgroundTransparency = 1
loginStatus.Text = "●  SYSTEM READY — WAITING FOR ACCESS"
loginStatus.TextColor3 = Color3.fromRGB(175,165,200)
loginStatus.Font = Enum.Font.GothamBold
loginStatus.TextSize = 9
loginStatus.TextXAlignment = Enum.TextXAlignment.Left
loginStatus.ZIndex = 24
loginStatus.Parent = loginPanel

local footer = Instance.new("TextLabel")
footer.Size = UDim2.new(1,-32,0,18)
footer.Position = UDim2.new(0,16,0,264)
footer.BackgroundTransparency = 1
footer.Text = "VOIDER V2  •  PREMIUM INTERFACE"
footer.TextColor3 = Color3.fromRGB(110,103,130)
footer.Font = Enum.Font.Gotham
footer.TextSize = 8
footer.ZIndex = 24
footer.Parent = loginPanel

injectButton.Activated:Connect(function()
    if loginComplete then return end

    if passwordBox.Text ~= "JKR1ZP" then
        loginStatus.Text = "●  ACCESS DENIED — INCORRECT PASSWORD"
        loginStatus.TextColor3 = Color3.fromRGB(255,100,115)
        notify("Incorrect password",false)
        passwordBox.Text = ""
        return
    end

    injectButton.Active = false
    injectButton.AutoButtonColor = false
    injectButton.Text = "VERIFYING ACCESS..."
    passwordBox.TextEditable = false
    progressBack.Visible = true
    loginStatus.Text = "●  VERIFY WAIT 5S — CHECKING ACCESS"
    loginStatus.TextColor3 = Color3.fromRGB(220,205,255)
    notify("Verify wait 5s",true)

    TweenService:Create(progressFill,TweenInfo.new(5,Enum.EasingStyle.Linear),{
        Size = UDim2.new(1,0,1,0)
    }):Play()

    task.wait(5)

    loginComplete = true
    loginStatus.Text = "●  VERIFY COMPLETE — ACCESS GRANTED"
    loginStatus.TextColor3 = Color3.fromRGB(90,235,155)
    notify("Verify complete!",true)
    task.wait(0.25)

    loginFrame:Destroy()
    main.Visible = true
    if openButton then
        openButton.Visible = true
    end
end)
-- CATEGORY BAR
local categoryBar = Instance.new("ScrollingFrame")
categoryBar.Position = UDim2.new(0,0,0,85)
categoryBar.Size = UDim2.new(1,0,0,38)
categoryBar.BackgroundColor3 = Color3.fromRGB(19,19,25)
categoryBar.BorderSizePixel = 0
categoryBar.ScrollBarThickness = 2
categoryBar.ScrollingDirection = Enum.ScrollingDirection.X
categoryBar.AutomaticCanvasSize = Enum.AutomaticSize.X
categoryBar.CanvasSize = UDim2.new()
categoryBar.Parent = main

local categoryLayout = Instance.new("UIListLayout")
categoryLayout.FillDirection = Enum.FillDirection.Horizontal
categoryLayout.Padding = UDim.new(0,5)
categoryLayout.Parent = categoryBar

local catPadding = Instance.new("UIPadding")
catPadding.PaddingLeft = UDim.new(0,7)
catPadding.PaddingTop = UDim.new(0,5)
categoryLayout.SortOrder = Enum.SortOrder.LayoutOrder
catPadding.Parent = categoryBar

-- CONTENT
local content = Instance.new("ScrollingFrame")
content.Position = UDim2.new(0,0,0,123)
content.Size = UDim2.new(1,0,1,-123)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 3
content.ScrollBarImageColor3 = PURPLE
content.AutomaticCanvasSize = Enum.AutomaticSize.Y
content.CanvasSize = UDim2.new()
content.Parent = main

local contentLayout = Instance.new("UIListLayout")
contentLayout.Padding = UDim.new(0,6)
contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
contentLayout.Parent = content

local contentPadding = Instance.new("UIPadding")
contentPadding.PaddingLeft = UDim.new(0,10)
contentPadding.PaddingRight = UDim.new(0,10)
contentPadding.PaddingTop = UDim.new(0,10)
contentPadding.PaddingBottom = UDim.new(0,10)
contentPadding.Parent = content

-- CATEGORY SYSTEM
local categories = {}
local currentCategory

local function clearContent()
    for _,v in ipairs(content:GetChildren()) do
        if v:IsA("GuiObject") and v ~= contentLayout
        and v ~= contentPadding then
            v:Destroy()
        end
    end
end

local function section(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,0,0,24)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = PURPLE
    label.TextSize = 11
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = content
end

local function addButton(name,callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,35)
    b.BackgroundColor3 = BUTTON
    b.BorderSizePixel = 0
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.AutoButtonColor = false
    b.Parent = content

    Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)

    b.MouseEnter:Connect(function()
        TweenService:Create(b,TweenInfo.new(.15),{
            BackgroundColor3 = Color3.fromRGB(55,48,75)
        }):Play()
    end)

    b.MouseLeave:Connect(function()
        TweenService:Create(b,TweenInfo.new(.15),{
            BackgroundColor3 = BUTTON
        }):Play()
    end)

    b.Activated:Connect(callback)
    return b
end

local function toggle(name,callback)
    local enabled = false

    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,35)
    b.BackgroundColor3 = BUTTON
    b.BorderSizePixel = 0
    b.Text = ""
    b.AutoButtonColor = false
    b.Parent = content

    Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1,-85,1,0)
    label.Position = UDim2.new(0,10,0,0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.new(1,1,1)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = b

    local status = Instance.new("TextLabel")
    status.Size = UDim2.fromOffset(48,22)
    status.Position = UDim2.new(1,-55,.5,-11)
    status.BackgroundColor3 = Color3.fromRGB(65,65,75)
    status.Text = "OFF"
    status.TextColor3 = Color3.new(1,1,1)
    status.Font = Enum.Font.GothamBold
    status.TextSize = 10
    status.Parent = b

    Instance.new("UICorner",status).CornerRadius = UDim.new(0,5)

    b.Activated:Connect(function()
        enabled = not enabled

        status.Text = enabled and "ON" or "OFF"
        status.BackgroundColor3 = enabled
            and Color3.fromRGB(35,170,100)
            or Color3.fromRGB(65,65,75)

        callback(enabled)
        notify(name.." : "..(enabled and "ON" or "OFF"),enabled)
    end)
end

local function addCategory(name,build)
    categories[name] = build

    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(88,27)
    b.BackgroundColor3 = BUTTON
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 10
    b.Font = Enum.Font.GothamBold
    b.Parent = categoryBar

    Instance.new("UICorner",b).CornerRadius = UDim.new(0,5)

    b.Activated:Connect(function()
        currentCategory = name
        clearContent()

        for _,button in ipairs(categoryBar:GetChildren()) do
            if button:IsA("TextButton") then
                button.BackgroundColor3 = BUTTON
            end
        end

        b.BackgroundColor3 = PURPLE
        content.CanvasPosition = Vector2.zero
        build()
    end)

    if not currentCategory then
        currentCategory = name
        b.BackgroundColor3 = PURPLE
        build()
    end
end

--================================================
-- MOVEMENT
--================================================

local noclip = false
local savedParts = {}

addCategory("MOVEMENT",function()

    section("MOVEMENT CONTROLS")

    toggle("Noclip / Invisible",function(state)
        noclip = state
        savedParts = {}

        local char = character()

        for _,part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                if state then
                    savedParts[part] = {
                        part.Transparency,
                        part.CanCollide
                    }
                    part.Transparency = .65
                    part.CanCollide = false
                else
                    local old = savedParts[part]
                    if old then
                        part.Transparency = old[1]
                        part.CanCollide = old[2]
                    end
                end
            end
        end
    end)

    RunService.Stepped:Connect(function()
        if noclip and player.Character then
            for _,part in ipairs(player.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)

    toggle("Sprint",function(state)
        humanoid().WalkSpeed = state and 30 or 16
    end)

    toggle("Speed Boost",function(state)
        humanoid().WalkSpeed = state and 50 or 16
    end)

    toggle("High Jump",function(state)
        humanoid().JumpPower = state and 100 or 50
    end)

    toggle("Low Gravity",function(state)
        workspace.Gravity = state and 80 or 196.2
    end)

    toggle("Infinite Jump",function(state)
        _G.VoiderInfiniteJump = state
    end)

    addButton("Dash",function()
        local root = character():FindFirstChild("HumanoidRootPart")
        if root then
            root.AssemblyLinearVelocity =
                workspace.CurrentCamera.CFrame.LookVector * 85
        end
    end)

    section("FLIGHT")

    toggle("Fly",function(state)
        _G.VoiderFlying = state

        local root = character():FindFirstChild("HumanoidRootPart")
        if not root then return end

        if state then
            local velocity = Instance.new("BodyVelocity")
            velocity.Name = "VoiderFlight"
            velocity.MaxForce = Vector3.new(1e6,1e6,1e6)
            velocity.Parent = root

            task.spawn(function()
                while _G.VoiderFlying and velocity.Parent do
                    local direction = humanoid().MoveDirection

                    local vertical = 0
                    if UIS:IsKeyDown(Enum.KeyCode.Space) then
                        vertical = 1
                    elseif UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
                        vertical = -1
                    end

                    velocity.Velocity =
                        (direction * 45) + Vector3.new(0,vertical*45,0)

                    task.wait()
                end

                velocity:Destroy()
            end)
        else
            local old = root:FindFirstChild("VoiderFlight")
            if old then old:Destroy() end
        end
    end)
end)

-- INFINITE JUMP INPUT
UIS.JumpRequest:Connect(function()
    if _G.VoiderInfiniteJump then
        local hum = player.Character and
            player.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

--================================================
-- PLAYER
--================================================

addCategory("PLAYER",function()
    section("CHARACTER")

    toggle("Freeze Self",function(state)
        local hum = humanoid()
        hum.WalkSpeed = state and 0 or 16
        hum.JumpPower = state and 0 or 50
    end)

    toggle("Invisible Self",function(state)
        for _,part in ipairs(character():GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.LocalTransparencyModifier = state and 1 or 0
            end
        end
    end)

    toggle("Sit",function(state)
        humanoid().Sit = state
    end)

    addButton("Reset Character",function()
        humanoid().Health = 0
    end)

    addButton("Respawn",function()
        player:LoadCharacter()
    end)
end)

--================================================
-- EFFECTS
--================================================

addCategory("EFFECTS",function()
    section("VISUAL EFFECTS")

    local function makeEffect(name,className,setup)
        toggle(name,function(state)
            local char = character()
            local root = char:FindFirstChild("HumanoidRootPart")
            local parent = root or char

            local old = parent:FindFirstChild("VOIDER_"..name)

            if state then
                if old then old:Destroy() end
                local obj = Instance.new(className)
                obj.Name = "VOIDER_"..name
                setup(obj,char)
                obj.Parent = parent
            elseif old then
                old:Destroy()
            end
        end)
    end

    makeEffect("Fire","Fire",function(o)
        o.Size = 7
        o.Heat = 8
    end)

    makeEffect("Smoke","Smoke",function(o)
        o.Size = 6
        o.Opacity = .4
    end)

    makeEffect("Sparkles","Sparkles",function(o)
        o.SparkleColor = PURPLE
    end)

    makeEffect("Light","PointLight",function(o)
        o.Color = PURPLE
        o.Range = 15
        o.Brightness = 2
    end)

    makeEffect("Highlight","Highlight",function(o,char)
        o.Adornee = char
        o.FillColor = PURPLE
        o.OutlineColor = Color3.new(1,1,1)
    end)

    makeEffect("ForceField","ForceField",function() end)

    section("MORE EFFECTS")

    toggle("Neon Body",function(state)
        for _,p in ipairs(character():GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                if state then
                    p.Material = Enum.Material.Neon
                else
                    p.Material = Enum.Material.Plastic
                end
            end
        end
    end)

    toggle("Particle Aura",function(state)
        local root = character():FindFirstChild("HumanoidRootPart")
        if not root then return end

        local old = root:FindFirstChild("VoiderAura")

        if state then
            local attachment = Instance.new("Attachment")
            attachment.Name = "VoiderAura"
            attachment.Parent = root

            local particles = Instance.new("ParticleEmitter")
            particles.Color = ColorSequence.new(PURPLE)
            particles.Rate = 12
            particles.Lifetime = NumberRange.new(1,2)
            particles.Speed = NumberRange.new(1,3)
            particles.SpreadAngle = Vector2.new(180,180)
            particles.Parent = attachment
        elseif old then
            old:Destroy()
        end
    end)
end)

--================================================
-- VISUALS
--================================================

addCategory("VISUALS",function()
    section("WORLD SETTINGS")

    toggle("Fullbright",function(state)
        Lighting.Brightness = state and 3 or 1
        Lighting.ClockTime = state and 14 or 14
        Lighting.GlobalShadows = not state
    end)

    toggle("Night Mode",function(state)
        Lighting.ClockTime = state and 0 or 14
    end)

    toggle("Wide FOV",function(state)
        camera.FieldOfView = state and 100 or 70
    end)

    toggle("Blur",function(state)
        local blur = Lighting:FindFirstChild("VoiderBlur")

        if state then
            if not blur then
                blur = Instance.new("BlurEffect")
                blur.Name = "VoiderBlur"
                blur.Size = 12
                blur.Parent = Lighting
            end
        elseif blur then
            blur:Destroy()
        end
    end)
end)

--================================================
-- TELEPORT
--================================================

addCategory("TELEPORT",function()
    section("TELEPORT OPTIONS")

    addButton("Teleport to Spawn",function()
        local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation",true)
        local root = character():FindFirstChild("HumanoidRootPart")

        if spawn and root then
            root.CFrame = spawn.CFrame + Vector3.new(0,4,0)
            notify("Teleported to spawn",true)
        else
            notify("Spawn not found",false)
        end
    end)

    addButton("Return to Spawn",function()
        local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation",true)
        local root = character():FindFirstChild("HumanoidRootPart")

        if spawn and root then
            root.CFrame = spawn.CFrame + Vector3.new(0,4,0)
        end
    end)
end)

--================================================
-- ADMIN
--================================================

addCategory("ADMIN",function()
    section("SERVER ADMINISTRATION")

    addButton("Freeze All - Server Required",function()
        notify("Requires server admin setup",false)
    end)

    addButton("Kick All - Server Required",function()
        notify("Requires server admin setup",false)
    end)

    addButton("Kick Player - Server Required",function()
        notify("Requires server admin setup",false)
    end)

    addButton("Ban / Unban - Server Required",function()
        notify("Requires server admin setup",false)
    end)

    addButton("Bring Player - Server Required",function()
        notify("Requires server admin setup",false)
    end)
end)

--================================================
-- VEHICLES
--================================================

addCategory("VEHICLES",function()
    section("VEHICLE OPTIONS")

    addButton("Spawn Car - Server Required",function()
        notify("Configure your vehicle spawner",false)
    end)

    addButton("Vehicle Reset",function()
        local hum = humanoid()
        hum.Sit = false
    end)
end)

--================================================
-- SETTINGS
--================================================

addCategory("SETTINGS",function()
    section("MENU SETTINGS")

    toggle("Notifications",function(state)
        _G.VoiderNotifications = state
    end)

    toggle("Purple Accent",function(state)
        outline.Color = state and PURPLE or Color3.new(1,1,1)
    end)

    addButton("Hide Menu",function()
        main.Visible = false
        notify("Menu hidden",true)
    end)

    addButton("Close Menu",function()
        GUI:Destroy()
    end)
end)

_G.VoiderNotifications = true

-- OPEN BUTTON
local open = Instance.new("TextButton")
openButton = open
open.Visible = loginComplete
open.Size = UDim2.fromOffset(90,36)
open.Position = UDim2.new(0,12,.5,0)
open.BackgroundColor3 = BG
open.Text = "VOIDER"
open.TextColor3 = Color3.new(1,1,1)
open.Font = Enum.Font.GothamBold
open.TextSize = 13
open.Parent = GUI

Instance.new("UICorner",open).CornerRadius = UDim.new(0,7)

open.Activated:Connect(function()
    main.Visible = not main.Visible
    notify(main.Visible and "Menu opened" or "Menu hidden",main.Visible)
end)

print("VOIDER MENU V2 PREMIUM LOADED")
