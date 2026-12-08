-- Studio demo for the Yen library. Demo key: yen_key
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Yen = require(ReplicatedStorage:WaitForChild("Yen"))

-- Studio has no file functions, so tests can ask for stand-ins backed by Workspace attributes
-- (set YenFakeFiles on Workspace before pressing Play; seed a file with the attribute "YenFile_<name>").
if workspace:GetAttribute("YenFakeFiles") then
	local function attr(path) return "YenFile_" .. (string.gsub(path, "[^%w]", "_")) end
	Yen._env.isfile = function(path) return workspace:GetAttribute(attr(path)) ~= nil end
	Yen._env.readfile = function(path) return workspace:GetAttribute(attr(path)) end
	Yen._env.writefile = function(path, data)
		if #data < 4000 then workspace:SetAttribute(attr(path), data) end
	end
end

-- Studio clients cannot make web requests, so the demo chat reaches the chat server one of two ways:
--   * a RemoteFunction named YenChatBridge (a server script forwarding to the chat server), or
--   * with the Workspace attribute YenChatRelay set, requests are parked in a folder for a test to answer.
local chatTransport
local send
if workspace:GetAttribute("YenChatRelay") then
	local folder = Instance.new("Folder")
	folder.Name = "YenChatRelay"
	folder.Parent = ReplicatedStorage
	local count = 0
	send = function(method, path, body)
		count += 1
		local req = Instance.new("StringValue")
		req.Name = "Req" .. count
		req.Value = HttpService:JSONEncode({ method = method, path = path, body = body })
		req.Parent = folder
		while req:GetAttribute("Res") == nil do req:GetAttributeChangedSignal("Res"):Wait() end
		local res = { StatusCode = req:GetAttribute("Status") or 200, Body = req:GetAttribute("Res") }
		req:Destroy()
		return res
	end
else
	local bridge = ReplicatedStorage:WaitForChild("YenChatBridge", 3)
	if bridge then
		send = function(method, path, body) return bridge:InvokeServer(method, path, body) end
	end
end
if send then
	local function call(method, path, body)
		local res = send(method, path, body and HttpService:JSONEncode(body) or nil)
		local ok, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
		if res.StatusCode ~= 200 then error(ok and data.error or ("server returned " .. tostring(res.StatusCode)), 0) end
		return data
	end
	chatTransport = {
		Poll = function(after) return call("GET", "/messages?room=studio&after=" .. after .. "&wait=20&sid=studio-" .. LocalPlayer.UserId) end,
		Send = function(message)
			message.room = "studio"
			return call("POST", "/messages", message)
		end,
	}
end

local slow = workspace:GetAttribute("YenLoaderSlow") or 1 -- stretches the loader so a test can look at it

-- test switches: YenPremium = "On" (premium version) / "Off" (the script has no premium at all),
-- YenHomeBack = "Button", "Logo", "Profile", "Pinned" or several separated by commas, YenHome = "Off"
local premiumMode = workspace:GetAttribute("YenPremium")
local homeBack = workspace:GetAttribute("YenHomeBack")

