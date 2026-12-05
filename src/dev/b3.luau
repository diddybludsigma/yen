-- Design pass 3: the built-in home page (its top strip and the small templates it uses) and the home
-- button in the title bar.
local M = ...
local make, frame, text, button = M.make, M.frame, M.text, M.button
local g = game.StarterGui.Yen
local T = g.Templates
local V2 = Vector2.new
local RIGHT = Enum.TextXAlignment.Right

local function fresh(parent, name)
	local old = parent:FindFirstChild(name)
	if old then old:Destroy() end
end
local function card(props, children)
	local base = { Bg = "Surface" }
	for k, v in props do base[k] = v end
	local list = { M.corner(10), M.stroke("Stroke") }
	for _, c in children or {} do table.insert(list, c) end
	return frame(base, list)
end

---------------------------------------------------------------- home: top strip
-- One stat tile. The library lays out as many as it has side by side.
fresh(T, "HomeStat")
local stat = card({ Name = "HomeStat", Size = UDim2.new(1 / 3, -8, 1, 0), Parent = T }, {
	text({ Name = "Title", Position = UDim2.fromOffset(14, 11), Size = UDim2.new(1, -28, 0, 13), Text = "Session", FontFace = M.F.Medium, TextSize = 11, Fg = "SubText" }),
	text({ Name = "Value", Position = UDim2.fromOffset(14, 28), Size = UDim2.new(1, -28, 0, 18), Text = "00:04:12", FontFace = M.F.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd }),
})

fresh(T, "HomeTop")
local top = frame({ Name = "HomeTop", Position = UDim2.fromOffset(14, 14), Size = UDim2.new(1, -28, 0, 146), Parent = T }, {
	card({ Name = "Hero", Size = UDim2.new(1, 0, 0, 76) }, {
		make("ImageLabel", { Name = "Avatar", AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.fromOffset(44, 44), Bg = "SurfaceAlt", BackgroundTransparency = 0 }, { M.corner(10) }),
		text({ Name = "Greeting", Position = UDim2.fromOffset(74, 20), Size = UDim2.new(1, -90, 0, 18), Text = "Welcome back, Player", FontFace = M.F.Bold, TextSize = 15, TextTruncate = Enum.TextTruncate.AtEnd }),
		text({ Name = "Sub", Position = UDim2.fromOffset(74, 42), Size = UDim2.new(1, -90, 0, 14), Text = "Experience name", FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
	}),
	frame({ Name = "Stats", Position = UDim2.fromOffset(0, 88), Size = UDim2.new(1, 0, 0, 58) }),
})
-- three sample tiles so the strip reads properly in Studio (the library removes them)
for i, pair in { { "Plan", "Free" }, { "Key", "23h 41m left" }, { "Session", "00:04:12" } } do
	local s = stat:Clone()
	s.Name = "Sample" .. i
	s:SetAttribute("Sample", true)
	s.Title.Text, s.Value.Text = pair[1], pair[2]
	s.Position = UDim2.new((i - 1) / 3, (i - 1) * 4, 0, 0)
	s.Parent = top.Stats
end

---------------------------------------------------------------- home: what goes in its boxes
-- A "what's new" entry: a heading, a date and a few lines.
fresh(T, "HomeNote")
frame({ Name = "HomeNote", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = T }, {
	M.list(nil, 4),
	frame({ Name = "Head", Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1 }, {
		text({ Name = "Title", Size = UDim2.new(1, -90, 1, 0), Text = "Version 1.2", FontFace = M.F.Bold, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd }),
		text({ Name = "Date", AnchorPoint = V2(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 90, 1, 0), Text = "5 Dec", FontFace = M.F.Regular, TextSize = 11, Fg = "SubText", TextXAlignment = RIGHT }),
	}),
	text({
		Name = "Body", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, TextWrapped = true, LineHeight = 1.25,
		Text = "–  First line\n–  Second line", FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextYAlignment = Enum.TextYAlignment.Top,
	}),
})

-- One line of the premium box: a tick and what you get.
fresh(T, "HomePerk")
local perk = frame({ Name = "HomePerk", Size = UDim2.new(1, 0, 0, 18), Parent = T }, {
	text({ Name = "Title", Position = UDim2.fromOffset(22, 0), Size = UDim2.new(1, -22, 1, 0), Text = "No key, ever", FontFace = M.F.Medium, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd }),
})
local tick = M.check("Accent")
tick.AnchorPoint, tick.Position = V2(0, 0.5), UDim2.new(0, 1, 0.5, 0)
tick.Parent = perk

---------------------------------------------------------------- title bar: home button
fresh(g.Window.Card.TopBar, "Home")
button({
	Name = "Home", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -272, 0.5, 0), Size = UDim2.fromOffset(28, 28),
	Bg = "SurfaceAlt", BackgroundTransparency = 1, Visible = false, Parent = g.Window.Card.TopBar,
}, { M.corner(7), M.icon("home", "SubText", 15) })

fresh(T, "Lock") -- an earlier pass made a lock for premium-only controls; those are gone

return "ok"
