
local GATE_URL = "https://lovevsick.vercel.app/g/lovevsickdeptraicuto-gate-6969693636"
local GET_KEY_LINK = "https://lovevsick.vercel.app/key"
local SAVE_FILE = "lovevsick_key.txt"

local HttpService = game:GetService("HttpService")
local RbxAnalytics = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local function trim(s)
	if type(s) ~= "string" then return "" end
	return s:gsub("^%s+", ""):gsub("%s+$", "")
end

local function getSavedFileKey()
	if isfile and readfile then
		local ok, content = pcall(function()
			if isfile(SAVE_FILE) then return readfile(SAVE_FILE) end
			return ""
		end)
		if ok then return trim(content) end
	end
	return ""
end

local function saveKeyToFile(keyStr)
	if getgenv then getgenv().Key = keyStr end
	if writefile then pcall(writefile, SAVE_FILE, keyStr) end
end

local function verifyAndFetchScript(keyStr)
	keyStr = trim(keyStr)
	if keyStr == "" then
		return false, "Nhap key de tiep tuc"
	end

	local httpRequest = (syn and syn.request) or http_request or request or (http and http.request)
	if not httpRequest then
		return false, "Executor khong ho tro HTTP"
	end
	if islclosure and (islclosure(httpRequest) or islclosure(loadstring)) then
		return false, "Phat hien hook"
	end
	if isfunctionhooked and (isfunctionhooked(httpRequest) or isfunctionhooked(loadstring)) then
		return false, "Phat hien hook"
	end

	local okReq, res = pcall(function()
		return httpRequest({
			Url = GATE_URL,
			Method = "POST",
			Headers = { ["Content-Type"] = "application/json" },
			Body = HttpService:JSONEncode({
				key = keyStr,
				hwid = RbxAnalytics:GetClientId(),
				placeId = tostring(game.PlaceId),
				gameId = tostring(game.GameId),
				nonce = HttpService:GenerateGUID(false),
				timestamp = os.time(),
			}),
		})
	end)

	if not okReq or not res then
		return false, "Khong ket noi duoc server"
	end

	local decoded
	pcall(function() decoded = HttpService:JSONDecode(res.Body) end)
	if res.StatusCode ~= 200 or not decoded or not decoded.ok or not decoded.url then
		return false, (decoded and decoded.error) or ("Loi (" .. tostring(res.StatusCode) .. ")")
	end

	local okLoad, resScript = pcall(function()
		return httpRequest({ Url = decoded.url, Method = "GET" })
	end)
	if not okLoad or not resScript or resScript.StatusCode ~= 200 or not resScript.Body then
		return false, "Tai script that bai"
	end

	local fn, compileErr = loadstring(resScript.Body)
	if not fn then
		return false, "Loi script: " .. tostring(compileErr)
	end

	saveKeyToFile(keyStr)
	return true, fn
end

-- ============================================================================
-- iOS 27 LIQUID GLASS KEY UI
-- ============================================================================
local parentGui
pcall(function()
	parentGui = (gethui and gethui()) or game:GetService("CoreGui")
end)
if not parentGui then
	local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
	parentGui = lp:WaitForChild("PlayerGui")
end

local oldGui = parentGui:FindFirstChild("LovevsickLiquidGlass")
if oldGui then oldGui:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "LovevsickLiquidGlass"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
gui.Parent = parentGui

local shadow = Instance.new("Frame")
shadow.Size = UDim2.fromOffset(356, 206)
shadow.Position = UDim2.new(0.5, -178, 0.5, -103)
shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadow.BackgroundTransparency = 0.58
shadow.BorderSizePixel = 0
shadow.Parent = gui
local shadowCorner = Instance.new("UICorner")
shadowCorner.CornerRadius = UDim.new(0, 28)
shadowCorner.Parent = shadow

local card = Instance.new("Frame")
card.Size = UDim2.fromOffset(340, 190)
card.Position = UDim2.new(0.5, -170, 0.5, -95)
card.BackgroundColor3 = Color3.fromRGB(22, 25, 34)
card.BackgroundTransparency = 0.22
card.BorderSizePixel = 0
card.ClipsDescendants = true
card.Parent = gui

