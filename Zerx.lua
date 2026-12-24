-- ZERX | FULL SCRIPT
-- Intro + Monkey Heads + Lilla + Zilla + BUG scary + Discord

local Players = game:GetService("Players")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local TweenService = game:GetService("TweenService")
local lp = Players.LocalPlayer

-- PIXEL ART
local ROWS = {
	"...........sss...........................................................................................s........................",
	"......SSSffFFFfs....................................................................................sfS.SFS.....ssSSS.............",
	".....SFFFFFFFFFSSfSs......SSfSs....ss.............sSSSSSSSs..SfSSs...SfSs.........ssSSfS..SfS.......SFFSFFfS.sSfFFFFFS.ssSSffs....",
	".....fFFFFFFFFSSFFFFS....SFFFFFS..SFSs...Sfs.....sFFFFFFFFFSSFFFFfs.sFFFfs.....sSfFFFFFFSsFFFfs.....FFFSFFfSSFFFFFFFFSfFFFFFFSs...",
	".....fffSSSFFFSSFFFFFSSsSFFFFFFFS.fFFS..SFfSs....SFFFFFFFFFSFFFFFFFssFFFFFSssSSFFFFFFFFFSSFFFFFSssSsFFFSFFffFFFFFFFfFFFFFFFFFSS...",
	".....sSSSSFFFSSSfFFFFFFFFFFFFFFFSSfFFSsSFFSSS....SFFFFFFFFSSFFFFFFFSSfFFFFFFFFSFFFFFFFFSSSFFFFFFFFFSFFFfFFFFFfFFSSSSFFFFFfFFSSSs..",
	"......sSSSFFSSSSSFFFFFFFFFFFSFFFSSSFFFSFFSSSs....sFFFSFFFSSSFFFSFFFSSSFFFFFFFFSFFFSSfFSSSSSFFFFFFFFSFFFFFFFFSSFFSSSSFFFSSSFfSSS...",
	"......sfFFFFFSS.SFFSfFFfSFFFSSFFSSSfFFFFfSSS.....sFFFFFFSSSSFFFSfFFSSSFFSfFFfSSSFFFSSSSSS.fFfSfFFfSSFFFFFFFSSSFFSSs.SFFFSSfSSS....",
	"......fFFFFFFSSsfFfSffSSSfFFSFFfSSsSFFFFSSS......sFFFFfSSSSsFFFfFFSSSfFfSffSSSSSSFFFSSSSs.fFSSffSSSSFFFFFFfSSfFFSS...SFFFSsSSs....",
	".....sFFFFFFSSSsFFFFFFFSSfFFFFfSSS..SFFFSSs......sFFFfSSSS.sFFFFFSSSSFFFFFFfSSS.sfFFFsss.sFFFFFFfSSSFFFFFFfSSfFFSS....SFFFSss.....",
	"......SFFFSSSSSSFFFFFFSSSfFFFfSfFfS.fFFFFS.......SFFFSSSS..sFFFFSSFFSFFFFFFSSs.sssFFFfs..SFFFFFFSSssFFFFFFfSSfFFSS..sssfFFFS......",
	".....sfFFSSSSS.SFFfffSSSSFFFFFSFFfSSFFFFFFs.....SFFFFSSs...sFFFFFSFFfFFfffSSSSSFfsSFFFfs.fFFfffSSSsSFFFFFFfSSFFFSS.SFFssFFFFs.....",
	".....SFFfSSSSSsSFfSSSSSSSFFFFFFFFSSFFSSFFFfs....SFFFfSS....SFFFFFFFFfFfSSSSSSSFFFSSfFFFSsfFfSSSSSSsSFFfFFFSSSFFFfSsFFFSSSFFFfs....",
	"....SFFFFFFFFFfFFffFFFFFFFFFFFFFFSfFfSSSFFFSs...sSFFSSS....SFFFFFFFFFFffFFFFFFFFFFFFFFFFSFFfFFFFFFffFfSFFFSSSFFFfSSFFFFFFFFFFfs...",
	"....fFFFFFFFFFSFFFFFFFFFFFFSfFFFFSFFSSSsfFFSS....fFFSSS....SFFSfFFFfFFFFFFFFFFFFFFFFFFFFfFFFFFFFFFfFFSSFFFSSSFFFSSSFFFFFFFFFFFS...",
	"...sFFFFFFFFFfSFFFFFFFFFSFFSSSFFSfFSSSs.sffSSs...SFSSSs....SFfSSfFFfFFFFFFFFFSFFFffffFFFfFFFFFFFFFSFFSSFFFSSSFFfSSSFFFffffFFFSSS..",
	"....SFfSSSSSSSSfSSSSSSSSSSSSSsSSSSSSSS...sSSS.....SSSS.....sSSSSsSSSfSSSSSSSSSSSSSSSSSSSSfSSSSSSSSSFSSSSFSSS.ffSSS.SSSSSSSSSSSSS..",
	".....SSSSSSSSSSSSSSSSSSSSSSSS..SSSSSS.....sSs......SS.......sSSs.sSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSsSSSS.sSSSs..sSSSSSSSSSSs..",
	"......SSs.......SSsss......s....s.............................s....s.SSsss................SSsss.....SS...SS....Ss.................",
}

