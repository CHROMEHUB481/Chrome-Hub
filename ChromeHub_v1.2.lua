-- CHROME HUB V1.2
-- Roblox Studio LocalScript
-- UI shell inspired by the user's reference screenshots.
-- All controls below are interface placeholders; connect them only to
-- legitimate gameplay systems in your own Roblox experience.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local COLORS = {
    Background = Color3.fromRGB(8, 7, 10),
    Sidebar = Color3.fromRGB(15, 12, 17),
    Card = Color3.fromRGB(20, 16, 22),
    CardAlt = Color3.fromRGB(27, 21, 29),
    Pink = Color3.fromRGB(255, 65, 190), -- replaced below
    Purple = Color3.fromRGB(166, 88, 255),
    White = Color3.fromRGB(245, 240, 248),
    Muted = Color3.fromRGB(153, 143, 158),
    Track = Color3.fromRGB(43, 34, 46),
}
COLORS.Pink = Color3.fromRGB(255, 65, 190)

local function create(className, properties, parent)
    local object = Instance.new(className)
    for key, value in pairs(properties or {}) do
        object[key] = value
    end
    object.Parent = parent
    return object
end

local function corner(parent, radius)
    create("UICorner", {CornerRadius = UDim.new(0, radius or 10)}, parent)
end

local function stroke(parent, color, transparency)
    return create("UIStroke", {
        Color = color or COLORS.Purple,
        Transparency = transparency or 0.75,
        Thickness = 1,
    }, parent)
end

local function gradient(parent)
    create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, COLORS.Pink),
            ColorSequenceKeypoint.new(1, COLORS.Purple),
        }),
    }, parent)
end

local screen = create("ScreenGui", {
    Name = "ChromeHub",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, playerGui)

-- INTRO
local intro = create("Frame", {
    Name = "Intro",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = COLORS.Background,
    BorderSizePixel = 0,
}, screen)

local introLogo = create("TextLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.43),
    Size = UDim2.fromOffset(500, 75),
    Font = Enum.Font.GothamBlack,
    Text = "CHROME HUB",
    TextSize = 46,
    TextColor3 = COLORS.White,
    TextTransparency = 1,
}, intro)
gradient(introLogo)

local introSub = create("TextLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.51),
    Size = UDim2.fromOffset(400, 28),
    Font = Enum.Font.GothamMedium,
    Text = "WELCOME TO THE FUTURE",
    TextSize = 12,
    TextColor3 = COLORS.Muted,
    TextTransparency = 1,
}, intro)

local barBack = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.59),
    Size = UDim2.fromOffset(280, 5),
    BackgroundColor3 = COLORS.Track,
    BorderSizePixel = 0,
}, intro)
corner(barBack, 5)

local bar = create("Frame", {
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = COLORS.Pink,
    BorderSizePixel = 0,
}, barBack)
corner(bar, 5)
gradient(bar)

local introStatus = create("TextLabel", {
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.635),
    Size = UDim2.fromOffset(300, 24),
    Font = Enum.Font.Gotham,
    Text = "INITIALIZING CHROME HUB...",
    TextSize = 11,
    TextColor3 = COLORS.Muted,
}, intro)

TweenService:Create(introLogo, TweenInfo.new(0.8), {TextTransparency = 0}):Play()
TweenService:Create(introSub, TweenInfo.new(1), {TextTransparency = 0}):Play()
TweenService:Create(bar, TweenInfo.new(2.5, Enum.EasingStyle.Quart), {
    Size = UDim2.fromScale(1, 1)
}):Play()

