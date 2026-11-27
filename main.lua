local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove a previous generated copy, but never destroy the ScreenGui containing this LocalScript.
local oldGui = playerGui:FindFirstChild("ObsidianUiPopup")
if oldGui and not script:IsDescendantOf(oldGui) then
	oldGui:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "ObsidianUiPopup"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.DisplayOrder = 10000
gui.Enabled = true
gui:SetAttribute("GeneratedObsidianMenu", true)
gui.Parent = playerGui

local popup = Instance.new("Frame")
popup.Name = "Popup"
popup.Size = UDim2.fromOffset(360, 200)
popup.Position = UDim2.fromScale(0.5, 0.5)
popup.AnchorPoint = Vector2.new(0.5, 0.5)
popup.BackgroundColor3 = Color3.fromRGB(12, 11, 17)
popup.BackgroundTransparency = 0.10
popup.BorderSizePixel = 0
popup.ClipsDescendants = true
popup.Visible = true
popup.ZIndex = 1
popup.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 18)
corner.Parent = popup

local glassGradient = Instance.new("UIGradient")
glassGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(49, 39, 71)),
	ColorSequenceKeypoint.new(0.42, Color3.fromRGB(12, 11, 18)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(33, 27, 49)),
})
glassGradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.36),
	NumberSequenceKeypoint.new(0.52, 0.55),
	NumberSequenceKeypoint.new(1, 0.34),
})
glassGradient.Rotation = 35
glassGradient.Parent = popup

local outline = Instance.new("UIStroke")
outline.Color = Color3.fromRGB(159, 132, 235)
outline.Thickness = 1.5
outline.Transparency = 0.18
outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
outline.Parent = popup

local outlineGradient = Instance.new("UIGradient")
outlineGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(99, 80, 157)),
	ColorSequenceKeypoint.new(0.35, Color3.fromRGB(186, 143, 255)),
	ColorSequenceKeypoint.new(0.7, Color3.fromRGB(88, 111, 183)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(147, 116, 224)),
})
outlineGradient.Parent = outline

local sheen = Instance.new("Frame")
sheen.Size = UDim2.new(1.4, 0, 0.62, 0)
sheen.Position = UDim2.new(-0.2, 0, -0.18, 0)
sheen.BackgroundColor3 = Color3.fromRGB(181, 164, 224)
sheen.BackgroundTransparency = 0.86
sheen.BorderSizePixel = 0
sheen.Rotation = -8
sheen.ZIndex = 1
sheen.Parent = popup

local sheenGradient = Instance.new("UIGradient")
sheenGradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.38, 0.72),
	NumberSequenceKeypoint.new(0.62, 0.35),
	NumberSequenceKeypoint.new(1, 1),
})
sheenGradient.Rotation = 90
sheenGradient.Parent = sheen

local sheenCorner = Instance.new("UICorner")
sheenCorner.CornerRadius = UDim.new(0, 40)
sheenCorner.Parent = sheen

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, -16, 0, 34)
topBar.Position = UDim2.fromOffset(8, 8)
topBar.BackgroundColor3 = Color3.fromRGB(30, 28, 40)
topBar.BackgroundTransparency = 0.18
topBar.BorderSizePixel = 0
topBar.ZIndex = 3
topBar.Parent = popup

local topBarCorner = Instance.new("UICorner")
topBarCorner.CornerRadius = UDim.new(0, 11)
topBarCorner.Parent = topBar

local topBarStroke = Instance.new("UIStroke")
topBarStroke.Color = Color3.fromRGB(129, 115, 167)
topBarStroke.Thickness = 1
topBarStroke.Transparency = 0.44
topBarStroke.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -110, 1, 0)
title.Position = UDim2.fromOffset(76, 0)
title.BackgroundTransparency = 1
title.Text = "test ui"
title.TextColor3 = Color3.fromRGB(244, 241, 255)
title.TextSize = 14
title.Font = Enum.Font.GothamSemibold
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 4
title.Parent = topBar

-- Long navigation panel below the top bar. It resizes with the popup.
local miscPanel = Instance.new("Frame")
miscPanel.Name = "MiscPanel"
miscPanel.Size = UDim2.new(0, 112, 1, -64)
miscPanel.Position = UDim2.fromOffset(12, 52)
miscPanel.BackgroundColor3 = Color3.fromRGB(22, 20, 30)
miscPanel.BackgroundTransparency = 0.16
miscPanel.BorderSizePixel = 0
miscPanel.ZIndex = 2
miscPanel.Parent = popup

local miscPanelCorner = Instance.new("UICorner")
miscPanelCorner.CornerRadius = UDim.new(0, 11)
miscPanelCorner.Parent = miscPanel

local miscPanelGradient = Instance.new("UIGradient")
miscPanelGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 35, 61)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 16, 25)),
})
miscPanelGradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.42),
	NumberSequenceKeypoint.new(1, 0.56),
})
miscPanelGradient.Rotation = 90
miscPanelGradient.Parent = miscPanel

local miscPanelStroke = Instance.new("UIStroke")
miscPanelStroke.Color = Color3.fromRGB(105, 93, 145)
miscPanelStroke.Thickness = 1
miscPanelStroke.Transparency = 0.34
miscPanelStroke.Parent = miscPanel

