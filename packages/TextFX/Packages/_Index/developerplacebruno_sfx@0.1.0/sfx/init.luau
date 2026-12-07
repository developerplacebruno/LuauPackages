--!strict
local SoundService = game:GetService("SoundService")

local SFX = {}

function SFX.Play(
	soundId: string,
	args: {
		volume: number?,
		looped: boolean?,
		playbackSpeed: number?,
		rollOffMaxDistance: number?,
		rollOffMinDistance: number?,
		rollOffMode: Enum.RollOffMode?,
		soundGroup: SoundGroup?,
		position: Vector3?,
	}?
)
	local volume = (args and args.volume) or 1
	local looped = (args and args.looped) or false
	local playbackSpeed = (args and args.playbackSpeed) or 1
	local rollOffMaxDistance = (args and args.rollOffMaxDistance) or 10000
	local rollOffMinDistance = (args and args.rollOffMinDistance) or 10
	local rollOffMode = (args and args.rollOffMode) or Enum.RollOffMode.InverseTapered
	local soundGroup = (args and args.soundGroup) or SoundService:FindFirstChild("SFX") :: SoundGroup
	local position = (args and args.position) or nil

	local sound = Instance.new("Sound")
	sound.SoundId = soundId
	sound.Volume = volume
	sound.Looped = looped
	sound.PlaybackSpeed = playbackSpeed
	sound.SoundGroup = soundGroup

	if position then
		sound.RollOffMaxDistance = rollOffMaxDistance
		sound.RollOffMinDistance = rollOffMinDistance
		sound.RollOffMode = rollOffMode

		local attachment = Instance.new("Attachment")
		attachment.Position = position
		attachment.Parent = workspace

		sound.Parent = attachment
	else
		sound.Parent = SoundService
	end

	if not looped then
		sound.Ended:Once(function()
			sound:Destroy()
		end)
	end

	sound:Play()

	return sound
end

return SFX
