-- ServerScriptService/InstantPromptSetup.lua
-- Creates or finds a part named "KeyPadPart" and ensures its ProximityPrompt is instant (HoldDuration = 0).
-- Use only in places you own or have permission to edit.

local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

-- CONFIG — change as needed
local PART_NAME = "KeyPadPart"
local PROMPT_ACTION_TEXT = "Get Key"
local PROMPT_OBJECT_TEXT = "Key Terminal"
local PROMPT_DISTANCE = 8
local COOLDOWN_SECONDS = 1
local PART_POSITION = Vector3.new(0, 5, 0) -- change to where you want the part in the map

-- Create or get the part
local part = Workspace:FindFirstChild(PART_NAME)
if not part then
    part = Instance.new("Part")
    part.Name = PART_NAME
    part.Size = Vector3.new(3,1,3)
    part.Position = PART_POSITION
    part.Anchored = true
    part.CanCollide = true
    part.TopSurface = Enum.SurfaceType.Smooth
    part.Parent = Workspace
end

-- Create or get a ProximityPrompt
local prompt = part:FindFirstChildOfClass("ProximityPrompt")
if not prompt then
    prompt = Instance.new("ProximityPrompt")
    prompt.Parent = part
end

-- Configure prompt to be instant
prompt.ActionText = PROMPT_ACTION_TEXT
prompt.ObjectText = PROMPT_OBJECT_TEXT
prompt.HoldDuration = 0             -- instant activation
prompt.RequiresLineOfSight = false
prompt.MaxActivationDistance = PROMPT_DISTANCE
prompt.Style = Enum.ProximityPromptStyle.Button

-- Basic per-player cooldown table
local lastUse = {}

prompt.Triggered:Connect(function(player)
    if not player or not player:IsA("Player") then return e
