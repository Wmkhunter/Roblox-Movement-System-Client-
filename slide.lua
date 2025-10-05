local UIS = game:GetService("UserInputService") -- input
local char = script.Parent -- char

local slideAnim = Instance.new("Animation") -- new animation
slideAnim.AnimationId = "rbxassetid://0000" -- slide id

local keybind = Enum.KeyCode.X -- keybind
local canslide = true -- can slide is true

UIS.InputBegan:Connect(function(input,gameprocessed) -- input began function
 if gameprocessed then return end -- if the game has proccessed the input the code will NOT run
 if not canslide then return end -- if canslide = false then the code will not run

 if input.KeyCode == keybind then -- if the player presses the keybind then
  canslide = false -- canslide = false

  local playAnim = char.Humanoid:LoadAnimation(slideAnim) -- local playanim
  playAnim:Play() -- plays slide anim

  local slide = Instance.new("BodyVelocity") -- local slide is velocity
  slide.MaxForce = Vector3.new(1,0,1) * 30000 -- slide vel
  slide.Velocity = char.HumanoidRootPart.CFrame.lookVector * 100 -- slide vel
  slide.Parent = char.HumanoidRootPart -- slide parent is root part

  for count = 1, 8 do -- for count
   wait(0.1) -- wait
   slide.Velocity*= 0.7 -- slide velocity
  end -- end
  playAnim:Stop() -- stops anim
  slide:Destroy() -- slide destory
  canslide = true -- can slide = true
 end -- end
end) -- end