local function useImage(label)
	label.TextTransparency = 1

	local box = Instance.new("Frame")
	box.Size = label.Size
	box.Position = label.Position
	box.ZIndex = label.ZIndex
	box.BackgroundTransparency = 1

	local w, h = #ROWS[1], #ROWS

	for y, row in ROWS do
		local x = 1

		while x <= w do
			local c = row:sub(x, x)
			local last = x

			while last < w and last - x < 5 and row:sub(last + 1, last + 1) == c do
				last += 1
			end

			if c ~= "." then
				local k = 1 - math.abs((x + last) / 2 / w * 2 - 1)

				local p = Instance.new("Frame")
				p.BorderSizePixel = 0
				p.Position = UDim2.fromScale((x - 1) / w, (y - 1) / h)
				p.Size = UDim2.fromScale((last - x + 1) / w, 1 / h)
				p.ZIndex = label.ZIndex

				p.BackgroundColor3 = (c == "F" or c == "f")
					and Color3.fromRGB(255, 40, 40):Lerp(Color3.fromRGB(40, 255, 80), k)
					or Color3.fromRGB(100, 50, 115)

				p.BackgroundTransparency = (c == "f" or c == "s") and 0.45 or 0
				p.Parent = box
			end

			x = last + 1
		end
	end

	box.Parent = label.Parent
end

-- PART 1: MONKEY HEADS

local BLUE = Color3.fromRGB(45, 55, 190)
local GREY = Color3.fromRGB(205, 208, 212)
local DARK = Color3.fromRGB(20, 20, 25)

local function piece(model, head, size, offset, color, round)
	local p = Instance.new("Part")
	p.Size = size
	p.Color = color
	p.Material = Enum.Material.SmoothPlastic
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = true
	p.Massless = true

	if round then
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Sphere
		mesh.Parent = p
	end

	p.CFrame = head.CFrame * CFrame.new(offset)

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = head
	weld.Part1 = p
	weld.Parent = p

	p.Parent = model
	return p
end

local function hideHat(item)
	if not item:IsA("Accessory") then return end

	local handle = item:WaitForChild("Handle", 5)
	if not handle then return end

	local a = handle:FindFirstChildWhichIsA("Attachment")

	if a and (a.Name:find("Hat") or a.Name:find("Hair") or a.Name:find("Face")) then
		handle.Transparency = 1
	end
end

local function addMonkeyHead(character)
	if character:FindFirstChild("MonkeyHead") then return end

	local head = character:WaitForChild("Head", 10)
	if not head then return end

	task.wait(0.5)

	head.Transparency = 1

	local face = head:FindFirstChildWhichIsA("Decal")
	if face then
		face.Transparency = 1
	end

	for _, item in character:GetChildren() do
		task.spawn(hideHat, item)
	end

	character.ChildAdded:Connect(hideHat)

	local model = Instance.new("Model")
	model.Name = "MonkeyHead"
	model.Parent = character

	local V = Vector3.new

	piece(model, head, V(1.8, 1.8, 1.8), V(0, 0.12, 0), BLUE, true)

	for _, side in {-1, 1} do
		piece(model, head, V(0.7, 0.7, 0.35), V(side * 0.98, 0.1, 0), BLUE, true)
		piece(model, head, V(0.4, 0.4, 0.2), V(side * 1.03, 0.1, -0.14), GREY, true)
		piece(model, head, V(0.1, 0.1, 0.1), V(side * 0.11, -0.2, -0.92), DARK, true)
	end

	piece(model, head, V(1.3, 1.2, 0.5), V(0, -0.1, -0.68), GREY, true)
	piece(model, head, V(0.45, 0.06, 0.06), V(0, -0.45, -0.88), DARK)

	-- Black rectangle over the eyes
	local bar = piece(
		model,
		head,
		V(1.75, 0.45, 0.08),
		V(0, 0.15, -0.98),
		Color3.new(0, 0, 0)
	)

	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 200
	gui.LightInfluence = 0
	gui.Parent = bar

	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(0.92, 0.7)
	label.Position = UDim2.fromScale(0.04, 0.15)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.PermanentMarker
	label.Text = "ZERX PRESENTS"
	label.TextScaled = true
	label.TextColor3 = Color3.new(1, 1, 1)
	label.Parent = gui

	useImage(label)

	local gradient = Instance.new("UIGradient")
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 40, 40)),
		ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 255, 80)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 40, 40)),
	})
	gradient.Parent = label
