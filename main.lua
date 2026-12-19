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
local v9 = {ToggleKey = Enum.KeyCode.RightShift, DebugKey = Enum.KeyCode.RightControl, Blur = 16, Indicator = true, Notifications = true, Sounds = true, Key = {Keys = {"8302"}, Remember = true, File = "rweesne_key.txt"}, ESP = {Enabled = false, Players = true, Police = true, Criminals = true, Box = true, Fill = true, Health = true, Names = true, Distance = true, Glow = true, Color = Color3.fromRGB(255, 255, 255), PoliceColor = Color3.fromRGB(60, 140, 255), CriminalColor = Color3.fromRGB(255, 60, 60), MaxDistance = 1500}, Aim = {Enabled = false, HoldInput = Enum.UserInputType.MouseButton2, Fov = 180, ShowFov = true, Smoothness = 70, MaxDistance = 500, VisibleCheck = true, Part = "Head", Prediction = false, PredictionTime = 100, Police = true, Criminals = true, Peaceful = false, HighlightTarget = true, TargetColor = Color3.fromRGB(255, 215, 90)}, Rage = {Spin = false, SpinSpeed = 720, Trigger = false, TriggerDelay = 60, TriggerRadius = 28}, Alerts = {Police = true, Criminals = true, Distance = 150}, Police = {Keywords = {"police", "cop", "swat"}, Tag = "Police"}, Criminal = {Keywords = {"criminal", "prisoner", "inmate", "robber", "thief", "outlaw"}, Tag = "Criminal", Flags = {"IsCriminal", "Criminal", "Wanted", "WantedLevel", "Bounty"}}, SafeZone = {Keywords = {"safezone", "safe zone", "safe_zone", "peacezone", "peace zone", "greenzone"}, Tag = "SafeZone", Flags = {"InSafeZone", "SafeZone", "InPeaceZone", "Peaceful"}, VerticalPadding = 8}, UseNameColor = true, RoleAttributes = {"Role", "Team", "Job", "Status"}, DefaultRole = "Peaceful"};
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
        end);
    end);
    return v172;
