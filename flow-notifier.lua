-- Garama UI (Fake Interface)

repeat
    task.wait()
until game:IsLoaded()

local Players = game:GetService('Players')
local TweenService = game:GetService('TweenService')
local UIS = game:GetService('UserInputService')
local RunService = game:GetService('RunService')
local lp = Players.LocalPlayer
local playerGui

if type(gethui) == 'function' then
    local ok, hui = pcall(function()
        return gethui()
    end)

    if ok and hui then
        playerGui = hui
    end
end
if not playerGui then
    local ok, coreGui = pcall(function()
        return game:GetService('CoreGui')
    end)

    if ok and coreGui then
        playerGui = coreGui
    end
end
if not playerGui then
    playerGui = lp:WaitForChild('PlayerGui')
end

local cam

pcall(function()
    cam = workspace.CurrentCamera
end)

local viewportSize = (cam and cam.ViewportSize) or Vector2.new(1920, 1080)
local mobile = UIS.TouchEnabled
local currentScale = mobile and 0.85 or 1

local theme = {
    bg = Color3.fromRGB(10, 11, 16),
    topBg = Color3.fromRGB(14, 16, 22),
    sidebarBg = Color3.fromRGB(12, 13, 18),
    stroke = Color3.fromRGB(35, 40, 55),
    text = Color3.fromRGB(245, 245, 250),
    textDark = Color3.fromRGB(150, 160, 180),
    muted = Color3.fromRGB(110, 120, 140),
    accent = Color3.fromRGB(0, 180, 255),
    accentHover = Color3.fromRGB(60, 210, 255),
    green = Color3.fromRGB(20, 220, 130),
    yellow = Color3.fromRGB(255, 215, 0),
    font = Enum.Font.GothamMedium,
    fontBold = Enum.Font.GothamBold,
    fontLight = Enum.Font.Gotham,
}

local state = {
    tab = 'Logs',
}

local function create(class, properties)
    local inst = Instance.new(class)

    for k, v in pairs(properties or {})do
        if k ~= 'Parent' then
            pcall(function()
                inst[k] = v
            end)
        end
    end

    if class == 'UIStroke' then
        pcall(function()
            inst.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        end)
    end
    if class == 'TextLabel' or class == 'TextButton' or class == 'TextBox' then
        pcall(function()
            inst.LineHeight = 1.1
        end)
    end
    if properties and properties.Parent then
        inst.Parent = properties.Parent
    end

    return inst
end
local function tween(obj, props, time, easingStyle, easingDir)
    if not obj or not obj.Parent then
        return
    end

    local tInfo = TweenInfo.new(time or 0.35, easingStyle or Enum.EasingStyle.Quint, easingDir or Enum.EasingDirection.Out)

    pcall(function()
        TweenService:Create(obj, tInfo, props):Play()
    end)
end

-- ===== ScreenGui =====
local gui = create('ScreenGui', {
    Name = 'GaramaUI',
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent = playerGui,
})
local fullSize = mobile and UDim2.new(0, 500, 0, 320) or UDim2.new(0, 680, 0, 440)
local main = create('Frame', {
    Name = 'Main',
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = fullSize,
    BackgroundColor3 = theme.bg,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 1,
    Parent = gui,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 28),
    Parent = main,
})

local uiScale = create('UIScale', {
    Scale = currentScale,
    Parent = main,
})

create('UIGradient', {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 17, 24)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 14)),
    }),
    Rotation = 150,
    Parent = main,
})

local aura1 = create('ImageLabel', {
    Size = UDim2.new(1.5, 0, 1.5, 0),
    Position = UDim2.new(-0.25, 0, -0.25, 0),
    BackgroundTransparency = 1,
    Image = 'rbxassetid://12224031644',
    ImageColor3 = theme.accent,
    ImageTransparency = 0.5,
    ZIndex = 1,
    Parent = main,
})
local aura2 = create('ImageLabel', {
    Size = UDim2.new(1.2, 0, 1.2, 0),
    Position = UDim2.new(0.1, 0, 0.1, 0),
    BackgroundTransparency = 1,
    Image = 'rbxassetid://12224031644',
    ImageColor3 = theme.yellow,
    ImageTransparency = 0.5,
    ZIndex = 1,
    Parent = main,
})

