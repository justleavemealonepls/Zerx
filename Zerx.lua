
local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local URL = "https://raw.githubusercontent.com/IruzXx/uilib/main/UILibrary.lua"

local function replaceOnce(source, old, new)
    local a, b = string.find(source, old, 1, true)
    assert(a, "Helixia patch failed: " .. old:sub(1, 45))
    return source:sub(1, a - 1) .. new .. source:sub(b + 1)
end

local success, Helixia = pcall(function()
    local source = game:HttpGet(URL)

    -- Purple / black theme
    local changes = {
        {"Color3.fromRGB(8,   8,   10)", "Color3.fromRGB(12, 9, 18)"},
        {"Color3.fromRGB(12,  12,  15)", "Color3.fromRGB(20, 15, 29)"},
        {"Color3.fromRGB(15,  15,  18)", "Color3.fromRGB(29, 21, 42)"},
        {"Color3.fromRGB(20,  20,  26)", "Color3.fromRGB(39, 29, 55)"},
        {"Color3.fromRGB(15,  45,  80)", "Color3.fromRGB(65, 37, 100)"},
        {"Color3.fromRGB(10,  10,  13)", "Color3.fromRGB(16, 12, 24)"},
        {"Color3.fromRGB(18,  18,  24)", "Color3.fromRGB(30, 23, 43)"},
        {"Color3.fromRGB(60,  160, 255)", "Color3.fromRGB(157, 91, 255)"},
        {"Color3.fromRGB(30,  100, 190)", "Color3.fromRGB(105, 55, 180)"},
        {"Color3.fromRGB(180, 180, 190)", "Color3.fromRGB(90, 82, 105)"},
        {"Color3.fromRGB(25,   25,  35)", "Color3.fromRGB(42, 32, 58)"},
        {"Color3.fromRGB(200, 200, 215)", "Color3.fromRGB(230, 222, 242)"},
        {"Color3.fromRGB(80,  80,  100)", "Color3.fromRGB(135, 117, 155)"},
        {"Color3.fromRGB(90,  190, 255)", "Color3.fromRGB(190, 145, 255)"},
        {"Color3.fromRGB(22,  22,  30)", "Color3.fromRGB(48, 36, 65)"},
    }

    for _, change in ipairs(changes) do
        source = replaceOnce(source, change[1], change[2])
    end

    -- Larger mobile layout
    local sizes = {
        {"local COL_WIDTH      = 155", "local COL_WIDTH      = 190"},
        {"local COL_HEADER_H   = 20", "local COL_HEADER_H   = 30"},
        {"local MODULE_H       = 16", "local MODULE_H       = 30"},
        {"local MODULE_PAD     = 0", "local MODULE_PAD     = 3"},
        {"local TOGGLE_SIZE    = 7", "local TOGGLE_SIZE    = 10"},
        {"local SETTINGS_W     = 210", "local SETTINGS_W     = 260"},
        {"local SETTINGS_ITEM  = 24", "local SETTINGS_ITEM  = 38"},
        {"Position         = UDim2.new(0.5, -450, 0.08, 0)",
         "Position         = UDim2.new(0.5, -227, 0.08, 0)"},
    }

    for _, change in ipairs(sizes) do
        source = replaceOnce(source, change[1], change[2])
    end

    -- Fixed-height settings panel
    source = replaceOnce(source,
[[        Size             = UDim2.new(0, SETTINGS_W, 0, 100),
        Visible          = false,
        AutomaticSize    = Enum.AutomaticSize.Y,
        LayoutOrder      = 9999,]],
[[        Size             = UDim2.new(0, SETTINGS_W, 0, 380),
        Visible          = false,
        LayoutOrder      = 9999,]])

    -- Touch-friendly scrolling
    source = replaceOnce(source,
[[        Size                   = UDim2.new(1, 0, 0, 0),
        AutomaticSize          = Enum.AutomaticSize.Y,
        ScrollBarThickness     = 2,]],
[[        Size                   = UDim2.new(1, 0, 1, -(COL_HEADER_H + 20)),
        Active                 = true,
        ScrollingEnabled       = true,
        ScrollingDirection     = Enum.ScrollingDirection.Y,
        ScrollBarThickness     = 6,]])

    -- Tap modules with settings to open them
    source = replaceOnce(source,
[[            rowBtn.MouseButton1Click:Connect(function()
                Module._enabled = not Module._enabled
                refreshToggle()
                if Module._onToggle then Module._onToggle(Module._enabled) end
            end)]],
[[            rowBtn.MouseButton1Click:Connect(function()
                local win = Module._window

                if #Module._settings > 0 then
                    if win._activeModule == Module then
                        win._closeSettings()
                    else
                        if win._activeModule then
                            win._activeModule._row.BackgroundColor3 = T.ModNormal
                        end

                        win._activeModule = Module
                        row.BackgroundColor3 = T.ModActive
                        win._openSettings(Module)
                    end
                else
                    Module._enabled = not Module._enabled
                    refreshToggle()
                    if Module._onToggle then
                        Module._onToggle(Module._enabled)
                    end
                end
            end)]])

    -- Larger dropdown controls
    source = replaceOnce(source,
        "Size        = UDim2.new(1, 0, 0, SETTINGS_ITEM + 2),",
        "Size        = UDim2.new(1, 0, 0, SETTINGS_ITEM + 10),")

    source = replaceOnce(source,
        "Size = UDim2.new(1,0,0,11),\n                        Text = string.upper(_i._label)",
        "Size = UDim2.new(1,0,0,14),\n                        Text = string.upper(_i._label)")

    source = replaceOnce(source,
        "Position = UDim2.new(0,0,0,13), Size = UDim2.new(1,0,0,16), Text = \"\",",
        "Position = UDim2.new(0,0,0,16), Size = UDim2.new(1,0,0,28), Text = \"\",")

    source = replaceOnce(source,
        "Size = UDim2.new(1,0,0,#_i._options * 16),",
        "Size = UDim2.new(1,0,0,#_i._options * 30),")

    source = replaceOnce(source,
        "BackgroundTransparency = 1, Size = UDim2.new(1,0,0,16),\n                            Text = opt",
        "BackgroundTransparency = 1, Size = UDim2.new(1,0,0,30),\n                            Text = opt")

    source = replaceOnce(source,
        "Text = opt, TextColor3 = T.TextPrimary, TextSize = 9,",
        "Text = opt, TextColor3 = T.TextPrimary, TextSize = 11,")

    return loadstring(source)()
end)

