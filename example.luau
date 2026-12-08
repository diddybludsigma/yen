-- Example for the single-file build (Yen.luau).
-- Host Yen.luau somewhere and load it by URL, or load it from a local file as below.
local Yen = loadstring(readfile("Yen.luau"))()
-- local Yen = loadstring(game:HttpGet("https://raw.githubusercontent.com/diddybludsigma/yen/main/Yen.luau"))()

local Window = Yen:CreateWindow({
	Title = "Yen",
	SubTitle = "Interface Suite",
	ToggleKey = Enum.KeyCode.RightShift,
	ConfigFolder = "Yen", -- settings, configs, themes, box order, the remembered key and the icon sheet are saved in this folder

	-- The terms screen comes before everything else. Accept: the script goes on, and the answer is
	-- remembered for each Roblox account until Version changes. Decline: nothing loads and the script stops here.
	Terms = {
		Version = "1",
		Sections = {
			{ Title = "1. Using this script", Text = "By pressing Accept you agree to everything written here." },
			{ Title = "2. Your account", Text = "Whatever happens to your account while you use this script is your own responsibility." },
		},
		-- Content = "one block of text instead of Sections", Title, SubTitle, Accept, Decline, Note
		-- MustScroll = false (Accept works before the end is reached), Remember = false, Declined = function() end
	},

	KeySystem = {
		Key = "yen_key", -- the key people must enter (Keys = { "a", "b" } accepts several)
		-- Validate = function(key) return key == "something", "optional message" end, -- or check it yourself
		Link = "https://example.com/get-key", -- copied by the Get Key button
		Note = "Enter your key to unlock the interface",
		SaveKey = true, -- remember the key in <ConfigFolder>/key.json ...
		Duration = 24, -- ... for this many hours, then ask for it again (0 = never ask again)
	},

	-- Shown after the key screen. Style: "Bar" (one progress bar, the default), "Steps" (checklist) or "Terminal" (log lines).
	Loader = {
		Style = "Bar",
		Steps = {
			{ Text = "Loading security measures", Time = 0.9 },
			{ Text = "Checking Luarmor whitelist", Time = 1.1 },
			{ Text = "Verifying key", Time = 0.8 },
			-- A step can do real work: Run may yield. Return false (and a message) to stop loading.
			{ Text = "Building interface", Time = 0.4, Run = function() return true end },
		},
	},

	-- Chat panel, opened from the speech-bubble button on the island at the top.
	-- Url is your deployed copy of the chat-server folder (see chat-server/README.md).
	Chat = {
		Url = "https://your-app.up.railway.app",
		Room = "global",
		-- Token = "the same value as CHAT_TOKEN on the server",
	},

	-- The start page. It is part of the window, not one of your tabs, and it is what people see first.
	-- Back = how they get back to it: "Pinned" (a Home row above the tabs, the default), "Button" (house
	-- button in the title bar), "Logo" (click the logo or the name) or "Profile" (click the profile card).
	-- A list works too.
	Home = {
		Back = "Pinned",
		Changelog = {
			{ Title = "Version 1.0", Date = "5 Dec", Lines = { "First release", "Added the Visuals tab" } },
		},
		Links = { { Title = "Copy Discord invite", Url = "https://discord.gg/your-invite" } },
		-- Stats = { { Title = "Version", Value = "1.0" } },  -- extra tiles (Value can be a function)
		-- Greeting = "Welcome back", SubTitle = "Any line you like", Start = false (do not open on it)
	},
	-- Home = false,        -- no start page

	-- Leave Premium out if your script has no premium version. With it, the home page gets a premium
	-- box (your perks, the time left on the key, a button that copies Url) and hiding the island becomes
	-- a premium perk. Nothing is shown locked. Decide Active in your own loader (for example from the
	-- kind of key that was used); the interface only shows the result.
	Premium = {
		Active = false,
		Url = "https://example.com/premium", -- copied by the Get Premium button
		Perks = { "No key, ever", "Hide the island", "Early access to updates" },
	},

	-- The player's own page (click the profile card): time used, a calendar of the days, streaks, games,
	-- busiest hours and most used features. Counted on their machine only.
	Profile = { Game = "My Game" }, -- the name this game is listed under; leave Profile out to use the place's name
	-- Profile = false,     -- no profile page and nothing is counted

	-- Configs = { Scope = "Lobby" }, -- configs are kept apart for each game; this names the group yourself
	-- Configs = false,     -- no Configs box in Settings

	-- Island = false,      -- no island at the top (this also turns the chat off)
	-- Watermark = false,   -- or a string to show instead of the player name (it can be dragged anywhere; its place is remembered)
	-- KeybindList = false,
	-- Welcome = false,     -- skip the first-run setup wizard
})

-- Tab icons: any name from ICONS.md (Radix Icons), an image id, or leave Icon out for a letter.
-- print(table.concat(Yen:GetIcons(), ", ")) lists every name.
local Main = Window:AddTab({ Title = "Main", Icon = "home" })
local Visuals = Window:AddTab({ Title = "Visuals", Icon = "eye-open" })
local Misc = Window:AddTab({ Title = "Misc" }) -- no icon: shows the letter M

