--[[
    Luа Ѕсrіpt Dеоbfuѕсаteԁ Ву LeаkD
    https://leakd.fr
]]

-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/d4r8JDXz at run time
-- [ LeakD ] loader: this script fetches https://pastefy.app/dnpk7tR5/raw at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/bAdrcuP8 at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/ZxFSFZs1 at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/U0NdycvQ at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/X73668/my-script-/refs/heads/main/4-word.txt at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/Gv6RtAmL at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/THEBESTLEADERSHIP/ENDLESS-AURA/refs/heads/main/CUSTOM%20SPAMMER at run time
-- [ LeakD ] loader: this script fetches https://pastefy.app/lFjnNicR/raw at run time
-- [ LeakD ] loader: this script fetches https://pastefy.app/zW8xfgZM/raw at run time
-- [ LeakD ] loader: this script fetches https://pastefy.app/5P5uCCAC/raw at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/m3wpKv3d at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/THEBESTLEADERSHIP/ENDLESS-AURA/refs/heads/main/RANDI%20SPAMMER at run time
-- [ LeakD ] loader: this script fetches https://pastefy.app/TvONqPZs/raw at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/BM0uamrz at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/tLukyENu at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/LmxNcQvt at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/DtJPutfe at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/7QTTJFFa at run time
-- [ LeakD ] loader: this script fetches https://rawscripts.net/raw/Universal-Script-sky-destroyer-V2-AXEZZ-110640 at run time
-- [ LeakD ] loader: this script fetches https://rawscripts.net/raw/Universal-Script-7yd7-I-Emote-Script-48024 at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/VV3ggiki at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/imatul92/Endless-aura-/refs/heads/main/bestbang at run time
-- [ LeakD ] loader: this script fetches https://pastebin.com/raw/gRZJAvD3 at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/imatul92/Admin-tab/refs/heads/main/MULTI at run time
-- [ LeakD ] loader: this script fetches https://raw.githubusercontent.com/X73668/my-script-/refs/heads/main/ENDLESS_XERXES_OX_TAG.lua at run time
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local TextChatService = game:GetService("TextChatService")
local LocalPlayer = Players.LocalPlayer

if not _G.AdminLogs then
	_G.AdminLogs = {}
end

local vector3 = Vector3.new(0, 50, 0)

-- Remove an earlier copy from either possible parent. Delta may place
-- ScreenGuis in PlayerGui when CoreGui parenting is unavailable.
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
for _, guiParent in ipairs({ CoreGui, playerGui }) do
	pcall(function()
		local oldGui = guiParent:FindFirstChild("xerxes_Final")
		if oldGui then
			oldGui:Destroy()
		end
	end)
end

local xerxes_Final = Instance.new("ScreenGui")
xerxes_Final.Name = "xerxes_Final"
xerxes_Final.ResetOnSpawn = false

if
	not pcall(function()
		xerxes_Final.Parent = CoreGui
	end)
		or not xerxes_Final.Parent
then
	xerxes_Final.Parent = playerGui
end

-- XERXES PRO theme palette (visual-only; feature logic is unchanged).
local color = Color3.fromRGB(153, 86, 255)          -- primary purple
local color1 = Color3.fromRGB(10, 10, 16)           -- deep background
local color2 = Color3.fromRGB(245, 242, 255)        -- primary text
local color3 = Color3.fromRGB(80, 230, 160)          -- admin/status green
local surface = Color3.fromRGB(20, 19, 31)
local surface2 = Color3.fromRGB(29, 27, 43)
local muted = Color3.fromRGB(174, 166, 194)
local outline = Color3.fromRGB(76, 62, 103)

-- Keep the panels usable on narrow and short screens without changing controls.
local function addResponsiveScale(guiObject, baseWidth, baseHeight)
    local scale = Instance.new("UIScale")
    scale.Parent = guiObject

    local camera = workspace.CurrentCamera
    local function updateScale()
        if not camera then
            return
        end
        local viewport = camera.ViewportSize
        local widthScale = (viewport.X - 24) / baseWidth
        local heightScale = (viewport.Y - 24) / baseHeight
        scale.Scale = math.clamp(math.min(1, widthScale, heightScale), 0.55, 1)
    end

    updateScale()
    if camera then
        camera:GetPropertyChangedSignal("ViewportSize"):Connect(updateScale)
    end
    return scale
end

-- XERXES logo used by every script ImageLabel/ImageButton.
-- Place xerxes.png in your executor's workspace folder.
-- Executors that support getcustomasset/getsynasset will load it automatically.
-- Otherwise, replace rbxassetid://0 below with your uploaded Roblox image asset ID.
local XERXES_ICON = "rbxassetid://0"
local customAssetLoader = getcustomasset or getsynasset
if type(customAssetLoader) == "function" then
    local ok, assetUri = pcall(function()
        return customAssetLoader("xerxes.png")
    end)
    if ok and type(assetUri) == "string" and assetUri ~= "" then
        XERXES_ICON = assetUri
    else
        warn("[XERXES] Could not load xerxes.png. Check that it is in your executor workspace.")
    end
else
    warn("[XERXES] This executor has no getcustomasset/getsynasset. Set XERXES_ICON to an uploaded Roblox image asset ID.")
end

local function func(arg1)
	task.spawn(function()
		pcall(function()
			if
				TextChatService and TextChatService.ChatVersion == Enum.ChatVersion.TextChatService
			then
				local TextChannels = TextChatService:FindFirstChild("TextChannels")
				if TextChannels then
					local RBXGeneral = TextChannels:FindFirstChild("RBXGeneral")
					if RBXGeneral then
						RBXGeneral:SendAsync(arg1)
					end
				end
			end

			local DefaultChatSystemChatEvents = ReplicatedStorage:FindFirstChild(
				"DefaultChatSystemChatEvents"
			)

			if DefaultChatSystemChatEvents then
				local SayMessageRequest = DefaultChatSystemChatEvents:FindFirstChild(
					"SayMessageRequest"
				)
				if SayMessageRequest then
					SayMessageRequest:FireServer(arg1, "All")
				end
			end
		end)
	end)
end

local function func1(arg1)
	pcall(function()
		local sound = Instance.new("Sound", workspace)
		sound.SoundId = "rbxassetid://" .. (arg1 or "113397864512278")
		sound.Volume = 2
		sound:Play()
		task.spawn(function()
			sound.Ended:Wait()
			sound:Destroy()
		end)
	end)
end

local function func2()
	pcall(function()
		local sound = Instance.new("Sound", workspace)
		sound.SoundId = "rbxassetid://123071085988261"
		sound.Volume = 0.8
		sound:Play()
		task.spawn(function()
			sound.Ended:Wait()
			sound:Destroy()
		end)
	end)
end

local function func3(arg1)
	local flag
	local v1
	local Position
	local Position1
	arg1.InputBegan:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch
		then
			flag = true
			Position = input.Position
			Position1 = arg1.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					flag = false
				end
			end)
		end
	end)
	arg1.InputChanged:Connect(function(input)
		if
			input.UserInputType == Enum.UserInputType.MouseMovement
				or input.UserInputType == Enum.UserInputType.Touch
		then
			v1 = input
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if input == v1 and flag then
			local v2 = input.Position - Position
			arg1.Position = UDim2.new(
				Position1.X.Scale,
				Position1.X.Offset + v2.X,
				Position1.Y.Scale,
				Position1.Y.Offset + v2.Y
			)
		end
	end)
end

