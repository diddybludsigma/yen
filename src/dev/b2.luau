-- Design pass 2: loader, island, watermark, keybind list, chat, model preview and their templates.
local M = ...
local make, frame, text, button = M.make, M.frame, M.text, M.button
local g = game.StarterGui.Yen
local T = g.Templates
local V2 = Vector2.new
local MONO = "rbxasset://fonts/families/RobotoMono.json"
local CENTER, RIGHT, LEFT = Enum.TextXAlignment.Center, Enum.TextXAlignment.Right, Enum.TextXAlignment.Left

local function fresh(parent, name)
	local old = parent:FindFirstChild(name)
	if old then old:Destroy() end
end
local function line(props)
	local base = { Name = "Line", Size = UDim2.new(1, 0, 0, 1), Bg = "Stroke" }
	for k, v in props or {} do base[k] = v end
	return frame(base)
end
local function iconButton(name, icon, glyph, props)
	local base = { Name = name, Size = UDim2.fromOffset(28, 26), Bg = "SurfaceAlt", BackgroundTransparency = 1 }
	for k, v in props or {} do base[k] = v end
	return button(base, {
		M.corner(7),
		text({ Name = "Glyph", Size = UDim2.fromScale(1, 1), Text = glyph, TextSize = 11, FontFace = M.F.Bold, TextXAlignment = CENTER, Fg = "SubText", Visible = false }),
		M.icon(icon, "SubText", 15),
	})
end
local function track(props, fill)
	local base = { Name = "Track", Bg = "SurfaceAlt" }
	for k, v in props do base[k] = v end
	return frame(base, { M.round(), frame({ Name = "Fill", Size = UDim2.fromScale(fill or 0.4, 1), Bg = "Accent" }, { M.round() }) })
end

-- shadows from pass 1: match each card's real radius
for _, pair in { { g.KeySystem.Holder, 14 }, { g.Welcome.Holder, 14 }, { g.Window, 12 } } do
	for _, c in pair[1].Shadow:GetDescendants() do
		if c:IsA("UICorner") then
			c:SetAttribute("R", pair[2])
			c.CornerRadius = UDim.new(0, pair[2] + c:GetAttribute("G"))
		end
	end
end

