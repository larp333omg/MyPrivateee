--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]
--
local v0 = game:GetService("Players");
local v1 = game:GetService("TweenService");
local v2 = game:GetService("UserInputService");
local v3 = game:GetService("RunService");
local v4 = v0.LocalPlayer;
local v5 = v4:WaitForChild("PlayerGui");
local v6 = true;
local v7 = {};
local function v8(v145, v146)
    local v148;
    v148 = v145:Connect(function(...)
        if v6 then
            return v146(...);
        end
    end);
    table.insert(v7, v148);
    return v148;
end
local v9 = {ToggleKey = Enum.KeyCode.RightShift, DebugKey = Enum.KeyCode.RightControl, Blur = 16, Indicator = true, Notifications = true, Sounds = true, Key = {Keys = {"8302"}, Remember = true, File = "rweesne_key.txt"}, ESP = {Enabled = false, Players = true, Police = true, Criminals = true, Box = true, Fill = true, Health = true, Names = true, Distance = true, Glow = true, Color = Color3.fromRGB(255, 255, 255), PoliceColor = Color3.fromRGB(60, 140, 255), CriminalColor = Color3.fromRGB(255, 60, 60), MaxDistance = 1500}, Aim = {Enabled = false, Silent = false, HoldInput = Enum.UserInputType.MouseButton2, Fov = 180, ShowFov = true, Smoothness = 70, MaxDistance = 500, VisibleCheck = true, Part = "Head", Prediction = false, PredictionTime = 100, Police = true, Criminals = true, Peaceful = false, HighlightTarget = true, TargetColor = Color3.fromRGB(255, 215, 90)}, Rage = {Spin = false, SpinSpeed = 720, Trigger = false, TriggerDelay = 60, TriggerRadius = 28}, Alerts = {Police = true, Criminals = true, Distance = 150}, Police = {Keywords = {"police", "cop", "swat"}, Tag = "Police"}, Criminal = {Keywords = {"criminal", "prisoner", "inmate", "robber", "thief", "outlaw"}, Tag = "Criminal", Flags = {"IsCriminal", "Criminal", "Wanted", "WantedLevel", "Bounty"}}, SafeZone = {Keywords = {"safezone", "safe zone", "safe_zone", "peacezone", "peace zone", "greenzone"}, Tag = "SafeZone", Flags = {"InSafeZone", "SafeZone", "InPeaceZone", "Peaceful"}, VerticalPadding = 8}, UseNameColor = true, RoleAttributes = {"Role", "Team", "Job", "Status"}, DefaultRole = "Peaceful"};
local v10 = {Dark = {Background = Color3.fromRGB(18, 18, 22), Sidebar = Color3.fromRGB(23, 23, 28), Element = Color3.fromRGB(30, 30, 36), Stroke = Color3.fromRGB(45, 45, 54), Text = Color3.fromRGB(235, 235, 240), SubText = Color3.fromRGB(140, 140, 152), Accent = Color3.fromRGB(110, 170, 255), Off = Color3.fromRGB(55, 55, 64), BgAlpha = 0, SidebarAlpha = 0.3, ElementAlpha = 0, Blur = 16}, AMOLED = {Background = Color3.fromRGB(0, 0, 0), Sidebar = Color3.fromRGB(6, 6, 8), Element = Color3.fromRGB(15, 15, 18), Stroke = Color3.fromRGB(36, 36, 42), Text = Color3.fromRGB(240, 240, 245), SubText = Color3.fromRGB(130, 130, 142), Accent = Color3.fromRGB(110, 170, 255), Off = Color3.fromRGB(42, 42, 48), BgAlpha = 0, SidebarAlpha = 0.2, ElementAlpha = 0, Blur = 16}, Glass = {Background = Color3.fromRGB(24, 32, 46), Sidebar = Color3.fromRGB(34, 44, 62), Element = Color3.fromRGB(52, 66, 90), Stroke = Color3.fromRGB(170, 195, 230), Text = Color3.fromRGB(245, 248, 255), SubText = Color3.fromRGB(175, 190, 215), Accent = Color3.fromRGB(130, 205, 255), Off = Color3.fromRGB(90, 106, 136), BgAlpha = 0.45, SidebarAlpha = 0.62, ElementAlpha = 0.55, Blur = 30}, Midnight = {Background = Color3.fromRGB(12, 15, 26), Sidebar = Color3.fromRGB(16, 20, 34), Element = Color3.fromRGB(22, 27, 44), Stroke = Color3.fromRGB(38, 46, 72), Text = Color3.fromRGB(225, 232, 250), SubText = Color3.fromRGB(125, 138, 170), Accent = Color3.fromRGB(120, 140, 255), Off = Color3.fromRGB(46, 54, 84), BgAlpha = 0, SidebarAlpha = 0.3, ElementAlpha = 0, Blur = 16}, Violet = {Background = Color3.fromRGB(18, 14, 26), Sidebar = Color3.fromRGB(23, 18, 34), Element = Color3.fromRGB(31, 25, 45), Stroke = Color3.fromRGB(52, 42, 76), Text = Color3.fromRGB(240, 232, 250), SubText = Color3.fromRGB(150, 136, 172), Accent = Color3.fromRGB(176, 120, 255), Off = Color3.fromRGB(58, 48, 84), BgAlpha = 0, SidebarAlpha = 0.3, ElementAlpha = 0, Blur = 16}};
local v11 = {"Violet", "Dark", "AMOLED", "Glass", "Midnight"};
local v12 = "Violet";
local v13 = {};
for v149, v150 in pairs(v10 [v12]) do
    v13 [v149] = v150;
