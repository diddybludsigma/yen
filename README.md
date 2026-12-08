# Yen

A Roblox interface library in one file: window, tabs, boxes and controls, a terms screen, a key screen, a loader, a start page, a profile page, configs, themes people can make, pop-ups, an island with quick options, a keybind list, a watermark and an optional chat.

![The Yen window on its home page](previews/home.png)

## Quick start

```lua
local Yen = loadstring(game:HttpGet("https://raw.githubusercontent.com/diddybludsigma/yen/main/Yen.luau"))()

local Window = Yen:CreateWindow({ Title = "My Script", SubTitle = "v1.0" })

local Main = Window:AddTab({ Title = "Main", Icon = "mixer-horizontal" })
local box = Main:AddSection({ Title = "General" })

box:AddToggle({ Title = "Enabled", Default = false, Callback = function(on) print(on) end })
box:AddSlider({ Title = "Amount", Min = 0, Max = 100, Default = 50, Callback = function(v) print(v) end })
box:AddButton({ Title = "Say hi", Callback = function()
	Yen:Notify({ Title = "Hello", Content = "It works.", Type = "Success" })
end })
```

[example.luau](example.luau) shows every option and every control.

## What is in it

- **Controls**: toggle, slider, dropdown (single and multi), text input, keybind, colour picker, button, a row of buttons, label, paragraph, divider and a turning model preview with an overlay for ESP-style drawings.
- **Descriptions**: give any control a `Description` and it gets a small (i) next to its title; a click shows the words. Pages stay short.
- **Configs**: every control with a `Flag` can be saved under a name, loaded, loaded on start, saved by itself and shared as a code. See below.
- **Pop-ups**: warnings, yes/no questions, text prompts and your own, one at a time over everything else. See below.
- **Terms screen**: shown before anything else. Decline and nothing loads. See below.
- **Themes**: on top of the built-in palettes people can change every colour, save the result and share it as a code. See below.
- **Profile page**: a click on the profile card opens the player's own page with a calendar of the days they used your script. See below.
- **Window**: three layouts (sidebar, top bar, compact), four palettes, six accent colours, three corner styles and three sizes, chosen in a first-run setup or the Settings tab and saved. Search looks through every tab. Minimise to the title bar or to a small pill you can drag anywhere.
- **Boxes** can be dragged between columns when "Reorder boxes" is on; the order is saved.
- **Key screen**: one key, several keys or your own check, with the accepted key remembered for a number of hours.
- **Loader**: a progress bar, a checklist or a terminal log. Steps can do real work and stop the load.
- **Home page**: a start page that belongs to the window rather than to your tabs. See below.
- **Premium**: a premium box on the home page and perks for scripts that sell a paid version. See below.
- **Island**: a small bar at the top of the screen with the clock, quick options, the chat button and show/hide.
- **Keybind list and watermark**: both can be dragged; their places are saved.
- **Chat**: optional, through a small relay you host yourself ([chat-server](chat-server)).
- **Icons**: every [Radix Icon](ICONS.md) is built in. Use one by name: `Icon = "gear"`.

Settings are saved with the executor's file functions under the folder named in `ConfigFolder`. Without those functions everything still works; it just is not remembered.

## Descriptions and flags

```lua
box:AddToggle({
	Title = "Auto farm",
	Flag = "AutoFarm", -- a name for the option: configs save it, and Yen.Flags.AutoFarm reaches it
	Description = "Farms the nearest field for you. Stops when your bag is full.", -- behind the (i)
	Callback = function(on) end,
})
```

`element:SetDescription(text)` changes or removes the description later. A box can have one too, next to its title: `tab:AddSection({ Title = "Preview", Description = "..." })` or `section:SetDescription(text)`. `Save = false` keeps an option with a flag out of configs.

`box:AddButtonRow({ { Title = "Save", Style = "Primary", Callback = ... }, { Title = "Load", Callback = ... } })` puts several buttons on one line.

## Configs

A config is every option that has a `Flag`, saved under a name. The Settings tab gets a Configs box by itself: save, load, delete, load on start, autosave, copy a config as a code and paste one in. Configs are kept apart for each game.