end
do
    local function v175(v597)
        return(tostring(v597 or ""):gsub("%s+", ""):lower());
    end
    local function v176(v598)
        v598 = v175(v598);
        if(v598 == "") then
            return false;
        end
        for v946, v947 in ipairs(v9.Key.Keys) do
            if(v598 == v175(v947)) then
                return true;
            end
        end
        return false;
    end
    local function v177()
        if not v9.Key.Remember then
            return nil;
        end
        local v600, v601 = pcall(function()
            if((typeof(isfile) == "function") and(typeof(readfile) == "function") and isfile(v9.Key.File)) then
                return readfile(v9.Key.File);
            end
            return nil;
        end);
        return(v600 and v601) or nil;
    end
    local function v178(v602)
        if(v9.Key.Remember and(typeof(writefile) == "function")) then
            pcall(writefile, v9.Key.File, v175(v602));
        end
    end
    local v179 = v176(v177());
    do
        local v603 = Color3.fromRGB(95, 230, 140);
        local v604 = Color3.fromRGB(255, 95, 105);
        local v605 = UDim2.fromScale(0.5, 0.5);
        local v606, v607 = 268, 188;
        local v608 = v19("ScreenGui", {Name = "rweesneKey", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 300, Parent = v5});
        local v609 = v19("BlurEffect", {Name = "rweesneKeyBlur", Size = 0, Parent = game:GetService("Lighting")});
        v18(v609, v16, {Size = 18});
        local v610 = v21(Color3.new(1, 1, 1), 1.5, 1);
        local v611 = v19("UIGradient", {Rotation = 0, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, v13.Stroke), ColorSequenceKeypoint.new(0.3, v13.Stroke), ColorSequenceKeypoint.new(0.5, v13.Accent), ColorSequenceKeypoint.new(0.7, v13.Stroke), ColorSequenceKeypoint.new(1, v13.Stroke)}), Parent = v610});
        local v612 = v3.Heartbeat:Connect(function(v763)
            v611.Rotation = (v611.Rotation + (v763 * 40)) % 360;
        end);
        local v613 = v19("UIScale", {Scale = 0.9});
        local v614 = v19("CanvasGroup", {Name = "KeyWindow", AnchorPoint = Vector2.new(0.5, 0.5), Position = v605, Size = UDim2.fromOffset(380, (v179 and v607) or v606), BackgroundColor3 = v13.Background, BorderSizePixel = 0, GroupTransparency = 1, Parent = v608}, {v20(12), v610, v613});
        v19("TextLabel", {Position = UDim2.fromOffset(24, 18), Size = UDim2.fromOffset(200, 24), BackgroundTransparency = 1, Font = v15, TextSize = 18, Text = "rweesne", TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v614});
        local v615 = v19("TextLabel", {Position = UDim2.fromOffset(24, 42), Size = UDim2.fromOffset(200, 14), BackgroundTransparency = 1, Font = v14, TextSize = 11, Text = (v179 and "loading") or "key system", TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = v614});
        v24(v614, Vector2.new(1, 0), UDim2.new(1, - 18, 0, 18), 12);
        local v616 = v19("CanvasGroup", {Name = "KeyPage", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = not v179, Parent = v614});
        v19("TextLabel", {Position = UDim2.fromOffset(24, 82), Size = UDim2.new(1, - 48, 0, 20), BackgroundTransparency = 1, Font = v15, TextSize = 15, Text = "Enter your key", TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v616});
        v19("TextLabel", {Position = UDim2.fromOffset(24, 103), Size = UDim2.new(1, - 48, 0, 16), BackgroundTransparency = 1, Font = v14, TextSize = 12, Text = "Get the key in our Telegram channel", TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = v616});
        local v617 = v21(v13.Stroke, 1, 0.3);
        local v618 = v19("Frame", {Position = UDim2.fromOffset(24, 134), Size = UDim2.new(1, - 48, 0, 44), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v616}, {v20(10), v617});
        local v619 = v19("TextBox", {Size = UDim2.new(1, - 24, 1, 0), Position = UDim2.fromOffset(12, 0), BackgroundTransparency = 1, Font = v15, TextSize = 18, Text = "", PlaceholderText = "• • • •", PlaceholderColor3 = v13.SubText, TextColor3 = v13.Text, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Center, Parent = v618});
        local v620 = v19("TextLabel", {Position = UDim2.fromOffset(24, 238), Size = UDim2.new(1, - 48, 0, 18), BackgroundTransparency = 1, Font = v15, TextSize = 12, Text = "", TextColor3 = v13.SubText, Parent = v616});
        local v621 = v13.Accent:Lerp(Color3.new(1, 1, 1), 0.2);
        local v622 = v19("TextButton", {Position = UDim2.fromOffset(24, 190), Size = UDim2.new(1, - 48, 0, 40), BackgroundColor3 = v13.Accent, BorderSizePixel = 0, AutoButtonColor = false, Font = v15, TextSize = 14, Text = "Continue", TextColor3 = v13.Background, Parent = v616}, {v20(10)});
        v622.MouseEnter:Connect(function()
            v18(v622, v17, {BackgroundColor3 = v621});
        end);
        v622.MouseLeave:Connect(function()
            v18(v622, v17, {BackgroundColor3 = v13.Accent});
        end);
        local v623 = false;
        local function v624()
            v18(v617, v17, {Color = (v623 and v13.Accent) or v13.Stroke, Transparency = (v623 and 0) or 0.3});
        end
        v619.Focused:Connect(function()
            v623 = true;
            v624();
        end);
        local v625 = false;
        local v626 = 0;
        local function v627(v766, v767)
            v626 += 1 local v768 = v626;
            v620.Text = v766;
            v620.TextColor3 = v767;
            if(v767 == v604) then
                task.delay(1.4, function()
                    if((v626 == v768) and not v625) then
                        v620.Text = "";
                        v624();
                    end
                end);
            end
        end
        local function v628()
            task.spawn(function()
                local v817;
                v817 = TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
                for v1007, v1008 in ipairs({10, - 10, 7, - 7, 3, 0}) do
                    local v1009 = v18(v614, v817, {Position = UDim2.new(0.5, v1008, 0.5, 0)});
                    v1009.Completed:Wait();
                end
                v614.Position = v605;
            end);
        end
        local function v629()
            if v625 then
                return;
            end
            if v176(v619.Text) then
                v625 = true;
                v178(v619.Text);
                v627("Access granted", v603);
                v18(v617, v17, {Color = v603, Transparency = 0});
            else
                v627("Wrong key", v604);
                v18(v617, v17, {Color = v604, Transparency = 0});
                v628();
            end
        end
        v619.FocusLost:Connect(function(v772)
            v623 = false;
            if v772 then
                v629();
            elseif not v625 then
                v624();
            end
        end);
        v622.MouseButton1Click:Connect(v629);
        local v630 = v19("CanvasGroup", {Name = "LoadPage", Size = UDim2.fromScale(1, 1), Position = (v179 and UDim2.fromOffset(0, 0)) or UDim2.fromOffset(0, 10), BackgroundTransparency = 1, GroupTransparency = (v179 and 0) or 1, Visible = v179, Parent = v614});
        local v631 = v19("TextLabel", {Position = UDim2.fromOffset(24, 84), Size = UDim2.new(1, - 110, 0, 22), BackgroundTransparency = 1, Font = v15, TextSize = 15, Text = "Verifying key", TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v630});
        local v632 = v19("TextLabel", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 24, 0, 84), Size = UDim2.fromOffset(70, 22), BackgroundTransparency = 1, Font = v15, TextSize = 15, Text = "0%", TextColor3 = v13.Accent, TextXAlignment = Enum.TextXAlignment.Right, Parent = v630});
        local v633 = v19("Frame", {Position = UDim2.fromOffset(24, 120), Size = UDim2.new(1, - 48, 0, 8), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v630}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
        local v634 = v19("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = v633}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v19("UIGradient", {Color = ColorSequence.new(v13.Accent, v13.Accent:Lerp(Color3.new(1, 1, 1), 0.35))})});
        local v635 = v19("TextLabel", {Position = UDim2.fromOffset(24, 142), Size = UDim2.new(1, - 48, 0, 16), BackgroundTransparency = 1, Font = v14, TextSize = 12, Text = "", TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = v630});
        local function v636(v774, v775, v776)
            v631.Text = v774;
            v631.TextTransparency = 1;
            v18(v631, v17, {TextTransparency = 0});
            v635.Text = string.format("step %d of %d", v775, v776);
        end
        local function v637(v780)
            local v782;
            local v783;
            v782 = {{"Verifying key", 0.3}, {"Loading ESP", 0.55}, {"Loading aimlock", 0.5}, {"Building menu", 0.55}};
            v783 = 0;
            for v988, v989 in ipairs(v782) do
                local v991;
                local v992;
                local v993;
                v636(v989 [1], v988, # v782);
                v991 = v988 / # v782;
                v992 = v989 [2] * v780;
                v993 = os.clock();
                while true do
                    local v1042 = math.clamp((os.clock() - v993) / v992, 0, 1);
                    local v1043 = v1:GetValue(v1042, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
                    local v1044 = v783 + ((v991 - v783) * v1043);
                    v634.Size = UDim2.fromScale(v1044, 1);
                    v632.Text = string.format("%d%%", math.floor((v1044 * 100) + 0.5));
                    if(v1042 >= 1) then
                        break;
                    end
                    v3.Heartbeat:Wait();
                end
                v783 = v991;
            end
            v631.Text = "Ready";
            v635.Text = "all set";
            task.wait(0.3);
        end
        v614.Visible = true;
        v18(v614, v16, {GroupTransparency = 0});
        v18(v610, v16, {Transparency = 0});
        v18(v613, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1});
        if not v179 then
            repeat
                task.wait(0.05);
            until v625 task.wait(0.4);
            v18(v616, v17, {GroupTransparency = 1});
            task.wait(0.2);
            v616.Visible = false;
            v615.Text = "loading";
            v630.Visible = true;
            v18(v614, v16, {Size = UDim2.fromOffset(380, v607)});
            v18(v630, v16, {GroupTransparency = 0, Position = UDim2.fromOffset(0, 0)});
            task.wait(0.25);
            v637(1);
        else
            task.wait(0.35);
            v637(0.55);
        end
        v18(v614, v17, {GroupTransparency = 1});
        v18(v610, v17, {Transparency = 1});
        v18(v613, v17, {Scale = 0.94});
        v18(v609, v17, {Size = 0});
        task.wait(0.3);
        v612:Disconnect();
        v608:Destroy();
        v609:Destroy();
    end
end
local v25 = game:GetService("CollectionService");
local v26 = v19("ScreenGui", {Name = "RobRunESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Parent = v5});
local v27 = v19("CanvasGroup", {Name = "Layer", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false, Parent = v26});
local v28 = setmetatable({}, {__mode = "k"});
local function v29(v180)
    local v181 = v19("Highlight", {Adornee = v180, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, FillTransparency = 1, OutlineTransparency = 1, Enabled = false, Parent = v180});
    v28 [v181] = true;
    return v181;
end
local v30 = {};
local v31;
local v32 = 0;
local v33 = Color3.new(1, 1, 1);
local v34 = Color3.fromRGB(215, 215, 225);
local v35 = Color3.fromRGB(255, 75, 85);
local v36 = Color3.fromRGB(255, 205, 90);
local v37 = Color3.fromRGB(95, 230, 140);
local function v38(v183)
    if(v183 > 0.5) then
        return v36:Lerp(v37, (v183 - 0.5) * 2);
    end
    return v35:Lerp(v36, v183 * 2);
end
local function v39(v185, v186)
    v185 = string.lower(v185);
    for v639, v640 in ipairs(v186 or v9.Police.Keywords) do
        if string.find(v185, v640, 1, true) then
            return true;
        end
    end
    return false;
end
local function v40(v187)
    if not v187 then
        return nil;
    end
    for v888, v889 in ipairs(v9.RoleAttributes) do
        local v890 = v187:GetAttribute(v889);
        if(type(v890) == "string") then
            if v39(v890, v9.Police.Keywords) then
                return "Police";
            end
            if v39(v890, v9.Criminal.Keywords) then
                return "Criminal";
            end
        end
    end
    return nil;
end
local function v41(v189, v190)
    if(v25:HasTag(v189, v9.Police.Tag) or v189:GetAttribute("IsPolice")) then
        return true;
    end
    if((v40(v189) == "Police") or(v40(v190) == "Police")) then
        return true;
    end
    if v190 then
        if v190:GetAttribute("IsPolice") then
            return true;
        end
        return(v190.Team ~= nil) and v39(v190.Team.Name);
    end
    local v191 = v189;
    while v191 and(v191 ~= workspace) do
        if v39(v191.Name) then
            return true;
        end
        v191 = v191.Parent;
    end
    return false;
end
local function v42(v192)
    if(v192 == true) then
        return true;
    end
    if(type(v192) == "number") then
        return v192 > 0;
    end
    if(type(v192) == "string") then
        local v951;
        v951 = string.lower(v192);
        return(v951 ~= "") and(v951 ~= "false") and(v951 ~= "0") and(v951 ~= "none");
    end
    return false;
end
local function v43(v194, v195)
    if not v194 then
        return false;
    end
    for v891, v892 in ipairs(v195) do
        if v42(v194:GetAttribute(v892)) then
            return true;
        end
    end
    return false;
end
local function v44(v197, v198)
    if not v197 then
        return false;
    end
    local v199 = v197:FindFirstChild("leaderstats");
    for v642, v643 in ipairs(v198) do
        local v644 = (v199 and v199:FindFirstChild(v643)) or v197:FindFirstChild(v643);
        if(v644 and v644:IsA("ValueBase") and v42(v644.Value)) then
            return true;
        end
    end
    return false;
end
local function v45(v200, v201, v202)
    return v43(v200, v202) or v43(v201, v202) or v44(v201, v202);
end
local function v46(v203, v204)
    if v25:HasTag(v203, v9.Criminal.Tag) then
        return true;
    end
    if((v40(v203) == "Criminal") or(v40(v204) == "Criminal")) then
        return true;
    end
    if v45(v203, v204, v9.Criminal.Flags) then
        return true;
    end
    return(v204 ~= nil) and(v204.Team ~= nil) and v39(v204.Team.Name, v9.Criminal.Keywords);
end
local v47 = {};
local function v48(v206)
    if v206:IsA("BasePart") then
        v47 [v206] = true;
        return;
    end
    for v645, v646 in ipairs(v206:GetDescendants()) do
        if v646:IsA("BasePart") then
            v47 [v646] = true;
        end
    end
end
local function v49(v207)
    if v207:IsA("BasePart") then
        local v787;
        v787 = v207;
        while v787 and(v787 ~= workspace) do
            if v39(v787.Name, v9.SafeZone.Keywords) then
                v47 [v207] = true;
                return;
            end
            v787 = v787.Parent;
        end
    elseif v39(v207.Name, v9.SafeZone.Keywords) then
        v48(v207);
    end
end
task.spawn(function()
    local v208 = 0;
    for v647, v648 in ipairs(workspace:GetDescendants()) do
        v49(v648);
        v208 += 1 if((v208 % 3000) == 0) then
            task.wait();
        end
    end
    for v649, v650 in ipairs(v25:GetTagged(v9.SafeZone.Tag)) do
        v48(v650);
    end
end);
v8(workspace.DescendantAdded, v49);
v8(v25:GetInstanceAddedSignal(v9.SafeZone.Tag), v48);
local function v50(v209)
    local v211;
    v211 = v9.SafeZone.VerticalPadding;
    for v893 in pairs(v47) do
        if v893.Parent then
            local v997;
            local v998;
            v997 = v893.CFrame:PointToObjectSpace(v209);
            v998 = v893.Size * 0.5;
            if((math.abs(v997.X) <= v998.X) and(math.abs(v997.Z) <= v998.Z) and(math.abs(v997.Y) <= (v998.Y + v211))) then
                return true;
            end
        else
            v47 [v893] = nil;
        end
    end
    return false;
end
local function v51(v212, v213, v214)
    if v45(v212, v213, v9.SafeZone.Flags) then
        return true;
    end
    return(v214 ~= nil) and v50(v214.Position);
end
local v52 = setmetatable({}, {__mode = "k"});
local function v53(v216, v217)
    local v219;
    local v220;
    local v221;
    local v222;
    local v223;
    local v224;
    v219 = v52 [v216];
    if(v219 and v219:IsDescendantOf(v216)) then
        return v219;
    end
    v220, v221 = nil;
    v222 = v217 and string.lower(v217.Name);
    v223 = v217 and string.lower(v217.DisplayName);
    for v894, v895 in ipairs(v216:GetDescendants()) do
        if(v895:IsA("TextLabel") and v895:FindFirstAncestorWhichIsA("BillboardGui")) then
            local v1000 = string.lower(v895.Text);
            if(v1000 ~= "") then
                v221 = v221 or v895;
                if(not v217 or string.find(v1000, v222, 1, true) or string.find(v1000, v223, 1, true)) then
                    v220 = v895;
                    break;
                end
            end
        end
    end
    v224 = v220 or v221;
    v52 [v216] = v224;
    return v224;
end
local function v54(v225)
    local v227;
    local v228;
    local v229;
    v227, v228, v229 = v225:ToHSV();
    if((v228 < 0.25) and(v229 > 0.6)) then
        return "Peaceful";
    end
    if((v228 >= 0.4) and(v229 >= 0.4)) then
        if((v227 <= 0.05) or(v227 >= 0.94)) then
            return "Criminal";
        end
        if((v227 >= 0.5) and(v227 <= 0.75)) then
            return "Police";
        end
    end
    return nil;
end
local function v55(v230, v231)
    local v232 = v53(v230, v231);
    if v232 then
        local v789;
        v789 = v54(v232.TextColor3);
        if v789 then
            return v789;
        end
    end
    if(v231 and v231.Team and not v231.Neutral) then
        return v54(v231.TeamColor.Color);
    end
    return nil;
end
local function v56(v233, v234, v235)
    if v9.UseNameColor then
        local v954 = v55(v233, v234);
        if v954 then
            return v954;
        end
    end
    if v41(v233, v234) then
        return "Police";
    end
    if v51(v233, v234, v235) then
        return "Peaceful";
    end
    if v46(v233, v234) then
        return "Criminal";
    end
    return v9.DefaultRole;
end
local function v57(v237, v238)
    if not v237 then
        return;
    end
    for v896, v897 in ipairs(v237:GetChildren()) do
        if v897:IsA("ValueBase") then
            table.insert(v238, v897.Name .. "=" .. tostring(v897.Value));
        end
    end
end
local function v58(v240)
    if not v240 then
        return "-";
    end
    local v241 = {};
    for v651, v652 in pairs(v240:GetAttributes()) do
        table.insert(v241, v651 .. "=" .. tostring(v652));
    end
    return((# v241 > 0) and table.concat(v241, ", ")) or "-";
end
local function v59(v242, v243, v244)
    local v246;
    local v247;
    local v242;
    v246 = v244 and v244:FindFirstChild("HumanoidRootPart");
    v247 = {};
    if v243 then
        v57(v243:FindFirstChild("leaderstats"), v247);
        v57(v243, v247);
    end
    print(string.format("[%s] team=%s | role=%s | safezone=%s", v242, (v243 and v243.Team and v243.Team.Name) or "-", (v246 and v56(v244, v243, v246)) or "?", tostring((v246 ~= nil) and v51(v244, v243, v246))));
    v242 = v244 and v53(v244, v243);
    if v242 then
        local v955 = v242.TextColor3;
        print(string.format("    nametag: %s | color=%d,%d,%d -> %s", v242:GetFullName(), math.floor((v955.R * 255) + 0.5), math.floor((v955.G * 255) + 0.5), math.floor((v955.B * 255) + 0.5), tostring(v54(v955))));
    else
        print("    nametag: не найден (ник над головой не TextLabel внутри BillboardGui персонажа)");
    end
    print("    player attrs:    " .. v58(v243));
    print("    character attrs: " .. v58(v244));
    print("    values:          " .. (((# v247 > 0) and table.concat(v247, ", ")) or "-"));
end
local function v60()
    local v249;
    v249 = 0;
    for v898 in pairs(v47) do
        v249 += 1
    end
    print("====== rweesne: роли ======  (частей мирной зоны найдено: " .. v249 .. ")");
    v59("Я: " .. v4.Name, v4, v4.Character);
    for v899, v900 in ipairs(v0:GetPlayers()) do
        if(v900 ~= v4) then
            v59(v900.Name, v900, v900.Character);
        end
    end
end
local function v61(v250)
    local v251 = v30 [v250];
    if not v251 then
        return;
    end
    v30 [v250] = nil;
    v251.Holder:Destroy();
    v251.Glow:Destroy();
end
local function v62(v253, v254)
    if(not v6 or v30 [v253] or(v253 == v4.Character)) then
        return;
    end
    local v255 = v253:FindFirstChildOfClass("Humanoid") or v253:WaitForChild("Humanoid", 5);
    local v256 = v253:FindFirstChild("HumanoidRootPart") or v253:WaitForChild("HumanoidRootPart", 5);
    if(not v6 or not v255 or not v256 or v30 [v253]) then
        return;
    end
    local v257 = v19("Frame", {Name = v253.Name, BackgroundTransparency = 1, Visible = false, Parent = v27});
    local v258 = v19("Frame", {Name = "Outline", Position = UDim2.fromOffset(- 1, - 1), Size = UDim2.new(1, 2, 1, 2), BackgroundTransparency = 1, ZIndex = 1, Parent = v257}, {v20(7), v21(Color3.new(0, 0, 0), 3, 0.55)});
    local v259 = v21(v33, 1.5, 0);
    local v260 = v19("Frame", {Name = "Box", Size = UDim2.fromScale(1, 1), BackgroundColor3 = v33, BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 2, Parent = v257}, {v20(6), v259});
    local v261 = v19("Frame", {Name = "Fill", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1, 1), BackgroundColor3 = v37, BorderSizePixel = 0, ZIndex = 3}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
    local v262 = v19("Frame", {Name = "HP", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(0, - 7, 0, 0), Size = UDim2.new(0, 5, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = 2, Parent = v257}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v19("UIPadding", {PaddingTop = UDim.new(0, 1), PaddingBottom = UDim.new(0, 1), PaddingLeft = UDim.new(0, 1), PaddingRight = UDim.new(0, 1)}), v261});
    local v263 = v19("TextLabel", {Name = "Name", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, - 6), Size = UDim2.fromOffset(220, 16), BackgroundTransparency = 1, Font = v15, TextSize = 13, Text = "", TextColor3 = v33, TextStrokeTransparency = 0.5, ZIndex = 3, Parent = v257});
    local v264 = v19("TextLabel", {Name = "Dist", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 5), Size = UDim2.fromOffset(220, 14), BackgroundTransparency = 1, Font = v14, TextSize = 12, Text = "", TextColor3 = v34, TextStrokeTransparency = 0.6, ZIndex = 3, Parent = v257});
    local v265 = v19("TextLabel", {Name = "Tag", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 19), Size = UDim2.fromOffset(220, 14), BackgroundTransparency = 1, Font = v15, TextSize = 11, Text = "", TextColor3 = v33, TextStrokeTransparency = 0.6, Visible = false, ZIndex = 3, Parent = v257});
    local v266 = v29(v253);
    v30 [v253] = {Model = v253, Player = v254, DisplayName = (v254 and v254.DisplayName) or v253.Name, Humanoid = v255, Root = v256, Holder = v257, Outline = v258, Box = v260, BoxStroke = v259, HpTrack = v262, HpFill = v261, Name = v263, Dist = v264, Tag = v265, Glow = v266, HP = math.clamp(v255.Health / math.max(v255.MaxHealth, 1), 0, 1), Role = v56(v253, v254, v256), NextCheck = 0, LastText = ""};
end
local function v63(v268)
    if(v268 == v4) then
        return;
    end
    local function v269(v653)
        task.spawn(v62, v653, v268);
    end
    v8(v268.CharacterAdded, v269);
    v8(v268.CharacterRemoving, v61);
    if v268.Character then
        v269(v268.Character);
    end
end
for v270, v271 in ipairs(v0:GetPlayers()) do
    v63(v271);
end
v8(v0.PlayerAdded, v63);
v8(v0.PlayerRemoving, function(v272)
    if v272.Character then
        v61(v272.Character);
    end
end);
local function v64(v273)
    local v275;
    if not v273:IsA("Humanoid") then
        return;
    end
    v275 = v273.Parent;
    if(not v275 or not v275:IsA("Model") or v0:GetPlayerFromCharacter(v275)) then
        return;
    end
    if v41(v275, nil) then
        task.spawn(v62, v275, nil);
    end
end
for v276, v277 in ipairs(workspace:GetDescendants()) do
    v64(v277);
end
v8(workspace.DescendantAdded, v64);
local function v65(v278)
    if(v278:IsA("Model") and not v0:GetPlayerFromCharacter(v278)) then
        task.spawn(v62, v278, nil);
    end
end
for v279, v280 in ipairs(v25:GetTagged(v9.Police.Tag)) do
    v65(v280);
end
v8(v25:GetInstanceAddedSignal(v9.Police.Tag), v65);
v8(v3.RenderStepped, function(v281)
    local v282 = v9.ESP;
    local v283 = (v282.Enabled and 1) or 0;
    v32 += ((v283 - v32) * math.min(v281 * 10, 1)) if(math.abs(v283 - v32) < 0.005) then
        v32 = v283;
    end
    local v284 = v32 > 0;
    v27.Visible = v284;
    v27.GroupTransparency = 1 - v32;
    local v287 = workspace.CurrentCamera;
    if not v287 then
        return;
    end
    local v288 = v4.Character and v4.Character:FindFirstChild("HumanoidRootPart");
    local v289 = (v288 and v288.Position) or v287.CFrame.Position;
    local v290 = os.clock();
    for v654, v655 in pairs(v30) do
        if(not v654:IsDescendantOf(workspace) or not v655.Root:IsDescendantOf(v654)) then
            v61(v654);
            continue;
        end
        if not v655.Glow.Parent then
            v655.Glow = v29(v654);
        end
        if(v290 >= v655.NextCheck) then
            v655.NextCheck = v290 + 0.3;
            v655.Role = v56(v654, v655.Player, v655.Root);
        end
        local v656 = v655.Role;
        local v657;
        if(v656 == "Police") then
            v657 = v282.Police;
        elseif(v656 == "Criminal") then
            v657 = v282.Criminals and(v655.Player ~= nil);
        else
            v657 = (v655.Player ~= nil) and v282.Players;
        end
        local v658 = v655.Humanoid;
        local v659 = v284 and v657 and(v658.Health > 0);
        local v660 = v655.Root.Position;
        local v661 = (v289 - v660).Magnitude;
        local v662, v663, v664, v665;
        if v659 then
            if(v661 > v282.MaxDistance) then
                v659 = false;
            else
                local v957;
                local v958;
                local v959;
                v957 = v654:GetScale();
                v958 = v287:WorldToViewportPoint(v660 + Vector3.new(0, 3 * v957, 0));
                v959 = v287:WorldToViewportPoint(v660 - Vector3.new(0, 3.2 * v957, 0));
                if((v958.Z <= 0) or(v959.Z <= 0)) then
                    v659 = false;
                else
                    v665 = v959.Y - v958.Y;
                    if(v665 < 4) then
                        v659 = false;
                    else
                        v664 = v665 * 0.55;
                        v662 = ((v958.X + v959.X) / 2) - (v664 / 2);
                        v663 = v958.Y;
                    end
                end
            end
        end
        v655.Holder.Visible = v659;
        if v659 then
            local v830;
            if(v656 == "Police") then
                v830 = v282.PoliceColor;
            elseif(v656 == "Criminal") then
                v830 = v282.CriminalColor;
            else
                v830 = v282.Color;
            end
            local v831 = v9.Aim.Enabled and v9.Aim.HighlightTarget and(v31 == v655);
            if v831 then
                v830 = v9.Aim.TargetColor;
            end
            v655.Holder.Position = UDim2.fromOffset(v662, v663);
            v655.Holder.Size = UDim2.fromOffset(v664, v665);
            v655.Box.Visible = v282.Box;
            v655.Outline.Visible = v282.Box;
            v655.BoxStroke.Color = v830;
            v655.BoxStroke.Thickness = (v831 and 2.2) or 1.5;
            v655.Box.BackgroundColor3 = v830;
            v655.Box.BackgroundTransparency = (v282.Fill and((v831 and 0.76) or 0.88)) or 1;
            v655.HpTrack.Visible = v282.Health;
            if v282.Health then
                local v962 = math.clamp(v658.Health / math.max(v658.MaxHealth, 1), 0, 1);
                v655.HP += ((v962 - v655.HP) * math.min(v281 * 12, 1)) v655.HpFill.Size = UDim2.fromScale(1, v655.HP);
                v655.HpFill.BackgroundColor3 = v38(v655.HP);
            end
            v655.Name.Visible = v282.Names;
            if v282.Names then
                local v966;
                v966 = v655.DisplayName;
                if(v656 == "Police") then
                    v966 = (v655.Player and("[POLICE] " .. v966)) or string.upper(v966);
                elseif(v656 == "Criminal") then
                    v966 = "[CRIMINAL] " .. v966;
                end
                if(v655.LastText ~= v966) then
                    v655.LastText = v966;
                    v655.Name.Text = v966;
                end
                v655.Name.TextColor3 = ((v656 == "Peaceful") and not v831 and v33) or v830;
            end
            v655.Dist.Visible = v282.Distance;
            if v282.Distance then
                v655.Dist.Text = string.format("%d m", math.floor(v661 + 0.5));
                v655.Dist.TextColor3 = ((v656 == "Peaceful") and not v831 and v34) or v830;
            end
            v655.Tag.Visible = false;
            v655.Glow.Enabled = v282.Glow;
            if v282.Glow then
                v655.Glow.FillColor = v830;
                v655.Glow.OutlineColor = v830;
                v655.Glow.FillTransparency = 1 - (0.3 * v32);
                v655.Glow.OutlineTransparency = 1 - (0.9 * v32);
            end
        else
            v655.Glow.Enabled = false;
        end
    end
end);
local v66 = false;
local v67 = RaycastParams.new();
v67.FilterType = Enum.RaycastFilterType.Exclude;
v67.RespectCanCollide = true;
v67.IgnoreWater = true;
local v72 = v19("Frame", {Name = "AimFov", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Visible = false, Parent = v26}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v21(Color3.new(1, 1, 1), 1.5, 0.4)});
local v73 = {Head = {"Head"}, Torso = {"UpperTorso", "Torso", "HumanoidRootPart"}};
local v74 = {"Head", "UpperTorso", "Torso", "LowerTorso", "HumanoidRootPart", "LeftUpperArm", "RightUpperArm", "LeftUpperLeg", "RightUpperLeg"};
local function v75(v291, v292)
    for v901, v902 in ipairs(v292) do
        local v904;
        v904 = v291:FindFirstChild(v902);
        if(v904 and v904:IsA("BasePart")) then
            return v904;
        end
    end
    return nil;
end
local function v76(v294)
    local v296;
    v296 = v9.Aim.Part;
    if(v296 == "Closest") then
        local v972 = workspace.CurrentCamera;
        if v972 then
            local v1013;
            local v1014;
            local v1015;
            v1013 = v2:GetMouseLocation();
            v1014, v1015 = nil;
            for v1057, v1058 in ipairs(v74) do
                local v1059 = v294.Model:FindFirstChild(v1058);
                if(v1059 and v1059:IsA("BasePart")) then
                    local v1068, v1069 = v972:WorldToViewportPoint(v1059.Position);
                    if(v1069 and(v1068.Z > 0)) then
                        local v1076 = (Vector2.new(v1068.X, v1068.Y) - v1013).Magnitude;
                        if(not v1015 or(v1076 < v1015)) then
                            v1014, v1015 = v1059, v1076;
                        end
                    end
                end
            end
            if v1014 then
                return v1014;
            end
        end
    end
    return v75(v294.Model, v73 [v296] or v73.Head) or v294.Root;
end
local function v77(v297)
    local v299;
    local v300;
    v299 = v9.Aim;
    v300 = v297.Position;
    if v299.Prediction then
        local v973 = v297.AssemblyLinearVelocity;
        v300 += (Vector3.new(v973.X, v973.Y * 0.5, v973.Z) * (v299.PredictionTime / 1000))
    end
    return v300;
end
local function v78(v301)
    local v302 = v9.Aim;
    if(v301 == "Police") then
        return v302.Police;
    elseif(v301 == "Criminal") then
        return v302.Criminals;
    end
    return v302.Peaceful;
end
local function v79(v303, v304)
    local v306;
    if(not v304.Model:IsDescendantOf(workspace) or not v304.Root:IsDescendantOf(v304.Model)) then
        return nil;
    end
    if((v304.Humanoid.Health <= 0) or not v78(v304.Role)) then
        return nil;
    end
    v306 = v76(v304);
    if(not v306 or((v303.CFrame.Position - v306.Position).Magnitude > v9.Aim.MaxDistance)) then
        return nil;
    end
    return v306;
end
local function v80(v307, v308, v309)
    local v311;
    local v312;
    v311 = v4.Character;
    v67.FilterDescendantsInstances = (v311 and {v311, v309}) or {v309};
    v312 = v307.CFrame.Position;
    return workspace:Raycast(v312, v308.Position - v312, v67) == nil;
end
local function v81(v313, v314)
    local v315 = v9.Aim;
    local v316, v317;
    for v667, v668 in pairs(v30) do
        local v669 = v79(v313, v668);
        if v669 then
            local v857, v858 = v313:WorldToViewportPoint(v669.Position);
            if(v858 and(v857.Z > 0)) then
                local v974 = (Vector2.new(v857.X, v857.Y) - v314).Magnitude;
                if(v974 <= v315.Fov) then
                    if((not v317 or(v974 < v317)) and(not v315.VisibleCheck or v80(v313, v669, v668.Model))) then
                        v316, v317 = v668, v974;
                    end
                end
            end
        end
    end
    return v316;
end
local v82 = false;
local function v83(v318, v319)
    if(v319.EnumType == Enum.KeyCode) then
        return v318.KeyCode == v319;
    end
    return v318.UserInputType == v319;
end
v8(v2.InputBegan, function(v320, v321)
    if(v321 or v82) then
        return;
    end
    if v83(v320, v9.Aim.HoldInput) then
        v66 = true;
    end
end);
v8(v2.InputEnded, function(v322)
    if v83(v322, v9.Aim.HoldInput) then
        v66 = false;
        v31 = nil;
    end
end);
v3:BindToRenderStep("RobRunAim", Enum.RenderPriority.Camera.Value + 1, function(v323)
    local v324 = v9.Aim;
    local v325 = workspace.CurrentCamera;
    local v326 = v2:GetMouseLocation();
    v72.Visible = v324.Enabled and v324.ShowFov;
    if v72.Visible then
        v72.Size = UDim2.fromOffset(v324.Fov * 2, v324.Fov * 2);
        v72.Position = UDim2.fromOffset(v326.X, v326.Y);
    end
    if(not v325 or not v324.Enabled or not v66) then
        v31 = nil;
        return;
    end
    local v328;
    if v31 then
        v328 = v79(v325, v31);
        if(v328 and v324.VisibleCheck and not v80(v325, v328, v31.Model)) then
            v328 = nil;
        end
        if not v328 then
            v31 = nil;
        end
    end
    if not v31 then
        v31 = v81(v325, v326);
        v328 = v31 and v79(v325, v31);
    end
    if not v328 then
        return;
    end
    local v329 = CFrame.lookAt(v325.CFrame.Position, v77(v328));
    local v330 = 1 - ((v324.Smoothness / 100) ^ (v323 * 60));
    v325.CFrame = v325.CFrame:Lerp(v329, v330);
end);
local v84 = 0;
local v85, v86;
local function v87()
    if(v85 and v85.Parent) then
        v85.AutoRotate = v86 ~= false;
    end
    v85, v86 = nil, nil;
end
v3:BindToRenderStep("rweesneSpin", Enum.RenderPriority.Last.Value, function(v333)
    if not v6 then
        return;
    end
    local v334 = v9.Rage;
    local v335 = v4.Character;
    local v336 = v335 and v335:FindFirstChildOfClass("Humanoid");
    local v337 = v335 and v335:FindFirstChild("HumanoidRootPart");
    if not(v334.Spin and v336 and v337 and(v336.Health > 0) and not v336.Sit) then
        if v85 then
            v87();
        end
        return;
    end
    if(v85 ~= v336) then
        v87();
        v85 = v336;
        v86 = v336.AutoRotate;
    end
    v336.AutoRotate = false;
    v84 = (v84 + (math.rad(v334.SpinSpeed) * v333)) % (math.pi * 2);
    v337.CFrame = CFrame.new(v337.Position) * CFrame.Angles(0, v84, 0);
    v337.AssemblyAngularVelocity = Vector3.zero;
end);
local v88 = 0;
local function v89()
    if(typeof(mouse1click) == "function") then
        pcall(mouse1click);
        return;
    end
    local v342 = v4.Character;
    local v343 = v342 and v342:FindFirstChildOfClass("Tool");
    if v343 then
        pcall(function()
            v343:Activate();
        end);
    end
end
v8(v3.Heartbeat, function()
    local v344 = v9.Rage;
    if not(v344.Trigger and v9.Aim.Enabled and v66 and v31) then
        return;
    end
    local v345 = workspace.CurrentCamera;
    if not v345 then
        return;
    end
    local v346 = v79(v345, v31);
    if not v346 then
        return;
    end
    local v347, v348 = v345:WorldToViewportPoint(v77(v346));
    if(not v348 or(v347.Z <= 0)) then
        return;
    end
    local v349 = v2:GetMouseLocation();
    if((Vector2.new(v347.X, v347.Y) - v349).Magnitude > v344.TriggerRadius) then
        return;
    end
    local v350 = os.clock();
    if((v350 - v88) < (v344.TriggerDelay / 1000)) then
        return;
    end
    v88 = v350;
    v89();
end);
local function v90()
    pcall(function()
        v3:UnbindFromRenderStep("rweesneSpin");
    end);
    pcall(v87);
end
local v91 = v19("ScreenGui", {Name = "RobRunMenu", ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, Parent = v5});
local v92 = v19("UIScale", {Scale = 0.9});
local v93, v94 = 578, 360;
local v95 = v21(Color3.new(1, 1, 1), 1.5, 1);
local v96 = v19("UIGradient", {Rotation = 0, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, v13.Stroke), ColorSequenceKeypoint.new(0.3, v13.Stroke), ColorSequenceKeypoint.new(0.5, v13.Accent), ColorSequenceKeypoint.new(0.7, v13.Stroke), ColorSequenceKeypoint.new(1, v13.Stroke)}), Parent = v95});
local v97 = v20(12);
local v98 = v19("CanvasGroup", {Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(v93, v94), BackgroundColor3 = v13.Background, BorderSizePixel = 0, GroupTransparency = 1, Visible = false, Parent = v91}, {v97, v95, v92});
local v99 = v19("CanvasGroup", {Name = "Body", Size = UDim2.fromOffset(v93, v94), BackgroundTransparency = 1, Parent = v98});
v8(v3.Heartbeat, function(v352)
    if v98.Visible then
        v96.Rotation = (v96.Rotation + (v352 * 40)) % 360;
    end
end);
do
    local v354;
    local v355;
    local v356;
    v354 = 24;
    v355 = v19("CanvasGroup", {Name = "Grid", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = v99});
    for v905 = 0, math.ceil(v93 / v354) do
        v19("Frame", {Position = UDim2.fromOffset(v905 * v354, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = v13.Accent, BackgroundTransparency = 0.82, BorderSizePixel = 0, Parent = v355});
    end
    for v906 = 0, math.ceil(v94 / v354) do
        v19("Frame", {Position = UDim2.fromOffset(0, v906 * v354), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = v13.Accent, BackgroundTransparency = 0.82, BorderSizePixel = 0, Parent = v355});
    end
    v356 = v19("UIGradient", {Rotation = 20, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.9)}), Parent = v355});
    v8(v3.Heartbeat, function()
        if(v98.Visible and v99.Visible) then
            v356.Offset = Vector2.new(((os.clock() * 0.12) % 2) - 1, 0);
        end
    end);
end
local v100 = v19("Frame", {Size = UDim2.new(0, 168, 1, 0), BackgroundColor3 = v13.Sidebar, BackgroundTransparency = v13.SidebarAlpha, BorderSizePixel = 0, Parent = v99});
local v101;
do
    local v357 = v19("Frame", {Name = "Profile", Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(42, 42), BackgroundTransparency = 1, Parent = v100});
    v101 = v19("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Image = "", ScaleType = Enum.ScaleType.Crop, Parent = v357}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v21(v13.Stroke, 1, 0.3)});
    v19("Frame", {Name = "Online", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 2, 1, 2), Size = UDim2.fromOffset(13, 13), BackgroundColor3 = Color3.fromRGB(95, 230, 140), BorderSizePixel = 0, ZIndex = 3, Parent = v357}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v21(v13.Sidebar, 2.5, 0)});
    v19("TextLabel", {Size = UDim2.new(1, - 78, 0, 14), Position = UDim2.fromOffset(68, 19), BackgroundTransparency = 1, Font = v14, TextSize = 11, Text = "Welcome back", TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = v100});
    v19("TextLabel", {Size = UDim2.new(1, - 78, 0, 18), Position = UDim2.fromOffset(68, 33), BackgroundTransparency = 1, Font = v15, TextSize = 14, Text = v4.DisplayName, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v100});
    task.spawn(function()
        for v798 = 1, 5 do
            local v799, v800, v801 = pcall(function()
                return v0:GetUserThumbnailAsync(v4.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100);
            end);
            if(v799 and v800 and(v800 ~= "")) then
                v101.Image = v800;
                if v801 then
                    break;
                end
            end
            task.wait(1);
        end
    end);
end
local v102 = v19("Frame", {Size = UDim2.new(1, - 20, 1, - 100), Position = UDim2.fromOffset(10, 78), BackgroundTransparency = 1, Parent = v100}, {v19("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})});
local v103 = v19("Frame", {Size = UDim2.fromOffset(3, 18), Position = UDim2.fromOffset(0, 0), BackgroundColor3 = v13.Accent, BorderSizePixel = 0, Visible = false, ZIndex = 5, Parent = v100}, {v20(2)});
for v358, v359 in ipairs({0.82, 0.9, 0.95}) do
    v19("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(3 + (8 * v358), 18 + (10 * v358)), BackgroundColor3 = v13.Accent, BackgroundTransparency = v359, BorderSizePixel = 0, Parent = v103}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
end
local v104 = v19("Frame", {Size = UDim2.new(1, - 168, 1, 0), Position = UDim2.fromOffset(168, 0), BackgroundTransparency = 1, ClipsDescendants = true, Parent = v99});
local v105 = {collapsed = false, collapsedView = nil};
do
    local v360, v361 = 170, 44;
    local v362 = false;
    local v363 = v19("CanvasGroup", {Name = "Collapsed", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false, ZIndex = 5, Parent = v98});
    v105.collapsedView = v363;
    local v365 = v19("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = v363});
    local v366 = v19("Frame", {Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 1, Parent = v363});
    local v367 = v19("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Image = v101.Image, ScaleType = Enum.ScaleType.Crop, Parent = v366}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
    v8(v101:GetPropertyChangedSignal("Image"), function()
        v367.Image = v101.Image;
    end);
    v19("Frame", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 2, 1, 2), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = Color3.fromRGB(95, 230, 140), BorderSizePixel = 0, ZIndex = 3, Parent = v366}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)}), v21(v13.Background, 2, 0)});
    v19("TextLabel", {Position = UDim2.fromOffset(50, 0), Size = UDim2.new(1, - 62, 1, 0), BackgroundTransparency = 1, Font = v15, TextSize = 15, Text = v4.DisplayName, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v363});
    local v368 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local function v369()
        if v362 then
            return;
        end
        v362 = true;
        task.delay(0.6, function()
            v362 = false;
        end);
        v105.collapsed = not v105.collapsed;
        local v673 = (v360 - v93) / 2;
        local v674 = (v361 - v94) / 2;
        if v105.collapsed then
            v18(v99, v368, {GroupTransparency = 1});
            task.delay(v368.Time, function()
                if not v105.collapsed then
                    return;
                end
                v99.Visible = false;
                v363.Visible = true;
                v18(v363, v16, {GroupTransparency = 0});
                local v910 = v98.Position;
                v18(v98, v16, {Size = UDim2.fromOffset(v360, v361), Position = UDim2.new(v910.X.Scale, v910.X.Offset + v673, v910.Y.Scale, v910.Y.Offset + v674)});
            end);
        else
            v18(v363, v368, {GroupTransparency = 1});
            task.delay(v368.Time, function()
                local v1017;
                if v105.collapsed then
                    return;
                end
                v363.Visible = false;
                v1017 = v98.Position;
                v18(v98, v16, {Size = UDim2.fromOffset(v93, v94), Position = UDim2.new(v1017.X.Scale, v1017.X.Offset - v673, v1017.Y.Scale, v1017.Y.Offset - v674)});
                task.delay(0.15, function()
                    if v105.collapsed then
                        return;
                    end
                    v99.Visible = true;
                    v18(v99, v16, {GroupTransparency = 0});
                end);
            end);
        end
    end
    local function v370(v675)
        local v677;
        local v678;
        local v679;
        local v680;
        v677, v678 = false, false;
        v679, v680 = nil;
        v8(v675.InputBegan, function(v978)
            if((v978.UserInputType == Enum.UserInputType.MouseButton1) or(v978.UserInputType == Enum.UserInputType.Touch)) then
                local v1019;
                v677 = true;
                v678 = false;
                v679 = v978.Position;
                v680 = v98.Position;
                v1019 = nil;
                v1019 = v978.Changed:Connect(function()
                    if(v978.UserInputState == Enum.UserInputState.End) then
                        v1019:Disconnect();
                        if(v677 and not v678 and v6) then
                            v369();
                        end
                        v677 = false;
                    end
                end);
            end
        end);
        v8(v2.InputChanged, function(v979)
            if(v677 and((v979.UserInputType == Enum.UserInputType.MouseMovement) or(v979.UserInputType == Enum.UserInputType.Touch))) then
                local v1021;
                v1021 = v979.Position - v679;
                if(v1021.Magnitude > 4) then
                    v678 = true;
                end
                if v678 then
                    v98.Position = UDim2.new(v680.X.Scale, v680.X.Offset + v1021.X, v680.Y.Scale, v680.Y.Offset + v1021.Y);
                end
            end
        end);
    end
    local v371 = v19("Frame", {Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, ZIndex = 10, Parent = v99});
    v370(v371);
    local v372 = v19("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 20, Parent = v363});
    v370(v372);
    v8(v372.MouseEnter, function()
        v18(v365, v17, {BackgroundTransparency = 0.94});
    end);
    v8(v372.MouseLeave, function()
        v18(v365, v17, {BackgroundTransparency = 1});
    end);
end
v24(v99, Vector2.new(1, 0), UDim2.new(1, - 18, 0, 14), 12);
local v106;
do
    local v373 = {on = Color3.fromRGB(95, 230, 140), off = Color3.fromRGB(255, 95, 105)};
    local v374 = TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    local v375 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local v376 = 2.2;
    local v377 = UDim2.fromOffset(46, 0);
    local v378 = v19("Frame", {Name = "Toasts", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, - 20, 1, - 24), Size = UDim2.fromOffset(220, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = v26}, {v19("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right})});
    local v379 = {};
    local v380 = 0;
    local function v381(v681)
        if(v379 [v681.Title] == v681) then
            v379 [v681.Title] = nil;
        end
        v18(v681.Pill, v375, {Position = v377, BackgroundTransparency = 1});
        v18(v681.Stroke, v375, {Transparency = 1});
        v18(v681.Dot, v375, {BackgroundTransparency = 1});
        v18(v681.TitleLabel, v375, {TextTransparency = 1});
        v18(v681.Status, v375, {TextTransparency = 1});
        task.delay(v375.Time + 0.05, function()
            v681.Holder:Destroy();
        end);
    end
    function v106(v683, v684, v685)
        if not v9.Notifications then
            return;
        end
        local v686;
        if(v685 == "police") then
            v686 = v9.ESP.PoliceColor;
        elseif(v685 == "criminal") then
            v686 = v9.ESP.CriminalColor;
        else
            v686 = v373 [v685 or "info"] or v13.Accent;
        end
        local v687 = v379 [v683];
        if(v687 and v687.Holder.Parent) then
            v687.Status.Text = v684;
            v687.Status.TextColor3 = v686;
            v687.Dot.BackgroundColor3 = v686;
        else
            v380 += 1 v687 = {Title = v683};
            v687.Holder = v19("Frame", {Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, LayoutOrder = v380, Parent = v378});
            v687.Stroke = v21(v13.Stroke, 1, 1);
            v687.Pill = v19("Frame", {Size = UDim2.fromScale(1, 1), Position = v377, BackgroundColor3 = v13.Background, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = v687.Holder}, {v20(10), v687.Stroke});
            v687.Dot = v19("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = v686, BackgroundTransparency = 1, BorderSizePixel = 0, Parent = v687.Pill}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
            v687.TitleLabel = v19("TextLabel", {Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, - 110, 1, 0), BackgroundTransparency = 1, Font = v15, TextSize = 13, Text = v683, TextColor3 = v13.Text, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v687.Pill});
            v687.Status = v19("TextLabel", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 14, 0, 0), Size = UDim2.fromOffset(70, 38), BackgroundTransparency = 1, Font = v15, TextSize = 12, Text = v684, TextColor3 = v686, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right, Parent = v687.Pill});
            v379 [v683] = v687;
            v687.Token = 0;
            v18(v687.Pill, v374, {Position = UDim2.fromOffset(0, 0), BackgroundTransparency = 0.08});
            v18(v687.Stroke, v374, {Transparency = 0.3});
            v18(v687.Dot, v374, {BackgroundTransparency = 0});
            v18(v687.TitleLabel, v374, {TextTransparency = 0});
            v18(v687.Status, v374, {TextTransparency = 0});
        end
        v687.Token += 1 local v688 = v687.Token;
        task.delay(v376, function()
            if(v687.Token == v688) then
                v381(v687);
            end
        end);
    end
end
do
    local v383;
    local v384;
    local v385;
    local v386;
    v383 = {Police = {Title = "Police nearby", Kind = "police", Flag = "Police"}, Criminal = {Title = "Criminal nearby", Kind = "criminal", Flag = "Criminals"}};
    v384 = {};
    v385 = {Police = 0, Criminal = 0};
    v386 = 0;
    v8(v3.Heartbeat, function(v911)
        local v913;
        local v914;
        local v915;
        local v916;
        local v917;
        v386 += v911 if(v386 < 0.25) then
            return;
        end
        v386 = 0;
        v913 = v9.Alerts;
        v914 = v4.Character and v4.Character:FindFirstChild("HumanoidRootPart");
        if not v914 then
            table.clear(v384);
            return;
        end
        v915 = os.clock();
        v916 = v913.Distance;
        v917 = v913.Distance + 15;
        for v1031, v1032 in pairs(v30) do
            local v1034;
            local v1035;
            v1034 = v383 [v1032.Role];
            v1035 = v1034 and v913 [v1034.Flag] and(v1032.Humanoid.Health > 0) and v1032.Root:IsDescendantOf(workspace);
            if v1035 then
                local v1071;
                v1071 = (v914.Position - v1032.Root.Position).Magnitude;
                if v384 [v1031] then
                    if(v1071 > v917) then
                        v384 [v1031] = nil;
                    end
                elseif(v1071 <= v916) then
                    v384 [v1031] = true;
                    if((v915 - v385 [v1032.Role]) >= 3) then
                        v385 [v1032.Role] = v915;
                        v106(v1034.Title, string.format("%d m", math.floor(v1071 + 0.5)), v1034.Kind);
                    end
                end
            else
                v384 [v1031] = nil;
            end
        end
        for v1036 in pairs(v384) do
            if not v30 [v1036] then
                v384 [v1036] = nil;
            end
        end
    end);
end
local function v107(v387)
    local v388 = v19("CanvasGroup", {Name = v387, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(0, 14), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false, Parent = v104});
    v19("TextLabel", {Size = UDim2.new(1, - 40, 0, 24), Position = UDim2.fromOffset(20, 16), BackgroundTransparency = 1, Font = v15, TextSize = 16, Text = v387, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v388});
    local v389 = v19("ScrollingFrame", {Size = UDim2.new(1, - 40, 1, - 64), Position = UDim2.fromOffset(20, 48), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = v13.Stroke, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = v388}, {v19("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}), v19("UIPadding", {PaddingRight = UDim.new(0, 6)})});
    return v388, v389;
end
local function v108(v390, v391, v392, v393)
    local v394 = v392;
    local v395 = v19("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v390}, {v20(8), v21(v13.Stroke, 1, 0.5)});
    v19("TextLabel", {Size = UDim2.new(1, - 70, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v391, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v395});
    local v396 = {0.8, 0.9, 0.96};
    local v397 = {};
    for v689 = 1, 3 do
        v397 [v689] = v19("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14 + (3 * v689), 0.5, 0), Size = UDim2.fromOffset(38 + (6 * v689), 20 + (6 * v689)), BackgroundColor3 = v13.Accent, BackgroundTransparency = (v394 and v396 [v689]) or 1, BorderSizePixel = 0, Parent = v395}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
    end
    local v398 = v19("Frame", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.fromOffset(38, 20), BackgroundColor3 = (v394 and v13.Accent) or v13.Off, BorderSizePixel = 0, Parent = v395}, {v20(10)});
    local v399 = v19("Frame", {AnchorPoint = Vector2.new(0, 0.5), Position = (v394 and UDim2.new(1, - 18, 0.5, 0)) or UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = v398}, {v20(8)});
    local function v400()
        v18(v398, v17, {BackgroundColor3 = (v394 and v13.Accent) or v13.Off});
        v18(v399, v16, {Position = (v394 and UDim2.new(1, - 18, 0.5, 0)) or UDim2.new(0, 2, 0.5, 0)});
        for v802, v803 in ipairs(v397) do
            v18(v803, v16, {BackgroundTransparency = (v394 and v396 [v802]) or 1});
        end
    end
    local v401 = v19("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", Parent = v395});
    v8(v401.MouseEnter, function()
        v18(v395, v17, {BackgroundColor3 = v13.Element:Lerp(Color3.new(1, 1, 1), 0.05)});
    end);
    v8(v401.MouseLeave, function()
        v18(v395, v17, {BackgroundColor3 = v13.Element});
    end);
    v8(v401.MouseButton1Click, function()
        v394 = not v394;
        v400();
        v393(v394);
        v106(v391, (v394 and "ON") or "OFF", (v394 and "on") or "off");
    end);
    return v395;
end
local function v109(v402, v403, v404, v405)
    local v406, v407, v408 = v404:ToHSV();
    local v409 = false;
    local v410, v411 = 40, 170;
    local v412 = v19("Frame", {Size = UDim2.new(1, 0, 0, v410), BackgroundColor3 = v13.Element, BorderSizePixel = 0, ClipsDescendants = true, Parent = v402}, {v20(8), v21(v13.Stroke, 1, 0.5)});
    v19("TextLabel", {Size = UDim2.new(1, - 150, 0, v410), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v403, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v412});
    local v413 = v19("TextButton", {Size = UDim2.new(1, - 140, 0, v410), BackgroundTransparency = 1, Text = "", Parent = v412});
    local v414 = v19("TextButton", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 14, 0, 9), Size = UDim2.fromOffset(22, 22), BackgroundColor3 = v404, Text = "", AutoButtonColor = false, Parent = v412}, {v20(6), v21(Color3.new(1, 1, 1), 1, 0.75)});
    local v415 = v19("TextBox", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 44, 0, 8), Size = UDim2.fromOffset(78, 24), BackgroundColor3 = v13.Background, BorderSizePixel = 0, Font = v14, TextSize = 12, TextColor3 = v13.SubText, PlaceholderText = "#RRGGBB", ClearTextOnFocus = false, Text = "", Parent = v412}, {v20(6)});
    local v416 = v19("Frame", {Position = UDim2.fromOffset(14, 52), Size = UDim2.new(1, - 62, 0, 104), BackgroundColor3 = Color3.fromHSV(v406, 1, 1), BorderSizePixel = 0, Parent = v412}, {v20(6)});
    v19("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = v416}, {v20(6), v19("UIGradient", {Transparency = NumberSequence.new(0, 1)})});
    v19("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Parent = v416}, {v20(6), v19("UIGradient", {Rotation = 90, Transparency = NumberSequence.new(1, 0)})});
    local v417 = v19("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 5, Parent = v416}, {v20(6), v21(Color3.new(1, 1, 1), 2, 0)});
    local v418 = v19("Frame", {Position = UDim2.new(1, - 38, 0, 52), Size = UDim2.fromOffset(18, 104), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = v412}, {v20(6), v19("UIGradient", {Rotation = 90, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)), ColorSequenceKeypoint.new(0.166667, Color3.fromHSV(0.166667, 1, 1)), ColorSequenceKeypoint.new(0.333333, Color3.fromHSV(0.333333, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)), ColorSequenceKeypoint.new(0.666667, Color3.fromHSV(0.666667, 1, 1)), ColorSequenceKeypoint.new(0.833333, Color3.fromHSV(0.833333, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1))})})});
    local v419 = v19("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, 6, 0, 6), BackgroundTransparency = 1, ZIndex = 5, Parent = v418}, {v20(3), v21(Color3.new(1, 1, 1), 2, 0)});
    local function v420(v691)
        local v693;
        v693 = Color3.fromHSV(v406, v407, v408);
        v416.BackgroundColor3 = Color3.fromHSV(v406, 1, 1);
        v417.Position = UDim2.fromScale(v407, 1 - v408);
        v419.Position = UDim2.fromScale(0.5, v406);
        v414.BackgroundColor3 = v693;
        v415.Text = "#" .. v693:ToHex():upper();
        if v691 then
            v405(v693);
        end
    end
    v420(false);
    local v421;
    local function v422(v694, v695)
        v8(v694.InputBegan, function(v804)
            if((v804.UserInputType == Enum.UserInputType.MouseButton1) or(v804.UserInputType == Enum.UserInputType.Touch)) then
                v421 = v695;
                v695(v804.Position);
            end
        end);
    end
    v422(v416, function(v696)
        v407 = math.clamp((v696.X - v416.AbsolutePosition.X) / v416.AbsoluteSize.X, 0, 1);
        v408 = 1 - math.clamp((v696.Y - v416.AbsolutePosition.Y) / v416.AbsoluteSize.Y, 0, 1);
        v420(true);
    end);
    v422(v418, function(v697)
        v406 = math.clamp((v697.Y - v418.AbsolutePosition.Y) / v418.AbsoluteSize.Y, 0, 0.999);
        v420(true);
    end);
    v8(v2.InputChanged, function(v699)
        if(v421 and((v699.UserInputType == Enum.UserInputType.MouseMovement) or(v699.UserInputType == Enum.UserInputType.Touch))) then
            v421(v699.Position);
        end
    end);
    v8(v2.InputEnded, function(v700)
        if((v700.UserInputType == Enum.UserInputType.MouseButton1) or(v700.UserInputType == Enum.UserInputType.Touch)) then
            v421 = nil;
        end
    end);
    v8(v415.FocusLost, function()
        local v702;
        local v703;
        v702, v703 = pcall(Color3.fromHex, v415.Text);
        if(v702 and v703) then
            v406, v407, v408 = v703:ToHSV();
            v406 = math.min(v406, 0.999);
            v420(true);
        else
            v420(false);
        end
    end);
    local function v423()
        v409 = not v409;
        v18(v412, v16, {Size = UDim2.new(1, 0, 0, (v409 and v411) or v410)});
    end
    v8(v413.MouseButton1Click, v423);
    v8(v414.MouseButton1Click, v423);
    return v412;
end
local function v110(v424, v425, v426, v427, v428, v429, v430, v431)
    local v432 = math.clamp(v428, v426, v427);
    local v433 = v19("Frame", {Size = UDim2.new(1, 0, 0, 54), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v424}, {v20(8), v21(v13.Stroke, 1, 0.5)});
    v19("TextLabel", {Size = UDim2.new(1, - 90, 0, 28), Position = UDim2.fromOffset(14, 2), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v425, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v433});
    local v434 = v19("TextLabel", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 14, 0, 2), Size = UDim2.fromOffset(70, 28), BackgroundTransparency = 1, Font = v14, TextSize = 13, Text = "", TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Right, Parent = v433});
    local v435 = v19("Frame", {Position = UDim2.new(0, 14, 0, 38), Size = UDim2.new(1, - 28, 0, 6), BackgroundColor3 = v13.Off, BorderSizePixel = 0, Parent = v433}, {v20(3)});
    local v436 = v19("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = v13.Accent, BorderSizePixel = 0, Parent = v435}, {v20(3)});
    local v437 = v19("Frame", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = v435}, {v20(7)});
    local function v438()
        local v704 = (v432 - v426) / (v427 - v426);
        v436.Size = UDim2.fromScale(v704, 1);
        v437.Position = UDim2.fromScale(v704, 0.5);
        v434.Text = string.format("%." .. v430 .. "f", v432);
    end
    v438();
    local function v439(v708)
        local v710;
        local v711;
        v710 = math.clamp((v708 - v435.AbsolutePosition.X) / math.max(v435.AbsoluteSize.X, 1), 0, 1);
        v711 = v426 + ((v427 - v426) * v710);
        v711 = math.clamp(math.floor((v711 / v429) + 0.5) * v429, v426, v427);
        if(v711 ~= v432) then
            v432 = v711;
            v438();
            v431(v432);
        end
    end
    local v440 = false;
    local v441 = v19("TextButton", {Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = "", Parent = v433});
    v8(v441.InputBegan, function(v712)
        if((v712.UserInputType == Enum.UserInputType.MouseButton1) or(v712.UserInputType == Enum.UserInputType.Touch)) then
            v440 = true;
            v439(v712.Position.X);
        end
    end);
    v8(v2.InputChanged, function(v713)
        if(v440 and((v713.UserInputType == Enum.UserInputType.MouseMovement) or(v713.UserInputType == Enum.UserInputType.Touch))) then
            v439(v713.Position.X);
        end
    end);
    v8(v2.InputEnded, function(v714)
        if((v714.UserInputType == Enum.UserInputType.MouseButton1) or(v714.UserInputType == Enum.UserInputType.Touch)) then
            v440 = false;
        end
    end);
    return v433;
end
local v111;
local function v112(v442)
    if(v442 == Enum.UserInputType.MouseButton2) then
        return "Right Mouse";
    elseif(v442 == Enum.UserInputType.MouseButton3) then
        return "Middle Mouse";
    end
    return v442.Name;
end
local function v113(v443, v444, v445, v446, v447)
    local v449;
    local v450;
    local v451;
    local v452;
    local v453;
    v449 = false;
    v450 = v19("Frame", {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v443}, {v20(8), v21(v13.Stroke, 1, 0.5)});
    v19("TextLabel", {Size = UDim2.new(1, - 130, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v444, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v450});
    v451 = v21(v13.Stroke, 1, 0);
    v452 = v19("TextButton", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, - 14, 0.5, 0), Size = UDim2.fromOffset(100, 24), BackgroundColor3 = v13.Background, BorderSizePixel = 0, AutoButtonColor = false, Font = v14, TextSize = 12, TextColor3 = v13.SubText, Text = v112(v445()), Parent = v450}, {v20(6), v451});
    v453 = nil;
    function v453(v926)
        v449 = false;
        v111 = nil;
        if v926 then
            v446(v926);
            v106(v444, v112(v926), "info");
        end
        v452.Text = v112(v445());
        v18(v452, v17, {TextColor3 = v13.SubText});
        v18(v451, v17, {Color = v13.Stroke});
        task.defer(function()
            if not v449 then
                v82 = false;
            end
        end);
    end
    v8(v452.MouseEnter, function()
        if not v449 then
            v18(v451, v17, {Color = v13.SubText});
        end
    end);
    v8(v452.MouseLeave, function()
        if not v449 then
            v18(v451, v17, {Color = v13.Stroke});
        end
    end);
    v8(v452.MouseButton1Click, function()
        if v449 then
            v453(nil);
            return;
        end
        if v111 then
            v111();
        end
        v449 = true;
        v82 = true;
        function v111()
            v453(nil);
        end
        v452.Text = "Press a key...";
        v18(v452, v17, {TextColor3 = v13.Accent});
        v18(v451, v17, {Color = v13.Accent});
    end);
    v8(v2.InputBegan, function(v924)
        if not v449 then
            return;
        end
        local v925 = v924.UserInputType;
        if(v924.KeyCode == Enum.KeyCode.Escape) then
            v453(nil);
        elseif(v924.KeyCode ~= Enum.KeyCode.Unknown) then
            v453(v924.KeyCode);
        elseif(v447 and((v925 == Enum.UserInputType.MouseButton2) or(v925 == Enum.UserInputType.MouseButton3))) then
            v453(v925);
        end
    end);
    return v450;