task.spawn(function()
    local r = 0

    RunService.Heartbeat:Connect(function(dt)
        r = (r + dt * 3) % 360

        pcall(function()
            if aura1 then
                aura1.Rotation = r
            end
        end)
        pcall(function()
            if aura2 then
                aura2.Rotation = -r * 0.7
            end
        end)
    end)
end)

local mainStroke = create('UIStroke', {
    Color = theme.accent,
    Transparency = 0.4,
    Thickness = 1.5,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    Parent = main,
})

-- ===== Sidebar =====
local sidebarWidth = mobile and 120 or 160
local sidebar = create('Frame', {
    Size = UDim2.new(0, sidebarWidth, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(8, 9, 14),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = main,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 28),
    Parent = sidebar,
})
create('Frame', {
    Size = UDim2.new(0, 28, 1, 0),
    Position = UDim2.new(1, -28, 0, 0),
    BackgroundColor3 = Color3.fromRGB(8, 9, 14),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = sidebar,
})

local sepLine = create('Frame', {
    Size = UDim2.new(0, 1, 0.9, 0),
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    BackgroundColor3 = theme.accent,
    BackgroundTransparency = 0.7,
    BorderSizePixel = 0,
    ZIndex = 3,
    Parent = sidebar,
})

create('UICorner', {
    CornerRadius = UDim.new(1, 0),
    Parent = sepLine,
})

local contentArea = create('Frame', {
    Size = UDim2.new(1, -(sidebarWidth + 4), 1, 0),
    Position = UDim2.new(0, sidebarWidth + 4, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 2,
    Parent = main,
})

-- ===== Brand Box =====
local brandBox = create('Frame', {
    Size = UDim2.new(1, 0, 0, 60),
    BackgroundTransparency = 1,
    ZIndex = 3,
    Parent = sidebar,
})

create('TextLabel', {
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(0, 16, 0, 0),
    BackgroundTransparency = 1,
    Text = 'FLOW',
    TextColor3 = Color3.fromRGB(255, 255, 255),
    TextSize = 18,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = brandBox,
})

local statusDot = create('Frame', {
    Size = UDim2.new(0, 6, 0, 6),
    Position = UDim2.new(0, 16, 0, 44),
    BackgroundColor3 = theme.green,
    BorderSizePixel = 0,
    ZIndex = 4,
    Parent = brandBox,
})

create('UICorner', {
    CornerRadius = UDim.new(1, 0),
    Parent = statusDot,
})

local statusLabel = create('TextLabel', {
    Size = UDim2.new(1, -30, 0, 16),
    Position = UDim2.new(0, 28, 0, 39),
    BackgroundTransparency = 1,
    Text = 'Connected',
    TextColor3 = theme.green,
    TextSize = 11,
    Font = theme.font,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = brandBox,
})

-- ===== Server Info Box =====
local infoBox = create('Frame', {
    Size = UDim2.new(1, -32, 0, 92),
    Position = UDim2.new(0, 16, 0, 66),
    BackgroundColor3 = Color3.fromRGB(18, 20, 28),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
    ZIndex = 3,
    Parent = sidebar,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 12),
    Parent = infoBox,
})
create('UIStroke', {
    Color = Color3.fromRGB(40, 45, 60),
    Transparency = 0.3,
    Thickness = 1,
    Parent = infoBox,
})

local infoTitle = create('TextLabel', {
    Size = UDim2.new(1, -16, 0, 14),
    Position = UDim2.new(0, 16, 0, 8),
    BackgroundTransparency = 1,
    Text = 'SERVER INFO',
    TextColor3 = theme.muted,
    TextSize = 10,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = infoBox,
})

local speedLabel = create('TextLabel', {
    Size = UDim2.new(1, -16, 0, 24),
    Position = UDim2.new(0, 16, 0, 24),
    BackgroundTransparency = 1,
    Text = '560M/s',
    TextColor3 = theme.accentHover,
    TextSize = 20,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = infoBox,
})