```lua
Yen:CreateWindow({
	ConfigFolder = "MyScript",
	-- Configs = { Scope = "Lobby" }, -- keep them under your own name instead of the game's id
	-- Configs = false,               -- no configs
})

Yen:SaveConfig("Legit")      Yen:LoadConfig("Legit")      Yen:DeleteConfig("Legit")
Yen:GetConfigs()             Yen:SetAutoLoad("Legit")     Yen:GetConfig() -- the one in use
local code = Yen:ExportConfig("Legit")                    Yen:ImportConfig(code)
```

A config that loads on start also reaches options you create after `CreateWindow` returns, so build your tabs as usual.

## Pop-ups

```lua
Yen:Alert("Heads up", "The server restarts in a minute.", "Warning") -- waits for OK

if Yen:Confirm({ Title = "Server hop?", Content = "You will leave this server.", Confirm = "Hop", Danger = true }) then
	-- they said yes
end

local name = Yen:Prompt({ Title = "Name this spot", Placeholder = "Corner three" }) -- the text, or nil

Yen:Popup({
	Title = "Update 1.4",
	Content = "Configs and themes are here.",
	Type = "Success", -- Info, Warning, Error, Success or Question; or Icon = "rocket"
	Buttons = { { Title = "Later" }, { Title = "Show me", Style = "Primary", Callback = function() end } },
	Checkbox = "Don't show this again", -- popup.Checked when it closes
	-- Input = { Placeholder = "..." }, -- a text box; popup.Text when it closes
	-- Countdown = 3,                   -- the main button waits this many seconds
	-- Remember = "update-1.4",         -- give the same answer by itself next time
	-- Dismiss = true,                  -- a click outside closes it
	-- Custom = function(frame, popup) end, -- put anything of your own in it
	-- Closed = function(result, text, checked) end,
})
```

`Alert`, `Confirm` and `Prompt` wait for the answer, so call them from your own callbacks. `Popup` returns at once; `popup:Wait()` waits, `popup:Close()` closes it. Several pop-ups queue up and show one after another.

## Terms of service

```lua
Yen:CreateWindow({
	Terms = {
		Version = "1", -- change it and everybody is asked again
		Sections = {
			{ Title = "1. Using this script", Text = "..." },
			{ Title = "2. Your account", Text = "..." },
		},
		-- Content = "One block of text instead of Sections",
		-- Title, SubTitle, Accept = "Accept", Decline = "Decline", Note = "text beside the buttons"
		-- MustScroll = false, -- by default Accept only works once the end has been reached
		-- Remember = false,   -- ask every time
		-- Declined = function() end,
	},
})
```

The terms come before the key screen, the loader and everything else. Accept and the script goes on; the answer is remembered for each Roblox account until `Version` changes. Decline and nothing loads: the interface is removed and the script that called `CreateWindow` stops there.

`Yen:Terms({ ConfigFolder = "MyScript", ... })` shows the screen on its own and returns true or false, for a loader that wants the answer before it downloads anything.

## Themes

The Settings tab has a Themes box: eight colours, each with a picker that recolours the interface while you drag, a name, Save, and a code to copy or paste. A saved theme sits next to the built-in palettes and is remembered.

```lua
Yen:AddTheme("Sakura", {
	Background = Color3.fromHex("1b1418"), Surface = Color3.fromHex("251a20"), SurfaceAlt = Color3.fromHex("33232c"),
	Stroke = Color3.fromHex("4a3340"), Text = Color3.fromHex("f6e9ef"), SubText = Color3.fromHex("b79aa8"),
	Accent = Color3.fromHex("ff7eb6"), OnAccent = Color3.fromHex("2a0f1c"),
})
Yen:SetTheme("Sakura")     Yen:SetTheme(nil) -- back to the palette and accent
Yen:GetThemes()            Yen:GetTheme()        Yen:RemoveTheme("Sakura")
local code = Yen:ExportTheme("Sakura")           Yen:ImportTheme(code)
```

## Profile page

A click on the profile card (or on the greeting of the home page) opens the player's own page: how long they have used your script, on how many days, their streak, a calendar with one square a day that gets brighter the longer that day was, the games they used it in, milestones, the hours of the day they play at and the features they switch on most.