end

local function onPlayer(player)
	player.CharacterAdded:Connect(addMonkeyHead)

	if player.Character then
		task.spawn(addMonkeyHead, player.Character)
	end
end

Players.PlayerAdded:Connect(onPlayer)

for _, player in Players:GetPlayers() do
	onPlayer(player)
end

-- PART 2: INTRO

ReplicatedFirst:RemoveDefaultLoadingScreen()

local RED = Color3.fromRGB(220, 40, 40)
local GREEN = Color3.fromRGB(40, 210, 80)
local CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789$#@%&*<>[]{}+="

local function randomChar()
	local i = math.random(#CHARS)
	return CHARS:sub(i, i)
end

local playerGui = lp:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ZerxIntro"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 100
gui.Parent = playerGui

local screen = Instance.new("Frame")
screen.Size = UDim2.fromScale(1, 1)
screen.BackgroundColor3 = Color3.new(0, 0, 0)
screen.BorderSizePixel = 0
screen.Parent = gui

local holder = Instance.new("Frame")
holder.AnchorPoint = Vector2.new(0.5, 0.5)
holder.Position = UDim2.fromScale(0.5, 0.5)
holder.Size = UDim2.fromScale(0.85, 0.85)
holder.BackgroundTransparency = 1
holder.Parent = screen

Instance.new("UIAspectRatioConstraint", holder)

local function circle(u, v, cu, cv, r)
	return (u - cu)^2 + (v - cv)^2 <= r^2
end

local function shade(u, v)
	local nose =
		circle(u, v, -0.09, 0.25, 0.055)
		or circle(u, v, 0.09, 0.25, 0.055)

	local mouth = math.abs(u) < 0.27 and math.abs(v - (0.53 - u^2)) < 0.04

	if nose or mouth then
		return nil
	end

	local face =
		circle(u, v, -0.2, -0.08, 0.3)
		or circle(u, v, 0.2, -0.08, 0.3)
		or (u / 0.47)^2 + ((v - 0.33) / 0.35)^2 <= 1

	if face then
		return 0
	end

	local skull = circle(u, v, 0, 0.05, 0.72)

	local ears =
		circle(u, v, -0.74, -0.05, 0.25)
		or circle(u, v, 0.74, -0.05, 0.25)

	local tuft =
		circle(u, v, 0, -0.73, 0.1)
		or circle(u, v, -0.15, -0.69, 0.08)
		or circle(u, v, 0.15, -0.69, 0.08)

	if skull or ears or tuft then
		return 0.55
	end

	return nil
end

local cells = {}
local N = 36

for y = 0, N - 1 do
	for x = 0, N - 1 do
		local transparency = shade(
			(x + 0.5) / N * 2 - 1,
			(y + 0.5) / N * 2 - 1
		)

		if transparency then
			local t = Instance.new("TextLabel")
			t.Size = UDim2.fromScale(1.25 / N, 1.25 / N)
			t.Position = UDim2.fromScale(x / N, y / N)
			t.BackgroundTransparency = 1
			t.Font = Enum.Font.PermanentMarker
			t.TextScaled = true
			t.Text = randomChar()

			local k = 1 - math.abs((x + 0.5) / N * 2 - 1)
			t.TextColor3 = RED:Lerp(GREEN, k)
			t.TextTransparency = transparency * 0.6

			local shadow = t:Clone()
			shadow.Position += UDim2.fromScale(0.22 / N, 0.22 / N)
			shadow.TextColor3 = Color3.fromRGB(100, 50, 115)
			shadow.ZIndex = 0
			shadow.Parent = holder

			t.Parent = holder

			table.insert(cells, {t, shadow})
		end
	end
end

local bar = Instance.new("Frame")
bar.AnchorPoint = Vector2.new(0.5, 0.5)
bar.Position = UDim2.fromScale(0.5, 0.46)
bar.Size = UDim2.fromScale(0.92, 0.13)
bar.BackgroundColor3 = Color3.new(0, 0, 0)
bar.BorderSizePixel = 0
bar.ZIndex = 2
bar.Parent = holder

local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(0.94, 0.65)
title.Position = UDim2.fromScale(0.03, 0.18)
title.BackgroundTransparency = 1
title.Font = Enum.Font.PermanentMarker
title.TextScaled = true
title.TextColor3 = Color3.new(1, 1, 1)
title.Text = "ZERX PRESENTS"
title.MaxVisibleGraphemes = 0
title.ZIndex = 3
title.Parent = bar

useImage(title)

local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, RED),
	ColorSequenceKeypoint.new(0.5, GREEN),
	ColorSequenceKeypoint.new(1, RED),
})
gradient.Parent = title

