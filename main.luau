--[[
  TornadoCheats.Win (Roblox executor build)

  Custom GUI shell from the working build. Everything starts off.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer

local CFG = {
    esp = false,
    espBox = false,
    espSkeleton = false,
    espName = false,
    espHealth = false,
    espDistance = false,
    espTracer = false,
    espMaxDist = 900,
    espRole = false,
    roleColor = "#FFD75A",
    trigger = false,
    triggerFov = 90,
    triggerDelay = 0.15,
    aura = false,
    auraRange = 18,
    auraFace = false,
    auraTeam = false,
    espBoxFill = false,
    espGlow = false,
    espWeapon = false,
    weaponColor = "#FFFFFF",
    selfChams = false,
    selfChamColor = "#FF4646",
    nameTag = false,
    tagText = "TornadoCheats.Win",
    tagCopies = 2,
    tagGap = 1.75,
    tagRadius = 3.5,
    tagHeight = 3.5,
    tagSpeed = 90,
    tagSize = 1,
    tagRainbow = true,
    dvdLogo = false,
    dvdSpeed = 260,
    bulletTracer = false,
    tracerStyle = "line",
    autoFire = false,
    rapidFire = false,
    doubleTap = false,
    autoShootManip = false,
    fireDelay = 0.09,
    hitNotify = false,
    hitSound = false,
    hitOverlay = false,
    hitChams = false,
    fovColor = "#FFFFFF",
    fovThickness = 1,
    fovSpin = false,
    fovSpinSpeed = 2,
    ambientColor = "#FFFFFF",
    outdoorColor = "#FFFFFF",
    fogColor = "#FFFFFF",
    fogStart = 0,
    exposureComp = 0,
    envDiffuse = 1,
    envSpecular = 1,
    noShadows = false,
    ccOn = false,
    ccBright = 0,
    ccContrast = 0,
    ccSat = 0,
    ccTint = "#FFFFFF",
    bloomOn = false,
    bloomIntensity = 1,
    bloomSize = 24,
    bloomThreshold = 1,
    blurOn = false,
    blurSize = 10,
    atmoOn = false,
    atmoDensity = 0.3,
    atmoHaze = 1,
    atmoGlare = 0,
    cloudsOn = false,
    cloudCover = 0.5,
    cloudDensity = 0.7,
    chams = false,
    lootEsp = false,
    lootRange = 260,
    carEsp = false,
    fullbright = false,
    boxColor = "#FF4646",
    skeletonColor = "#FFFFFF",
    nameColor = "#FFFFFF",
    hpColor = "#6EE7A8",
    tracerColor = "#FF5050",
    chamColor = "#FF4646",
    lootColor = "#FFD75A",
    carColor = "#78C8FF",
    aim = false,
    aimFov = 140,
    aimSmooth = 0.35,
    aimPart = "Head",
    aimWall = false,
    aimTeam = false,
    fovCircle = false,
    fovValue = 70,
    silentAim = true,
    manipulation = true,
    manipDist = 8,
    forceHit = true,
    wallbang = true,
    targetHud = true,
    targetLines = true,
    noRecoil = false,
    noSpread = false,
    fly = false,
    flySpeed = 60,
    flight = false,
    flightSpeed = 60,
    autoEnterCar = false,
    enterCarRange = 200,
    unlockDoors = false,
    emoteTakeL = false,
    spinbot = false,
    spinSpeed = 720,
    modelScale = 1,
    modelOverlay = false,
    overlayScale = 1,
    overlayY = -3,
    hideReal = true,
    freecam = false,
    freecamSpeed = 60,
    modelId = "138151705692565",
    carNoclip = false,
    carFly = false,
    carFlySpeed = 40,
    worldMod = false,
    clockTime = 14,
    brightness = 2,
    fogEnd = 20000,
    exposure = 0,
    saturation = 0,
    autoLoot = false,
    lootTouchRadius = 14,
    instaLoot = false,
    instaRange = 400,
    instaCash = false,
    cashRange = 500,
    instantRespawn = false,
    autoEquip = false,
    autoSave = false,
    autoLoad = false,
    uiScale = 1,
    hideInVehicle = true,
}

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function safe(fn, ...)
    local ok, err = pcall(fn, ...)
    if not ok then warn("[TornadoCheats.Win] " .. tostring(err)) end
    return ok
end

local function getChar()
    local c = LocalPlayer.Character
    if not c then return nil, nil, nil end
    return c, c:FindFirstChildOfClass("Humanoid"), c:FindFirstChild("HumanoidRootPart")
end

local function inSeat()
    local _, hum, root = getChar()
    if not hum then return false end
    if hum.SeatPart or hum.Sit then return true end
    local node = root
    while node and node ~= workspace do
        if node:IsA("Model") and node.Parent and node.Parent.Name == "Cars" then
            return true
        end
        node = node.Parent
    end
    return false
end

local function getPlayers()
    local svc = game:GetService("Players")
    local ok, list = pcall(function() return svc:GetPlayers() end)
    if ok and type(list) == "table" then return list end
    local ok2, kids = pcall(function() return svc:GetChildren() end)
    if ok2 and type(kids) == "table" then
        local players = {}
        for i = 1, #kids do
            local c = kids[i]
            if c and c:IsA("Player") then players[#players + 1] = c end
        end
        return players
    end
    return {}
end

local function dist(a, b) return (a - b).Magnitude end

safe(function()
    local cg = game:GetService("CoreGui")
    for _, g in ipairs(cg:GetChildren()) do
        if g:IsA("ScreenGui") and (g.Name == "TornadoCheats" or g.Name == "TORNADO_RR") then
            g:Destroy()
        end
    end
end)
safe(function()
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do
            if g:IsA("ScreenGui") and (g.Name == "TornadoCheats" or g.Name == "TORNADO_RR") then
                g:Destroy()
            end
        end
    end
end)
safe(function()
    for _, inst in ipairs(workspace:GetChildren()) do
        if inst.Name == "RROverlay" or inst.Name == "RR_Tag" or inst.Name == "RRGun" then
            inst:Destroy()
        end
    end
end)

local function releaseFocus()
    safe(function()
        local box = UserInputService:GetFocusedTextBox()
        if box then box:ReleaseFocus() end
    end)
end

local function color(key, fallback)
    local ok, c = pcall(function() return Color3.fromHex(CFG[key]) end)
    if ok and c then return c end
    return fallback or Color3.fromRGB(255, 255, 255)
end

local DRAW = false
safe(function()
    local t = Drawing.new("Text")
    t:Remove()
    DRAW = true
end)

local gui = new("ScreenGui", {
    Name = "TornadoCheats",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 9999,
})
if not (pcall(function() gui.Parent = game:GetService("CoreGui") end) and gui.Parent) then
    gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local main = new("Frame", {
    Size = UDim2.fromOffset(840, 540),
    Position = UDim2.new(0, 12, 0, 12),
    BackgroundColor3 = Color3.fromRGB(22, 21, 27),
    BorderSizePixel = 0,
    Visible = false,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 15) }, main)
new("UIStroke", { Color = Color3.fromRGB(42, 40, 52), Thickness = 1 }, main)
local uiScale = new("UIScale", { Scale = 1 }, main)

local function applyUiScale()
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local auto = math.clamp(math.min(vp.X / 940, vp.Y / 620), 0.55, 1)
    uiScale.Scale = auto * (CFG.uiScale or 1)
end

local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 45),
    BackgroundColor3 = Color3.fromRGB(25, 24, 30),
    BorderSizePixel = 0,
}, main)
new("UICorner", { CornerRadius = UDim.new(0, 15) }, header)

new("Frame", {
    Size = UDim2.new(1, 0, 0, 2),
    Position = UDim2.new(0, 0, 0, 43),
    BackgroundColor3 = Color3.fromRGB(255, 79, 216),
    BorderSizePixel = 0,
}, header)

new("TextLabel", {
    Text = "TornadoCheats.Win",
    Font = Enum.Font.GothamBlack,
    TextSize = 15,
    TextColor3 = Color3.fromRGB(255, 120, 226),
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(12, 0),
    Size = UDim2.new(0, 240, 1, 0),
    TextXAlignment = Enum.TextXAlignment.Left,
}, header)

new("TextLabel", {
    Text = "v3.0",
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextColor3 = Color3.fromRGB(140, 136, 152),
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -80, 0, 0),
    Size = UDim2.fromOffset(40, 38),
    TextXAlignment = Enum.TextXAlignment.Right,
}, header)

local hideBtn = new("TextButton", {
    Text = "-",
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextColor3 = Color3.fromRGB(140, 136, 152),
    BackgroundTransparency = 1,
    Size = UDim2.fromOffset(34, 38),
    Position = UDim2.new(1, -34, 0, 0),
}, header)
hideBtn.MouseButton1Click:Connect(function()
    releaseFocus()
    main.Visible = false
end)

local floatBtn = new("TextButton", {
    Text = "T",
    Font = Enum.Font.GothamBlack,
    TextSize = 16,
    TextColor3 = Color3.fromRGB(255, 182, 238),
    BackgroundColor3 = Color3.fromRGB(25, 24, 30),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.new(1, -44, 0.5, -18),
    ZIndex = 50,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 8) }, floatBtn)
new("UIStroke", { Color = Color3.fromRGB(255, 79, 216), Thickness = 1 }, floatBtn)
floatBtn.MouseButton1Click:Connect(function()
    releaseFocus()
    main.Visible = not main.Visible
end)

local floatDrag, floatStartPos, floatStartBtn
floatBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        floatDrag = true
        floatStartPos = input.Position
        floatStartBtn = floatBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then floatDrag = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if floatDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - floatStartPos
        floatBtn.Position = UDim2.new(
            floatStartBtn.X.Scale, floatStartBtn.X.Offset + delta.X,
            floatStartBtn.Y.Scale, floatStartBtn.Y.Offset + delta.Y
        )
    end
end)

new("Frame", {
    Size = UDim2.new(0, 1, 1, -45),
    Position = UDim2.fromOffset(150, 45),
    BackgroundColor3 = Color3.fromRGB(27, 38, 56),
    BorderSizePixel = 0,
}, main)