if not success then
    warn("LILLA error: " .. tostring(Helixia))
    return
end

Player:SetAttribute("GillaOwner", false)
Player:SetAttribute("Title", 0)
Player:SetAttribute("MonsterNow", "")

local Window = Helixia:CreateWindow({
    title = "LILLA",
    subtitle = "PRIVATE HUB",
    key = Enum.KeyCode.RightShift
})

-- LILLA CATEGORY
local Lilla = Window:AddCategory("Lilla")

-- ALL MENUS
local AllMenus = Lilla:AddModule("All menus", {
    desc = "Enable or disable all menus."
})

AllMenus:SetToggleCallback(function(enabled)
    Player:SetAttribute("GillaOwner", enabled)
end)

-- TITLE
local Title = Lilla:AddModule("Title", {
    desc = "Choose your player title."
})

Title:AddDropdown("Title", {
    options = {
        "Nothing",
        "Owner",
        "Content Creator",
        "Beta",
        "VIP",
        "Dev"
    },

    default = "Nothing",

    callback = function(value)
        local titles = {
            ["Nothing"] = 0,
            ["Owner"] = 1,
            ["Content Creator"] = 2,
            ["Beta"] = 3,
            ["VIP"] = 4,
            ["Dev"] = 5
        }

        Player:SetAttribute("Title", titles[value])
    end
})

-- MONSTER
local Monster = Lilla:AddModule("Monster", {
    desc = "Choose your monster."
})

Monster:AddDropdown("Monster", {
    options = {
        "Ape",
        "Grinner",
        "Robot",
        "Pickaxe"
    },

    default = "Ape",

    callback = function(value)
        local monsters = {
            ["Ape"] = "",
            ["Grinner"] = "Grinner",
            ["Robot"] = "Robot",
            ["Pickaxe"] = "Pickaxe"
        }

        Player:SetAttribute("MonsterNow", monsters[value])
    end
})

print("LILLA loaded successfully")