local playersLabel = create('TextLabel', {
    Size = UDim2.new(1, -16, 0, 18),
    Position = UDim2.new(0, 16, 0, 54),
    BackgroundTransparency = 1,
    Text = '7 players',
    TextColor3 = theme.textDark,
    TextSize = 13,
    Font = theme.font,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = infoBox,
})

-- ===== Tabs =====
local navContainer = create('Frame', {
    Size = UDim2.new(1, 0, 1, -152),
    Position = UDim2.new(0, 0, 0, 170),
    BackgroundTransparency = 1,
    ZIndex = 3,
    Parent = sidebar,
})

create('UIListLayout', {
    Padding = UDim.new(0, 4),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    Parent = navContainer,
})

local activePill = create('Frame', {
    Size = UDim2.new(1, -16, 0, 36),
    Position = UDim2.new(0, 8, 0, 0),
    BackgroundColor3 = theme.accent,
    BackgroundTransparency = 0.8,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = sidebar,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 8),
    Parent = activePill,
})

create('UIStroke', {
    Color = theme.accent,
    Transparency = 0.3,
    Thickness = 1,
    Parent = activePill,
})

local tabs = {}
local pages = {}
local tabOrder = {
    Logs = 0,
    History = 1,
}

local function updateTabs()
    for name, btn in pairs(tabs)do
        local isSelected = (name == state.tab)

        if isSelected then
            tween(btn, {
                TextColor3 = theme.text,
                BackgroundTransparency = 1,
            })

            btn.Font = theme.fontBold

            local yOff = 170 + ((tabOrder[name] or 0) * 40)

            tween(activePill, {
                Position = UDim2.new(0, 8, 0, yOff),
                Size = UDim2.new(1, -16, 0, 36),
            }, 0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        else
            tween(btn, {
                TextColor3 = theme.textDark,
            })

            btn.Font = theme.font
        end
        if pages[name] then
            if isSelected then
                pages[name].Visible = true
                pages[name].GroupTransparency = 1

                tween(pages[name], {GroupTransparency = 0}, 0.3)
            else
                pages[name].Visible = false
            end
        end
    end
end

for _, tabName in ipairs({
    'Logs',
    'History',
})do
    local btn = create('TextButton', {
        Size = UDim2.new(1, -20, 0, 36),
        BackgroundTransparency = 1,
        Text = tabName,
        TextColor3 = theme.textDark,
        TextSize = 13,
        Font = theme.font,
        AutoButtonColor = false,
        ZIndex = 4,
        Parent = navContainer,
    })

    btn.MouseEnter:Connect(function()
        if tabName ~= state.tab then
            tween(btn, {
                TextColor3 = theme.text,
            })
        end
    end)
    btn.MouseLeave:Connect(function()
        if tabName ~= state.tab then
            tween(btn, {
                TextColor3 = theme.textDark,
            })
        end
    end)
    btn.MouseButton1Click:Connect(function()
        state.tab = tabName

        updateTabs()
    end)

    tabs[tabName] = btn
end

-- ===== Hide / Open UI =====
local minimizeBtn = create('TextButton', {
    Size = UDim2.new(1, -24, 0, 34),
    Position = UDim2.new(0, 12, 1, -42),
    BackgroundColor3 = Color3.fromRGB(25, 28, 38),
    BackgroundTransparency = 0.4,
    Text = 'Hide UI',
    TextColor3 = theme.textDark,
    TextSize = 12,
    Font = theme.fontBold,
    AutoButtonColor = false,
    ZIndex = 4,
    Parent = sidebar,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 10),
    Parent = minimizeBtn,
})
create('UIStroke', {
    Color = Color3.fromRGB(40, 45, 60),
    Transparency = 0.4,
    Thickness = 1,
    Parent = minimizeBtn,
})
minimizeBtn.MouseEnter:Connect(function()
    tween(minimizeBtn, {
        BackgroundTransparency = 0.1,
        TextColor3 = theme.text,
    })
end)
minimizeBtn.MouseLeave:Connect(function()
    tween(minimizeBtn, {
        BackgroundTransparency = 0.4,
        TextColor3 = theme.textDark,
    })
end)

