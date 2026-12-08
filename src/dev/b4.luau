-- Design pass 4 (1.4.0): the info button and its card, button rows, pop-ups, the terms screen and
-- the profile page. Safe to run again: every piece it makes replaces the one from the last run.
local M = ...
local make, frame, text, button = M.make, M.frame, M.text, M.button
local g = game.StarterGui.Yen
local T = g.Templates
local Left, Right, Center = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right, Enum.TextXAlignment.Center
local Y = Enum.AutomaticSize.Y
local made = {}

local function fresh(parent, name)
	local old = parent:FindFirstChild(name)
	if old then old:Destroy() end
	table.insert(made, name)
end
local function backdrop()
	return frame({ Name = "Backdrop", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45 })
end
local function tick(token)
	local c = M.check(token)
	c.AnchorPoint, c.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
	return c
end

---------------------------------------------------------------- info button and the card it opens
fresh(T, "Info")
button({ Name = "Info", AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), ZIndex = 3, Parent = T }, {
	M.icon("info-circled", "SubText", 14),
	text({ Name = "Glyph", Size = UDim2.fromScale(1, 1), Text = "i", FontFace = M.F.Bold, TextSize = 11, TextXAlignment = Center, Fg = "SubText", Visible = false }),
})

fresh(g, "Hint")
frame({ Name = "Hint", Size = UDim2.fromOffset(250, 60), Visible = false, Parent = g }, {
	M.shadow(10, 0.035, 14, 4),
	frame({ Name = "Card", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, Bg = "Background" }, {
		M.corner(10), M.stroke("Stroke"), M.pad(10, 12, 12, 12), M.list(nil, 4),
		text({ Name = "Title", Size = UDim2.new(1, 0, 0, 16), FontFace = M.F.Bold, TextTruncate = Enum.TextTruncate.AtEnd, LayoutOrder = 1 }),
		text({
			Name = "Content", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, FontFace = M.F.Regular, TextSize = 12, Fg = "SubText",
			TextWrapped = true, LineHeight = 1.15, TextYAlignment = Enum.TextYAlignment.Top, LayoutOrder = 2,
		}),
	}),
})

---------------------------------------------------------------- a row of buttons side by side
fresh(T, "ButtonRow")
frame({ Name = "ButtonRow", Size = UDim2.new(1, 0, 0, 34), Parent = T })

---------------------------------------------------------------- pop-ups
fresh(g, "Popup")
frame({ Name = "Popup", Size = UDim2.fromScale(1, 1), Visible = false, Parent = g }, { backdrop() })

fresh(T, "Popup")
frame({ Name = "Popup", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(380, 200), Parent = T }, {
	M.shadow(14),
	frame({ Name = "Card", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, Bg = "Background" }, {
		M.corner(14), M.stroke("Stroke"), M.pad(22, 22, 20, 22), M.list(nil, 14),
		frame({ Name = "Head", Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 1 }, {
			M.icon("info-circled", "Accent", 20, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0) }),
			text({ Name = "Title", Position = UDim2.fromOffset(30, 0), Size = UDim2.new(1, -30, 1, 0), FontFace = M.F.Bold, TextSize = 16, TextTruncate = Enum.TextTruncate.AtEnd, Text = "Title" }),
		}),
		text({
			Name = "Content", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, FontFace = M.F.Regular, TextSize = 13, Fg = "SubText",
			TextWrapped = true, LineHeight = 1.2, TextYAlignment = Enum.TextYAlignment.Top, Text = "Content", LayoutOrder = 2,
		}),
		frame({ Name = "Input", Size = UDim2.new(1, 0, 0, 36), Bg = "SurfaceAlt", Visible = false, LayoutOrder = 3 }, {
			M.corner(8), M.stroke("Stroke"),
			make("TextBox", {
				Name = "Field", BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), FontFace = M.F.Medium,
				TextSize = 13, TextXAlignment = Left, Fg = "Text", Ph = "SubText", Text = "", PlaceholderText = "Type here", ClearTextOnFocus = false,
				ClipsDescendants = true,
			}),
		}),
		button({ Name = "Check", Size = UDim2.new(1, 0, 0, 18), Visible = false, LayoutOrder = 4, Attr = { Checked = false } }, {
			frame({ Name = "Box", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(16, 16), Bg = "SurfaceAlt" }, {
				M.corner(5), M.stroke("Stroke"), tick("OnAccent"),
			}),
			text({ Name = "Label", Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -24, 1, 0), TextSize = 12, Fg = "SubText", Text = "Don't show this again" }),
		}),
		frame({ Name = "Buttons", Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 5 }),
	}),
})
T.Popup.Card.Check.Box.Check.Visible = false