local dragGrip = Instance.new("Frame")
dragGrip.Size = UDim2.fromOffset(32, 22)
dragGrip.Position = UDim2.fromOffset(6, 6)
dragGrip.BackgroundColor3 = Color3.fromRGB(55, 51, 71)
dragGrip.BackgroundTransparency = 0.12
dragGrip.BorderSizePixel = 0
dragGrip.Active = true
dragGrip.ZIndex = 4
dragGrip.Parent = topBar

local gripCorner = Instance.new("UICorner")
gripCorner.CornerRadius = UDim.new(0, 7)
gripCorner.Parent = dragGrip

for row = 0, 1 do
	for column = 0, 2 do
		local dot = Instance.new("Frame")
		dot.Size = UDim2.fromOffset(4, 4)
		dot.Position = UDim2.fromOffset(7 + column * 7, 5 + row * 7)
		dot.BackgroundColor3 = Color3.fromRGB(230, 224, 255)
		dot.BorderSizePixel = 0
		dot.ZIndex = 5
		dot.Parent = dragGrip
		local dotCorner = Instance.new("UICorner")
		dotCorner.CornerRadius = UDim.new(1, 0)
		dotCorner.Parent = dot
	end
end

local resizeButton = Instance.new("TextButton")
resizeButton.Size = UDim2.fromOffset(24, 22)
resizeButton.Position = UDim2.new(1, -30, 0, 6)
resizeButton.BackgroundColor3 = Color3.fromRGB(55, 51, 71)
resizeButton.BackgroundTransparency = 0.12
resizeButton.BorderSizePixel = 0
resizeButton.Text = "↘"
resizeButton.TextColor3 = Color3.fromRGB(230, 224, 255)
resizeButton.TextSize = 16
resizeButton.Font = Enum.Font.GothamBold
resizeButton.Active = true
resizeButton.ZIndex = 4
resizeButton.Parent = topBar

local resizeCorner = Instance.new("UICorner")
resizeCorner.CornerRadius = UDim.new(0, 7)
resizeCorner.Parent = resizeButton

-- These two buttons live inside your original popup.
local miscButton = Instance.new("TextButton")
miscButton.Size = UDim2.new(1, -16, 0, 34)
miscButton.Position = UDim2.fromOffset(8, 8)
miscButton.BackgroundColor3 = Color3.fromRGB(73, 58, 118)
miscButton.BackgroundTransparency = 0.12
miscButton.BorderSizePixel = 0
miscButton.Text = "Misc"
miscButton.TextColor3 = Color3.fromRGB(245, 241, 255)
miscButton.TextSize = 14
miscButton.Font = Enum.Font.GothamSemibold
miscButton.ZIndex = 3
miscButton.Parent = miscPanel

local miscCorner = Instance.new("UICorner")
miscCorner.CornerRadius = UDim.new(0, 9)
miscCorner.Parent = miscButton

local miscStroke = Instance.new("UIStroke")
miscStroke.Color = Color3.fromRGB(181, 147, 255)
miscStroke.Transparency = 0.24
miscStroke.Parent = miscButton

local antisButton = Instance.new("TextButton")
antisButton.Name = "Antis"
antisButton.Size = UDim2.new(1, -16, 0, 34)
antisButton.Position = UDim2.fromOffset(8, 50)
antisButton.BackgroundColor3 = Color3.fromRGB(45, 41, 57)
antisButton.BackgroundTransparency = 0.18
antisButton.BorderSizePixel = 0
antisButton.Text = "Antis"
antisButton.TextColor3 = Color3.fromRGB(245, 241, 255)
antisButton.TextSize = 14
antisButton.Font = Enum.Font.GothamSemibold
antisButton.ZIndex = 3
antisButton.Parent = miscPanel

local antisCorner = Instance.new("UICorner")
antisCorner.CornerRadius = UDim.new(0, 9)
antisCorner.Parent = antisButton

local antisStroke = Instance.new("UIStroke")
antisStroke.Color = Color3.fromRGB(126, 112, 169)
antisStroke.Transparency = 0.48
antisStroke.Parent = antisButton

local flyButton = Instance.new("Frame")
flyButton.Name = "Fly"
flyButton.Size = UDim2.new(1, -148, 0, 40)
flyButton.Position = UDim2.fromOffset(136, 60)
flyButton.BackgroundColor3 = Color3.fromRGB(45, 41, 57)
flyButton.BackgroundTransparency = 0.04
flyButton.BorderSizePixel = 0
flyButton.Visible = false
flyButton.ZIndex = 2
flyButton.Parent = popup

local flyCorner = Instance.new("UICorner")
flyCorner.CornerRadius = UDim.new(0, 7)
flyCorner.Parent = flyButton

local flyStroke = Instance.new("UIStroke")
flyStroke.Color = Color3.fromRGB(106, 98, 140)
flyStroke.Thickness = 1
flyStroke.Transparency = 0.45
flyStroke.Parent = flyButton

local flyGradient = Instance.new("UIGradient")
flyGradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(86, 95, 125)),
	ColorSequenceKeypoint.new(0.52, Color3.fromRGB(58, 54, 73)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(42, 37, 51)),
})
flyGradient.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.34),
	NumberSequenceKeypoint.new(0.52, 0.48),
	NumberSequenceKeypoint.new(1, 0.38),
})
flyGradient.Rotation = 0
flyGradient.Parent = flyButton

local flyLabel = Instance.new("TextLabel")
flyLabel.Name = "Label"
flyLabel.Size = UDim2.fromOffset(50, 40)
flyLabel.Position = UDim2.fromOffset(14, 0)
flyLabel.BackgroundTransparency = 1
flyLabel.Text = "Fly"
flyLabel.TextColor3 = Color3.fromRGB(246, 242, 255)
flyLabel.TextSize = 15
flyLabel.Font = Enum.Font.GothamBold
flyLabel.TextXAlignment = Enum.TextXAlignment.Left
flyLabel.ZIndex = 3
flyLabel.Parent = flyButton