-- SKIP BUTTON

local SKIP_ROWS = {
	"..............SS........S............",
	".............SFFS......SFS...........",
	"........SSSS.SFFS.SFS.SFFSSSSSSSSS...",
	"....SSFFFFFFSSFFSSFFSSSFSSSFFFFFFFS..",
	"...SFFFFFFFFSSFFSFFFSSSFFSFFFFFFFFSS.",
	"...SFFFFSFFSSSFFFFFSSSSFFSFFFSFFFSSS.",
	"....FFFSSFSSSSFFFFSSS.FFFSFFFFFFSSSS.",
	"....SFFFSSSSSSFFFFFFFSFFFSFFFFFSSSS..",
	".....SFFFSSS.SFFFFFFSSFFFSFFFSSSSS...",
	"......SFFF...FFFFSFFSSFFFSFFFSSS.....",
	"...SFS.SFFF..FFFSSFFSSFFFFFFFSS......",
	"...FFFSSFFFSSFFSSSFFFFFFFFFFSSS......",
	"..SFFFFFFFFFSFFSSSFFFSFFSSFFSS.......",
	"..SFFFFFFFFFSFFSSFFFFSFFSSFSSS.......",
	"...SSSSSSSSSSFSSSSFSSSFFSSSSSS.......",
	"....SSSSSSSSSSSSS.SSSSSSSS.SS........",
	".............SSS...SS..SS............",
}

local skipped = false

local skip = Instance.new("TextButton")
skip.AnchorPoint = Vector2.new(0.5, 0)
skip.Position = UDim2.fromScale(0.5, 0.04)
skip.Size = UDim2.fromScale(0.3, 0.1)
skip.BackgroundTransparency = 1
skip.Text = ""
skip.Modal = true
skip.ZIndex = 10
skip.Parent = screen

Instance.new("UIAspectRatioConstraint", skip).AspectRatio =
	#SKIP_ROWS[1] / #SKIP_ROWS

for y, row in SKIP_ROWS do
	for x = 1, #row do
		local c = row:sub(x, x)

		if c ~= "." then
			local p = Instance.new("Frame")
			p.BorderSizePixel = 0
			p.Position = UDim2.fromScale(
				(x - 1) / #row,
				(y - 1) / #SKIP_ROWS
			)
			p.Size = UDim2.fromScale(1 / #row, 1 / #SKIP_ROWS)
			p.BackgroundColor3 = c == "F"
				and Color3.fromRGB(255, 30, 30)
				or Color3.fromRGB(110, 0, 0)
			p.ZIndex = 10
			p.Parent = skip
		end
	end
end

skip.Activated:Connect(function()
	skipped = true
end)

local start = os.clock()

while not skipped and os.clock() - start < 6 do
	for _ = 1, 80 do
		local pair = cells[math.random(#cells)]
		local char = randomChar()
		pair[1].Text = char
		pair[2].Text = char
	end

	title.MaxVisibleGraphemes = math.floor((os.clock() - start) * 7)
	task.wait(0.05)
end

-- FADE OUT

local info = TweenInfo.new(1, Enum.EasingStyle.Linear)

local function fadeOut(item)
	if item:IsA("TextLabel") then
		TweenService:Create(item, info, {
			TextTransparency = 1,
			BackgroundTransparency = 1
		}):Play()

	elseif item:IsA("GuiObject") then
		TweenService:Create(item, info, {
			BackgroundTransparency = 1
		}):Play()
	end
end

fadeOut(screen)

for _, item in screen:GetDescendants() do
	fadeOut(item)
end

task.wait(1)
gui:Destroy()

-- ZERX HUB UI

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

-- LILLA AND ZILLA

local function createPlayerTab(name)
	local Tab = Window:CreateTab({
		Name = name,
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
		Options = {
			"Ape",
			"Grinner",
			"Robot",
			"Pickaxe"
		},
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
end

createPlayerTab("Lilla")
createPlayerTab("Zilla")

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
