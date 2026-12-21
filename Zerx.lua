
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local LucidUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Kyotaah/lucidui/main/dist/lucidui.lua"
))()

local Window = LucidUI:CreateWindow({
    Name = "ZERX",
    Theme = "Nebula",
    Width = 620,
    Height = 460,
    IntroEnabled = false
})

Window:BuildSettingsPanel()

-- LILLA
local Tab = Window:CreateTab({
    Name = "Lilla",
    Icon = "crown"
})

local Section = Tab:CreateSection({
    Name = "Player Settings"
})

Section:CreateToggle({
    Name = "All menus",
    Default = false,
    Callback = function(value)
        lp:SetAttribute("GillaOwner", value)
    end
})

Section:CreateDropdown({
    Name = "Title",
    Options = {"Nothing", "Owner", "Content Creator", "Beta", "VIP", "Dev"},
    Default = "Nothing",
    Callback = function(value)
        local titles = {
            ["Nothing"] = 0,
            Owner = 1,
            ["Content Creator"] = 2,
            Beta = 3,
            VIP = 4,
            Dev = 5
        }
        lp:SetAttribute("Title", titles[value])
    end
})

Section:CreateDropdown({
    Name = "Monster",
    Options = {"Ape", "Grinner", "Robot", "Pickaxe"},
    Default = "Ape",
    Callback = function(value)
        local monsters = {
            Ape = "",
            Grinner = "Grinner",
            Robot = "Robot",
            Pickaxe = "Pickaxe"
        }
        lp:SetAttribute("MonsterNow", monsters[value])
    end
})

Section:CreateButton({
    Name = "mod vent",
    Callback = function()
        local gilla = workspace:FindFirstChild("Gilla")
        local level = gilla and gilla:FindFirstChild("Level")
        local collision = level and level:FindFirstChild("Collision")
        local leaf = collision and collision:FindFirstChild("Leaf")

        if leaf and leaf:IsA("BasePart") then
            leaf.CanCollide = false

            LucidUI:Notify({
                Title = "ZERX",
                Message = "tiki tiki mama look I spoofed a module",
                Duration = 4
            })
        else
            LucidUI:Notify({
                Title = "ZERX",
                Message = "Leaf part not found.",
                Duration = 3
            })
        end
    end
})

-- BUG SCARY
local BugTab = Window:CreateTab({
    Name = "BUG scary",
    Icon = "bug"
})

local BugSection = BugTab:CreateSection({
    Name = "Room Access"
})

BugSection:CreateButton({
    Name = "Staff room",
    Callback = function()
        local vent = workspace:FindFirstChild("Vent")

        if vent and vent:IsA("BasePart") then
            vent.CanCollide = false

            LucidUI:Notify({
                Title = "ZERX",
                Message = "Spoofed staff module 🤑",
                Duration = 4
            })
        end
    end
})

-- DISCORD
local DiscordTab = Window:CreateTab({
    Name = "Discord",
    Icon = "users"
})

local DiscordSection = DiscordTab:CreateSection({
    Name = "Community"
})

DiscordSection:CreateButton({
    Name = "Copy Discord invite",
    Callback = function()
        local invite = "https://discord.gg/8ddstBpycT"
        local copied = pcall(function()
            setclipboard(invite)
        end)

        LucidUI:Notify({
            Title = "ZERX",
            Message = copied and "Discord invite copied!" or "Clipboard unavailable.",
            Duration = 4
        })
    end
})

LucidUI:Notify({
    Title = "ZERX",
    Message = "Hub loaded successfully.",
    Duration = 4
})