local openBtnFrame = create('Frame', {
    Size = UDim2.new(0, 52, 0, 52),
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundColor3 = Color3.fromRGB(12, 13, 18),
    BackgroundTransparency = 0.1,
    Visible = false,
    ZIndex = 100,
    Parent = gui,
})

create('UICorner', {
    CornerRadius = UDim.new(1, 0),
    Parent = openBtnFrame,
})

create('UIStroke', {
    Color = theme.accent,
    Transparency = 0.2,
    Thickness = 2,
    Parent = openBtnFrame,
})

local openBtn = create('TextButton', {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = 'FW',
    TextColor3 = theme.accent,
    Font = theme.fontBold,
    TextSize = 16,
    Parent = openBtnFrame,
})

minimizeBtn.MouseButton1Click:Connect(function()
    tween(uiScale, {Scale = 0}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    task.delay(0.4, function()
        main.Visible = false
        openBtnFrame.Visible = true
        openBtnFrame.Size = UDim2.new(0, 0, 0, 0)

        tween(openBtnFrame, {
            Size = UDim2.new(0, 50, 0, 50),
        }, 0.4, Enum.EasingStyle.Back)
    end)
end)

local obDragging, obHasDragged, obDragStart, obStartPos = false, false, nil, nil

openBtn.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        obDragging = true
        obHasDragged = false
        obDragStart = inp.Position
        obStartPos = openBtnFrame.Position
    end
end)
UIS.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        obDragging = false
    end
end)
UIS.InputChanged:Connect(function(inp)
    if obDragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - obDragStart

        if d.Magnitude > 10 then
            obHasDragged = true
            openBtnFrame.Position = UDim2.new(obStartPos.X.Scale, obStartPos.X.Offset + d.X, obStartPos.Y.Scale, obStartPos.Y.Offset + d.Y)
        end
    end
end)
openBtn.MouseButton1Click:Connect(function()
    if not obHasDragged then
        tween(openBtnFrame, {
            Size = UDim2.new(0, 0, 0, 0),
        }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
        task.delay(0.3, function()
            openBtnFrame.Visible = false
            main.Visible = true

            tween(uiScale, {Scale = currentScale}, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end)
    end
end)

-- ===== Drag window =====
local topDrag = create('TextButton', {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = '',
    ZIndex = 10,
    Parent = main,
})
local dragging, dragStart, startPos = false, nil, nil

topDrag.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inp.Position
        startPos = main.Position
    end
end)
topDrag.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
UIS.InputChanged:Connect(function(inp)
    if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = (inp.Position - dragStart) / uiScale.Scale

        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

-- ===== Logs Page =====
local logsPage = create('CanvasGroup', {
    Size = UDim2.new(1, -32, 1, -32),
    Position = UDim2.new(0, 16, 0, 16),
    BackgroundTransparency = 1,
    ZIndex = 2,
    Parent = contentArea,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 3),
    PaddingBottom = UDim.new(0, 3),
    PaddingLeft = UDim.new(0, 3),
    PaddingRight = UDim.new(0, 3),
    Parent = logsPage,
})

pages.Logs = logsPage

local controlsRow = create('Frame', {
    Size = UDim2.new(1, 0, 0, 44),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 3,
    Parent = logsPage,
})

local feedHeaderRow = create('Frame', {
    Size = UDim2.new(1, 0, 0, 20),
    Position = UDim2.new(0, 0, 0, 52),
    BackgroundTransparency = 1,
    ZIndex = 3,
    Parent = logsPage,
})
local feedLabel = create('TextLabel', {
    Size = UDim2.new(0, 80, 1, 0),
    BackgroundTransparency = 1,
    Text = 'LIVE FEED',
    TextColor3 = theme.accent,
    TextSize = 11,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 4,
    Parent = feedHeaderRow,
})
local detectedText = create('TextLabel', {
    AnchorPoint = Vector2.new(1, 0),
    Position = UDim2.new(1, -56, 0, 0),
    Size = UDim2.new(0, 80, 1, 0),
    BackgroundTransparency = 1,
    Text = '1 detected',
    TextColor3 = theme.muted,
    TextSize = 11,
    Font = theme.font,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 4,
    Parent = feedHeaderRow,
})

local feedContainer = create('Frame', {
    Size = UDim2.new(1, 0, 1, -76),
    Position = UDim2.new(0, 0, 0, 76),
    BackgroundColor3 = Color3.fromRGB(12, 13, 18),
    BackgroundTransparency = 0.5,
    BorderSizePixel = 0,
    ZIndex = 2,
    Parent = logsPage,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 12),
    Parent = feedContainer,
})
create('UIStroke', {
    Color = theme.stroke,
    Transparency = 0.5,
    Thickness = 1,
    Parent = feedContainer,
})