---------------------------------------------------------------- loader
fresh(g, "Loader")
do
	local root = frame({ Name = "Loader", Size = UDim2.fromScale(1, 1), Visible = false, Parent = g })
	local backdrop = g.KeySystem.Backdrop:Clone()
	backdrop.Parent = root
	local holder = frame({ Name = "Holder", AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(380, 236), Parent = root }, { M.shadow(14) })
	local card = frame({ Name = "Card", Size = UDim2.fromScale(1, 1), Bg = "Background", ClipsDescendants = true, Parent = holder }, { M.corner(14), M.stroke("Stroke") })

	-- style 1: checklist
	local steps = frame({ Name = "Steps", Size = UDim2.fromScale(1, 1), Parent = card, Attr = { W = 380 } }, {
		M.logo(30, { Position = UDim2.fromOffset(24, 22) }),
		text({ Name = "Title", Position = UDim2.fromOffset(66, 21), Size = UDim2.new(1, -90, 0, 17), Text = "Yen", FontFace = M.F.Bold, TextSize = 15 }),
		text({ Name = "SubTitle", Position = UDim2.fromOffset(66, 40), Size = UDim2.new(1, -90, 0, 14), Text = "Getting things ready", FontFace = M.F.Regular, TextSize = 12, Fg = "SubText" }),
		frame({ Name = "List", Position = UDim2.fromOffset(24, 74), Size = UDim2.new(1, -48, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, { M.list(nil, 6) }),
		track({ AnchorPoint = V2(0, 1), Position = UDim2.new(0, 24, 1, -24), Size = UDim2.new(1, -48, 0, 4) }, 0.5),
	})

	-- style 2: single bar
	frame({ Name = "Bar", Size = UDim2.fromScale(1, 1), Visible = false, Parent = card, Attr = { W = 340, H = 196 } }, {
		M.logo(40, { AnchorPoint = V2(0.5, 0), Position = UDim2.new(0.5, 0, 0, 28) }),
		text({ Name = "Title", Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 18), Text = "Yen", FontFace = M.F.Bold, TextSize = 16, TextXAlignment = CENTER }),
		text({ Name = "Status", Position = UDim2.fromOffset(0, 103), Size = UDim2.new(1, 0, 0, 14), Text = "Loading security measures", FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextXAlignment = CENTER }),
		track({ Position = UDim2.fromOffset(32, 138), Size = UDim2.new(1, -64, 0, 6) }, 0.45),
		text({ Name = "Count", Position = UDim2.fromOffset(32, 154), Size = UDim2.new(0.5, -32, 0, 14), Text = "Step 2 of 4", FontFace = M.F.Regular, TextSize = 11, Fg = "SubText" }),
		text({ Name = "Percent", AnchorPoint = V2(1, 0), Position = UDim2.new(1, -32, 0, 154), Size = UDim2.new(0.5, -32, 0, 14), Text = "45%", TextSize = 11, Fg = "SubText", TextXAlignment = RIGHT }),
	})

	-- style 3: terminal log
	local mono = Font.new(MONO, Enum.FontWeight.Regular)
	frame({ Name = "Terminal", Size = UDim2.fromScale(1, 1), Visible = false, Parent = card, Attr = { W = 420, H = 232 } }, {
		frame({ Name = "Head", Size = UDim2.new(1, 0, 0, 32) }, {
			M.logo(14, { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0) }),
			text({ Name = "Title", Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -50, 1, 0), Text = "yen  ~  secure loader", FontFace = mono, TextSize = 11, Fg = "SubText" }),
			line({ AnchorPoint = V2(0, 1), Position = UDim2.fromScale(0, 1) }),
		}),
		text({
			Name = "Log", Position = UDim2.fromOffset(16, 44), Size = UDim2.new(1, -32, 1, -74), FontFace = mono, TextSize = 12, Fg = "SubText", RichText = true,
			TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, LineHeight = 1.25,
			Text = "[ ok ] loading security measures\n[ ok ] checking whitelist\n[ .. ] verifying key_",
		}),
		track({ AnchorPoint = V2(0, 1), Position = UDim2.new(0, 16, 1, -16), Size = UDim2.new(1, -32, 0, 3) }, 0.6),
	})

	-- one row of the checklist
	fresh(T, "LoaderStep")
	local row = frame({ Name = "LoaderStep", Size = UDim2.new(1, 0, 0, 22), Parent = T }, {
		frame({ Name = "State", AnchorPoint = V2(0, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(16, 16) }, {
			frame({ Name = "Spin", AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 12), Visible = false }, {
				M.round(),
				make("UIStroke", { Col = "Accent", Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, {
					make("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.2), NumberSequenceKeypoint.new(1, 1) }) }),
				}),
			}),
			frame({ Name = "Wait", AnchorPoint = V2(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 2), Bg = "Stroke" }, { M.round() }),
		}),
		text({ Name = "Title", Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -90, 1, 0), Text = "Step", FontFace = M.F.Medium, TextSize = 13, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
		text({ Name = "Note", AnchorPoint = V2(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 60, 1, 0), Text = "", FontFace = M.F.Regular, TextSize = 11, Fg = "SubText", TextXAlignment = RIGHT }),
	})
	local check = M.check("Success"); check.AnchorPoint = V2(0.5, 0.5); check.Position = UDim2.fromScale(0.5, 0.5); check.Visible = false; check.Parent = row.State
	local fail = M.cross("Danger", 10); fail.Name = "Fail"; fail.AnchorPoint = V2(0.5, 0.5); fail.Position = UDim2.fromScale(0.5, 0.5); fail.Visible = false; fail.Parent = row.State

	-- sample rows so the design reads in Studio
	for i, s in { { "Loading security measures", "done" }, { "Checking whitelist", "done" }, { "Verifying key", "spin" }, { "Building interface", "wait" } } do
		local r = row:Clone()
		r.Name = "Sample" .. i
		r:SetAttribute("Sample", true)
		r.LayoutOrder = i
		r.Title.Text = s[1]
		r.State.Check.Visible = s[2] == "done"
		r.State.Spin.Visible = s[2] == "spin"
		r.State.Wait.Visible = s[2] == "wait"
		r.Parent = steps.List
	end
end

---------------------------------------------------------------- island
fresh(g, "Island")
do
	local root = frame({ Name = "Island", AnchorPoint = V2(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(300, 36), Visible = false, Parent = g }, { M.shadow(18, 0.035, 18, 4) })
	local card = frame({ Name = "Card", Size = UDim2.fromScale(1, 1), Bg = "Background", ClipsDescendants = true, Active = true, Parent = root }, { M.corner(18), M.stroke("Stroke") })
	frame({ Name = "Bar", Size = UDim2.new(1, 0, 0, 36), Parent = card }, {
		M.logo(18, { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0) }),
		frame({ Name = "Info", Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -140, 1, 0) }, {
			M.list(Enum.FillDirection.Horizontal, 7, nil, Enum.VerticalAlignment.Center),
			text({ Name = "Title", LayoutOrder = 1, Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = "Yen", FontFace = M.F.Bold, TextSize = 13 }),
			frame({ Name = "Sep", LayoutOrder = 2, Size = UDim2.fromOffset(1, 12), Bg = "Stroke" }),
			text({ Name = "Clock", LayoutOrder = 3, Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = "12:41", FontFace = M.F.Medium, TextSize = 12, Fg = "SubText" }),
		}),
		frame({ Name = "Buttons", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0), Size = UDim2.fromOffset(96, 26) }, {
			M.list(Enum.FillDirection.Horizontal, 2, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center),
			iconButton("Chat", "chat-bubble", "C", { LayoutOrder = 1 }),
			iconButton("Settings", "mixer-horizontal", "S", { LayoutOrder = 2 }),
			iconButton("Eye", "eye-open", "H", { LayoutOrder = 3 }),
		}),
	})
	-- unread dot on the chat button
	frame({ Name = "Dot", AnchorPoint = V2(1, 0), Position = UDim2.new(1, -4, 0, 4), Size = UDim2.fromOffset(6, 6), Bg = "Accent", Visible = false, ZIndex = 3, Parent = card.Bar.Buttons.Chat }, { M.round() })
	frame({ Name = "Panel", Position = UDim2.fromOffset(0, 36), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = card }, {
		line(),
		text({ Name = "Eyebrow", Position = UDim2.fromOffset(14, 13), Size = UDim2.new(1, -28, 0, 12), Text = "INTERFACE", FontFace = M.F.Bold, TextSize = 10, Fg = "SubText" }),
		frame({ Name = "Items", Position = UDim2.fromOffset(0, 32), Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, { M.pad(0, 14, 12, 14), M.list(nil, 4) }),
	})
end

---------------------------------------------------------------- watermark
fresh(g, "Watermark")
frame({ Name = "Watermark", AnchorPoint = V2(1, 0), Position = UDim2.new(1, -12, 0, 8), Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, Bg = "Background", Visible = false, Parent = g }, {
	M.corner(9), M.stroke("Stroke"), M.pad(0, 12, 0, 10), M.list(Enum.FillDirection.Horizontal, 8, nil, Enum.VerticalAlignment.Center),
	M.logo(14, { LayoutOrder = 1 }),
	text({ Name = "Label", LayoutOrder = 2, Size = UDim2.fromOffset(0, 16), AutomaticSize = Enum.AutomaticSize.X, Text = "Yen  ·  Player  ·  60 fps  ·  42 ms", TextSize = 12, Fg = "SubText", RichText = true }),
})

---------------------------------------------------------------- keybind list
fresh(g, "Keybinds")
frame({ Name = "Keybinds", AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.fromOffset(204, 0), AutomaticSize = Enum.AutomaticSize.Y, Bg = "Background", Visible = false, Active = true, Parent = g }, {
	M.corner(10), M.stroke("Stroke"), M.list(),
	frame({ Name = "Header", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 30), Active = true }, {
		M.icon("keyboard", "SubText", 15, { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0) }),
		text({ Name = "Title", Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -40, 1, 0), Text = "Keybinds", FontFace = M.F.Bold, TextSize = 12 }),
		line({ AnchorPoint = V2(0, 1), Position = UDim2.fromScale(0, 1) }),
	}),
	frame({ Name = "Items", LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y }, { M.pad(6, 10, 8, 10), M.list(nil, 2) }),
})
fresh(T, "KeybindRow")
do
	local row = frame({ Name = "KeybindRow", Size = UDim2.new(1, 0, 0, 22), Parent = T }, {
		text({ Name = "Title", Size = UDim2.new(1, -62, 1, 0), Text = "Action", TextSize = 12, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
		text({ Name = "Key", AnchorPoint = V2(1, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(0, 18), AutomaticSize = Enum.AutomaticSize.X, Text = "RShift", TextSize = 11, Fg = "SubText", Bg = "SurfaceAlt", BackgroundTransparency = 0, TextXAlignment = CENTER }, {
			M.corner(5), M.pad(0, 6, 0, 6),
		}),
	})
	for i, s in { { "Show / hide", "RShift" }, { "Sprint", "LShift" }, { "Fly", "F" } } do
		local r = row:Clone()
		r.Name = "Sample" .. i; r:SetAttribute("Sample", true); r.LayoutOrder = i
		r.Title.Text, r.Key.Text = s[1], s[2]
		r.Parent = g.Keybinds.Items
	end
end

---------------------------------------------------------------- chat
fresh(g, "Chat")
do
	local root = frame({ Name = "Chat", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -16, 0.5, 0), Size = UDim2.fromOffset(320, 420), Visible = false, Parent = g }, { M.shadow(12) })
	local card = frame({ Name = "Card", Size = UDim2.fromScale(1, 1), Bg = "Background", ClipsDescendants = true, Active = true, Parent = root }, { M.corner(12), M.stroke("Stroke") })
	local close = button({ Name = "Close", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.fromOffset(28, 28), Bg = "SurfaceAlt", BackgroundTransparency = 1 }, { M.corner(7) })
	local x = M.cross("SubText", 11); x.Name = "Icon"; x.AnchorPoint = V2(0.5, 0.5); x.Position = UDim2.fromScale(0.5, 0.5); x.Parent = close
	frame({ Name = "Header", Size = UDim2.new(1, 0, 0, 44), Active = true, Parent = card }, {
		M.icon("chat-bubble", "Accent", 15, { AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0) }),
		text({ Name = "Title", Position = UDim2.fromOffset(38, 0), Size = UDim2.new(0, 40, 1, 0), Text = "Chat", FontFace = M.F.Bold, TextSize = 14 }),
		text({ Name = "Status", Position = UDim2.fromOffset(80, 1), Size = UDim2.new(1, -124, 1, 0), Text = "Connecting…", FontFace = M.F.Regular, TextSize = 11, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
		close,
		line({ AnchorPoint = V2(0, 1), Position = UDim2.fromScale(0, 1) }),
	})
	local list = make("ScrollingFrame", {
		Name = "List", Position = UDim2.fromOffset(0, 44), Size = UDim2.new(1, 0, 1, -100), BackgroundTransparency = 1, ScrollBarThickness = 3, Sb = "Stroke",
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, Parent = card,
	}, { M.pad(12, 14, 12, 14), M.list(nil, 12) })
	frame({ Name = "Composer", AnchorPoint = V2(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 56), Parent = card }, {
		line(),
		frame({ Name = "Input", AnchorPoint = V2(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.new(1, -108, 0, 36), Bg = "SurfaceAlt" }, {
			M.corner(9), M.stroke("Stroke"),
			make("TextBox", {
				Name = "Box", BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), ClipsDescendants = true, FontFace = M.F.Medium, TextSize = 13,
				Text = "", PlaceholderText = "Type here…", ClearTextOnFocus = false, TextXAlignment = LEFT, Fg = "Text", Ph = "SubText",
			}),
		}),
		button({ Name = "Send", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0), Size = UDim2.fromOffset(36, 36), Bg = "Accent" }, {
			M.corner(9),
			text({ Name = "Glyph", Size = UDim2.fromScale(1, 1), Text = ">", FontFace = M.F.Bold, TextSize = 14, TextXAlignment = CENTER, Fg = "OnAccent", Visible = false }),
			M.icon("paper-plane", "OnAccent", 15),
		}),
		button({ Name = "Incog", AnchorPoint = V2(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(36, 36), Bg = "SurfaceAlt" }, {
			M.corner(9), M.stroke("Stroke"),
			text({ Name = "Glyph", Size = UDim2.fromScale(1, 1), Text = "?", FontFace = M.F.Bold, TextSize = 14, TextXAlignment = CENTER, Fg = "SubText", Visible = false }),
			M.icon("eye-none", "SubText", 15),
		}),
	})

	fresh(T, "ChatMessage")
	local msg = frame({ Name = "ChatMessage", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = T }, {
		make("ImageLabel", { Name = "Avatar", Position = UDim2.fromOffset(0, 1), Size = UDim2.fromOffset(28, 28), Bg = "SurfaceAlt", BackgroundTransparency = 0 }, {
			M.corner(8),
			M.icon("person", "SubText", 15, { Visible = false }),
		}),
		text({ Name = "Name", Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -38, 0, 14), Text = "username", TextSize = 11, Fg = "SubText", TextTruncate = Enum.TextTruncate.AtEnd }),
		text({ Name = "Body", Position = UDim2.fromOffset(38, 16), Size = UDim2.new(1, -38, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Text = "message", FontFace = M.F.Regular, TextSize = 13, TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top }),
	})
	fresh(T, "ChatNotice")
	text({ Name = "ChatNotice", Size = UDim2.new(1, 0, 0, 14), Text = "notice", FontFace = M.F.Regular, TextSize = 11, Fg = "SubText", TextXAlignment = CENTER, Parent = T })

	for i, s in { { "random noname", "did you see the new update?", false }, { "you", "yeah, looks good", true }, { "Anonymous User", "nobody knows who i am", false } } do
		local r = msg:Clone()
		r.Name = "Sample" .. i; r:SetAttribute("Sample", true); r.LayoutOrder = i
		r:FindFirstChild("Name").Text, r.Body.Text = s[1], s[2]
		if s[3] then
			r.Avatar.AnchorPoint, r.Avatar.Position = V2(1, 0), UDim2.new(1, 0, 0, 1)
			for _, l in { r:FindFirstChild("Name"), r.Body } do l.Position = UDim2.fromOffset(0, l.Position.Y.Offset); l.TextXAlignment = RIGHT end
		end
		r.Avatar.Icon.Visible = i == 3
		r.Parent = list
	end
end

---------------------------------------------------------------- model preview + search
fresh(T, "ModelPreview")
frame({ Name = "ModelPreview", Size = UDim2.new(1, 0, 0, 196), Parent = T }, {
	text({ Name = "Title", Size = UDim2.new(1, 0, 0, 18), Text = "Preview" }),
	frame({ Name = "View", Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 1, -24), Bg = "SurfaceAlt", ClipsDescendants = true, Active = true }, {
		M.corner(8), M.stroke("Stroke"),
		text({ Name = "Empty", Size = UDim2.fromScale(1, 1), Text = "No model set", FontFace = M.F.Regular, TextSize = 12, Fg = "SubText", TextXAlignment = CENTER }),
		frame({ Name = "Overlay", Size = UDim2.fromScale(1, 1), ZIndex = 3 }),
	}),
})
fresh(T, "SearchEmpty")
text({ Name = "SearchEmpty", Size = UDim2.new(1, -28, 0, 80), Position = UDim2.fromOffset(14, 14), Text = "Nothing matches that search.", FontFace = M.F.Regular, TextSize = 13, Fg = "SubText", TextXAlignment = CENTER, Parent = T })

return "pass 2 ok"