local Window = Yen:CreateWindow({
	Title = "Yen",
	SubTitle = "Interface Suite",
	ToggleKey = Enum.KeyCode.RightShift,
	-- the terms screen comes before everything else (test switch: set YenTerms on Workspace to see it)
	Terms = workspace:GetAttribute("YenTerms") and {
		Version = "1",
		Sections = {
			{ Title = "1. Using this script", Text = "By pressing Accept you agree to everything written here. If you do not agree, press Decline and nothing is loaded." },
			{ Title = "2. Your account", Text = "Whatever happens to your account while you use this script is your own responsibility." },
			{ Title = "3. Keys", Text = "A key is for one person. Sharing or reselling a key can get it removed." },
		},
	} or nil,
	KeySystem = {
		Enabled = workspace:GetAttribute("YenNoKey") ~= true,
		Key = "yen_key",
		Link = "https://example.com/get-key",
		Note = "Enter your key to unlock the interface",
		SaveKey = true,
		Duration = 24,
	},
	Loader = {
		Enabled = workspace:GetAttribute("YenLoader") ~= "Off",
		Style = workspace:GetAttribute("YenLoader") or "Bar",
		Steps = {
			{ Text = "Loading security measures", Time = 0.9 * slow },
			{ Text = "Checking Luarmor whitelist", Time = 1.1 * slow },
			{ Text = "Verifying key", Time = 0.8 * slow },
			{ Text = "Building interface", Time = 0.7 * slow, Run = function()
				if workspace:GetAttribute("YenLoaderFail") then return false, "Whitelist check failed." end
				return true
			end },
		},
	},
	Chat = { Enabled = true, Room = "studio", Transport = chatTransport },
	Premium = premiumMode ~= "Off" and {
		Active = premiumMode == "On",
		Url = "https://example.com/premium",
		Perks = { "No key, ever", "Hide the island", "Early access to updates" },
	} or nil,
	Home = workspace:GetAttribute("YenHome") ~= "Off" and {
		Back = homeBack and string.split(homeBack, ",") or nil,
		Changelog = {
			{ Title = "Version 1.4", Date = "8 Dec", Lines = { "Configs, themes and pop-ups", "A terms screen", "Your own profile page: click your name" } },
			{ Title = "Version 1.3", Date = "5 Dec", Lines = { "A home page that is part of the window", "A premium box on the home page" } },
			{ Title = "Version 1.2", Date = "5 Dec", Lines = { "Boxes can be dragged anywhere", "The watermark can be moved", "A smaller compact pill" } },
		},
		Links = { { Title = "Copy Discord invite", Url = "https://discord.gg/example" } },
	},
})

local Home = Window:AddTab({ Title = "Main", Icon = "mixer-horizontal" })
local Player = Window:AddTab({ Title = "Player", Icon = "person" })
local Visuals = Window:AddTab({ Title = "Visuals", Icon = "eye-open" })
local Plain = Window:AddTab({ Title = "World" }) -- no icon: falls back to the letter

local general = Home:AddSection({ Title = "General", Side = "Left" })
-- Description puts a small (i) next to the title; a click on it shows the words.
-- Flag gives the option a name: options with a flag are what a config saves (Settings > Configs).
general:AddToggle({ Title = "Enable feature", Default = true, Flag = "Feature", Description = "Turns the main feature on. This is where a longer explanation of an option goes, so the page itself stays short.", Callback = function(v) print("feature", v) end })
general:AddToggle({ Title = "Silent mode", Flag = "Silent", Callback = function(v) print("silent", v) end })
general:AddSlider({ Title = "Speed", Min = 0, Max = 100, Default = 64, Suffix = "%", Flag = "Speed", Description = "How fast it goes, as a share of full speed.", Callback = function(v) print("speed", v) end })
general:AddDropdown({ Title = "Mode", Options = { "Relaxed", "Balanced", "Aggressive" }, Default = "Balanced", Flag = "Mode", Callback = function(v) print("mode", v) end })
general:AddButton({ Title = "Send a notification", Callback = function()
	Yen:Notify({ Title = "Hello", Content = "This is what a notification looks like.", Type = "Success" })
end })

local look = Home:AddSection({ Title = "Appearance", Side = "Right" })
look:AddInput({ Title = "Display name", Default = "Yen user", Callback = function(v) print("name", v) end })
look:AddKeybind({ Title = "Quick action", Default = Enum.KeyCode.G, Callback = function() print("quick action") end })
look:AddColorPicker({ Title = "Highlight color", Default = Color3.fromRGB(124, 108, 255), Callback = function(c) print("color", c) end })
look:AddDivider()
look:AddParagraph({ Title = "About", Content = "Every control on this page comes from a template in the design file." })