local feedScroll = create('ScrollingFrame', {
    Size = UDim2.new(1, -8, 1, -8),
    Position = UDim2.new(0, 4, 0, 4),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = theme.accent,
    ZIndex = 3,
    Parent = feedContainer,
})
local feedLayout = create('UIListLayout', {
    Padding = UDim.new(0, 8),
    Parent = feedScroll,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 4),
    PaddingBottom = UDim.new(0, 4),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim2.new(0, 4),
    Parent = feedScroll,
})

-- ===== Fake Log Entry: garama | 560M/s | 7 players =====
local rCol = Color3.fromRGB(255, 215, 0)

local wrapper = create('Frame', {
    Name = 'EntryWrapper',
    Size = UDim2.new(1, 0, 0, 48),
    BackgroundTransparency = 1,
    Parent = feedScroll,
})

local card = create('Frame', {
    Size = UDim2.new(1, -4, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(20, 22, 30),
    BackgroundTransparency = 0.2,
    ZIndex = 4,
    Parent = wrapper,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 14),
    Parent = card,
})

local cStroke = create('UIStroke', {
    Color = Color3.fromRGB(40, 45, 60),
    Thickness = 1,
    Parent = card,
})
local glow = create('ImageLabel', {
    Name = 'Glow',
    Size = UDim2.new(1, 20, 1, 20),
    Position = UDim2.new(0, -10, 0, -10),
    BackgroundTransparency = 1,
    Image = 'rbxassetid://1316045217',
    ImageColor3 = rCol,
    ImageTransparency = 0.75,
    ScaleType = Enum.ScaleType.Slice,
    SliceCenter = Rect.new(10, 10, 118, 118),
    ZIndex = 3,
    Parent = card,
})
local sideLine = create('Frame', {
    Name = 'SideLine',
    Size = UDim2.new(0, 6, 1, -16),
    Position = UDim2.new(0, 6, 0, 8),
    BackgroundColor3 = rCol,
    BorderSizePixel = 0,
    ZIndex = 5,
    Parent = card,
})

create('UICorner', {
    CornerRadius = UDim.new(1, 0),
    Parent = sideLine,
})

create('TextLabel', {
    Name = 'NameLabel',
    Size = UDim2.new(1, -150, 0, 18),
    Position = UDim2.new(0, 24, 0, 6),
    BackgroundTransparency = 1,
    Text = 'garama',
    TextColor3 = rCol,
    TextScaled = true,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    ZIndex = 5,
    Parent = card,
})

create('TextLabel', {
    Size = UDim2.new(1, -150, 0, 14),
    Position = UDim2.new(0, 24, 0, 26),
    BackgroundTransparency = 1,
    Text = '$560M/s    7 players',
    TextColor3 = theme.textDark,
    TextScaled = true,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 5,
    Parent = card,
})