end
local v14 = Enum.Font.GothamMedium;
local v15 = Enum.Font.GothamBold;
local v16 = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local v17 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local function v18(v152, v153, v154)
    local v155 = v1:Create(v152, v153, v154);
    v155:Play();
    return v155;
end
local function v19(v156, v157, v158)
    local v160;
    v160 = Instance.new(v156);
    for v881, v882 in pairs(v157 or {}) do
        v160 [v881] = v882;
    end
    for v878, v879 in ipairs(v158 or {}) do
        v879.Parent = v160;
    end
    return v160;
end
local function v20(v161)
    return v19("UICorner", {CornerRadius = UDim.new(0, v161)});
end
local function v21(v162, v163, v164)
    return v19("UIStroke", {Color = v162, Thickness = v163 or 1, Transparency = v164 or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border});
end
local v22 = "https://t.me/+l4cBhm51XLphYzUy";
local v23 = Color3.fromRGB(42, 171, 238);
local function v24(v165, v166, v167, v168)
    local v170;
    local v171;
    local v172;
    local v173;
    local v174;
    v170 = v168 or 1;
    v171 = v21(v13.Stroke, 1, 0.3);
    v172 = v19("TextButton", {Name = "Telegram", AnchorPoint = v166, Position = v167, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = v13.Element, BorderSizePixel = 0, AutoButtonColor = false, Text = "", ZIndex = v170, Parent = v165}, {v20(8), v171, v19("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12)}), v19("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 8)})});
    v19("Frame", {Size = UDim2.fromOffset(8, 8), BackgroundColor3 = v23, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = v170 + 1, Parent = v172}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
    v173 = v19("TextLabel", {Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = v15, TextSize = 12, Text = "Telegram", TextColor3 = v13.Text, LayoutOrder = 2, ZIndex = v170 + 1, Parent = v172});
    v8(v172.MouseEnter, function()
        v18(v172, v17, {BackgroundColor3 = v13.Element:Lerp(Color3.new(1, 1, 1), 0.05)});
        v18(v171, v17, {Color = v23, Transparency = 0.2});
    end);
    v8(v172.MouseLeave, function()
        v18(v172, v17, {BackgroundColor3 = v13.Element});
        v18(v171, v17, {Color = v13.Stroke, Transparency = 0.3});
    end);
    v174 = 0;
    v8(v172.MouseButton1Click, function()
        local v884 = ((typeof(setclipboard) == "function") and setclipboard) or((typeof(toclipboard) == "function") and toclipboard);
        local v885 = false;
        if v884 then
            v885 = pcall(v884, v22);
        end
        if not v885 then
            print("[rweesne] Telegram: " .. v22);
        end
        v174 += 1 local v886 = v174;
        v173.Text = (v885 and "Link copied!") or "Link in Output";
        task.delay(1.8, function()
            if((v174 == v886) and v173.Parent) then
                v173.Text = "Telegram";
            end
