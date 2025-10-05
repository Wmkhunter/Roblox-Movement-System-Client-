
local UserInputService = game:GetService("UserInputService") -- Input Service
local Players = game:GetService("Players") -- Finds player

local player = Players.LocalPlayer --More vars
local character = player.Character or player.CharacterAdded:Wait() -- More vars
local humanoid = character:WaitForChild("Humanoid") -- More vars

local crouchIdleAnimation = Instance.new("Animation") -- Animation
crouchIdleAnimation.AnimationId = "rbxassetid://0000" -- Animation ID

local crouchWalkAnimation = Instance.new("Animation") -- Animation
crouchWalkAnimation.AnimationId = "rbxassetid://0000"-- Animation ID

local crouchIdleTrack = humanoid:LoadAnimation(crouchIdleAnimation)  --Loads animation
local crouchWalkTrack = humanoid:LoadAnimation(crouchWalkAnimation) --Loads animation

local isCrouching = false -- Var
local crouchSpeed = 6 -- Crouch Speed

local function onInputBegan(input, gameProcessed) -- Input
	if input.KeyCode == Enum.KeyCode.C and not gameProcessed then -- If input is C then
		isCrouching = not isCrouching -- Toggles crouch
		if isCrouching then -- Crouches
			humanoid.WalkSpeed = crouchSpeed -- Walkspeed
			crouchIdleTrack:Play() -- Plays animation
		else -- Stops animation
			humanoid.WalkSpeed = 16 -- Walkspeed
			crouchIdleTrack:Stop() -- Stops animation
			crouchWalkTrack:Stop() -- Stops animation
		end -- Ends
	end -- Ends
end -- Ends

local function onRunning(speed) -- Running
	if isCrouching then -- Checks if crouching
		humanoid.WalkSpeed = crouchSpeed -- Walkspeed
		if speed > 0 then -- Checks if running
			crouchIdleTrack:Stop() -- Stops animation
			if not crouchWalkTrack.IsPlaying then -- Checks if animation playing
				crouchWalkTrack:Play() -- Plays animation
			end -- Ends
		else -- Checks if not running
			crouchWalkTrack:Stop() -- Stops animation
			if not crouchIdleTrack.IsPlaying then -- Checks if animation playing
				crouchIdleTrack:Play() -- Plays animation
			end -- Ends
		end -- Ends
	end -- Ends
end -- Ends

UserInputService.InputBegan:Connect(onInputBegan) -- Connects function
humanoid.Running:Connect(onRunning) -- Connects function