local frame = Instance.new("Frame", xerxes_Final)
frame.Name = "XERXESKeyWindow"
frame.Size = UDim2.new(0, 360, 0, 440)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.BackgroundColor3 = color1
frame.BackgroundTransparency = 0.04
frame.BorderSizePixel = 0
frame.ClipsDescendants = true
func3(frame)
addResponsiveScale(frame, 360, 440)
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 16)
local uiStroke = Instance.new("UIStroke", frame)
uiStroke.Thickness = 1.6
uiStroke.Color = color
uiStroke.Transparency = 0.08
local keyGradient = Instance.new("UIGradient", frame)
keyGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 19, 42)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(9, 10, 17)),
})
keyGradient.Rotation = 35
local keyAccent = Instance.new("Frame", frame)
keyAccent.Size = UDim2.new(1, 0, 0, 3)
keyAccent.Position = UDim2.new(0, 0, 0, 0)
keyAccent.BackgroundColor3 = color
keyAccent.BorderSizePixel = 0
local keyAccentGradient = Instance.new("UIGradient", keyAccent)
keyAccentGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 65, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(191, 92, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(105, 80, 255)),
})
local imageLabel = Instance.new("ImageLabel", frame)
imageLabel.Size = UDim2.new(0, 54, 0, 54)
imageLabel.Position = UDim2.new(0.5, -27, 0, 18)
imageLabel.BackgroundTransparency = 1
imageLabel.Image = XERXES_ICON
imageLabel.ScaleType = Enum.ScaleType.Fit
local textButton = Instance.new("TextButton", frame)
textButton.Size = UDim2.new(0, 30, 0, 30)
textButton.Position = UDim2.new(1, -40, 0, 12)
textButton.Text = "×"
textButton.TextSize = 20
textButton.Font = Enum.Font.GothamBold
textButton.BackgroundColor3 = surface2
textButton.TextColor3 = color2
textButton.AutoButtonColor = false
textButton.BorderSizePixel = 0
Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 9)
local closeStroke = Instance.new("UIStroke", textButton)
closeStroke.Color = outline
closeStroke.Transparency = 0.2
textButton.MouseButton1Click:Connect(function()
    func1("113397864512278")
    xerxes_Final:Destroy()
end)
local textLabel = Instance.new("TextLabel", frame)
textLabel.Text = "XERXES 🇮🇲"
textLabel.Size = UDim2.new(1, -30, 0, 34)
textLabel.Position = UDim2.new(0, 15, 0, 78)
textLabel.TextColor3 = color2
textLabel.TextSize = 25
textLabel.Font = Enum.Font.GothamBlack
textLabel.BackgroundTransparency = 1
textLabel.TextXAlignment = Enum.TextXAlignment.Center
local textLabel1 = Instance.new("TextLabel", frame)
textLabel1.Text = "SCRIPT BY CHRIZU 🍁 💀\n\nWELCOME TO XERXES EXCLUSIVE V1 SCRIPT 🎆\nNEECHE KEY DAL😈👇"
textLabel1.Position = UDim2.new(0, 16, 0, 119)
textLabel1.Size = UDim2.new(1, -32, 0, 57)
textLabel1.TextColor3 = muted
textLabel1.TextSize = 11
textLabel1.Font = Enum.Font.GothamMedium
textLabel1.BackgroundTransparency = 1
textLabel1.TextWrapped = true
local textLabel2 = Instance.new("TextLabel", frame)
textLabel2.Text = "ROBLOX ID - CHRIZU_13🍁\nFOLLOW KARLO WRNA ID BAN 💀"
textLabel2.Position = UDim2.new(0, 16, 0, 183)
textLabel2.Size = UDim2.new(1, -32, 0, 43)
textLabel2.TextColor3 = color
textLabel2.TextSize = 12
textLabel2.Font = Enum.Font.GothamBold
textLabel2.BackgroundTransparency = 1
textLabel2.TextWrapped = true
task.spawn(function()
    while task.wait(0.5) do
        if textLabel2 and textLabel2.Parent then
            textLabel2.TextColor3 = textLabel2.TextColor3 == color and color2 or color
        else
            break
        end
    end
end)
local textBox = Instance.new("TextBox", frame)
textBox.Size = UDim2.new(1, -56, 0, 48)
textBox.Position = UDim2.new(0, 28, 0, 245)
textBox.BackgroundColor3 = surface2
textBox.PlaceholderText = "ENTER ACCESS KEY"
textBox.PlaceholderColor3 = muted
textBox.TextColor3 = color2
textBox.Font = Enum.Font.GothamBold
textBox.TextSize = 14
textBox.TextXAlignment = Enum.TextXAlignment.Center
textBox.ClearTextOnFocus = false
textBox.BorderSizePixel = 0
Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 10)
local keyInputStroke = Instance.new("UIStroke", textBox)
keyInputStroke.Color = outline
keyInputStroke.Transparency = 0.15
local textButton1 = Instance.new("TextButton", frame)
textButton1.Size = UDim2.new(0, 190, 0, 48)
textButton1.Position = UDim2.new(0.5, -95, 0, 316)
textButton1.BackgroundColor3 = color
textButton1.Text = "VERIFY ACCESS"
textButton1.TextColor3 = color2
textButton1.TextSize = 13
textButton1.Font = Enum.Font.GothamBlack
textButton1.AutoButtonColor = false
textButton1.BorderSizePixel = 0
Instance.new("UICorner", textButton1).CornerRadius = UDim.new(0, 10)
local verifyGradient = Instance.new("UIGradient", textButton1)
verifyGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(105, 72, 235)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(183, 82, 255)),
})
local keyFooter = Instance.new("TextLabel", frame)
keyFooter.Size = UDim2.new(1, -20, 0, 20)
keyFooter.Position = UDim2.new(0, 10, 1, -28)
keyFooter.BackgroundTransparency = 1
keyFooter.Text = "X E R X E S   •   PRIVATE ACCESS"
keyFooter.TextColor3 = muted
keyFooter.TextSize = 9
keyFooter.Font = Enum.Font.GothamBold