end
local function v114(v454, v455, v456, v457, v458)
    local v459, v460, v461 = 40, 30, 4;
    local v462 = v459 + 4 + (# v456 * (v460 + v461)) + 4;
    local v463 = v457;
    local v464 = false;
    local v465 = v19("Frame", {Size = UDim2.new(1, 0, 0, v459), BackgroundColor3 = v13.Element, BorderSizePixel = 0, ClipsDescendants = true, Parent = v454}, {v20(8), v21(v13.Stroke, 1, 0.5)});
    v19("TextLabel", {Size = UDim2.new(1, - 150, 0, v459), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v455, TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v465});
    local v466 = v19("TextButton", {Size = UDim2.new(1, 0, 0, v459), BackgroundTransparency = 1, Text = "", Parent = v465});
    local v467 = v19("TextButton", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 14, 0, 8), Size = UDim2.fromOffset(110, 24), BackgroundColor3 = v13.Background, BorderSizePixel = 0, AutoButtonColor = false, Font = v14, TextSize = 12, TextColor3 = v13.Text, Text = v463, Parent = v465}, {v20(6), v21(v13.Stroke, 1, 0)});
    local function v468()
        v464 = not v464;
        v18(v465, v16, {Size = UDim2.new(1, 0, 0, (v464 and v462) or v459)});
    end
    v8(v466.MouseButton1Click, v468);
    v8(v467.MouseButton1Click, v468);
    local v469 = {};
    for v715, v716 in ipairs(v456) do
        local v718;
        v718 = v19("TextButton", {Position = UDim2.new(0, 10, 0, v459 + 4 + ((v715 - 1) * (v460 + v461))), Size = UDim2.new(1, - 20, 0, v460), BackgroundColor3 = v13.Background, BorderSizePixel = 0, AutoButtonColor = false, Font = v14, TextSize = 13, Text = v716, TextColor3 = ((v716 == v463) and v13.Accent) or v13.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = v465}, {v20(6), v19("UIPadding", {PaddingLeft = UDim.new(0, 12)})});
        v469 [v716] = v718;
        v8(v718.MouseEnter, function()
            v18(v718, v17, {BackgroundColor3 = v13.Background:Lerp(Color3.new(1, 1, 1), 0.06)});
        end);
        v8(v718.MouseLeave, function()
            v18(v718, v17, {BackgroundColor3 = v13.Background});
        end);
        v8(v718.MouseButton1Click, function()
            if(v716 ~= v463) then
                v463 = v716;
                v467.Text = v716;
                for v1062, v1063 in pairs(v469) do
                    v1063.TextColor3 = ((v1062 == v463) and v13.Accent) or v13.Text;
                end
                v468();
                v458(v716);
            else
                v468();
            end
        end);
    end
    return v465;