---------------------------------------------------------------- terms of service
fresh(g, "Terms")
frame({ Name = "Terms", Size = UDim2.fromScale(1, 1), Visible = false, Parent = g }, {
	backdrop(),
	frame({ Name = "Holder", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(460, 520) }, {
		M.shadow(14),
		frame({ Name = "Card", Size = UDim2.fromScale(1, 1), Bg = "Background" }, {
			M.corner(14), M.stroke("Stroke"),
			frame({ Name = "Head", Position = UDim2.fromOffset(28, 26), Size = UDim2.new(1, -56, 0, 42) }, {
				M.logo(38, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0) }),
				text({ Name = "Title", Position = UDim2.fromOffset(52, 2), Size = UDim2.new(1, -52, 0, 20), FontFace = M.F.Bold, TextSize = 17, Text = "Terms of Service" }),
				text({ Name = "SubTitle", Position = UDim2.fromOffset(52, 24), Size = UDim2.new(1, -52, 0, 16), FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", Text = "Read this before you continue" }),
			}),
			make("ScrollingFrame", {
				Name = "Body", Position = UDim2.fromOffset(28, 84), Size = UDim2.new(1, -56, 1, -160), Bg = "Surface", BackgroundTransparency = 0,
				CanvasSize = UDim2.new(), AutomaticCanvasSize = Y, ScrollBarThickness = 3, Sb = "Stroke", ScrollingDirection = Enum.ScrollingDirection.Y,
			}, { M.corner(10), M.stroke("Stroke"), M.pad(14, 16, 14, 16), M.list(nil, 14) }),
			frame({ Name = "Footer", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 28, 1, -24), Size = UDim2.new(1, -56, 0, 38) }, {
				text({ Name = "Note", Size = UDim2.new(1, -244, 1, 0), FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextWrapped = true, Text = "Scroll to the end to accept" }),
				button({ Name = "Decline", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -128, 0, 0), Size = UDim2.new(0, 108, 1, 0), Bg = "SurfaceAlt", Fg = "Text", Text = "Decline", TextSize = 14 }, {
					M.corner(9), M.stroke("Stroke"),
				}),
				button({ Name = "Accept", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.new(0, 118, 1, 0), Bg = "Accent", Fg = "OnAccent", Text = "Accept", FontFace = M.F.Bold, TextSize = 14 }, {
					M.corner(9),
				}),
			}),
		}),
	}),
})

fresh(T, "TermsSection")
frame({ Name = "TermsSection", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, Parent = T }, {
	M.list(nil, 5),
	text({ Name = "Title", Size = UDim2.new(1, 0, 0, 16), FontFace = M.F.Bold, Text = "Section", LayoutOrder = 1 }),
	text({
		Name = "Text", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Y, FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextWrapped = true,
		LineHeight = 1.25, TextYAlignment = Enum.TextYAlignment.Top, Text = "Text", LayoutOrder = 2,
	}),
})

---------------------------------------------------------------- profile page
local CELL, PITCH = 12, 15
local function small(props)
	local base = { FontFace = M.F.Regular, TextSize = 10, Fg = "SubText" }
	for k, v in props do base[k] = v end
	return text(base)
end

fresh(T, "HeatCell")
frame({ Name = "HeatCell", Size = UDim2.fromOffset(CELL, CELL), Bg = "SurfaceAlt", Parent = T }, { M.corner(3) })

local legend = frame({ Name = "Legend", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 13), Size = UDim2.fromOffset(150, 12) }, {
	M.list(Enum.FillDirection.Horizontal, 3, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center),
	small({ Name = "Less", Size = UDim2.fromOffset(26, 12), Text = "Less", LayoutOrder = 0 }),
	small({ Name = "More", Size = UDim2.fromOffset(28, 12), Text = "More", TextXAlignment = Right, LayoutOrder = 9 }),
})
for i, alpha in { 0, 0.72, 0.5, 0.25, 0 } do
	frame({ Name = "L" .. (i - 1), Size = UDim2.fromOffset(10, 10), Bg = i == 1 and "SurfaceAlt" or "Accent", BackgroundTransparency = alpha, LayoutOrder = i, Parent = legend }, { M.corner(3) })
