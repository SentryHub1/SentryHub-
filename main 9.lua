-- Services
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Key System GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KeySystemGUI"
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 400, 0, 200)
frame.Position = UDim2.new(0.5, -200, 0.5, -100) -- centered
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Rounded corners for frame
local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 20)
frameCorner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.Position = UDim2.new(0, 0, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Enter Key to Access"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 24
title.Parent = frame

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(0.8, 0, 0, 50)
keyBox.Position = UDim2.new(0.1, 0, 0.35, 0)
keyBox.PlaceholderText = "Enter Key Here"
keyBox.Text = ""
keyBox.ClearTextOnFocus = true
keyBox.TextColor3 = Color3.fromRGB(0,0,0)
keyBox.BackgroundColor3 = Color3.fromRGB(200, 200, 200) -- Gray color
keyBox.Font = Enum.Font.Gotham
keyBox.TextSize = 20
keyBox.Parent = frame

-- Rounded corners for textbox
local keyBoxCorner = Instance.new("UICorner")
keyBoxCorner.CornerRadius = UDim.new(0, 15)
keyBoxCorner.Parent = keyBox

local submitButton = Instance.new("TextButton")
submitButton.Size = UDim2.new(0.35, 0, 0, 40)
submitButton.Position = UDim2.new(0.1, 0, 0.7, 0)
submitButton.Text = "Submit"
submitButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
submitButton.TextColor3 = Color3.fromRGB(255, 255, 255)
submitButton.Font = Enum.Font.GothamBold
submitButton.TextSize = 20
submitButton.Parent = frame

-- Rounded corners for submit button
local submitCorner = Instance.new("UICorner")
submitCorner.CornerRadius = UDim.new(0, 15)
submitCorner.Parent = submitButton

local discordButton = Instance.new("TextButton")
discordButton.Size = UDim2.new(0.35, 0, 0, 40)
discordButton.Position = UDim2.new(0.55, 0, 0.7, 0)
discordButton.Text = "Join Discord"
discordButton.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
discordButton.TextColor3 = Color3.fromRGB(255, 255, 255)
discordButton.Font = Enum.Font.GothamBold
discordButton.TextSize = 20
discordButton.Parent = frame

-- Rounded corners for discord button
local discordCorner = Instance.new("UICorner")
discordCorner.CornerRadius = UDim.new(0, 15)
discordCorner.Parent = discordButton

-- Discord copy
discordButton.MouseButton1Click:Connect(function()
    setclipboard("https://discord.gg/quN4cmtW5")
    discordButton.Text = "Copied!"
    wait(2)
    discordButton.Text = "Join Discord"
end)

-- Key check
submitButton.MouseButton1Click:Connect(function()
    if keyBox.Text == "SENTRY" then
        -- Correct key
        screenGui:Destroy() -- remove key GUI
        -- Load your existing script
        loadstring(game:HttpGet('https://raw.githubusercontent.com/SentryHub1/Aura-battles/refs/heads/main/main%204.lua'))()
    else
        keyBox.Text = ""
        keyBox.PlaceholderText = "Wrong Key! Try Again"
    end
end)