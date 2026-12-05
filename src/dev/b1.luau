-- Design pass 1: fixes to the existing key screen, wizard, window and templates.
local M = ...
local make, frame, text, button = M.make, M.frame, M.text, M.button
local g = game.StarterGui.Yen
local log = {}

local function swapShadow(holder, r)
	local old = holder:FindFirstChild("Shadow")
	if old then old:Destroy() end
	local s = M.shadow(r)
	s.Parent = holder
end
local function swapLogo(parent, size, props)
	local old = parent:FindFirstChild("Logo")
	local lo = old and old.LayoutOrder or 0
	if old then old:Destroy() end
	local l = M.logo(size, props)
	l.LayoutOrder = lo
	l.Parent = parent
	return l
end

---------------------------------------------------------------- key screen
do
	local holder = g.KeySystem.Holder
	local body = holder.Card.Body
	swapShadow(holder, 16)
	local rule = body:FindFirstChild("Rule")
	if rule then rule:Destroy() end
	holder.Size = UDim2.fromOffset(400, 340)
	swapLogo(body, 46)
	body.Titles.Title.Text = "Yen"
	body.Footer.Remember.Size = UDim2.new(0, 190, 1, 0)
	body.Footer.Remember.Label.Text = "Remember for 24 hours"
	local cr = holder.Card:FindFirstChildOfClass("UICorner")
	table.insert(log, "key card R=" .. tostring(cr and cr:GetAttribute("R")))
end

---------------------------------------------------------------- wizard
do
	local holder = g.Welcome.Holder
	swapShadow(holder, 16)
	local cr = holder.Card:FindFirstChildOfClass("UICorner")
	table.insert(log, "welcome card R=" .. tostring(cr and cr:GetAttribute("R")))
	local screen = holder.Card.Right.Screen
	local badge = screen:FindFirstChild("Badge")
	if badge then badge:Destroy() end
	screen.Mini.Position = UDim2.new(0.5, 0, 0.5, -4)

	-- real pointer instead of the dot
	local oldCursor = screen:FindFirstChild("Cursor")
	if oldCursor then oldCursor:Destroy() end
	local cursor = frame({ Name = "Cursor", Position = UDim2.fromOffset(150, 170), Size = UDim2.fromOffset(18, 18), ZIndex = 8, Parent = screen }, {
		make("UIScale", { Name = "Scale" }),
	})
	for i, off in { { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 }, { 1, 2 } } do
		make("ImageLabel", {
			Name = "Edge" .. i, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Position = UDim2.fromOffset(off[1], off[2]),
			ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = i == 5 and 0.6 or 0.15, Attr = { Icon = "_cursor" }, Parent = cursor,
		})
	end
	make("ImageLabel", { Name = "Fill", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2, ImageColor3 = Color3.new(1, 1, 1), Attr = { Icon = "_cursor" }, Parent = cursor })
	-- drawn fallback for when the icon set cannot load: a simple up-left arrow
	local arrow = frame({ Name = "Fallback", Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 2, Parent = cursor })
	local function bar(x, y, w, h, rot)
		make("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), Rotation = rot or 0, BackgroundColor3 = Color3.new(1, 1, 1), Parent = arrow }, { M.round() })
	end
	bar(1, 1, 2, 10); bar(1, 1, 10, 2); bar(0, 7, 15, 2, 45)

	-- no radio circles on the option cards
	for _, d in holder.Card.Left.Stages:GetDescendants() do
		if d.Name == "Radio" then d:Destroy() end
	end
	for _, b in holder.Card.Left.Stages.Stage1:GetChildren() do
		if b:IsA("TextButton") then
			b.Title.Size = UDim2.new(1, -74, 0, 16)
			b.Desc.Size = UDim2.new(1, -74, 0, 14)
		end
	end
end

---------------------------------------------------------------- window
do
	local win = g.Window
	swapShadow(win, 14)
	local cr = win.Card:FindFirstChildOfClass("UICorner")
	table.insert(log, "window card R=" .. tostring(cr and cr:GetAttribute("R")))
	local top = win.Card.TopBar
	swapLogo(top, 24, { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 14, 0.5, 0) })
	top.Titles.Position = UDim2.fromOffset(48, 0)
	top.Titles.Title.Text = "Yen"
	local open = g:FindFirstChild("OpenButton")
	if open then open:Destroy() end
end

---------------------------------------------------------------- templates
do
	local T = g.Templates
	-- slider: flat bar with a slim grip, no circle
	local hit = T.Slider.Hit
	hit.Track:Destroy()
	local track = frame({ Name = "Track", AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 3, 0.5, 0), Size = UDim2.new(1, -6, 0, 8), Bg = "SurfaceAlt", Parent = hit }, {
		M.round(), M.stroke("Stroke"),
		frame({ Name = "Fill", Size = UDim2.fromScale(0.5, 1), Bg = "Accent" }, { M.round() }),
		frame({ Name = "Grip", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(4, 16), ZIndex = 2, Bg = "Text" }, {
			M.round(), M.stroke("Surface", 2),
		}),
	})

	-- tab button: icon slot can hold a Radix icon
	local tb = T.TabButton
	tb.Icon.Image.Size = UDim2.fromOffset(16, 16)

	-- section header: drag grip for reordering (hidden until the setting is on)
	local header = T.Section.Header
	header.Active = true
	local oldGrip = header:FindFirstChild("Grip")
	if oldGrip then oldGrip:Destroy() end
	M.icon("drag-handle-dots-2", "SubText", 15, { Name = "Grip", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Visible = false, Parent = header })
	header.Title.Size = UDim2.new(1, -44, 1, 0)
end

-- anything still using the old shadow image?
for _, d in g:GetDescendants() do
	if d:IsA("ImageLabel") and d.Image == "rbxassetid://6015897843" then table.insert(log, "old shadow left at " .. d:GetFullName()) end
end
return table.concat(log, " | ")