local tabBar = new("Frame", {
    Size = UDim2.new(0, 150, 1, -45),
    Position = UDim2.fromOffset(0, 48),
    BackgroundTransparency = 1,
}, main)
new("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, tabBar)
new("UIPadding", { PaddingTop = UDim.new(0, 7) }, tabBar)

local content = new("Frame", {
    Size = UDim2.new(1, -162, 1, -55),
    Position = UDim2.fromOffset(162, 45),
    BackgroundTransparency = 1,
}, main)

local footer = new("Frame", {
    Size = UDim2.new(1, -174, 0, 16),
    Position = UDim2.new(0, 162, 1, -18),
    BackgroundTransparency = 1,
}, main)
local footerLabel = new("TextLabel", {
    Text = "",
    Font = Enum.Font.Code,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(110, 231, 168),
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    TextXAlignment = Enum.TextXAlignment.Left,
}, footer)

local tabs = {}
local tabMarks = {}
local pages = {}

local function makePage(name)
    local page = new("ScrollingFrame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarImageColor3 = Color3.fromRGB(255, 79, 216),
        Visible = false,
    }, content)
    new("UIListLayout", {
        Padding = UDim.new(0, 5),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)
    pages[name] = page
    return page
end

local function showPage(name)
    for n, p in pairs(pages) do
        p.Visible = (n == name)
    end
    for n, b in pairs(tabs) do
        local mark = tabMarks[n]
        if mark then mark.Visible = (n == name) end
        if n == name then
            b.BackgroundColor3 = Color3.fromRGB(58, 30, 54)
            b.TextColor3 = Color3.fromRGB(255, 182, 238)
        else
            b.BackgroundColor3 = Color3.fromRGB(22, 21, 27)
            b.TextColor3 = Color3.fromRGB(140, 136, 152)
        end
    end
end

local nextOrder = 0
local function ord()
    nextOrder += 1
    return nextOrder
end

local function tabButton(name, label)
    local b = new("TextButton", {
        Text = label,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(140, 136, 152),
        BackgroundColor3 = Color3.fromRGB(22, 21, 27),
        BorderSizePixel = 0,
        Size = UDim2.new(1, -14, 0, 30),
        LayoutOrder = ord(),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, tabBar)
    new("UICorner", { CornerRadius = UDim.new(0, 5) }, b)
    new("UIPadding", { PaddingLeft = UDim.new(0, 16) }, b)
    tabMarks[name] = new("Frame", {
        Size = UDim2.new(0, 2, 0, 16),
        Position = UDim2.fromOffset(6, 7),
        BackgroundColor3 = Color3.fromRGB(255, 79, 216),
        BorderSizePixel = 0,
        Visible = false,
    }, b)
    b.MouseButton1Click:Connect(function() showPage(name) end)
    tabs[name] = b
    return b
end

local refreshers = {}
local onRefresh = nil
local function refreshAll()
    if CFG.silentAim then CFG.aim = false end
    if CFG.flight then CFG.fly = false end
    for _, fn in ipairs(refreshers) do safe(fn) end
    if onRefresh then safe(onRefresh) end
end

local function section(parent, text)
    local f = new("Frame", {
        Size = UDim2.new(1, 0, 0, 22),
        BackgroundTransparency = 1,
        LayoutOrder = ord(),
    }, parent)
    new("Frame", {
        Size = UDim2.new(0, 3, 1, -6),
        Position = UDim2.new(0, 0, 0, 3),
        BackgroundColor3 = Color3.fromRGB(255, 79, 216),
        BorderSizePixel = 0,
    }, f)
    new("TextLabel", {
        Text = text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(210, 150, 205),
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -10, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, f)
    return f
end

local function row(parent)
    return new("Frame", {
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundColor3 = Color3.fromRGB(14, 14, 17),
        BorderSizePixel = 0,
        LayoutOrder = ord(),
    }, parent)
end

local BINDS = {}
local listeningKey = nil
local toggleLabels = {}

local function toggle(parent, label, key)
    local r = new("Frame", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1,
        LayoutOrder = ord(),
    }, parent)
    toggleLabels[key] = label
    local box = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(14, 14, 17),
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(17, 17),
        Position = UDim2.new(0, 0, 0.5, -8),
    }, r)
    new("UICorner", { CornerRadius = UDim.new(0, 3) }, box)
    local fill = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 79, 216),
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
    }, box)
    new("UICorner", { CornerRadius = UDim.new(0, 2) }, fill)
    new("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255, 79, 216), Color3.fromRGB(204, 63, 173)),
        Rotation = 90,
        Parent = fill,
    })
    local tick = new("TextLabel", {
        Text = "✓",
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
    }, box)
    local lbl = new("TextLabel", {
        Text = label,
        RichText = true,
        Font = Enum.Font.Gotham,
        TextSize = 15,
        TextColor3 = Color3.new(1, 1, 1),
        TextTransparency = 0.45,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(25, 0),
        Size = UDim2.new(1, -105, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, r)
    local bindBtn = new("TextButton", {
        Text = "BIND",
        Font = Enum.Font.Code,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(140, 136, 152),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(50, 18),
        Position = UDim2.new(1, -54, 0.5, -9),
    }, r)
    local hit = new("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, -56, 1, 0),
    }, r)
    local function paint()
        local on = CFG[key] == true
        fill.Visible = on
        tick.Visible = on
        lbl.TextTransparency = on and 0.1 or 0.45
        local k = BINDS[key]
        bindBtn.Text = k and k.Name or "BIND"
    end
    hit.MouseButton1Click:Connect(function()
        CFG[key] = not CFG[key]
        paint()
        refreshAll()
    end)
    bindBtn.MouseButton1Click:Connect(function()
        listeningKey = key
        bindBtn.Text = "..."
    end)
    paint()
    table.insert(refreshers, paint)
    return r
end

local function numberBox(parent, label, key, min, max, decimals)
    decimals = decimals or 0
    local function fmt(v)
        if decimals > 0 then
            return string.format("%." .. decimals .. "f", v)
        end
        return tostring(math.floor(v))
    end
    local r = new("Frame", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundTransparency = 1,
        LayoutOrder = ord(),
    }, parent)
    new("TextLabel", {
        Text = label,
        Font = Enum.Font.Gotham,
        TextSize = 15,
        TextColor3 = Color3.new(1, 1, 1),
        TextTransparency = 0.45,
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0.7, 0, 0, 18),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, r)
    local val = new("TextLabel", {
        Text = fmt(CFG[key]),
        Font = Enum.Font.Gotham,
        TextSize = 13,
        TextColor3 = Color3.new(1, 1, 1),
        TextTransparency = 0.7,
        BackgroundTransparency = 1,
        Position = UDim2.new(0.7, 0, 0, 0),
        Size = UDim2.new(0.3, 0, 0, 18),
        TextXAlignment = Enum.TextXAlignment.Right,
    }, r)
    local track = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(14, 14, 17),
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 6),
        Position = UDim2.fromOffset(0, 24),
    }, r)
    new("UICorner", { CornerRadius = UDim.new(0, 3) }, track)
    local fillBar = new("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 79, 216),
        BorderSizePixel = 0,
        Size = UDim2.new(0, 0, 1, 0),
    }, track)
    new("UICorner", { CornerRadius = UDim.new(0, 3) }, fillBar)
    new("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255, 79, 216), Color3.fromRGB(204, 63, 173)),
        Parent = fillBar,
    })
    local function sync()
        local a = (CFG[key] - min) / math.max(max - min, 1e-6)
        fillBar.Size = UDim2.new(math.clamp(a, 0, 1), 0, 1, 0)
        val.Text = fmt(CFG[key])
    end
    local dragging = false
    local function apply(input)
        local size = track.AbsoluteSize
        if size.X <= 0 then return end
        local a = math.clamp((input.Position.X - track.AbsolutePosition.X) / size.X, 0, 1)
        local v = min + a * (max - min)
        if decimals == 0 then v = math.floor(v + 0.5) end
        CFG[key] = math.clamp(v, min, max)
        sync()
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            apply(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            apply(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                dragging = false
                refreshAll()
            end
        end
    end)
    sync()
    table.insert(refreshers, sync)
    return r
end

local function textBox(parent, label, key)
    local r = row(parent)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, r)
    new("TextLabel", {
        Text = label,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(231, 231, 238),
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.new(1, -140, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, r)
    local box = new("TextBox", {
        Text = tostring(CFG[key]),
        Font = Enum.Font.Code,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(255, 182, 238),
        BackgroundColor3 = Color3.fromRGB(34, 32, 42),
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(120, 20),
        Position = UDim2.new(1, -128, 0.5, -10),
        TextXAlignment = Enum.TextXAlignment.Center,
        ClearTextOnFocus = false,
    }, r)
    new("UICorner", { CornerRadius = UDim.new(0, 5) }, box)
    box.FocusLost:Connect(function()
        CFG[key] = box.Text
        box.Text = tostring(CFG[key])
        refreshAll()
    end)
    return r
end

local HUE_SEQ = ColorSequence.new({
    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
})

local function colorBox(parent, label, key)
    local r = new("Frame", {
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundColor3 = Color3.fromRGB(14, 14, 17),
        BorderSizePixel = 0,
        LayoutOrder = ord(),
    }, parent)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, r)
    new("TextLabel", {
        Text = label,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(231, 231, 238),
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.new(0, 86, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, r)
    local bar = new("Frame", {
        Size = UDim2.new(1, -156, 0, 10),
        Position = UDim2.new(0, 96, 0.5, -5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, r)
    new("UICorner", { CornerRadius = UDim.new(0, 5) }, bar)
    new("UIGradient", { Color = HUE_SEQ, Parent = bar })
    local knob = new("Frame", {
        Size = UDim2.fromOffset(12, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        ZIndex = 2,
    }, bar)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, knob)
    new("UIStroke", { Color = Color3.fromRGB(10, 10, 13), Thickness = 2 }, knob)
    local swatch = new("Frame", {
        Size = UDim2.fromOffset(28, 18),
        Position = UDim2.new(1, -36, 0.5, -9),
        BackgroundColor3 = color(key),
        BorderSizePixel = 0,
    }, r)
    new("UICorner", { CornerRadius = UDim.new(0, 4) }, swatch)
    new("UIStroke", { Color = Color3.fromRGB(60, 58, 70), Thickness = 1 }, swatch)

    local dragging = false
    local function apply(input)
        local size = bar.AbsoluteSize
        if size.X <= 0 then return end
        local a = math.clamp((input.Position.X - bar.AbsolutePosition.X) / size.X, 0, 1)
        local c = Color3.fromHSV(a, 1, 1)
        CFG[key] = "#" .. c:ToHex()
        knob.Position = UDim2.new(a, 0, 0.5, 0)
        swatch.BackgroundColor3 = c
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            apply(input)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            apply(input)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    local function sync()
        local c = color(key)
        local h = select(1, c:ToHSV())
        if select(2, c:ToHSV()) > 0.02 then
            knob.Position = UDim2.new(h, 0, 0.5, 0)
        end
        swatch.BackgroundColor3 = c
    end
    sync()
    table.insert(refreshers, sync)
    return r
end

local function button(parent, text, fn)
    local b = new("TextButton", {
        Text = text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(235, 235, 242),
        BackgroundColor3 = Color3.fromRGB(34, 32, 42),
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 26),
        LayoutOrder = ord(),
    }, parent)
    new("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
    b.MouseButton1Click:Connect(function() safe(fn) end)
    return b
end

local pEsp = {}
local chams = {}
local SKELETON = {
    { "Head", "UpperTorso" }, { "UpperTorso", "LowerTorso" },
    { "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
}
local R6 = {
    { "Head", "Torso" }, { "Torso", "Left Arm" }, { "Torso", "Right Arm" },
    { "Torso", "Left Leg" }, { "Torso", "Right Leg" },
}

local function makePlayerEsp()
    local e = {}
    if DRAW then
        e.box = Drawing.new("Square")
        e.box.Thickness = 1
        e.box.Filled = false
        e.box.Transparency = 0.9
        e.name = Drawing.new("Text")
        e.name.Size = 13
        e.name.Center = true
        e.name.Outline = true
        e.hp = Drawing.new("Text")
        e.hp.Size = 11
        e.hp.Outline = true
        e.hpBar = Drawing.new("Square")
        e.hpBar.Filled = true
        e.hpBar.Transparency = 0.85
        e.dist = Drawing.new("Text")
        e.dist.Size = 11
        e.dist.Center = true
        e.dist.Outline = true
        e.tracer = Drawing.new("Line")
        e.tracer.Thickness = 1
        e.tracer.Transparency = 0.7
        e.role = Drawing.new("Text")
        e.role.Size = 11
        e.role.Center = true
        e.role.Outline = true
        e.fill = Drawing.new("Square")
        e.fill.Filled = true
        e.fill.Transparency = 0.25
        e.glow = Drawing.new("Square")
        e.glow.Thickness = 2
        e.glow.Filled = false
        e.glow.Transparency = 0.3
        e.weapon = Drawing.new("Text")
        e.weapon.Size = 11
        e.weapon.Center = true
        e.weapon.Outline = true
        e.bones = {}
        for i = 1, #SKELETON do
            local l = Drawing.new("Line")
            l.Thickness = 1
            l.Transparency = 0.8
            e.bones[i] = l
        end
        e.bones6 = {}
        for i = 1, #R6 do
            local l = Drawing.new("Line")
            l.Thickness = 1
            l.Transparency = 0.8
            e.bones6[i] = l
        end
    end
    return e
end

local function removePlayerEsp(plr)
    local e = pEsp[plr]
    if e then
        for _, d in pairs(e) do
            if typeof(d) == "table" then
                for _, l in pairs(d) do safe(function() l:Remove() end) end
            else
                safe(function() d:Remove() end)
            end
        end
        pEsp[plr] = nil
    end
    local h = chams[plr]
    if h then
        safe(function() h:Destroy() end)
        chams[plr] = nil
    end
end

local function ensurePlayerEsp(plr)
    if plr == LocalPlayer then return end
    if not pEsp[plr] then
        pEsp[plr] = makePlayerEsp()
    end
end

local function clearAllEsp()
    for plr in pairs(pEsp) do
        removePlayerEsp(plr)
    end
end

local function projectPoint(p, cam)
    local v = cam:WorldToViewportPoint(p)
    if v.Z <= 0 then return nil end
    return Vector2.new(v.X, v.Y)
end

local function projectBox(cf, size, cam)
    local minX, minY = math.huge, math.huge
    local maxX, maxY = -math.huge, -math.huge
    for xi = -1, 1, 2 do
        for yi = -1, 1, 2 do
            for zi = -1, 1, 2 do
                local p = cf:PointToWorldSpace(Vector3.new(xi * size.X / 2, yi * size.Y / 2, zi * size.Z / 2))
                local sp = projectPoint(p, cam)
                if not sp then return nil end
                minX = math.min(minX, sp.X)
                minY = math.min(minY, sp.Y)
                maxX = math.max(maxX, sp.X)
                maxY = math.max(maxY, sp.Y)
            end
        end
    end
    return minX, minY, maxX, maxY
end

local function hideBones(e)
    if e.bones then
        for _, l in ipairs(e.bones) do l.Visible = false end
    end
    if e.bones6 then
        for _, l in ipairs(e.bones6) do l.Visible = false end
    end
end

local roleCache, roleAt = {}, {}
local function getRole(plr)
    local now = os.clock()
    if roleAt[plr] and now - roleAt[plr] < 2 then return roleCache[plr] end
    local role = nil
    local function fromTable(t)
        if type(t) ~= "table" then return nil end
        for k, v in pairs(t) do
            local lk = tostring(k):lower()
            if lk:find("role") or lk:find("class") or lk:find("job") or lk:find("team") then
                return tostring(v)
            end
        end
        return nil
    end
    local ok, attrs = pcall(function() return plr:GetAttributes() end)
    if ok then role = fromTable(attrs) end
    if not role and plr.Character then
        local ok2, cattrs = pcall(function() return plr.Character:GetAttributes() end)
        if ok2 then role = fromTable(cattrs) end
        if not role then
            for _, d in ipairs(plr.Character:GetDescendants()) do
                if d:IsA("StringValue") then
                    local n = d.Name:lower()
                    if n:find("role") or n:find("class") or n:find("job") or n:find("type") then
                        role = tostring(d.Value)
                        break
                    end
                end
            end
        end
    end
    if not role and plr.Team then role = plr.Team.Name end
    roleCache[plr] = role
    roleAt[plr] = now
    return role
end

local function updatePlayerEsp()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local _, _, myRoot = getChar()

    for plr, e in pairs(pEsp) do
        local char = plr.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local visible = CFG.esp and char and hum and root and hum.Health > 0
        if visible and myRoot and dist(root.Position, myRoot.Position) > CFG.espMaxDist then
            visible = false
        end

        if visible then
            local cf, size = char:GetBoundingBox()
            local minX, minY, maxX, maxY = projectBox(cf, size, cam)
            if minX then
                if e.box then
                    e.box.Visible = CFG.espBox
                    e.box.Position = Vector2.new(minX, minY)
                    e.box.Size = Vector2.new(maxX - minX, maxY - minY)
                    local col = color("boxColor")
                    if plr.Team and LocalPlayer.Team and plr.Team == LocalPlayer.Team then
                        col = Color3.fromRGB(90, 200, 255)
                    end
                    e.box.Color = col
                end
                if e.fill then
                    e.fill.Visible = CFG.espBoxFill and CFG.espBox
                    e.fill.Position = Vector2.new(minX, minY)
                    e.fill.Size = Vector2.new(maxX - minX, maxY - minY)
                    e.fill.Color = color("boxColor")
                    e.fill.Transparency = 0.25
                end
                if e.glow then
                    e.glow.Visible = CFG.espGlow and CFG.espBox
                    e.glow.Position = Vector2.new(minX - 3, minY - 3)
                    e.glow.Size = Vector2.new(maxX - minX + 6, maxY - minY + 6)
                    e.glow.Color = color("boxColor")
                    e.glow.Transparency = 0.35
                end
                if e.weapon then
                    local tool = char:FindFirstChildWhichIsA("Tool")
                    e.weapon.Visible = CFG.espWeapon and tool ~= nil
                    if tool then
                        e.weapon.Position = Vector2.new((minX + maxX) / 2, maxY + 16)
                        e.weapon.Text = tool.Name
                        e.weapon.Color = color("weaponColor")
                    end
                end
                if e.name then
                    e.name.Visible = CFG.espName
                    e.name.Position = Vector2.new((minX + maxX) / 2, minY - 16)
                    e.name.Text = plr.Name
                    e.name.Color = color("nameColor")
                end
                if e.hp then
                    e.hp.Visible = CFG.espHealth
                    e.hp.Position = Vector2.new(minX - 42, minY)
                    e.hp.Text = math.floor(hum.Health) .. ""
                    e.hp.Color = color("hpColor")
                end
                if e.hpBar then
                    e.hpBar.Visible = CFG.espHealth
                    local frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                    e.hpBar.Position = Vector2.new(minX - 8, maxY - (maxY - minY) * frac)
                    e.hpBar.Size = Vector2.new(3, (maxY - minY) * frac)
                    if frac > 0.6 then
                        e.hpBar.Color = Color3.fromRGB(110, 231, 168)
                    elseif frac > 0.3 then
                        e.hpBar.Color = Color3.fromRGB(255, 210, 90)
                    else
                        e.hpBar.Color = Color3.fromRGB(255, 80, 80)
                    end
                end
                if e.dist then
                    e.dist.Visible = CFG.espDistance
                    local d = myRoot and dist(root.Position, myRoot.Position) or 0
                    e.dist.Position = Vector2.new((minX + maxX) / 2, maxY + 2)
                    e.dist.Text = string.format("%dm", math.floor(d))
                end
                if e.tracer then
                    e.tracer.Visible = CFG.espTracer
                    e.tracer.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
                    e.tracer.To = Vector2.new((minX + maxX) / 2, maxY)
                    e.tracer.Color = color("tracerColor")
                end
                if e.role then
                    local role = getRole(plr)
                    e.role.Visible = CFG.espRole and role ~= nil
                    if role then
                        e.role.Position = Vector2.new((minX + maxX) / 2, maxY + 30)
                        e.role.Text = role
                        e.role.Color = color("roleColor")
                    end
                end
                if e.bones and e.bones6 then
                    local r15 = char:FindFirstChild("UpperTorso") ~= nil
                    local bones = r15 and e.bones or e.bones6
                    local list = r15 and SKELETON or R6
                    local other = r15 and e.bones6 or e.bones
                    for _, l in ipairs(other) do l.Visible = false end
                    for i, pair in ipairs(list) do
                        local a = char:FindFirstChild(pair[1])
                        local b = char:FindFirstChild(pair[2])
                        local line = bones[i]
                        line.Color = color("skeletonColor")
                        if CFG.espSkeleton and a and b then
                            local p1 = projectPoint(a.Position, cam)
                            local p2 = projectPoint(b.Position, cam)
                            if p1 and p2 then
                                line.Visible = true
                                line.From = p1
                                line.To = p2
                            else
                                line.Visible = false
                            end
                        else
                            line.Visible = false
                        end
                    end
                end
            else
                if e.box then e.box.Visible = false end
                if e.name then e.name.Visible = false end
                if e.hp then e.hp.Visible = false end
                if e.hpBar then e.hpBar.Visible = false end
                if e.dist then e.dist.Visible = false end
                if e.tracer then e.tracer.Visible = false end
                if e.role then e.role.Visible = false end
                if e.fill then e.fill.Visible = false end
                if e.glow then e.glow.Visible = false end
                if e.weapon then e.weapon.Visible = false end
                hideBones(e)
            end
        else
            if e.box then e.box.Visible = false end
            if e.name then e.name.Visible = false end
            if e.hp then e.hp.Visible = false end
            if e.hpBar then e.hpBar.Visible = false end
            if e.dist then e.dist.Visible = false end
            if e.tracer then e.tracer.Visible = false end
            if e.role then e.role.Visible = false end
            if e.fill then e.fill.Visible = false end
            if e.glow then e.glow.Visible = false end
            if e.weapon then e.weapon.Visible = false end
            hideBones(e)
        end

        if CFG.chams and char then
            local h = chams[plr]
            if not h then
                h = new("Highlight", {
                    Adornee = char,
                    FillColor = color("chamColor"),
                    FillTransparency = 0.6,
                    OutlineColor = Color3.fromRGB(255, 255, 255),
                    OutlineTransparency = 0,
                    Parent = gui,
                })
                chams[plr] = h
            else
                h.Adornee = char
                h.FillColor = color("chamColor")
            end
        elseif chams[plr] then
            local h = chams[plr]
            safe(function() h:Destroy() end)
            chams[plr] = nil
        end
    end
end

local aimCircle
if DRAW then
    aimCircle = Drawing.new("Circle")
    aimCircle.Thickness = 1
    aimCircle.Filled = false
    aimCircle.Color = Color3.fromRGB(255, 255, 255)
    aimCircle.Transparency = 0.6
end

local lastTargetName = ""

local function visibleFromCamera(part, char)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ignore = {}
    if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
    if char then ignore[#ignore + 1] = char end
    params.FilterDescendantsInstances = ignore
    local cam = workspace.CurrentCamera
    local origin = cam.CFrame.Position
    local hit = workspace:Raycast(origin, part.Position - origin, params)
    if not hit then return true end
    return char ~= nil and hit.Instance:IsDescendantOf(char)
end

local function sameParty(plr)
    if plr == LocalPlayer then return true end
    if plr.Team ~= nil and LocalPlayer.Team ~= nil and plr.Team == LocalPlayer.Team then
        return true
    end
    local ids = {}
    for i, p in ipairs({ plr, LocalPlayer }) do
        local id = nil
        local ok, attrs = pcall(function() return p:GetAttributes() end)
        if ok and type(attrs) == "table" then
            for k, v in pairs(attrs) do
                local lk = tostring(k):lower()
                if v ~= nil and (lk:find("party") or lk:find("squad") or lk:find("crew") or lk:find("group")) then
                    if type(v) == "table" then
                        if i == 1 then
                            for _, mv in pairs(v) do
                                if mv == LocalPlayer.Name or mv == LocalPlayer.UserId then
                                    return true
                                end
                            end
                        end
                    else
                        id = tostring(v)
                        break
                    end
                end
            end
        end
        if not id then
            for _, d in ipairs(p:GetChildren()) do
                if d:IsA("StringValue") or d:IsA("NumberValue") then
                    local n = d.Name:lower()
                    if n:find("party") or n:find("squad") or n:find("crew") then
                        id = tostring(d.Value)
                        break
                    end
                end
            end
        end
        ids[i] = id
    end
    return ids[1] ~= nil and ids[1] == ids[2] and #ids[1] > 0
end

local function pickTarget(fovOverride)
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local fov = fovOverride or CFG.aimFov
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local best, bestDist = nil, math.huge

    for _, plr in ipairs(getPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            local part = plr.Character:FindFirstChild(CFG.aimPart) or plr.Character:FindFirstChild("HumanoidRootPart")
            if hum and hum.Health > 0 and part then
                local teamOk = not CFG.aimTeam or not sameParty(plr)
                if teamOk then
                    local sp, onScreen = cam:WorldToViewportPoint(part.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                        if d < fov and d < bestDist then
                            if not CFG.aimWall or visibleFromCamera(part, plr.Character) then
                                best = plr
                                bestDist = d
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

local function targetPart(plr)
    if not plr or not plr.Character then return nil end
    return plr.Character:FindFirstChild(CFG.aimPart) or plr.Character:FindFirstChild("HumanoidRootPart")
end

RunService.RenderStepped:Connect(function()
    local cam = workspace.CurrentCamera
    if not cam then return end

    if aimCircle then
        aimCircle.Visible = CFG.fovCircle and CFG.aim
        aimCircle.Position = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
        aimCircle.Radius = CFG.aimFov
    end

    if CFG.aim and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local plr = pickTarget()
        local part = targetPart(plr)
        if part then
            lastTargetName = plr.Name
            local goal = CFrame.lookAt(cam.CFrame.Position, part.Position)
            cam.CFrame = cam.CFrame:Lerp(goal, math.clamp(CFG.aimSmooth, 0.05, 1))
        end
    end
end)

-- ---------------------------------------------------------------------------
-- weapon engine: direct Combat calls, no metahook
--   probe: "shoot" -> (origin Vector3, hit Vector3)
--          "aim"   -> (nil, direction Vector3, cameraPos Vector3)
-- ---------------------------------------------------------------------------
local fireWeapon, applyWeaponHooks, weaponStatus
local SHOT = { manipAt = 0, manipPart = nil, forceAt = 0, forcePart = nil, tracers = {}, lastTracerAt = 0, simUntil = 0, lastTapAt = 0, casts = 0 }
do
local combatRemote

local function getCombat()
    if combatRemote and combatRemote.Parent then return combatRemote end
    local rs = game:GetService("ReplicatedStorage")
    local folder = rs:FindFirstChild("RobRushWeapons") or rs:FindFirstChild("RobRunWeapons")
    local rem = folder and folder:FindFirstChild("Combat")
    if rem and rem:IsA("RemoteEvent") then
        combatRemote = rem
        return rem
    end
    return nil
end

local function aimPoint(part)
    if part then return part.Position end
    local cam = workspace.CurrentCamera
    if not cam then return nil end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ignore = {}
    if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
    params.FilterDescendantsInstances = ignore
    local origin = cam.CFrame.Position
    local hit = workspace:Raycast(origin, cam.CFrame.LookVector * 2000, params)
    if hit then return hit.Position end
    return origin + cam.CFrame.LookVector * 1000
end

local function fireAt(pos)
    local rem = getCombat()
    local cam = workspace.CurrentCamera
    local char = LocalPlayer.Character
    if not rem or not cam or not char or not pos then return false end
    local part = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    if not part then return false end
    local origin = part.Position
    local delta = pos - origin
    if delta.Magnitude < 0.1 then return false end
    local camPos = cam.CFrame.Position
    local dir = pos - camPos
    if dir.Magnitude < 0.01 then return false end
    safe(function() rem:FireServer("aim", nil, dir.Unit, camPos) end)
    safe(function() rem:FireServer("shoot", origin, pos) end)
    return true
end

local virtualClicking = false
local function virtualClick()
    if virtualClicking then return false end
    virtualClicking = true
    SHOT.simUntil = os.clock() + 0.15
    if type(mouse1click) == "function" then
        if pcall(mouse1click) then
            virtualClicking = false
            return true
        end
    end
    if type(mouse1press) == "function" and type(mouse1release) == "function" then
        local ok = pcall(function() mouse1press(); mouse1release() end)
        if ok then
            virtualClicking = false
            return true
        end
    end
    local ok2 = pcall(function()
        game:GetService("VirtualUser"):ClickButton1(Vector2.new(0, 0))
    end)
    virtualClicking = false
    return ok2
end

fireWeapon = function(part)
    local char = LocalPlayer.Character
    local tool = char and char:FindFirstChildWhichIsA("Tool")
    if tool then
        safe(function() tool:Activate() end)
        return true
    end
    local clicked = virtualClick()
    local pos = aimPoint(part)
    local shot = false
    if pos then
        shot = fireAt(pos)
    end
    return clicked or shot
end

-- ---------------------------------------------------------------------------
-- GunFeel hooks (silent aim, no recoil, no spread), ported from robrush.luau
-- ---------------------------------------------------------------------------
local gunFeel = nil
local gunCastOrig = nil
local recoilOrig = {}
local castHooked, recoilHooked = false, false

local function findModule(name)
    local rs = game:GetService("ReplicatedStorage")
    for _, folderName in ipairs({ "RobRushWeapons", "RobRunWeapons" }) do
        local folder = rs:FindFirstChild(folderName)
        local m = folder and folder:FindFirstChild(name)
        if m and m:IsA("ModuleScript") then return m end
    end
    local direct = rs:FindFirstChild(name)
    if direct and direct:IsA("ModuleScript") then return direct end
    for _, d in ipairs(rs:GetDescendants()) do
        if d:IsA("ModuleScript") and d.Name == name then return d end
    end
    return nil
end

local gunFeelFailed = false
local function ensureGunFeel()
    if gunFeel then return gunFeel end
    local modObj = findModule("GunFeel")
    if not modObj then
        if not gunFeelFailed then
            gunFeelFailed = true
            local rs = game:GetService("ReplicatedStorage")
            local names = {}
            for _, c in ipairs(rs:GetChildren()) do
                names[#names + 1] = c.Name .. ":" .. c.ClassName
            end
            table.sort(names)
            print("[TornadoCheats.Win] GunFeel module not found. ReplicatedStorage: " .. table.concat(names, ", "))
            local hits = {}
            for _, d in ipairs(rs:GetDescendants()) do
                if d:IsA("ModuleScript") then
                    local n = d.Name:lower()
                    if n:find("gun") or n:find("weapon") or n:find("combat")
                        or n:find("recoil") or n:find("spread") or n:find("raycast")
                        or n:find("pellet") or n:find("aim") then
                        hits[#hits + 1] = d:GetFullName()
                    end
                end
            end
            table.sort(hits)
            print("[TornadoCheats.Win] weapon modules: "
                .. (#hits > 0 and table.concat(hits, ", ") or "none"))
        end
        return nil
    end
    local ok, mod = pcall(require, modObj)
    if ok and type(mod) == "table" then
        gunFeel = mod
    elseif not gunFeelFailed then
        gunFeelFailed = true
        print("[TornadoCheats.Win] require " .. modObj:GetFullName() .. " failed")
    end
    return gunFeel
end

local function silentCast(orig, spec, pelletDir)
    SHOT.casts = SHOT.casts + 1
    local dir = pelletDir
    if CFG.noSpread and type(spec) == "table" and typeof(spec.dir) == "Vector3" then
        dir = spec.dir
    end
    if not CFG.silentAim then
        if dir ~= pelletDir then return orig(spec, dir) end
        return nil
    end
    if type(spec) ~= "table" or typeof(dir) ~= "Vector3" then return nil end
    local range = spec.range
    if typeof(range) ~= "number" or range <= 0 then return nil end
    if typeof(spec.origin) ~= "Vector3" or typeof(spec.start) ~= "number" then return nil end

    local plr = pickTarget(9999)
    local part = targetPart(plr)
    if not part then return nil end

    local origin = spec.origin + pelletDir * spec.start
    local delta = part.Position - origin
    if delta.Magnitude < 0.5 then return nil end

    local losParams = RaycastParams.new()
    losParams.FilterType = Enum.RaycastFilterType.Exclude
    local losIgnore = {}
    if LocalPlayer.Character then losIgnore[#losIgnore + 1] = LocalPlayer.Character end
    if plr.Character then losIgnore[#losIgnore + 1] = plr.Character end
    losParams.FilterDescendantsInstances = losIgnore

    if CFG.manipulation then
        local dist = CFG.manipDist or 8
        local offsets = {
            Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0),
            Vector3.new(0, 1, 0), Vector3.new(0, -1, 0),
            Vector3.new(1, 1, 0), Vector3.new(-1, 1, 0),
        }
        for _, off in ipairs(offsets) do
            local tryOrigin = origin + off.Unit * dist
            local tryDelta = part.Position - tryOrigin
            if tryDelta.Magnitude > 0.5 and tryDelta.Magnitude <= range
                and not workspace:Raycast(tryOrigin, tryDelta, losParams) then
                origin = tryOrigin
                delta = tryDelta
                SHOT.manipAt = os.clock()
                SHOT.manipPart = part
                break
            end
        end
    end

    local dist = delta.Magnitude
    if dist < 0.5 or dist > range then return nil end

    if CFG.wallbang then
        local blocked = workspace:Raycast(origin, delta, losParams)
        if blocked then
            local closeOrigin = part.Position - delta.Unit * 0.8
            local inc = RaycastParams.new()
            inc.FilterType = Enum.RaycastFilterType.Include
            inc.FilterDescendantsInstances = { plr.Character }
            local forced = workspace:Raycast(closeOrigin, part.Position - closeOrigin, inc)
            if forced then
                return forced, closeOrigin
            end
            return {
                Position = part.Position,
                Instance = part,
                Normal = -delta.Unit,
                Material = Enum.Material.Plastic,
                Distance = (part.Position - closeOrigin).Magnitude,
            }, closeOrigin
        end
    end

    if CFG.forceHit then
        SHOT.forceAt = os.clock()
        SHOT.forcePart = part
        local inc = RaycastParams.new()
        inc.FilterType = Enum.RaycastFilterType.Include
        inc.FilterDescendantsInstances = { plr.Character }
        local forced = workspace:Raycast(origin, delta, inc)
        if forced then return forced, origin end
        return {
            Position = part.Position,
            Instance = part,
            Normal = -delta.Unit,
            Material = Enum.Material.Plastic,
            Distance = dist,
        }, origin
    end

    local aimDir = delta.Unit * range
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ignore = {}
    if LocalPlayer.Character then table.insert(ignore, LocalPlayer.Character) end
    params.FilterDescendantsInstances = ignore
    local hit = workspace:Raycast(origin, aimDir, params)
    if hit and hit.Instance and hit.Instance:IsDescendantOf(plr.Character) then
        return hit, origin
    end
    if CFG.aimWall then
        if hit then return hit, origin end
        return gunCastOrig(spec, dir)
    end
    return {
        Position = part.Position,
        Instance = part,
        Normal = -delta.Unit,
        Material = Enum.Material.Plastic,
        Distance = dist,
    }, origin
end

local inCast = false
local patchedCast, patchedCastAlt

local function emitTracer(spec, hit)
    if not CFG.bulletTracer or not hit or not hit.Position then return end
    local now = os.clock()
    if now - SHOT.lastTracerAt < 0.05 then return end
    SHOT.lastTracerAt = now
    local from = nil
    if typeof(spec) == "table" and typeof(spec.origin) == "Vector3" then
        from = spec.origin
        if typeof(spec.start) == "number" then
            local dir = typeof(spec.dir) == "Vector3" and spec.dir or nil
            if dir then from = from + dir * spec.start end
        end
    end
    if not from then
        local cam = workspace.CurrentCamera
        from = cam and cam.CFrame.Position or hit.Position
    end
    local list = SHOT.tracers
    list[#list + 1] = { from = from, to = hit.Position, at = os.clock() }
end

local function makePatched(orig)
    return function(...)
        if inCast then return orig(...) end
        local args = table.pack(...)
        local spec, dir = args[1], args[2]
        inCast = true
        local ok, a, b = pcall(silentCast, orig, spec, dir)
        inCast = false
        if ok and a ~= nil then
            emitTracer(spec, a)
            return a, b
        end
        inCast = true
        local ok2, r1, r2 = pcall(orig, table.unpack(args, 1, args.n))
        inCast = false
        if not ok2 then return nil end
        emitTracer(spec, r1)
        return r1, r2
    end
end

local castWarned, recoilWarned = false, false

local function installCastHook()
    if castHooked then return end
    local gf = ensureGunFeel()
    if not gf or type(gf.castPellet) ~= "function" then
        if not castWarned then
            castWarned = true
            print("[TornadoCheats.Win] GunFeel.castPellet not found, silent aim and no spread unavailable")
        end
        return
    end
    gunCastOrig = gf.castPellet
    patchedCast = makePatched(gf.castPellet)
    local ok = pcall(function() gf.castPellet = patchedCast end)
    if type(gf.cast) == "function" and gf.cast ~= gf.castPellet then
        patchedCastAlt = makePatched(gf.cast)
        pcall(function() gf.cast = patchedCastAlt end)
    end
    if ok then
        castHooked = true
    elseif not castWarned then
        castWarned = true
        print("[TornadoCheats.Win] GunFeel.castPellet is locked, silent aim and no spread unavailable")
    end
end

local function installRecoilHooks()
    if recoilHooked then return end
    local gf = ensureGunFeel()
    if not gf then
        if not recoilWarned then
            recoilWarned = true
            print("[TornadoCheats.Win] GunFeel not found, no recoil unavailable")
        end
        return
    end
    recoilOrig.step = gf.recoilStep
    recoilOrig.shot = gf.recoilShot
    recoilOrig.kick = gf.kickShot
    if type(recoilOrig.step) ~= "function" then
        if not recoilWarned then
            recoilWarned = true
            print("[TornadoCheats.Win] GunFeel.recoilStep not found, no recoil unavailable")
        end
        return
    end
    local ok = pcall(function()
        gf.recoilStep = function(a, b)
            if CFG.noRecoil then return Vector2.zero end
            return recoilOrig.step(a, b)
        end
        if type(recoilOrig.shot) == "function" then
            gf.recoilShot = function(a)
                if CFG.noRecoil then return end
                return recoilOrig.shot(a)
            end
        end
        if type(recoilOrig.kick) == "function" then
            gf.kickShot = function(a)
                if CFG.noRecoil then return end
                return recoilOrig.kick(a)
            end
        end
    end)
    if ok then recoilHooked = true end
end

applyWeaponHooks = function()
    if CFG.silentAim or CFG.noSpread then
        installCastHook()
        if castHooked and gunFeel then
            if gunFeel.castPellet ~= patchedCast then
                pcall(function() gunFeel.castPellet = patchedCast end)
            end
            if patchedCastAlt and gunFeel.cast ~= patchedCastAlt then
                pcall(function() gunFeel.cast = patchedCastAlt end)
            end
        end
    end
    if CFG.noRecoil then installRecoilHooks() end
end

weaponStatus = function()
    local rs = game:GetService("ReplicatedStorage")
    local folder = rs:FindFirstChild("RobRushWeapons") or rs:FindFirstChild("RobRunWeapons")
    print("[TornadoCheats.Win] weapon folder: " .. tostring(folder and folder.Name or "none"))
    if folder then
        local child = folder:FindFirstChild("GunFeel")
        print("[TornadoCheats.Win] GunFeel child: " .. tostring(child and child.ClassName or "missing"))
    end
    local modules = rs:FindFirstChild("Modules")
    print("[TornadoCheats.Win] Modules folder: " .. tostring(modules ~= nil))
    if modules then
        local names = {}
        for _, c in ipairs(modules:GetChildren()) do names[#names + 1] = c.Name end
        table.sort(names)
        print("[TornadoCheats.Win] Modules children: " .. table.concat(names, ", "))
    end
    local gf = ensureGunFeel()
    if not gf then
        print("[TornadoCheats.Win] require GunFeel failed")
        return
    end
    local keys = {}
    for k in pairs(gf) do keys[#keys + 1] = tostring(k) end
    table.sort(keys)
    print("[TornadoCheats.Win] GunFeel keys: " .. table.concat(keys, ", "))
    print("[TornadoCheats.Win] castPellet=" .. type(gf.castPellet)
        .. " isOurs=" .. tostring(gf.castPellet == patchedCast)
        .. " installed=" .. tostring(castHooked))
    print("[TornadoCheats.Win] recoilStep=" .. type(gf.recoilStep)
        .. " recoilShot=" .. type(gf.recoilShot)
        .. " kickShot=" .. type(gf.kickShot)
        .. " installed=" .. tostring(recoilHooked))
    print("[TornadoCheats.Win] flags silent=" .. tostring(CFG.silentAim)
        .. " spread=" .. tostring(CFG.noSpread)
        .. " recoil=" .. tostring(CFG.noRecoil)
        .. " casts=" .. tostring(SHOT.casts))
end
end

-- ---------------------------------------------------------------------------
-- manipulation and force hit indicators
-- ---------------------------------------------------------------------------
do
local manipText, forceText, wallText
if DRAW then
    manipText = Drawing.new("Text")
    manipText.Size = 24
    manipText.Center = true
    manipText.Outline = true
    manipText.OutlineColor = Color3.fromRGB(0, 0, 0)
    manipText.Color = Color3.fromRGB(255, 64, 64)
    manipText.Text = "manipulated"
    forceText = Drawing.new("Text")
    forceText.Size = 24
    forceText.Center = true
    forceText.Outline = true
    forceText.OutlineColor = Color3.fromRGB(0, 0, 0)
    forceText.Color = Color3.fromRGB(255, 196, 0)
    forceText.Text = "force hit"
    wallText = Drawing.new("Text")
    wallText.Size = 24
    wallText.Center = true
    wallText.Outline = true
    wallText.OutlineColor = Color3.fromRGB(0, 0, 0)
    wallText.Color = Color3.fromRGB(90, 200, 255)
    wallText.Text = "wallbang"
end

RunService.RenderStepped:Connect(function()
    if not DRAW then return end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)

    local plr = pickTarget(CFG.aimFov)
    local part = targetPart(plr)
    local manipOn = false
    local forceOn = false
    local wallOn = false

    if part then
        forceOn = CFG.forceHit == true
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local ignore = {}
        if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
        if part.Parent then ignore[#ignore + 1] = part.Parent end
        params.FilterDescendantsInstances = ignore
        local origin = cam.CFrame.Position

        if CFG.manipulation then
            local dist = CFG.manipDist or 8
            local offsets = {
                Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0),
                Vector3.new(0, 1, 0), Vector3.new(0, -1, 0),
                Vector3.new(1, 1, 0), Vector3.new(-1, 1, 0),
            }
            for _, off in ipairs(offsets) do
                local o = origin + off.Unit * dist
                if not workspace:Raycast(o, part.Position - o, params) then
                    manipOn = true
                    break
                end
            end
        end

        if CFG.wallbang then
            wallOn = workspace:Raycast(origin, part.Position - origin, params) ~= nil
        end
    end

    if manipText then
        manipText.Visible = manipOn
        manipText.Position = center + Vector2.new(0, 36)
    end
    if forceText then
        forceText.Visible = forceOn
        forceText.Position = center + Vector2.new(0, 66)
    end
    if wallText then
        wallText.Visible = wallOn
        wallText.Position = center + Vector2.new(0, 96)
    end
end)
end

-- ---------------------------------------------------------------------------
-- target hud and target line
-- ---------------------------------------------------------------------------

do
local hud = new("Frame", {
    Name = "TornadoTargetHud",
    Size = UDim2.fromOffset(280, 72),
    Position = UDim2.new(0.5, -140, 1, -110),
    BackgroundColor3 = Color3.fromRGB(22, 21, 27),
    BorderSizePixel = 0,
    Visible = false,
    ZIndex = 20,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0, 10) }, hud)
new("UIStroke", { Color = Color3.fromRGB(255, 79, 216), Thickness = 1, Transparency = 0.4 }, hud)

local icon = new("ImageLabel", {
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.fromOffset(10, 12),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BorderSizePixel = 0,
    Image = "",
    ZIndex = 21,
}, hud)
new("UICorner", { CornerRadius = UDim.new(0, 6) }, icon)
new("UIStroke", { Color = Color3.fromRGB(42, 40, 52), Thickness = 1 }, icon)

local nameLbl = new("TextLabel", {
    Text = "",
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextColor3 = Color3.new(1, 1, 1),
    TextTransparency = 0.1,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(68, 5),
    Size = UDim2.new(1, -150, 0, 18),
    ZIndex = 21,
}, hud)
local roleLbl = new("TextLabel", {
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = Color3.new(1, 1, 1),
    TextTransparency = 0.45,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(68, 22),
    Size = UDim2.new(1, -150, 0, 14),
    ZIndex = 21,
}, hud)
local distLbl = new("TextLabel", {
    Text = "",
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(255, 182, 238),
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Right,
    Position = UDim2.new(1, -76, 0, 5),
    Size = UDim2.fromOffset(66, 18),
    ZIndex = 21,
}, hud)
local armorLbl = new("TextLabel", {
    Text = "",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = Color3.new(1, 1, 1),
    TextTransparency = 0.5,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Right,
    Position = UDim2.new(1, -86, 0, 22),
    Size = UDim2.fromOffset(76, 14),
    ZIndex = 21,
}, hud)
local hpBg = new("Frame", {
    Position = UDim2.fromOffset(68, 44),
    Size = UDim2.new(1, -78, 0, 8),
    BackgroundColor3 = Color3.fromRGB(14, 14, 17),
    BorderSizePixel = 0,
    ZIndex = 21,
}, hud)
new("UICorner", { CornerRadius = UDim.new(0, 4) }, hpBg)
local hpFill = new("Frame", {
    Size = UDim2.fromScale(0, 1),
    BackgroundColor3 = Color3.fromRGB(110, 231, 168),
    BorderSizePixel = 0,
    ZIndex = 22,
}, hpBg)
new("UICorner", { CornerRadius = UDim.new(0, 4) }, hpFill)
local hpTxt = new("TextLabel", {
    Text = "",
    Font = Enum.Font.Code,
    TextSize = 10,
    TextColor3 = Color3.new(1, 1, 1),
    TextTransparency = 0.55,
    BackgroundTransparency = 1,
    TextXAlignment = Enum.TextXAlignment.Left,
    Position = UDim2.fromOffset(68, 54),
    Size = UDim2.new(1, -78, 0, 14),
    ZIndex = 21,
}, hud)

local hudLine
if DRAW then
    hudLine = Drawing.new("Line")
    hudLine.Thickness = 1
    hudLine.Transparency = 0.75
    hudLine.Color = Color3.fromRGB(255, 79, 216)
end

local avatarCache = {}
local avatarFor = nil

local function updateAvatar(plr)
    if avatarFor == plr then return end
    avatarFor = plr
    local cached = avatarCache[plr.UserId]
    if cached then
        icon.Image = cached
        return
    end
    task.spawn(function()
        local ok, img = pcall(function()
            return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if ok and type(img) == "string" then
            avatarCache[plr.UserId] = img
            if avatarFor == plr then
                icon.Image = img
            end
        end
    end)
end

RunService.RenderStepped:Connect(function()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local plr = pickTarget(CFG.aimFov)
    local part = targetPart(plr)
    local show = CFG.targetHud == true and plr ~= nil and part ~= nil
    hud.Visible = show
    if not show then
        if hudLine then hudLine.Visible = false end
        return
    end

    local _, _, root = getChar()
    local d = root and (part.Position - root.Position).Magnitude or 0
    local thum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
    local hp = thum and thum.Health or 0
    local maxhp = thum and thum.MaxHealth or 100
    local frac = math.clamp(hp / math.max(maxhp, 1), 0, 1)

    nameLbl.Text = plr.Name
    roleLbl.Text = tostring(getRole(plr) or "player")
    distLbl.Text = string.format("%dm", math.floor(d))

    local armor = 0
    local okA, a = pcall(function() return plr:GetAttribute("Armor") end)
    if okA and type(a) == "number" then armor = a end
    for _, v in ipairs(plr:GetChildren()) do
        if (v:IsA("NumberValue") or v:IsA("IntValue")) and v.Name:lower():find("armor") then
            armor = v.Value
        end
    end
    armorLbl.Text = string.format("Armor %d", math.floor(armor))

    hpFill.Size = UDim2.new(frac, 0, 1, 0)
    if frac > 0.6 then
        hpFill.BackgroundColor3 = Color3.fromRGB(110, 231, 168)
    elseif frac > 0.3 then
        hpFill.BackgroundColor3 = Color3.fromRGB(255, 210, 90)
    else
        hpFill.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
    end
    hpTxt.Text = string.format("HP %d / %d", math.floor(hp), math.floor(maxhp))

    updateAvatar(plr)

    if hudLine then
        local sp, on = cam:WorldToViewportPoint(part.Position)
        hudLine.Visible = CFG.targetLines == true and on
        if on then
            hudLine.From = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
            hudLine.To = Vector2.new(sp.X, sp.Y)
        end
    end
end)
end

local bullets = {}
local function isBulletName(name)
    if type(name) ~= "string" then return false end
    local n = name:lower()
    return n:find("bullet", 1, true) or n:find("projectile", 1, true) or n:find("tracer", 1, true)
end
local function trackBullet(inst)
    if inst and inst:IsA("BasePart") and isBulletName(inst.Name) then
        bullets[inst] = true
    end
end
workspace.DescendantAdded:Connect(function(inst) safe(trackBullet, inst) end)
workspace.DescendantRemoving:Connect(function(inst) bullets[inst] = nil end)

local function scanBullets()
    local ok, list = pcall(function() return workspace:GetDescendants() end)
    if not ok or type(list) ~= "table" then return end
    for i = 1, #list do
        local inst = list[i]
        if inst then safe(trackBullet, inst) end
    end
end

task.spawn(function()
    local scanned = false
    while true do
        task.wait(0.1)
        if CFG.bulletTp then
            if not scanned then
                scanned = true
                safe(scanBullets)
            end
            local target = targetPart(pickTarget())
            if target then
                for b in pairs(bullets) do
                    if b.Parent then
                        safe(function()
                            b.CFrame = CFrame.new(target.Position)
                            b.AssemblyLinearVelocity = Vector3.new()
                        end)
                    else
                        bullets[b] = nil
                    end
                end
            end
        else
            scanned = false
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(CFG.autoShootDelay)
        if CFG.autoShoot then
            local plr = pickTarget()
            if plr then
                lastTargetName = plr.Name
                fireWeapon(targetPart(plr))
            end
        end
    end
end)

local applyWorld, resetWorld
do
local worldOrig
local fx = {}
local shadowOrig = nil

local function fxGet(class, key)
    local inst = fx[key]
    if inst and inst.Parent then return inst end
    local found = Lighting:FindFirstChild("RR_" .. key)
    if not found then
        found = new(class, { Name = "RR_" .. key, Parent = Lighting })
    end
    fx[key] = found
    return found
end

local function applyEffects()
    if CFG.noShadows then        if shadowOrig == nil then
            shadowOrig = Lighting.GlobalShadows
        end
        Lighting.GlobalShadows = false
    elseif shadowOrig ~= nil then
        Lighting.GlobalShadows = shadowOrig
        shadowOrig = nil
    end

    if CFG.ccOn or CFG.worldMod then
        local cc = fxGet("ColorCorrectionEffect", "CC")
        cc.Enabled = true
        if CFG.ccOn then
            cc.Brightness = CFG.ccBright / 100
            cc.Contrast = CFG.ccContrast / 100
            cc.Saturation = CFG.ccSat / 100
            cc.TintColor = color("ccTint")
        else
            cc.Brightness = CFG.exposure / 100
            cc.Contrast = 0
            cc.Saturation = CFG.saturation / 100
            cc.TintColor = Color3.new(1, 1, 1)
        end
    elseif fx["CC"] then
        fx["CC"].Enabled = false
    end

    if CFG.bloomOn then
        local bloom = fxGet("BloomEffect", "Bloom")
        bloom.Enabled = true
        bloom.Intensity = CFG.bloomIntensity
        bloom.Size = math.clamp(math.floor(CFG.bloomSize), 0, 56)
        bloom.Threshold = CFG.bloomThreshold
    elseif fx["Bloom"] then
        fx["Bloom"].Enabled = false
    end

    if CFG.blurOn then
        local blur = fxGet("BlurEffect", "Blur")
        blur.Enabled = true
        blur.Size = math.clamp(math.floor(CFG.blurSize), 0, 56)
    elseif fx["Blur"] then
        fx["Blur"].Enabled = false
    end

    if CFG.atmoOn then
        local atmo = fxGet("Atmosphere", "Atmo")
        atmo.Enabled = true
        atmo.Density = CFG.atmoDensity
        atmo.Haze = CFG.atmoHaze
        atmo.Glare = CFG.atmoGlare
        atmo.Color = color("fogColor")
        atmo.Decay = color("fogColor")
    elseif fx["Atmo"] then
        fx["Atmo"].Enabled = false
    end

    if CFG.cloudsOn then
        local clouds = fxGet("Clouds", "Clouds")
        clouds.Enabled = true
        clouds.Cover = CFG.cloudCover
        clouds.Density = CFG.cloudDensity
    elseif fx["Clouds"] then
        fx["Clouds"].Enabled = false
    end
end

applyWorld = function()
    if CFG.worldMod then
        if not worldOrig then
            worldOrig = {
                Brightness = Lighting.Brightness,
                ClockTime = Lighting.ClockTime,
                FogEnd = Lighting.FogEnd,
                FogStart = Lighting.FogStart,
                FogColor = Lighting.FogColor,
                Ambient = Lighting.Ambient,
                OutdoorAmbient = Lighting.OutdoorAmbient,
                EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
                EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
                ExposureCompensation = Lighting.ExposureCompensation,
                GlobalShadows = Lighting.GlobalShadows,
            }
        end
        Lighting.Brightness = CFG.brightness
        Lighting.ClockTime = CFG.clockTime
        Lighting.FogEnd = CFG.fogEnd
        Lighting.FogStart = CFG.fogStart
        Lighting.FogColor = color("fogColor")
        Lighting.Ambient = color("ambientColor")
        Lighting.OutdoorAmbient = color("outdoorColor")
        Lighting.EnvironmentDiffuseScale = CFG.envDiffuse
        Lighting.EnvironmentSpecularScale = CFG.envSpecular
        Lighting.ExposureCompensation = CFG.exposureComp
    end
    applyEffects()
end

resetWorld = function()
    if worldOrig then
        Lighting.Brightness = worldOrig.Brightness
        Lighting.ClockTime = worldOrig.ClockTime
        Lighting.FogEnd = worldOrig.FogEnd
        Lighting.FogStart = worldOrig.FogStart
        Lighting.FogColor = worldOrig.FogColor
        Lighting.Ambient = worldOrig.Ambient
        Lighting.OutdoorAmbient = worldOrig.OutdoorAmbient
        Lighting.EnvironmentDiffuseScale = worldOrig.EnvironmentDiffuseScale
        Lighting.EnvironmentSpecularScale = worldOrig.EnvironmentSpecularScale
        Lighting.ExposureCompensation = worldOrig.ExposureCompensation
        Lighting.GlobalShadows = worldOrig.GlobalShadows
        worldOrig = nil
    end
    applyEffects()
end

task.spawn(function()
    while true do
        task.wait(0.75)
        safe(applyWorld)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.75)
        local cam = workspace.CurrentCamera
        if cam and CFG.fovValue ~= 70 and math.abs(cam.FieldOfView - CFG.fovValue) > 0.1 then
            cam.FieldOfView = CFG.fovValue
        end
    end
end)
end

local setFullbright
do
local fbStore
setFullbright = function(on)
    if on then
        if not fbStore then
            fbStore = {
                Brightness = Lighting.Brightness,
                Ambient = Lighting.Ambient,
                OutdoorAmbient = Lighting.OutdoorAmbient,
                ClockTime = Lighting.ClockTime,
                GlobalShadows = Lighting.GlobalShadows,
                FogEnd = Lighting.FogEnd,
            }
        end
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.new(1, 1, 1)
        Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 1e9
    elseif fbStore then
        Lighting.Brightness = fbStore.Brightness
        Lighting.Ambient = fbStore.Ambient
        Lighting.OutdoorAmbient = fbStore.OutdoorAmbient
        Lighting.ClockTime = fbStore.ClockTime
        Lighting.GlobalShadows = fbStore.GlobalShadows
        Lighting.FogEnd = fbStore.FogEnd
        fbStore = nil
    end
end
end

do
local spinAngle = 0
RunService.Heartbeat:Connect(function(dt)
    if not CFG.spinbot then
        spinAngle = 0
        return
    end
    local _, hum, root = getChar()
    if not root then return end
    if hum and (hum.SeatPart or hum.Sit) then return end
    spinAngle = (spinAngle + math.rad(CFG.spinSpeed) * (dt or 0)) % (math.pi * 2)
    root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, spinAngle, 0)
end)
end

local stopFreecam
do
local freecamCF, freecamLast
stopFreecam = function()
    local cam = workspace.CurrentCamera
    if cam then
        cam.CameraType = Enum.CameraType.Custom
        if LocalPlayer.Character then
            local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then cam.CameraSubject = hum end
        end
    end
    freecamCF = nil
end

RunService.RenderStepped:Connect(function()
    if not CFG.freecam then
        if freecamCF then stopFreecam() end
        return
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    if not freecamCF then
        freecamCF = cam.CFrame
        cam.CameraType = Enum.CameraType.Scriptable
        freecamLast = os.clock()
        return
    end
    local now = os.clock()
    local dt = freecamLast and (now - freecamLast) or 0
    freecamLast = now
    local okDelta, delta = pcall(function() return UserInputService:GetMouseDelta() end)
    if okDelta and typeof(delta) == "Vector2" then
        freecamCF = freecamCF * CFrame.Angles(0, -delta.X * 0.003, 0) * CFrame.Angles(-delta.Y * 0.003, 0, 0)
    end
    local move = Vector3.new()
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += freecamCF.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= freecamCF.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= freecamCF.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += freecamCF.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, 1, 0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, 1, 0) end
    if move.Magnitude > 0 then
        freecamCF = freecamCF + move.Unit * CFG.freecamSpeed * dt
    end
    cam.CFrame = freecamCF
end)
end




-- ---------------------------------------------------------------------------
-- superman fly (ported from BLAST universal)
-- ---------------------------------------------------------------------------
local stopFly, applyFly
do
local flyConn, flyOrigC0, flyActive = nil, nil, false

stopFly = function()
    flyActive = false
    if flyConn then
        safe(function() flyConn:Disconnect() end)
        flyConn = nil
    end
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            safe(function() hum.PlatformStand = false end)
        end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            for _, n in ipairs({ "FlyBV", "FlyBG" }) do
                local p = hrp:FindFirstChild(n)
                if p then safe(function() p:Destroy() end) end
            end
        end
    end
    if flyOrigC0 then
        for joint, c0 in pairs(flyOrigC0) do
            if joint.Parent then
                safe(function() joint.C0 = c0 end)
            end
        end
        flyOrigC0 = nil
    end
end

local function startFly()
    local char = LocalPlayer.Character
    if not char then return end
    stopFly()
    local rS = char:FindFirstChild("RightShoulder") or char:FindFirstChild("Right Shoulder")
    local lS = char:FindFirstChild("LeftShoulder") or char:FindFirstChild("Left Shoulder")
    local rH = char:FindFirstChild("RightHip") or char:FindFirstChild("Right Hip")
    local lH = char:FindFirstChild("LeftHip") or char:FindFirstChild("Left Hip")
    flyOrigC0 = {}
    for _, joint in ipairs({ rS, lS, rH, lH }) do
        if joint then flyOrigC0[joint] = joint.C0 end
    end
    local function tw(joint, c0)
        if joint then
            safe(function()
                TweenService:Create(joint, TweenInfo.new(0.4, Enum.EasingStyle.Quad), { C0 = c0 }):Play()
            end)
        end
    end
    tw(rS, CFrame.new(1, 0.5, 0) * CFrame.Angles(math.rad(-90), 0, 0))
    tw(lS, CFrame.new(-1, 0.5, 0) * CFrame.Angles(math.rad(-90), 0, 0))
    tw(rH, CFrame.new(1, -1, 0) * CFrame.Angles(math.rad(10), 0, 0))
    tw(lH, CFrame.new(-1, -1, 0) * CFrame.Angles(math.rad(10), 0, 0))
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then safe(function() hum.PlatformStand = true end) end

    local cam = workspace.CurrentCamera
    flyConn = RunService.RenderStepped:Connect(function(dt)
        if not CFG.fly then return end
        local char2 = LocalPlayer.Character
        local hrp = char2 and char2:FindFirstChild("HumanoidRootPart")
        local hum2 = char2 and char2:FindFirstChildOfClass("Humanoid")
        if not hrp or not hum2 then return end
        hum2.PlatformStand = true

        local bv = hrp:FindFirstChild("FlyBV")
        if not bv then
            bv = new("BodyVelocity", {
                Name = "FlyBV",
                MaxForce = Vector3.new(math.huge, math.huge, math.huge),
                Velocity = Vector3.zero,
                Parent = hrp,
            })
        end
        local bg = hrp:FindFirstChild("FlyBG")
        if not bg then
            bg = new("BodyGyro", {
                Name = "FlyBG",
                MaxTorque = Vector3.new(math.huge, math.huge, math.huge),
                P = 12000,
                D = 800,
                Parent = hrp,
            })
        end

        local dir = Vector3.zero
        if cam then
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end

        local speed = CFG.flySpeed or 60
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then speed *= 2 end

        if dir.Magnitude > 0 then
            dir = dir.Unit
            local targetCF = CFrame.lookAt(hrp.Position, hrp.Position + dir, Vector3.yAxis)
            local tiltCF = targetCF * CFrame.Angles(math.rad(-30), 0, 0)
            bg.CFrame = bg.CFrame:Lerp(tiltCF, math.clamp(dt * 6, 0, 1))
        elseif cam then
            local targetCF = CFrame.lookAt(hrp.Position, hrp.Position + cam.CFrame.LookVector, Vector3.yAxis)
            bg.CFrame = bg.CFrame:Lerp(targetCF, math.clamp(dt * 6, 0, 1))
        end
        bv.Velocity = bv.Velocity:Lerp(dir * speed, math.clamp(dt * 10, 0, 1))
    end)
    flyActive = true
end

applyFly = function()
    if CFG.fly and not flyActive then
        startFly()
    elseif not CFG.fly and flyActive then
        stopFly()
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    if flyActive then stopFly() end
    task.wait(0.6)
    if CFG.fly then startFly() end
end)
end

-- ---------------------------------------------------------------------------
-- flight (ported from ahook)
-- ---------------------------------------------------------------------------
local applyFlight
do
local flightConn = nil

local function stopFlight()
    if flightConn then
        safe(function() flightConn:Disconnect() end)
        flightConn = nil
    end
    local _, _, root = getChar()
    if root then
        safe(function() root.Anchored = false end)
    end
end

applyFlight = function()
    if CFG.flight then
        if CFG.fly then
            CFG.fly = false
            safe(stopFly)
        end
        if flightConn then return end
        flightConn = RunService.RenderStepped:Connect(function()
            if not CFG.flight then return end
            local _, _, root = getChar()
            if not root then return end
            local cf = root.CFrame
            local _, yaw, roll = cf:ToOrientation()
            local flat = CFrame.new(cf.Position) * CFrame.fromOrientation(0, yaw, roll)
            local dir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += flat.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= flat.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += flat.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= flat.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.C) then dir -= Vector3.yAxis end
            if dir.Magnitude == 0 then
                if not root.Anchored then
                    safe(function() root.Anchored = true end)
                end
                return
            end
            if root.Anchored then
                safe(function() root.Anchored = false end)
            end
            local speed = CFG.flightSpeed or 60
            local vel = dir.Unit * Vector3.new(speed, 16, speed)
            if vel.X ~= vel.X then
                vel = Vector3.zero
            end
            root.Velocity = vel
        end)
    elseif flightConn then
        stopFlight()
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.6)
    if CFG.flight then safe(applyFlight) end
end)
end

local fetchAsset, loadBundleModel
do
fetchAsset = function(id)
    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(id))
    end)
    if ok and type(objs) == "table" and #objs > 0 then
        for _, o in ipairs(objs) do
            if o:IsA("Model") and o:FindFirstChildOfClass("Humanoid") then
                return o
            end
        end
        for _, o in ipairs(objs) do
            if o:IsA("Model") then
                return o
            end
        end
        return objs[1]
    end
    local ok2, model = pcall(function()
        return game:GetService("InsertService"):LoadAsset(id)
    end)
    if ok2 and model then
        return model:FindFirstChildWhichIsA("Model") or model
    end
    return nil
end

loadBundleModel = function(id)
    local ok, body = pcall(function()
        return game:HttpGet("https://catalog.roblox.com/v1/bundles/details?bundleId=" .. tostring(id))
    end)
    if not ok or type(body) ~= "string" or #body == 0 then
        return nil
    end
    local ok2, data = pcall(function()
        return game:GetService("HttpService"):JSONDecode(body)
    end)
    if not ok2 or type(data) ~= "table" or type(data.items) ~= "table" then
        return nil
    end
    for _, item in ipairs(data.items) do
        if item.id then
            local model = fetchAsset(item.id)
            if model then
                return model
            end
        end
    end
    return nil
end
end

local overlayModel, overlayHidden = nil, {}
local clearOverlay, loadOverlayModel, hideRealCharacter
do
hideRealCharacter = function(on)
    local char = LocalPlayer.Character
    if not char then return end
    if on then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and overlayHidden[p] == nil then
                overlayHidden[p] = p.Transparency
                p.Transparency = 1
            end
        end
    else
        for part, t in pairs(overlayHidden) do
            if part.Parent then safe(function() part.Transparency = t end) end
        end
        overlayHidden = {}
    end
end

clearOverlay = function()
    if overlayModel then
        safe(function() overlayModel:Destroy() end)
        overlayModel = nil
    end
    hideRealCharacter(false)
end

local function applyOverlay(model)
    clearOverlay()
    local char, _, hrp = getChar()
    if not char or not hrp then
        warn("[TornadoCheats.Win] no character for overlay")
        return
    end
    if not model:IsA("Model") then
        local wrapper = new("Model", { Name = "RROverlay" })
        model.Parent = wrapper
        model = wrapper
    end
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("Humanoid") or d:IsA("Animator") or d:IsA("Script") or d:IsA("LocalScript") then
            safe(function() d:Destroy() end)
        elseif d:IsA("BasePart") then
            d.Anchored = true
            d.CanCollide = false
            d.Massless = true
        end
    end
    safe(function() model:ScaleTo(CFG.overlayScale) end)
    model.Name = "RROverlay"
    model:PivotTo(hrp.CFrame * CFrame.new(0, CFG.overlayY, 0))
    model.Parent = workspace
    overlayModel = model
    hideRealCharacter(CFG.hideReal)
end

loadOverlayModel = function()
    local id = tonumber(CFG.modelId)
    if not id then
        warn("[TornadoCheats.Win] model id is not a number")
        return
    end
    local model = fetchAsset(id)
    if not model then model = loadBundleModel(id) end
    if not model then
        warn("[TornadoCheats.Win] could not load " .. tostring(id))
        return
    end
    applyOverlay(model)
end

RunService.RenderStepped:Connect(function()
    if overlayModel and overlayModel.Parent then
        local _, _, hrp = getChar()
        if hrp then
            overlayModel:PivotTo(hrp.CFrame * CFrame.new(0, CFG.overlayY, 0))
        end
    end
end)
end

-- ---------------------------------------------------------------------------
-- gun model changer
-- ---------------------------------------------------------------------------
local clearGun, applyGun
do
local gunOverlay = nil
local gunHidden = {}
local gunHiddenFor = nil
local gunNameSet = {}
local lastGunTry = 0

local function collectGunNames()
    local set = {}
    safe(function()
        local rs = game:GetService("ReplicatedStorage")
        local folder = rs:FindFirstChild("RobRushWeapons") or rs:FindFirstChild("RobRunWeapons")
        local models = folder and folder:FindFirstChild("Models")
        if models then
            for _, m in ipairs(models:GetChildren()) do
                set[m.Name] = true
                set[(m.Name:gsub("_M%d$", ""))] = true
            end
        end
    end)
    return set
end
gunNameSet = collectGunNames()

local function restoreGun()
    for part, t in pairs(gunHidden) do
        if part.Parent then
            safe(function() part.Transparency = t end)
        end
    end
    gunHidden = {}
    gunHiddenFor = nil
end

clearGun = function()
    if gunOverlay then
        safe(function() gunOverlay:Destroy() end)
        gunOverlay = nil
    end
    restoreGun()
end

local function hideGun(gun)
    if gunHiddenFor == gun then return end
    restoreGun()
    gunHiddenFor = gun
    for _, p in ipairs(gun:GetDescendants()) do
        if p:IsA("BasePart") and p.Transparency < 1 then
            gunHidden[p] = p.Transparency
            safe(function() p.Transparency = 1 end)
        end
    end
end

local function findGunModel()
    local cam = workspace.CurrentCamera
    local char = LocalPlayer.Character
    local function scan(root, allowAny)
        if not root then return nil end
        local fallback = nil
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("Model") and not d:IsA("Accessory") and d ~= char then
                if d:FindFirstChildWhichIsA("MeshPart", true) then
                    local n = d.Name:lower()
                    if gunNameSet[d.Name] or n:find("weapon", 1, true) or n:find("gun", 1, true) then
                        return d
                    end
                    if allowAny and not fallback then
                        fallback = d
                    end
                end
            end
        end
        return fallback
    end
    return scan(cam, true) or scan(char, false)
end

local function loadGunModel()
    local id = tonumber(CFG.gunModelId)
    if not id then
        warn("[TornadoCheats.Win] gun model id is not a number")
        return
    end
    if gunOverlay then
        safe(function() gunOverlay:Destroy() end)
        gunOverlay = nil
    end
    local model = fetchAsset(id)
    if not model then model = loadBundleModel(id) end
    if not model then
        warn("[TornadoCheats.Win] could not load gun model " .. tostring(id))
        return
    end
    if not model:IsA("Model") then
        local wrapper = new("Model", { Name = "RRGun" })
        model.Parent = wrapper
        model = wrapper
    end
    for _, d in ipairs(model:GetDescendants()) do
        if d:IsA("Humanoid") or d:IsA("Animator") or d:IsA("Script") or d:IsA("LocalScript") then
            safe(function() d:Destroy() end)
        elseif d:IsA("BasePart") then
            d.Anchored = true
            d.CanCollide = false
            d.CanTouch = false
            d.Massless = true
        end
    end
    model.Name = "RRGun"
    model.Parent = workspace
    gunOverlay = model
    safe(function() model:ScaleTo(CFG.gunScale) end)
    print("[TornadoCheats.Win] gun model loaded")
end

applyGun = function()
    if not CFG.gunChanger then
        clearGun()
        return
    end
    if next(gunNameSet) == nil then
        gunNameSet = collectGunNames()
    end
    if not gunOverlay and os.clock() - lastGunTry > 1 then
        lastGunTry = os.clock()
        loadGunModel()
    end
    if gunOverlay then
        safe(function() gunOverlay:ScaleTo(CFG.gunScale) end)
    end
end

local function updateGun()
    if not CFG.gunChanger then
        if gunOverlay or gunHiddenFor then clearGun() end
        return
    end
    if not gunOverlay then return end
    local gun = findGunModel()
    if gun then
        if not gunOverlay.Parent then
            gunOverlay.Parent = workspace
        end
        hideGun(gun)
        local cf = gun:GetPivot()
            * CFrame.new(0, CFG.gunY or 0, 0)
            * CFrame.Angles(0, math.rad(CFG.gunRot or 0), 0)
        safe(function() gunOverlay:PivotTo(cf) end)
    else
        restoreGun()
        if gunOverlay.Parent then
            gunOverlay.Parent = nil
        end
    end
end

RunService.RenderStepped:Connect(function()
    safe(updateGun)
end)
end

-- ---------------------------------------------------------------------------
-- car noclip
-- ---------------------------------------------------------------------------
local currentCar, restoreCar
do
local carOrig = {}
local carCurrent = nil

currentCar = function()
    local _, hum = getChar()
    local seat = hum and hum.SeatPart
    if not seat then return nil end
    local node = seat
    while node do
        if node:IsA("Model") and node.Parent and node.Parent.Name == "Cars" then
            return node
        end
        node = node.Parent
    end
    return seat:FindFirstAncestorOfClass("Model")
end

restoreCar = function()
    for part, canCollide in pairs(carOrig) do
        if part.Parent then
            safe(function() part.CanCollide = canCollide end)
        end
    end
    carOrig = {}
    carCurrent = nil
end

local function noclipCar(car)
    if carCurrent ~= car then
        restoreCar()
        carCurrent = car
    end
    for _, part in ipairs(car:GetDescendants()) do
        if part:IsA("BasePart") then
            if carOrig[part] == nil then
                carOrig[part] = part.CanCollide
            end
            part.CanCollide = false
        end
    end
end

task.spawn(function()
    while true do
        task.wait(0.15)
        if CFG.carNoclip then
            local car = currentCar()
            if car then
                noclipCar(car)
            elseif carCurrent then
                restoreCar()
            end
        elseif carCurrent then
            restoreCar()
        end
    end
end)
end

-- ---------------------------------------------------------------------------
-- car fly (slow, smooth)
-- ---------------------------------------------------------------------------
local applyCarFly
do
local bv, bg, conn, part

local function stopCarFly()
    if conn then
        safe(function() conn:Disconnect() end)
        conn = nil
    end
    if bv then
        safe(function() bv:Destroy() end)
        bv = nil
    end
    if bg then
        safe(function() bg:Destroy() end)
        bg = nil
    end
    part = nil
end

applyCarFly = function()
    if not CFG.carFly then
        if bv or bg or conn then stopCarFly() end
        return
    end
    local car = currentCar()
    if not car then
        if bv or bg or conn then stopCarFly() end
        return
    end
    local newPart = car.PrimaryPart or car:FindFirstChildWhichIsA("BasePart")
    if not newPart then return end
    if part ~= newPart then
        stopCarFly()
        part = newPart
        bv = new("BodyVelocity", {
            MaxForce = Vector3.new(1e6, 1e6, 1e6),
            P = 3000,
            Parent = part,
        })
        bg = new("BodyGyro", {
            MaxTorque = Vector3.new(1e6, 1e6, 1e6),
            P = 3000,
            D = 400,
            Parent = part,
        })
        conn = RunService.RenderStepped:Connect(function(dt)
            if not CFG.carFly or not bv or not bv.Parent or not bg or not bg.Parent or not part then
                return
            end
            local cam = workspace.CurrentCamera
            local dir = Vector3.zero
            if cam then
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.C) then dir -= Vector3.yAxis end
            local speed = CFG.carFlySpeed or 40
            local target = Vector3.zero
            if dir.Magnitude > 0 then target = dir.Unit * speed end
            bv.Velocity = bv.Velocity:Lerp(target, math.clamp(dt * 2.2, 0, 1))
            local look = cam and cam.CFrame.LookVector or part.CFrame.LookVector
            bg.CFrame = bg.CFrame:Lerp(
                CFrame.lookAt(part.Position, part.Position + look),
                math.clamp(dt * 2, 0, 1)
            )
        end)
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.6)
    if CFG.carFly then safe(applyCarFly) end
end)
end

-- ---------------------------------------------------------------------------
-- auto enter nearest car
-- ---------------------------------------------------------------------------
local enterNearestCar
do
local enterCooldown = 0

local function findNearestCar()
    local _, _, root = getChar()
    if not root then return nil end
    local cars = workspace:FindFirstChild("Cars")
    if not cars then return nil end
    local best, bestD = nil, CFG.enterCarRange or 200
    for _, car in ipairs(cars:GetChildren()) do
        if car:IsA("Model") then
            local part = car.PrimaryPart
            if not part then
                part = car:FindFirstChildWhichIsA("BasePart")
            end
            if part then
                local d = dist(part.Position, root.Position)
                if d < bestD then
                    best = car
                    bestD = d
                end
            end
        end
    end
    return best
end

local function enterCar(car)
    local char, hum, root = getChar()
    if not char or not hum or not root then return false end

    local prompts, clicks, seats = {}, {}, {}
    local telePart = nil
    for _, d in ipairs(car:GetDescendants()) do
        if d:IsA("ProximityPrompt") then
            prompts[#prompts + 1] = d
            if not telePart and d.Parent and d.Parent:IsA("BasePart") then
                telePart = d.Parent
            end
        elseif d:IsA("ClickDetector") then
            clicks[#clicks + 1] = d
        elseif d:IsA("VehicleSeat") or d:IsA("Seat") then
            seats[#seats + 1] = d
        end
    end

    local target = nil
    if telePart then
        target = telePart.CFrame * CFrame.new(0, 2, 0)
    elseif seats[1] then
        target = seats[1].CFrame * CFrame.new(0, 3, 0)
    else
        local p = car.PrimaryPart or car:FindFirstChildWhichIsA("BasePart")
        if p then target = p.CFrame * CFrame.new(0, 3, 0) end
    end

    if target then
        root.AssemblyLinearVelocity = Vector3.zero
        safe(function() char:PivotTo(target) end)
    end

    local part = car.PrimaryPart or car:FindFirstChildWhichIsA("BasePart")
    task.spawn(function()
        for _ = 1, 12 do
            local _, h2 = getChar()
            if h2 and (h2.SeatPart or h2.Sit) then return end
            for _, p in ipairs(prompts) do
                if p.Enabled and type(fireproximityprompt) == "function" then
                    safe(fireproximityprompt, p)
                end
            end
            for _, c in ipairs(clicks) do
                if type(fireclickdetector) == "function" then
                    safe(fireclickdetector, c)
                end
            end
            if part and type(firetouchinterest) == "function" then
                local _, _, r2 = getChar()
                if r2 then
                    safe(firetouchinterest, r2, part, false)
                    safe(firetouchinterest, r2, part, true)
                end
            end
            task.wait(0.08)
        end
    end)
    return true
end

enterNearestCar = function()
    local car = findNearestCar()
    if not car then
        print("[TornadoCheats.Win] no car in range")
        return false
    end
    local ok = enterCar(car)
    print(ok and ("[TornadoCheats.Win] entering " .. car.Name) or "[TornadoCheats.Win] could not enter " .. car.Name)
    return ok
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if CFG.autoEnterCar and not inSeat() and os.clock() - enterCooldown > 1 then
            local car = findNearestCar()
            if car and enterCar(car) then
                enterCooldown = os.clock()
            end
        end
    end
end)
end

-- ---------------------------------------------------------------------------
-- unlock doors
-- ---------------------------------------------------------------------------
local applyDoors
do
local saved = {}

local function isDoorName(name)
    local n = name:lower()
    return n:find("door", 1, true) or n:find("gate", 1, true)
        or n:find("shutter", 1, true) or n:find("locked", 1, true)
        or n:find("barrier", 1, true) or n:find("vault", 1, true)
end

applyDoors = function()
    if not CFG.unlockDoors then
        for part, data in pairs(saved) do
            if part.Parent then
                safe(function()
                    part.CanCollide = data.collide
                    part.Transparency = data.transp
                end)
            end
        end
        saved = {}
        return
    end

    local roots = { workspace:FindFirstChild("LootyMap"), workspace }
    local seen = {}
    for _, root in ipairs(roots) do
        if root then
            for _, d in ipairs(root:GetDescendants()) do
                if not seen[d] and isDoorName(d.Name) then
                    seen[d] = true
                    local ok, attrs = pcall(function() return d:GetAttributes() end)
                    if ok and type(attrs) == "table" then
                        for k, v in pairs(attrs) do
                            local lk = tostring(k):lower()
                            if type(v) == "boolean" then
                                if lk:find("lock") then safe(function() d:SetAttribute(k, false) end) end
                                if lk:find("open") then safe(function() d:SetAttribute(k, true) end) end
                                if lk:find("closed") then safe(function() d:SetAttribute(k, false) end) end
                            end
                        end
                    end
                    for _, v in ipairs(d:GetDescendants()) do
                        if v:IsA("BoolValue") then
                            local n = v.Name:lower()
                            if n:find("lock") or n:find("closed") or n:find("shut") then
                                safe(function() v.Value = false end)
                            elseif n:find("open") or n:find("unlock") then
                                safe(function() v.Value = true end)
                            end
                        elseif v:IsA("NumberValue") and v.Name:lower():find("lock") then
                            safe(function() v.Value = 0 end)
                        elseif v:IsA("ProximityPrompt") and v.Enabled and type(fireproximityprompt) == "function" then
                            safe(fireproximityprompt, v)
                        elseif v:IsA("BasePart") then
                            if saved[v] == nil then
                                saved[v] = { collide = v.CanCollide, transp = v.Transparency }
                            end
                            safe(function() v.CanCollide = false end)
                        end
                    end
                    if d:IsA("BasePart") then
                        if saved[d] == nil then
                            saved[d] = { collide = d.CanCollide, transp = d.Transparency }
                        end
                        safe(function() d.CanCollide = false end)
                    end
                end
            end
        end
    end
end

task.spawn(function()
    while true do
        task.wait(1)
        if CFG.unlockDoors then safe(applyDoors) end
    end
end)
end

-- ---------------------------------------------------------------------------
-- emotes
-- ---------------------------------------------------------------------------
local applyEmote
do
local anim, track, boundChar = nil, nil, nil
local EMOTE_ID = "124573621747512"
local candidates = nil
local playEmoteAt = 0

local function fetchText(url)
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if ok and type(body) == "string" and #body > 0 then return body end
    return nil
end

local function buildCandidates()
    local list, seen = {}, {}
    local function add(id)
        id = tostring(id or "")
        if id ~= "" and id ~= "0" and not seen[id] then
            seen[id] = true
            list[#list + 1] = id
        end
    end
    add(EMOTE_ID)
    local ok, desc = pcall(function()
        return Players:GetHumanoidDescriptionFromUserId(LocalPlayer.UserId)
    end)
    if ok and desc then
        for i = 1, 8 do
            local id = desc["Emote" .. i]
            if type(id) == "number" and id > 0 then add(id) end
        end
    end
    local html = fetchText("https://www.roblox.com/catalog/" .. EMOTE_ID)
    if html then
        for id in html:gmatch("rbxassetid://(%d+)") do add(id) end
        for id in html:gmatch('"animationId"%s*:%s*(%d+)') do add(id) end
    end
    local details = fetchText("https://catalog.roblox.com/v1/catalog/items/" .. EMOTE_ID .. "/details")
    if details then
        for id in details:gmatch('"assetId"%s*:%s*(%d+)') do add(id) end
        for id in details:gmatch('"animationId"%s*:%s*(%d+)') do add(id) end
    end
    return list
end

local function stopEmote()
    if track then safe(function() track:Stop() end) end
    if anim then safe(function() anim:Destroy() end) end
    anim, track, boundChar = nil, nil, nil
    playEmoteAt = 0
end

local function tryAnimation(hum, animator, char, id)
    local a = new("Animation", {
        Name = "TornadoCheats_Emote",
        AnimationId = "rbxassetid://" .. id,
        Parent = hum,
    })
    local okL, t = pcall(function() return animator:LoadAnimation(a) end)
    if okL and t then
        t.Looped = true
        t.Priority = Enum.AnimationPriority.Action4
        local okP = pcall(function() t:Play(0.2) end)
        if okP then
            task.wait(0.3)
            if t.IsPlaying and t.Length > 0 then
                anim, track, boundChar = a, t, char
                print("[TornadoCheats.Win] Take The L playing, animation " .. id)
                return true
            end
        end
        safe(function() t:Stop() end)
    end
    safe(function() a:Destroy() end)
    return false
end

applyEmote = function()
    if not CFG.emoteTakeL then
        if anim or track then stopEmote() end
        return
    end
    local char, hum = getChar()
    if not char or not hum then
        if anim or track then stopEmote() end
        return
    end
    if anim and boundChar == char and track and track.IsPlaying then
        return
    end
    if not anim and playEmoteAt > 0 and os.clock() - playEmoteAt < 2.5 then
        return
    end
    stopEmote()
    local animator = hum:FindFirstChildOfClass("Animator")
    if not animator then
        animator = new("Animator", { Parent = hum })
    end
    if not candidates then
        candidates = buildCandidates()
    end
    for i = 1, math.min(#candidates, 6) do
        if tryAnimation(hum, animator, char, candidates[i]) then
            return
        end
    end
    local okE, err = pcall(function() hum:PlayEmote("Take The L") end)
    if okE then
        print("[TornadoCheats.Win] Take The L played through PlayEmote")
        playEmoteAt = os.clock()
        boundChar = char
    else
        print("[TornadoCheats.Win] emote failed: " .. tostring(err))
    end
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if CFG.emoteTakeL then safe(applyEmote) end
    end
end)
end

local nearestLoot, instaLootNow, takeCashNow
do
local lootCache = {}
local lootDraw = {}
local carDraw = {}

local function scanLoot()
    lootCache = {}
    local map = workspace:FindFirstChild("LootyMap")
    if not map then return end
    for _, inst in ipairs(map:GetDescendants()) do
        if inst:IsA("Model") and inst.Name:match("^LootNode_") then
            local hitbox = inst:FindFirstChild("Hitbox")
            if hitbox and hitbox:IsA("BasePart") then
                lootCache[#lootCache + 1] = { model = inst, part = hitbox }
            end
        end
    end
end

nearestLoot = function(maxDist)
    local _, _, myRoot = getChar()
    if not myRoot then return nil end
    local best, bestD = nil, maxDist or math.huge
    for _, item in ipairs(lootCache) do
        local d = dist(item.part.Position, myRoot.Position)
        if d < bestD then best = item; bestD = d end
    end
    return best, bestD
end

local function updateLootEsp()
    if not DRAW then return end
    local cam = workspace.CurrentCamera
    local _, _, myRoot = getChar()
    if not cam or not myRoot then return end
    local shown = 0
    for _, item in ipairs(lootCache) do
        local draw = lootDraw[item.part]
        if not draw then
            draw = { text = Drawing.new("Text") }
            draw.text.Size = 12
            draw.text.Center = true
            draw.text.Outline = true
            draw.text.Color = color("lootColor")
            lootDraw[item.part] = draw
        end
        local d = dist(item.part.Position, myRoot.Position)
        if CFG.lootEsp and d <= CFG.lootRange and shown < 160 then
            local sp, on = cam:WorldToViewportPoint(item.part.Position + Vector3.new(0, 1.5, 0))
            if on then
                draw.text.Visible = true
                draw.text.Position = Vector2.new(sp.X, sp.Y)
                draw.text.Text = string.format("%s  [%dm]", item.model.Name:gsub("^LootNode_", ""), math.floor(d))
                shown += 1
            else
                draw.text.Visible = false
            end
        else
            draw.text.Visible = false
        end
    end
end

local function updateCarEsp()
    if not DRAW or not CFG.carEsp then
        for _, d in pairs(carDraw) do d.text.Visible = false end
        return
    end
    local cam = workspace.CurrentCamera
    local _, _, myRoot = getChar()
    local cars = workspace:FindFirstChild("Cars")
    if not cam or not myRoot or not cars then return end
    for _, car in ipairs(cars:GetChildren()) do
        if car:IsA("Model") then
            local d = carDraw[car]
            if not d then
                d = { text = Drawing.new("Text") }
                d.text.Size = 12
                d.text.Center = true
                d.text.Outline = true
                d.text.Color = color("carColor")
                carDraw[car] = d
            end
            local root = car.PrimaryPart or car:FindFirstChildWhichIsA("BasePart")
            if root then
                local sp, on = cam:WorldToViewportPoint(root.Position + Vector3.new(0, 3, 0))
                if on then
                    d.text.Visible = true
                    d.text.Position = Vector2.new(sp.X, sp.Y)
                    d.text.Text = string.format("%s  [%dm]", car.Name, math.floor(dist(root.Position, myRoot.Position)))
                else
                    d.text.Visible = false
                end
            end
        end
    end
end

local function touchPart(part)
    local _, _, root = getChar()
    if not root or not part then return end
    if type(firetouchinterest) == "function" then
        safe(function()
            firetouchinterest(root, part, false)
            task.wait()
            firetouchinterest(root, part, true)
        end)
    end
    local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
    if cd and type(fireclickdetector) == "function" then
        safe(function() fireclickdetector(cd) end)
    end
    local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
    if prompt and type(fireproximityprompt) == "function" then
        safe(function() fireproximityprompt(prompt) end)
    end
end

local function touchFast(part)
    local _, _, root = getChar()
    if not root or not part then return end
    if type(firetouchinterest) ~= "function" then return end
    safe(function()
        firetouchinterest(root, part, false)
        firetouchinterest(root, part, true)
    end)
end

instaLootNow = function()
    local _, _, root = getChar()
    if not root then return end
    local r = CFG.instaRange
    for _, item in ipairs(lootCache) do
        if dist(item.part.Position, root.Position) <= r then
            touchFast(item.part)
        end
    end
    local bay = workspace:FindFirstChild("LootyBay")
    if bay then
        for _, p in ipairs(bay:GetDescendants()) do
            if p:IsA("BasePart") and dist(p.Position, root.Position) <= r then
                touchFast(p)
            end
        end
    end
end

local cashParts = {}
local cashSeen = {}

local function isCashName(name)
    local n = name:lower()
    return n:find("cash", 1, true) or n:find("money", 1, true)
        or n:find("coin", 1, true) or n:find("dollar", 1, true)
        or n:find("buck", 1, true)
end

local function addCash(inst)
    if not inst or cashSeen[inst] then return end
    if inst:IsA("BasePart") and isCashName(inst.Name) then
        cashSeen[inst] = true
        cashParts[#cashParts + 1] = inst
    elseif inst:IsA("Model") and isCashName(inst.Name) then
        for _, p in ipairs(inst:GetDescendants()) do
            if p:IsA("BasePart") and not cashSeen[p] then
                cashSeen[p] = true
                cashParts[#cashParts + 1] = p
            end
        end
    end
end

local function scanCash()
    cashParts = {}
    cashSeen = {}
    local roots = { workspace:FindFirstChild("LootyMap"), workspace:FindFirstChild("LootyBay") }
    for _, root in ipairs(roots) do
        if root then
            for _, inst in ipairs(root:GetDescendants()) do
                safe(addCash, inst)
            end
        end
    end
end
safe(scanCash)
workspace.DescendantAdded:Connect(function(inst) safe(addCash, inst) end)

takeCashNow = function()
    local _, _, root = getChar()
    if not root then return 0 end
    local r = CFG.cashRange or 500
    local touched = 0
    for i = #cashParts, 1, -1 do
        local part = cashParts[i]
        if not part.Parent then
            cashSeen[part] = nil
            table.remove(cashParts, i)
        elseif dist(part.Position, root.Position) <= r then
            touchFast(part)
            local cd = part:FindFirstChildWhichIsA("ClickDetector", true)
            if cd and type(fireclickdetector) == "function" then
                safe(function() fireclickdetector(cd) end)
            end
            local prompt = part:FindFirstChildWhichIsA("ProximityPrompt", true)
            if prompt and type(fireproximityprompt) == "function" then
                safe(function() fireproximityprompt(prompt) end)
            end
            touched += 1
        end
    end
    return touched
end

task.spawn(function()
    local lastScan, lastTouch, lastInsta = 0, 0, 0
    while true do
        task.wait(0.05)
        local now = os.clock()
        if now - lastScan > 3 then
            lastScan = now
            safe(scanLoot)
        end
        if CFG.instaLoot and now - lastInsta > 0.5 then
            lastInsta = now
            safe(instaLootNow)
        end
        if CFG.instaCash then
            safe(takeCashNow)
        end
        if CFG.autoLoot and now - lastTouch > 0.35 then
            lastTouch = now
            local item = nearestLoot(CFG.lootTouchRadius)
            if item then touchPart(item.part) end
            local bay = workspace:FindFirstChild("LootyBay")
            local _, _, root = getChar()
            if bay and root then
                for _, p in ipairs(bay:GetDescendants()) do
                    if p:IsA("BasePart") and dist(p.Position, root.Position) <= CFG.lootTouchRadius then
                        touchPart(p)
                    end
                end
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if CFG.lootEsp then safe(updateLootEsp) end
    if CFG.carEsp then safe(updateCarEsp) end
end)
end

local refreshPlayers
do
refreshPlayers = function()
    for _, plr in ipairs(getPlayers()) do
        if plr ~= LocalPlayer then ensurePlayerEsp(plr) end
    end
end

for _, plr in ipairs(getPlayers()) do
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if CFG.esp then ensurePlayerEsp(plr) end
    end)
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        task.wait(0.5)
        if CFG.esp then ensurePlayerEsp(plr) end
    end)
end)

Players.PlayerRemoving:Connect(removePlayerEsp)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    clearOverlay()
    if CFG.modelOverlay then
        safe(loadOverlayModel)
    end
    applyWeaponHooks()
    refreshPlayers()
end)

RunService.RenderStepped:Connect(function()
    if CFG.esp then
        safe(updatePlayerEsp)
    end
end)
end

--==============================================================================
-- added features
--==============================================================================
local hitboxOrig = {}
local function applyHitbox()
    if not CFG.hitbox then
        for part, size in pairs(hitboxOrig) do
            if part.Parent then safe(function() part.Size = size end) end
        end
        hitboxOrig = {}
        return
    end
    for _, plr in ipairs(getPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local skip = CFG.hitboxTeam and plr.Team ~= nil and plr.Team == LocalPlayer.Team
            if not skip then
                local head = plr.Character:FindFirstChild("Head")
                if head then
                    if not hitboxOrig[head] then hitboxOrig[head] = head.Size end
                    safe(function() head.Size = Vector3.new(CFG.hitboxSize, CFG.hitboxSize, CFG.hitboxSize) end)
                    safe(function() head.Transparency = CFG.hitboxTransparency end)
                end
            end
        end
    end
end

local function triggerStep()
    local plr = pickTarget(CFG.triggerFov)
    if plr then
        lastTargetName = plr.Name
        fireWeapon(targetPart(plr))
    end
end

local function auraStep()
    local _, _, root = getChar()
    if not root then return end
    local best, bestD = nil, CFG.auraRange
    for _, plr in ipairs(getPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local thum = plr.Character:FindFirstChildOfClass("Humanoid")
            local troot = plr.Character:FindFirstChild("HumanoidRootPart")
            if thum and thum.Health > 0 and troot then
                if not (CFG.auraTeam and sameParty(plr)) then
                    local d = dist(troot.Position, root.Position)
                    if d < bestD then best = plr; bestD = d end
                end
            end
        end
    end
    if best then
        local troot = best.Character:FindFirstChild("HumanoidRootPart")
        if troot then
            if CFG.auraFace then root.CFrame = CFrame.lookAt(root.Position, troot.Position) end
            lastTargetName = best.Name
            fireWeapon(targetPart(best) or troot)
        end
    end
end
local tracerLines = {}
local tracerOrbs = {}
local tracerVfx = {}
local is3DStyle = { beam = true, laser = true, energy = true, ribbon3d = true }

local function destroyVfx(key)
    local entry = tracerVfx[key]
    if not entry then return end
    for _, p in pairs(entry) do
        if p and p.Parent then safe(function() p:Destroy() end) end
    end
    tracerVfx[key] = nil
end

local function clearTracerEntry(b)
    if tracerLines[b] then
        safe(function() tracerLines[b]:Remove() end)
        tracerLines[b] = nil
    end
    if tracerOrbs[b] then
        safe(function() tracerOrbs[b]:Remove() end)
        tracerOrbs[b] = nil
    end
    destroyVfx(b)
end

local function placeVfx(key, from, to)
    local style = CFG.tracerStyle
    local d = to - from
    if d.Magnitude < 0.1 then return end
    local entry = tracerVfx[key]
    if not entry then
        local p0 = new("Part", {
            Name = "TornadoTracerA",
            Size = Vector3.new(0.05, 0.05, 0.05),
            Transparency = 1,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            CastShadow = false,
            Anchored = true,
            Parent = workspace,
        })
        local p1 = new("Part", {
            Name = "TornadoTracerB",
            Size = Vector3.new(0.05, 0.05, 0.05),
            Transparency = 1,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            CastShadow = false,
            Anchored = true,
            Parent = workspace,
        })
        local a0 = new("Attachment", { Parent = p0 })
        local a1 = new("Attachment", { Parent = p1 })
        local beam = new("Beam", {
            Name = "TornadoBeam",
            Attachment0 = a0,
            Attachment1 = a1,
            Segments = 1,
            FaceCamera = (style == "ribbon3d"),
            Parent = p0,
        })
        if style == "laser" then
            beam.Width0 = 0.12
            beam.Width1 = 0.12
            beam.LightEmission = 1
            beam.Transparency = NumberSequence.new(0)
        elseif style == "energy" then
            beam.Width0 = 0.7
            beam.Width1 = 0.7
            beam.LightEmission = 1
            beam.Transparency = NumberSequence.new(0.35)
        elseif style == "ribbon3d" then
            beam.Width0 = 0.5
            beam.Width1 = 0.5
            beam.LightEmission = 0.2
            beam.Transparency = NumberSequence.new(0.2)
        else
            beam.Width0 = 0.25
            beam.Width1 = 0.25
            beam.LightEmission = 0.3
            beam.Transparency = NumberSequence.new(0.1)
        end
        entry = { p0 = p0, p1 = p1, beam = beam }
        tracerVfx[key] = entry
    end
    entry.p0.CFrame = CFrame.new(from)
    entry.p1.CFrame = CFrame.new(to)
    entry.beam.Color = ColorSequence.new(color("tracerColor"))
    entry.beam.CurveSize0 = 0
    entry.beam.CurveSize1 = 0
end

local function updateTracers()
    if not CFG.bulletTracer then
        if next(tracerLines) == nil and next(tracerOrbs) == nil and next(tracerVfx) == nil then
            SHOT.tracers = {}
            return
        end
        for b in pairs(tracerLines) do clearTracerEntry(b) end
        for b in pairs(tracerOrbs) do clearTracerEntry(b) end
        for b in pairs(tracerVfx) do clearTracerEntry(b) end
        SHOT.tracers = {}
        return
    end
    local cam = workspace.CurrentCamera
    local _, _, root = getChar()
    if not cam or not root then return end
    local style = CFG.tracerStyle or "line"
    local now = os.clock()

    local list = SHOT.tracers
    if #list == 0 then
        for k in pairs(tracerVfx) do clearTracerEntry(k) end
        for k in pairs(tracerLines) do clearTracerEntry(k) end
        for k in pairs(tracerOrbs) do clearTracerEntry(k) end
        return
    end
    for i = #list, 1, -1 do
        local e = list[i]
        if now - e.at > 0.15 then
            clearTracerEntry(e)
            table.remove(list, i)
        elseif is3DStyle[style] then
            placeVfx(e, e.from, e.to)
        else
            local sp1 = cam:WorldToViewportPoint(e.from)
            local sp2 = cam:WorldToViewportPoint(e.to)
            if sp1.Z > 0 and sp2.Z > 0 then
                if style == "orb" then
                    local orb = tracerOrbs[e]
                    if not orb then
                        orb = Drawing.new("Circle")
                        orb.Filled = true
                        orb.Thickness = 1
                        orb.Transparency = 0.9
                        tracerOrbs[e] = orb
                    end
                    orb.Visible = true
                    orb.Position = Vector2.new(sp2.X, sp2.Y)
                    orb.Radius = 6
                    orb.Color = color("tracerColor")
                else
                    local line = tracerLines[e]
                    if not line then
                        line = Drawing.new("Line")
                        line.Transparency = 0.9
                        tracerLines[e] = line
                    end
                    line.Visible = true
                    line.Thickness = (style == "ribbon") and 4 or 1
                    line.From = Vector2.new(sp1.X, sp1.Y)
                    line.To = Vector2.new(sp2.X, sp2.Y)
                    line.Color = color("tracerColor")
                end
            end
        end
    end

    for b in pairs(bullets) do
        if b.Parent then
            if is3DStyle[style] then
                placeVfx(b, root.Position, b.Position)
                if tracerLines[b] then tracerLines[b].Visible = false end
                if tracerOrbs[b] then tracerOrbs[b].Visible = false end
            else
                destroyVfx(b)
                local sp1 = cam:WorldToViewportPoint(root.Position)
                local sp2 = cam:WorldToViewportPoint(b.Position)
                if sp1.Z > 0 and sp2.Z > 0 then
                    if style == "orb" then
                        if tracerLines[b] then tracerLines[b].Visible = false end
                        local orb = tracerOrbs[b]
                        if not orb then
                            orb = Drawing.new("Circle")
                            orb.Filled = true
                            orb.Thickness = 1
                            orb.Transparency = 0.8
                            tracerOrbs[b] = orb
                        end
                        orb.Visible = true
                        orb.Position = Vector2.new(sp2.X, sp2.Y)
                        orb.Radius = 6
                        orb.Color = color("tracerColor")
                    else
                        if tracerOrbs[b] then tracerOrbs[b].Visible = false end
                        local line = tracerLines[b]
                        if not line then
                            line = Drawing.new("Line")
                            line.Transparency = 0.7
                            tracerLines[b] = line
                        end
                        line.Visible = true
                        line.Thickness = (style == "ribbon") and 4 or 1
                        line.From = Vector2.new(sp1.X, sp1.Y)
                        line.To = Vector2.new(sp2.X, sp2.Y)
                        line.Color = color("tracerColor")
                    end
                else
                    if tracerLines[b] then tracerLines[b].Visible = false end
                    if tracerOrbs[b] then tracerOrbs[b].Visible = false end
                end
            end
        else
            clearTracerEntry(b)
        end
    end
end

local selfCham
local function updateSelfChams()
    local char = LocalPlayer.Character
    if CFG.selfChams and char then
        if not selfCham then
            selfCham = new("Highlight", {
                FillTransparency = 0.5,
                OutlineColor = Color3.fromRGB(255, 255, 255),
                Parent = gui,
            })
        end
        selfCham.Adornee = char
        selfCham.FillColor = color("selfChamColor")
    elseif selfCham then
        safe(function() selfCham:Destroy() end)
        selfCham = nil
    end
end

local hitMarkerLines = {}
local hitOverlay
local lastHealth = {}

local function ensureHitFx()
    if not hitOverlay then
        hitOverlay = new("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 60, 60),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = 999,
            Active = false,
            Visible = false,
            Parent = gui,
        })
    end
    if #hitMarkerLines == 0 and DRAW then
        for i = 1, 4 do
            local l = Drawing.new("Line")
            l.Thickness = 2
            l.Color = Color3.fromRGB(255, 255, 255)
            l.Transparency = 0.9
            l.Visible = false
            hitMarkerLines[i] = l
        end
    end
end

local function triggerHitFx(plr)
    ensureHitFx()
    if CFG.hitOverlay and hitOverlay then
        hitOverlay.Visible = true
        hitOverlay.BackgroundTransparency = 0.7
        task.delay(0.15, function()
            if hitOverlay then
                hitOverlay.BackgroundTransparency = 1
                hitOverlay.Visible = false
            end
        end)
    end
    if CFG.hitSound then
        local s = new("Sound", {
            SoundId = "rbxassetid://131961136",
            Volume = 1,
            Parent = game:GetService("SoundService"),
        })
        s:Play()
        task.delay(1, function() safe(function() s:Destroy() end) end)
    end
    if CFG.hitNotify and DRAW then
        local cam = workspace.CurrentCamera
        if cam then
            local c = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
            for i, l in ipairs(hitMarkerLines) do
                local a = (i - 1) / 4 * math.pi * 2
                l.From = Vector2.new(c.X + math.cos(a) * 6, c.Y + math.sin(a) * 6)
                l.To = Vector2.new(c.X + math.cos(a) * 12, c.Y + math.sin(a) * 12)
                l.Visible = true
            end
            task.delay(0.15, function()
                for _, l in ipairs(hitMarkerLines) do l.Visible = false end
            end)
        end
    end
    if CFG.hitChams and plr and plr.Character then
        local h = new("Highlight", {
            Adornee = plr.Character,
            FillColor = color("chamColor"),
            FillTransparency = 0.4,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            Parent = gui,
        })
        task.delay(0.3, function() safe(function() h:Destroy() end) end)
    end
end

local function scanHits()
    for _, plr in ipairs(getPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                local old = lastHealth[plr]
                if old and hum.Health < old then
                    triggerHitFx(plr)
                end
                lastHealth[plr] = hum.Health
            end
        end
    end
end


local function respawnNow()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        safe(function() hum.Health = 0 end)
    else
        safe(function() LocalPlayer:LoadCharacter() end)
    end
end

local lastToolName = nil

local function equipTool(tool)
    local _, hum = getChar()
    if hum and tool and tool.Parent then
        safe(function() hum:EquipTool(tool) end)
        lastToolName = tool.Name
    end
end

local function watchBackpack(backpack)
    backpack.ChildAdded:Connect(function(tool)
        if not tool:IsA("Tool") then return end
        task.delay(0.6, function()
            if CFG.autoEquip and tool.Parent == backpack then
                equipTool(tool)
            end
        end)
    end)
end

local function watchCharacter(char)
    char.ChildAdded:Connect(function(tool)
        if tool:IsA("Tool") then
            lastToolName = tool.Name
        end
    end)
    task.spawn(function()
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        if not backpack then
            backpack = LocalPlayer:WaitForChild("Backpack", 5)
        end
        if backpack then watchBackpack(backpack) end
        task.wait(0.5)
        if CFG.autoEquip and lastToolName and backpack then
            local tool = backpack:FindFirstChild(lastToolName)
            if tool then equipTool(tool) end
        end
    end)
end

LocalPlayer.CharacterAdded:Connect(function(char)
    watchCharacter(char)
end)
if LocalPlayer.Character then watchCharacter(LocalPlayer.Character) end


local fovRingLines = {}
local function updateFovStyle()
    if not aimCircle then return end
    aimCircle.Color = color("fovColor")
    aimCircle.Thickness = CFG.fovThickness
    if not CFG.fovSpin then
        for _, l in ipairs(fovRingLines) do l.Visible = false end
        return
    end
    if #fovRingLines == 0 then
        for i = 1, 16 do
            local l = Drawing.new("Line")
            l.Thickness = CFG.fovThickness
            l.Transparency = 0.9
            fovRingLines[i] = l
        end
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local c = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local r = CFG.aimFov
    local base = os.clock() * CFG.fovSpinSpeed
    for i = 1, 16 do
        local a1 = base + (i - 1) / 16 * math.pi * 2
        local a2 = a1 + math.pi / 24
        local l = fovRingLines[i]
        l.Visible = true
        l.Color = color("fovColor")
        l.Thickness = CFG.fovThickness
        l.From = Vector2.new(c.X + math.cos(a1) * r, c.Y + math.sin(a1) * r)
        l.To = Vector2.new(c.X + math.cos(a2) * r, c.Y + math.sin(a2) * r)
    end
end

-- ---------------------------------------------------------------------------
-- orbiting 3D tag
-- ---------------------------------------------------------------------------
local applyTag, updateTag
do
local tagFolder = nil
local tagParts = {}
local tagLabels = {}
local tagSig = ""
local TAG_TEXT = "TornadoCheats.Win"

local function clearTag()
    if tagFolder then
        safe(function() tagFolder:Destroy() end)
        tagFolder = nil
    end
    tagParts = {}
    tagLabels = {}
end

local function buildTag()
    clearTag()
    local text = TAG_TEXT
    if #text > 32 then text = text:sub(1, 32) end
    local n = #text
    local size = CFG.tagSize or 1
    local gap = math.max(CFG.tagGap or 1.75, 1.6)
    local radius = CFG.tagRadius or 3.5
    local slot = (2 * math.pi * radius) / n
    local width = math.max(0.2, slot * gap)
    local height = math.max(0.4, 1.6 * size)
    tagFolder = new("Folder", { Name = "RR_Tag" })
    tagFolder.Parent = workspace
    for i = 1, n do
        local part = new("Part", {
            Name = "RR_TagChar",
            Size = Vector3.new(width, height, 0.05),
            Transparency = 1,
            CanCollide = false,
            CanTouch = false,
            CanQuery = false,
            CastShadow = false,
            Massless = true,
            Anchored = true,
        })
        part.Parent = tagFolder
        local gui = new("SurfaceGui", {
            Name = "TagGui",
            Face = Enum.NormalId.Front,
            LightInfluence = 0,
            SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud,
            PixelsPerStud = 60,
            Parent = part,
        })
        local lbl = new("TextLabel", {
            Name = "Label",
            Text = text:sub(i, i),
            Font = Enum.Font.GothamBlack,
            TextScaled = true,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            TextStrokeTransparency = 0.35,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            Parent = gui,
        })
        tagParts[i] = part
        tagLabels[i] = lbl
    end
    tagSig = text .. "|" .. tostring(size) .. "|" .. tostring(gap) .. "|" .. tostring(radius)
end

applyTag = function()
    if not CFG.nameTag then
        if tagFolder then clearTag() end
        return
    end
    CFG.tagText = TAG_TEXT
    local sig = TAG_TEXT .. "|" .. tostring(CFG.tagSize or 1) .. "|" .. tostring(math.max(CFG.tagGap or 1.75, 1.6)) .. "|" .. tostring(CFG.tagRadius or 3.5)
    if not tagFolder or sig ~= tagSig then
        buildTag()
    end
end

updateTag = function()
    if not CFG.nameTag or #tagParts == 0 then return end
    local _, _, root = getChar()
    if not root then return end
    local now = os.clock()
    local n = #tagParts
    local spin = now * math.rad(CFG.tagSpeed or 90)
    local radius = CFG.tagRadius or 3.5
    local y = root.Position.Y + (CFG.tagHeight or 3.5)
    local cx, cz = root.Position.X, root.Position.Z
    for i, part in ipairs(tagParts) do
        local ang = spin - (i - 1) * (math.pi * 2 / n)
        local outward = Vector3.new(math.cos(ang), 0, math.sin(ang))
        local pos = Vector3.new(cx + outward.X * radius, y, cz + outward.Z * radius)
        part.CFrame = CFrame.lookAt(pos, pos + outward)
        local lbl = tagLabels[i]
        if lbl then
            if CFG.tagRainbow then
                lbl.TextColor3 = Color3.fromHSV((now * 0.35 + (i - 1) / n) % 1, 1, 1)
            else
                lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            end
        end
    end
end
end

-- ---------------------------------------------------------------------------
-- dvd logo
-- ---------------------------------------------------------------------------
local applyDvd
do
local dvdList = {}

local function addDvd(text, w, h, x, y, dx, dy, hue)
    local lbl = new("TextLabel", {
        Name = "RR_DVD",
        Size = UDim2.fromOffset(w, h),
        Position = UDim2.fromOffset(x, y),
        BackgroundTransparency = 1,
        Text = text,
        Font = Enum.Font.GothamBlack,
        TextScaled = true,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        TextStrokeTransparency = 0.55,
        Visible = false,
        ZIndex = 10,
        Parent = gui,
    })
    dvdList[#dvdList + 1] = { label = lbl, dx = dx, dy = dy, hue = hue or 0 }
end

addDvd("TornadoCheats.Win", 460, 82, 70, 70, 1, 0.72, 0)
addDvd("dsc.gg/tornadocheats", 380, 62, 260, 360, -0.85, 0.9, 0.5)

applyDvd = function()
    local on = CFG.dvdLogo == true
    for _, e in ipairs(dvdList) do
        e.label.Visible = on
    end
end

RunService.RenderStepped:Connect(function(dt)
    if not CFG.dvdLogo then return end
    local cam = workspace.CurrentCamera
    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
    local speed = CFG.dvdSpeed or 260
    for _, e in ipairs(dvdList) do
        local lbl = e.label
        if not lbl.Visible then lbl.Visible = true end
        local abs = lbl.AbsoluteSize
        local w = abs.X > 0 and abs.X or 460
        local h = abs.Y > 0 and abs.Y or 82
        local x = lbl.Position.X.Offset + e.dx * speed * dt
        local y = lbl.Position.Y.Offset + e.dy * speed * dt
        if x < 0 then
            x = 0
            e.dx = math.abs(e.dx)
        elseif x + w > vp.X then
            x = vp.X - w
            e.dx = -math.abs(e.dx)
        end
        if y < 0 then
            y = 0
            e.dy = math.abs(e.dy)
        elseif y + h > vp.Y then
            y = vp.Y - h
            e.dy = -math.abs(e.dy)
        end
        lbl.Position = UDim2.fromOffset(x, y)
        e.hue = (e.hue + dt * 0.4) % 1
        lbl.TextColor3 = Color3.fromHSV(e.hue, 1, 1)
    end
end)
end



task.spawn(function()
    local nextTrigger = 0
    while true do
        task.wait(0.05)
        if CFG.trigger and os.clock() >= nextTrigger then
            if pickTarget(CFG.triggerFov) then
                triggerStep()
                nextTrigger = os.clock() + (CFG.triggerDelay or 0.15)
            end
        end
    end
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        if CFG.aura then safe(auraStep) end
    end
end)

task.spawn(function()
    local last = 0
    local gateAt = 0
    local function forceGate()
        if os.clock() - gateAt < 0.1 then return end
        gateAt = os.clock()
        if type(getgc) ~= "function" or type(debug) ~= "table" or type(debug.setupvalue) ~= "function" then
            return
        end
        pcall(function()
            local gc = getgc()
            if type(gc) ~= "table" then return end
            local n = 0
            pcall(function() n = #gc end)
            if n > 60000 then n = 60000 end
            for i = 1, n do
                local okF, f = pcall(function() return gc[i] end)
                if okF and type(f) == "function" then
                    local ok2, src = pcall(debug.info, f, "s")
                    if ok2 and type(src) == "string" and src:find("Combat") then
                        for u = 1, 8 do
                            local name, val = debug.getupvalue(f, u)
                            if not name then break end
                            if type(val) == "number" and val > 1e6 then
                                pcall(debug.setupvalue, f, u, -1)
                            end
                        end
                    end
                end
            end
        end)
    end
    while true do
        task.wait(0.01)
        if (CFG.autoFire or CFG.rapidFire)
            and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            if CFG.rapidFire then forceGate() end
            local gap = CFG.fireDelay or 0.09
            if CFG.rapidFire then gap = math.max(0.03, gap * 0.5) end
            local now = os.clock()
            if now - last >= gap then
                last = now
                local plr = pickTarget(9999)
                safe(function() fireWeapon(targetPart(plr)) end)
            end
        end
    end
end)

task.spawn(function()
    local lastManip = 0
    while true do
        task.wait(0.08)
        if CFG.autoShootManip then
            local plr = pickTarget(CFG.aimFov)
            local part = targetPart(plr)
            if part then
                local cam = workspace.CurrentCamera
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Exclude
                local ignore = {}
                if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
                if part.Parent then ignore[#ignore + 1] = part.Parent end
                params.FilterDescendantsInstances = ignore
                local origin = cam.CFrame.Position
                local dist = CFG.manipDist or 8
                local manipReady = false
                local offsets = {
                    Vector3.new(1, 0, 0), Vector3.new(-1, 0, 0),
                    Vector3.new(0, 1, 0), Vector3.new(0, -1, 0),
                    Vector3.new(1, 1, 0), Vector3.new(-1, 1, 0),
                }
                for _, off in ipairs(offsets) do
                    local o = origin + off.Unit * dist
                    if not workspace:Raycast(o, part.Position - o, params) then
                        manipReady = true
                        break
                    end
                end
                if manipReady then
                    local now = os.clock()
                    if now - lastManip >= (CFG.fireDelay or 0.09) then
                        lastManip = now
                        safe(function() fireWeapon(part) end)
                    end
                end
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if processed or not CFG.doubleTap then return end
    if SHOT.simUntil and os.clock() < SHOT.simUntil then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local now = os.clock()
        if now - (SHOT.lastTapAt or 0) < 0.15 then return end
        SHOT.lastTapAt = now
        local plr = pickTarget(9999)
        local part = targetPart(plr)
        task.spawn(function()
            safe(function() fireWeapon(part) end)
            task.wait(0.05)
            safe(function() fireWeapon(part) end)
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        safe(applyHitbox)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.2)
        safe(scanHits)
    end
end)


RunService.RenderStepped:Connect(function()
    safe(updateSelfChams)
    safe(updateTag)
    if DRAW then
        safe(updateTracers)
        safe(updateFovStyle)
    end
end)

local respawnOrig = 5
safe(function() respawnOrig = Players.RespawnTime end)
local respawnDirty = false
task.spawn(function()
    while true do
        task.wait(0.5)
        if CFG.instantRespawn then
            if Players.RespawnTime ~= 0 then
                safe(function() Players.RespawnTime = 0 end)
            end
            respawnDirty = true
        elseif respawnDirty then
            safe(function() Players.RespawnTime = respawnOrig end)
            respawnDirty = false
        end
    end
end)

-- ---------------------------------------------------------------------------
-- config save / load
-- ---------------------------------------------------------------------------
local DEFAULTS = {}
for k, v in pairs(CFG) do DEFAULTS[k] = v end

local CFG_FILE = "TornadoCheats_cfg.json"

local function hasFileApi()
    return type(writefile) == "function" and type(readfile) == "function" and type(isfile) == "function"
end

local function cfgToTable()
    local out = {}
    for k, v in pairs(CFG) do
        local tv = type(v)
        if tv == "boolean" or tv == "number" or tv == "string" then
            out[k] = v
        end
    end
    out.binds = {}
    for action, key in pairs(BINDS) do
        if key and type(CFG[action]) == "boolean" then
            out.binds[action] = key.Name
        end
    end
    return out
end

local function encodeCfg()
    local ok, s = pcall(function()
        return game:GetService("HttpService"):JSONEncode(cfgToTable())
    end)
    if ok and type(s) == "string" then return s end
    return nil
end

local function decodeCfg(s)
    local ok, d = pcall(function()
        return game:GetService("HttpService"):JSONDecode(s)
    end)
    if ok and type(d) == "table" then return d end
    return nil
end

local function cfgApply(data)
    if type(data) ~= "table" then return false, 0 end
    local n = 0
    for k, v in pairs(data) do
        if k == "binds" and type(v) == "table" then
            BINDS = {}
            for action, keyName in pairs(v) do
                if type(action) == "string" and type(keyName) == "string"
                    and type(CFG[action]) == "boolean" then
                    local okk, kc = pcall(function() return Enum.KeyCode[keyName] end)
                    if okk and kc then BINDS[action] = kc end
                end
            end
            n += 1
        else
            local def = DEFAULTS[k]
            if def ~= nil and type(v) == type(def) then
                if type(v) ~= "number" or v == v then
                    if k == "tagText" and v == "TORNADO.WIN" then
                        v = "TornadoCheats.Win"
                    end
                    CFG[k] = v
                    n += 1
                end
            end
        end
    end
    return n > 0, n
end

local function saveCfg(silent)
    local s = encodeCfg()
    if not s then
        if not silent then print("[TornadoCheats.Win] could not encode config") end
        return false
    end
    if hasFileApi() then
        local ok = pcall(function() writefile(CFG_FILE, s) end)
        if not silent then
            print(ok and ("[TornadoCheats.Win] config saved to " .. CFG_FILE) or "[TornadoCheats.Win] file write failed")
        end
        if ok then return true end
    end
    if type(setclipboard) == "function" then
        pcall(function() setclipboard(s) end)
        if not silent then print("[TornadoCheats.Win] config copied to clipboard") end
        return true
    end
    if not silent then print("[TornadoCheats.Win] no file or clipboard API") end
    return false
end

local function readCfgText()
    if hasFileApi() then
        local ok, text = pcall(function()
            if isfile(CFG_FILE) then return readfile(CFG_FILE) end
            if isfile("TORNADO_RR_cfg.json") then return readfile("TORNADO_RR_cfg.json") end
            return nil
        end)
        if ok and type(text) == "string" and #text > 0 then return text end
    end
    return nil
end

local function loadCfg(silent)
    local text = readCfgText()
    if not text and type(getclipboard) == "function" then
        local ok, clip = pcall(getclipboard)
        if ok and type(clip) == "string" and #clip > 0 then text = clip end
    end
    if not text then
        if not silent then print("[TornadoCheats.Win] no saved config") end
        return false
    end
    local data = decodeCfg(text)
    if not data then
        if not silent then print("[TornadoCheats.Win] saved config is not valid JSON") end
        return false
    end
    local ok, n = cfgApply(data)
    if not ok then
        if not silent then print("[TornadoCheats.Win] config had no matching keys") end
        return false
    end
    refreshAll()
    print(string.format("[TornadoCheats.Win] config loaded, %d values", n))
    return true
end

local function resetCfg()
    for k, v in pairs(DEFAULTS) do CFG[k] = v end
    BINDS = {}
    refreshAll()
    print("[TornadoCheats.Win] config reset to defaults")
end

local saveQueued = false
onRefresh = function()
    if not CFG.autoSave then return end
    if saveQueued then return end
    saveQueued = true
    task.delay(2, function()
        saveQueued = false
        saveCfg(true)
    end)
end

local function maybeAutoLoad()
    local text = readCfgText()
    if not text then return end
    local data = decodeCfg(text)
    if not data or data.autoLoad ~= true then return end
    cfgApply(data)
    refreshAll()
    print("[TornadoCheats.Win] auto-loaded config")
end

do
tabButton("visuals", "VISUALS")
tabButton("combat", "COMBAT")
tabButton("world", "WORLD")
tabButton("character", "CHARACTER")
tabButton("player", "PLAYER")
tabButton("misc", "MISC")
tabButton("binds", "BINDS")
tabButton("emotes", "EMOTES")

local vis = makePage("visuals")
local combat = makePage("combat")
local world = makePage("world")
local chPage = makePage("character")
local player = makePage("player")
local misc = makePage("misc")
local bindsPage = makePage("binds")
local emotesPage = makePage("emotes")

section(vis, "PLAYER ESP")
toggle(vis, "Enable ESP", "esp")
toggle(vis, "Boxes", "espBox")
toggle(vis, "Skeleton", "espSkeleton")
toggle(vis, "Names", "espName")
toggle(vis, "Health", "espHealth")
toggle(vis, "Distance", "espDistance")
toggle(vis, "Tracers", "espTracer")
toggle(vis, "Chams", "chams")
toggle(vis, "Role ESP", "espRole")
toggle(vis, "Box fill", "espBoxFill")
toggle(vis, "Box glow", "espGlow")
toggle(vis, "Weapon", "espWeapon")
toggle(vis, "Self chams", "selfChams")
toggle(vis, "Bullet tracers", "bulletTracer")
local tracerBtn = button(vis, "Tracer style: " .. tostring(CFG.tracerStyle), function()
    local styles = { "line", "ribbon", "orb", "beam", "laser", "energy", "ribbon3d" }
    local idx = 1
    for i, v in ipairs(styles) do
        if v == CFG.tracerStyle then idx = i end
    end
    CFG.tracerStyle = styles[idx % #styles + 1]
    refreshAll()
end)
table.insert(refreshers, function()
    tracerBtn.Text = "Tracer style: " .. tostring(CFG.tracerStyle)
end)
numberBox(vis, "Max distance", "espMaxDist", 100, 5000)

section(vis, "WORLD ESP")
toggle(vis, "Loot ESP", "lootEsp")
numberBox(vis, "Loot range", "lootRange", 50, 1000)
toggle(vis, "Car ESP", "carEsp")

section(vis, "HIT EFFECTS")
toggle(vis, "Hit marker", "hitNotify")
toggle(vis, "Hit sound", "hitSound")
toggle(vis, "Screen flash", "hitOverlay")
toggle(vis, "Hit chams", "hitChams")

section(vis, "COLORS")
colorBox(vis, "Box", "boxColor")
colorBox(vis, "Skeleton", "skeletonColor")
colorBox(vis, "Name", "nameColor")
colorBox(vis, "Health", "hpColor")
colorBox(vis, "Tracer", "tracerColor")
colorBox(vis, "Chams", "chamColor")
colorBox(vis, "Loot", "lootColor")
colorBox(vis, "Car", "carColor")
colorBox(vis, "Role", "roleColor")
colorBox(vis, "Weapon", "weaponColor")
colorBox(vis, "Self chams", "selfChamColor")

section(vis, "3D TAG")
toggle(vis, "Orbit tag", "nameTag")
toggle(vis, "Rainbow", "tagRainbow")
numberBox(vis, "Letter gap", "tagGap", 0.5, 2, 2)
numberBox(vis, "Radius", "tagRadius", 1, 12, 1)
numberBox(vis, "Height", "tagHeight", -2, 12, 1)
numberBox(vis, "Speed deg/s", "tagSpeed", 10, 720)
numberBox(vis, "Size", "tagSize", 0.4, 3, 2)

section(vis, "TornadoCheats.Win")
toggle(vis, "TornadoCheats.Win logo", "dvdLogo")
numberBox(vis, "Bounce speed", "dvdSpeed", 40, 1200)

section(combat, "AIMBOT")
toggle(combat, "Aimbot (hold RMB)", "aim")
numberBox(combat, "Aim FOV px", "aimFov", 20, 800)
numberBox(combat, "Smooth", "aimSmooth", 0.05, 1, 2)
toggle(combat, "Wall check", "aimWall")
toggle(combat, "Party check", "aimTeam")
toggle(combat, "FOV circle", "fovCircle")
numberBox(combat, "Camera FOV", "fovValue", 50, 120)

section(combat, "SILENT AIM")
toggle(combat, "Silent aim (GunFeel)", "silentAim")
toggle(combat, "Manipulation", "manipulation")
numberBox(combat, "Manip distance", "manipDist", 3, 8, 1)
toggle(combat, "Force hit", "forceHit")
toggle(combat, "Wallbang", "wallbang")
toggle(combat, "No recoil", "noRecoil")
toggle(combat, "No spread", "noSpread")
button(combat, "Hook status", weaponStatus)

section(combat, "TARGET")
toggle(combat, "Target HUD", "targetHud")
toggle(combat, "Target line", "targetLines")

section(combat, "AUTO FIRE")
toggle(combat, "Always automatic (semi)", "autoFire")
toggle(combat, "Rapid fire", "rapidFire")
toggle(combat, "Double tap", "doubleTap")
toggle(combat, "Auto shoot if manipulated", "autoShootManip")
numberBox(combat, "Fire delay", "fireDelay", 0.03, 0.5, 2)

section(combat, "TRIGGERBOT")
toggle(combat, "Triggerbot", "trigger")
numberBox(combat, "Trigger FOV px", "triggerFov", 10, 600)
numberBox(combat, "Trigger delay", "triggerDelay", 0.02, 1, 2)

section(combat, "AURA")
toggle(combat, "Kill aura", "aura")
numberBox(combat, "Aura range", "auraRange", 4, 60)
toggle(combat, "Face target", "auraFace")
toggle(combat, "Party check", "auraTeam")

section(combat, "FOV STYLE")
colorBox(combat, "FOV color", "fovColor")
numberBox(combat, "FOV thickness", "fovThickness", 1, 6)
toggle(combat, "Spinning ring", "fovSpin")
numberBox(combat, "Spin speed", "fovSpinSpeed", 0.2, 10, 1)

section(world, "LIGHTING")
toggle(world, "World modulation", "worldMod")
numberBox(world, "Clock time", "clockTime", 0, 24)
numberBox(world, "Brightness", "brightness", 0, 4, 1)
numberBox(world, "Fog end", "fogEnd", 100, 20000)
numberBox(world, "Fog start", "fogStart", 0, 20000)
numberBox(world, "CC brightness", "exposure", -100, 100)
numberBox(world, "Saturation", "saturation", -100, 100)
toggle(world, "Fullbright", "fullbright")
toggle(world, "Disable shadows", "noShadows")

section(world, "AMBIENT")
colorBox(world, "Ambient", "ambientColor")
colorBox(world, "Outdoor ambient", "outdoorColor")
colorBox(world, "Fog color", "fogColor")
numberBox(world, "Exposure comp", "exposureComp", -5, 5, 1)
numberBox(world, "Env diffuse", "envDiffuse", 0, 1, 2)
numberBox(world, "Env specular", "envSpecular", 0, 1, 2)

section(world, "COLOR CORRECTION")
toggle(world, "Color correction", "ccOn")
numberBox(world, "CC red brightness", "ccBright", -100, 100)
numberBox(world, "Contrast", "ccContrast", -100, 100)
numberBox(world, "CC saturation", "ccSat", -100, 100)
colorBox(world, "Tint", "ccTint")

section(world, "BLOOM / BLUR")
toggle(world, "Bloom", "bloomOn")
numberBox(world, "Bloom intensity", "bloomIntensity", 0, 5, 2)
numberBox(world, "Bloom size", "bloomSize", 0, 56)
numberBox(world, "Bloom threshold", "bloomThreshold", 0, 2, 2)
toggle(world, "Blur", "blurOn")
numberBox(world, "Blur size", "blurSize", 0, 56)

section(world, "ATMOSPHERE / CLOUDS")
toggle(world, "Atmosphere", "atmoOn")
numberBox(world, "Density", "atmoDensity", 0, 1, 2)
numberBox(world, "Haze", "atmoHaze", 0, 10, 2)
numberBox(world, "Glare", "atmoGlare", 0, 10, 2)
toggle(world, "Clouds", "cloudsOn")
numberBox(world, "Cloud cover", "cloudCover", 0, 1, 2)
numberBox(world, "Cloud density", "cloudDensity", 0, 1, 2)

button(world, "Reset world", function()
    CFG.worldMod = false
    CFG.fullbright = false
    CFG.ccOn = false
    CFG.bloomOn = false
    CFG.blurOn = false
    CFG.atmoOn = false
    CFG.cloudsOn = false
    CFG.noShadows = false
    CFG.fovValue = 70
    resetWorld()
    setFullbright(false)
    local cam = workspace.CurrentCamera
    if cam then cam.FieldOfView = 70 end
    refreshAll()
end)

section(chPage, "FLY")
toggle(chPage, "Superman fly <font color=\"#FF5050\">(MIGHT NOT WORK)</font>", "fly")
numberBox(chPage, "Fly speed", "flySpeed", 10, 400)
toggle(chPage, "Flight (ahook)", "flight")
numberBox(chPage, "Flight speed", "flightSpeed", 10, 400)

section(chPage, "RESPAWN")
toggle(chPage, "Instant respawn", "instantRespawn")
button(chPage, "Respawn now", respawnNow)
toggle(chPage, "Instant equip / re-equip", "autoEquip")

section(player, "PLAYER")
toggle(player, "Spinbot", "spinbot")
numberBox(player, "Spin speed deg/s", "spinSpeed", 60, 2000)
toggle(player, "Freecam", "freecam")
numberBox(player, "Freecam speed", "freecamSpeed", 10, 300)

section(player, "MODEL OVERLAY")
toggle(player, "Auto apply overlay", "modelOverlay")
toggle(player, "Hide real character", "hideReal")
numberBox(player, "Overlay scale", "overlayScale", 0.5, 3, 2)
numberBox(player, "Overlay Y", "overlayY", -5, 5, 1)
textBox(player, "Model asset id", "modelId")
button(player, "Load model overlay", loadOverlayModel)
button(player, "Remove overlay", clearOverlay)
button(player, "Respawn / revert", function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.Health = 0 end
end)

section(player, "VEHICLE")
toggle(player, "Auto TP + get in nearest car", "autoEnterCar")
numberBox(player, "Enter car range", "enterCarRange", 20, 2000)
button(player, "TP + get in nearest car now", enterNearestCar)
toggle(player, "Car Noclip", "carNoclip")
toggle(player, "Car Fly (slow smooth)", "carFly")
numberBox(player, "Car fly speed", "carFlySpeed", 10, 200)

section(misc, "INTERFACE")
numberBox(misc, "UI scale", "uiScale", 0.6, 1.6, 2)
toggle(misc, "Hide menu in vehicle", "hideInVehicle")
button(misc, "Show / hide menu", function() main.Visible = not main.Visible end)

section(misc, "CONFIG")
button(misc, "Save config", function() saveCfg(false) end)
button(misc, "Load config", function() loadCfg(false) end)
button(misc, "Copy config to clipboard", function()
    local s = encodeCfg()
    if not s then
        print("[TornadoCheats.Win] could not encode config")
        return
    end
    if type(setclipboard) ~= "function" then
        print("[TornadoCheats.Win] clipboard API unavailable")
        return
    end
    local ok = pcall(function() setclipboard(s) end)
    print(ok and "[TornadoCheats.Win] config copied to clipboard" or "[TornadoCheats.Win] clipboard write failed")
end)
button(misc, "Load config from clipboard", function()
    if type(getclipboard) ~= "function" then
        print("[TornadoCheats.Win] clipboard API unavailable")
        return
    end
    local ok, clip = pcall(getclipboard)
    if not ok or type(clip) ~= "string" or #clip == 0 then
        print("[TornadoCheats.Win] clipboard is empty")
        return
    end
    local data = decodeCfg(clip)
    if not data then
        print("[TornadoCheats.Win] clipboard is not a valid config")
        return
    end
    local applied, n = cfgApply(data)
    if applied then
        refreshAll()
        print(string.format("[TornadoCheats.Win] config loaded from clipboard, %d values", n))
    else
        print("[TornadoCheats.Win] config had no matching keys")
    end
end)
toggle(misc, "Auto-save on change", "autoSave")
toggle(misc, "Auto-load on inject", "autoLoad")
button(misc, "Reset config to defaults", resetCfg)
button(misc, "Print active features", function()
    local on = {}
    for k, v in pairs(CFG) do
        if type(v) == "boolean" and v and k ~= "hideInVehicle" then
            on[#on + 1] = k
        end
    end
    table.sort(on)
    print("[TornadoCheats.Win] active: " .. (#on > 0 and table.concat(on, ", ") or "none"))
end)

section(misc, "LOOT")
toggle(misc, "Auto loot touch", "autoLoot")
numberBox(misc, "Touch radius", "lootTouchRadius", 4, 40)
toggle(misc, "Insta loot", "instaLoot")
numberBox(misc, "Insta range", "instaRange", 50, 2000)
toggle(misc, "Instant cash", "instaCash")
numberBox(misc, "Cash range", "cashRange", 20, 2000)
toggle(misc, "Unlock doors", "unlockDoors")
button(misc, "Unlock doors now", function() safe(applyDoors) end)
button(misc, "Take cash now", function()
    local n = takeCashNow()
    print("[TornadoCheats.Win] cash touches sent: " .. tostring(n))
end)
button(misc, "Loot everything now", instaLootNow)
button(misc, "Teleport to nearest loot", function()
    local item = nearestLoot(2000)
    local char, _, root = getChar()
    if item and char and root then
        local cf = item.part.CFrame * CFrame.new(0, 4, 4)
        root.Velocity = Vector3.new()
        char:PivotTo(cf)
        root.CFrame = cf
    end
end)

section(misc, "MISC")
button(misc, "Dump remotes to console", function()
    local RS = game:GetService("ReplicatedStorage")
    local n = 0
    for _, d in ipairs(RS:GetDescendants()) do
        if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("UnreliableRemoteEvent") then
            print("[TornadoCheats.Win remote] " .. d:GetFullName())
            n += 1
        end
    end
    print("[TornadoCheats.Win] " .. n .. " remotes")
end)
button(misc, "Fire nearest prompt", function()
    if type(fireproximityprompt) ~= "function" then
        print("[TornadoCheats.Win] executor has no fireproximityprompt")
        return
    end
    local _, _, root = getChar()
    if not root then
        print("[TornadoCheats.Win] no character")
        return
    end
    local best, bestD = nil, 40
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled then
            local part = d.Parent
            if part and part:IsA("BasePart") then
                local d0 = dist(part.Position, root.Position)
                if d0 < bestD then
                    best = d
                    bestD = d0
                end
            end
        end
    end
    if not best then
        print("[TornadoCheats.Win] no enabled prompt within 40 studs")
        return
    end
    local ok = pcall(fireproximityprompt, best)
    print(ok and ("[TornadoCheats.Win] fired prompt on " .. best.Parent:GetFullName()) or "[TornadoCheats.Win] prompt fire failed")
end)
button(misc, "Diagnose interactions", function()
    local _, hum, root = getChar()
    local cam = workspace.CurrentCamera
    local box = UserInputService:GetFocusedTextBox()
    print("[TornadoCheats.Win diag] focused textbox: " .. (box and box:GetFullName() or "none"))
    print("[TornadoCheats.Win diag] camera type: " .. tostring(cam and cam.CameraType) .. " subject: " .. tostring(cam and cam.CameraSubject))
    if hum then
        print(string.format("[TornadoCheats.Win diag] humanoid hp=%.0f speed=%.1f jump=%.1f sit=%s platform=%s",
            hum.Health, hum.WalkSpeed, hum.JumpPower, tostring(hum.Sit), tostring(hum.PlatformStand)))
    else
        print("[TornadoCheats.Win diag] humanoid: none")
    end
    print("[TornadoCheats.Win diag] root anchored: " .. tostring(root and root.Anchored))
    print("[TornadoCheats.Win diag] respawn time: " .. tostring(Players.RespawnTime))
    print("[TornadoCheats.Win diag] mouse icon: " .. tostring(UserInputService.MouseIconEnabled) .. " behavior: " .. tostring(UserInputService.MouseBehavior))
    local n, near = 0, ""
    if root then
        for _, d in ipairs(workspace:GetDescendants()) do
            if d:IsA("ProximityPrompt") then
                local part = d.Parent
                if part and part:IsA("BasePart") then
                    local d0 = (part.Position - root.Position).Magnitude
                    if d0 < 30 then
                        n += 1
                        if n <= 5 then
                            near = near .. string.format(" %s enabled=%s dist=%.1f", part.Name, tostring(d.Enabled), d0)
                        end
                    end
                end
            end
        end
    end
    print(string.format("[TornadoCheats.Win diag] prompts within 30 studs: %d%s", n, near))
    local guis = 0
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do
            if g:IsA("ScreenGui") and g.Enabled then guis += 1 end
        end
    end
    print("[TornadoCheats.Win diag] PlayerGui screen guis: " .. guis .. ", cheat menu visible: " .. tostring(main.Visible))
    local on = {}
    for k, v in pairs(CFG) do
        if type(v) == "boolean" and v and k ~= "hideInVehicle" then on[#on + 1] = k end
    end
    print("[TornadoCheats.Win diag] active flags: " .. (#on > 0 and table.concat(on, ",") or "none"))
end)
button(misc, "Panic reset", function()
    for k, v in pairs(CFG) do
        if type(v) == "boolean" and k ~= "hideInVehicle" then
            CFG[k] = false
        end
    end
    CFG.modelScale = 1
    CFG.fovValue = 70
    CFG.aimFov = 140
    stopFreecam()
    stopFly()
    applyFlight()
    restoreCar()
    applyCarFly()
    clearOverlay()
    clearGun()
    resetWorld()
    setFullbright(false)
    local _, hum, root = getChar()
    if hum then
        hum.PlatformStand = false
        hum.Sit = false
        hum.WalkSpeed = 16
        hum.UseJumpPower = true
        hum.JumpPower = 50
        safe(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
    end
    if root then root.Anchored = false end
    local cam = workspace.CurrentCamera
    if cam then
        cam.CameraType = Enum.CameraType.Custom
        if hum then cam.CameraSubject = hum end
        cam.FieldOfView = 70
    end
    clearAllEsp()
    refreshAll()
    print("[TornadoCheats.Win] panic reset, all features off")
end)
button(misc, "Rejoin", function()
    TeleportService:Teleport(game.PlaceId, LocalPlayer)
end)
button(misc, "Hide GUI", function() main.Visible = false end)

section(bindsPage, "ACTIVE BINDS")
local bindList = new("Frame", {
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = ord(),
}, bindsPage)
new("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, bindList)

local function buildBindList()
    for _, ch in ipairs(bindList:GetChildren()) do
        if not ch:IsA("UIListLayout") then
            safe(function() ch:Destroy() end)
        end
    end
    local any = false
    for action, key in pairs(BINDS) do
        if key and type(CFG[action]) == "boolean" then
            any = true
            local r = new("Frame", {
                Size = UDim2.new(1, 0, 0, 28),
                BackgroundColor3 = Color3.fromRGB(14, 14, 17),
                BorderSizePixel = 0,
                LayoutOrder = ord(),
            }, bindList)
            new("UICorner", { CornerRadius = UDim.new(0, 6) }, r)
            new("TextLabel", {
                Text = toggleLabels[action] or action,
                RichText = true,
                Font = Enum.Font.Gotham,
                TextSize = 12,
                TextColor3 = Color3.fromRGB(231, 231, 238),
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(8, 0),
                Size = UDim2.new(1, -110, 1, 0),
                TextXAlignment = Enum.TextXAlignment.Left,
            }, r)
            new("TextLabel", {
                Text = key.Name,
                Font = Enum.Font.Code,
                TextSize = 11,
                TextColor3 = Color3.fromRGB(255, 182, 238),
                BackgroundTransparency = 1,
                Position = UDim2.new(1, -100, 0, 0),
                Size = UDim2.fromOffset(60, 28),
                TextXAlignment = Enum.TextXAlignment.Center,
            }, r)
            local x = new("TextButton", {
                Text = "X",
                Font = Enum.Font.GothamBold,
                TextSize = 11,
                TextColor3 = Color3.fromRGB(255, 120, 120),
                BackgroundColor3 = Color3.fromRGB(30, 20, 26),
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(24, 20),
                Position = UDim2.new(1, -32, 0.5, -10),
            }, r)
            new("UICorner", { CornerRadius = UDim.new(0, 4) }, x)
            x.MouseButton1Click:Connect(function()
                BINDS[action] = nil
                refreshAll()
            end)
        end
    end
    if not any then
        new("TextLabel", {
            Text = "No binds set. Tap BIND on any toggle, then press a key. Escape clears it.",
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(140, 136, 152),
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 40),
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            LayoutOrder = ord(),
        }, bindList)
    end
end
table.insert(refreshers, buildBindList)

section(emotesPage, "EMOTES")
toggle(emotesPage, "Take The L (loop)", "emoteTakeL")
new("TextLabel", {
    Text = "Plays the Take The L emote on your character on a loop. Animations played on your own Humanoid replicate, so other players see it too.",
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(140, 136, 152),
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 0, 44),
    TextWrapped = true,
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = ord(),
}, emotesPage)

local frames = 0
local lastFpsAt = os.clock()
local fps = 0

RunService.RenderStepped:Connect(function()
    frames += 1
    local now = os.clock()
    if now - lastFpsAt >= 0.5 then
        fps = math.floor(frames / (now - lastFpsAt))
        frames = 0
        lastFpsAt = now
    end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        footerLabel.Text = string.format(
            "FPS %d | players %d | target %s",
            fps, #getPlayers(), lastTargetName ~= "" and lastTargetName or "none"
        )
        safe(applyUiScale)
        safe(applyWeaponHooks)
    end
end)

local wasSeated = false
task.spawn(function()
    while true do
        task.wait(0.8)
        local seated = inSeat()
        if CFG.hideInVehicle and seated and not wasSeated and main.Visible then
            main.Visible = false
        end
        wasSeated = seated
    end
end)
end

refreshers[#refreshers + 1] = function()
    safe(applyUiScale)
end
refreshers[#refreshers + 1] = function()
    safe(applyTag)
end
refreshers[#refreshers + 1] = function()
    safe(applyDvd)
end
refreshers[#refreshers + 1] = function()
    safe(applyWeaponHooks)
end
refreshers[#refreshers + 1] = function()
    safe(applyCarFly)
end
refreshers[#refreshers + 1] = function()
    safe(applyEmote)
end
refreshers[#refreshers + 1] = function()
    safe(applyFly)
end
refreshers[#refreshers + 1] = function()
    safe(applyFlight)
end

refreshers[#refreshers + 1] = function()
    setFullbright(CFG.fullbright)
end
refreshers[#refreshers + 1] = function()
    local cam = workspace.CurrentCamera
    if cam then cam.FieldOfView = CFG.fovValue end
end
refreshers[#refreshers + 1] = function()
    if CFG.esp then refreshPlayers() else clearAllEsp() end
end
refreshers[#refreshers + 1] = function()
    if CFG.worldMod then applyWorld() else resetWorld() end
end
local lastModelTry = 0
refreshers[#refreshers + 1] = function()
    if CFG.modelOverlay and not overlayModel and os.clock() - lastModelTry > 3 then
        lastModelTry = os.clock()
        safe(loadOverlayModel)
    end
    if overlayModel then
        safe(function() overlayModel:ScaleTo(CFG.overlayScale) end)
        hideRealCharacter(CFG.hideReal)
    end
end
refreshers[#refreshers + 1] = function()
    safe(applyGun)
end

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if listeningKey then
        if input.UserInputType == Enum.UserInputType.Keyboard then
            local action = listeningKey
            listeningKey = nil
            if input.KeyCode == Enum.KeyCode.Escape then
                BINDS[action] = nil
                print("[TornadoCheats.Win] bind cleared: " .. (toggleLabels[action] or action))
            else
                BINDS[action] = input.KeyCode
                print("[TornadoCheats.Win] bind set: " .. (toggleLabels[action] or action) .. " = " .. input.KeyCode.Name)
            end
            refreshAll()
        end
        return
    end
    if input.KeyCode == Enum.KeyCode.RightShift then
        releaseFocus()
        main.Visible = not main.Visible
        return
    end
    if input.UserInputType == Enum.UserInputType.Keyboard then
        for action, key in pairs(BINDS) do
            if key and input.KeyCode == key and type(CFG[action]) == "boolean" then
                CFG[action] = not CFG[action]
                refreshAll()
            end
        end
    end
end)

local dragging, dragStart, startPos
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)

showPage("visuals")
refreshAll()
safe(maybeAutoLoad)
print("[TornadoCheats.Win] loaded. RightShift or the T button opens the menu.")
