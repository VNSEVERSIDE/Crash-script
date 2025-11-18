local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("BlackCrashGui") then
	playerGui.BlackCrashGui:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "BlackCrashGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "BlackFrame"
frame.Size = UDim2.new(1, 0, 1, 0)
frame.Position = UDim2.new(0, 0, 0, 0)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local header = Instance.new("TextLabel")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, 80)
header.Position = UDim2.new(0, 0, 0, 10)
header.BackgroundTransparency = 1
header.TextScaled = true
header.TextColor3 = Color3.fromRGB(255, 0, 0)
header.Font = Enum.Font.SourceSansBold
header.Text = "VIETNAM SEVER SIDE SCRIPT"
header.Parent = frame

task.spawn(function()
	while true do
		header.TextTransparency = 0.2
		task.wait(0.2)
		header.TextTransparency = 0.6
		task.wait(0.2)
	end
end)

local label = Instance.new("TextLabel")
label.Name = "CrashLabel"
label.Size = UDim2.new(1, 0, 0, 120)
label.Position = UDim2.new(0, 0, 0.5, -60)
label.BackgroundTransparency = 1
label.TextScaled = true
label.TextColor3 = Color3.fromRGB(255, 255, 255)
label.Font = Enum.Font.SourceSansBold
label.Text = "You Phone/pc crash in 5s"
label.Parent = frame

local sound = Instance.new("Sound")
sound.Name = "CrashMusic"
sound.SoundId = "rbxassetid://115128556144522"
sound.Looped = false
sound.Volume = 5
sound.PlaybackSpeed = 1
sound.Parent = playerGui

pcall(function()
	sound:Play()
end)

sound.Ended:Connect(function()
	sound.SoundId = "rbxassetid://76806646437496"
	sound.PlaybackSpeed = 0.16
	sound.Looped = true
	sound:Play()
end)

local function Shake(intensity)
	frame.Position = UDim2.new(0, math.random(-intensity, intensity), 0, math.random(-intensity, intensity))
end

local function ShakeForever(intensity)
	task.spawn(function()
		while true do
			frame.Position = UDim2.new(0, math.random(-intensity, intensity), 0, math.random(-intensity, intensity))
			task.wait(0.02)
		end
	end)
end

task.spawn(function()
	while true do
		Shake(5)
		task.wait(0.05)
	end
end)

for i = 5, 1, -1 do
	label.Text = "You Phone/pc crash in " .. i .. "s"
	task.wait(1)
end

label.Text = "Your Phone/PC crashed."

frame.Position = UDim2.new(0, 0, 0, 0)
ShakeForever(30)

task.spawn(function()
	while true do
		frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		task.wait(0.1)
		frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		task.wait(0.1)
	end
end)

task.spawn(function()
	task.wait(3)

	for _ = 1, 3 do
		local t = tick()
		while tick() - t < 0.2 do
			print("Crash")
		end
		task.wait(0.5)

		t = tick()
		while tick() - t < 0.5 do
			print("Crash")
		end
		task.wait(0.2)

		t = tick()
		while tick() - t < 1 do
			print("Crash")
		end

		task.wait(0.5)
	end

	while true do
		print("Crash")
		task.wait()
	end
end)