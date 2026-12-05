# Yen

A Roblox interface library in one file: window, tabs, boxes and controls, a key screen, a loader, a start page, an island with quick options, a keybind list, a watermark and an optional chat.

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

- **Controls**: toggle, slider, dropdown (single and multi), text input, keybind, colour picker, button, label, paragraph, divider and a turning model preview with an overlay for ESP-style drawings.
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
| `"Profile"` | Clicking the profile card goes home (in layouts without the card, the logo does) |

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

## Credits

Icons: [Radix Icons](https://github.com/radix-ui/icons) by WorkOS, MIT licence. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Licence

MIT. See [LICENSE](LICENSE).
