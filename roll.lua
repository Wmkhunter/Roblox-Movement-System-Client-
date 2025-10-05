local UIS = game:GetService("UserInputService") -- Input Service
local player = game.Players.LocalPlayer -- Player
local char = player.Character -- character

local rollanim = Instance.new("Animation") -- slide animation
rollanim.AnimationId = "rbxassetid://0000" -- Animation ID

local keybind = Enum.KeyCode.E -- keybind
local canslide = true -- can slide

UIS.InputBegan:Connect(function(input,gameprocessed) -- input function
	if gameprocessed then return end -- if the game has processed the input then the code will not run
	if not canslide then return end -- if the player cannot slide then the code will not run

	if input.KeyCode == keybind then -- if the input keycode is equal to the keybind then
		canslide = false -- the player cannot slide

		local playAnim = char:WaitForChild("Humanoid"):LoadAnimation(rollanim) -- local animation
		playAnim:Play() -- play the animation

		local slide = Instance.new("BodyVelocity") -- local body velocity
		slide.MaxForce = Vector3.new(1,0,1) * 30000 -- force
		slide.Velocity = char.HumanoidRootPart.CFrame.lookVector * 100 -- velocity
		slide.Parent = char.HumanoidRootPart -- parent

		for count = 1, 4 do -- repeats 8 times
			wait(0.1) -- wait
			slide.Velocity*= 0.3 -- decrease velocity
		end -- end
		playAnim:Stop() -- stop the animation
		slide:Destroy() -- destroy the body velocity
		task.wait(0.5) -- wait
		canslide = true -- the player can slide again
	end -- end
end) -- end