-- Compact speed slider in the center of the Fly row.
local MIN_FLY_SPEED = 20
local MAX_FLY_SPEED = 500
local flightSpeed = 55

local speedSlider = Instance.new("TextButton")
speedSlider.Name = "SpeedSlider"
speedSlider.Size = UDim2.new(1, -176, 0, 28)
speedSlider.Position = UDim2.fromOffset(68, 6)
speedSlider.BackgroundTransparency = 1
speedSlider.BorderSizePixel = 0
speedSlider.AutoButtonColor = false
speedSlider.Text = ""
speedSlider.ZIndex = 3
speedSlider.Parent = flyButton

local speedTrack = Instance.new("Frame")
speedTrack.Name = "Track"
speedTrack.Size = UDim2.new(1, 0, 0, 5)
speedTrack.Position = UDim2.new(0, 0, 0.5, -2)
speedTrack.BackgroundColor3 = Color3.fromRGB(25, 23, 34)
speedTrack.BackgroundTransparency = 0.05
speedTrack.BorderSizePixel = 0
speedTrack.ZIndex = 3
speedTrack.Parent = speedSlider

local speedTrackCorner = Instance.new("UICorner")
speedTrackCorner.CornerRadius = UDim.new(1, 0)
speedTrackCorner.Parent = speedTrack

local speedFill = Instance.new("Frame")
speedFill.Name = "Fill"
speedFill.Size = UDim2.fromScale((flightSpeed - MIN_FLY_SPEED) / (MAX_FLY_SPEED - MIN_FLY_SPEED), 1)
speedFill.BackgroundColor3 = Color3.fromRGB(190, 155, 255)
speedFill.BorderSizePixel = 0
speedFill.ZIndex = 4
speedFill.Parent = speedTrack

local speedFillCorner = Instance.new("UICorner")
speedFillCorner.CornerRadius = UDim.new(1, 0)
speedFillCorner.Parent = speedFill

local speedKnob = Instance.new("Frame")
speedKnob.Name = "Knob"
speedKnob.Size = UDim2.fromOffset(11, 11)
speedKnob.AnchorPoint = Vector2.new(0.5, 0.5)
speedKnob.Position = UDim2.fromScale((flightSpeed - MIN_FLY_SPEED) / (MAX_FLY_SPEED - MIN_FLY_SPEED), 0.5)
speedKnob.BackgroundColor3 = Color3.fromRGB(244, 237, 255)
speedKnob.BorderSizePixel = 0
speedKnob.ZIndex = 5
speedKnob.Parent = speedTrack

local speedKnobCorner = Instance.new("UICorner")
speedKnobCorner.CornerRadius = UDim.new(1, 0)
speedKnobCorner.Parent = speedKnob

local speedKnobStroke = Instance.new("UIStroke")
speedKnobStroke.Name = "KnobStroke"
speedKnobStroke.Color = Color3.fromRGB(128, 95, 198)
speedKnobStroke.Thickness = 1
speedKnobStroke.Parent = speedKnob

local speedValue = Instance.new("TextLabel")
speedValue.Name = "Value"
speedValue.Size = UDim2.fromOffset(30, 14)
speedValue.Position = UDim2.new(0.5, -15, 0, -5)
speedValue.BackgroundTransparency = 1
speedValue.Text = tostring(flightSpeed)
speedValue.TextColor3 = Color3.fromRGB(245, 240, 255)
speedValue.TextSize = 10
speedValue.Font = Enum.Font.GothamBold
speedValue.TextXAlignment = Enum.TextXAlignment.Center
speedValue.ZIndex = 4
speedValue.Parent = speedSlider

local toggleLabel = Instance.new("TextLabel")
toggleLabel.Name = "ToggleLabel"
toggleLabel.Size = UDim2.fromOffset(58, 28)
toggleLabel.Position = UDim2.new(1, -100, 0.5, -14)
toggleLabel.BackgroundTransparency = 1
toggleLabel.Text = "Toggle"
toggleLabel.TextColor3 = Color3.fromRGB(246, 242, 255)
toggleLabel.TextSize = 14
toggleLabel.Font = Enum.Font.GothamBold
toggleLabel.TextXAlignment = Enum.TextXAlignment.Right
toggleLabel.ZIndex = 3
toggleLabel.Parent = flyButton

local toggleBox = Instance.new("TextButton")
toggleBox.Name = "Toggle"
toggleBox.Size = UDim2.fromOffset(27, 27)
toggleBox.Position = UDim2.new(1, -34, 0.5, -13)
toggleBox.BackgroundColor3 = Color3.fromRGB(93, 69, 147)
toggleBox.BackgroundTransparency = 0.02
toggleBox.BorderSizePixel = 0
toggleBox.AutoButtonColor = false
toggleBox.Text = "×"
toggleBox.TextColor3 = Color3.fromRGB(239, 234, 255)
toggleBox.TextSize = 22
toggleBox.Font = Enum.Font.GothamBold
toggleBox.ZIndex = 3
toggleBox.Parent = flyButton

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 7)
toggleCorner.Parent = toggleBox

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = Color3.fromRGB(180, 145, 255)
toggleStroke.Transparency = 0.32
toggleStroke.Parent = toggleBox