local section = Main:AddSection({ Title = "General", Side = "Left" }) -- Side is optional
-- Flag names the option: configs save every option that has one (Save = false leaves one out).
-- Description puts a small (i) next to the title; a click on it shows the words.
-- A box can have one too: tab:AddSection({ Title = "...", Description = "..." }) or section:SetDescription("...").
local toggle = section:AddToggle({ Title = "Enabled", Default = false, Flag = "Enabled", Description = "A longer explanation goes here, so the page itself stays short.", Callback = function(on) print("toggle", on) end })
section:AddSlider({ Title = "Amount", Min = 0, Max = 100, Default = 50, Step = 1, Suffix = "%", Flag = "Amount", Callback = function(v) print("slider", v) end })
section:AddDropdown({ Title = "Mode", Options = { "One", "Two", "Three" }, Default = "One", Callback = function(v) print("mode", v) end })
section:AddDropdown({ Title = "Tags", Multi = true, Options = { "A", "B", "C" }, Default = { "A" }, Callback = function(list) print(table.concat(list, ",")) end })
section:AddInput({ Title = "Name", Placeholder = "Type here", Callback = function(text) print("input", text) end })
section:AddColorPicker({ Title = "Color", Default = Color3.fromRGB(124, 108, 255), Callback = function(c) print("color", c) end })

local more = Main:AddSection({ Title = "More", Side = "Right" })
more:AddKeybind({ Title = "Action key", Default = Enum.KeyCode.G, Callback = function() print("pressed") end }) -- also listed in the on-screen keybind list
more:AddButton({ Title = "Notify", Callback = function()
	Yen:Notify({ Title = "Hello", Content = "Types: Success, Warning, Error.", Type = "Success", Duration = 4 })
end })
-- Several buttons on one line. Style = "Primary" or "Danger" colours one in.
more:AddButtonRow({
	{ Title = "Warn", Callback = function()
		Yen:Alert("Heads up", "This is a warning pop-up.", "Warning") -- Info, Warning, Error, Success, Question
	end },
	{ Title = "Ask", Style = "Primary", Callback = function()
		if Yen:Confirm({ Title = "Are you sure?", Content = "Confirm waits for the answer.", Confirm = "Yes", Cancel = "No" }) then
			local text = Yen:Prompt({ Title = "Type something", Placeholder = "Anything" }) -- the text, or nil
			print("prompt", text)
		end
	end },
})
-- Yen:Popup({ Title, Content, Type, Icon, Buttons = { { Title, Style, Callback } }, Input = { Placeholder },
--   Checkbox = "Don't show this again", Countdown = 3, Remember = "a-name", Dismiss = true,
--   Custom = function(frame, popup) end, Closed = function(result, text, checked) end })  -> popup:Wait(), popup:Close()
more:AddDivider()
more:AddParagraph({ Title = "About", Content = "Longer text goes here." })
more:AddLabel("A single line of text.")

-- Model preview: shows any model, turning slowly (drag it to turn it by hand).
local esp = Visuals:AddSection({ Title = "ESP", Side = "Left" })
local box -- an ESP-style box drawn over the preview, as an example of using the overlay
local preview = esp:AddModelPreview({
	Title = "Preview",
	Height = 190,
	Model = "Character", -- "Character", a Player, or any Model or part
	Update = function(p) -- runs every frame while a model is shown
		local pos, size = p:GetBounds() -- where the model sits inside p.Overlay
		if box and pos then box.Position, box.Size = pos, size end
	end,
})
box = Instance.new("Frame")
box.BackgroundTransparency = 1
box.Parent = preview.Overlay
local outline = Instance.new("UIStroke")
outline.Color = Color3.new(1, 1, 1)
outline.Parent = box
esp:AddToggle({ Title = "Box", Default = true, Callback = function(on) box.Visible = on end })
esp:AddColorPicker({ Title = "Box color", Default = Color3.new(1, 1, 1), Callback = function(c) outline.Color = c end })
-- Change what it shows at any time: preview:SetModel(workspace.SomeModel), preview:SetModel(somePlayer), preview:SetModel(nil)

Misc:AddSection({ Title = "Notes" }):AddLabel("Turn on \"Reorder boxes\" (island > sliders button), then drag a box by its header and drop it anywhere.")

-- Every element returns an object: :Set(value), :SetTitle(text), :SetDescription(text), :SetVisible(bool), :Destroy(), .Value
toggle:Set(true)
print(Yen.Flags.Enabled.Value) -- elements created with Flag = "..." are also reachable here

-- Window:SetVisible(bool), Window:Toggle(), Window:SetMinimized(bool), Window:SelectTab(tab), Window:SetWatermark(text)
-- Window:ShowHome(), Window.Home:AddSection({ Title = "..." }) (your own boxes on the start page), Window:SetPremium(bool)
-- Window:ShowProfile(), Window.Profile:AddSection({ Title = "..." })
-- Configs: Yen:SaveConfig(name), :LoadConfig(name), :DeleteConfig(name), :GetConfigs(), :SetAutoLoad(name), :ExportConfig(name), :ImportConfig(code)
-- Themes:  Yen:AddTheme(name, { Background, Surface, SurfaceAlt, Stroke, Text, SubText, Accent, OnAccent }), :SetTheme(name),
--          :GetThemes(), :RemoveTheme(name), :ExportTheme(name), :ImportTheme(code)
-- Window.Chat:SetOpen(bool), Window.Chat:Send(text), Window.Chat:SetIncognito(bool)
-- Yen:Unload() removes everything