local function func4()
	local v1 = LocalPlayer.Name .. " (" .. LocalPlayer.UserId .. ")"
	local flag = false

	for _, adminLog in pairs(_G.AdminLogs) do
		if adminLog == v1 then
			flag = true
			break
		end
	end

	if not flag then
		table.insert(_G.AdminLogs, v1)
	end

	func(
		[[______________________________________________________________________________________________________________________________________________________________________XERXES PAPA AA GYE...🇮🇲]]
	)
	task.wait(1)
	func(
		[[SCRIPT BY LORD CHRIZU 👅 >>> BACHOOO BHAGNE KA TIME AAGYA...🤣//NO.1 XERXES 🇮🇲 👑/ CHRIZU PAPA KI ENTRY 😎🤟//ANOTHER NAME OF DOMINATION IS XERXES HAS ARRIVED 💥//]]
	)
	task.wait(1)
	func(
		"SCRIPT BY JASAN 👑 X CHRIZU 👑 NOKUN 👑> @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ --------> XERXES V1 🇮🇲 Loaded...☄️"
	)
	task.spawn(function()
		while task.wait(60) do
			print("💿 SCRIPTED BY CHRIZU 🍁💀👑")
		end
	end)
	-- Purple aura layers behind the main menu (visual-only; no feature logic changed).
	local function createMainPanelAura(name, extraPixels, strokeThickness, strokeTransparency, fillTransparency)
		local aura = Instance.new("Frame")
		aura.Name = name
		aura.Size = UDim2.new(0, 520 + extraPixels, 0, 380 + extraPixels)
		aura.AnchorPoint = Vector2.new(0.5, 0.5)
		aura.Position = UDim2.fromScale(0.5, 0.5)
		aura.BackgroundColor3 = Color3.fromRGB(130, 72, 255)
		aura.BackgroundTransparency = fillTransparency
		aura.BorderSizePixel = 0
		aura.Active = false
		aura.Selectable = false
		aura.ZIndex = 1
		aura.Parent = xerxes_Final
		Instance.new("UICorner", aura).CornerRadius = UDim.new(0, 18 + math.floor(extraPixels / 2))
		local auraStroke = Instance.new("UIStroke", aura)
		auraStroke.Color = Color3.fromRGB(174, 112, 255)
		auraStroke.Thickness = strokeThickness
		auraStroke.Transparency = strokeTransparency
		return aura, auraStroke
	end

	local outerAura, outerAuraStroke = createMainPanelAura("XERXESMainAuraOuter", 30, 8, 0.78, 0.96)
	local innerAura, innerAuraStroke = createMainPanelAura("XERXESMainAuraInner", 16, 5, 0.62, 0.98)

	local frame = Instance.new("Frame", xerxes_Final)
	frame.Name = "XERXESMainPanel"
	frame.Size = UDim2.new(0, 520, 0, 380)
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.BackgroundColor3 = color1
	frame.BackgroundTransparency = 0.035
	frame.BorderSizePixel = 0
	frame.ClipsDescendants = true
	func3(frame)
	local mainPanelScale = addResponsiveScale(frame, 520, 380)
	local outerAuraScale = Instance.new("UIScale", outerAura)
	local innerAuraScale = Instance.new("UIScale", innerAura)
	outerAuraScale.Scale = mainPanelScale.Scale
	innerAuraScale.Scale = mainPanelScale.Scale

	local function syncMainPanelAura()
		local panelSize = frame.Size
		for _, aura in ipairs({ outerAura, innerAura }) do
			aura.AnchorPoint = frame.AnchorPoint
			aura.Position = frame.Position
		end
		outerAura.Size = UDim2.new(panelSize.X.Scale, panelSize.X.Offset + 30, panelSize.Y.Scale, panelSize.Y.Offset + 30)
		innerAura.Size = UDim2.new(panelSize.X.Scale, panelSize.X.Offset + 16, panelSize.Y.Scale, panelSize.Y.Offset + 16)
	end

	mainPanelScale:GetPropertyChangedSignal("Scale"):Connect(function()
		outerAuraScale.Scale = mainPanelScale.Scale
		innerAuraScale.Scale = mainPanelScale.Scale
	end)
	frame:GetPropertyChangedSignal("Position"):Connect(syncMainPanelAura)
	frame:GetPropertyChangedSignal("Size"):Connect(syncMainPanelAura)
	frame:GetPropertyChangedSignal("Visible"):Connect(function()
		outerAura.Visible = frame.Visible
		innerAura.Visible = frame.Visible
	end)
	frame.Destroying:Connect(function()
		if outerAura.Parent then outerAura:Destroy() end
		if innerAura.Parent then innerAura:Destroy() end
	end)
	syncMainPanelAura()
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 15)
	local uiStroke = Instance.new("UIStroke", frame)
	uiStroke.Thickness = 1.7
	uiStroke.Color = color
	uiStroke.Transparency = 0.08
	local mainGradient = Instance.new("UIGradient", frame)
	mainGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 19, 39)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(9, 10, 17)),
	})
	mainGradient.Rotation = 35
	local imageLabel = Instance.new("ImageLabel", frame)
	imageLabel.Size = UDim2.new(0, 36, 0, 36)
	imageLabel.Position = UDim2.new(0, 14, 0, 10)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Image = XERXES_ICON
	imageLabel.ScaleType = Enum.ScaleType.Fit
	local textLabel = Instance.new("TextLabel", frame)
	textLabel.Size = UDim2.new(0, 230, 0, 27)
	textLabel.Position = UDim2.new(0, 58, 0, 7)
	textLabel.BackgroundTransparency = 1
	textLabel.Text = "XERXES 🇮🇲"
	textLabel.TextColor3 = color2
	textLabel.TextSize = 21
	textLabel.Font = Enum.Font.GothamBlack
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	local headerSubtitle = Instance.new("TextLabel", frame)
	headerSubtitle.Size = UDim2.new(0, 260, 0, 15)
	headerSubtitle.Position = UDim2.new(0, 59, 0, 33)
	headerSubtitle.BackgroundTransparency = 1
	headerSubtitle.Text = "CONTROL CENTER  •  VERSION 1"
	headerSubtitle.TextColor3 = muted
	headerSubtitle.TextSize = 9
	headerSubtitle.Font = Enum.Font.GothamBold
	headerSubtitle.TextXAlignment = Enum.TextXAlignment.Left
	local frame1 = Instance.new("Frame", frame)
	frame1.Size = UDim2.new(1, -24, 0, 1)
	frame1.Position = UDim2.new(0, 12, 0, 58)
	frame1.BackgroundColor3 = outline
	frame1.BorderSizePixel = 0
	local frame2 = Instance.new("ScrollingFrame", frame)
	frame2.Name = "XERXESTabNavigation"
	frame2.Size = UDim2.new(0, 116, 1, -78)
	frame2.Position = UDim2.new(0, 10, 0, 68)
	frame2.BackgroundColor3 = surface
	frame2.BackgroundTransparency = 0.08
	frame2.BorderSizePixel = 0
	frame2.ScrollBarThickness = 3
	frame2.ScrollBarImageColor3 = color
	frame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
	frame2.CanvasSize = UDim2.new(0, 0, 0, 0)
	frame2.ScrollingDirection = Enum.ScrollingDirection.Y
	frame2.Active = true
	Instance.new("UICorner", frame2).CornerRadius = UDim.new(0, 10)
	local navStroke = Instance.new("UIStroke", frame2)
	navStroke.Color = outline
	navStroke.Transparency = 0.3
	local navPadding = Instance.new("UIPadding", frame2)
	navPadding.PaddingTop = UDim.new(0, 8)
	navPadding.PaddingBottom = UDim.new(0, 8)
	navPadding.PaddingLeft = UDim.new(0, 6)
	navPadding.PaddingRight = UDim.new(0, 6)
	local navLayout = Instance.new("UIListLayout", frame2)
	navLayout.Padding = UDim.new(0, 6)
	navLayout.SortOrder = Enum.SortOrder.LayoutOrder
	local frame3 = Instance.new("Frame", frame)
	frame3.Name = "XERXESPageContainer"
	frame3.Size = UDim2.new(1, -148, 1, -78)
	frame3.Position = UDim2.new(0, 138, 0, 68)
	frame3.BackgroundColor3 = surface
	frame3.BackgroundTransparency = 0.22
	frame3.BorderSizePixel = 0
	Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 10)
	local contentStroke = Instance.new("UIStroke", frame3)
	contentStroke.Color = outline
	contentStroke.Transparency = 0.45

	local function func2()
		local scrollingFrame = Instance.new("ScrollingFrame", frame3)
		scrollingFrame.Size = UDim2.new(1, 0, 1, 0)
		scrollingFrame.BackgroundTransparency = 1
		scrollingFrame.BorderSizePixel = 0
		scrollingFrame.Visible = false
		scrollingFrame.Active = true
		scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
		scrollingFrame.ScrollBarThickness = 3
		scrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
		scrollingFrame.ScrollBarImageColor3 = color
		local pagePadding = Instance.new("UIPadding", scrollingFrame)
		pagePadding.PaddingTop = UDim.new(0, 8)
		pagePadding.PaddingBottom = UDim.new(0, 8)
		pagePadding.PaddingLeft = UDim.new(0, 8)
		pagePadding.PaddingRight = UDim.new(0, 8)
		local uiGridLayout = Instance.new("UIGridLayout", scrollingFrame)
		uiGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
		uiGridLayout.CellSize = UDim2.new(0.47, 0, 0, 42)
		uiGridLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
		return scrollingFrame
	end

	local v2 = func2()
	local v3 = func2()
	local v4 = func2()
	local v5 = func2()
	local v6 = func2()
	local v7 = func2()
	local v8 = func2()
	local v9 = func2()
	local v10 = func2()
	v2.UIGridLayout:Destroy()
	v3.UIGridLayout:Destroy()
	v10.UIGridLayout:Destroy()
	local flag1 = false
	task.spawn(function()
		while task.wait() do
			if flag1 then
				local v1 = tick() % 5 / 5
				uiStroke.Color = Color3.fromHSV(v1, 1, 1)
			end
		end
	end)

	local function func4(text, arg2)
		local textButton = Instance.new("TextButton", frame2)
		textButton.Size = UDim2.new(1, 0, 0, 34)
		textButton.BackgroundColor3 = surface2
		textButton.Text = text
		textButton.TextColor3 = muted
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 10.5
		textButton.TextXAlignment = Enum.TextXAlignment.Left
		textButton.TextWrapped = false
		textButton.AutoButtonColor = false
		textButton.BorderSizePixel = 0
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
		local buttonPadding = Instance.new("UIPadding", textButton)
		buttonPadding.PaddingLeft = UDim.new(0, 8)
		local buttonStroke = Instance.new("UIStroke", textButton)
		buttonStroke.Color = outline
		buttonStroke.Transparency = 0.52
		textButton.MouseButton1Click:Connect(function()
			func1("113397864512278")

			for _, child in pairs(frame3:GetChildren()) do
				if child:IsA("ScrollingFrame") then
					child.Visible = false
				end
			end

			arg2.Visible = true

			for _, child1 in pairs(frame2:GetChildren()) do
				if child1:IsA("TextButton") then
					child1.TextColor3 = muted
					child1.BackgroundColor3 = surface2
					local childStroke = child1:FindFirstChildOfClass("UIStroke")
					if childStroke then
						childStroke.Color = outline
						childStroke.Transparency = 0.52
					end
				end
			end

			textButton.TextColor3 = color2
			textButton.BackgroundColor3 = color
			buttonStroke.Color = color
			buttonStroke.Transparency = 0.08

			if text == "Phonk" then
				flag1 = true
			else
				flag1 = false
				if text == "🛡️ ADMIN" then
					uiStroke.Color = color3
					func1("3308875045")
				else
					uiStroke.Color = color
				end
			end
		end)
	end

	func4("💢CREATOR 💀", v2)
	func4("👑 INFO", v3)
	func4("🌚 TROLL", v4)
	func4("🛡️ SHIELD", v5)
	func4("👺 SPAM", v6)
	func4("Phonk", v8)
	func4("⚡PANELS ☠️", v9)
	func4("📁 OTHER", v7)

	if LocalPlayer.Name == "CHRIZU_13🍁" then
		func4("🛡️ ADMIN", v10)
	end

	v2.Visible = true

	local function func5(text, arg2, arg3, arg4)
		local textButton = Instance.new("TextButton", arg2)
		textButton.BackgroundColor3 = arg4 and color or surface2
		textButton.Text = text
		textButton.TextColor3 = color2
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 10.5
		textButton.TextWrapped = true
		textButton.AutoButtonColor = false
		textButton.BorderSizePixel = 0
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
		local featureStroke = Instance.new("UIStroke", textButton)
		featureStroke.Color = arg4 and color or outline
		featureStroke.Transparency = arg4 and 0.16 or 0.42
		textButton.MouseButton1Click:Connect(function()
			func1("113397864512278")

			if not arg4 then
				textButton:SetAttribute("T", not textButton:GetAttribute("T"))
				local enabled = textButton:GetAttribute("T")
				textButton.BackgroundColor3 = enabled and color or surface2
				textButton.TextColor3 = color2
				featureStroke.Color = enabled and color or outline
				featureStroke.Transparency = enabled and 0.08 or 0.42
			end

			pcall(function()
				arg3(textButton)
			end)
		end)
	end

	local imageLabel1 = Instance.new("ImageLabel", v2)
	imageLabel1.Size = UDim2.new(0, 55, 0, 55)
	imageLabel1.Position = UDim2.new(0.5, -27.5, 0, 8)
	imageLabel1.BackgroundTransparency = 1
	imageLabel1.Image = XERXES_ICON
	local frame4 = Instance.new("Frame", v2)
	frame4.Size = UDim2.new(1, -10, 0, 95)
	frame4.Position = UDim2.new(0, 5, 0, 75)
	frame4.BackgroundColor3 = surface2
	frame4.BackgroundTransparency = 0.25
	frame4.BorderSizePixel = 0
	Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 8)
	local uiStroke1 = Instance.new("UIStroke", frame4)
	uiStroke1.Color = color
	uiStroke1.Thickness = 1.5
	local textLabel1 = Instance.new("TextLabel", frame4)
	textLabel1.Size = UDim2.new(1, 0, 0, 22)
	textLabel1.Position = UDim2.new(0, 0, 0, 4)
	textLabel1.BackgroundTransparency = 1
	textLabel1.Text = "1ST OWNER 🇮🇲"
	textLabel1.TextColor3 = Color3.fromRGB(255, 215, 0)
	textLabel1.TextSize = 14
	textLabel1.Font = Enum.Font.GothamBlack
	local imageLabel2 = Instance.new("ImageLabel", frame4)
	imageLabel2.Size = UDim2.new(0, 48, 0, 48)
	imageLabel2.Position = UDim2.new(0, 12, 0, 32)
	imageLabel2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	imageLabel2.BorderSizePixel = 0
	Instance.new("UICorner", imageLabel2).CornerRadius = UDim.new(1, 0)
	task.spawn(function()
		pcall(function()
			local UserIdFromNameAsync = Players:GetUserIdFromNameAsync("Chriko_17")
			imageLabel2.Image = Players:GetUserThumbnailAsync(
				UserIdFromNameAsync,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size150x150
			)
		end)
	end)
	local textLabel2 = Instance.new("TextLabel", frame4)
	textLabel2.Size = UDim2.new(0, 180, 0, 48)
	textLabel2.Position = UDim2.new(0, 70, 0, 32)
	textLabel2.BackgroundTransparency = 1
	textLabel2.Text = "@Chriko_17"
	textLabel2.TextColor3 = color2
	textLabel2.TextSize = 15
	textLabel2.Font = Enum.Font.GothamBold
	textLabel2.TextXAlignment = Enum.TextXAlignment.Left
	textLabel2.TextYAlignment = Enum.TextYAlignment.Center
	local frame5 = Instance.new("Frame", v2)
	frame5.Size = UDim2.new(1, -10, 0, 95)
	frame5.Position = UDim2.new(0, 5, 0, 180)
	frame5.BackgroundColor3 = surface2
	frame5.BackgroundTransparency = 0.25
	frame5.BorderSizePixel = 0
	Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 8)
	local uiStroke2 = Instance.new("UIStroke", frame5)
	uiStroke2.Color = color
	uiStroke2.Thickness = 1.5
	local textLabel3 = Instance.new("TextLabel", frame5)
	textLabel3.Size = UDim2.new(1, 0, 0, 22)
	textLabel3.Position = UDim2.new(0, 0, 0, 4)
	textLabel3.BackgroundTransparency = 1
	textLabel3.Text = "2ND OWNER 🇮🇲"
	textLabel3.TextColor3 = Color3.fromRGB(255, 215, 0)
	textLabel3.TextSize = 14
	textLabel3.Font = Enum.Font.GothamBlack
	local imageLabel3 = Instance.new("ImageLabel", frame5)
	imageLabel3.Size = UDim2.new(0, 48, 0, 48)
	imageLabel3.Position = UDim2.new(0, 12, 0, 32)
	imageLabel3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	imageLabel3.BorderSizePixel = 0
	Instance.new("UICorner", imageLabel3).CornerRadius = UDim.new(1, 0)
	task.spawn(function()
		pcall(function()
			local UserIdFromNameAsync = Players:GetUserIdFromNameAsync("jasanhaguwaho")
			imageLabel3.Image = Players:GetUserThumbnailAsync(
				UserIdFromNameAsync,
				Enum.ThumbnailType.HeadShot,
				Enum.ThumbnailSize.Size150x150
			)
		end)
	end)
	local textLabel4 = Instance.new("TextLabel", frame5)
	textLabel4.Size = UDim2.new(0, 180, 0, 48)
	textLabel4.Position = UDim2.new(0, 70, 0, 32)
	textLabel4.BackgroundTransparency = 1
	textLabel4.Text = "@jasanhaguwaho"
	textLabel4.TextColor3 = color2
	textLabel4.TextSize = 15
	textLabel4.Font = Enum.Font.GothamBold
	textLabel4.TextXAlignment = Enum.TextXAlignment.Left
	textLabel4.TextYAlignment = Enum.TextYAlignment.Center
	-- Additional creator cards (visual-only; existing feature callbacks remain unchanged).
	local function addExtraCreatorOwner(ownerNumber, username, yOffset)
		local ownerCard = Instance.new("Frame", v2)
		ownerCard.Name = "CreatorOwner" .. tostring(ownerNumber)
		ownerCard.Size = UDim2.new(1, -10, 0, 95)
		ownerCard.Position = UDim2.new(0, 5, 0, yOffset)
		ownerCard.BackgroundColor3 = surface2
		ownerCard.BackgroundTransparency = 0.25
		ownerCard.BorderSizePixel = 0
		Instance.new("UICorner", ownerCard).CornerRadius = UDim.new(0, 8)

		local ownerCardStroke = Instance.new("UIStroke", ownerCard)
		ownerCardStroke.Color = color
		ownerCardStroke.Thickness = 1.5

		local ownerTitle = Instance.new("TextLabel", ownerCard)
		ownerTitle.Name = "OwnerTitle"
		ownerTitle.Size = UDim2.new(1, 0, 0, 22)
		ownerTitle.Position = UDim2.new(0, 0, 0, 4)
		ownerTitle.BackgroundTransparency = 1
		local creatorTitles = {
			[3] = "3RD OWNER 🇮🇲",
			[4] = "ADMIN OF XERXES 🇮🇲",
			[5] = "DEVELOPER OF XERXES 🇮🇲"
		}
		ownerTitle.Text = creatorTitles[ownerNumber] or ("OWNER " .. tostring(ownerNumber))
		ownerTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
		ownerTitle.TextSize = 14
		ownerTitle.Font = Enum.Font.GothamBlack

		local ownerAvatar = Instance.new("ImageLabel", ownerCard)
		ownerAvatar.Name = "OwnerAvatar"
		ownerAvatar.Size = UDim2.new(0, 48, 0, 48)
		ownerAvatar.Position = UDim2.new(0, 12, 0, 32)
		ownerAvatar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		ownerAvatar.BorderSizePixel = 0
		ownerAvatar.ScaleType = Enum.ScaleType.Crop
		Instance.new("UICorner", ownerAvatar).CornerRadius = UDim.new(1, 0)

		local avatarStroke = Instance.new("UIStroke", ownerAvatar)
		avatarStroke.Color = color
		avatarStroke.Thickness = 1.5

		local ownerUsername = Instance.new("TextLabel", ownerCard)
		ownerUsername.Name = "OwnerUsername"
		ownerUsername.Size = UDim2.new(0, 180, 0, 48)
		ownerUsername.Position = UDim2.new(0, 70, 0, 32)
		ownerUsername.BackgroundTransparency = 1
		ownerUsername.Text = "@" .. username
		ownerUsername.TextColor3 = color2
		ownerUsername.TextSize = 15
		ownerUsername.Font = Enum.Font.GothamBold
		ownerUsername.TextXAlignment = Enum.TextXAlignment.Left
		ownerUsername.TextYAlignment = Enum.TextYAlignment.Center

		task.spawn(function()
			local userIdSuccess, userId = pcall(function()
				return Players:GetUserIdFromNameAsync(username)
			end)
			if not userIdSuccess or not userId or not ownerAvatar.Parent then
				return
			end

			local thumbnailSuccess, thumbnail = pcall(function()
				return Players:GetUserThumbnailAsync(
					userId,
					Enum.ThumbnailType.HeadShot,
					Enum.ThumbnailSize.Size150x150
				)
			end)
			if thumbnailSuccess and thumbnail and ownerAvatar.Parent then
				ownerAvatar.Image = thumbnail
			end
		end)
	end

	addExtraCreatorOwner(3, "iblame_overlords", 285)
	addExtraCreatorOwner(4, "GARRA_19999", 390)
	addExtraCreatorOwner(5, "EA_ASTXR", 495)
	local imageLabel4 = Instance.new("ImageLabel", v3)
	imageLabel4.Size = UDim2.new(0, 65, 0, 65)
	imageLabel4.Position = UDim2.new(0.5, -32.5, 0, 5)
	imageLabel4.BackgroundTransparency = 1
	imageLabel4.Image = XERXES_ICON
	local textLabel5 = Instance.new("TextLabel", v3)
	textLabel5.Size = UDim2.new(1, 0, 1, -75)
	textLabel5.Position = UDim2.new(0, 0, 0, 75)
	textLabel5.BackgroundTransparency = 1
	textLabel5.TextColor3 = color2
	textLabel5.TextSize = 11.5
	textLabel5.Font = Enum.Font.GothamBold
	textLabel5.TextXAlignment = Enum.TextXAlignment.Left
	textLabel5.TextYAlignment = Enum.TextYAlignment.Top
	textLabel5.Text =
		"SCRIPT NAME - XERXES 🇮🇲\n__________________________________________\nSCRIPT BY: CHRIZU 🗽👑\nROBLOX  ID: CHRIZU_13🍁\n\nFAMOUS PAPA: CHRIZU 🍁 💀\nTHE-OWNER OF [XERXES 🇮🇲]\nTHIS SCRIPT EXCLUSIVE FOR XERXES MEMBERS 🎇\n__________________________________________\nORSABSE ACHI BAAT NEW SMITH KA NO.ONE GUNDA XERXES HAI😈👇"
	local textBox = Instance.new("TextBox", v4)
	textBox.Size = UDim2.new(0.98, 0, 0, 42)
	textBox.PlaceholderText = "SEARCH PLAYER / TARGET NAME..."
	textBox.PlaceholderColor3 = muted
	textBox.BackgroundColor3 = surface2
	textBox.TextColor3 = color2
	textBox.Font = Enum.Font.GothamMedium
	textBox.TextSize = 11
	textBox.TextXAlignment = Enum.TextXAlignment.Center
	textBox.ClearTextOnFocus = false
	textBox.BorderSizePixel = 0
	Instance.new("UICorner", textBox).CornerRadius = UDim.new(0, 8)
	local targetStroke = Instance.new("UIStroke", textBox)
	targetStroke.Color = outline
	targetStroke.Transparency = 0.35

	local function func6()
		local v1 = textBox.Text:lower()

		if v1 == "" then
			return nil
		end

		for _, player in pairs(Players:GetPlayers()) do
			if
				player ~= LocalPlayer
					and (player.Name:lower():find(v1) or player.DisplayName:lower():find(v1))
			then
				return player
			end
		end

		return nil
	end

	func5(
		"🛑 Stop All",
		v4,
		function()
			_G.Loop = false
			_G.Fly = false

			if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
				LocalPlayer.Character.Humanoid.Sit = false
			end

			_G.InfJump = false
		end,
		true
	)
	func5(
		"👁️ View",
		v4,
		function(arg1)
			local v1 = func6()
			if
				arg1:GetAttribute("T")
					and v1
					and v1.Character
					and v1.Character:FindFirstChild("Humanoid")
			then
				workspace.CurrentCamera.CameraSubject = v1.Character.Humanoid
			elseif LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
				workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
			end
		end
	)
	func5(
		"🚀 Goto",
		v4,
		function()
			local v1 = func6()
			if
				v1
					and v1.Character
					and v1.Character:FindFirstChild("HumanoidRootPart")
					and LocalPlayer.Character
					and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
			then
				LocalPlayer.Character.HumanoidRootPart.CFrame = v1.Character.HumanoidRootPart.CFrame
			end
		end,
		true
	)
	func5(
		"🍆 Bang",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("HumanoidRootPart")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.HumanoidRootPart.CFrame
							* CFrame.new(0, 0, 1.1 + math.sin(tick() * 30) * 0.7)
				end

				task.wait()
			end
		end
	)
	func5(
		"🍑 Front Bang",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("HumanoidRootPart")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.HumanoidRootPart.CFrame
							* CFrame.new(0, 0, -1.1 - math.sin(tick() * 30) * 0.7)
							* CFrame.Angles(0, math.pi, 0)
				end

-- https://leakd.fr
				task.wait()
			end
		end
	)
	func5(
		"🧒 Headsit",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("Head")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.Head.CFrame * CFrame.new(0, 0.5, 0)
					if LocalPlayer.Character:FindFirstChild("Humanoid") then
						LocalPlayer.Character.Humanoid.Sit = true
					end
				end

				task.wait()
			end
		end
	)
	func5(
		"🦒 Front Headsit",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("Head")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.Head.CFrame
							* CFrame.new(0, 0.5, -0.6)
							* CFrame.Angles(0, math.pi, 0)
					if LocalPlayer.Character:FindFirstChild("Humanoid") then
						LocalPlayer.Character.Humanoid.Sit = true
					end
				end

				task.wait()
			end
		end
	)
	func5(
		"⬇️ Down",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("HumanoidRootPart")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.HumanoidRootPart.CFrame * CFrame.new(0, -1.5, 0)
				end

				task.wait()
			end
		end
	)
	func5(
		"👅 Suck",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("HumanoidRootPart")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.HumanoidRootPart.CFrame
							* CFrame.new(0, -1.2, -0.8)
							* CFrame.Angles(5156.620156177409, 0, 0)
				end

				task.wait()
			end
		end
	)
	func5(
		"🦟 Moskito Annoy",
		v4,
		function(arg1)
			_G.Loop = arg1:GetAttribute("T")
			while _G.Loop do
				local v1 = func6()

				if
					v1
						and v1.Character
						and v1.Character:FindFirstChild("Head")
						and LocalPlayer.Character
						and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
				then
					LocalPlayer.Character.HumanoidRootPart.CFrame =
						v1.Character.Head.CFrame
							* CFrame.new(math.random(-2, 2), 1, math.random(-2, 2))
				end

				task.wait()
			end
		end
	)
	func5(
		"🛡️ Anti Void",
		v5,
		function(arg1)
			task.spawn(function()
				while arg1:GetAttribute("T") do
					if
						LocalPlayer.Character
							and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					then
						local HumanoidRootPart = LocalPlayer.Character.HumanoidRootPart
						if HumanoidRootPart.Position.Y < -50 then
							HumanoidRootPart.CFrame = CFrame.new(vector3)
						end
					end
					task.wait(0.1)
				end
			end)
		end
	)
	func5(
		"ANTI BANG🛡️",
		v5,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/d4r8JDXz"))()
		end,
		true
	)
	func5(
		"🛡️ Anti Sit",
		v5,
		function(arg1)
			task.spawn(function()
				while arg1:GetAttribute("T") do
					if
						LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
					then
						LocalPlayer.Character.Humanoid.Sit = false
					end
					task.wait()
				end
			end)
		end
	)
	func5(
		"🛡️ Anti AFK",
		v5,
		function()
			pcall(function()
				game:GetService("VirtualUser"):ClickButton2(Vector2.new())
			end)
		end,
		true
	)
	func5(
		"🛡️ Anti Fling",
		v5,
		function(arg1)
			task.spawn(function()
				while arg1:GetAttribute("T") do
					if
						LocalPlayer.Character
							and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					then
						LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.zero
						LocalPlayer.Character.HumanoidRootPart.RotVelocity = Vector3.zero
					end
					task.wait()
				end
			end)
		end
	)
	func5(
		"👑 XERXES SPAMMER V1 👑",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/HpCbSMAh"))()
		end,
		true
	)
	func5(
		"🇦🇱 JASAN X CHRIZU 🇦🇱",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/k26xemLq"))()
		end,
		true
	 )
	func5(
		"👑 XERXES SPAMMER V2 👑",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/m8HRfs0T"))()
		end,
		true
	)
	func5(
		"🇦🇱 MAIKEY X CHRIZU 🇦🇱",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/gCtZrCWw"))()
		end,
		true
    )
	func5(
		"👑 XERXES SPAMMER V3 👑",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/VgX548Bw"))()
		end,
		true
	)
	func5(
		"🇦🇱 NOKUN X CHRIZU 🇦🇱",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/p1c1qxcD"))()
		end,
		true
    )
	func5(
		"2 TARGET SPAMMER 💥",
		v6,
		function()
			loadstring(game:HttpGet("https://pastefy.app/pbm2I2dI/raw"))()
		end,
		true
	)
	func5(
		"3 TARGET SPAMMER 💥",
		v6,
		function()
			loadstring(game:HttpGet("https://pastefy.app/VDbtTYQ3/raw"))()
		end,
		true
	)
	func5(
		"CHRIZU RAGE MODE 💀",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/LRXMHUTR"))()
		end,
		true
	)
	func5(
		"JASAN RAGE MODE 💀",
		v6,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/0tVwCyvQ"))()
		end,
		true
	)
	func5(
		"CUSTOM NAME SPAMMER  V1🗣️",
		v6,
		function()
		    func("🇮🇲 XERXES SPAMMER 🗣️V1 LOADED __________________//_________________________//___________________________//_____________________________//___________________")
			loadstring(game:HttpGet("https://pastefy.app/5tRWFjSb/raw"))()
		end,
		true
	)
	func5(
		"CUSTOM NAME SPAMMER  V2🗣️",
		v6,
		function()
		    func("🇮🇲 XERXES SPAMMER 🗣️V2 LOADED __________________//_________________________//___________________________//_____________________________//___________________")
			loadstring(game:HttpGet("https://pastefy.app/cJgiBVFE/raw"))()
		end,
		true
	)
	func5(
		"CUSTOM NAME SPAMMER  V3🗣️",
		v6,
		function()
		    func("🇮🇲 XERXES SPAMMER 🗣️V3 LOADED __________________//_________________________//___________________________//_____________________________//___________________")
			loadstring(game:HttpGet("https://pastefy.app/z7VI7RJ8/raw"))()
		end,
		true
	)

	func5(
		"ADMIN BANG ",
		v7,
		function()
			loadstring(game:HttpGet("https://pastefy.app/TvONqPZs/raw"))()
		end,
		true
	)
	func5(
		"ANTIBANG PANEL 💀🛡️",
		v7,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/BM0uamrz"))()
		end,
		true
	)
	func5(
		"⚡ Speed 300",
		v7,
		function(arg1)
			if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
				LocalPlayer.Character.Humanoid.WalkSpeed = arg1:GetAttribute("T") and 300 or 16
			end
		end
	)
	func5(
		"🆙 Fly Jump",
		v7,
		function(arg1)
			_G.InfJump = arg1:GetAttribute("T")
		end
	)
	UserInputService.JumpRequest:Connect(function()
		if
			_G.InfJump
				and LocalPlayer.Character
				and LocalPlayer.Character:FindFirstChild("Humanoid")
		then
			LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)
	func5(
		"🌀 Spin 300",
		v7,
		function(arg1)
			task.spawn(function()
				while arg1:GetAttribute("T") do
					if
						LocalPlayer.Character
							and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					then
						local HumanoidRootPart = LocalPlayer.Character.HumanoidRootPart
						HumanoidRootPart.CFrame =
							HumanoidRootPart.CFrame * CFrame.Angles(0, 1145.9155902616465, 0)
					end
					task.wait()
				end
			end)
		end
	)
	func5(
		"XERXES EMOTE ♦️",
		v7,
		function()
	         		loadstring(
			game:HttpGet(
				"https://raw.githubusercontent.com/Gazer-Ha/Gaze-stuff/refs/heads/main/Gaze%20emote"
			)
		)()
		end,
		true
	)
	func5(
		"👻 Noclip",
		v7,
		function(arg1)
			RunService.Stepped:Connect(function()
				if arg1:GetAttribute("T") and LocalPlayer.Character then
					for _, child in pairs(LocalPlayer.Character:GetChildren()) do
						if child:IsA("BasePart") then
							child.CanCollide = false
						end
					end
				end
			end)
		end
	)
	func5(
		"AIR WALK 🍃",
		v7,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/tLukyENu"))()
		end,
		true
	)
	func5(
		"XERXES POWER🧧",
		v7,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/LmxNcQvt"))()
		end,
		true
	)
	func5(
		"HIDE BUTTONS 🔘",
		v7,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/DtJPutfe"))()
		end,
		true
	)
	func5(
		"🥷 Copy Ninja",
		v7,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/7QTTJFFa"))()
		end,
		true
	)
	func5(
		"🪓 Sky Destroyer",
		v7,
		function()
			loadstring(
				game:HttpGet(
					"https://rawscripts.net/raw/Universal-Script-sky-destroyer-V2-AXEZZ-110640"
				)
			)()
		end,
		true
	)
	func5(
		"🎭 Emote Name",
		v7,
		function()
			pcall(function()
				loadstring(
					game:HttpGet(
						"https://rawscripts.net/raw/Universal-Script-7yd7-I-Emote-Script-48024"
					)
				)()
			end)
		end,
		true
	)
	func5(
		"🔄 Rejoin",
		v7,
		function()
			TeleportService:Teleport(game.PlaceId, LocalPlayer)
		end,
		true
	)
	func5(
		"👑MULTI-TARGET BANG👑 ( LESS STICK )",
		v9,
		function()
			-- Use this script's chat helper: func() sends announcements.
			-- func1() is reserved for the UI sound effect in this script.
			func(
				"CHRIZU 👅 MULTI-TARGET BANG LOADED 💀 ---//---MULTI TARGET AK SATH PELU 💀🔥----||----TARGET BHI BOLEGA XERXES PAPA SORRY 🥶😹--------------///---------------EXECUTED BY CHRIZU 💥"
			)

			task.spawn(function()
				local fetchOK, source = pcall(function()
					return game:HttpGet("https://pastefy.app/jUOoUjWo/raw")
				end)

				if not fetchOK or type(source) ~= "string" or source == "" then
					warn("[XERXES] BEST BANG could not download: " .. tostring(source))
					return
				end

				if type(loadstring) ~= "function" then
					warn("[XERXES] BEST BANG cannot run: loadstring is unavailable in this executor.")
					return
				end

				local compileOK, bangChunk, compileError = pcall(loadstring, source)
				if not compileOK or type(bangChunk) ~= "function" then
					warn("[XERXES] BEST BANG compile error: " .. tostring(compileOK and compileError or bangChunk))
					return
				end

				local runOK, runError = pcall(bangChunk)
				if not runOK then
					warn("[XERXES] BEST BANG runtime error: " .. tostring(runError))
				end
			end)
		end,
		true
	)
	func5(
		"SINGLE-TARGET MOUTH/BACK BANG👅",
		v9,
		function()
			-- Fetch and compile the external script before starting it.
			local fetchOK, source = pcall(function()
				return game:HttpGet("https://pastebin.com/raw/fBbRKkrW")
			end)

			if not fetchOK or type(source) ~= "string" or source == "" then
				warn("[XERXES] BEST BANG could not download: " .. tostring(source))
				return
			end

			local compileOK, bangChunk, compileError = pcall(loadstring, source)
			if not compileOK or type(bangChunk) ~= "function" then
				warn("[XERXES] BEST BANG compile error: " .. tostring(compileOK and compileError or bangChunk))
				return
			end

			-- Run separately so a long-running script does not freeze the panel callback.
			task.spawn(function()
				local runOK, runError = pcall(bangChunk)
				if not runOK then
					warn("[XERXES] BEST BANG runtime error: " .. tostring(runError))
				end
			end)
		end,
		true
	)
	func5(
		"MULTI-TARGET MOUTH/BACK BANG💀 [ BEST TO USE👑 ]",
		v9,
		function()
			-- Download, compile, and run the V2 script without blocking the panel callback.
			local fetchOK, source = pcall(function()
				return game:HttpGet("https://pastebin.com/raw/U8jUQnM4")
			end)

			if not fetchOK or type(source) ~= "string" or source == "" then
				warn("[XERXES] BEST BANG V2 could not download: " .. tostring(source))
				return
			end

			if type(loadstring) ~= "function" then
				warn("[XERXES] BEST BANG V2 cannot run: loadstring is unavailable in this executor.")
				return
			end

			local compileOK, bangV2Chunk, compileError = pcall(loadstring, source)
			if not compileOK or type(bangV2Chunk) ~= "function" then
				warn("[XERXES] BEST BANG V2 compile error: " .. tostring(compileOK and compileError or bangV2Chunk))
				return
			end

			task.spawn(function()
				local runOK, runError = pcall(bangV2Chunk)
				if not runOK then
					warn("[XERXES] BEST BANG V2 runtime error: " .. tostring(runError))
				end
			end)
		end,
		true
	)	
	func5(
		"⚔️ XERXES BANG PANEL ",
		v9,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/gRZJAvD3"))()
		end,
		true
	)
	func5(
		"👑CHRIZU BANG [BEST TO USE]👑",
		v9,
		function()
			-- Fetch and compile first so network or syntax errors can be reported.
			local compileOK, bangScript = pcall(function()
				local source = game:HttpGet("https://pastefy.app/pe6SJNBc/raw")
				return assert(loadstring(source))
			end)

			if not compileOK then
				warn("[XERXES] BEST BANG CLONE could not load: " .. tostring(bangScript))
				return
			end

			-- Run downloaded code separately so a long-running loop cannot block this button.
			task.spawn(function()
				local runOK, runError = pcall(bangScript)
				if not runOK then
					warn("[XERXES] BEST BANG CLONE runtime error: " .. tostring(runError))
				end
			end)

			-- Three independent announcements, with no intentional wait between them.
			func("ᴄʜʀɪᴢᴜ 🍁ʙᴇꜱᴛ ʙᴀɴɢ ʟᴏᴀᴅᴇᴅ 👑")
			func("ᴛᴀʀɢᴇᴛ ʙʜᴀɢɴᴇ ᴋᴇ ʟɪʏᴇ ʀᴇᴀᴅʏ ʜᴏᴊᴀ🥶🤣")
			func("ʙᴇꜱᴛ ʙᴀɴɢ ᴇxᴇᴄᴜᴛᴇᴅ ʙʏ ᴄʜʀɪᴢᴜ 🍁🇮🇲")
		end,
		true
	)
	func5(
		"🔥MULTIBANG",
		v9,
		function()
			loadstring(
				game:HttpGet(
					"https://raw.githubusercontent.com/imatul92/Admin-tab/refs/heads/main/MULTI"
				)
			)()
		end,
		true
	)
	func5(
		"⚡ANTIBANG PANEL",
		v9,
		function()
			loadstring(game:HttpGet("https://pastebin.com/raw/kfAa3sD3"))()
		end,
		true
	)
	local v11

	local function func7(text, arg2)
		local textButton = Instance.new("TextButton", v8)
		textButton.BackgroundColor3 = surface2
		textButton.Text = "PHONK  " .. text
		textButton.TextColor3 = color2
		textButton.Font = Enum.Font.GothamBold
		textButton.TextSize = 12
		textButton.AutoButtonColor = false
		textButton.BorderSizePixel = 0
		Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
		local phonkStroke = Instance.new("UIStroke", textButton)
		phonkStroke.Color = outline
		phonkStroke.Transparency = 0.35
		task.spawn(function()
			while task.wait() do
				if textButton and textButton.Parent then
					if textButton:GetAttribute("Disco") then
						textButton.BackgroundColor3 = Color3.fromHSV(tick() % 2 / 2, 0.8, 1)
					else
						textButton.BackgroundColor3 = surface2
					end
				else
					break
				end
			end
		end)
		textButton.MouseButton1Click:Connect(function()
			func1("113397864512278")
			if v11 == arg2 then
				v11 = nil

				for _, child in pairs(workspace:GetChildren()) do
					if child:IsA("Sound") and child.Name == "PhonkSound" then
						child:Destroy()
					end
				end

				for _, child1 in pairs(v8:GetChildren()) do
					if child1:IsA("TextButton") then
						child1:SetAttribute("Disco", false)
					end
				end
			else
				for _, child2 in pairs(workspace:GetChildren()) do
					if child2:IsA("Sound") and child2.Name == "PhonkSound" then
						child2:Destroy()
					end
				end

				for _, child3 in pairs(v8:GetChildren()) do
					if child3:IsA("TextButton") then
						child3:SetAttribute("Disco", false)
					end
				end

				textButton:SetAttribute("Disco", true)
				local phonkSound = Instance.new("Sound", workspace)
				phonkSound.Name = "PhonkSound"
				phonkSound.SoundId = "rbxassetid://" .. arg2
				phonkSound.Volume = 3
				phonkSound:Play()
				v11 = arg2
				task.spawn(function()
					phonkSound.Ended:Wait()
					if v11 == arg2 then
						textButton:SetAttribute("Disco", false)
						v11 = nil
						phonkSound:Destroy()
					end
				end)
			end
		end)
	end

	func7("1", "139435437308948")
	func7("2", "137787889626447")
	func7("3", "138864288968383")
	func7("4", "130973511966646")
	func7("5", "135674024616225")
	func7("6", "137152491110539")
	func7("7", "139606677237480")
	func7("8", "139825057894568")
	func7("9", "140292910030604")
	func7("10", "137466127206691")
	func7("11", "139638751795258")
	local textLabel6 = Instance.new("TextLabel", v10)
	textLabel6.Size = UDim2.new(1, 0, 1, 0)
	textLabel6.BackgroundTransparency = 1
	textLabel6.TextColor3 = color3
	textLabel6.TextSize = 12
	textLabel6.Font = Enum.Font.GothamMedium
	textLabel6.TextXAlignment = Enum.TextXAlignment.Left
	textLabel6.TextYAlignment = Enum.TextYAlignment.Top
	RunService.Heartbeat:Connect(function()
		if v10.Visible then
			local str = "[ MASTER ADMIN ACCESS ]\n--- ACTIVE USERS ---\n"

			for _, adminLog in pairs(_G.AdminLogs) do
				str = str .. "> " .. adminLog .. "\n"
			end

			textLabel6.Text = str
		end
	end)
	local imageButton = Instance.new("ImageButton", xerxes_Final)
	imageButton.Size = UDim2.new(0, 52, 0, 52)
	imageButton.Position = UDim2.new(0, 12, 0.5, -26)
	imageButton.BackgroundColor3 = surface
	imageButton.BackgroundTransparency = 0.08
	imageButton.BorderSizePixel = 0
	imageButton.Image = XERXES_ICON
	imageButton.ScaleType = Enum.ScaleType.Fit
	Instance.new("UICorner", imageButton).CornerRadius = UDim.new(1, 0)
	local launcherStroke = Instance.new("UIStroke", imageButton)
	launcherStroke.Color = color
	launcherStroke.Thickness = 1.5
	launcherStroke.Transparency = 0.08
	func3(imageButton)
	imageButton.MouseButton1Click:Connect(function()
		func1("113397864512278")
		frame.Visible = not frame.Visible
	end)
