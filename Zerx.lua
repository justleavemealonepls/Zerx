
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

local LucidUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/Kyotaah/lucidui/main/dist/lucidui.lua"
))()

local Window = LucidUI:CreateWindow({
    Name = "LILLA",
    Theme = "Nebula",
    Width = 620,
    Height = 460,
    IntroEnabled = false
})

Window:BuildSettingsPanel()

-- LILLA TAB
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
    Options = {
        "Nothing",
        "Owner",
        "Content Creator",
        "Beta",
        "VIP",
        "Dev"
    },
    Default = "Nothing",
    Callback = function(value)
        local titles = {
            ["Nothing"] = 0,
            ["Owner"] = 1,
            ["Content Creator"] = 2,
            ["Beta"] = 3,
            ["VIP"] = 4,
            ["Dev"] = 5
        }

        lp:SetAttribute("Title", titles[value])
    end
})

Section:CreateDropdown({
    Name = "Monster",
    Options = {
        "Ape",
        "Grinner",
        "Robot",
        "Pickaxe"
    },
    Default = "Ape",
    Callback = function(value)
        local monsters = {
            ["Ape"] = "",
            ["Grinner"] = "Grinner",
            ["Robot"] = "Robot",
            ["Pickaxe"] = "Pickaxe"
        }

        lp:SetAttribute("MonsterNow", monsters[value])
    end
})

-- BUG SCARY TAB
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
                Title = "BUG scary",
                Message = "Vent collision disabled.",
                Duration = 3
            })
        else
            LucidUI:Notify({
                Title = "BUG scary",
                Message = "Workspace.Vent was not found.",
                Duration = 3
            })
        end
    end
})

LucidUI:Notify({
    Title = "LILLA",
    Message = "Hub loaded successfully.",
    Duration = 4
})
