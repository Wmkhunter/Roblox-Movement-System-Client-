
-- { Client Var } --

local user_input = game:GetService("UserInputService") -- userinput service
local client_player = game.Players.LocalPlayer -- player
local client_character = client_player.Character or client_player.CharacterAdded:Wait() -- character
local client_humanoid = client_character:WaitForChild("Humanoid") -- humanoid

local sprintAnim = Instance.new("Animation") -- sprint animation
sprintAnim.AnimationId = "rbxassetid://0000" -- Animation ID

local playanim = client_humanoid:LoadAnimation(sprintAnim) -- local animation

-- { Client Function } --

user_input.InputBegan:Connect(function(input, gameProcessed) -- userinput function
	
	if input.KeyCode == Enum.KeyCode.LeftControl then -- if userinput keycode is leftcontrol then
		
		client_character.Humanoid.WalkSpeed = 25 -- changes walkspeed to 25
		client_character.Humanoid.JumpPower = 65 -- changes jump power to 65
		
		playanim:Play() -- plays animation
		
	end -- ends if statement

end) -- ends userinput function

user_input.InputEnded:Connect(function(input, gameProcessed) -- userinput function
	
	if input.KeyCode == Enum.KeyCode.LeftControl then -- if userinput keycode is leftcontrol then
		
		client_character.Humanoid.WalkSpeed = 16 -- changes walkspeed to 16
		client_character.Humanoid.JumpPower = 50 -- changes jump power to 50
		
		playanim:Stop() -- stops animation
		
	end -- ends if statement
	
end) -- ends userinput function