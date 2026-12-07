--!strict
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local packages = script.Parent.Parent.Packages
local SFX = require(packages.SFX) :: { Play: (soundId: string) -> () }

local connections: { [TextLabel]: RBXScriptConnection } = {}
local numbers: { [TextLabel]: number } = {}

return function(
	textLabel: TextLabel,
	number: number,
	args: {
		duration: number?,
		easingDirection: Enum.EasingDirection?,
		easingStyle: Enum.EasingStyle?,
		prefix: string?,
		suffix: string?,
		soundId: string?,
	}?
)
	local duration = 1 / ((args and args.duration) or 0.5) -- multiplication is faster for the CPU
	local easingDirection = (args and args.easingDirection) or Enum.EasingDirection.InOut
	local easingStyle = (args and args.easingStyle) or Enum.EasingStyle.Quad
	local prefix = (args and args.prefix) or ""
	local suffix = (args and args.suffix) or ""
	local soundId = (args and args.soundId) or nil

	local elapsed = 0
	local lastValue = 0
	local startNumber = numbers[textLabel] or 0

	if connections[textLabel] then
		connections[textLabel]:Disconnect()
	end

	connections[textLabel] = RunService.Heartbeat:Connect(function(dt)
		elapsed += dt

		local alpha = elapsed * duration
		local easedAlpha = TweenService:GetValue(elapsed * duration, easingStyle, easingDirection)
		local value = math.round(startNumber + (number - startNumber) * easedAlpha)

		numbers[textLabel] = value
		textLabel.Text = prefix .. tostring(value) .. suffix

		if soundId and value > lastValue then
			lastValue = value
			SFX.Play(soundId)
		end

		if alpha >= 1 then
			connections[textLabel]:Disconnect()
			connections[textLabel] = nil
		end
	end)
end