Everything is counted on the player's own machine and kept in `ConfigFolder`. Nothing is sent anywhere.

```lua
Yen:CreateWindow({
	Profile = { Game = "My Game" }, -- the name this game is listed under (the place's own name when left out)
	-- Profile = false,             -- no profile page, and nothing is counted
})
```

`Window:ShowProfile()` opens it and `Window.Profile:AddSection(...)` puts your own boxes on it. "Most used" counts the toggles that have a `Flag`.

## Home page

The home page greets the player and shows a few facts (plan, time left on the key, session time), your changelog, your links and, if you have one, your premium offer. It is what people see first.

```lua
Home = {
	Back = "Pinned",
	Changelog = { { Title = "Version 1.0", Date = "5 Dec", Lines = { "First release" } } },
	Links = { { Title = "Copy Discord invite", Url = "https://discord.gg/your-invite" } },
}
```

`Back` picks how people return to it. Give one name or a list.

| Value | What it does |
| --- | --- |
| `"Pinned"` | A Home row above the tabs (the default) |
| `"Button"` | A house button in the title bar, next to search |
| `"Logo"` | Clicking the logo or the name goes home |
| `"Profile"` | Clicking the profile card goes home (in layouts without the card, the logo does). The profile page then opens from the greeting on the home page. |

![The four ways back to the home page](previews/home-ways-back.png)

`Window.Home:AddSection(...)` puts your own boxes on it, `Window:ShowHome()` opens it, and `Home = false` turns it off.

## Premium

For scripts with a free version and a paid one. Pass `Premium` and the interface starts telling people about it:

```lua
Premium = {
	Active = false, -- true for people who paid
	Url = "https://example.com/premium",
	Perks = { "No key, ever", "Hide the island", "Early access to updates" },
}
```

- The home page gets a premium box with your perks, the time left on the key and a button that copies `Url`. For people who paid it says so and the button goes.
- Putting the island away becomes a premium perk: the Island switch in Settings is only there for premium.
- `Window:SetPremium(true)` switches to premium while the interface is open.

![What the free and the premium version look like](previews/premium.png)

Nothing is ever shown locked. What the free version cannot use is simply not there, so build your free script without the premium features rather than hiding them.

The library only shows the result; it does not check anything. Decide `Active` in your own loader (for example from the kind of key that was used).

## Files

| File | What it is |
| --- | --- |
| `Yen.luau` | The library. This is the only file a script needs. |
| `example.luau` | Every option and control, with comments. |
| `ICONS.md`, `icons.html` | The icon names, as a list and as a searchable page. |
| `chat-server/` | The relay for the chat panel, with its own README. |
| `Yen-design.rbxm` | The interface as real instances, for editing in Roblox Studio. |
| `src/` | The library source, the demo script and the tools that pack the design into `Yen.luau`. |

## Changing the design

The interface is designed as instances in Roblox Studio and then packed into the single file.

1. Drag `Yen-design.rbxm` into Studio and move its four parts to where they belong: `Yen` (ScreenGui) to StarterGui, `Yen` (ModuleScript) to ReplicatedStorage, `YenDev` to ServerStorage and `YenDemo` to StarterPlayerScripts.
2. Edit `StarterGui.Yen`. Colours come from attributes (`Bg`, `Fg`, `Img`, `Col` hold a theme colour name), corner radii from `R`, icons from `Icon`.
3. Press Play to try it with the demo.
4. Pack it: `require(game.ServerStorage.YenDev.Pack)()` returns a table whose `source` field is the text of `Yen.luau`, along with `mismatches` (anything the packed copy got different from the design) and `compiles`. The text is longer than Studio lets a script be, so it has to be sent out of Studio to be saved, for example with `HttpService:PostAsync` to a small server on your own machine.

A change to the logic alone (`src/Yen.luau`) does not need Studio: `python src/dev/repack.py write` rebuilds `Yen.luau` and keeps the design that is already in it. `src/dev/b1.luau` to `b4.luau` are the scripts the screens were first built with.

## Credits

Icons: [Radix Icons](https://github.com/radix-ui/icons) by WorkOS, MIT licence. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Licence

MIT. See [LICENSE](LICENSE).