-- pop-ups: Alert, Confirm and Prompt wait for the answer; Popup takes every option
local pops = Home:AddSection({ Title = "Pop-ups", Side = "Right" })
pops:AddButtonRow({
	{ Title = "Warning", Callback = function()
		Yen:Alert("Heads up", "This is what a warning looks like.", "Warning")
	end },
	{ Title = "Confirm", Callback = function()
		local yes = Yen:Confirm({ Title = "Reset everything?", Content = "Every option goes back to how it started.", Confirm = "Reset", Danger = true })
		Yen:Notify({ Title = "Confirm", Content = yes and "You said yes." or "You said no." })
	end },
})
pops:AddButtonRow({
	{ Title = "Ask", Callback = function()
		local name = Yen:Prompt({ Title = "Name this spot", Content = "Pick a name you will recognise later.", Placeholder = "Corner three" })
		if name then Yen:Notify({ Title = "Prompt", Content = "You typed: " .. name }) end
	end },
	{ Title = "Custom", Style = "Primary", Callback = function()
		Yen:Popup({
			Title = "Update 1.4", Type = "Success",
			Content = "Configs, themes, pop-ups and a profile page.",
			Checkbox = "Don't show this again",
			Buttons = { { Title = "Later" }, { Title = "Nice", Style = "Primary" } },
		})
	end },
})

local status = Home:AddSection({ Title = "Status", Side = "Left" })
status:AddLabel("Everything is running. Press RightShift to hide the interface at any time.")

local move = Player:AddSection({ Title = "Movement" })
move:AddSlider({ Title = "Walk speed", Min = 8, Max = 64, Default = 16, Callback = function(v)
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = v end
end })
move:AddSlider({ Title = "Jump height", Min = 4, Max = 40, Default = 7.2, Step = 0.1, Callback = function(v)
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum then hum.UseJumpPower = false; hum.JumpHeight = v end
end })
move:AddKeybind({ Title = "Sprint", Default = Enum.KeyCode.LeftControl, Callback = function() print("sprint") end })
local tags = Player:AddSection({ Title = "Selection" })
tags:AddDropdown({ Title = "Tags", Multi = true, Options = { "Alpha", "Beta", "Gamma", "Delta", "Epsilon", "Zeta" }, Default = { "Alpha" }, Callback = function(v) print("tags", table.concat(v, ",")) end })

-- model preview with an ESP-style box drawn on its overlay
local esp = Visuals:AddSection({ Title = "ESP", Side = "Left" })
local box = Instance.new("Frame")
box.BackgroundTransparency = 1
box.Visible = false
local outline = Instance.new("UIStroke")
outline.Color = Color3.new(1, 1, 1)
outline.Thickness = 1
outline.Parent = box
local preview = esp:AddModelPreview({ Title = "Preview", Height = 190, Update = function(p)
	local pos, size = p:GetBounds()
	if pos then box.Position, box.Size = pos, size end
end })
box.Parent = preview.Overlay
esp:AddToggle({ Title = "Box", Default = true, Callback = function(v) box.Visible = v end })
box.Visible = true
esp:AddColorPicker({ Title = "Box color", Default = Color3.new(1, 1, 1), Callback = function(c) outline.Color = c end })
task.spawn(function()
	local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	if not LocalPlayer:HasAppearanceLoaded() then LocalPlayer.CharacterAppearanceLoaded:Wait() end
	preview:SetModel(character)
end)

local world = Visuals:AddSection({ Title = "World", Side = "Right" })
world:AddToggle({ Title = "Fullbright", Callback = function(v) game.Lighting.Brightness = v and 4 or 3 end })
world:AddSlider({ Title = "Field of view", Min = 50, Max = 110, Default = 70, Callback = function(v) workspace.CurrentCamera.FieldOfView = v end })

local misc = Plain:AddSection({ Title = "Weather" })
misc:AddDropdown({ Title = "Time of day", Options = { "Morning", "Noon", "Evening", "Night" }, Default = "Noon", Callback = function(v)
	game.Lighting.ClockTime = ({ Morning = 8, Noon = 12, Evening = 18, Night = 0 })[v]
end })
misc:AddSlider({ Title = "Fog distance", Min = 100, Max = 5000, Default = 2000, Step = 50 })

Yen:Notify({ Title = "Yen", Content = "Interface loaded.", Duration = 4 })
