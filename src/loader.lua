-- legends Battlegrounds (v3.2.3) — Luau Module Loader (build 8cc06e4e)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "legends Battlegrounds",
    Version = "v3.2.3",
    BuildHash = "8cc06e4e",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 180,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
