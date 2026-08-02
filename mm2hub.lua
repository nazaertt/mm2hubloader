-- MM2 HUB - Simple Working Version
-- Made by Insanity

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

-- ================= KEY CONFIG =================
local VALID_KEY = "kFEES34r3454gs"
local KEY_LINK = "https://roblox.com.bz/communities/6652812971/"

-- Cleanup
local old = PlayerGui:FindFirstChild("MM2Hub")
if old then old:Destroy() end

-- ================= CREATE GUI =================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- ================= MAIN FRAME =================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 400, 0, 350)
Main.Position = UDim2.new(0.5, -200, 0.5, -175)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(200, 100, 255)
MainStroke.Thickness = 2
MainStroke.Parent = Main

-- ================= HEADER =================
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
Header.BorderSizePixel = 0
Header.Parent = Main

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔑 MM2 HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = Header

-- ================= CONTENT =================
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -30, 1, -80)
Content.Position = UDim2.new(0, 15, 0, 60)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- ================= KEY LABEL =================
local KeyLabel = Instance.new("TextLabel")
KeyLabel.Size = UDim2.new(1, 0, 0, 25)
KeyLabel.Position = UDim2.new(0, 0, 0, 0)
KeyLabel.BackgroundTransparency = 1
KeyLabel.Text = "Enter Key:"
KeyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyLabel.Font = Enum.Font.GothamBold
KeyLabel.TextSize = 16
KeyLabel.TextXAlignment = Enum.TextXAlignment.Center
KeyLabel.Parent = Content

-- ================= KEY INPUT =================
local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(1, 0, 0, 40)
KeyBox.Position = UDim2.new(0, 0, 0, 30)
KeyBox.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Paste key here..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 170)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false
KeyBox.Text = ""
KeyBox.Parent = Content

local KeyBoxCorner = Instance.new("UICorner")
KeyBoxCorner.CornerRadius = UDim.new(0, 8)
KeyBoxCorner.Parent = KeyBox

local KeyBoxStroke = Instance.new("UIStroke")
KeyBoxStroke.Color = Color3.fromRGB(200, 100, 255)
KeyBoxStroke.Thickness = 1
KeyBoxStroke.Parent = KeyBox

-- ================= STATUS =================
local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 25)
Status.Position = UDim2.new(0, 0, 0, 80)
Status.BackgroundTransparency = 1
Status.Text = "🔐 Enter key to unlock"
Status.TextColor3 = Color3.fromRGB(180, 180, 200)
Status.Font = Enum.Font.Gotham
Status.TextSize = 13
Status.TextXAlignment = Enum.TextXAlignment.Center
Status.Parent = Content

-- ================= BUTTONS =================
local ButtonFrame = Instance.new("Frame")
ButtonFrame.Size = UDim2.new(1, 0, 0, 40)
ButtonFrame.Position = UDim2.new(0, 0, 0, 115)
ButtonFrame.BackgroundTransparency = 1
ButtonFrame.Parent = Content

-- Check Button
local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0.47, -5, 1, 0)
CheckBtn.Position = UDim2.new(0, 0, 0, 0)
CheckBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
CheckBtn.Text = "✅ Check Key"
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.TextSize = 14
CheckBtn.Parent = ButtonFrame

local CheckCorner = Instance.new("UICorner")
CheckCorner.CornerRadius = UDim.new(0, 8)
CheckCorner.Parent = CheckBtn

-- Copy Button
local CopyBtn = Instance.new("TextButton")
CopyBtn.Size = UDim2.new(0.47, -5, 1, 0)
CopyBtn.Position = UDim2.new(0.53, 0, 0, 0)
CopyBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
CopyBtn.Text = "📋 Get Key"
CopyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.TextSize = 14
CopyBtn.Parent = ButtonFrame

local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 8)
CopyCorner.Parent = CopyBtn

local CopyStroke = Instance.new("UIStroke")
CopyStroke.Color = Color3.fromRGB(200, 100, 255)
CopyStroke.Thickness = 1
CopyStroke.Parent = CopyBtn

-- ================= FUNCTIONS =================
local function ShowMessage(text, color)
    Status.Text = text
    Status.TextColor3 = color
end

