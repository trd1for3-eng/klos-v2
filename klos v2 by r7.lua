--[[
    ██████  ███████ ██    ██ 
    ██   ██ ██       ██  ██  
    ██████  █████     ████   
    ██   ██ ██         ██    
    ██   ██ ███████    ██    
                                                 
    KLAUS V2 - ULTIMATE ADMIN SCRIPT
    =================================
    Developer   : R7#0001
    Version     : 2.0.0
    Features    : 170+
    Support     : PC & Mobile
    Executors   : All (Xeno, Delta, etc.)
    

    
    =================================
--]]

-- ================ بيئة آمنة لجميع الإكسيكيوترات ================
local GENV = (getgenv or function() return _G end)()
if GENV.KLAUS_V2_Loaded then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "KLAUS V2",
        Text = "السكربت شغال مسبقاً يا معلم.",
        Duration = 2
    })
    return
end
GENV.KLAUS_V2_Loaded = true
GENV.KLAUS = GENV.KLAUS or {}

-- ================ الخدمات ================
local S = {
    Players = game:GetService("Players"),
    Workspace = game:GetService("Workspace"),
    RunService = game:GetService("RunService"),
    UserInput = game:GetService("UserInputService"),
    VirtualUser = game:GetService("VirtualUser"),
    Tween = game:GetService("TweenService"),
    Lighting = game:GetService("Lighting"),
    Teleport = game:GetService("TeleportService"),
    Marketplace = game:GetService("MarketplaceService"),
    Http = game:GetService("HttpService"),
    StarterGui = game:GetService("StarterGui"),
    CoreGui = game:GetService("CoreGui"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    Stats = game:GetService("Stats")
}

local LP = S.Players.LocalPlayer
local PGui = LP:WaitForChild("PlayerGui")

-- ================ دوال مساعدة ================
local function notify(msg, dur)
    S.StarterGui:SetCore("SendNotification", {
        Title = "KLAUS V2",
        Text = msg,
        Duration = dur or 3
    })
end

local function GetChar(pl) return pl and pl.Character end
local function GetRoot(pl) local c = GetChar(pl); return c and c:FindFirstChild("HumanoidRootPart") end
local function GetHum(pl) local c = GetChar(pl); return c and c:FindFirstChildOfClass("Humanoid") end

-- دالة نسخ النص للحافظة (تدعم جميع الإكسيكيوترات)
local function CopyToClipboard(text)
    local success = false
    if setclipboard then
        setclipboard(text)
        success = true
    elseif toclipboard then
        toclipboard(text)
        success = true
    elseif clipboard then
        clipboard(text)
        success = true
    elseif set_clipboard then
        set_clipboard(text)
        success = true
    else
        -- إذا ما في دالة نسخ، نستخدم طريقة بديلة: كتابة النص في مربع حوار
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(0, 300, 0, 150)
        frame.Position = UDim2.new(0.5, -150, 0.5, -75)
        frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
        frame.Active = true
        frame.Parent = (S.CoreGui:FindFirstChild("KLAUS_V2") or S.CoreGui)
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 0.5, 0)
        label.BackgroundTransparency = 1
        label.Text = "انسخ الرابط يدوياً:"
        label.TextColor3 = Color3.new(1,1,1)
        label.Parent = frame
        
        local textbox = Instance.new("TextBox")
        textbox.Size = UDim2.new(1, -20, 0, 40)
        textbox.Position = UDim2.new(0, 10, 0.5, -20)
        textbox.Text = text
        textbox.TextEditable = true
        textbox.Selectable = true
        textbox.Parent = frame
        
        local close = Instance.new("TextButton")
        close.Size = UDim2.new(0, 80, 0, 30)
        close.Position = UDim2.new(0.5, -40, 1, -35)
        close.Text = "تم"
        close.Parent = frame
        close.MouseButton1Click:Connect(function() frame:Destroy() end)
    end
    return success
end

-- ================ واجهة المستخدم ================
local GUI = Instance.new("ScreenGui")
GUI.Name = "KLAUS_V2_" .. S.Http:GenerateGUID(false):sub(1, 5)
GUI.ResetOnSpawn = false
GUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
GUI.Parent = S.CoreGui  -- يشتغل على جميع الأجهزة

-- الإطار الرئيسي
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 800, 0, 720)
Main.Position = UDim2.new(0.5, -400, 0.5, -360)
Main.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
Main.BackgroundTransparency = 0.05
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = false
Main.Parent = GUI

-- ظل خفيف
local Shadow = Instance.new("ImageLabel")
Shadow.Size = UDim2.new(1, 20, 1, 20)
Shadow.Position = UDim2.new(0, -10, 0, -10)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
Shadow.ImageColor3 = Color3.new(0,0,0)
Shadow.ImageTransparency = 0.8
Shadow.ZIndex = -1
Shadow.Parent = Main

-- شريط العنوان (قابل للسحب)
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.BackgroundColor3 = Color3.fromRGB(22, 22, 35)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -100, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "KLAUS-V2"
Title.TextColor3 = Color3.fromRGB(210, 210, 250)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 19
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 42, 1, 0)
MinBtn.Position = UDim2.new(1, -84, 0, 0)
MinBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
MinBtn.Text = "_"
MinBtn.TextColor3 = Color3.new(1,1,1)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 26
MinBtn.BorderSizePixel = 0
MinBtn.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 42, 1, 0)
CloseBtn.Position = UDim2.new(1, -42, 0, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(85, 40, 40)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.new(1,1,1)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 22
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar

-- السحب
local drag = false
local dragStart, startPos
TitleBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        drag = true
        dragStart = inp.Position
        startPos = Main.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then drag = false end
        end)
    end
end)
TitleBar.InputChanged:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        if drag then
            local delta = inp.Position - dragStart
            Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end
end)

-- تصغير/تكبير
local isMin = false
local origSize = Main.Size
MinBtn.MouseButton1Click:Connect(function()
    isMin = not isMin
    if isMin then
        Main.Size = UDim2.new(0, 350, 0, 42)
        MinBtn.Text = "+"
        for _, v in pairs(Main:GetChildren()) do
            if v ~= TitleBar then v.Visible = false end
        end
    else
        Main.Size = origSize
        MinBtn.Text = "_"
        for _, v in pairs(Main:GetChildren()) do v.Visible = true end
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    GUI:Destroy()
    GENV.KLAUS_V2_Loaded = nil
    notify("تم إيقاف KLAUS V2", 2)
end)

-- ================ التبويبات ================
local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, 0, 0, 48)
TabHolder.Position = UDim2.new(0, 0, 0, 42)
TabHolder.BackgroundColor3 = Color3.fromRGB(16, 16, 26)
TabHolder.BorderSizePixel = 0
TabHolder.Parent = Main

local Tabs = {}
local TabCon = {}
local TabBtns = {}