local flyScale = Instance.new("UIScale")
flyScale.Scale = 0.92
flyScale.Parent = flyButton

local toggleScale = Instance.new("UIScale")
toggleScale.Parent = toggleBox

-- A matching row beneath Fly that controls normal walking speed.
local walkSpeedRow = flyButton:Clone()
walkSpeedRow.Name = "Speed"
walkSpeedRow.Position = UDim2.fromOffset(136, 108)
walkSpeedRow.Visible = false
walkSpeedRow.Parent = popup

local walkSpeedLabel = walkSpeedRow:FindFirstChild("Label")
local walkSpeedSlider = walkSpeedRow:FindFirstChild("SpeedSlider")
local walkSpeedTrack = walkSpeedSlider:FindFirstChild("Track")
local walkSpeedFill = walkSpeedTrack:FindFirstChild("Fill")
local walkSpeedKnob = walkSpeedTrack:FindFirstChild("Knob")
local walkSpeedKnobStroke = walkSpeedKnob:FindFirstChild("KnobStroke")
local walkSpeedValue = walkSpeedSlider:FindFirstChild("Value")
local walkSpeedToggleLabel = walkSpeedRow:FindFirstChild("ToggleLabel")
local walkSpeedToggleBox = walkSpeedRow:FindFirstChild("Toggle")
local walkSpeedToggleStroke = walkSpeedToggleBox:FindFirstChildOfClass("UIStroke")
local walkSpeedRowScale = walkSpeedRow:FindFirstChildOfClass("UIScale")
local walkSpeedToggleScale = walkSpeedToggleBox:FindFirstChildOfClass("UIScale")

walkSpeedLabel.Text = "Speed"

local MIN_WALK_SPEED = 4
local MAX_WALK_SPEED = 150
local walkSpeed = 16
local walkSpeedPercent = (walkSpeed - MIN_WALK_SPEED) / (MAX_WALK_SPEED - MIN_WALK_SPEED)
walkSpeedFill.Size = UDim2.fromScale(walkSpeedPercent, 1)
walkSpeedKnob.Position = UDim2.fromScale(walkSpeedPercent, 0.5)
walkSpeedValue.Text = tostring(walkSpeed)

-- Empty Antis page, ready for anti-feature settings to be added later.
local antisPage = Instance.new("Frame")
antisPage.Name = "AntisPage"
antisPage.Size = UDim2.new(1, -148, 1, -76)
antisPage.Position = UDim2.fromOffset(136, 60)
antisPage.BackgroundColor3 = Color3.fromRGB(45, 41, 57)
antisPage.BackgroundTransparency = 0.04
antisPage.BorderSizePixel = 0
antisPage.Visible = false
antisPage.ZIndex = 2
antisPage.Parent = popup

local antisPageCorner = Instance.new("UICorner")
antisPageCorner.CornerRadius = UDim.new(0, 7)
antisPageCorner.Parent = antisPage

local antisPageStroke = Instance.new("UIStroke")
antisPageStroke.Color = Color3.fromRGB(106, 98, 140)
antisPageStroke.Thickness = 1
antisPageStroke.Transparency = 0.45
antisPageStroke.Parent = antisPage

local antisTitle = Instance.new("TextLabel")
antisTitle.Size = UDim2.new(1, -24, 0, 30)
antisTitle.Position = UDim2.fromOffset(12, 10)
antisTitle.BackgroundTransparency = 1
antisTitle.Text = "Antis"
antisTitle.TextColor3 = Color3.fromRGB(246, 242, 255)
antisTitle.TextSize = 16
antisTitle.Font = Enum.Font.GothamBold
antisTitle.TextXAlignment = Enum.TextXAlignment.Left
antisTitle.ZIndex = 3
antisTitle.Parent = antisPage

local antisPageScale = Instance.new("UIScale")
antisPageScale.Scale = 0.92
antisPageScale.Parent = antisPage

local antiGrabRow = Instance.new("Frame")
antiGrabRow.Name = "AntiGrab"
antiGrabRow.Size = UDim2.new(1, -24, 0, 40)
antiGrabRow.Position = UDim2.fromOffset(12, 52)
antiGrabRow.BackgroundColor3 = Color3.fromRGB(45, 41, 57)
antiGrabRow.BackgroundTransparency = 0.04
antiGrabRow.BorderSizePixel = 0
antiGrabRow.ZIndex = 3
antiGrabRow.Parent = antisPage

local antiGrabCorner = Instance.new("UICorner")
antiGrabCorner.CornerRadius = UDim.new(0, 7)
antiGrabCorner.Parent = antiGrabRow

local antiGrabStroke = Instance.new("UIStroke")
antiGrabStroke.Color = Color3.fromRGB(106, 98, 140)
antiGrabStroke.Thickness = 1
antiGrabStroke.Transparency = 0.45
antiGrabStroke.Parent = antiGrabRow

local antiGrabLabel = Instance.new("TextLabel")
antiGrabLabel.Size = UDim2.new(1, -118, 1, 0)
antiGrabLabel.Position = UDim2.fromOffset(12, 0)
antiGrabLabel.BackgroundTransparency = 1
antiGrabLabel.Text = "Anti Grab"
antiGrabLabel.TextColor3 = Color3.fromRGB(246, 242, 255)
antiGrabLabel.TextSize = 14
antiGrabLabel.Font = Enum.Font.GothamBold
antiGrabLabel.TextXAlignment = Enum.TextXAlignment.Left
antiGrabLabel.ZIndex = 4
antiGrabLabel.Parent = antiGrabRow