end
local days = frame({ Name = "Days", Position = UDim2.fromOffset(14, 38), Size = UDim2.fromOffset(26, 7 * PITCH - 3) })
for row, name in { [1] = "Mon", [3] = "Wed", [5] = "Fri" } do
	small({ Name = name, Position = UDim2.fromOffset(0, row * PITCH), Size = UDim2.fromOffset(26, CELL), Text = name, Parent = days })
end

fresh(T, "ProfileTop")
frame({ Name = "ProfileTop", Position = UDim2.fromOffset(14, 14), Size = UDim2.new(1, -28, 0, 324), Parent = T }, {
	frame({ Name = "Hero", Size = UDim2.new(1, 0, 0, 76), Bg = "Surface" }, {
		M.corner(10), M.stroke("Stroke"),
		make("ImageLabel", { Name = "Avatar", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.fromOffset(44, 44), Bg = "SurfaceAlt", BackgroundTransparency = 0 }, { M.corner(10) }),
		text({ Name = "Name", Position = UDim2.fromOffset(74, 20), Size = UDim2.new(1, -90, 0, 18), FontFace = M.F.Bold, TextSize = 15, Text = "Player" }),
		text({ Name = "Sub", Position = UDim2.fromOffset(74, 42), Size = UDim2.new(1, -90, 0, 14), FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", Text = "@username" }),
	}),
	frame({ Name = "Stats", Position = UDim2.fromOffset(0, 88), Size = UDim2.new(1, 0, 0, 58) }),
	frame({ Name = "Heat", Position = UDim2.fromOffset(0, 158), Size = UDim2.new(1, 0, 0, 166), Bg = "Surface" }, {
		M.corner(10), M.stroke("Stroke"),
		text({ Name = "Title", Position = UDim2.fromOffset(14, 11), Size = UDim2.fromOffset(66, 16), FontFace = M.F.Bold, Text = "Activity" }),
		text({ Name = "Readout", Position = UDim2.fromOffset(80, 11), Size = UDim2.new(1, -250, 0, 16), FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
		legend,
		days,
		frame({ Name = "Grid", Position = UDim2.fromOffset(44, 38), Size = UDim2.new(1, -58, 0, 7 * PITCH - 3), ClipsDescendants = true }),
		frame({ Name = "Months", Position = UDim2.fromOffset(44, 144), Size = UDim2.new(1, -58, 0, 12) }),
	}),
})

fresh(T, "BarRow")
frame({ Name = "BarRow", Size = UDim2.new(1, 0, 0, 30), Parent = T }, {
	text({ Name = "Title", Size = UDim2.new(1, -96, 0, 16), TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, Text = "Title" }),
	text({ Name = "Value", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(92, 16), FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextXAlignment = Right, Text = "0" }),
	frame({ Name = "Track", Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 6), Bg = "SurfaceAlt" }, {
		M.round(),
		frame({ Name = "Fill", Size = UDim2.fromScale(0.5, 1), Bg = "Accent" }, { M.round() }),
	}),
})

fresh(T, "HourChart")
local labels = frame({ Name = "Labels", Position = UDim2.fromOffset(0, 62), Size = UDim2.new(1, 0, 0, 12) })
for i, name in { "12am", "6am", "12pm", "6pm" } do
	small({ Name = name, Position = UDim2.fromScale((i - 1) / 4, 0), Size = UDim2.new(0.25, 0, 1, 0), Text = name, Parent = labels })
end
frame({ Name = "HourChart", Size = UDim2.new(1, 0, 0, 74), Parent = T }, {
	frame({ Name = "Bars", Size = UDim2.new(1, 0, 0, 56) }),
	labels,
})
fresh(T, "HourBar")
frame({ Name = "HourBar", AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1 / 24, -2, 0.5, 0), Bg = "Accent", Parent = T }, { M.corner(2) })

return "made: " .. table.concat(made, ", ")