end
local v115 = v19("Sound", {Name = "TabSwitch", SoundId = "rbxassetid://88442833509532", Volume = 0.6, Parent = v91});
task.spawn(function()
    pcall(function()
        game:GetService("ContentProvider"):PreloadAsync({v115});
    end);
end);
local function v116()
    if v9.Sounds then
        v115.TimePosition = 0;
        v115:Play();
    end
end
local v117 = {};
local v118;
local v119 = 0;
local function v120(v470, v471)
    local v473;
    local v474;
    local v475;
    v103.Visible = true;
    v473 = v470.Size.Y.Offset + 6;
    v474 = v102.Position.Y.Offset + ((v470.LayoutOrder - 1) * v473) + ((v470.Size.Y.Offset - v103.Size.Y.Offset) / 2);
    v475 = UDim2.fromOffset(0, v474);
    if v471 then
        v103.Position = v475;
    else
        v18(v103, v16, {Position = v475});
    end
end
local function v121(v476, v477)
    if(v118 == v476) then
        return;
    end
    if not v477 then
        v116();
    end
    v119 += 1 local v478 = v119;
    local v479 = v118 and v117 [v118];
    local v480 = v117 [v476];
    v118 = v476;
    for v719, v720 in pairs(v117) do
        local v722;
        v722 = v719 == v476;
        v18(v720.Label, v17, {TextColor3 = (v722 and v13.Text) or v13.SubText});
        v18(v720.Button, v17, {BackgroundTransparency = (v722 and v13.ElementAlpha) or 1});
    end
    v120(v480.Button, v477);
    if v479 then
        v18(v479.Page, v17, {GroupTransparency = 1, Position = UDim2.fromOffset(0, - 10)});
        task.delay(v17.Time, function()
            if(v119 == v478) then
                v479.Page.Visible = false;
            end
        end);
    end
    local function v481()
        if(v119 ~= v478) then
            return;
        end
        v480.Page.Position = UDim2.fromOffset(0, 14);
        v480.Page.GroupTransparency = 1;
        v480.Page.Visible = true;
        v18(v480.Page, v16, {GroupTransparency = 0, Position = UDim2.fromOffset(0, 0)});
    end
    if(v477 or not v479) then
        v481();
    else
        task.delay(0.12, v481);
    end