local actionFrame = create('Frame', {
    Size = UDim2.new(0, 104, 1, 0),
    Position = UDim2.new(1, -108, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 6,
    Parent = card,
})

-- Botão Join AMARELO (não faz nada ao clicar)
local jBtn = create('TextButton', {
    Name = 'JoinBtn',
    Size = UDim2.new(0, 47, 0, 26),
    Position = UDim2.new(0, 0, 0.5, -13),
    BackgroundColor3 = theme.yellow,
    Text = 'JOIN',
    TextColor3 = Color3.fromRGB(0, 0, 0),
    TextSize = 10,
    Font = theme.fontBold,
    AutoButtonColor = true,
    ZIndex = 7,
    Parent = actionFrame,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 6),
    Parent = jBtn,
})

local fBtn = create('TextButton', {
    Size = UDim2.new(0, 47, 0, 26),
    Position = UDim2.new(0, 53, 0.5, -13),
    BackgroundColor3 = theme.accent,
    Text = 'FORCE',
    TextColor3 = Color3.fromRGB(0, 0, 0),
    TextSize = 10,
    Font = theme.fontBold,
    AutoButtonColor = true,
    ZIndex = 7,
    Parent = actionFrame,
})

create('UICorner', {
    CornerRadius = UDim.new(0, 6),
    Parent = fBtn,
})

-- Nenhum dos botões faz nada (sem teleport, sem kick, sem mensagem)

card.MouseEnter:Connect(function()
    tween(cStroke, {
        Color = rCol,
        Transparency = 0,
    }, 0.25)
    tween(glow, {ImageTransparency = 0.5}, 0.25)
    tween(card, {BackgroundTransparency = 0.05}, 0.25)
end)
card.MouseLeave:Connect(function()
    tween(cStroke, {
        Color = Color3.fromRGB(40, 45, 60),
        Transparency = 0,
    }, 0.25)
    tween(glow, {ImageTransparency = 0.75}, 0.25)
    tween(card, {BackgroundTransparency = 0.2}, 0.25)
end)

-- ===== History Page =====
local histPage = create('CanvasGroup', {
    Size = UDim2.new(1, -32, 1, -32),
    Position = UDim2.new(0, 16, 0, 16),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 2,
    Parent = contentArea,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 3),
    PaddingBottom = UDim.new(0, 3),
    PaddingLeft = UDim.new(0, 3),
    PaddingRight = UDim.new(0, 3),
    Parent = histPage,
})

pages.History = histPage

create('TextLabel', {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = 'Detection History',
    TextColor3 = theme.text,
    TextSize = 18,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = histPage,
})

local histScroll = create('ScrollingFrame', {
    Size = UDim2.new(1, 0, 1, -40),
    Position = UDim2.new(0, 0, 0, 40),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = theme.accent,
    ZIndex = 3,
    Parent = histPage,
})
local histLay = create('UIListLayout', {
    Padding = UDim.new(0, 6),
    Parent = histScroll,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 4),
    PaddingBottom = UDim.new(0, 4),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    Parent = histScroll,
})

-- History vazia
local histEmptyLabel = create('TextLabel', {
    Size = UDim2.new(1, 0, 0, 22),
    Position = UDim2.new(0, 0, 0, 10),
    BackgroundTransparency = 1,
    Text = 'Nenhum registro',
    TextColor3 = theme.muted,
    TextSize = 13,
    Font = theme.font,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 5,
    Parent = histScroll,
})

-- ===== Users Page =====
local usersPage = create('CanvasGroup', {
    Size = UDim2.new(1, -32, 1, -32),
    Position = UDim2.new(0, 16, 0, 16),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 2,
    Parent = contentArea,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 3),
    PaddingBottom = UDim.new(0, 3),
    PaddingLeft = UDim.new(0, 3),
    PaddingRight = UDim.new(0, 3),
    Parent = usersPage,
})

pages.Users = usersPage

create('TextLabel', {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = 'Users',
    TextColor3 = theme.text,
    TextSize = 18,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = usersPage,
})

local usersScroll = create('ScrollingFrame', {
    Size = UDim2.new(1, 0, 1, -40),
    Position = UDim2.new(0, 0, 0, 40),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = theme.accent,
    ZIndex = 3,
    Parent = usersPage,
})
local userLay = create('UIListLayout', {
    Padding = UDim.new(0, 8),
    Parent = usersScroll,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 4),
    PaddingBottom = UDim.new(0, 4),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    Parent = usersScroll,
})