local function buildDashboard()
    if not intro.Parent then return end
    intro:Destroy()

    local root = create("Frame", {
        Name = "Dashboard",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0.88, 0, 0.86, 0),
        BackgroundColor3 = COLORS.Background,
        BorderSizePixel = 0,
    }, screen)
    corner(root, 16)
    stroke(root, COLORS.Purple, 0.72)

    local scale = create("UIScale", {Scale = 1}, root)
    local camera = workspace.CurrentCamera
    local function resize()
        if camera then
            local width = camera.ViewportSize.X
            scale.Scale = math.clamp(width / 1250, 0.68, 1)
        end
    end
    resize()
    if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(resize) end

    -- SIDEBAR
    local sidebar = create("Frame", {
        Name = "Sidebar",
        Size = UDim2.new(0, 205, 1, 0),
        BackgroundColor3 = COLORS.Sidebar,
        BorderSizePixel = 0,
    }, root)
    corner(sidebar, 16)

    create("TextLabel", {
        Position = UDim2.fromOffset(20, 18),
        Size = UDim2.new(1, -35, 0, 34),
        BackgroundTransparency = 1,
        Text = "CHROME HUB",
        TextColor3 = COLORS.White,
        Font = Enum.Font.GothamBlack,
        TextSize = 20,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, sidebar)

    create("TextLabel", {
        Position = UDim2.fromOffset(21, 49),
        Size = UDim2.new(1, -35, 0, 20),
        BackgroundTransparency = 1,
        Text = "VERSION 1.2",
        TextColor3 = COLORS.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, sidebar)

    local nav = create("ScrollingFrame", {
        Position = UDim2.fromOffset(10, 88),
        Size = UDim2.new(1, -20, 1, -160),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = COLORS.Purple,
        CanvasSize = UDim2.new(0, 0, 0, 650),
    }, sidebar)

    local navLayout = create("UIListLayout", {
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, nav)

    local sections = {
        {title = "MAIN", items = {"Home", "Info", "Safety", "Live", "Builds"}},
        {title = "OFFENSE", items = {"Shooting", "Meter", "Dribbling", "Combos"}},
        {title = "DEFENSE", items = {"Guarding", "Steals", "Block & Rebound", "Practice"}},
        {title = "PLAYER", items = {"Movement", "Glides", "Visuals", "Camera"}},
        {title = "OTHER", items = {"Settings"}},
    }

    local content = create("Frame", {
        Position = UDim2.new(0, 205, 0, 0),
        Size = UDim2.new(1, -205, 1, 0),
        BackgroundTransparency = 1,
    }, root)

    local header = create("Frame", {
        Position = UDim2.fromOffset(22, 12),
        Size = UDim2.new(1, -44, 0, 54),
        BackgroundTransparency = 1,
    }, content)

    local pageTitle = create("TextLabel", {
        Size = UDim2.new(1, -190, 1, 0),
        BackgroundTransparency = 1,
        Text = "⌂   HOME",
        TextColor3 = COLORS.White,
        Font = Enum.Font.GothamBlack,
        TextSize = 25,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)

    local search = create("TextBox", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(155, 36),
        BackgroundColor3 = COLORS.Card,
        Text = "",
        PlaceholderText = "⌕  search...",
        PlaceholderColor3 = COLORS.Muted,
        TextColor3 = COLORS.White,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        ClearTextOnFocus = false,
    }, header)
    corner(search, 9)

    local pageBody = create("ScrollingFrame", {
        Position = UDim2.fromOffset(20, 72),
        Size = UDim2.new(1, -40, 1, -90),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = COLORS.Purple,
        CanvasSize = UDim2.new(0, 0, 0, 700),
    }, content)

    local grid = create("UIGridLayout", {
        CellSize = UDim2.new(0.5, -9, 0, 190),
        CellPadding = UDim2.fromOffset(14, 14),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, pageBody)

    local function addCard(title, subtitle, order)
        local card = create("Frame", {
            LayoutOrder = order,
            BackgroundColor3 = COLORS.Card,
            BorderSizePixel = 0,
        }, pageBody)
        corner(card, 13)
        stroke(card, COLORS.Purple, 0.9)

        create("TextLabel", {
            Position = UDim2.fromOffset(17, 12),
            Size = UDim2.new(1, -34, 0, 27),
            BackgroundTransparency = 1,
            Text = "✦   " .. string.upper(title),
            TextColor3 = COLORS.White,
            Font = Enum.Font.GothamBold,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)

        create("TextLabel", {
            Position = UDim2.fromOffset(17, 48),
            Size = UDim2.new(1, -34, 0, 42),
            BackgroundTransparency = 1,
            Text = subtitle,
            TextColor3 = COLORS.Muted,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
        }, card)

        return card
    end

    local function showPage(name)
        pageTitle.Text = "✦   " .. string.upper(name)
        for _, child in ipairs(pageBody:GetChildren()) do
            if child:IsA("Frame") then child:Destroy() end
        end

        if name == "Home" then
            local welcome = addCard("Welcome", "Welcome to Chrome Hub. Your new dashboard is ready.", 1)
            local status = addCard("Status", "Chrome Hub V1.2  •  Interface initialized", 2)
            local quick = addCard("Quick Access", "Choose a category from the sidebar to explore the interface.", 3)
            local theme = addCard("Appearance", "Black base with neon pink and purple accents.", 4)
        elseif name == "Shooting" then
            -- UI-only shooting preferences. These controls do not call game
            -- remotes or automate gameplay; connect them only to systems in
            -- an experience you own and are authorized to develop.
            local timingEnabled = false
            local humanizeEnabled = true
            local greenChance = 50
            local selectedMeter = "Vertical"

            local function addToggle(card, label, description, initial, y, callback)
                create("TextLabel", {
                    Position = UDim2.fromOffset(16, y),
                    Size = UDim2.new(1, -105, 0, 22),
                    BackgroundTransparency = 1,
                    Text = label,
                    TextColor3 = COLORS.White,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, card)
                create("TextLabel", {
                    Position = UDim2.fromOffset(16, y + 21),
                    Size = UDim2.new(1, -105, 0, 28),
                    BackgroundTransparency = 1,
                    Text = description,
                    TextColor3 = COLORS.Muted,
                    Font = Enum.Font.Gotham,
                    TextSize = 10,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                }, card)
                local on = initial
                local button = create("TextButton", {
                    Position = UDim2.new(1, -78, 0, y + 5),
                    Size = UDim2.fromOffset(60, 27),
                    BackgroundColor3 = on and COLORS.Purple or COLORS.Track,
                    Text = on and "ON" or "OFF",
                    TextColor3 = COLORS.White,
                    Font = Enum.Font.GothamBold,
                    TextSize = 10,
                    AutoButtonColor = true,
                }, card)
                corner(button, 8)
                button.MouseButton1Click:Connect(function()
                    on = not on
                    button.Text = on and "ON" or "OFF"
                    button.BackgroundColor3 = on and COLORS.Purple or COLORS.Track
                    if callback then callback(on) end
                end)
            end

            local function addValueControl(card, label, value, y, minimum, maximum, callback)
                create("TextLabel", {
                    Position = UDim2.fromOffset(16, y),
                    Size = UDim2.new(1, -32, 0, 22),
                    BackgroundTransparency = 1,
                    Text = label,
                    TextColor3 = COLORS.White,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                }, card)
                local valueLabel = create("TextLabel", {
                    Position = UDim2.new(1, -62, 0, y),
                    Size = UDim2.fromOffset(46, 22),
                    BackgroundTransparency = 1,
                    Text = tostring(value) .. "%",
                    TextColor3 = COLORS.Pink,
                    Font = Enum.Font.GothamBold,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Right,
                }, card)
                local minus = create("TextButton", {
                    Position = UDim2.fromOffset(16, y + 38),
                    Size = UDim2.fromOffset(34, 27),
                    BackgroundColor3 = COLORS.Track,
                    Text = "−",
                    TextColor3 = COLORS.White,
                    Font = Enum.Font.GothamBold,
                    TextSize = 16,
                }, card)
                corner(minus, 7)
                local plus = create("TextButton", {
                    Position = UDim2.fromOffset(58, y + 38),
                    Size = UDim2.fromOffset(34, 27),
                    BackgroundColor3 = COLORS.Track,
                    Text = "+",
                    TextColor3 = COLORS.White,
                    Font = Enum.Font.GothamBold,
                    TextSize = 16,
                }, card)
                corner(plus, 7)
                local function update(delta)
                    value = math.clamp(value + delta, minimum, maximum)
                    valueLabel.Text = tostring(value) .. "%"
                    if callback then callback(value) end
                end
                minus.MouseButton1Click:Connect(function() update(-5) end)
                plus.MouseButton1Click:Connect(function() update(5) end)
            end

            local timingCard = addCard("Perfect Timing", "Local preference toggle for your own experience.", 1)
            addToggle(timingCard, "Enable timing option", "UI setting only — no automatic input is sent.", timingEnabled, 112, function(value)
                timingEnabled = value
            end)

            local humanCard = addCard("Humanize", "Adjust the local configuration preference.", 2)
            addToggle(humanCard, "Humanize", "Visual preference placeholder for your own game.", humanizeEnabled, 112, function(value)
                humanizeEnabled = value
            end)

            local chanceCard = addCard("Green Chance", "Adjust this display value with the plus and minus buttons.", 3)
            addValueControl(chanceCard, "Green chance", greenChance, 112, 0, 100, function(value)
                greenChance = value
            end)

            local meterCard = addCard("Meter Type", "Choose a meter label for your own experience settings.", 4)
            local meterNames = {"Vertical", "Rocket", "Bat", "Funnel", "Hoop", "Roblox"}
            local meterButton = create("TextButton", {
                Position = UDim2.fromOffset(16, 112),
                Size = UDim2.new(1, -32, 0, 34),
                BackgroundColor3 = COLORS.CardAlt,
                Text = "‹     " .. selectedMeter .. "     ›",
                TextColor3 = COLORS.White,
                Font = Enum.Font.GothamBold,
                TextSize = 12,
            }, meterCard)
            corner(meterButton, 8)
            local meterIndex = 1
            meterButton.MouseButton1Click:Connect(function()
                meterIndex = (meterIndex % #meterNames) + 1
                selectedMeter = meterNames[meterIndex]
                meterButton.Text = "‹     " .. selectedMeter .. "     ›"
            end)

        elseif name == "Settings" then
            addCard("Interface", "UI preferences and appearance controls will live here.", 1)
            addCard("Configurations", "Save and load settings for your own experience here.", 2)
        else
            addCard(name, "This section is ready for its own legitimate game or experience features.", 1)
            addCard("Coming next", "We can build this section out in the next source update.", 2)
        end
        pageBody.CanvasPosition = Vector2.zero
    end

    local order = 0
    for _, section in ipairs(sections) do
        order += 1
        local label = create("TextLabel", {
            LayoutOrder = order,
            Size = UDim2.new(1, -4, 0, 25),
            BackgroundTransparency = 1,
            Text = section.title,
            TextColor3 = COLORS.Muted,
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, nav)

        for _, item in ipairs(section.items) do
            order += 1
            local button = create("TextButton", {
                LayoutOrder = order,
                Size = UDim2.new(1, -4, 0, 36),
                BackgroundColor3 = COLORS.Sidebar,
                Text = "   " .. item,
                TextColor3 = COLORS.Muted,
                Font = Enum.Font.GothamMedium,
                TextSize = 13,
                TextXAlignment = Enum.TextXAlignment.Left,
                AutoButtonColor = false,
            }, nav)
            corner(button, 8)

            button.MouseEnter:Connect(function()
                if button:GetAttribute("Selected") ~= true then
                    TweenService:Create(button, TweenInfo.new(0.12), {
                        BackgroundColor3 = COLORS.CardAlt,
                        TextColor3 = COLORS.White,
                    }):Play()
                end
            end)
            button.MouseLeave:Connect(function()
                if button:GetAttribute("Selected") ~= true then
                    TweenService:Create(button, TweenInfo.new(0.12), {
                        BackgroundColor3 = COLORS.Sidebar,
                        TextColor3 = COLORS.Muted,
                    }):Play()
                end
            end)
            button.MouseButton1Click:Connect(function()
                for _, other in ipairs(nav:GetChildren()) do
                    if other:IsA("TextButton") then
                        other:SetAttribute("Selected", false)
                        other.BackgroundColor3 = COLORS.Sidebar
                        other.TextColor3 = COLORS.Muted
                    end
                end
                button:SetAttribute("Selected", true)
                button.BackgroundColor3 = COLORS.CardAlt
                button.TextColor3 = COLORS.Pink
                showPage(item)
            end)
        end
    end

    local profileLine = create("Frame", {
        Position = UDim2.new(0, 15, 1, -62),
        Size = UDim2.new(1, -30, 0, 1),
        BackgroundColor3 = COLORS.Track,
        BorderSizePixel = 0,
    }, sidebar)

    create("TextLabel", {
        Position = UDim2.new(0, 18, 1, -51),
        Size = UDim2.new(1, -30, 0, 22),
        BackgroundTransparency = 1,
        Text = string.upper(player.DisplayName),
        TextColor3 = COLORS.White,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, sidebar)

    create("TextLabel", {
        Position = UDim2.new(0, 18, 1, -29),
        Size = UDim2.new(1, -30, 0, 18),
        BackgroundTransparency = 1,
        Text = "CHROME HUB MEMBER",
        TextColor3 = COLORS.Pink,
        Font = Enum.Font.Gotham,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, sidebar)

    -- Default selected page
    for _, child in ipairs(nav:GetChildren()) do
        if child:IsA("TextButton") and child.Text:find("Home") then
            child:SetAttribute("Selected", true)
            child.BackgroundColor3 = COLORS.CardAlt
            child.TextColor3 = COLORS.Pink
        end
    end
    showPage("Home")
end

task.delay(2.7, buildDashboard)
print("CHROME HUB V1.2 - INTRO READY")