local antiGrabToggleLabel = Instance.new("TextLabel")
antiGrabToggleLabel.Size = UDim2.fromOffset(58, 28)
antiGrabToggleLabel.Position = UDim2.new(1, -100, 0.5, -14)
antiGrabToggleLabel.BackgroundTransparency = 1
antiGrabToggleLabel.Text = "Toggle"
antiGrabToggleLabel.TextColor3 = Color3.fromRGB(246, 242, 255)
antiGrabToggleLabel.TextSize = 13
antiGrabToggleLabel.Font = Enum.Font.GothamBold
antiGrabToggleLabel.TextXAlignment = Enum.TextXAlignment.Right
antiGrabToggleLabel.ZIndex = 4
antiGrabToggleLabel.Parent = antiGrabRow

local antiGrabToggleBox = Instance.new("TextButton")
antiGrabToggleBox.Size = UDim2.fromOffset(27, 27)
antiGrabToggleBox.Position = UDim2.new(1, -34, 0.5, -13)
antiGrabToggleBox.BackgroundColor3 = Color3.fromRGB(93, 69, 147)
antiGrabToggleBox.BackgroundTransparency = 0.02
antiGrabToggleBox.BorderSizePixel = 0
antiGrabToggleBox.AutoButtonColor = false
antiGrabToggleBox.Active = true
antiGrabToggleBox.Text = "×"
antiGrabToggleBox.TextColor3 = Color3.fromRGB(239, 234, 255)
antiGrabToggleBox.TextSize = 22
antiGrabToggleBox.Font = Enum.Font.GothamBold
antiGrabToggleBox.ZIndex = 4
antiGrabToggleBox.Parent = antiGrabRow

local antiGrabToggleCorner = Instance.new("UICorner")
antiGrabToggleCorner.CornerRadius = UDim.new(0, 7)
antiGrabToggleCorner.Parent = antiGrabToggleBox

local antiGrabToggleStroke = Instance.new("UIStroke")
antiGrabToggleStroke.Color = Color3.fromRGB(180, 145, 255)
antiGrabToggleStroke.Transparency = 0.32
antiGrabToggleStroke.Parent = antiGrabToggleBox

local antiGrabToggleScale = Instance.new("UIScale")
antiGrabToggleScale.Parent = antiGrabToggleBox

local antiGrabRowScale = Instance.new("UIScale")
antiGrabRowScale.Parent = antiGrabRow

local speedDragging = false

local function setFlightSpeedFromPointer(pointerX)
	local trackX = speedTrack.AbsolutePosition.X
	local trackWidth = speedTrack.AbsoluteSize.X
	if trackWidth <= 0 then
		return
	end

	local percent = math.clamp((pointerX - trackX) / trackWidth, 0, 1)
	flightSpeed = math.round(MIN_FLY_SPEED + (MAX_FLY_SPEED - MIN_FLY_SPEED) * percent)
	speedFill.Size = UDim2.fromScale(percent, 1)
	speedKnob.Position = UDim2.fromScale(percent, 0.5)
	speedValue.Text = tostring(flightSpeed)
end

setFlightSpeedFromPointer(speedTrack.AbsolutePosition.X + speedTrack.AbsoluteSize.X * ((flightSpeed - MIN_FLY_SPEED) / (MAX_FLY_SPEED - MIN_FLY_SPEED)))

speedSlider.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		speedDragging = true
		setFlightSpeedFromPointer(input.Position.X)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if speedDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		setFlightSpeedFromPointer(input.Position.X)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		speedDragging = false
	end
end)

local walkSpeedDragging = false
local speedEnabled = false
local savedWalkSpeed = nil
local walkSpeedConnection = nil

local function getHumanoid()
	local character = player.Character
	return character and character:FindFirstChildOfClass("Humanoid")
end

local function applyWalkSpeed(notifyServer)
	local humanoid = getHumanoid()
	if humanoid and speedEnabled then
		if savedWalkSpeed == nil then
			savedWalkSpeed = humanoid.WalkSpeed
		end
		humanoid.WalkSpeed = walkSpeed
	elseif humanoid and savedWalkSpeed ~= nil then
		humanoid.WalkSpeed = savedWalkSpeed
		savedWalkSpeed = nil
	end

	local remote = ReplicatedStorage:FindFirstChild("SetPlayerWalkSpeed")
	if notifyServer and remote and remote:IsA("RemoteEvent") then
		remote:FireServer(speedEnabled, walkSpeed)
	end
end

local function startWalkSpeed()
	if walkSpeedConnection then
		return
	end

	walkSpeedConnection = RunService.RenderStepped:Connect(function()
		local humanoid = getHumanoid()
		if humanoid then
			humanoid.WalkSpeed = walkSpeed
		end
	end)
end

local function stopWalkSpeed()
	if walkSpeedConnection then
		walkSpeedConnection:Disconnect()
		walkSpeedConnection = nil
	end
	applyWalkSpeed(true)
end

local function setWalkSpeedFromPointer(pointerX)
	local trackX = walkSpeedTrack.AbsolutePosition.X
	local trackWidth = walkSpeedTrack.AbsoluteSize.X
	if trackWidth <= 0 then
		return
	end

	local percent = math.clamp((pointerX - trackX) / trackWidth, 0, 1)
	walkSpeed = math.round(MIN_WALK_SPEED + (MAX_WALK_SPEED - MIN_WALK_SPEED) * percent)
	walkSpeedFill.Size = UDim2.fromScale(percent, 1)
	walkSpeedKnob.Position = UDim2.fromScale(percent, 0.5)
	walkSpeedValue.Text = tostring(walkSpeed)
	applyWalkSpeed(true)