end
local function v122(v482)
    local v483 = v19("TextButton", {Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = v13.Element, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = # v102:GetChildren(), Parent = v102}, {v20(8)});
    local v484 = v19("TextLabel", {Size = UDim2.new(1, - 24, 1, 0), Position = UDim2.fromOffset(14, 0), BackgroundTransparency = 1, Font = v14, TextSize = 14, Text = v482, TextColor3 = v13.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = v483});
    local v485, v486 = v107(v482);
    v117 [v482] = {Button = v483, Label = v484, Page = v485};
    v8(v483.MouseButton1Click, function()
        v121(v482);
    end);
    return v486;
end
local v123 = v122("Visuals");
v108(v123, "ESP", v9.ESP.Enabled, function(v488)
    v9.ESP.Enabled = v488;
end);
v108(v123, "Police ESP", v9.ESP.Police, function(v490)
    v9.ESP.Police = v490;
end);
v108(v123, "Criminal ESP", v9.ESP.Criminals, function(v492)
    v9.ESP.Criminals = v492;
end);
v108(v123, "Peaceful ESP", v9.ESP.Players, function(v494)
    v9.ESP.Players = v494;
end);
v108(v123, "Box", v9.ESP.Box, function(v496)
    v9.ESP.Box = v496;
end);
v108(v123, "Box fill", v9.ESP.Fill, function(v498)
    v9.ESP.Fill = v498;
end);
v108(v123, "Health bar", v9.ESP.Health, function(v500)
    v9.ESP.Health = v500;
end);
v108(v123, "Names", v9.ESP.Names, function(v502)
    v9.ESP.Names = v502;
end);
v108(v123, "Distance", v9.ESP.Distance, function(v504)
    v9.ESP.Distance = v504;
end);
v108(v123, "Glow", v9.ESP.Glow, function(v506)
    v9.ESP.Glow = v506;
end);
v109(v123, "Peaceful color", v9.ESP.Color, function(v508)
    v9.ESP.Color = v508;
end);
v109(v123, "Police color", v9.ESP.PoliceColor, function(v510)
    v9.ESP.PoliceColor = v510;
end);
v109(v123, "Criminal color", v9.ESP.CriminalColor, function(v512)
    v9.ESP.CriminalColor = v512;
end);
local v124 = v122("Aim");
v108(v124, "Aimlock", v9.Aim.Enabled, function(v514)
    v9.Aim.Enabled = v514;
end);
v108(v124, "Visible check", v9.Aim.VisibleCheck, function(v516)
    v9.Aim.VisibleCheck = v516;
end);
v114(v124, "Aim part", {"Head", "Torso", "Closest"}, v9.Aim.Part, function(v518)
    v9.Aim.Part = v518;
end);
v108(v124, "Prediction", v9.Aim.Prediction, function(v520)
    v9.Aim.Prediction = v520;
end);
v110(v124, "Prediction (ms)", 0, 300, v9.Aim.PredictionTime, 5, 0, function(v522)
    v9.Aim.PredictionTime = v522;
end);
v108(v124, "Show FOV circle", v9.Aim.ShowFov, function(v524)
    v9.Aim.ShowFov = v524;
end);
v108(v124, "Target police", v9.Aim.Police, function(v526)
    v9.Aim.Police = v526;
end);
v108(v124, "Target criminals", v9.Aim.Criminals, function(v528)
    v9.Aim.Criminals = v528;
end);
v108(v124, "Target peaceful", v9.Aim.Peaceful, function(v530)
    v9.Aim.Peaceful = v530;
end);
v108(v124, "Highlight target", v9.Aim.HighlightTarget, function(v532)
    v9.Aim.HighlightTarget = v532;
end);
v110(v124, "FOV radius", 30, 600, v9.Aim.Fov, 5, 0, function(v534)
    v9.Aim.Fov = v534;
end);
v110(v124, "Smoothness", 0, 95, v9.Aim.Smoothness, 1, 0, function(v536)
    v9.Aim.Smoothness = v536;
end);
v110(v124, "Max distance", 50, 1500, v9.Aim.MaxDistance, 10, 0, function(v538)
    v9.Aim.MaxDistance = v538;
end);
v109(v124, "Target color", v9.Aim.TargetColor, function(v540)
    v9.Aim.TargetColor = v540;
end);
local v125 = v122("Rage");
v108(v125, "Spin", v9.Rage.Spin, function(v542)
    v9.Rage.Spin = v542;
end);
v110(v125, "Spin speed", 60, 3600, v9.Rage.SpinSpeed, 10, 0, function(v544)
    v9.Rage.SpinSpeed = v544;
end);
v108(v125, "Trigger bot", v9.Rage.Trigger, function(v546)
    v9.Rage.Trigger = v546;
end);
v110(v125, "Trigger delay (ms)", 0, 500, v9.Rage.TriggerDelay, 10, 0, function(v548)
    v9.Rage.TriggerDelay = v548;
end);
local v126;
local v127 = v122("Settings");
v113(v127, "Menu key", function()
    return v9.ToggleKey;
end, function(v550)
    v9.ToggleKey = v550;
end, false);
v114(v127, "Theme", v11, v12, function(v552)
    v126(v552);
end);
v108(v127, "Police nearby alert", v9.Alerts.Police, function(v553)
    v9.Alerts.Police = v553;
end);
v108(v127, "Criminal nearby alert", v9.Alerts.Criminals, function(v555)
    v9.Alerts.Criminals = v555;
end);
v110(v127, "Alert distance", 20, 500, v9.Alerts.Distance, 5, 0, function(v557)
    v9.Alerts.Distance = v557;
end);
local v128 = game:GetService("Lighting");
local v129 = v19("BlurEffect", {Name = "rweesneBlur", Size = 0, Parent = v128});
local v130 = false;
local v131 = 0;
local v132;
local v133, v134, v135 = 290, 38, 12;
local v136 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local v137 = false;
local v138;
local v139 = 0;
local v140 = v19("CanvasGroup", {Name = "Island", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, GroupTransparency = 1, Visible = false, ZIndex = 6, Parent = v98});
do
    local v559 = game:GetService("Stats");
    local v560 = v19("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = v140});
    local v561 = v19("ImageLabel", {Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Image = v101.Image, ScaleType = Enum.ScaleType.Crop, Parent = v140}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
    v8(v101:GetPropertyChangedSignal("Image"), function()
        v561.Image = v101.Image;
    end);
    v19("TextLabel", {Position = UDim2.fromOffset(40, 0), Size = UDim2.fromOffset(100, v134), BackgroundTransparency = 1, Font = v15, TextSize = 13, Text = string.upper(v4.DisplayName), TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = v140});
    local v562 = v19("TextLabel", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, - 16, 0, 0), Size = UDim2.fromOffset(130, v134), BackgroundTransparency = 1, Font = v15, TextSize = 12, RichText = true, Text = "", TextColor3 = v13.Text, TextXAlignment = Enum.TextXAlignment.Right, Parent = v140});
    local function v563()
        local v727;
        local v728;
        local v729;
        local v730;
        v727, v728 = pcall(function()
            return v559.Network.ServerStatsItem ["Data Ping"]:GetValue();
        end);
        if(v727 and(type(v728) == "number")) then
            return v728;
        end
        v729, v730 = pcall(function()
            return v4:GetNetworkPing();
        end);
        if(v729 and(type(v730) == "number")) then
            return v730 * 1000;
        end
        return nil;
    end
    local function v564(v731)
        if(v731 < 80) then
            return Color3.fromRGB(95, 230, 140);
        elseif(v731 < 150) then
            return Color3.fromRGB(255, 205, 90);
        end
        return Color3.fromRGB(255, 95, 105);
    end
    local v565, v566 = 0, 0;
    v8(v3.Heartbeat, function(v732)
        local v734;
        local v735;
        local v736;
        local v737;
        local v738;
        v565 += 1 v566 += v732 if(v566 < 0.5) then
            return;
        end
        v734 = math.floor((v565 / v566) + 0.5);
        v565, v566 = 0, 0;
        if not v140.Visible then
            return;
        end
        v735 = v13.Text:ToHex();
        v736 = v13.SubText:ToHex();
        v737 = v563();
        v738 = nil;
        if v737 then
            v738 = string.format('<font color="#%s">%d</font> <font color="#%s">ms</font>', v564(v737):ToHex(), math.floor(v737 + 0.5), v736);
        else
            v738 = string.format('<font color="#%s">-- ms</font>', v736);
        end
        v562.Text = string.format('<font color="#%s">%d</font> <font color="#%s">fps</font>   %s', v735, v734, v736, v738);
    end);
    local v567 = v19("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 20, Parent = v140});
    v8(v567.MouseButton1Click, function()
        v132(true);
    end);
    v8(v567.MouseEnter, function()
        v18(v560, v17, {BackgroundTransparency = 0.94});
    end);
    v8(v567.MouseLeave, function()
        v18(v560, v17, {BackgroundTransparency = 1});
    end);
end
function v132(v568, v569)
    if not v569 then
        if((v568 == v130) or(os.clock() < v139)) then
            return;
        end
        v139 = os.clock() + 0.55;
    end
    v130 = v568;
    v131 += 1 local v570 = v131;
    if v568 then
        if v137 then
            v137 = false;
            v18(v129, v16, {Size = v9.Blur});
            v18(v140, v17, {GroupTransparency = 1});
            task.delay(0.12, function()
                if(v131 ~= v570) then
                    return;
                end
                v140.Visible = false;
                v18(v98, v16, {Size = v138.Size, Position = v138.Position});
                v18(v97, v16, {CornerRadius = UDim.new(0, 12)});
                task.delay(0.15, function()
                    if(v131 ~= v570) then
                        return;
                    end
                    if v105.collapsed then
                        v105.collapsedView.Visible = true;
                        v18(v105.collapsedView, v16, {GroupTransparency = 0});
                    else
                        v99.Visible = true;
                        v18(v99, v16, {GroupTransparency = 0});
                    end
                end);
            end);
        else
            v98.Visible = true;
            if not v118 then
                task.defer(function()
                    v121("Visuals", true);
                end);
            end
            v18(v98, v16, {GroupTransparency = 0});
            v18(v95, v16, {Transparency = 0});
            v18(v129, v16, {Size = v9.Blur});
            v18(v92, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1});
        end
    elseif v569 then
        v18(v98, v17, {GroupTransparency = 1});
        v18(v95, v17, {Transparency = 1});
        v18(v129, v136, {Size = 0});
        v18(v92, v17, {Scale = 0.92});
        task.delay(v17.Time, function()
            if(v131 == v570) then
                v98.Visible = false;
            end
        end);
    else
        v137 = true;
        v138 = {Position = v98.Position, Size = v98.Size};
        v18(v129, v136, {Size = 0});
        v18(v99, v17, {GroupTransparency = 1});
        v18(v105.collapsedView, v17, {GroupTransparency = 1});
        task.delay(0.12, function()
            if(v131 ~= v570) then
                return;
            end
            v99.Visible = false;
            v105.collapsedView.Visible = false;
            v140.Visible = true;
            v18(v140, v16, {GroupTransparency = 0});
            v18(v98, v16, {Size = UDim2.fromOffset(v133, v134), Position = UDim2.new(0.5, 0, 0, v135 + (v134 / 2))});
            v18(v97, v16, {CornerRadius = UDim.new(0, v134 / 2)});
        end);
    end
end
v8(v2.InputBegan, function(v571, v572)
    if(v572 or v82) then
        return;
    end
    if(v571.KeyCode == v9.ToggleKey) then
        v132(not v130);
    elseif(v571.KeyCode == v9.DebugKey) then
        v60();
    end
end);
local v141 = {"Background", "Sidebar", "Element", "Stroke", "Text", "SubText", "Accent", "Off"};
local function v142(v573)
    return string.format("%.4f_%.4f_%.4f", v573.R, v573.G, v573.B);
end
function v126(v574)
    local v575 = v10 [v574];
    if not v575 then
        return;
    end
    local v576 = {};
    for v739, v740 in ipairs(v141) do
        local v741 = v142(v13 [v740]);
        if(v741 ~= v142(v575 [v740])) then
            v576 [v741] = v575 [v740];
        end
    end
    local v577 = v142(v13.Element);
    for v742, v743 in pairs(v575) do
        v13 [v742] = v743;
    end
    v9.Blur = v575.Blur;
    local function v580(v745, v746)
        local v748;
        v748 = v576 [v142(v745 [v746])];
        if v748 then
            v18(v745, v16, {[v746] = v748});
        end
    end
    for v749, v750 in ipairs({v91, v26}) do
        for v807, v808 in ipairs(v750:GetDescendants()) do
            if((v808 == v27) or v808:IsDescendantOf(v27)) then
                continue;
            end
            if v808:IsA("GuiObject") then
                if((v808:IsA("Frame") or v808:IsA("TextButton")) and(v142(v808.BackgroundColor3) == v577) and(v808.BackgroundTransparency < 1)) then
                    v18(v808, v16, {BackgroundTransparency = v575.ElementAlpha});
                end
                v580(v808, "BackgroundColor3");
                if(v808:IsA("TextLabel") or v808:IsA("TextButton") or v808:IsA("TextBox")) then
                    v580(v808, "TextColor3");
                end
                if v808:IsA("ScrollingFrame") then
                    v580(v808, "ScrollBarImageColor3");
                end
            elseif v808:IsA("UIStroke") then
                v580(v808, "Color");
            end
        end
    end
    v18(v98, v16, {BackgroundTransparency = v575.BgAlpha});
    v18(v100, v16, {BackgroundTransparency = v575.SidebarAlpha});
    v96.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, v13.Stroke), ColorSequenceKeypoint.new(0.3, v13.Stroke), ColorSequenceKeypoint.new(0.5, v13.Accent), ColorSequenceKeypoint.new(0.7, v13.Stroke), ColorSequenceKeypoint.new(1, v13.Stroke)});
    if v130 then
        v18(v129, v16, {Size = v9.Blur});
    end
    v106("Theme", v574, "info");