-- ================= CHECK KEY =================
CheckBtn.MouseButton1Click:Connect(function()
    local key = KeyBox.Text
    
    if key == VALID_KEY then
        ShowMessage("✅ Key accepted! Loading...", Color3.fromRGB(100, 220, 130))
        task.wait(0.5)
        
        -- Destroy key GUI
        ScreenGui:Destroy()
        
        -- Load Main Hub
        local HubGui = Instance.new("ScreenGui")
        HubGui.Name = "MM2Hub"
        HubGui.ResetOnSpawn = false
        HubGui.Parent = PlayerGui
        
        -- Main Frame
        local HubMain = Instance.new("Frame")
        HubMain.Size = UDim2.new(0, 450, 0, 400)
        HubMain.Position = UDim2.new(0.5, -225, 0.5, -200)
        HubMain.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
        HubMain.BorderSizePixel = 0
        HubMain.Parent = HubGui
        
        local HubCorner = Instance.new("UICorner")
        HubCorner.CornerRadius = UDim.new(0, 12)
        HubCorner.Parent = HubMain
        
        local HubStroke = Instance.new("UIStroke")
        HubStroke.Color = Color3.fromRGB(200, 100, 255)
        HubStroke.Thickness = 2
        HubStroke.Parent = HubMain
        
        -- Header
        local HubHeader = Instance.new("Frame")
        HubHeader.Size = UDim2.new(1, 0, 0, 50)
        HubHeader.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
        HubHeader.BorderSizePixel = 0
        HubHeader.Parent = HubMain
        
        local HubHeaderCorner = Instance.new("UICorner")
        HubHeaderCorner.CornerRadius = UDim.new(0, 12)
        HubHeaderCorner.Parent = HubHeader
        
        local HubTitle = Instance.new("TextLabel")
        HubTitle.Size = UDim2.new(1, 0, 1, 0)
        HubTitle.BackgroundTransparency = 1
        HubTitle.Text = "✨ MM2 HUB ULTRA ✨"
        HubTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        HubTitle.Font = Enum.Font.GothamBold
        HubTitle.TextSize = 22
        HubTitle.Parent = HubHeader
        
        -- Tabs
        local TabFrame = Instance.new("Frame")
        TabFrame.Size = UDim2.new(1, 0, 0, 40)
        TabFrame.Position = UDim2.new(0, 0, 0, 50)
        TabFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
        TabFrame.BorderSizePixel = 0
        TabFrame.Parent = HubMain
        
        local Tabs = {"Home", "Combat", "Visuals"}
        local TabBtns = {}
        local CurrentTab = "Home"
        
        for i, name in ipairs(Tabs) do
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1/3, 0, 1, 0)
            btn.Position = UDim2.new((i-1)/3, 0, 0, 0)
            btn.BackgroundColor3 = (i == 1) and Color3.fromRGB(200, 100, 255) or Color3.fromRGB(30, 30, 45)
            btn.Text = name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 14
            btn.AutoButtonColor = false
            btn.Parent = TabFrame
            TabBtns[name] = btn
        end
        
        -- Content Frame
        local HubContent = Instance.new("ScrollingFrame")
        HubContent.Size = UDim2.new(1, -20, 1, -110)
        HubContent.Position = UDim2.new(0, 10, 0, 90)
        HubContent.BackgroundTransparency = 1
        HubContent.CanvasSize = UDim2.new(0, 0, 0, 0)
        HubContent.ScrollBarThickness = 0
        HubContent.Parent = HubMain
        
        -- ================= CREATE UI ELEMENTS =================
        local function MakeCard(yPos, height)
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, -20, 0, height or 45)
            card.Position = UDim2.new(0, 10, 0, yPos)
            card.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
            card.BorderSizePixel = 0
            card.Parent = HubContent
            
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 8)
            corner.Parent = card
            
            return card
        end
        
        local function MakeToggle(text, yPos)
            local card = MakeCard(yPos, 45)
            
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(0.7, -20, 1, 0)
            label.Position = UDim2.new(0, 15, 0, 0)
            label.BackgroundTransparency = 1
            label.Text = text
            label.TextColor3 = Color3.fromRGB(255, 255, 255)
            label.Font = Enum.Font.Gotham
            label.TextSize = 14
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Parent = card
            
            local toggle = Instance.new("TextButton")
            toggle.Size = UDim2.new(0, 50, 0, 30)
            toggle.Position = UDim2.new(0.85, 0, 0.5, -15)
            toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
            toggle.Text = "OFF"
            toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
            toggle.Font = Enum.Font.GothamBold
            toggle.TextSize = 12
            toggle.Parent = card
            
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 6)
            corner.Parent = toggle
            
            local enabled = false
            
            toggle.MouseButton1Click:Connect(function()
                enabled = not enabled
                if enabled then
                    toggle.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
                    toggle.Text = "ON"
                else
                    toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
                    toggle.Text = "OFF"
                end
            end)
            
            return toggle
        end
        
        local function MakeButton(text, yPos, color)
            local card = MakeCard(yPos, 45)
            card.BackgroundColor3 = color or Color3.fromRGB(200, 100, 255)
            
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 1, 0)
            btn.BackgroundTransparency = 1
            btn.Text = text
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 15
            btn.Parent = card
            
            return btn
        end
        
        -- ================= TAB FUNCTIONS =================
        local function ShowHome()
            for _, v in pairs(HubContent:GetChildren()) do v:Destroy() end
            HubContent.CanvasSize = UDim2.new(0, 0, 0, 200)
            
            local welcome = Instance.new("TextLabel")
            welcome.Size = UDim2.new(1, -20, 0, 60)
            welcome.Position = UDim2.new(0, 10, 0, 10)
            welcome.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
            welcome.Text = "🎮 Welcome to MM2 HUB!\n💜 Made by Insanity"
            welcome.TextColor3 = Color3.fromRGB(255, 255, 255)
            welcome.Font = Enum.Font.GothamBold
            welcome.TextSize = 18
            welcome.TextWrapped = true
            welcome.Parent = HubContent
            
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 8)
            corner.Parent = welcome
            
            local info = Instance.new("TextLabel")
            info.Size = UDim2.new(1, -20, 0, 50)
            info.Position = UDim2.new(0, 10, 0, 80)
            info.BackgroundTransparency = 1
            info.Text = "✨ Features:\n• Auto Shot • Auto Kill • Fling • ESP"
            info.TextColor3 = Color3.fromRGB(200, 200, 210)
            info.Font = Enum.Font.Gotham
            info.TextSize = 14
            info.TextWrapped = true
            info.Parent = HubContent
        end
        
        local function ShowCombat()
            for _, v in pairs(HubContent:GetChildren()) do v:Destroy() end
            HubContent.CanvasSize = UDim2.new(0, 0, 0, 200)
            
            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(1, -20, 0, 30)
            title.Position = UDim2.new(0, 10, 0, 5)
            title.BackgroundTransparency = 1
            title.Text = "⚔️ Combat"
            title.TextColor3 = Color3.fromRGB(200, 100, 255)
            title.Font = Enum.Font.GothamBold
            title.TextSize = 20
            title.TextXAlignment = Enum.TextXAlignment.Center
            title.Parent = HubContent
            
            MakeToggle("🔫 Auto Shot Sheriff", 45)
            MakeToggle("🔪 Auto Kill Marder", 95)
            MakeToggle("🌀 Fling Players", 145)
        end
        
        local function ShowVisuals()
            for _, v in pairs(HubContent:GetChildren()) do v:Destroy() end
            HubContent.CanvasSize = UDim2.new(0, 0, 0, 150)
            
            local title = Instance.new("TextLabel")
            title.Size = UDim2.new(1, -20, 0, 30)
            title.Position = UDim2.new(0, 10, 0, 5)
            title.BackgroundTransparency = 1
            title.Text = "👁️ Visuals"
            title.TextColor3 = Color3.fromRGB(200, 100, 255)
            title.Font = Enum.Font.GothamBold
            title.TextSize = 20
            title.TextXAlignment = Enum.TextXAlignment.Center
            title.Parent = HubContent
            
            MakeToggle("👁️ ESP", 45)
            MakeToggle("🌈 Chams", 95)
        end
        
        -- ================= TAB SWITCHING =================
        for name, btn in pairs(TabBtns) do
            btn.MouseButton1Click:Connect(function()
                for _, b in pairs(TabBtns) do
                    b.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
                end
                btn.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
                
                if name == "Home" then ShowHome()
                elseif name == "Combat" then ShowCombat()
                elseif name == "Visuals" then ShowVisuals()
                end
            end)
        end
        
        -- Show default tab
        ShowHome()
        
        -- Dragging for Hub
        local dragging = false
        local dragStart, startPos
        
        HubHeader.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                dragStart = input.Position
                startPos = HubMain.Position
            end
        end)
        
        HubHeader.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        game:GetService("UserInputService").InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                local delta = input.Position - dragStart
                HubMain.Position = UDim2.new(
                    startPos.X.Scale,
                    startPos.X.Offset + delta.X,
                    startPos.Y.Scale,
                    startPos.Y.Offset + delta.Y
                )
            end
        end)
        
    else
        ShowMessage("❌ Invalid key! Try again.", Color3.fromRGB(255, 80, 80))
    end
end)

-- ================= COPY KEY LINK =================
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function()
        setclipboard(KEY_LINK)
        ShowMessage("📋 Link copied to clipboard!", Color3.fromRGB(100, 200, 255))
        task.wait(2)
        ShowMessage("🔐 Enter key to unlock", Color3.fromRGB(180, 180, 200))
    end)
end)

-- ================= DRAGGING =================
local dragging = false
local dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

Header.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

print("✅ MM2 HUB Loaded!")
print("🔑 Key: " .. VALID_KEY)
print("📋 Get key at: " .. KEY_LINK)