local cardCorner = Instance.new("UICorner")
cardCorner.CornerRadius = UDim.new(0, 24)
cardCorner.Parent = card

local cardGrad = Instance.new("UIGradient")
cardGrad.Rotation = 135
cardGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 56, 78)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(16, 18, 26)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 38, 54)),
})
cardGrad.Parent = card

local cardStroke = Instance.new("UIStroke")
cardStroke.Color = Color3.fromRGB(255, 255, 255)
cardStroke.Thickness = 1.3
cardStroke.Transparency = 0.35
cardStroke.Parent = card

local rimGrad = Instance.new("UIGradient")
rimGrad.Rotation = 135
rimGrad.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.15),
	NumberSequenceKeypoint.new(0.45, 0.82),
	NumberSequenceKeypoint.new(1, 0.35),
})
rimGrad.Parent = cardStroke

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundTransparency = 1
header.Parent = card

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -64, 1, 0)
titleLbl.Position = UDim2.fromOffset(20, 2)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "lovevsick"
titleLbl.TextColor3 = Color3.fromRGB(248, 250, 255)
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 15
titleLbl.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(26, 26)
closeBtn.Position = UDim2.new(1, -40, 0, 11)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BackgroundTransparency = 0.88
closeBtn.BorderSizePixel = 0
closeBtn.Text = "×"
closeBtn.TextColor3 = Color3.fromRGB(235, 240, 250)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.Parent = header
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeBtn

do
	local dragging, dragStart, startPos
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = card.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			local p = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			card.Position = p
			shadow.Position = UDim2.new(p.X.Scale, p.X.Offset - 8, p.Y.Scale, p.Y.Offset - 8)
		end
	end)
end

local inputWrap = Instance.new("Frame")
inputWrap.Size = UDim2.new(1, -36, 0, 42)
inputWrap.Position = UDim2.fromOffset(18, 52)
inputWrap.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
inputWrap.BackgroundTransparency = 0.90
inputWrap.BorderSizePixel = 0
inputWrap.Parent = card
local inputCorner = Instance.new("UICorner")
inputCorner.CornerRadius = UDim.new(0, 14)
inputCorner.Parent = inputWrap
local inputStroke = Instance.new("UIStroke")
inputStroke.Color = Color3.fromRGB(255, 255, 255)
inputStroke.Transparency = 0.78
inputStroke.Thickness = 1
inputStroke.Parent = inputWrap

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1, -24, 1, 0)
keyBox.Position = UDim2.fromOffset(12, 0)
keyBox.BackgroundTransparency = 1
keyBox.PlaceholderText = "Enter key..."
keyBox.Text = ""
keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
keyBox.PlaceholderColor3 = Color3.fromRGB(185, 195, 215)
keyBox.TextXAlignment = Enum.TextXAlignment.Left
keyBox.Font = Enum.Font.Code
keyBox.TextSize = 13
keyBox.ClearTextOnFocus = false
keyBox.ClipsDescendants = true
keyBox.Parent = inputWrap

keyBox.Focused:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.16), { Transparency = 0.3 }):Play()
end)
keyBox.FocusLost:Connect(function()
	TweenService:Create(inputStroke, TweenInfo.new(0.16), { Transparency = 0.78 }):Play()
end)

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -36, 0, 18)
statusLbl.Position = UDim2.fromOffset(18, 102)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = "lovevsick.vercel.app/key"
statusLbl.TextColor3 = Color3.fromRGB(190, 202, 225)
statusLbl.TextTransparency = 0.25
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.TextTruncate = Enum.TextTruncate.AtEnd
statusLbl.Parent = card

local function setStatus(text, color)
	statusLbl.Text = tostring(text)
	statusLbl.TextColor3 = color
	statusLbl.TextTransparency = 0
end