end
task.defer(v132, true);
do
    local v582 = Color3.fromRGB(95, 230, 140);
    local v583 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v584 = v19("Frame", {Name = "Indicator", AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 16, 0, 74), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1, Parent = v26}, {v19("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Left})});
    local v585 = {{Name = "ESP", Active = function()
        return v9.ESP.Enabled;
    end}, {Name = "Aimlock", Active = function()
        return v9.Aim.Enabled;
    end, Live = function()
        return v31 ~= nil;
    end}, {Name = "Spin", Active = function()
        return v9.Rage.Spin;
    end}, {Name = "Trigger", Active = function()
        return v9.Rage.Trigger;
    end}};
    for v751, v752 in ipairs(v585) do
        local v754;
        local v755;
        v754 = v21(v13.Stroke, 1, 1);
        v755 = v19("Frame", {Name = v752.Name, Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = v13.Background, BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, LayoutOrder = v751, Parent = v584}, {v20(9), v754, v19("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 14)}), v19("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 9)})});
        v752.Dot = v19("Frame", {Size = UDim2.fromOffset(8, 8), BackgroundColor3 = v13.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1, Parent = v755}, {v19("UICorner", {CornerRadius = UDim.new(1, 0)})});
        v752.Label = v19("TextLabel", {Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, Font = v15, TextSize = 14, Text = v752.Name, TextColor3 = v13.Text, TextTransparency = 1, LayoutOrder = 2, Parent = v755});
        v752.Pill = v755;
        v752.PillStroke = v754;
        v752.Shown = false;
        v752.LiveState = false;
    end
    local function v586(v756, v757)
        v756.Shown = v757;
        if v757 then
            v756.Pill.Visible = true;
            v18(v756.Pill, v583, {BackgroundTransparency = 0.12});
            v18(v756.PillStroke, v583, {Transparency = 0.35});
            v18(v756.Dot, v583, {BackgroundTransparency = 0});
            v18(v756.Label, v583, {TextTransparency = 0});
        else
            v18(v756.Pill, v583, {BackgroundTransparency = 1});
            v18(v756.PillStroke, v583, {Transparency = 1});
            v18(v756.Dot, v583, {BackgroundTransparency = 1});
            v18(v756.Label, v583, {TextTransparency = 1});
            task.delay(v583.Time, function()
                if not v756.Shown then
                    v756.Pill.Visible = false;
                end
            end);
        end
    end
    v8(v3.Heartbeat, function()
        for v810, v811 in ipairs(v585) do
            local v812 = (v9.Indicator and v811.Active()) or false;
            if(v812 ~= v811.Shown) then
                v586(v811, v812);
            end
            if v811.Live then
                local v944;
                v944 = (v812 and v811.Live()) or false;
                if(v944 ~= v811.LiveState) then
                    v811.LiveState = v944;
                    v18(v811.Dot, v583, {BackgroundColor3 = (v944 and v582) or v13.Accent});
                end
            end
        end
    end);