end

walkSpeedSlider.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		walkSpeedDragging = true
		setWalkSpeedFromPointer(input.Position.X)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if walkSpeedDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		setWalkSpeedFromPointer(input.Position.X)
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		walkSpeedDragging = false
	end
end)

-- Removes the older center Fly control if this script is replacing an earlier UI version.
for _, item in popup:GetDescendants() do
	if item ~= flyLabel
		and (item:IsA("TextButton") or item:IsA("TextLabel"))
		and item.Text == "Fly" then
		item:Destroy()
	end
end

local flying = false
local flyMenuOpen = false
local function setFlyMenuOpen(open)
	flyMenuOpen = open
	if open then
		flyButton.Visible = true
		walkSpeedRow.Visible = true
		flyScale.Scale = 0.92
		walkSpeedRowScale.Scale = 0.92
		flyButton.BackgroundTransparency = 0.82
		walkSpeedRow.BackgroundTransparency = 0.82
		flyLabel.TextTransparency = 1
		speedTrack.BackgroundTransparency = 1
		speedFill.BackgroundTransparency = 1
		speedKnob.BackgroundTransparency = 1
		speedKnobStroke.Transparency = 1
		speedValue.TextTransparency = 1
		toggleLabel.TextTransparency = 1
		toggleBox.BackgroundTransparency = 1
		toggleBox.TextTransparency = 1
		toggleStroke.Transparency = 1
		walkSpeedLabel.TextTransparency = 1
		walkSpeedTrack.BackgroundTransparency = 1
		walkSpeedFill.BackgroundTransparency = 1
		walkSpeedKnob.BackgroundTransparency = 1
		walkSpeedKnobStroke.Transparency = 1
		walkSpeedValue.TextTransparency = 1
		walkSpeedToggleLabel.TextTransparency = 1
		walkSpeedToggleBox.BackgroundTransparency = 1
		walkSpeedToggleBox.TextTransparency = 1
		walkSpeedToggleStroke.Transparency = 1
		TweenService:Create(flyScale, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
		TweenService:Create(walkSpeedRowScale, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
		TweenService:Create(flyButton, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = flying and 0.02 or 0.04}):Play()
		TweenService:Create(walkSpeedRow, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = speedEnabled and 0.02 or 0.04}):Play()
		TweenService:Create(flyLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(speedTrack, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.05}):Play()
		TweenService:Create(speedFill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
		TweenService:Create(speedKnob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
		TweenService:Create(speedKnobStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0}):Play()
		TweenService:Create(speedValue, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(toggleLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(toggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.02, TextTransparency = 0}):Play()
		TweenService:Create(toggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.32}):Play()
		TweenService:Create(walkSpeedLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(walkSpeedTrack, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.05}):Play()
		TweenService:Create(walkSpeedFill, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
		TweenService:Create(walkSpeedKnob, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
		TweenService:Create(walkSpeedKnobStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0}):Play()
		TweenService:Create(walkSpeedValue, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(walkSpeedToggleLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(walkSpeedToggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.02, TextTransparency = 0}):Play()
		TweenService:Create(walkSpeedToggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.32}):Play()
	else
		TweenService:Create(flyScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.92}):Play()
		TweenService:Create(walkSpeedRowScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.92}):Play()
		local fade = TweenService:Create(flyButton, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 0.90})
		fade:Play()
		TweenService:Create(walkSpeedRow, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 0.90}):Play()
		TweenService:Create(flyLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(speedTrack, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(speedFill, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(speedKnob, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(speedKnobStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
		TweenService:Create(speedValue, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(toggleLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(toggleBox, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
		TweenService:Create(toggleStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
		TweenService:Create(walkSpeedLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(walkSpeedTrack, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(walkSpeedFill, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(walkSpeedKnob, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		TweenService:Create(walkSpeedKnobStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
		TweenService:Create(walkSpeedValue, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(walkSpeedToggleLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(walkSpeedToggleBox, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
		TweenService:Create(walkSpeedToggleStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
		task.delay(0.17, function()
			if not flyMenuOpen then
				flyButton.Visible = false
				walkSpeedRow.Visible = false
			end
		end)
	end
end

local antisPageOpen = false
local antiGrabEnabled = player:GetAttribute("AntiGrabEnabled") == true

local function setAntisPageOpen(open)
	antisPageOpen = open
	if open then
		antisPage.Visible = true
		antisPageScale.Scale = 0.92
		antiGrabRowScale.Scale = 0.92
		antisPage.BackgroundTransparency = 0.82
		antisTitle.TextTransparency = 1
		antiGrabRow.BackgroundTransparency = 0.82
		antiGrabLabel.TextTransparency = 1
		antiGrabToggleLabel.TextTransparency = 1
		antiGrabToggleBox.BackgroundTransparency = 1
		antiGrabToggleBox.TextTransparency = 1
		antiGrabToggleStroke.Transparency = 1
		TweenService:Create(antisPageScale, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
		TweenService:Create(antiGrabRowScale, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = 1}):Play()
		TweenService:Create(antisPage, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.04}):Play()
		TweenService:Create(antisTitle, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(antiGrabRow, TweenInfo.new(0.20, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = antiGrabEnabled and 0.02 or 0.04}):Play()
		TweenService:Create(antiGrabLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(antiGrabToggleLabel, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
		TweenService:Create(antiGrabToggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.02, TextTransparency = 0}):Play()
		TweenService:Create(antiGrabToggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Transparency = 0.32}):Play()
	else
		TweenService:Create(antisPageScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.92}):Play()
		TweenService:Create(antiGrabRowScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.92}):Play()
		TweenService:Create(antisPage, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 0.90}):Play()
		TweenService:Create(antisTitle, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(antiGrabRow, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 0.90}):Play()
		TweenService:Create(antiGrabLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(antiGrabToggleLabel, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 1}):Play()
		TweenService:Create(antiGrabToggleBox, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
		TweenService:Create(antiGrabToggleStroke, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
		task.delay(0.17, function()
			if not antisPageOpen then
				antisPage.Visible = false
			end
		end)
	end
end

local function updateAntiGrabButton()
	antiGrabToggleBox.Text = antiGrabEnabled and "✓" or "×"
	antiGrabToggleScale.Scale = 0.72

	TweenService:Create(antiGrabToggleScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(antiGrabRow, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = antiGrabEnabled and Color3.fromRGB(68, 58, 104) or Color3.fromRGB(45, 41, 57),
		BackgroundTransparency = antiGrabEnabled and 0.02 or 0.04,
	}):Play()
	TweenService:Create(antiGrabToggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = antiGrabEnabled and Color3.fromRGB(178, 132, 255) or Color3.fromRGB(93, 69, 147),
		TextColor3 = antiGrabEnabled and Color3.fromRGB(34, 23, 54) or Color3.fromRGB(239, 234, 255),
	}):Play()
	TweenService:Create(antiGrabToggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Color = antiGrabEnabled and Color3.fromRGB(236, 220, 255) or Color3.fromRGB(180, 145, 255),
	}):Play()
end

antiGrabToggleBox.Activated:Connect(function()
	antiGrabEnabled = not antiGrabEnabled
	updateAntiGrabButton()

	local remote = ReplicatedStorage:FindFirstChild("SetAntiGrabEnabled")
	if remote and remote:IsA("RemoteEvent") then
		remote:FireServer(antiGrabEnabled)
	else
		warn("SetAntiGrabEnabled is missing. Add AntiGrab.server.lua to ServerScriptService.")
	end
end)

player:GetAttributeChangedSignal("AntiGrabEnabled"):Connect(function()
	antiGrabEnabled = player:GetAttribute("AntiGrabEnabled") == true
	updateAntiGrabButton()
end)

updateAntiGrabButton()

local function setActivePageButton(activeButton)
	local miscActive = activeButton == miscButton
	TweenService:Create(miscButton, TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = miscActive and Color3.fromRGB(73, 58, 118) or Color3.fromRGB(45, 41, 57),
		BackgroundTransparency = miscActive and 0.12 or 0.18,
	}):Play()
	TweenService:Create(miscStroke, TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Color = miscActive and Color3.fromRGB(181, 147, 255) or Color3.fromRGB(126, 112, 169),
		Transparency = miscActive and 0.24 or 0.48,
	}):Play()

	local antisActive = activeButton == antisButton
	TweenService:Create(antisButton, TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = antisActive and Color3.fromRGB(73, 58, 118) or Color3.fromRGB(45, 41, 57),
		BackgroundTransparency = antisActive and 0.12 or 0.18,
	}):Play()
	TweenService:Create(antisStroke, TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Color = antisActive and Color3.fromRGB(181, 147, 255) or Color3.fromRGB(126, 112, 169),
		Transparency = antisActive and 0.24 or 0.48,
	}):Play()
end

miscButton.Activated:Connect(function()
	-- Show the destination first, so a problem in a closing animation can never
	-- prevent the user from changing pages.
	setFlyMenuOpen(true)
	setActivePageButton(miscButton)
	task.defer(function()
		setAntisPageOpen(false)
	end)
end)

antisButton.Activated:Connect(function()
	-- Show the destination first, so a problem in a closing animation can never
	-- prevent the user from changing pages.
	setAntisPageOpen(true)
	setActivePageButton(antisButton)
	task.defer(function()
		setFlyMenuOpen(false)
	end)
end)

-- Tab toggles a normal, freely movable mouse cursor.
local freeMouseEnabled = false
local function unlockMouse()
	UserInputService.MouseBehavior = Enum.MouseBehavior.Default
	UserInputService.MouseIconEnabled = true
end

ContextActionService:BindActionAtPriority("ToggleFreeMouse", function(_, state)
	if state == Enum.UserInputState.Begin then
		freeMouseEnabled = not freeMouseEnabled
		if freeMouseEnabled then
			unlockMouse()
		else
			UserInputService.MouseIconEnabled = false
		end
	end
	return Enum.ContextActionResult.Sink
end, false, Enum.ContextActionPriority.High.Value + 1, Enum.KeyCode.Tab)

RunService:BindToRenderStep("KeepFreeMouseUnlocked", Enum.RenderPriority.Last.Value, function()
	if freeMouseEnabled then
		unlockMouse()
	end
end)

local function updateFlyButton()
	toggleBox.Text = flying and "✓" or "×"
	toggleScale.Scale = 0.72

	TweenService:Create(toggleScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(flyButton, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = flying and Color3.fromRGB(68, 58, 104) or Color3.fromRGB(45, 41, 57),
		BackgroundTransparency = flying and 0.02 or 0.04,
	}):Play()
	TweenService:Create(toggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = flying and Color3.fromRGB(178, 132, 255) or Color3.fromRGB(93, 69, 147),
		TextColor3 = flying and Color3.fromRGB(34, 23, 54) or Color3.fromRGB(239, 234, 255),
	}):Play()
	TweenService:Create(toggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Color = flying and Color3.fromRGB(236, 220, 255) or Color3.fromRGB(180, 145, 255),
	}):Play()
end

local function updateWalkSpeedButton()
	walkSpeedToggleBox.Text = speedEnabled and "✓" or "×"
	walkSpeedToggleScale.Scale = 0.72

	TweenService:Create(walkSpeedToggleScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	TweenService:Create(walkSpeedRow, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = speedEnabled and Color3.fromRGB(68, 58, 104) or Color3.fromRGB(45, 41, 57),
		BackgroundTransparency = speedEnabled and 0.02 or 0.04,
	}):Play()
	TweenService:Create(walkSpeedToggleBox, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		BackgroundColor3 = speedEnabled and Color3.fromRGB(178, 132, 255) or Color3.fromRGB(93, 69, 147),
		TextColor3 = speedEnabled and Color3.fromRGB(34, 23, 54) or Color3.fromRGB(239, 234, 255),
	}):Play()
	TweenService:Create(walkSpeedToggleStroke, TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
		Color = speedEnabled and Color3.fromRGB(236, 220, 255) or Color3.fromRGB(180, 145, 255),
	}):Play()
end

-- Fly: W/A/S/D moves, Space goes up, and LeftControl goes down.
local flightConnection, bodyVelocity, bodyGyro
local savedAutoRotate = true

local function stopFlying()
	flying = false
	if flightConnection then flightConnection:Disconnect(); flightConnection = nil end
	if bodyVelocity then bodyVelocity:Destroy(); bodyVelocity = nil end
	if bodyGyro then bodyGyro:Destroy(); bodyGyro = nil end
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.AutoRotate = savedAutoRotate
		humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
	end
	updateFlyButton()
end

local function startFlying()
	local character = player.Character or player.CharacterAdded:Wait()
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not humanoid or not rootPart then return end

	flying = true
	savedAutoRotate = humanoid.AutoRotate
	humanoid.AutoRotate = false
	humanoid:ChangeState(Enum.HumanoidStateType.Physics)

	bodyVelocity = Instance.new("BodyVelocity")
	bodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
	bodyVelocity.P = 15000
	bodyVelocity.Parent = rootPart

	bodyGyro = Instance.new("BodyGyro")
	bodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)
	bodyGyro.P = 15000
	bodyGyro.CFrame = rootPart.CFrame
	bodyGyro.Parent = rootPart

	flightConnection = RunService.RenderStepped:Connect(function()
		if not flying or not rootPart.Parent then stopFlying(); return end
		local camera = workspace.CurrentCamera
		if not camera then return end

		local direction = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then direction += camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then direction -= camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then direction -= camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then direction += camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then direction += Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then direction -= Vector3.new(0, 1, 0) end

		bodyVelocity.Velocity = direction.Magnitude > 0 and direction.Unit * flightSpeed or Vector3.zero
		bodyGyro.CFrame = camera.CFrame
	end)
	updateFlyButton()
end

toggleBox.Activated:Connect(function()
	if flying then stopFlying() else startFlying() end
end)

walkSpeedToggleBox.Activated:Connect(function()
	speedEnabled = not speedEnabled
	if speedEnabled then
		applyWalkSpeed(true)
		startWalkSpeed()
	else
		stopWalkSpeed()
	end
	updateWalkSpeedButton()
end)

player.CharacterAdded:Connect(function()
	stopFlying()
	savedWalkSpeed = nil
	if speedEnabled then
		task.defer(function()
			applyWalkSpeed(true)
		end)
	end
end)

-- Smooth opening, dragging, and resizing.
local targetPosition = popup.Position
local targetSize = UDim2.fromOffset(360, 200)
local elapsed = 0

RunService.RenderStepped:Connect(function(deltaTime)
	elapsed += deltaTime
	local smoothness = 1 - math.exp(-18 * deltaTime)
	popup.Position = popup.Position:Lerp(targetPosition, smoothness)
	popup.Size = popup.Size:Lerp(targetSize, smoothness)
	outlineGradient.Rotation = (elapsed * 18) % 360
	glassGradient.Rotation = 35 + math.sin(elapsed * 0.7) * 8
	sheen.Position = UDim2.new(-0.2 + math.sin(elapsed * 0.45) * 0.08, 0, -0.18, 0)
end)

local mode, startPointer, startPosition, startSize
local function beginInteraction(input, interactionMode)
	if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
	mode, startPointer, startPosition, startSize = interactionMode, input.Position, targetPosition, targetSize
end

dragGrip.InputBegan:Connect(function(input) beginInteraction(input, "drag") end)
resizeButton.InputBegan:Connect(function(input) beginInteraction(input, "resize") end)

UserInputService.InputChanged:Connect(function(input)
	if not mode or (input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch) then return end
	local change = input.Position - startPointer
	if mode == "drag" then
		targetPosition = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + change.X, startPosition.Y.Scale, startPosition.Y.Offset + change.Y)
	else
		targetSize = UDim2.fromOffset(math.clamp(startSize.X.Offset + change.X, 310, 700), math.clamp(startSize.Y.Offset + change.Y, 170, 500))
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then mode = nil end
end)