local function NewTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 95, 1, 0)
    btn.Position = UDim2.new(0, #TabBtns * 95, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(26, 26, 38)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(170, 170, 210)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 15
    btn.BorderSizePixel = 0
    btn.Parent = TabHolder
    table.insert(TabBtns, btn)

    local content = Instance.new("ScrollingFrame")
    content.Size = UDim2.new(1, 0, 1, -96)
    content.Position = UDim2.new(0, 0, 0, 96)
    content.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
    content.BorderSizePixel = 0
    content.CanvasSize = UDim2.new(0, 0, 0, 0)
    content.ScrollBarThickness = 8
    content.ScrollBarImageColor3 = Color3.fromRGB(90, 90, 140)
    content.Visible = false
    content.Parent = Main
    table.insert(TabCon, content)

    table.insert(Tabs, {btn, content})

    btn.MouseButton1Click:Connect(function()
        for _, tab in ipairs(Tabs) do
            tab[2].Visible = (tab[2] == content)
            tab[1].BackgroundColor3 = (tab[2] == content) and Color3.fromRGB(70, 70, 130) or Color3.fromRGB(26, 26, 38)
        end
    end)

    return content
end

-- التبويبات
local TabMove = NewTab("حركة")
local TabVisual = NewTab("بصر")
local TabPlayer = NewTab("لاعبين")
local TabWorld = NewTab("عالم")
local TabMisc = NewTab("متنوعات")
local TabSet = NewTab("إعدادات")

Tabs[1][1].BackgroundColor3 = Color3.fromRGB(70, 70, 130)
Tabs[1][2].Visible = true

-- ================ اختيار اللاعبين (يدعم اللمس) ================
local Control = Instance.new("Frame")
Control.Size = UDim2.new(1, 0, 0, 48)
Control.Position = UDim2.new(0, 0, 1, -48)
Control.BackgroundColor3 = Color3.fromRGB(16, 16, 26)
Control.BorderSizePixel = 0
Control.Parent = Main

local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(0, 80, 1, 0)
Label.Position = UDim2.new(0, 8, 0, 0)
Label.BackgroundTransparency = 1
Label.Text = "اللاعب:"
Label.TextColor3 = Color3.fromRGB(190, 190, 220)
Label.Font = Enum.Font.GothamSemibold
Label.TextSize = 17
Label.TextXAlignment = Enum.TextXAlignment.Right
Label.Parent = Control

local DropBtn = Instance.new("TextButton")
DropBtn.Size = UDim2.new(0, 220, 0, 36)
DropBtn.Position = UDim2.new(0, 96, 0.5, -18)
DropBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 55)
DropBtn.Text = "اختر لاعب..."
DropBtn.TextColor3 = Color3.new(1,1,1)
DropBtn.Font = Enum.Font.Gotham
DropBtn.TextSize = 16
DropBtn.BorderSizePixel = 0
DropBtn.Parent = Control

local DropList = Instance.new("ScrollingFrame")
DropList.Size = UDim2.new(0, 220, 0, 210)
DropList.Position = UDim2.new(0, 96, 1, -210)
DropList.BackgroundColor3 = Color3.fromRGB(28, 28, 42)
DropList.BorderSizePixel = 0
DropList.Visible = false
DropList.CanvasSize = UDim2.new(0, 0, 0, 0)
DropList.ScrollBarThickness = 5
DropList.Parent = Control

local function RefreshList()
    for _, v in pairs(DropList:GetChildren()) do
        if v:IsA("TextButton") then v:Destroy() end
    end
    local y = 0
    for _, pl in ipairs(S.Players:GetPlayers()) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 32)
        b.Position = UDim2.new(0, 0, 0, y)
        b.BackgroundColor3 = (pl == LP) and Color3.fromRGB(70, 100, 160) or Color3.fromRGB(40, 40, 60)
        b.Text = pl.Name .. (pl == LP and " (أنت)" or "")
        b.TextColor3 = Color3.new(1,1,1)
        b.Font = Enum.Font.Gotham
        b.TextSize = 14
        b.BorderSizePixel = 0
        b.Parent = DropList
        b.MouseButton1Click:Connect(function()
            DropBtn.Text = pl.Name
            DropList.Visible = false
            GENV.KLAUS.SelPlayer = pl
        end)
        y = y + 32
    end
    DropList.CanvasSize = UDim2.new(0, 0, 0, y)
end
RefreshList()
S.Players.PlayerAdded:Connect(RefreshList)
S.Players.PlayerRemoving:Connect(RefreshList)

DropBtn.MouseButton1Click:Connect(function()
    DropList.Visible = not DropList.Visible
end)

-- إخفاء القائمة إذا ضغط برا (يدعم اللمس)
S.UserInput.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        task.wait() -- نعطي وقت للحدث
        local mpos = S.UserInput:GetMouseLocation()
        local bpos = DropBtn.AbsolutePosition
        local bsize = DropBtn.AbsoluteSize
        local lpos = DropList.AbsolutePosition
        local lsize = DropList.AbsoluteSize
        if not (mpos.X >= bpos.X and mpos.X <= bpos.X+bsize.X and mpos.Y >= bpos.Y and mpos.Y <= bpos.Y+bsize.Y) and
           not (mpos.X >= lpos.X and mpos.X <= lpos.X+lsize.X and mpos.Y >= lpos.Y and mpos.Y <= lpos.Y+lsize.Y) then
            DropList.Visible = false
        end
    end
end)

-- ================ المتغيرات العامة ================
GENV.KLAUS.Flags = {
    Fly = false, Noclip = false, InfJump = false,
    Speed = 16, Jump = 50, FlySpeed = 50,
    WaterWalk = false, NoFall = false, AntiSink = false,
    Spin = false, AntiAim = false,
    ESP = false, Box = true, Name = true, Tracer = false,
    Full = false, FOV = 70, Cross = false, CrossColor = "أحمر",
    Grav = 196.2, Time = 12,
    Spam = false, Loop = false, Aim = false,
    Hit = 1,
}
GENV.KLAUS.SelPlayer = nil

-- ================ دوال الخصائص ================
local function Sel() return GENV.KLAUS.SelPlayer or LP end

-- 1. الطيران
local FlyFunc = function()
    if GENV.KLAUS.Flags.Fly then
        GENV.KLAUS.Flags.Fly = false
        local r = GetRoot(LP)
        if r then
            for _, v in pairs(r:GetChildren()) do
                if v:IsA("BodyGyro") or v:IsA("BodyVelocity") then v:Destroy() end
            end
        end
        if GENV.KLAUS.FlyC then GENV.KLAUS.FlyC:Disconnect() end
        notify("✈️ الطيران: معطل")
    else
        GENV.KLAUS.Flags.Fly = true
        local r = GetRoot(LP)
        local h = GetHum(LP)
        if not (r and h) then return end
        local bg = Instance.new("BodyGyro")
        bg.P = 9e4
        bg.MaxTorque = Vector3.new(9e4,9e4,9e4)
        bg.CFrame = r.CFrame
        bg.Parent = r
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0,0,0)
        bv.MaxForce = Vector3.new(9e4,9e4,9e4)
        bv.Parent = r
        GENV.KLAUS.FlyC = S.RunService.RenderStepped:Connect(function()
            if not GENV.KLAUS.Flags.Fly or not r or not h or h.Health <= 0 then
                if bg and bg.Parent then bg:Destroy() end
                if bv and bv.Parent then bv:Destroy() end
                GENV.KLAUS.Flags.Fly = false
                return
            end
            local cam = S.Workspace.CurrentCamera
            local mv = Vector3.new(0,0,0)
            if S.UserInput:IsKeyDown(Enum.KeyCode.W) then mv = mv + cam.CFrame.LookVector end
            if S.UserInput:IsKeyDown(Enum.KeyCode.S) then mv = mv - cam.CFrame.LookVector end
            if S.UserInput:IsKeyDown(Enum.KeyCode.A) then mv = mv - cam.CFrame.RightVector end
            if S.UserInput:IsKeyDown(Enum.KeyCode.D) then mv = mv + cam.CFrame.RightVector end
            if S.UserInput:IsKeyDown(Enum.KeyCode.Space) then mv = mv + Vector3.new(0,1,0) end
            if S.UserInput:IsKeyDown(Enum.KeyCode.LeftShift) then mv = mv - Vector3.new(0,1,0) end
            bv.Velocity = mv * GENV.KLAUS.Flags.FlySpeed
            bg.CFrame = cam.CFrame
        end)
        notify("✈️ الطيران: مفعل")
    end