local usersCountLabel = create('TextLabel', {
    Size = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Text = '',
    Visible = false,
    ZIndex = 5,
    Parent = usersScroll,
})
local usersEmptyLabel = create('TextLabel', {
    Size = UDim2.new(1, 0, 0, 22),
    Position = UDim2.new(0, 0, 0, 10),
    BackgroundTransparency = 1,
    Text = 'Nenhum usuário',
    TextColor3 = theme.muted,
    TextSize = 13,
    Font = theme.font,
    TextXAlignment = Enum.TextXAlignment.Center,
    ZIndex = 5,
    Parent = usersScroll,
})


-- ===== Settings Page =====
local setPage = create('CanvasGroup', {
    Size = UDim2.new(1, -32, 1, -32),
    Position = UDim2.new(0, 16, 0, 16),
    BackgroundTransparency = 1,
    Visible = false,
    ZIndex = 2,
    Parent = contentArea,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 3),
    PaddingBottom = UDim.new(0, 3),
    PaddingLeft = UDim.new(0, 3),
    PaddingRight = UDim.new(0, 3),
    Parent = setPage,
})

pages.Settings = setPage

create('TextLabel', {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    Text = 'Settings',
    TextColor3 = theme.text,
    TextSize = 18,
    Font = theme.fontBold,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 3,
    Parent = setPage,
})

local setScroll = create('ScrollingFrame', {
    Size = UDim2.new(1, 0, 1, -40),
    Position = UDim2.new(0, 0, 0, 40),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = theme.accent,
    ZIndex = 3,
    Parent = setPage,
})
local setLay = create('UIListLayout', {
    Padding = UDim.new(0, 8),
    Parent = setScroll,
})

create('UIPadding', {
    PaddingTop = UDim.new(0, 4),
    PaddingBottom = UDim.new(0, 60),
    PaddingLeft = UDim.new(0, 4),
    PaddingRight = UDim.new(0, 4),
    Parent = setScroll,
})

local function createSetRow(t, d)
    local r = create('Frame', {
        Size = UDim2.new(1, 0, 0, 60),
        BackgroundColor3 = Color3.fromRGB(20, 22, 30),
        BackgroundTransparency = 0.3,
        ZIndex = 4,
        Parent = setScroll,
    })

    create('UICorner', {
        CornerRadius = UDim.new(0, 10),
        Parent = r,
    })

    local rStroke = create('UIStroke', {
        Color = Color3.fromRGB(40, 45, 60),
        Transparency = 0.3,
        Thickness = 1,
        Parent = r,
    })

    create('TextLabel', {
        Size = UDim2.new(1, -100, 0, 18),
        Position = UDim2.new(0, 16, 0, 12),
        BackgroundTransparency = 1,
        Text = t,
        TextColor3 = theme.text,
        TextSize = 14,
        Font = theme.fontBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5,
        Parent = r,
    })
    create('TextLabel', {
        Size = UDim2.new(1, -100, 0, 14),
        Position = UDim2.new(0, 16, 0, 32),
        BackgroundTransparency = 1,
        Text = d,
        TextColor3 = theme.muted,
        TextSize = 12,
        Font = theme.font,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 5,
        Parent = r,
    })
    r.MouseEnter:Connect(function()
        tween(r, {BackgroundTransparency = 0})
        tween(rStroke, {
            Color = theme.accent,
            Transparency = 0,
        })
    end)
    r.MouseLeave:Connect(function()
        tween(r, {BackgroundTransparency = 0.3})
        tween(rStroke, {
            Color = Color3.fromRGB(40, 45, 60),
            Transparency = 0.3,
        })
    end)

    return r
end

-- Settings vazia (sem linhas)

-- ===== Open animation =====
updateTabs()

main.BackgroundTransparency = 1
uiScale.Scale = 0

tween(main, {BackgroundTransparency = 0.15}, 0.3)
tween(uiScale, {Scale = currentScale}, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