local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0.52, -22, 0, 40)
verifyBtn.Position = UDim2.fromOffset(18, 130)
verifyBtn.BackgroundColor3 = Color3.fromRGB(245, 248, 255)
verifyBtn.BackgroundTransparency = 0.08
verifyBtn.BorderSizePixel = 0
verifyBtn.Text = "Verify"
verifyBtn.TextColor3 = Color3.fromRGB(10, 12, 18)
verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.TextSize = 13
verifyBtn.Parent = card
local verifyCorner = Instance.new("UICorner")
verifyCorner.CornerRadius = UDim.new(0, 14)
verifyCorner.Parent = verifyBtn

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.48, -22, 0, 40)
getKeyBtn.Position = UDim2.new(0.52, 4, 0, 130)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
getKeyBtn.BackgroundTransparency = 0.86
getKeyBtn.BorderSizePixel = 0
getKeyBtn.Text = "Get Key"
getKeyBtn.TextColor3 = Color3.fromRGB(245, 248, 255)
getKeyBtn.Font = Enum.Font.GothamSemibold
getKeyBtn.TextSize = 13
getKeyBtn.Parent = card
local getKeyCorner = Instance.new("UICorner")
getKeyCorner.CornerRadius = UDim.new(0, 14)
getKeyCorner.Parent = getKeyBtn
local getKeyStroke = Instance.new("UIStroke")
getKeyStroke.Color = Color3.fromRGB(255, 255, 255)
getKeyStroke.Transparency = 0.72
getKeyStroke.Thickness = 1
getKeyStroke.Parent = getKeyBtn

-- Liquid glass entrance
card.Size = UDim2.fromOffset(316, 174)
card.Position = UDim2.new(0.5, -158, 0.5, -87)
TweenService:Create(card, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
	Size = UDim2.fromOffset(340, 190),
	Position = UDim2.new(0.5, -170, 0.5, -95),
}):Play()

local busy = false
local done = false

local function closeSmooth()
	if not gui.Parent then return end
	TweenService:Create(card, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
		Size = UDim2.fromOffset(310, 170),
		Position = UDim2.new(0.5, -155, 0.5, -85),
	}):Play()
	task.wait(0.18)
	gui:Destroy()
end

closeBtn.MouseButton1Click:Connect(function()
	if busy then return end
	done = true
	gui:Destroy()
end)

getKeyBtn.MouseButton1Click:Connect(function()
	if setclipboard then
		setclipboard(GET_KEY_LINK)
		setStatus("Copied: lovevsick.vercel.app/key", Color3.fromRGB(125, 211, 252))
	else
		setStatus(GET_KEY_LINK, Color3.fromRGB(125, 211, 252))
	end
end)

local function runAttempt(candidateKey)
	if busy or done then return end
	busy = true
	verifyBtn.Text = "Checking..."
	setStatus("Verifying key...", Color3.fromRGB(252, 211, 77))

	local ok, resOrErr = verifyAndFetchScript(candidateKey)
	if ok then
		done = true
		verifyBtn.Text = "Unlocked"
		verifyBtn.BackgroundColor3 = Color3.fromRGB(167, 243, 208)
		setStatus("Success!", Color3.fromRGB(167, 243, 208))
		task.wait(0.28)
		closeSmooth()

		task.spawn(function()
			local runOk, runErr = pcall(resOrErr)
			if not runOk then
				warn("[lovevsick] Runtime error:", runErr)
			end
		end)
	else
		verifyBtn.Text = "Verify"
		setStatus(tostring(resOrErr), Color3.fromRGB(253, 164, 175))
	end
	busy = false
end

verifyBtn.MouseButton1Click:Connect(function()
	task.spawn(runAttempt, keyBox.Text)
end)

keyBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		task.spawn(runAttempt, keyBox.Text)
	end
end)

local envKey = trim((getgenv and getgenv().Key) or "")
local fileKey = getSavedFileKey()
if envKey ~= "" then
	keyBox.Text = envKey
	task.spawn(runAttempt, envKey)
elseif fileKey ~= "" then
	keyBox.Text = fileKey
end
