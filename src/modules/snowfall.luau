local cascade = require("@packages/cascade")

return function(app, window)
	local root = window.__instance
	if typeof(root) ~= "Instance" or (root.Parent and root.Parent:FindFirstChild("WinterSnow")) then
		return function() end
	end

	local created, emitter = pcall(Instance.new, "ParticleEmitter2D")
	if not created or typeof(emitter) ~= "Instance" then
		return function() end
	end

	local host = root.Parent or root
	local clip = Instance.new("Frame")
	clip.Name = "WinterSnow"
	clip.BackgroundTransparency = 1
	clip.BorderSizePixel = 0
	clip.AnchorPoint = root.AnchorPoint
	clip.Position = root.Position
	clip.Size = root.Size
	clip.ClipsDescendants = true
	clip.Active = false
	clip.Interactable = false
	clip.Selectable = false
	clip.Visible = false
	clip.ZIndex = root.ZIndex + 1
	clip.Parent = host

	local function follow()
		clip.AnchorPoint = root.AnchorPoint
		clip.Position = root.Position
		clip.Size = root.Size
	end
	root:GetPropertyChangedSignal("AnchorPoint"):Connect(follow)
	root:GetPropertyChangedSignal("Position"):Connect(follow)
	root:GetPropertyChangedSignal("Size"):Connect(follow)

	local corner = root:FindFirstChildOfClass("UICorner")
	if corner and corner:IsA("UICorner") then
		local snowCorner = Instance.new("UICorner")
		snowCorner.CornerRadius = corner.CornerRadius
		snowCorner.Parent = clip
		corner:GetPropertyChangedSignal("CornerRadius"):Connect(function()
			snowCorner.CornerRadius = corner.CornerRadius
		end)
	end

	emitter.Name = "Snow"
	emitter.TextureContent = Content.fromUri(cascade.Symbols.snowflake)
	emitter.Enabled = false
	emitter.Rate = 5
	emitter.Lifetime = NumberRange.new(8, 13)
	emitter.Speed = NumberRange.new(24, 48)
	emitter.EmissionAngle = 180
	emitter.SpreadAngle = 32
	emitter.EmissionMode = Enum.ParticleEmitter2DEmissionMode.BoundingBox
	emitter.Acceleration = Vector2.new(0, 18)
	emitter.Drag = 0.2
	emitter.Rotation = NumberRange.new(0, 360)
	emitter.RotSpeed = NumberRange.new(-24, 24)
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 7, 2),
		NumberSequenceKeypoint.new(1, 7, 2),
	})
	emitter.LockedToParent = true
	emitter.LightInfluence = 0
	emitter.Brightness = 1
	emitter.Blend = 0
	emitter.ZIndex = 5
	emitter.Parent = clip

	local active = false

	local function paint()
		local light = app.Theme and app.Theme._id == "Light"
		local color = if light then Color3.fromHex("#6E8AAB") else Color3.fromHex("#F4F8FF")
		local mid = if light then 0.28 else 0.5
		emitter.Color = ColorSequence.new(color)
		emitter.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.08, mid),
			NumberSequenceKeypoint.new(0.86, mid + 0.08),
			NumberSequenceKeypoint.new(1, 1),
		})
	end

	return function()
		local winter = app.Accent and app.Accent._id == "Winter"
		paint()
		clip.Visible = winter == true
		emitter.Enabled = winter == true
		if winter and not active then
			emitter:Emit(14)
		elseif not winter then
			emitter:Clear()
		end
		active = winter == true
	end
end
