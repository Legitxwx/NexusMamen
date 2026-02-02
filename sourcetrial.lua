local NexusLib = {}

-- [[ Services ]] --
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- [[ Theme Configuration ]] --
local Theme = {
    Accent = Color3.fromRGB(122, 162, 247),
    Background = Color3.fromRGB(22, 22, 30),
    Darker = Color3.fromRGB(15, 15, 20),
    TextMain = Color3.fromRGB(192, 202, 245),
    TextDim = Color3.fromRGB(154, 165, 206),
    Border = Color3.fromRGB(255, 255, 255)
}

-- [[ Utility Functions ]] --
local function tween(obj, time, goal)
    TweenService:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Quint), goal):Play()
end

local function makeDraggable(frame, handle)
    local dragging, dragInput, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    handle.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
end

-- [[ Library Core ]] --
function NexusLib:CreateWindow(title)
    local UI = Instance.new("ScreenGui")
    UI.Name = "NexusEliteV3"
    UI.Parent = CoreGui
    UI.ResetOnSpawn = false

    -- Loading Screen (Cinematic Version)
    local Loader = Instance.new("Frame")
    Loader.Size = UDim2.new(1, 0, 1, 0)
    Loader.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
    Loader.ZIndex = 100
    Loader.Parent = UI

    local LoadStatus = Instance.new("TextLabel")
    LoadStatus.Text = "AUTHENTICATING..."
    LoadStatus.Font = Enum.Font.GothamBold
    LoadStatus.TextColor3 = Theme.Accent
    LoadStatus.TextSize = 14
    LoadStatus.Position = UDim2.new(0.5, 0, 0.5, 0)
    LoadStatus.BackgroundTransparency = 1
    LoadStatus.Parent = Loader

    local BarBg = Instance.new("Frame")
    BarBg.Size = UDim2.new(0, 300, 0, 3)
    BarBg.Position = UDim2.new(0.5, -150, 0.55, 0)
    BarBg.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    BarBg.Parent = Loader

    local BarFill = Instance.new("Frame")
    BarFill.Size = UDim2.new(0, 0, 1, 0)
    BarFill.BackgroundColor3 = Theme.Accent
    BarFill.Parent = BarBg

    -- Main UI Window
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0, 740, 0, 540)
    Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.BackgroundColor3 = Theme.Background
    Main.BackgroundTransparency = 0.3
    Main.Visible = false
    Main.ClipsDescendants = true
    Main.Parent = UI

    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 20)
    local Stroke = Instance.new("UIStroke", Main)
    Stroke.Color = Color3.new(1,1,1)
    Stroke.Transparency = 0.9

    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 60)
    TopBar.BackgroundTransparency = 1
    TopBar.Parent = Main
    makeDraggable(Main, TopBar)

    local Sidebar = Instance.new("Frame")
    Sidebar.Size = UDim2.new(0, 220, 1, -60)
    Sidebar.Position = UDim2.new(0, 0, 0, 60)
    Sidebar.BackgroundTransparency = 0.85
    Sidebar.BackgroundColor3 = Color3.new(0,0,0)
    Sidebar.Parent = Main

    local TabContainer = Instance.new("Frame")
    TabContainer.Size = UDim2.new(1, -260, 1, -80)
    TabContainer.Position = UDim2.new(0, 240, 0, 70)
    TabContainer.BackgroundTransparency = 1
    TabContainer.Parent = Main

    -- Floating Toggle (Draggable)
    local Float = Instance.new("TextButton")
    Float.Size = UDim2.new(0, 60, 0, 60)
    Float.Position = UDim2.new(1, -85, 1, -85)
    Float.BackgroundColor3 = Theme.Accent
    Float.Text = "N"
    Float.Font = Enum.Font.GothamBold
    Float.TextColor3 = Color3.new(1,1,1)
    Float.Visible = false
    Float.Parent = UI
    Instance.new("UICorner", Float).CornerRadius = UDim.new(0, 18)
    makeDraggable(Float, Float)

    Float.MouseButton1Click:Connect(function()
        Main.Visible = not Main.Visible
    end)

    -- Loader Launch
    task.spawn(function()
        tween(BarFill, 1.5, {Size = UDim2.new(1, 0, 1, 0)})
        task.wait(1.7)
        tween(Loader, 0.8, {BackgroundTransparency = 1})
        tween(LoadStatus, 0.5, {TextTransparency = 1})
        task.wait(0.8)
        Loader:Destroy()
        Main.Visible = true
        Float.Visible = true
    end)

    local TabLib = {}

    function TabLib:AddTab(name)
        local Page = Instance.new("ScrollingFrame")
        Page.Size = UDim2.new(1, 0, 1, 0)
        Page.BackgroundTransparency = 1
        Page.ScrollBarThickness = 2
        Page.Visible = false
        Page.Parent = TabContainer

        local List = Instance.new("UIListLayout", Page)
        List.Padding = UDim.new(0, 10)

        local TabBtn = Instance.new("TextButton")
        TabBtn.Size = UDim2.new(1, -30, 0, 45)
        TabBtn.Text = name
        TabBtn.BackgroundColor3 = Theme.Darker
        TabBtn.TextColor3 = Theme.TextDim
        TabBtn.Font = Enum.Font.GothamBold
        TabBtn.Parent = Sidebar
        Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 12)

        TabBtn.MouseButton1Click:Connect(function()
            for _, v in pairs(TabContainer:GetChildren()) do v.Visible = false end
            Page.Visible = true
        end)

        local Elements = {}

        -- Section Header
        function Elements:AddSection(text)
            local Sec = Instance.new("TextLabel")
            Sec.Size = UDim2.new(1, 0, 0, 30)
            Sec.Text = text:upper()
            Sec.TextColor3 = Theme.Accent
            Sec.Font = Enum.Font.GothamBold
            Sec.TextSize = 10
            Sec.BackgroundTransparency = 1
            Sec.TextXAlignment = Enum.TextXAlignment.Left
            Sec.Parent = Page
        end

        -- Toggle Feature
        function Elements:AddToggle(text, default, callback)
            local Tgl = Instance.new("Frame")
            Tgl.Size = UDim2.new(1, -10, 0, 50)
            Tgl.BackgroundColor3 = Theme.Darker
            Tgl.Parent = Page
            Instance.new("UICorner", Tgl).CornerRadius = UDim.new(0, 12)

            local Label = Instance.new("TextLabel")
            Label.Text = text
            Label.Size = UDim2.new(0.5, 0, 1, 0)
            Label.Position = UDim2.new(0, 15, 0, 0)
            Label.TextColor3 = Theme.TextMain
            Label.BackgroundTransparency = 1
            Label.TextXAlignment = Enum.TextXAlignment.Left
            Label.Parent = Tgl

            local Switch = Instance.new("TextButton")
            Switch.Size = UDim2.new(0, 44, 0, 22)
            Switch.Position = UDim2.new(1, -60, 0.5, -11)
            Switch.BackgroundColor3 = default and Theme.Accent or Color3.fromRGB(47, 51, 77)
            Switch.Text = ""
            Switch.Parent = Tgl
            Instance.new("UICorner", Switch).CornerRadius = UDim.new(0, 20)

            local Circle = Instance.new("Frame")
            Circle.Size = UDim2.new(0, 16, 0, 16)
            Circle.Position = default and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)
            Circle.BackgroundColor3 = Color3.new(1,1,1)
            Circle.Parent = Switch
            Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)

            local state = default
            Switch.MouseButton1Click:Connect(function()
                state = not state
                tween(Switch, 0.3, {BackgroundColor3 = state and Theme.Accent or Color3.fromRGB(47, 51, 77)})
                tween(Circle, 0.3, {Position = state and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8)})
                callback(state)
            end)
        end

        -- Slider Feature
        function Elements:AddSlider(text, min, max, default, callback)
            local Sld = Instance.new("Frame")
            Sld.Size = UDim2.new(1, -10, 0, 60)
            Sld.BackgroundColor3 = Theme.Darker
            Sld.Parent = Page
            Instance.new("UICorner", Sld).CornerRadius = UDim.new(0, 12)

            local Label = Instance.new("TextLabel")
            Label.Text = text
            Label.Position = UDim2.new(0, 15, 0, 10)
            Label.TextColor3 = Theme.TextMain
            Label.BackgroundTransparency = 1
            Label.Parent = Sld

            local ValLabel = Instance.new("TextLabel")
            ValLabel.Text = tostring(default)
            ValLabel.Position = UDim2.new(1, -40, 0, 10)
            ValLabel.TextColor3 = Theme.Accent
            ValLabel.BackgroundTransparency = 1
            ValLabel.Parent = Sld

            local Bar = Instance.new("Frame")
            Bar.Size = UDim2.new(1, -30, 0, 4)
            Bar.Position = UDim2.new(0, 15, 1, -15)
            Bar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
            Bar.Parent = Sld

            local Fill = Instance.new("Frame")
            Fill.Size = UDim2.new((default - min)/(max - min), 0, 1, 0)
            Fill.BackgroundColor3 = Theme.Accent
            Fill.Parent = Bar
            
            -- Logic would go here for mouse movement
        end

        return Elements
    end

    return TabLib
end

return NexusLib