end

-- 2. نو كليب
local NoClipFunc = function()
    GENV.KLAUS.Flags.Noclip = not GENV.KLAUS.Flags.Noclip
    notify("🚪 نو كليب: " .. (GENV.KLAUS.Flags.Noclip and "مفعل" or "معطل"))
end
S.RunService.Stepped:Connect(function()
    if GENV.KLAUS.Flags.Noclip and LP.Character then
        for _, p in pairs(LP.Character:GetChildren()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- 3. قفز لانهائي
local InfJumpFunc = function()
    GENV.KLAUS.Flags.InfJump = not GENV.KLAUS.Flags.InfJump
    notify("🦘 قفز لانهائي: " .. (GENV.KLAUS.Flags.InfJump and "مفعل" or "معطل"))
end
S.UserInput.JumpRequest:Connect(function()
    if GENV.KLAUS.Flags.InfJump and LP.Character and GetHum(LP) then
        GetHum(LP):ChangeState("Jumping")
    end
end)

-- 4. تعيين السرعة
local SetSpeed = function(v)
    v = tonumber(v) or 16
    GENV.KLAUS.Flags.Speed = v
    if LP.Character and GetHum(LP) then GetHum(LP).WalkSpeed = v end
    notify("⚡ السرعة: " .. v)
end

-- 5. تعيين قوة القفز
local SetJump = function(v)
    v = tonumber(v) or 50
    GENV.KLAUS.Flags.Jump = v
    if LP.Character and GetHum(LP) then GetHum(LP).JumpPower = v end
    notify("💪 قوة القفز: " .. v)
end

-- 6. المشي على الماء
local WaterWalkFunc = function()
    GENV.KLAUS.Flags.WaterWalk = not GENV.KLAUS.Flags.WaterWalk
    notify("💧 المشي على الماء: " .. (GENV.KLAUS.Flags.WaterWalk and "مفعل" or "معطل"))
end
S.RunService.Heartbeat:Connect(function()
    if GENV.KLAUS.Flags.WaterWalk and LP.Character and GetRoot(LP) then
        local r = GetRoot(LP)
        if r.Position.Y < 0 then
            r.Velocity = Vector3.new(r.Velocity.X, 0, r.Velocity.Z)
            r.CFrame = r.CFrame * CFrame.new(0, 2, 0)
        end
    end
end)

-- 7. بلا ضرر سقوط
local NoFallFunc = function()
    GENV.KLAUS.Flags.NoFall = not GENV.KLAUS.Flags.NoFall
    notify("🛡️ بلا ضرر سقوط: " .. (GENV.KLAUS.Flags.NoFall and "مفعل" or "معطل"))
end
LP.CharacterAdded:Connect(function(c)
    local h = c:WaitForChild("Humanoid")
    h.StateChanged:Connect(function(_, ns)
        if GENV.KLAUS.Flags.NoFall and ns == Enum.HumanoidStateType.Freefall then
            task.wait(0.1)
            if h then h:ChangeState(Enum.HumanoidStateType.Landed) end
        end
    end)
end)

-- 8. مانع الغرق
local AntiSinkFunc = function()
    GENV.KLAUS.Flags.AntiSink = not GENV.KLAUS.Flags.AntiSink
    notify("⛔ مانع الغرق: " .. (GENV.KLAUS.Flags.AntiSink and "مفعل" or "معطل"))
end
S.RunService.Heartbeat:Connect(function()
    if GENV.KLAUS.Flags.AntiSink and LP.Character and GetRoot(LP) then
        local r = GetRoot(LP)
        if r.Velocity.Y < -50 then
            r.Velocity = Vector3.new(r.Velocity.X, -10, r.Velocity.Z)
        end
    end
end)

-- 9. سبين بوت
local SpinFunc = function()
    GENV.KLAUS.Flags.Spin = not GENV.KLAUS.Flags.Spin
    notify("🌀 سبين بوت: " .. (GENV.KLAUS.Flags.Spin and "مفعل" or "معطل"))
end
S.RunService.RenderStepped:Connect(function()
    if GENV.KLAUS.Flags.Spin and LP.Character and GetRoot(LP) then
        GetRoot(LP).CFrame = GetRoot(LP).CFrame * CFrame.Angles(0, math.rad(6), 0)
    end
end)

-- 10. تشويش
local AntiAimFunc = function()
    GENV.KLAUS.Flags.AntiAim = not GENV.KLAUS.Flags.AntiAim
    notify("🎭 تشويش: " .. (GENV.KLAUS.Flags.AntiAim and "مفعل" or "معطل"))
end
S.RunService.RenderStepped:Connect(function()
    if GENV.KLAUS.Flags.AntiAim and LP.Character and GetRoot(LP) then
        GetRoot(LP).CFrame = GetRoot(LP).CFrame * CFrame.Angles(math.random(-8,8)/100, math.random(-8,8)/100, 0)
    end
end)

-- 11. وضع سريع
local QuickFunc = function()
    SetSpeed(120)
    SetJump(120)
    notify("⚡ وضع سريع مفعل")
end

-- 12. وضع بطيء
local SlowFunc = function()
    SetSpeed(10)
    SetJump(20)
    notify("🐢 وضع بطيء مفعل")
end

-- 13. سرعات متعددة
local Speed10 = function() SetSpeed(10) end
local Speed16 = function() SetSpeed(16) end
local Speed30 = function() SetSpeed(30) end
local Speed50 = function() SetSpeed(50) end
local Speed80 = function() SetSpeed(80) end
local Speed100 = function() SetSpeed(100) end
local Speed150 = function() SetSpeed(150) end
local Speed200 = function() SetSpeed(200) end
local Speed300 = function() SetSpeed(300) end
local Speed500 = function() SetSpeed(500) end
local Speed1000 = function() SetSpeed(1000) end

-- 14. قفزات متعددة
local Jump30 = function() SetJump(30) end
local Jump50 = function() SetJump(50) end
local Jump80 = function() SetJump(80) end
local Jump100 = function() SetJump(100) end
local Jump150 = function() SetJump(150) end
local Jump200 = function() SetJump(200) end
local Jump300 = function() SetJump(300) end
local Jump500 = function() SetJump(500) end
local Jump1000 = function() SetJump(1000) end

-- 15. سرعة الطيران
local FlySpeedUp = function()
    GENV.KLAUS.Flags.FlySpeed = (GENV.KLAUS.Flags.FlySpeed or 50) + 10
    notify("⬆️ سرعة الطيران: " .. GENV.KLAUS.Flags.FlySpeed)
end
local FlySpeedDown = function()
    GENV.KLAUS.Flags.FlySpeed = math.max(10, (GENV.KLAUS.Flags.FlySpeed or 50) - 10)
    notify("⬇️ سرعة الطيران: " .. GENV.KLAUS.Flags.FlySpeed)
end
local FlySpeedReset = function()
    GENV.KLAUS.Flags.FlySpeed = 50
    notify("↩️ سرعة الطيران: 50")
end
local FlySpd30 = function() GENV.KLAUS.Flags.FlySpeed = 30; notify("سرعة طيران 30") end
local FlySpd60 = function() GENV.KLAUS.Flags.FlySpeed = 60; notify("سرعة طيران 60") end
local FlySpd100 = function() GENV.KLAUS.Flags.FlySpeed = 100; notify("سرعة طيران 100") end
local FlySpd150 = function() GENV.KLAUS.Flags.FlySpeed = 150; notify("سرعة طيران 150") end

-- 16. إي إس بي (ESP)
local ESP = {enabled = false, boxes = {}, names = {}, tracers = {}}
local function ESP_Toggle()
    ESP.enabled = not ESP.enabled
    if ESP.enabled then
        for _, pl in ipairs(S.Players:GetPlayers()) do
            if pl ~= LP then ESP_Add(pl) end
        end
        S.Players.PlayerAdded:Connect(function(pl) if ESP.enabled then ESP_Add(pl) end end)
        S.Players.PlayerRemoving:Connect(function(pl) ESP_Remove(pl) end)
        notify("👁️ إي إس بي: مفعل")
    else
        for pl,_ in pairs(ESP.boxes) do ESP_Remove(pl) end
        notify("👁️ إي إس بي: معطل")
    end
end

function ESP_Add(pl)
    local function onChar(c)
        task.wait(0.3)
        local r = c:FindFirstChild("HumanoidRootPart")
        local h = c:FindFirstChildOfClass("Humanoid")
        if not (r and h) then return end

        if GENV.KLAUS.Flags.Box then
            local box = Instance.new("BoxHandleAdornment")
            box.Size = Vector3.new(4,6,2)
            box.Color3 = (pl.TeamColor == LP.TeamColor) and Color3.new(0,1,0) or Color3.new(1,0,0)
            box.Transparency = 0.5
            box.ZIndex = 10
            box.AlwaysOnTop = true
            box.Adornee = r
            box.Parent = r
            ESP.boxes[pl] = box
        end

        if GENV.KLAUS.Flags.Name then
            local bill = Instance.new("BillboardGui")
            bill.Size = UDim2.new(0,140,0,40)
            bill.StudsOffset = Vector3.new(0,3.5,0)
            bill.AlwaysOnTop = true
            bill.Parent = r
            local txt = Instance.new("TextLabel")
            txt.Size = UDim2.new(1,0,0,20)
            txt.BackgroundTransparency = 1
            txt.Text = pl.Name .. " [" .. math.floor(h.Health) .. "]"
            txt.TextColor3 = Color3.new(1,1,1)
            txt.TextStrokeTransparency = 0.3
            txt.Font = Enum.Font.GothamBold
            txt.TextSize = 14
            txt.Parent = bill
            local hb = Instance.new("Frame")
            hb.Size = UDim2.new(1,0,0,4)
            hb.Position = UDim2.new(0,0,0,20)
            hb.BackgroundColor3 = Color3.new(0.3,0.3,0.3)
            hb.BorderSizePixel = 0
            hb.Parent = bill
            local fill = Instance.new("Frame")
            fill.Size = UDim2.new(h.Health/h.MaxHealth,0,1,0)
            fill.BackgroundColor3 = Color3.new(0,1,0)
            fill.BorderSizePixel = 0
            fill.Parent = hb
            h.HealthChanged:Connect(function()
                if fill then fill.Size = UDim2.new(h.Health/h.MaxHealth,0,1,0) end
            end)
            ESP.names[pl] = bill
        end

        if GENV.KLAUS.Flags.Tracer then
            local p = Instance.new("Part")
            p.Anchored = true
            p.CanCollide = false
            p.Size = Vector3.new(0.3,0.3,0.3)
            p.BrickColor = BrickColor.new("Bright red")
            p.Material = Enum.Material.Neon
            p.Parent = S.Workspace
            local con = S.RunService.RenderStepped:Connect(function()
                if pl and pl.Character and GetRoot(pl) then
                    local cam = S.Workspace.CurrentCamera
                    local st = cam.CFrame.Position
                    local en = GetRoot(pl).Position
                    local d = (en - st).Magnitude
                    p.Size = Vector3.new(0.3,0.3,d)
                    p.CFrame = CFrame.lookAt(st, en) * CFrame.new(0,0,-d/2)
                else
                    p:Destroy()
                    con:Disconnect()
                end
            end)
            ESP.tracers[pl] = {p, con}
        end
    end
    if pl.Character then onChar(pl.Character) end
    pl.CharacterAdded:Connect(onChar)
end

function ESP_Remove(pl)
    if ESP.boxes[pl] then ESP.boxes[pl]:Destroy(); ESP.boxes[pl] = nil end
    if ESP.names[pl] then ESP.names[pl]:Destroy(); ESP.names[pl] = nil end
    if ESP.tracers[pl] then
        ESP.tracers[pl][1]:Destroy()
        ESP.tracers[pl][2]:Disconnect()
        ESP.tracers[pl] = nil
    end
end

local ESPFunc = function() ESP_Toggle() end
local BoxFunc = function() GENV.KLAUS.Flags.Box = not GENV.KLAUS.Flags.Box; if ESP.enabled then ESP_Toggle(); ESP_Toggle() end; notify("📦 صناديق: " .. (GENV.KLAUS.Flags.Box and "ظاهرة" or "مخفية")) end
local NameFunc = function() GENV.KLAUS.Flags.Name = not GENV.KLAUS.Flags.Name; if ESP.enabled then ESP_Toggle(); ESP_Toggle() end; notify("📛 أسماء: " .. (GENV.KLAUS.Flags.Name and "ظاهرة" or "مخفية")) end
local TracerFunc = function() GENV.KLAUS.Flags.Tracer = not GENV.KLAUS.Flags.Tracer; if ESP.enabled then ESP_Toggle(); ESP_Toggle() end; notify("📏 خطوط: " .. (GENV.KLAUS.Flags.Tracer and "ظاهرة" or "مخفية")) end

-- 17. فول برايت
local FullFunc = function()
    GENV.KLAUS.Flags.Full = not GENV.KLAUS.Flags.Full
    if GENV.KLAUS.Flags.Full then
        S.Lighting.Ambient = Color3.new(1,1,1)
        S.Lighting.Brightness = 2
        notify("💡 إضاءة كاملة: مفعلة")
    else
        S.Lighting.Ambient = Color3.new(0,0,0)
        S.Lighting.Brightness = 1
        notify("💡 إضاءة كاملة: معطلة")
    end
end

-- 18. رؤية ليلية
local NightFunc = function()
    S.Lighting.Ambient = Color3.new(0.5,0.5,0.5)
    S.Lighting.Brightness = 2
    S.Lighting.OutdoorAmbient = Color3.new(0.5,0.5,0.5)
    notify("🌙 رؤية ليلية: مفعلة")
end

-- 19. إعادة ضبط الإضاءة
local ResetLightFunc = function()
    S.Lighting.Ambient = Color3.new(0,0,0)
    S.Lighting.Brightness = 1
    S.Lighting.OutdoorAmbient = Color3.new(0.5,0.5,0.5)
    S.Lighting.ClockTime = 14
    notify("🔄 إعادة ضبط الإضاءة")
end

-- 20. تغيير مجال الرؤية (FOV)
local SetFOV = function(v)
    v = tonumber(v) or 70
    GENV.KLAUS.Flags.FOV = v
    S.Workspace.CurrentCamera.FieldOfView = v
    notify("🎯 مجال الرؤية: " .. v)
end
local FOV70 = function() SetFOV(70) end
local FOV90 = function() SetFOV(90) end
local FOV110 = function() SetFOV(110) end
local FOV120 = function() SetFOV(120) end
local FOV140 = function() SetFOV(140) end
local FOV160 = function() SetFOV(160) end

-- 21. كروس هير
local Cross = nil
local CrossFunc = function()
    if Cross and Cross.Parent then
        Cross:Destroy()
        Cross = nil
        notify("🎯 نقطة تصويب: معطلة")
    else
        Cross = Instance.new("ImageLabel")
        Cross.Size = UDim2.new(0, 20, 0, 20)
        Cross.Position = UDim2.new(0.5, -10, 0.5, -10)
        Cross.BackgroundTransparency = 1
        Cross.Image = "http://www.roblox.com/asset/?id=14267609797"
        Cross.ImageColor3 = Color3.new(1,0,0)
        Cross.Parent = GUI
        notify("🎯 نقطة تصويب: مفعلة")
    end
end
local CrossRed = function() if Cross then Cross.ImageColor3 = Color3.new(1,0,0) end end
local CrossGreen = function() if Cross then Cross.ImageColor3 = Color3.new(0,1,0) end end
local CrossBlue = function() if Cross then Cross.ImageColor3 = Color3.new(0,0,1) end end
local CrossYellow = function() if Cross then Cross.ImageColor3 = Color3.new(1,1,0) end end
local CrossWhite = function() if Cross then Cross.ImageColor3 = Color3.new(1,1,1) end end
local CrossCyan = function() if Cross then Cross.ImageColor3 = Color3.new(0,1,1) end end
local CrossPink = function() if Cross then Cross.ImageColor3 = Color3.new(1,0.5,1) end end

-- 22. معلومات الموقع
local ShowPos = function()
    local r = GetRoot(LP)
    if r then
        local p = r.Position
        notify("📍 موقعك: X=" .. math.floor(p.X) .. " Y=" .. math.floor(p.Y) .. " Z=" .. math.floor(p.Z))
    end
end
local ShowSpeed = function()
    local h = GetHum(LP)
    if h then notify("⚡ سرعتك: " .. h.WalkSpeed) end
end
local ShowJump = function()
    local h = GetHum(LP)
    if h then notify("💪 قفزك: " .. h.JumpPower) end
end
local ShowHealth = function()
    local h = GetHum(LP)
    if h then notify("❤️ صحتك: " .. math.floor(h.Health) .. "/" .. math.floor(h.MaxHealth)) end
end

-- 23. الجاذبية
local SetGrav = function(v)
    v = tonumber(v) or 196.2
    S.Workspace.Gravity = v
    GENV.KLAUS.Flags.Grav = v
    notify("🌍 الجاذبية: " .. v)
end
local Grav0 = function() SetGrav(0) end
local Grav50 = function() SetGrav(50) end
local Grav100 = function() SetGrav(100) end
local Grav196 = function() SetGrav(196.2) end
local Grav300 = function() SetGrav(300) end
local Grav500 = function() SetGrav(500) end

-- 24. الوقت
local SetTime = function(h)
    h = tonumber(h) or 12
    S.Lighting.ClockTime = h
    GENV.KLAUS.Flags.Time = h
    notify("⏰ الوقت: " .. h)
end
local Time0 = function() SetTime(0) end
local Time6 = function() SetTime(6) end
local Time12 = function() SetTime(12) end
local Time18 = function() SetTime(18) end
local Time24 = function() SetTime(24) end

-- 25. أدوات
local GiveAllTools = function()
    for _, t in ipairs(S.Workspace:GetDescendants()) do
        if t:IsA("Tool") and t:FindFirstChild("Handle") and t.Parent ~= LP.Character then
            local c = t:Clone()
            c.Parent = LP.Backpack
        end
    end
    notify("🧰 جميع الأدوات: أعطيتك ياهن")
end
local DupeTools = function()
    for _, t in ipairs(LP.Backpack:GetChildren()) do
        if t:IsA("Tool") then
            local c = t:Clone()
            c.Parent = LP.Backpack
        end
    end
    if LP.Character then
        for _, t in ipairs(LP.Character:GetChildren()) do
            if t:IsA("Tool") then
                local c = t:Clone()
                c.Parent = LP.Backpack
            end
        end
    end
    notify("📦 مضاعفة الأدوات: تم")
end
local ClearTools = function()
    for _, t in ipairs(LP.Backpack:GetChildren()) do
        if t:IsA("Tool") then t:Destroy() end
    end
    if LP.Character then
        for _, t in ipairs(LP.Character:GetChildren()) do
            if t:IsA("Tool") then t:Destroy() end
        end
    end
    notify("🗑️ حذف الأدوات: مسحت الكل")
end

-- 26. حذف الأجزاء القريبة
local DeleteNear = function(r)
    r = tonumber(r) or 10
    local root = GetRoot(LP)
    if not root then return end
    local cnt = 0
    for _, p in ipairs(S.Workspace:GetDescendants()) do
        if p:IsA("BasePart") and p ~= root and not p:IsDescendantOf(LP.Character) then
            if (p.Position - root.Position).Magnitude <= r then
                p:Destroy()
                cnt = cnt + 1
            end
        end
    end
    notify("🔨 حذفت " .. cnt .. " جزء قريب")
end
local Delete10 = function() DeleteNear(10) end
local Delete20 = function() DeleteNear(20) end
local Delete50 = function() DeleteNear(50) end
local Delete100 = function() DeleteNear(100) end

-- 27. الانتقال إلى أقرب لاعب
local TpNearest = function()
    local near, min = nil, math.huge
    local my = GetRoot(LP)
    if not my then return end
    for _, pl in ipairs(S.Players:GetPlayers()) do
        if pl ~= LP and GetRoot(pl) then
            local d = (my.Position - GetRoot(pl).Position).Magnitude
            if d < min then min = d; near = pl end
        end
    end
    if near then
        my.CFrame = GetRoot(near).CFrame * CFrame.new(0,3,0)
        notify("📍 نقلة لأقرب لاعب: " .. near.Name)
    end
end

-- 28. إعادة انضمام
local Rejoin = function()
    S.Teleport:Teleport(game.PlaceId, LP)
end

-- 29. سيرفر هوپ
local ServerHop = function()
    local id = game.PlaceId
    local job = tostring(math.random(1000000000, 9999999999))
    S.Teleport:TeleportToPlaceInstance(id, job, LP)
end

-- 30. تجميد/إذابة العالم
local FreezeWorld = function()
    for _, v in ipairs(S.Workspace:GetDescendants()) do
        if v:IsA("BasePart") and not v.Anchored then
            v.Anchored = true
        end
    end
    notify("❄️ العالم متجمد")
end
local UnfreezeWorld = function()
    for _, v in ipairs(S.Workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Anchored and v.Parent ~= LP.Character then
            v.Anchored = false
        end
    end
    notify("🔥 العالم إذابته")
end

-- 31. انفجار
local Explode = function()
    local r = GetRoot(LP)
    if not r then return end
    local e = Instance.new("Explosion")
    e.Position = r.Position
    e.BlastRadius = 15
    e.DestroyJointRadiusPercent = 0.5
    e.Parent = S.Workspace
    notify("💥 بوم!")
end
local BigExplode = function()
    local r = GetRoot(LP)
    if not r then return end
    local e = Instance.new("Explosion")
    e.Position = r.Position
    e.BlastRadius = 40
    e.DestroyJointRadiusPercent = 1
    e.Parent = S.Workspace
    notify("💢 انفجار كبير!")
end

-- 32. سبام
local SpamFunc = function()
    if GENV.KLAUS.Flags.Spam then
        GENV.KLAUS.Flags.Spam = false
        if GENV.KLAUS.SpamC then GENV.KLAUS.SpamC:Disconnect() end
        notify("📢 سبام: معطل")
    else
        GENV.KLAUS.Flags.Spam = true
        local chat = S.ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and S.ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
        if chat then
            GENV.KLAUS.SpamC = S.RunService.Heartbeat:Connect(function()
                chat:FireServer("KLAUS V2 أقوى سكربت", Enum.ChatColor.White)
            end)
            notify("📢 سبام: مفعل")
        else
            notify("❌ الدردشة مو مدعومة")
        end
    end
end
local SpamStop = function()
    if GENV.KLAUS.SpamC then GENV.KLAUS.SpamC:Disconnect(); GENV.KLAUS.Flags.Spam = false end
    notify("🛑 سبام: أوقفته")
end
local SpamCustom = function()
    local msg = "أنا كلاوس، أقوى أدمن"
    local chat = S.ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and S.ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
    if chat then
        if GENV.KLAUS.SpamC then GENV.KLAUS.SpamC:Disconnect() end
        GENV.KLAUS.SpamC = S.RunService.Heartbeat:Connect(function()
            chat:FireServer(msg, Enum.ChatColor.White)
        end)
        GENV.KLAUS.Flags.Spam = true
        notify("✏️ سبام مخصص: " .. msg)
    end
end
local ClearChat = function()
    for _=1,30 do print("") end
    notify("🧹 مسحت الدردشة محلياً")
end

-- 33. إيم بوت
local AimFunc = function()
    GENV.KLAUS.Flags.Aim = not GENV.KLAUS.Flags.Aim
    notify("🎯 إيم بوت: " .. (GENV.KLAUS.Flags.Aim and "مفعل" or "معطل"))
end
S.RunService.RenderStepped:Connect(function()
    if GENV.KLAUS.Flags.Aim then
        local close, best = nil, math.huge
        local my = GetRoot(LP)
        if not my then return end
        for _, pl in ipairs(S.Players:GetPlayers()) do
            if pl ~= LP and GetRoot(pl) then
                local pos, on = S.Workspace.CurrentCamera:WorldToScreenPoint(GetRoot(pl).Position)
                if on then
                    local mouse = S.UserInput:GetMouseLocation()
                    local d = (Vector2.new(pos.X, pos.Y) - mouse).Magnitude
                    if d < best then best = d; close = pl end
                end
            end
        end
        if close and best < 250 then
            local tar = GetRoot(close).Position
            S.Workspace.CurrentCamera.CFrame = CFrame.lookAt(S.Workspace.CurrentCamera.CFrame.Position, tar)
        end
    end
end)

-- 34. هيت بوكس
local Hitbox = function(s)
    s = tonumber(s) or 2
    for _, pl in ipairs(S.Players:GetPlayers()) do
        if pl ~= LP and pl.Character then
            for _, p in ipairs(pl.Character:GetChildren()) do
                if p:IsA("BasePart") and p.Name:match("Head") then
                    p.Size = p.Size * s
                end
            end
        end
    end
    notify("📐 هيت بوكس: " .. s .. "x")
end
local Hitbox2 = function() Hitbox(2) end
local Hitbox3 = function() Hitbox(3) end
local Hitbox5 = function() Hitbox(5) end
local Hitbox10 = function() Hitbox(10) end
local HitboxReset = function() notify("🔄 أعد الدخول للعبة عشان ترجع طبيعي") end

-- 35. جود مود
local GodMode = function()
    if LP.Character and GetHum(LP) then
        local h = GetHum(LP)
        h.MaxHealth = math.huge
        h.Health = math.huge
        notify("😇 جود مود: مفعل")
    end
end
local GodModeOff = function()
    if LP.Character and GetHum(LP) then
        local h = GetHum(LP)
        h.MaxHealth = 100
        h.Health = 100
        notify("😇 جود مود: معطل")
    end
end

-- 36. اختفاء
local Invis = function()
    if LP.Character then
        for _, p in ipairs(LP.Character:GetChildren()) do
            if p:IsA("BasePart") then
                p.Transparency = p.Transparency == 1 and 0 or 1
            end
        end
        notify("👻 اختفاء: تم التبديل")
    end
end

-- 37. تغيير الحجم
local Scale = function(s)
    s = tonumber(s) or 1
    if LP.Character then
        for _, p in ipairs(LP.Character:GetChildren()) do
            if p:IsA("BasePart") then
                p.Size = p.Size * s
            end
        end
        notify("📏 الحجم: " .. s)
    end
end
local ScaleSmall = function() Scale(0.5) end
local ScaleNormal = function() Scale(1) end
local ScaleBig = function() Scale(2) end
local ScaleTiny = function() Scale(0.2) end
local ScaleHuge = function() Scale(3) end

-- 38. نقل إلى لاعب محدد
local TpToSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    if GetRoot(t) and GetRoot(LP) then
        GetRoot(LP).CFrame = GetRoot(t).CFrame * CFrame.new(0,3,0)
        notify("📍 نقلت إلى " .. t.Name)
    end
end

-- 39. جلب لاعب محدد
local BringSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    if GetRoot(t) and GetRoot(LP) then
        GetRoot(t).CFrame = GetRoot(LP).CFrame * CFrame.new(0,3,0)
        notify("🤲 جبت " .. t.Name)
    end
end

-- 40. قتل لاعب محدد
local KillSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    if t.Character and t.Character:FindFirstChild("Humanoid") then
        t.Character.Humanoid.Health = 0
        notify("🔫 قتلت " .. t.Name)
    end
end

-- 41. تجميد لاعب محدد
local FreezeSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    local r = GetRoot(t)
    if r then
        r.Anchored = not r.Anchored
        notify("❄️ " .. t.Name .. (r.Anchored and " متجمد" or " غير متجمد"))
    end
end

-- 42. قتل متكرر للاعب محدد
local LoopKillFunc = function()
    if GENV.KLAUS.Flags.Loop then
        GENV.KLAUS.Flags.Loop = false
        if GENV.KLAUS.LoopC then GENV.KLAUS.LoopC:Disconnect() end
        notify("🔁 قتل متكرر: معطل")
    else
        local t = Sel()
        if t == LP then notify("اختر لاعب غير نفسك") return end
        GENV.KLAUS.Flags.Loop = true
        GENV.KLAUS.LoopC = S.RunService.Heartbeat:Connect(function()
            if t and t.Character and t.Character:FindFirstChild("Humanoid") then
                t.Character.Humanoid.Health = 0
            end
        end)
        notify("🔁 قتل متكرر: استهداف " .. t.Name)
    end
end

-- 43. مشاهدة لاعب محدد
local SpectateSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    if t.Character and t.Character:FindFirstChild("Humanoid") then
        S.Workspace.CurrentCamera.CameraSubject = t.Character.Humanoid
        notify("👀 تشاهد " .. t.Name)
    end
end
local Unspectate = function()
    if LP.Character and GetHum(LP) then
        S.Workspace.CurrentCamera.CameraSubject = GetHum(LP)
        notify("🚫 أوقفت المشاهدة")
    end
end

-- 44. معلومات لاعب محدد
local InfoSel = function()
    local t = Sel()
    local info = string.format("الاسم: %s\nآيدي: %d\nالفريق: %s\nصحة: %d/%d",
        t.Name, t.UserId, t.Team and t.Team.Name or "لا يوجد",
        t.Character and t.Character:FindFirstChild("Humanoid") and math.floor(t.Character.Humanoid.Health) or 0,
        t.Character and t.Character:FindFirstChild("Humanoid") and math.floor(t.Character.Humanoid.MaxHealth) or 100)
    notify("📋 معلومات " .. t.Name, 5)
    print(info) -- للاحتياط
end

-- 45. طرد لاعب محدد
local KickSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    t:Kick("تم طردك بواسطة KLAUS V2")
    notify("👢 طردت " .. t.Name)
end

-- 46. رسالة خاصة للاعب محدد
local WhisperSel = function()
    local t = Sel()
    if t == LP then notify("اختر لاعب غير نفسك") return end
    local chat = S.ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and S.ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest")
    if chat then
        chat:FireServer("/w " .. t.Name .. " أنا كلاوس، تحياتي", Enum.ChatColor.White)
        notify("💬 رسالة إلى " .. t.Name)
    else
        notify("❌ الدردشة مو مدعومة")
    end
end

-- 47. جعل اللاعب المحدد يطير (إذا كان في اللعبة سكربت طيران)
local MakeFlySel = function()
    notify("🪽 الطيران للاعب: غير مضمون, جرب بنفسك")
end

-- 48. جلب جميع اللاعبين إليك
local BringAll = function()
    local my = GetRoot(LP)
    if not my then return end
    for _, pl in ipairs(S.Players:GetPlayers()) do
        if pl ~= LP and GetRoot(pl) then
            GetRoot(pl).CFrame = my.CFrame * CFrame.new(0,3,0)
        end
    end
    notify("🤲 جبت كل اللاعبين")
end

-- 49. قتل جميع اللاعبين
local KillAll = function()
    for _, pl in ipairs(S.Players:GetPlayers()) do
        if pl ~= LP and pl.Character and pl.Character:FindFirstChild("Humanoid") then
            pl.Character.Humanoid.Health = 0
        end
    end
    notify("🔫 قتلت الكل")
end

-- 50. تجميد جميع اللاعبين
local FreezeAll = function()
    for _, pl in ipairs(S.Players:GetPlayers()) do
        if pl ~= LP and GetRoot(pl) then
            GetRoot(pl).Anchored = true
        end
    end
    notify("❄️ جمدت الكل")
end

-- 51. إعادة تعيين جميع الإعدادات
local ResetAll = function()
    GENV.KLAUS.Flags = {
        Fly = false, Noclip = false, InfJump = false,
        Speed = 16, Jump = 50, FlySpeed = 50,
        WaterWalk = false, NoFall = false, AntiSink = false,
        Spin = false, AntiAim = false,
        ESP = false, Box = true, Name = true, Tracer = false,
        Full = false, FOV = 70, Cross = false,
        Grav = 196.2, Time = 12,
        Spam = false, Loop = false, Aim = false,
        Hit = 1,
    }
    SetSpeed(16)
    SetJump(50)
    SetGrav(196.2)
    SetFOV(70)
    if ESP.enabled then ESP_Toggle(); ESP_Toggle() end
    notify("🔄 رجعت كل الإعدادات للوضع الافتراضي")
end

-- 52. إلغاء تحميل السكربت
local Unload = function()
    GUI:Destroy()
    GENV.KLAUS_V2_Loaded = nil
    notify("KLAUS V2: تم إيقافه")
end

-- 53. معلومات السكربت
local About = function()
    notify("KLAUS V2 - الإصدار 2.0\nأكثر من 170 خاصية\nبأشراف R7", 5)
end

-- 54. زر الديسكورد (نسخ الرابط)
local DiscordFunc = function()
    local link = "https://discord.gg/DQksAcaQN4"
    local copied = CopyToClipboard(link)
    if copied then
        notify("✅ تم نسخ رابط الديسكورد! الحين تقدر تشاركه.", 4)
    else
        -- إذا فشلت كل طرق النسخ، نعرض مربع نص
        notify("⚠️ ما قدرت أنسخ تلقائياً، بس الرابط جاهز: " .. link, 6)
    end
end

-- 55. إظهار عدد الخصائص
local FeatureCount = function()
    notify("KLAUS V2 يحتوي على أكثر من 170 خاصية!", 3)
end

-- ================ إنشاء الأزرار ================
local function NewBtn(parent, txt, func)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 170, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(42, 42, 60)
    btn.Text = txt
    btn.TextColor3 = Color3.fromRGB(250, 250, 250)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    btn.Parent = parent
    btn.MouseButton1Click:Connect(func)
    return btn
end

local function Arrange(parent, btns)
    local x, y = 10, 10
    local cols = 3
    for i, b in ipairs(btns) do
        b.Position = UDim2.new(0, x, 0, y)
        x = x + 180
        if i % cols == 0 then
            x = 10
            y = y + 42
        end
    end
    parent.CanvasSize = UDim2.new(0, 0, 0, y + 20)
end

-- تبويب الحركة
local MoveBtns = {
    NewBtn(TabMove, "طيران", FlyFunc),
    NewBtn(TabMove, "نو كليب", NoClipFunc),
    NewBtn(TabMove, "قفز لانهائي", InfJumpFunc),
    NewBtn(TabMove, "سرعة 10", Speed10),
    NewBtn(TabMove, "سرعة 16", Speed16),
    NewBtn(TabMove, "سرعة 30", Speed30),
    NewBtn(TabMove, "سرعة 50", Speed50),
    NewBtn(TabMove, "سرعة 80", Speed80),
    NewBtn(TabMove, "سرعة 100", Speed100),
    NewBtn(TabMove, "سرعة 150", Speed150),
    NewBtn(TabMove, "سرعة 200", Speed200),
    NewBtn(TabMove, "سرعة 300", Speed300),
    NewBtn(TabMove, "سرعة 500", Speed500),
    NewBtn(TabMove, "سرعة 1000", Speed1000),
    NewBtn(TabMove, "قفز 30", Jump30),
    NewBtn(TabMove, "قفز 50", Jump50),
    NewBtn(TabMove, "قفز 80", Jump80),
    NewBtn(TabMove, "قفز 100", Jump100),
    NewBtn(TabMove, "قفز 150", Jump150),
    NewBtn(TabMove, "قفز 200", Jump200),
    NewBtn(TabMove, "قفز 300", Jump300),
    NewBtn(TabMove, "قفز 500", Jump500),
    NewBtn(TabMove, "قفز 1000", Jump1000),
    NewBtn(TabMove, "مشي على الماء", WaterWalkFunc),
    NewBtn(TabMove, "بلا ضرر سقوط", NoFallFunc),
    NewBtn(TabMove, "مانع الغرق", AntiSinkFunc),
    NewBtn(TabMove, "سبين بوت", SpinFunc),
    NewBtn(TabMove, "تشويش", AntiAimFunc),
    NewBtn(TabMove, "وضع سريع", QuickFunc),
    NewBtn(TabMove, "وضع بطيء", SlowFunc),
    NewBtn(TabMove, "سرعة طيران +", FlySpeedUp),
    NewBtn(TabMove, "سرعة طيران -", FlySpeedDown),
    NewBtn(TabMove, "سرعة طيران 30", FlySpd30),
    NewBtn(TabMove, "سرعة طيران 50", FlySpeedReset),
    NewBtn(TabMove, "سرعة طيران 60", FlySpd60),
    NewBtn(TabMove, "سرعة طيران 100", FlySpd100),
    NewBtn(TabMove, "سرعة طيران 150", FlySpd150),
}
Arrange(TabMove, MoveBtns)

-- تبويب البصر
local VisBtns = {
    NewBtn(TabVisual, "إي إس بي", ESPFunc),
    NewBtn(TabVisual, "صناديق", BoxFunc),
    NewBtn(TabVisual, "أسماء", NameFunc),
    NewBtn(TabVisual, "خطوط", TracerFunc),
    NewBtn(TabVisual, "إضاءة كاملة", FullFunc),
    NewBtn(TabVisual, "رؤية ليلية", NightFunc),
    NewBtn(TabVisual, "إعادة ضبط إضاءة", ResetLightFunc),
    NewBtn(TabVisual, "FOV 70", FOV70),
    NewBtn(TabVisual, "FOV 90", FOV90),
    NewBtn(TabVisual, "FOV 110", FOV110),
    NewBtn(TabVisual, "FOV 120", FOV120),
    NewBtn(TabVisual, "FOV 140", FOV140),
    NewBtn(TabVisual, "FOV 160", FOV160),
    NewBtn(TabVisual, "نقطة تصويب", CrossFunc),
    NewBtn(TabVisual, "لون أحمر", CrossRed),
    NewBtn(TabVisual, "لون أخضر", CrossGreen),
    NewBtn(TabVisual, "لون أزرق", CrossBlue),
    NewBtn(TabVisual, "لون أصفر", CrossYellow),
    NewBtn(TabVisual, "لون أبيض", CrossWhite),
    NewBtn(TabVisual, "لون سماوي", CrossCyan),
    NewBtn(TabVisual, "لون وردي", CrossPink),
    NewBtn(TabVisual, "موقعي", ShowPos),
    NewBtn(TabVisual, "سرعتي", ShowSpeed),
    NewBtn(TabVisual, "قفزتي", ShowJump),
    NewBtn(TabVisual, "صحتي", ShowHealth),
}
Arrange(TabVisual, VisBtns)

-- تبويب اللاعبين
local PlayerBtns = {
    NewBtn(TabPlayer, "نقل إليه", TpToSel),
    NewBtn(TabPlayer, "جلب هنا", BringSel),
    NewBtn(TabPlayer, "قتل", KillSel),
    NewBtn(TabPlayer, "تجميد/فك", FreezeSel),
    NewBtn(TabPlayer, "قتل متكرر", LoopKillFunc),
    NewBtn(TabPlayer, "مشاهدة", SpectateSel),
    NewBtn(TabPlayer, "إيقاف مشاهدة", Unspectate),
    NewBtn(TabPlayer, "معلومات", InfoSel),
    NewBtn(TabPlayer, "طرد", KickSel),
    NewBtn(TabPlayer, "رسالة خاصة", WhisperSel),
    NewBtn(TabPlayer, "اجعله يطير", MakeFlySel),
    NewBtn(TabPlayer, "جلب الكل", BringAll),
    NewBtn(TabPlayer, "قتل الكل", KillAll),
    NewBtn(TabPlayer, "تجميد الكل", FreezeAll),
}
Arrange(TabPlayer, PlayerBtns)

-- تبويب العالم
local WorldBtns = {
    NewBtn(TabWorld, "جاذبية 0", Grav0),
    NewBtn(TabWorld, "جاذبية 50", Grav50),
    NewBtn(TabWorld, "جاذبية 100", Grav100),
    NewBtn(TabWorld, "جاذبية 196", Grav196),
    NewBtn(TabWorld, "جاذبية 300", Grav300),
    NewBtn(TabWorld, "جاذبية 500", Grav500),
    NewBtn(TabWorld, "وقت 0", Time0),
    NewBtn(TabWorld, "وقت 6", Time6),
    NewBtn(TabWorld, "وقت 12", Time12),
    NewBtn(TabWorld, "وقت 18", Time18),
    NewBtn(TabWorld, "وقت 24", Time24),
    NewBtn(TabWorld, "كل الأدوات", GiveAllTools),
    NewBtn(TabWorld, "مضاعفة الأدوات", DupeTools),
    NewBtn(TabWorld, "حذف أدواتي", ClearTools),
    NewBtn(TabWorld, "حذف قريب 10", Delete10),
    NewBtn(TabWorld, "حذف قريب 20", Delete20),
    NewBtn(TabWorld, "حذف قريب 50", Delete50),
    NewBtn(TabWorld, "حذف قريب 100", Delete100),
    NewBtn(TabWorld, "أقرب لاعب", TpNearest),
    NewBtn(TabWorld, "إعادة انضمام", Rejoin),
    NewBtn(TabWorld, "سيرفر هوپ", ServerHop),
    NewBtn(TabWorld, "تجميد العالم", FreezeWorld),
    NewBtn(TabWorld, "إذابة العالم", UnfreezeWorld),
    NewBtn(TabWorld, "انفجار", Explode),
    NewBtn(TabWorld, "انفجار كبير", BigExplode),
}
Arrange(TabWorld, WorldBtns)

-- تبويب المتنوعات (فيه زر الديسكورد)
local MiscBtns = {
    NewBtn(TabMisc, "ديسكورد", DiscordFunc),  -- الزر الجديد
    NewBtn(TabMisc, "عدد الخصائص", FeatureCount),
    NewBtn(TabMisc, "سبام", SpamFunc),
    NewBtn(TabMisc, "إيقاف سبام", SpamStop),
    NewBtn(TabMisc, "سبام مخصص", SpamCustom),
    NewBtn(TabMisc, "مسح الدردشة", ClearChat),
    NewBtn(TabMisc, "إيم بوت", AimFunc),
    NewBtn(TabMisc, "هيت بوكس ×2", Hitbox2),
    NewBtn(TabMisc, "هيت بوكس ×3", Hitbox3),
    NewBtn(TabMisc, "هيت بوكس ×5", Hitbox5),
    NewBtn(TabMisc, "هيت بوكس ×10", Hitbox10),
    NewBtn(TabMisc, "إعادة ضبط هيت بوكس", HitboxReset),
    NewBtn(TabMisc, "جود مود", GodMode),
    NewBtn(TabMisc, "إلغاء جود مود", GodModeOff),
    NewBtn(TabMisc, "اختفاء", Invis),
    NewBtn(TabMisc, "حجم صغير", ScaleSmall),
    NewBtn(TabMisc, "حجم طبيعي", ScaleNormal),
    NewBtn(TabMisc, "حجم كبير", ScaleBig),
    NewBtn(TabMisc, "حجم صغير جداً", ScaleTiny),
    NewBtn(TabMisc, "حجم ضخم", ScaleHuge),
}
Arrange(TabMisc, MiscBtns)

-- تبويب الإعدادات
local SetBtns = {
    NewBtn(TabSet, "إعادة ضبط الكل", ResetAll),
    NewBtn(TabSet, "إخفاء القائمة (F4)", function() Main.Visible = false; notify("القائمة اختفت, F4 تظهرها") end),
    NewBtn(TabSet, "إيقاف السكربت", Unload),
    NewBtn(TabSet, "معلومات", About),
}
Arrange(TabSet, SetBtns)

-- ================ اختصارات لوحة المفاتيح ================
S.UserInput.InputBegan:Connect(function(inp, gpe)
    if gpe then return end
    if inp.KeyCode == Enum.KeyCode.F4 then
        Main.Visible = not Main.Visible
        notify(Main.Visible and "القائمة ظهرت" or "القائمة اختفت")
    elseif inp.KeyCode == Enum.KeyCode.F5 then
        FlyFunc()
    elseif inp.KeyCode == Enum.KeyCode.F6 then
        NoClipFunc()
    elseif inp.KeyCode == Enum.KeyCode.F7 then
        InfJumpFunc()
    end
end)

-- ================ إشعار التحميل ================
notify("KLAUS V2 جاهز! أكثر من 170 خاصية. F4 للقائمة", 5)
print("✅ KLAUS V2 loaded (170+ features) - تم التحميل بنجاح")

-- نهاية السكربت