end
local v143, v144 = pcall(function()
    local v587 = Color3.fromRGB(255, 95, 105);
    local v588 = false;
    local v589 = 0;
    local function v590()
        if v588 then
            return;
        end
        v588 = true;
        v6 = false;
        for v813, v814 in ipairs(v7) do
            pcall(function()
                v814:Disconnect();
            end);
        end
        pcall(function()
            v3:UnbindFromRenderStep("RobRunAim");
        end);
        v90();
        for v815 in pairs(v28) do
            pcall(function()
                v815:Destroy();
            end);
        end
        table.clear(v30);
        v26.Enabled = false;
        v132(false, true);
        task.delay(0.4, function()
            table.clear(v30);
            pcall(function()
                v129:Destroy();
            end);
            pcall(function()
                v26:Destroy();
            end);
            pcall(function()
                v91:Destroy();
            end);
            pcall(function()
                script:Destroy();
            end);
        end);
    end
    local v591 = v21(v587, 1, 0.55);
    local v592 = v19("Frame", {Name = "UnloadHolder", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Parent = v127});
    local v593 = v19("Frame", {Name = "Unload", Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, - 2, 1, - 2), BackgroundColor3 = v13.Element, BorderSizePixel = 0, Parent = v592}, {v20(7), v591});
    local v594 = v19("TextLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = v15, TextSize = 14, Text = "Unload", TextColor3 = v587, Parent = v593});
    local v595 = v19("TextButton", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = v593});
    local function v596()
        return v13.Element:Lerp(v587, 0.14);
    end
    v8(v595.MouseEnter, function()
        v18(v593, v17, {BackgroundColor3 = v596()});
        v18(v591, v17, {Transparency = 0.15});
    end);
    v8(v595.MouseLeave, function()
        v18(v593, v17, {BackgroundColor3 = v13.Element});
        v18(v591, v17, {Transparency = 0.55});
    end);
    v8(v595.MouseButton1Click, function()
        if(os.clock() < v589) then
            v590();
            return;
        end
        v589 = os.clock() + 3;
        v594.Text = "Confirm?";
        task.delay(3, function()
            if(not v588 and v594.Parent and(os.clock() >= v589)) then
                v594.Text = "Unload";
            end
        end);
    end);
end);
if not v143 then
    warn("[rweesne] Unload: " .. tostring(v144));
end