end

textButton1.MouseButton1Click:Connect(function()
	if textBox.Text == "OX🇮🇲" then
		func1("113397864512278")

		if frame then
			frame:Destroy()
		end

		task.spawn(function()
			pcall(function()
				local tagScript = game:HttpGet(
					"https://raw.githubusercontent.com/X73668/my-script-/refs/heads/main/ENDLESS_XERXES_OX_TAG.lua"
				)
				-- Stop a previous HUD instance and clear either spelling of its GUI name.
				if type(_G.XERXESKillSwitch) == "function" then
					pcall(_G.XERXESKillSwitch)
				end
				local oldPlayerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
				if oldPlayerGui then
					for _, oldName in ipairs({ "XerxesHUD", "XERXESHUD" }) do
						local oldHud = oldPlayerGui:FindFirstChild(oldName)
						if oldHud then oldHud:Destroy() end
					end
				end
				-- Replace the old logo in the separately downloaded HUD and overhead tag.
				tagScript = tagScript:gsub("rbxassetid://129299711445020", function()
					return XERXES_ICON
				end)
				-- Fix case mismatch so future executions can clean up the same HUD.
				tagScript = tagScript:gsub('hud.Name = "XerxesHUD"', 'hud.Name = "XERXESHUD"')
				-- Recolour only the PLAYER OVERHEAD TAG accents from red to purple.
				local tagStart = tagScript:find("-- ===== OVERHEAD TEXT TAG =====", 1, true)
				local renderStart = tagStart and tagScript:find("-- XERXES RENDERING", tagStart, true)
				if tagStart and renderStart then
					local overheadTag = tagScript:sub(tagStart, renderStart - 1)
					overheadTag = overheadTag:gsub("Color3%.fromRGB%(200, 0, 0%)", "Color3.fromRGB(128, 0, 255)")
					tagScript = tagScript:sub(1, tagStart - 1) .. overheadTag .. tagScript:sub(renderStart)
				end
				-- Recolour only the XERXES particle aura; preserve emitter settings and animation logic.
				local fxStart = tagScript:find("-- XERXES RENDERING", 1, true)
				local fxEnd = fxStart and tagScript:find("-- Safe Idle Animation Player Setup", fxStart, true)
				if fxStart and fxEnd then
					local auraFx = tagScript:sub(fxStart, fxEnd - 1)
					local auraColors = {
						["Color3.fromRGB(255, 50, 50)"] = "Color3.fromRGB(190, 100, 255)",
						["Color3.fromRGB(220, 0, 0)"] = "Color3.fromRGB(135, 45, 225)",
						["Color3.fromRGB(255, 100, 100)"] = "Color3.fromRGB(225, 175, 255)",
						["Color3.fromRGB(120, 0, 0)"] = "Color3.fromRGB(80, 0, 145)",
						["Color3.fromRGB(255, 0, 0)"] = "Color3.fromRGB(190, 80, 255)",
						["Color3.fromRGB(180, 0, 0)"] = "Color3.fromRGB(130, 35, 215)",
						["Color3.fromRGB(80, 0, 0)"] = "Color3.fromRGB(65, 0, 120)",
						["Color3.fromRGB(50, 0, 0)"] = "Color3.fromRGB(75, 35, 110)",
						["Color3.fromRGB(15, 0, 0)"] = "Color3.fromRGB(28, 10, 48)",
						["Color3.fromRGB(255, 40, 40)"] = "Color3.fromRGB(195, 105, 255)",
						["Color3.fromRGB(150, 0, 0)"] = "Color3.fromRGB(95, 0, 165)",
					}
					for oldColor, newColor in pairs(auraColors) do
						auraFx = auraFx:gsub(oldColor:gsub("([%(%)%.%-])", "%%%1"), newColor)
					end
					tagScript = tagScript:sub(1, fxStart - 1) .. auraFx .. tagScript:sub(fxEnd)
				end
                -- Restyle only the top-right status strip (FPS, Ping, toggles, clock).
                -- Its click handlers, state values, update loops and metrics are untouched.
                local hudStart = tagScript:find("-- HUD BAR LAYOUT", 1, true)
                local hudEnd = hudStart and tagScript:find("-- Toggles Connection", hudStart, true)
                if hudStart and hudEnd then
                    local hudSource = tagScript:sub(hudStart, hudEnd - 1)

                    local function replaceHudText(source, oldText, newText)
                        local first = source:find(oldText, 1, true)
                        if not first then return source end
                        return source:sub(1, first - 1) .. newText .. source:sub(first + #oldText)
                    end

                    -- Premium dark-plum glass base with a soft violet edge.
                    hudSource = replaceHudText(hudSource,
                        "bar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)",
                        "bar.BackgroundColor3 = Color3.fromRGB(16, 11, 27)")
                    hudSource = replaceHudText(hudSource,
                        "bar.BackgroundTransparency = 0.45",
                        "bar.BackgroundTransparency = 0.12")
                    hudSource = replaceHudText(hudSource,
                        "barCorner.CornerRadius = UDim.new(0, 6)",
                        "barCorner.CornerRadius = UDim.new(0, 9)")
                    hudSource = replaceHudText(hudSource,
                        "barStroke.Color = Color3.fromRGB(200, 0, 0)",
                        "barStroke.Color = Color3.fromRGB(166, 105, 255)")
                    hudSource = replaceHudText(hudSource,
                        "barStroke.Thickness = 1.2",
                        "barStroke.Thickness = 1.5")
                    hudSource = replaceHudText(hudSource,
                        "bar.Parent = sliderFrame",
                        [[bar.Parent = sliderFrame
local barGradient = Instance.new("UIGradient")
barGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(33, 19, 54)),
    ColorSequenceKeypoint.new(0.52, Color3.fromRGB(13, 13, 24)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(39, 21, 61)),
})
barGradient.Rotation = 0
barGradient.Parent = bar]])

                    -- Individual status chips: matching dark-violet surfaces and readable text.
                    hudSource = replaceHudText(hudSource,
                        "box.BackgroundColor3 = Color3.fromRGB(0, 0, 0)",
                        "box.BackgroundColor3 = Color3.fromRGB(24, 18, 38)")
                    hudSource = replaceHudText(hudSource,
                        "box.BackgroundTransparency = 0.25",
                        "box.BackgroundTransparency = 0.08")
                    hudSource = replaceHudText(hudSource,
                        "box.Parent = bar",
                        [[box.Parent = bar
    local chipGradient = Instance.new("UIGradient")
    chipGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 24, 51)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 15, 29)),
    })
    chipGradient.Rotation = 90
    chipGradient.Parent = box]])
                    hudSource = replaceHudText(hudSource,
                        "corner.CornerRadius = UDim.new(0, 4)",
                        "corner.CornerRadius = UDim.new(0, 7)")
                    hudSource = replaceHudText(hudSource,
                        "stroke.Color = Color3.fromRGB(200, 0, 0)",
                        "stroke.Color = Color3.fromRGB(112, 82, 160)")
                    hudSource = replaceHudText(hudSource,
                        "stroke.Thickness = 1",
                        "stroke.Thickness = 1")
                    hudSource = replaceHudText(hudSource,
                        "label.TextColor3 = Color3.fromRGB(210, 0, 0)",
                        "label.TextColor3 = Color3.fromRGB(231, 218, 255)")
                    hudSource = replaceHudText(hudSource,
                        "label.TextSize = 10",
                        "label.TextSize = 11")
                    hudSource = replaceHudText(hudSource,
                        "barLayout.Padding = UDim.new(0, 4)",
                        "barLayout.Padding = UDim.new(0, 5)")
                    hudSource = replaceHudText(hudSource,
                        "layout.Padding = UDim.new(0, 3)",
                        "layout.Padding = UDim.new(0, 4)")

                    tagScript = tagScript:sub(1, hudStart - 1) .. hudSource .. tagScript:sub(hudEnd)
                end
				tagScript = tagScript:gsub("Eɴᴅʟᴇss XERXES: Usᴇʀ", "🇮🇲 XERXES: Usᴇʀ")
				loadstring(tagScript)()
			end)
			func4()
			-- Play the supplied confirmation sound after the main XERXES UI is created.
			-- Playback errors are isolated so they cannot interrupt script startup.
			pcall(function()
				local acceptedSound = Instance.new("Sound")
				acceptedSound.Name = "XERXESKeyAcceptedSound"
				acceptedSound.SoundId = "rbxassetid://134221404163409"
				acceptedSound.Volume = 1
				acceptedSound.Parent = game:GetService("SoundService")
				acceptedSound:Play()
				task.delay(7, function()
					if acceptedSound and acceptedSound.Parent then
						acceptedSound:Destroy()
					end
				end)
			end)

		end)
	else
		func1("113397864512278")
		textBox.Text = ""
		textBox.PlaceholderText = "WRONG KEY 😂 CHRIZU 🍁 PAPA SE MANG"
	end
end)

-- https://leakd.fr
