--// LOAD UI LIB
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/7GrandDadPGN/VapeV4ForRoblox/main/NewMainScript.lua"))()

local Window = Library:CreateWindow({
    Name = "Custom Banana Hub",
    Theme = "Dark"
})

--// SERVICES
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

--// GLOBAL
getgenv().AutoFarm = false
getgenv().BringMob = false
getgenv().FastAttack = false
getgenv().TweenSpeed = 300

--------------------------------------------------
-- 📁 TAB
--------------------------------------------------
local FarmTab = Window:CreateTab("Setting Farm")
local SkillTab = Window:CreateTab("Skill")
local MainFarm = Window:CreateTab("Farming")
local PlayerTab = Window:CreateTab("LocalPlayer")
local ESPTab = Window:CreateTab("ESP")
local SettingTab = Window:CreateTab("Setting")

--------------------------------------------------
-- ⚙️ SETTING FARM
--------------------------------------------------
FarmTab:CreateToggle({
    Name = "Bring Mob",
    Callback = function(v)
        getgenv().BringMob = v
    end
})

FarmTab:CreateSlider({
    Name = "Speed Tween",
    Min = 100,
    Max = 500,
    Callback = function(v)
        getgenv().TweenSpeed = v
    end
})

-- BRING MOB
task.spawn(function()
    while task.wait() do
        if getgenv().BringMob then
            for _,v in pairs(game.Workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("HumanoidRootPart") and v:FindFirstChild("Humanoid") then
                    v.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame
                end
            end
        end
    end
end)

--------------------------------------------------
-- ⚔️ FARMING
--------------------------------------------------
MainFarm:CreateToggle({
    Name = "Auto Farm",
    Callback = function(v)
        getgenv().AutoFarm = v
    end
})

-- AUTO FARM
task.spawn(function()
    while task.wait() do
        if getgenv().AutoFarm then
            for _,v in pairs(game.Workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                    repeat task.wait()
                        LocalPlayer.Character.HumanoidRootPart.CFrame =
                            v.HumanoidRootPart.CFrame * CFrame.new(0,0,3)

                        -- đánh
                        game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0))
                    until not getgenv().AutoFarm or v.Humanoid.Health <= 0
                end
            end
        end
    end
end)

--------------------------------------------------
-- ⚡ FAST ATTACK
--------------------------------------------------
MainFarm:CreateToggle({
    Name = "Fast Attack",
    Callback = function(v)
        getgenv().FastAttack = v
    end
})

task.spawn(function()
    while task.wait() do
        if getgenv().FastAttack then
            pcall(function()
                game:GetService("ReplicatedStorage").Remotes.Combat:FireServer("Attack")
            end)
        end
    end
end)

--------------------------------------------------
-- 🎯 SKILL AUTO
--------------------------------------------------
SkillTab:CreateToggle({
    Name = "Auto Skill",
    Callback = function(v)
        getgenv().AutoSkill = v
    end
})

task.spawn(function()
    while task.wait(0.5) do
        if getgenv().AutoSkill then
            game:GetService("VirtualInputManager"):SendKeyEvent(true,"Z",false,game)
            game:GetService("VirtualInputManager"):SendKeyEvent(true,"X",false,game)
            game:GetService("VirtualInputManager"):SendKeyEvent(true,"C",false,game)
        end
    end
end)

--------------------------------------------------
-- 👁️ ESP PLAYER
--------------------------------------------------
ESPTab:CreateToggle({
    Name = "ESP Player",
    Callback = function(v)
        getgenv().ESP = v
    end
})

task.spawn(function()
    while task.wait() do
        if getgenv().ESP then
            for _,v in pairs(Players:GetPlayers()) do
                if v ~= LocalPlayer then
                    if v.Character and not v.Character:FindFirstChild("Highlight") then
                        local h = Instance.new("Highlight", v.Character)
                        h.FillColor = Color3.new(1,0,0)
                    end
                end
            end
        end
    end
end)

--------------------------------------------------
-- 🧍 LOCAL PLAYER
--------------------------------------------------
PlayerTab:CreateSlider({
    Name = "WalkSpeed",
    Min = 16,
    Max = 200,
    Callback = function(v)
        LocalPlayer.Character.Humanoid.WalkSpeed = v
    end
})

PlayerTab:CreateSlider({
    Name = "JumpPower",
    Min = 50,
    Max = 200,
    Callback = function(v)
        LocalPlayer.Character.Humanoid.JumpPower = v
    end
})

--------------------------------------------------
-- ⚙️ SETTING
--------------------------------------------------
SettingTab:CreateButton({
    Name = "Rejoin",
    Callback = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end
})

SettingTab:CreateButton({
    Name = "Anti AFK",
    Callback = function()
        local vu = game:GetService("VirtualUser")
        LocalPlayer.Idled:Connect(function()
            vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
        end)
    end
})
