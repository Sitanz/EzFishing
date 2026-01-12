local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

print("--- MENJALANKAN UNIVERSAL MINIGAME BYPASSER ---")
print("Mode: Scanning & Blind Firing")

local commonWinningArgs = {
    {true},
    {"Finished"},
    {100},
    {10, true},
    {"Cast", Vector3.new(0,0,0)}
}

local function bruteForceRemote(remote)
    if remote.Name:match("Default") or remote.Name:match("Roblox") then return end

    print("Mencoba exploit remote: " .. remote.Name)
    
    for _, args in ipairs(commonWinningArgs) do
        task.spawn(function()
            local success, err = pcall(function()
                remote:FireServer(unpack(args))
            end)
        end)
    end
end


task.spawn(function()
    while true do
        print("--- SCANNING REMOTES ---")
        
        for _, v in pairs(ReplicatedStorage:GetDescendants()) do
            if v:IsA("RemoteEvent") then
                bruteForceRemote(v)
            end
        end

        if LocalPlayer.Character then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("RemoteEvent") then
                    bruteForceRemote(v)
                end
            end
        end

        print("--- CYCLE SELESAI, MENUNGGU 3 DETIK ---")
        task.wait(3)
    end
end)