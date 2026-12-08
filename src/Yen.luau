-- Yen interface library (source).
-- The design lives in StarterGui.Yen. The build step swaps the EMBED and ICONS lines for the packed GUI tree and icon data.
local NAME = "Yen"
local VERSION = "1.3.2"

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local AssetService = game:GetService("AssetService")
local LocalPlayer = Players.LocalPlayer

local EMBED = nil --@EMBED
local ICONS = nil --@ICONS

local Library = { Version = VERSION, Flags = {}, Unloaded = false }
local Gui
local Theme = {}
local connections = {}

---------------------------------------------------------------------- environment
local env = {
	writefile = typeof(writefile) == "function" and writefile or nil,
	readfile = typeof(readfile) == "function" and readfile or nil,
	isfile = typeof(isfile) == "function" and isfile or nil,
	isfolder = typeof(isfolder) == "function" and isfolder or nil,
	makefolder = typeof(makefolder) == "function" and makefolder or nil,
	setclipboard = (typeof(setclipboard) == "function" and setclipboard) or (typeof(toclipboard) == "function" and toclipboard) or nil,
	gethui = typeof(gethui) == "function" and gethui or nil,
	identifyexecutor = (typeof(identifyexecutor) == "function" and identifyexecutor) or (typeof(getexecutorname) == "function" and getexecutorname) or nil,
	getcustomasset = (typeof(getcustomasset) == "function" and getcustomasset) or (typeof(getsynasset) == "function" and getsynasset) or nil,
	request = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
		or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request)
		or (typeof(http) == "table" and typeof(http.request) == "function" and http.request) or nil,
}
Library._env = env

local Store = { Folder = NAME }
function Store.read(file)
	if not (env.readfile and env.isfile) then return nil end
	local path = Store.Folder .. "/" .. file
	local ok, data = pcall(function()
		if env.isfile(path) then return env.readfile(path) end
		return nil
	end)
	return ok and data or nil
end
function Store.write(file, data)
	if not env.writefile then return false end
	return (pcall(function()
		if env.makefolder and env.isfolder and not env.isfolder(Store.Folder) then env.makefolder(Store.Folder) end
		env.writefile(Store.Folder .. "/" .. file, data)
	end))
end

---------------------------------------------------------------------- helpers
local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(connections, c)
	return c
end

local QUINT, QUAD, LINEAR, BACK = Enum.EasingStyle.Quint, Enum.EasingStyle.Quad, Enum.EasingStyle.Linear, Enum.EasingStyle.Back
local OUT, IN, INOUT = Enum.EasingDirection.Out, Enum.EasingDirection.In, Enum.EasingDirection.InOut
-- Tweens in flight are remembered per property, so setting a value outright also stops the tween that
-- would otherwise write over it on the next frame.
local running = {}
Library._tweens = running
local function tween(inst, time, props, style, dir)
	local live = running[inst]
	if not time or time <= 0 then
		for k, v in props do
			if live and live[k] then live[k]:Cancel() end
			inst[k] = v
		end
		return nil
	end
	local t = TweenService:Create(inst, TweenInfo.new(time, style or QUINT, dir or OUT), props)
	if not live then
		live = {}
		running[inst] = live
	end
	for k in props do live[k] = t end
	t.Completed:Once(function()
		for k in props do
			if live[k] == t then live[k] = nil end
		end
		if next(live) == nil and running[inst] == live then running[inst] = nil end
	end)
	t:Play()
	return t
end

-- Fades a whole subtree by hand (a CanvasGroup would blur at low graphics quality): every transparency
-- under `root` is remembered as it was when first seen and scaled by one alpha from then on.
-- `live` re-scans on every call, for trees that gain children later.
local FADES = {
	GuiObject = "BackgroundTransparency", TextLabel = "TextTransparency", TextButton = "TextTransparency", TextBox = "TextTransparency",
	ImageLabel = "ImageTransparency", ImageButton = "ImageTransparency", UIStroke = "Transparency", ScrollingFrame = "ScrollBarImageTransparency",
}
local function fader(root, live)
	local parts, seen = {}, {}
	local self = { Alpha = 1 }
	local function take(inst)
		if seen[inst] then return end
		seen[inst] = true
		for class, prop in FADES do
			if inst:IsA(class) and inst[prop] < 1 then table.insert(parts, { inst, prop, inst[prop] }) end
		end
	end
	local function scan()
		take(root)
		for _, d in root:GetDescendants() do take(d) end
	end
	scan()
	function self.set(alpha, time)
		if live then scan() end
		self.Alpha = alpha
		for _, p in parts do
			tween(p[1], time, { [p[2]] = 1 - (1 - p[3]) * alpha })
		end
	end
	return self
end

local function fire(cb, ...)
	if typeof(cb) ~= "function" then return end
	task.spawn(function(...)
		local ok, err = pcall(cb, ...)
		if not ok then warn("[" .. NAME .. "] callback error: " .. tostring(err)) end
	end, ...)
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end
-- Where the pointer that started `input` is now, in the same space as AbsolutePosition.
local function pointer(input)
	if input.UserInputType == Enum.UserInputType.Touch then
		return Vector2.new(input.Position.X, input.Position.Y)
	end
	return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end
-- Calls onMove(position, began, ended) every frame the pointer moves while held after pressing on target.
local function dragTrack(target, onMove)
	local step
	connect(target.InputBegan, function(input)
		if step or not isPress(input) then return end
		local mouse = input.UserInputType == Enum.UserInputType.MouseButton1
		local last = pointer(input)
		onMove(last, true, false)
		step = RunService.RenderStepped:Connect(function()
			local state = input.UserInputState
			local released = state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel
			if mouse and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then released = true end
			if released or Library.Unloaded then
				step:Disconnect()
				step = nil
				onMove(last, false, true)
				return
			end
			local p = pointer(input)
			if p ~= last then
				last = p
				onMove(p, false, false)
			end
		end)
	end)
end

local function viewport()
	local cam = workspace.CurrentCamera
	local vp = cam and cam.ViewportSize
	-- right after joining the camera can still report a 1x1 viewport
	if not vp or vp.X < 64 or vp.Y < 64 then return nil end
	return vp
end
-- `reserve` is height at the top of the screen that is already taken (the island's bar).
local function fitScale(w, h, reserve)
	local vp = viewport()
	if not vp then return 1 end
	return math.clamp(math.min((vp.X - 24) / w, (vp.Y - 24 - (reserve or 0)) / h), 0.4, 1)
end

---------------------------------------------------------------------- icons
-- The Radix icon set and the Yen mark ship inside the library as one small alpha atlas.
-- Executors load it through getcustomasset (written once as a PNG); Studio and games that allow it use an EditableImage.
local Icons = { Ready = false, Names = {} }
do
	local data, content
	local index = {}

	-- Grey+alpha PNG using stored (uncompressed) deflate blocks: nothing to compress, any decoder reads it.
	local function png(raw, w, h)
		local row = w * 2 + 1
		local size = row * h
		local img = buffer.create(size)
		buffer.fill(img, 0, 255)
		local half = w / 2
		for y = 0, h - 1 do
			local o = y * row
			buffer.writeu8(img, o, 0)
			local src = y * half
			for x = 0, half - 1 do
				local b = buffer.readu8(raw, src + x)
				local p = o + 1 + x * 4
				buffer.writeu8(img, p + 1, bit32.rshift(b, 4) * 17)
				buffer.writeu8(img, p + 3, bit32.band(b, 15) * 17)
			end
		end
		local a, b = 1, 0
		for i = 0, size - 1 do
			a += buffer.readu8(img, i)
			b += a
			if bit32.band(i, 4095) == 4095 then a %= 65521; b %= 65521 end
		end
		a %= 65521; b %= 65521

		local blocks = math.ceil(size / 65535)
		local zlen = 2 + size + 5 * blocks + 4
		local out = buffer.create(8 + 25 + 12 + zlen + 12)
		local pos = 0
		local crcTable = {}
		for i = 0, 255 do
			local c = i
			for _ = 1, 8 do
				c = bit32.band(c, 1) == 1 and bit32.bxor(0xEDB88320, bit32.rshift(c, 1)) or bit32.rshift(c, 1)
			end
			crcTable[i] = c
		end
		local function be32(v)
			buffer.writeu32(out, pos, bit32.byteswap(v))
			pos += 4
		end
		local function chunk(kind, len, write)
			be32(len)
			local start = pos
			buffer.writestring(out, pos, kind)
			pos += 4
			write()
			local c = 0xFFFFFFFF
			for i = start, pos - 1 do
				c = bit32.bxor(crcTable[bit32.band(bit32.bxor(c, buffer.readu8(out, i)), 255)], bit32.rshift(c, 8))
			end
			be32(bit32.bxor(c, 0xFFFFFFFF))
		end
		buffer.writestring(out, 0, "\137PNG\r\n\26\n")
		pos = 8
		chunk("IHDR", 13, function()
			be32(w); be32(h)
			buffer.writeu8(out, pos, 8) -- bit depth
			buffer.writeu8(out, pos + 1, 4) -- grey + alpha
			buffer.writeu8(out, pos + 2, 0); buffer.writeu8(out, pos + 3, 0); buffer.writeu8(out, pos + 4, 0)
			pos += 5
		end)
		chunk("IDAT", zlen, function()
			buffer.writeu8(out, pos, 0x78); buffer.writeu8(out, pos + 1, 0x01)
			pos += 2
			local done = 0
			while done < size do
				local n = math.min(65535, size - done)
				buffer.writeu8(out, pos, done + n >= size and 1 or 0)
				buffer.writeu16(out, pos + 1, n)
				buffer.writeu16(out, pos + 3, 65535 - n)
				pos += 5
				buffer.copy(out, pos, img, done, n)
				pos += n
				done += n
			end
			be32(b * 65536 + a)
		end)
		chunk("IEND", 0, function() end)
		return buffer.tostring(out)
	end
	Icons._png = png

	local function decode()
		local enc = game:GetService("EncodingService")
		return enc:DecompressBuffer(enc:Base64Decode(buffer.fromstring(data.Data)), Enum.CompressionAlgorithm.Zstd)
	end
	Icons._decode = decode

	function Icons.load()
		if data then return Icons.Ready end
		data = ICONS
		if not data and not EMBED then
			local ok, found = pcall(function() return require(script:FindFirstChild("IconData")) end)
			if ok then data = found end
		end
		if typeof(data) ~= "table" then data = nil; return false end
		for i, name in string.split(data.Names, ",") do
			index[name] = i - 1
			if string.sub(name, 1, 1) ~= "_" then table.insert(Icons.Names, name) end
		end
		local ok, raw = pcall(decode)
		if not ok then return false end
		local w, h = data.Width, data.Height
		if env.getcustomasset and env.writefile then
			local okFile, uri = pcall(function()
				local path = Store.Folder .. "/icons-" .. data.Version .. ".png"
				if not (env.isfile and env.isfile(path)) then
					if env.makefolder and env.isfolder and not env.isfolder(Store.Folder) then env.makefolder(Store.Folder) end
					env.writefile(path, png(raw, w, h))
				end
				return env.getcustomasset(path)
			end)
			if okFile and typeof(uri) == "string" and uri ~= "" then content = uri end
		end
		if not content then
			local okImg, image = pcall(function()
				local editable = AssetService:CreateEditableImage({ Size = Vector2.new(w, h) })
				local px = buffer.create(w * h * 4)
				for i = 0, w * h / 2 - 1 do
					local b = buffer.readu8(raw, i)
					-- white pixels, alpha from the 4-bit value (bytes are R,G,B,A)
					buffer.writeu32(px, i * 8, 0x00FFFFFF + bit32.rshift(b, 4) * 17 * 0x1000000)
					buffer.writeu32(px, i * 8 + 4, 0x00FFFFFF + bit32.band(b, 15) * 17 * 0x1000000)
				end
				editable:WritePixelsBuffer(Vector2.zero, Vector2.new(w, h), px)
				return editable
			end)
			if okImg and image then content = Content.fromObject(image) end
		end
		Icons.Ready = content ~= nil
		return Icons.Ready
	end

	local function put(label, x, y, s)
		if typeof(content) == "string" then label.Image = content else label.ImageContent = content end
		label.ImageRectOffset = Vector2.new(x, y)
		label.ImageRectSize = Vector2.new(s, s)
	end
	function Icons.has(name)
		return index[name] ~= nil
	end
	function Icons.set(label, name)
		local i = Icons.Ready and index[name]
		if not i then return false end
		local c = data.Cell
		put(label, (i % data.Cols) * c, math.floor(i / data.Cols) * c, c)
		return true
	end
	function Icons.logo(label)
		if not Icons.Ready then return false end
		put(label, data.Logo.X, data.Logo.Y, data.Logo.Size)
		return true
	end
	-- Fills every icon and logo slot placed in the design. Without images, the slot's letter stands in.
	function Icons.apply(root)
		for _, d in root:GetDescendants() do
			if not d:IsA("ImageLabel") then continue end
			local name, ok = d:GetAttribute("Icon"), nil
			if name then
				ok = Icons.set(d, name)
			elseif d:GetAttribute("Logo") then
				ok = Icons.logo(d)
			else
				continue
			end
			if not ok then
				d.Visible = false
				local alt = d.Parent:FindFirstChild("Glyph") or d.Parent:FindFirstChild("Fallback")
				if alt then alt.Visible = true end
			end
		end
	end
end

---------------------------------------------------------------------- theme
local PALETTES = {
	Midnight = { Background = "0E0F14", Surface = "15171E", SurfaceAlt = "1C1F28", Stroke = "272B38", Text = "ECEEF4", SubText = "8B90A0" },
	Graphite = { Background = "121212", Surface = "1A1A1A", SurfaceAlt = "222222", Stroke = "2E2E2E", Text = "EDEDED", SubText = "8E8E8E" },
	Abyss = { Background = "000000", Surface = "0A0A0B", SurfaceAlt = "121214", Stroke = "1E1E22", Text = "F2F2F5", SubText = "7C7C88" },
	Frost = { Background = "F5F6FA", Surface = "FFFFFF", SurfaceAlt = "ECEEF4", Stroke = "D9DCE6", Text = "14161C", SubText = "687080" },
}
local ACCENTS = {
	Violet = { "7C6CFF", "FFFFFF" }, Azure = { "3B9CFF", "FFFFFF" }, Mint = { "2FD6A3", "06281E" },
	Amber = { "F5A524", "2A1B00" }, Rose = { "FF5C8A", "FFFFFF" }, Ruby = { "EF4458", "FFFFFF" },
}
local STATUS = { Danger = "F0556A", Success = "3DD68C", Warning = "F2B84B" }
local CORNERS = { Sharp = 0.3, Soft = 1, Round = 1.6 }
local SCALES = { Small = 0.9, Default = 1, Large = 1.1 }
local LAYOUTS = { Sidebar = true, Topbar = true, Compact = true }
local TOKEN_PROPS = { Bg = "BackgroundColor3", Fg = "TextColor3", Img = "ImageColor3", Col = "Color", Ph = "PlaceholderColor3", Sb = "ScrollBarImageColor3" }

local Config = {
	Layout = "Sidebar", Palette = "Midnight", Accent = "Violet", Corners = "Soft", Scale = "Default", SetupDone = false,
	Reorder = false, SmallMinimize = false, KeybindList = true, Watermark = true, Island = true, Order = {}, Pos = {},
}
local VALID = { Layout = LAYOUTS, Palette = PALETTES, Accent = ACCENTS, Corners = CORNERS, Scale = SCALES }
local FLAGS = { SetupDone = true, Reorder = true, SmallMinimize = true, KeybindList = true, Watermark = true, Island = true }

local function loadConfig()
	local raw = Store.read("config.json")
	if not raw then return end
	local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
	if not ok or typeof(data) ~= "table" then return end
	for key, value in data do
		if FLAGS[key] then
			Config[key] = value == true
		elseif key == "Order" or key == "Pos" then
			if typeof(value) == "table" then Config[key] = value end
		elseif VALID[key] and VALID[key][value] then
			Config[key] = value
		end
	end
end
local function saveConfig()
	Store.write("config.json", HttpService:JSONEncode(Config))
end

local function computeTheme()
	for k, v in PALETTES[Config.Palette] or PALETTES.Midnight do Theme[k] = Color3.fromHex(v) end
	local a = ACCENTS[Config.Accent] or ACCENTS.Violet
	Theme.Accent, Theme.OnAccent = Color3.fromHex(a[1]), Color3.fromHex(a[2])
	for k, v in STATUS do Theme[k] = Color3.fromHex(v) end
end

local function applyTheme(animate)
	computeTheme()
	for _, inst in Gui:GetDescendants() do
		for key, token in inst:GetAttributes() do
			local prop = TOKEN_PROPS[key]
			if prop and Theme[token] then
				tween(inst, animate and 0.35 or 0, { [prop] = Theme[token] })
			end
		end
	end
end

-- Points a themed property at a different token and keeps it themed afterwards.
local function setToken(inst, key, token, time)
	inst:SetAttribute(key, token)
	tween(inst, time or 0, { [TOKEN_PROPS[key]] = Theme[token] })
end

local function applyCorners(animate)
	local mult = CORNERS[Config.Corners] or 1
	for _, inst in Gui:GetDescendants() do
		if inst:IsA("UICorner") then
			local r = inst:GetAttribute("R")
			-- G is a fixed extra on top of the scaled radius (shadow layers grow outward from their card)
			if r then tween(inst, animate and 0.3 or 0, { CornerRadius = UDim.new(0, math.floor(r * mult + 0.5) + (inst:GetAttribute("G") or 0)) }) end
		end
	end
end

local function hoverToken(btn, target, key, normal, hot)
	connect(btn.MouseEnter, function() setToken(target, key, hot, 0.12) end)
	connect(btn.MouseLeave, function() setToken(target, key, normal, 0.2) end)
end
local function hoverFade(btn, from, to)
	connect(btn.MouseEnter, function() tween(btn, 0.12, { BackgroundTransparency = to }) end)
	connect(btn.MouseLeave, function() tween(btn, 0.2, { BackgroundTransparency = from }) end)
end

---------------------------------------------------------------------- gui lifecycle
local function mount(gui)
	local parent
	if env.gethui then
		local ok, hui = pcall(env.gethui)
		if ok and typeof(hui) == "Instance" then parent = hui end
	end
	if not parent then
		local ok, core = pcall(function()
			local c = game:GetService("CoreGui")
			local probe = Instance.new("Folder"); probe.Parent = c; probe:Destroy()
			return c
		end)
		if ok then parent = core end
	end
	local playerGui = LocalPlayer:WaitForChild("PlayerGui")
	gui.Parent = parent or playerGui
	if not EMBED then
		-- Studio: the design copy that StarterGui drops into PlayerGui would sit on top of the live one.
		local function drop(c)
			if c ~= gui and c.Name == NAME and c:IsA("ScreenGui") then task.defer(function() c:Destroy() end) end
		end
		for _, c in playerGui:GetChildren() do drop(c) end
		connect(playerGui.ChildAdded, drop)
	end
end

local function init()
	if Gui then return end
	if EMBED then
		Gui = EMBED()
	else
		local design = game:GetService("StarterGui"):FindFirstChild(NAME)
		assert(design, NAME .. ": design ScreenGui missing from StarterGui")
		Gui = design:Clone()
	end
	for _, d in Gui:GetDescendants() do
		if d:GetAttribute("Sample") then d:Destroy() end
	end
	Gui.Enabled = true
	for name, z in { Window = 1, Keybinds = 2, Chat = 3, Watermark = 4, Island = 6, KeySystem = 10, Loader = 10, Welcome = 10, Templates = 0 } do
		Gui[name].Visible = false
		Gui[name].ZIndex = z
	end
	Gui.Notifications.ZIndex = 50
	Gui.Notifications:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 0) -- each card carries its own gap
	Gui.KeySystem.Backdrop.Active, Gui.Loader.Backdrop.Active, Gui.Welcome.Backdrop.Active = true, true, true
	Icons.load()
	Icons.apply(Gui)
	applyTheme(false)
	applyCorners(false)
	mount(Gui)
	local waited = 0
	while not viewport() and waited < 3 do waited += task.wait() end
end

-- The key screen, the loader and the setup wizard follow one another, and each dims the game behind it.
-- When one hands over to the next the dimming is held, so it does not blink off and back on.
local held -- the screen whose card has gone but whose backdrop is still up for a moment
local function popIn(root, w, h)
	local holder = root.Holder
	local s = holder:FindFirstChild("Scale")
	if not s then s = Instance.new("UIScale"); s.Name = "Scale"; s.Parent = holder end
	local fit = fitScale(w, h)
	holder.Visible = true
	root.Visible = true
	if held then
		tween(root.Backdrop, 0, { BackgroundTransparency = 0.45 })
		if held ~= root then held.Visible = false end
		held = nil
	else
		tween(root.Backdrop, 0, { BackgroundTransparency = 1 })
		tween(root.Backdrop, 0.3, { BackgroundTransparency = 0.45 })
	end
	tween(s, 0, { Scale = fit * 0.92 })
	tween(s, 0.4, { Scale = fit }, BACK)
end
local function popOut(root)
	local s = root.Holder.Scale
	tween(s, 0.2, { Scale = s.Scale * 0.94 }, QUAD, IN)
	task.wait(0.21)
	if Library.Unloaded then return end
	root.Holder.Visible = false
	held = root
	task.delay(0.1, function()
		if held ~= root or Library.Unloaded then return end
		held = nil
		tween(root.Backdrop, 0.25, { BackgroundTransparency = 1 })
		task.delay(0.26, function()
			if not Library.Unloaded and not root.Holder.Visible then root.Visible = false end
		end)
	end)
end

---------------------------------------------------------------------- notifications
local noteOrder = 0
function Library:Notify(o)
	if typeof(o) == "string" then o = { Content = o } end
	o = o or {}
	init()
	local root = Gui.Templates.Notification:Clone()
	local card = root.Card
	card.Body.Title.Text = o.Title or NAME
	card.Body.Content.Text = o.Content or ""
	local token = ({ Success = "Success", Error = "Danger", Warning = "Warning" })[o.Type] or "Accent"
	setToken(card.Accent, "Bg", token)
	setToken(card.Progress.Fill, "Bg", token)
	noteOrder += 1
	root.LayoutOrder = noteOrder
	-- the gap between cards belongs to each card, so a card can open and close its whole slot and the
	-- rest of the stack slides instead of jumping
	local gap = Instance.new("UIPadding")
	gap.PaddingTop = UDim.new(0, 8)
	gap.Parent = root
	root.AutomaticSize = Enum.AutomaticSize.None
	-- A wrapped text only grows as tall as the room its outer frame gives it, and this frame opens
	-- from nothing: left like that, any text longer than two lines was cut off. So the card first
	-- sizes itself in a tall slot that is not shown (a hidden slot takes no room in the stack), the
	-- text is then fixed at the height it came to, and only then does the slot open.
	root.Size = UDim2.new(1, 0, 0, 2000)
	root.Visible = false
	card.AnchorPoint = Vector2.new(0, 1)
	card.Position = UDim2.new(0, 340, 1, 0)
	root.Parent = Gui.Notifications
	local duration = o.Duration or 4
	local closed = false
	task.spawn(function()
		RunService.RenderStepped:Wait() -- the card needs a frame to size itself around its text
		if closed or not root.Parent then return end
		local content = card.Body.Content
		local height = content.AbsoluteSize.Y
		content.AutomaticSize = Enum.AutomaticSize.None
		content.Size = UDim2.new(1, 0, 0, height)
		root.Size = UDim2.new(1, 0, 0, 0)
		root.Visible = true
		tween(root, 0.3, { Size = UDim2.new(1, 0, 0, card.AbsoluteSize.Y + 8) })
		tween(card, 0.45, { Position = UDim2.new(0, 0, 1, 0) })
		tween(card.Progress.Fill, duration, { Size = UDim2.fromScale(0, 1) }, LINEAR)
	end)
	local function close()
		if closed then return end
		closed = true
		tween(card, 0.25, { Position = UDim2.new(0, 340, 1, 0) }, QUINT, IN)
		task.delay(0.24, function()
			if not root.Parent then return end
			tween(root, 0.22, { Size = UDim2.new(1, 0, 0, 0) }, QUAD, INOUT)
			task.delay(0.23, function() root:Destroy() end)
		end)
	end
	card.InputBegan:Connect(function(input) if isPress(input) then close() end end)
	task.delay(duration + 0.1, close)
	return close
end

---------------------------------------------------------------------- key system
local keyState -- { at, hours, saved } once a key has been accepted (the home page shows how long it has left)
local function runKeySystem(o)
	local saveKey = o.SaveKey ~= false
	local hours = tonumber(o.Duration) or 24 -- how long a remembered key stays valid; 0 keeps it until it stops validating
	local function validate(key)
		if typeof(o.Validate) == "function" then
			local ok, valid, msg = pcall(o.Validate, key)
			if not ok then return false, "Could not check that key. Try again." end
			return valid == true, msg
		end
		if typeof(o.Key) == "string" and key == o.Key then return true end
		for _, k in o.Keys or {} do
			if key == k then return true end
		end
		return false
	end

	-- A remembered key is stored with the time it was accepted, and only honoured inside the window.
	local expired = false
	if saveKey then
		local ok, saved = pcall(function() return HttpService:JSONDecode(Store.read("key.json")) end)
		if ok and typeof(saved) == "table" and typeof(saved.key) == "string" and saved.key ~= "" then
			local age = os.time() - (tonumber(saved.at) or 0)
			if hours > 0 and (age < 0 or age >= hours * 3600) then
				expired = true
			elseif validate(saved.key) then
				keyState = { at = tonumber(saved.at) or os.time(), hours = hours, saved = true }
				return true
			end
		end
	end

	local root = Gui.KeySystem
	local holder, card = root.Holder, root.Holder.Card
	local body = card.Body
	local box, status = body.Input.Box, body.Status
	local inputStroke = body.Input:FindFirstChildOfClass("UIStroke")
	local verify, getKey, remember = body.Buttons.Verify, body.Buttons.GetKey, body.Footer.Remember
	local done = Instance.new("BindableEvent")
	local result, busy = false, false

	local title = o.Title or NAME
	body.Titles.Title.Text = title
	body.Titles.SubTitle.Text = o.Note or "Enter your key to unlock the interface"
	body.Logo.Glyph.Text = string.upper(string.sub(title, 1, 1))
	body.Footer.Version.Text = "v" .. VERSION
	remember.Visible = saveKey and env.writefile ~= nil
	remember.Label.Text = hours > 0 and string.format("Remember for %s hour%s", tostring(hours), hours == 1 and "" or "s") or "Remember this key"

	local function setStatus(msg, token)
		status.Text = msg
		setToken(status, "Fg", token or "SubText", 0.15)
	end
	local function shake()
		local base = holder.Position
		for _, dx in { -10, 9, -7, 5, -3, 0 } do
			tween(holder, 0.05, { Position = base + UDim2.fromOffset(dx, 0) }, QUAD)
			task.wait(0.05)
		end
		holder.Position = base
	end
	local function submit()
		if busy then return end
		local key = (string.gsub(box.Text, "^%s*(.-)%s*$", "%1"))
		if key == "" then setStatus("Enter a key first.", "Warning"); return end
		busy = true
		verify.Text = "Checking…"
		local ok, msg = validate(key)
		if ok then
			setStatus(msg or "Key accepted.", "Success")
			setToken(inputStroke, "Col", "Success", 0.2)
			verify.Text = "Unlocked"
			if saveKey and remember:GetAttribute("Checked") then
				Store.write("key.json", HttpService:JSONEncode({ key = key, at = os.time() }))
			end
			keyState = { at = os.time(), hours = hours, saved = saveKey and remember:GetAttribute("Checked") == true }
			task.wait(0.55)
			result = true
			done:Fire()
		else
			setStatus(msg or "That key is not valid. Check it and try again.", "Danger")
			setToken(inputStroke, "Col", "Danger", 0.2)
			verify.Text = "Verify"
			shake()
			busy = false
		end
	end

	connect(verify.MouseButton1Click, submit)
	connect(box.FocusLost, function(enter) if enter then submit() end end)
	connect(box.Focused, function() if not busy then setToken(inputStroke, "Col", "Accent", 0.15) end end)
	connect(box:GetPropertyChangedSignal("Text"), function()
		if not busy and inputStroke:GetAttribute("Col") == "Danger" then setToken(inputStroke, "Col", "Stroke", 0.15) end
	end)
	connect(getKey.MouseButton1Click, function()
		local link = o.Link
		if not link or link == "" then setStatus("No key link has been set up.", "Warning"); return end
		if env.setclipboard and pcall(env.setclipboard, link) then
			setStatus("Key link copied to your clipboard.", "Success")
		else
			box.Text = link
			box:CaptureFocus()
			box.SelectionStart, box.CursorPosition = 1, #link + 1
			setStatus("Copy the link from the box above.", "Warning")
		end
	end)
	connect(remember.MouseButton1Click, function()
		local checked = not remember:GetAttribute("Checked")
		remember:SetAttribute("Checked", checked)
		setToken(remember.Box, "Bg", checked and "Accent" or "SurfaceAlt", 0.15)
		remember.Box.Check.Visible = checked
	end)
	connect(card.Close.MouseButton1Click, function() result = false; done:Fire() end)
	hoverFade(card.Close, 1, 0)
	hoverFade(verify, 0, 0.12)
	hoverToken(getKey, getKey, "Bg", "SurfaceAlt", "Stroke")

	if expired then
		setStatus("Your saved key has expired. Enter it again to continue.", "Warning")
	elseif o.Link and o.Link ~= "" then
		setStatus("No key yet? Get Key copies the link.")
	else
		setStatus("")
	end
	popIn(root, 400, 340)
	done.Event:Wait()
	popOut(root)
	return result
end

---------------------------------------------------------------------- loader
-- A short staged loading screen shown after the key screen. Each step can just take time,
-- or run real work: Run may yield, and returning false (plus an optional message) stops the load.
local DEFAULT_STEPS = {
	{ Text = "Loading security measures", Time = 0.9 },
	{ Text = "Checking whitelist", Time = 1.1 },
	{ Text = "Verifying key", Time = 0.8 },
	{ Text = "Building interface", Time = 0.7 },
}
local function runLoader(o, title)
	local root = Gui.Loader
	local holder, card = root.Holder, root.Holder.Card
	local style = (o.Style == "Steps" or o.Style == "Terminal") and o.Style or "Bar"
	local steps = {}
	for _, s in o.Steps or DEFAULT_STEPS do
		table.insert(steps, typeof(s) == "table" and s or { Text = tostring(s) })
	end
	local view = card[style]
	for _, n in { "Steps", "Bar", "Terminal" } do card[n].Visible = n == style end
	local w = view:GetAttribute("W")
	local h = view:GetAttribute("H") or (74 + #steps * 28 + 46)
	holder.Size = UDim2.fromOffset(w, h)
	local fill = view.Track.Fill
	fill.Size = UDim2.fromScale(0, 1)
	local name = o.Title or title or NAME
	local rows, lines = {}, {}

	local function hex(token) return "#" .. Theme[token]:ToHex() end
	local function logLine(tag, token, str)
		return string.format('<font color="%s">[ %s ]</font> %s', hex(token), tag, str)
	end
	if style == "Steps" then
		view.Title.Text = name
		view.SubTitle.Text = o.SubTitle or "Getting things ready"
		for i, s in steps do
			local row = Gui.Templates.LoaderStep:Clone()
			row.LayoutOrder = i
			row.Title.Text = s.Text or ("Step " .. i)
			row.Parent = view.List
			rows[i] = row
		end
	elseif style == "Bar" then
		view.Title.Text = name
		view.Status.Text = ""
		view.Percent.Text = "0%"
	else
		view.Head.Title.Text = string.lower(name) .. "  ~  " .. string.lower(o.SubTitle or "secure loader")
		view.Log.Text = ""
	end
	popIn(root, w, h)

	local failed
	for i, s in steps do
		local label = s.Text or ("Step " .. i)
		local minTime = tonumber(s.Time) or 0.8
		local row = rows[i]
		local t0 = os.clock()
		local spin
		if row then
			row.State.Wait.Visible = false
			row.State.Spin.Visible = true
			setToken(row.Title, "Fg", "Text", 0.15)
			local grad = row.State.Spin:FindFirstChildOfClass("UIStroke"):FindFirstChildOfClass("UIGradient")
			spin = RunService.RenderStepped:Connect(function(dt) grad.Rotation = (grad.Rotation + dt * 420) % 360 end)
		elseif style == "Bar" then
			view.Status.Text = label
			view.Status.TextTransparency = 1
			tween(view.Status, 0.25, { TextTransparency = 0 })
			view.Count.Text = string.format("Step %d of %d", i, #steps)
		end
		tween(fill, minTime, { Size = UDim2.fromScale((i - 0.2) / #steps, 1) }, QUAD, INOUT)

		local finished, ok, msg = false, true, nil
		task.spawn(function()
			if typeof(s.Run) == "function" then
				local good, a, b = pcall(s.Run)
				if not good then
					ok, msg = false, "Something went wrong."
				elseif a == false then
					ok, msg = false, b
				end
			end
			finished = true
		end)
		local tick = 0
		while (not finished or os.clock() - t0 < minTime) and not Library.Unloaded do
			tick += 1
			if style == "Terminal" then
				if tick % 4 == 1 then
					local shown = table.clone(lines)
					table.insert(shown, logLine("..", "Accent", string.lower(label) .. string.rep(".", (tick // 4) % 3 + 1)))
					view.Log.Text = table.concat(shown, "\n")
				end
			elseif style == "Bar" then
				view.Percent.Text = math.floor(fill.Size.X.Scale * 100 + 0.5) .. "%"
			end
			task.wait(0.05)
		end
		if spin then spin:Disconnect() end
		if Library.Unloaded then return false end

		if row then
			row.State.Spin.Visible = false
			row.State.Check.Visible = ok
			row.State.Fail.Visible = not ok
			setToken(row.Title, "Fg", ok and "SubText" or "Danger", 0.2)
			row.Note.Text = ok and string.format("%.1fs", os.clock() - t0) or ""
		elseif style == "Terminal" then
			table.insert(lines, ok and logLine("ok", "Success", string.lower(label)) or logLine("fail", "Danger", string.lower(label)))
			view.Log.Text = table.concat(lines, "\n")
		end
		if not ok then
			failed = tostring(msg or "This step did not pass.")
			break
		end
	end

	if failed then
		setToken(fill, "Bg", "Danger", 0.2)
		if style == "Steps" then
			view.SubTitle.Text = failed
			setToken(view.SubTitle, "Fg", "Danger", 0.2)
		elseif style == "Bar" then
			view.Status.Text = failed
			setToken(view.Status, "Fg", "Danger", 0.2)
		else
			table.insert(lines, string.format('<font color="%s">%s</font>', hex("Danger"), failed))
			view.Log.Text = table.concat(lines, "\n")
		end
		task.wait(2.4)
	else
		tween(fill, 0.25, { Size = UDim2.fromScale(1, 1) })
		if style == "Bar" then view.Percent.Text = "100%" end
		task.wait(0.4)
	end
	popOut(root)
	return failed == nil
end

---------------------------------------------------------------------- settings
local settingHooks = {}
local function applySetting(key, value, animate)
	if not (VALID[key] and VALID[key][value]) then return end
	Config[key] = value
	if key == "Palette" or key == "Accent" then
		applyTheme(animate)
	elseif key == "Corners" then
		applyCorners(animate)
	end
	for _, hook in settingHooks do hook(key, value, animate) end
end

---------------------------------------------------------------------- welcome wizard
local Welcome
local function getWelcome()
	if Welcome then return Welcome end
	local root = Gui.Welcome
	local card = root.Holder.Card
	local left, right = card.Left, card.Right
	local screen = right.Screen
	local mini, cursor = screen.Mini, screen.Cursor
	local stages = { left.Stages.Stage1, left.Stages.Stage2, left.Stages.Stage3 }
	local done = Instance.new("BindableEvent")
	local index, alive, generation, activeTab = 1, false, 0, 1
	local A, B = mini.Content.CardA, mini.Content.CardB
	local baseA, baseB = A.Position, B.Position

	local MINI = {
		Sidebar = { tabs = { 0, 22, 70, 168 }, content = { 70, 22, 210, 168 }, vertical = true, tab = function(i) return 8, 8 + (i - 1) * 20, 54, 14 end },
		Topbar = { tabs = { 0, 22, 280, 24 }, content = { 0, 46, 280, 144 }, vertical = false, tab = function(i) return 8 + (i - 1) * 52, 5, 46, 14 end },
		Compact = { tabs = { 0, 22, 30, 168 }, content = { 30, 22, 250, 168 }, vertical = true, tab = function(i) return 8, 8 + (i - 1) * 20, 14, 14 end },
	}
	local function go(inst, time, x, y, w, h)
		tween(inst, time, { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h) })
	end
	local function miniLayout(name, time)
		local g = MINI[name] or MINI.Sidebar
		go(mini.Tabs, time, table.unpack(g.tabs))
		go(mini.Pulse, time, table.unpack(g.tabs))
		go(mini.Content, time, table.unpack(g.content))
		for i = 1, 4 do go(mini.Tabs["Tab" .. i], time, g.tab(i)) end
		go(mini.Tabs.Indicator, time, g.tab(activeTab))
		tween(mini.Tabs.EdgeV, time, { BackgroundTransparency = g.vertical and 0 or 1 })
		tween(mini.Tabs.EdgeH, time, { BackgroundTransparency = g.vertical and 1 or 0 })
	end
	local function pulse()
		local s = mini.Pulse:FindFirstChildOfClass("UIStroke")
		s.Transparency = 0
		tween(s, 1.1, { Transparency = 1 }, QUAD, IN)
	end
	local function miniSelect(i)
		activeTab = i
		local g = MINI[Config.Layout] or MINI.Sidebar
		go(mini.Tabs.Indicator, 0.3, g.tab(i))
		for n = 1, 4 do
			local t = mini.Tabs["Tab" .. n]
			setToken(t.Icon, "Bg", n == i and "Accent" or "SubText", 0.2)
			setToken(t.Line, "Bg", n == i and "Text" or "SubText", 0.2)
		end
		A.Position, B.Position = baseA + UDim2.fromOffset(0, 10), baseB + UDim2.fromOffset(0, 10)
		tween(A, 0.35, { Position = baseA })
		tween(B, 0.35, { Position = baseB })
	end
	local function flip(pill, on)
		setToken(pill, "Bg", on and "Accent" or "Stroke", 0.2)
		setToken(pill.Knob, "Bg", on and "OnAccent" or "SubText", 0.2)
		tween(pill.Knob, 0.2, { Position = UDim2.fromOffset(on and 9 or 2, 2) })
	end

	-- Fake pointer: positions are worked out from where the target really is on screen.
	local function point(inst, ax, ay)
		local s = root.Holder.Scale.Scale
		local p = inst.AbsolutePosition + Vector2.new(inst.AbsoluteSize.X * (ax or 0.5), inst.AbsoluteSize.Y * (ay or 0.5)) - screen.AbsolutePosition
		return UDim2.fromOffset(p.X / s - 3, p.Y / s - 2) -- the arrow's tip sits on the target
	end
	local function press(down)
		tween(cursor.Scale, down and 0.08 or 0.14, { Scale = down and 0.8 or 1 })
	end
	local function moveTo(inst, time, ax, ay)
		tween(cursor, time, { Position = point(inst, ax, ay) }, QUAD, INOUT)
		task.wait(time)
	end
	local function click()
		press(true)
		task.wait(0.09)
		press(false)
		task.wait(0.1)
	end

	local LOOP = 7.2
	local function loop(my)
		local fill = screen.Scrubber.Fill
		while alive and generation == my and not Library.Unloaded do
			local t0 = os.clock()
			fill.Size = UDim2.fromScale(0, 1)
			tween(fill, LOOP, { Size = UDim2.fromScale(1, 1) }, LINEAR)
			moveTo(mini.Tabs.Tab2, 0.7); click(); miniSelect(2); task.wait(0.55)
			moveTo(A.Toggle2, 0.6); click(); flip(A.Toggle2, true); task.wait(0.4)
			moveTo(A.Slider, 0.6, 0.6, 0.5)
			press(true)
			tween(A.Slider.Fill, 0.7, { Size = UDim2.fromScale(0.9, 1) }, QUAD, INOUT)
			tween(cursor, 0.7, { Position = point(A.Slider, 0.9, 0.5) }, QUAD, INOUT)
			task.wait(0.75)
			press(false)
			task.wait(0.3)
			moveTo(B.Toggle1, 0.6); click(); flip(B.Toggle1, true); task.wait(0.45)
			moveTo(mini.Tabs.Tab1, 0.7); click(); miniSelect(1); task.wait(0.5)
			flip(A.Toggle2, false); flip(B.Toggle1, false)
			tween(A.Slider.Fill, 0.4, { Size = UDim2.fromScale(0.6, 1) })
			local remain = LOOP - (os.clock() - t0)
			if remain > 0 then task.wait(remain) end
		end
	end

	local function setCaption(str)
		if not str or right.Caption.Text == str then return end
		right.Caption.Text = str
		right.Caption.TextTransparency = 1
		tween(right.Caption, 0.35, { TextTransparency = 0 })
	end
	local function refresh(stage, time)
		local caption
		for _, b in stage:GetDescendants() do
			local key = b:IsA("TextButton") and b:GetAttribute("Key")
			if key then
				local selected = Config[key] == b:GetAttribute("Value")
				local ring = b:FindFirstChild("Ring")
				if ring then
					if ring:GetAttribute("Col") then
						setToken(ring, "Col", selected and "Accent" or "Stroke", time)
					else
						tween(ring, time, { Transparency = selected and 0 or 1 })
					end
				end
				if selected and not caption then caption = b:GetAttribute("Caption") end
			end
		end
		return caption
	end
	local function showStage(i, dir)
		index = i
		local stage = stages[i]
		for n, st in stages do st.Visible = n == i end
		left.Eyebrow.Text = string.format("STAGE %d OF %d  ·  %s", i, #stages, string.upper(stage:GetAttribute("Label") or ""))
		left.Title.Text = stage:GetAttribute("Title") or ""
		left.Desc.Text = stage:GetAttribute("Desc") or ""
		for n = 1, #stages do setToken(left.Steps["Step" .. n], "Bg", n <= i and "Accent" or "Stroke", 0.25) end
		left.Footer.Back.Visible = i > 1
		left.Footer.Next.Text = i == #stages and "Finish" or "Continue"
		stage.Position = UDim2.fromOffset(18 * dir, 0)
		tween(stage, 0.3, { Position = UDim2.fromOffset(0, 0) })
		setCaption(refresh(stage, 0))
	end
	local function finish()
		if not alive then return end
		alive = false
		Config.SetupDone = true
		saveConfig()
		done:Fire()
	end

	for _, stage in stages do
		for _, b in stage:GetDescendants() do
			local key = b:IsA("TextButton") and b:GetAttribute("Key")
			if key then
				connect(b.MouseButton1Click, function()
					local value = b:GetAttribute("Value")
					applySetting(key, value, true)
					refresh(stage, 0.15)
					setCaption(b:GetAttribute("Caption"))
					if key == "Layout" then
						miniLayout(value, 0.45)
						pulse()
					elseif key == "Scale" then
						tween(mini.Scale, 0.35, { Scale = SCALES[value] or 1 })
					end
				end)
			end
		end
	end
	connect(left.Footer.Next.MouseButton1Click, function()
		if index < #stages then showStage(index + 1, 1) else finish() end
	end)
	connect(left.Footer.Back.MouseButton1Click, function()
		if index > 1 then showStage(index - 1, -1) end
	end)
	connect(left.Skip.MouseButton1Click, finish)
	hoverFade(left.Footer.Next, 0, 0.12)
	hoverToken(left.Footer.Back, left.Footer.Back, "Bg", "SurfaceAlt", "Stroke")
	hoverToken(left.Skip, left.Skip, "Fg", "SubText", "Text")

	Welcome = {}
	function Welcome.Run()
		alive = true
		generation += 1
		for _, stage in stages do refresh(stage, 0) end
		activeTab = 1
		miniLayout(Config.Layout, 0)
		mini.Scale.Scale = SCALES[Config.Scale] or 1
		showStage(1, 1)
		popIn(root, 720, 440)
		task.spawn(loop, generation)
		done.Event:Wait()
		popOut(root)
	end
	return Welcome
end

---------------------------------------------------------------------- window
local Window = {}; Window.__index = Window
local Tab = {}; Tab.__index = Tab
local Section = {}; Section.__index = Section
local Element = {}; Element.__index = Element

local KEYNAMES = { LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl", LeftAlt = "LAlt", RightAlt = "RAlt", Return = "Enter" }
local function keyName(k)
	if not k then return "None" end
	return KEYNAMES[k.Name] or k.Name
end
local listening = false -- true while a keybind is waiting for a key

local WIDTH, HEIGHT, BAR = 700, 460, 48

local ISLAND_BAR = 44 -- the island's bar and the gap above it

function Window:_baseScale()
	return fitScale(WIDTH, HEIGHT, self:_islandUp() and ISLAND_BAR or 0) * (SCALES[Config.Scale] or 1)
end

-- The island can be put away from the settings page. Where a script sells a premium version that is
-- one of its perks: the free version always shows it.
function Window:_islandUp()
	return self.HasIsland and (Config.Island or (self.HasPremium and not self.Premium)) or false
end
function Window:_syncIsland(animate)
	if not self.HasIsland then return end
	local root, up = Gui.Island, self:_islandUp()
	if self._islandShown == up then return end
	self._islandShown = up
	local time = animate and 0.5 or 0
	local turn = (self._islandTurn or 0) + 1
	self._islandTurn = turn
	if up then
		root.Visible = true
		tween(root, time, { Position = UDim2.new(0.5, 0, 0, 8) })
	else
		if self._islandPanel then self._islandPanel(false) end
		if self.Chat then self.Chat:SetOpen(false) end
		tween(root, time * 0.6, { Position = UDim2.new(0.5, 0, 0, -48) }, QUAD, IN)
		task.delay(time * 0.6, function()
			if self._islandTurn == turn and not Library.Unloaded then root.Visible = false end
		end)
	end
	if self.Visible then tween(self.Root.Scale, time * 0.6, { Scale = self:_baseScale() }) end
	if not self._moved then self:_place(time * 0.6) end
end

-- How far the window (or its pill) has to step down to clear the island's open panel when its own top
-- is at `top`: nothing while the panel is shut or the window is off to one side, and never further
-- than there is room for below.
function Window:_islandShift(top)
	local bottom = self._islandBottom
	if not bottom then return 0 end
	local root, area = self.Root, Gui.AbsoluteSize
	local left, size = root.AbsolutePosition.X - Gui.AbsolutePosition.X, root.AbsoluteSize
	if left > area.X / 2 + 150 or left + size.X < area.X / 2 - 150 then return 0 end
	return math.clamp(bottom + 10 - top, 0, math.max(area.Y - 8 - top - size.Y, 0))
end

-- Where the window sits until it is dragged: the middle of the screen, but never under the island's bar.
function Window:_place(time)
	local area = viewport() or Gui.AbsoluteSize
	local top = (area.Y - HEIGHT * self:_baseScale()) / 2
	if self:_islandUp() then top = math.max(top, ISLAND_BAR + 8) end
	local rest = area.Y > 0 and top - area.Y / 2 or -HEIGHT / 2
	self._rest = rest
	tween(self.Root, time or 0, { Position = UDim2.new(0.5, 0, 0.5, rest + self:_islandShift(top)) })
end

-- While the island's panel is open the window steps down out from under it, and steps back when it
-- closes, unless it has been dragged somewhere else in the meantime (dragging clears `_rest`).
-- `bottom` is where the open panel ends, or nil when it is shut.
function Window:_dodgeIsland(bottom)
	self._islandBottom = bottom
	local root = self.Root
	local pos = root.Position
	local rest = self._rest or pos.Y.Offset
	local to = rest + self:_islandShift(Gui.AbsoluteSize.Y * pos.Y.Scale + rest)
	self._rest = rest
	if to ~= pos.Y.Offset then
		tween(root, 0.35, { Position = UDim2.new(pos.X.Scale, pos.X.Offset, pos.Y.Scale, to) })
	end
end

function Window:_applyLayout(animate)
	local name = LAYOUTS[Config.Layout] and Config.Layout or "Sidebar"
	local bar, list, pages = self.TabBar, self.List, self.Pages
	local layout = list:FindFirstChildOfClass("UIListLayout")
	local horizontal = name == "Topbar"
	local barPos, barSize, pagePos, pageSize = UDim2.fromOffset(0, BAR), nil, nil, nil
	if horizontal then
		barSize = UDim2.new(1, 0, 0, 46)
		pagePos, pageSize = UDim2.fromOffset(0, BAR + 46), UDim2.new(1, 0, 1, -(BAR + 46))
	else
		local w = name == "Compact" and 57 or 164
		barSize = UDim2.new(0, w, 1, -BAR)
		pagePos, pageSize = UDim2.fromOffset(w, BAR), UDim2.new(1, -w, 1, -BAR)
	end
	local function configure()
		layout.FillDirection = horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical
		layout.VerticalAlignment = horizontal and Enum.VerticalAlignment.Center or Enum.VerticalAlignment.Top
		layout.Padding = UDim.new(0, horizontal and 6 or 4)
		list.ScrollingDirection = horizontal and Enum.ScrollingDirection.X or Enum.ScrollingDirection.Y
		list.AutomaticCanvasSize = horizontal and Enum.AutomaticSize.X or Enum.AutomaticSize.Y
		list.CanvasPosition = Vector2.zero
		list.Size = horizontal and UDim2.new(1, 0, 1, -1) or UDim2.new(1, -1, 1, name == "Sidebar" and -66 or 0)
		bar.Profile.Visible = name == "Sidebar"
		bar.EdgeV.BackgroundTransparency = horizontal and 1 or 0
		bar.EdgeH.BackgroundTransparency = horizontal and 0 or 1
		self._styleAs = name -- tab buttons keep their old shape until the bar has folded away
		for _, tab in self.Tabs do tab:_style(0) end
		if self.Home then self.Home:_style(0) end
		self._barHorizontal = horizontal
	end
	local turn = (self._layoutTurn or 0) + 1
	self._layoutTurn = turn
	if not animate or self._barHorizontal == nil then
		configure()
		tween(bar, 0, { Position = barPos, Size = barSize })
		tween(pages, 0, { Position = pagePos, Size = pageSize })
		return
	end
	-- The tab bar cannot morph from one shape into another without its buttons jumping about, so it
	-- folds away the way it is, is rearranged while out of sight, and unfolds in its new shape.
	local folded = self._barHorizontal and UDim2.new(1, 0, 0, 0) or UDim2.new(0, 0, 1, -BAR)
	tween(bar, 0.16, { Size = folded }, QUAD, IN)
	tween(pages, 0.16, { Position = UDim2.fromOffset(0, BAR), Size = UDim2.new(1, 0, 1, -BAR) }, QUAD, IN)
	task.delay(0.17, function()
		if self._layoutTurn ~= turn or Library.Unloaded then return end
		configure()
		tween(bar, 0, { Position = barPos, Size = horizontal and UDim2.new(1, 0, 0, 0) or UDim2.new(0, 0, 1, -BAR) })
		tween(bar, 0.32, { Size = barSize })
		tween(pages, 0.32, { Position = pagePos, Size = pageSize })
	end)
end

function Window:SelectTab(tab)
	if self.Searching then self.SearchBox.Text = "" end -- leaving search puts every control back first
	if self.Selected == tab then return end
	local prev = self.Selected
	self.Selected = tab
	if prev then
		prev.Page.Visible = false
		prev:_style(0.18)
	end
	tab.Page.Visible = true
	tab:_style(0.18)
	tab.Page.CanvasPosition = Vector2.zero
	self:_slideIn(tab.Page)
end

-- A page that has just been shown rises into place.
function Window:_slideIn(page)
	local y = page:GetAttribute("Y") or 14 -- the home page keeps a strip above its columns
	page.Left.Position = UDim2.fromOffset(14, y + 14)
	page.Right.Position = UDim2.new(0.5, 6, 0, y + 14)
	tween(page.Left, 0.35, { Position = UDim2.fromOffset(14, y) })
	tween(page.Right, 0.35, { Position = UDim2.new(0.5, 6, 0, y) })
	local top = page:FindFirstChild("Top")
	if top then
		top.Position = UDim2.fromOffset(14, 28)
		tween(top, 0.35, { Position = UDim2.fromOffset(14, 14) })
	end
end

function Window:_watchCanvas(page)
	local function canvas()
		local s = self.Root.Scale.Scale
		local h = math.max(page.Left.AbsoluteSize.Y, page.Right.AbsoluteSize.Y) / math.max(s, 0.01)
		page.CanvasSize = UDim2.fromOffset(0, h + 14 + (page:GetAttribute("Y") or 14))
	end
	connect(page.Left:GetPropertyChangedSignal("AbsoluteSize"), canvas)
	connect(page.Right:GetPropertyChangedSignal("AbsoluteSize"), canvas)
end

-- Search looks through every tab. Matching controls are lifted into one results page (grouped by
-- where they came from) so they can be used right there, and are put back when the box is cleared.
function Window:_search()
	local q = string.lower((string.gsub(self.SearchBox.Text, "^%s*(.-)%s*$", "%1")))
	local page = self.SearchPage
	for _, el in self._found do
		if el.Root.Parent then el.Root.Parent = el.Section.Items end
	end
	table.clear(self._found)
	for _, side in { page.Left, page.Right } do
		for _, c in side:GetChildren() do
			if c:IsA("Frame") then c:Destroy() end
		end
	end
	if q == "" then
		if self.Searching then
			self.Searching = false
			page.Visible = false
			if self.Selected then
				self.Selected.Page.Visible = true
				self:_slideIn(self.Selected.Page)
			end
		end
		return
	end
	if not self.Searching then
		self.Searching = true
		if self.Selected then self.Selected.Page.Visible = false end
		page.Visible = true
		page.CanvasPosition = Vector2.zero
		self:_slideIn(page)
	end
	local groups = 0
	for _, tab in self.Tabs do
		local tabHit = string.find(string.lower(tab.Title), q, 1, true) ~= nil
		for _, section in tab.Sections do
			local whole = tabHit or string.find(string.lower(section.Title), q, 1, true) ~= nil
			local group
			for _, el in section.Elements do
				if not el.Hidden and (whole or string.find(string.lower(el.Title or ""), q, 1, true) ~= nil) then
					if not group then
						groups += 1
						group = Gui.Templates.Section:Clone()
						group.Name = "Result"
						group.Header.Title.Text = tab.Title .. "  ›  " .. section.Title
						group.LayoutOrder = groups
						group.Parent = groups % 2 == 1 and page.Left or page.Right
					end
					el.Root.Parent = group.Items
					table.insert(self._found, el)
				end
			end
		end
	end
	page.SearchEmpty.Visible = groups == 0
end

function Window:SetVisible(v)
	if self.Visible == v then return end
	self.Visible = v
	local scale, base = self.Root.Scale, self:_baseScale()
	if v then
		self.Root.Visible = true
		scale.Scale = base * 0.94
		tween(scale, 0.35, { Scale = base }, BACK)
	else
		tween(scale, 0.16, { Scale = base * 0.95 }, QUAD, IN)
		task.delay(0.16, function()
			if not self.Visible and not Library.Unloaded then self.Root.Visible = false end
		end)
	end
	if self._syncEye then self._syncEye() end
end
function Window:Toggle() self:SetVisible(not self.Visible) end

-- Minimised, the window is either its title bar or (with "Compact minimize") a small pill that can be
-- dragged anywhere and clicked to open again.
local PILL = 36
function Window:_applyMinimize(time)
	local v = self.Minimized
	local small = v and Config.SmallMinimize
	local root, top = self.Root, self.Card.TopBar
	local bar = small and PILL or BAR
	local width = WIDTH
	if small then
		local w = top.Titles.Title.AbsoluteSize.X / math.max(root.Scale.Scale, 0.01)
		if w < 1 then w = #self.Title * 8 end
		width = math.clamp(math.ceil(w) + 80, 96, 280)
	end
	local turn = (self._minTurn or 0) + 1
	self._minTurn = turn
	local function later(delay, fn)
		if time <= 0 then fn(); return end
		task.delay(delay, function()
			if self._minTurn == turn and not Library.Unloaded then fn() end
		end)
	end
	-- parts of the bar fade away and back instead of popping
	local function part(name, inst, show)
		local fade = self._fades[name]
		if show then
			-- coming back, the bar is still narrow for a moment: let it open up first
			later(inst.Visible and 0 or time * 0.4, function()
				if not inst.Visible then
					fade.set(0, 0)
					inst.Visible = true
				end
				fade.set(1, time > 0 and 0.22 or 0)
			end)
		else
			fade.set(0, math.min(time, 0.1))
			later(0.1, function() inst.Visible = false end)
		end
	end
	part("Line", top.Line, not v)
	part("Search", top.Search, not small)
	part("SubTitle", top.Titles.SubTitle, not small)
	part("Close", top.Close, not small)
	if self._fades.Home then part("Home", top.Home, not small) end

	local logo = small and 20 or 24
	tween(top, time, { Size = UDim2.new(1, 0, 0, bar) })
	tween(top.Logo, time, { Position = UDim2.new(0, small and 10 or 14, 0.5, 0), Size = UDim2.fromOffset(logo, logo) })
	tween(top.Titles, time, { Position = UDim2.fromOffset(small and 38 or 48, 0), Size = UDim2.new(1, small and -74 or (self._titlesInset or -340), 1, 0) })
	tween(top.Minimize, time, { Position = UDim2.new(1, small and -4 or -46, 0.5, 0) })
	tween(self._plus, time, { BackgroundTransparency = v and 0 or 1 }) -- the minimise bar becomes a plus: "open"
	tween(root, time, { Size = UDim2.fromOffset(width, v and bar or HEIGHT) })
	-- the pill is rounded like the island; the window gets its own corners back
	local mult = CORNERS[Config.Corners] or 1
	for _, c in self._corners do
		local r = small and 18 or 12
		c:SetAttribute("R", r)
		tween(c, time, { CornerRadius = UDim.new(0, math.floor(r * mult + 0.5) + (c:GetAttribute("G") or 0)) })
	end
	-- and a tighter, lighter shadow than the full window throws
	for _, layer in self._shadow do
		local inst, size, k = layer[1], layer[3], small and 0.5 or 1
		tween(inst, time, {
			BackgroundTransparency = 1 - (1 - layer[2]) * (small and 0.7 or 1),
			Size = UDim2.new(size.X.Scale, size.X.Offset * k, size.Y.Scale, size.Y.Offset * k),
		})
	end
	if not small then setToken(self._cardStroke, "Col", "Stroke", 0.2) end

	if not v and self._wasPill then
		-- opening from wherever the pill was dragged to: keep the whole window on screen
		local area, pos = Gui.AbsoluteSize, root.Position
		local s = root.Scale.Scale
		local w, h = WIDTH * s, HEIGHT * s
		local x, y = area.X * pos.X.Scale + pos.X.Offset, area.Y * pos.Y.Scale + pos.Y.Offset
		local nx = math.clamp(x, math.min(w / 2 + 8, area.X / 2), math.max(area.X - w / 2 - 8, area.X / 2))
		local ny = math.clamp(y, 8, math.max(area.Y - h - 8, 8))
		if nx ~= x or ny ~= y then
			self._rest = nil
			tween(root, time, { Position = UDim2.new(pos.X.Scale, pos.X.Offset + nx - x, pos.Y.Scale, pos.Y.Offset + ny - y) })
		end
	end
	self._wasPill = small

	-- nothing below the bar is drawn while minimised (it would poke out under the pill)
	local function body(visible) self.TabBar.Visible, self.Pages.Visible = visible, visible end
	if not v then
		body(true)
	else
		later(time * (small and 0.4 or 0.6), function() body(false) end)
	end
	-- the window just changed height: check again that it still clears an open island panel
	if self._islandBottom and time > 0 then
		later(time + 0.05, function() self:_dodgeIsland(self._islandBottom) end)
	end
end
function Window:SetMinimized(v)
	v = v == true
	if self.Minimized == v then return end
	self.Minimized = v
	self:_applyMinimize(0.35)
end

function Window:AddTab(o)
	if typeof(o) == "string" then o = { Title = o } end
	o = o or {}
	local tab = setmetatable({ Window = self, Title = o.Title or "Tab", Sections = {}, _sides = { Left = 0, Right = 0 } }, Tab)
	local b = Gui.Templates.TabButton:Clone()
	b.Name = tab.Title
	b.Title.Text = tab.Title
	b.Icon.Glyph.Text = string.upper(string.sub(tab.Title, 1, 1))
	-- Icon: a Radix icon name ("gear"), an asset id / image url, or nothing for the letter
	local icon = o.Icon
	if typeof(icon) == "number" then icon = "rbxassetid://" .. icon end
	if typeof(icon) == "string" and icon ~= "" then
		local image, shown = b.Icon.Image, false
		if string.find(icon, "://", 1, true) then
			image.Image = icon
			shown = true
		else
			shown = Icons.set(image, icon)
			if not shown and Icons.Ready then warn("[" .. NAME .. "] unknown icon '" .. icon .. "' (see ICONS.md)") end
		end
		if shown then
			image.Visible, b.Icon.Glyph.Visible = true, false
			b.Icon.BackgroundTransparency = 1
			b.Icon:FindFirstChildOfClass("UIStroke").Transparency = 1
		end
	end
	self._tabOrder += 1
	b.LayoutOrder = o.Order or self._tabOrder
	b.Parent = self.List
	local page = Gui.Templates.Page:Clone()
	page.Name = tab.Title
	page.Visible = false
	page.Parent = self.Pages
	tab.Button, tab.Page = b, page

	self:_watchCanvas(page)
	connect(b.MouseButton1Click, function() self:SelectTab(tab) end)
	connect(b.MouseEnter, function() if self.Selected ~= tab then tween(b, 0.12, { BackgroundTransparency = 0.5 }) end end)
	connect(b.MouseLeave, function() if self.Selected ~= tab then tween(b, 0.2, { BackgroundTransparency = 1 }) end end)

	table.insert(self.Tabs, tab)
	tab:_style(0)
	if not self.Selected and o.Select ~= false then self:SelectTab(tab) end
	return tab
end

function Tab:_style(time)
	local b, name = self.Button, self.Window._styleAs or Config.Layout
	local selected = self.Window.Selected == self
	if name == "Topbar" then
		local ok, size = pcall(function() return TextService:GetTextSize(self.Title, 13, Enum.Font.GothamMedium, Vector2.new(1000, 30)) end)
		b.Size = UDim2.fromOffset(math.ceil(ok and size.X or #self.Title * 7) + 52, 30)
	elseif name == "Compact" then
		b.Size = UDim2.fromOffset(36, 36)
	else
		b.Size = UDim2.new(1, 0, 0, 34)
	end
	b.Title.Visible = name ~= "Compact"
	b.Icon.Position = UDim2.new(0, name == "Compact" and 8 or 9, 0.5, 0)
	b.Bar.Visible = name ~= "Topbar"
	tween(b, time, { BackgroundTransparency = selected and 0 or 1 })
	tween(b.Bar, time, { BackgroundTransparency = selected and 0 or 1 })
	setToken(b.Title, "Fg", selected and "Text" or "SubText", time)
	setToken(b.Icon.Glyph, "Fg", selected and "Accent" or "SubText", time)
	setToken(b.Icon.Image, "Img", selected and "Accent" or "SubText", time)
end

function Tab:AddSection(o)
	if typeof(o) == "string" then o = { Title = o } end
	o = o or {}
	local side = o.Side
	if side ~= "Left" and side ~= "Right" then
		side = self._sides.Left <= self._sides.Right and "Left" or "Right"
	end
	self._sides[side] += 1
	local root = Gui.Templates.Section:Clone()
	root.Name = o.Title or "Section"
	root.Header.Title.Text = o.Title or "Section"
	root.LayoutOrder = 1000 + #self.Sections
	root.Parent = self.Page[side]
	local section = setmetatable({ Tab = self, Root = root, Items = root.Items, Elements = {}, Title = o.Title or "Section", Side = side, _order = 0 }, Section)
	table.insert(self.Sections, section)
	root.Header.Grip.Visible = Config.Reorder and not self.IsHome

	-- drag the header to pick the box up (only while "Reorder boxes" is on)
	local drag
	dragTrack(root.Header, function(pos, began, ended)
		if began then
			local ok = Config.Reorder and not self.IsHome and not self.Window.Searching and not self._carry
			drag = ok and { start = pos } or nil
			return
		end
		if not drag then return end
		if ended then
			if drag.carry then drag.carry.drop() end
			drag = nil
			return
		end
		if not drag.carry then
			if (pos - drag.start).Magnitude < 6 then return end
			drag.carry = self:_pickUp(section, drag.start)
		end
		drag.carry.move(pos)
	end)
	if not self.IsHome then self:_applyOrder() end
	return section
end

function Tab:_column(side, skip)
	local list = {}
	for _, s in self.Sections do
		if s.Side == side and s ~= skip then table.insert(list, s) end
	end
	table.sort(list, function(a, b) return a.Root.LayoutOrder < b.Root.LayoutOrder end)
	return list
end

-- Reordering. The box being dragged is lifted out of its column and follows the pointer freely; the other
-- boxes slide to open a gap where it would land, and on release it glides into that gap. While this runs
-- both columns are laid out by hand (their list layouts are parked) so every move can be animated.
local GAP = 12
function Tab:_pickUp(section, grab)
	local win, page, root = self.Window, self.Page, section.Root
	local scale = math.max(win.Root.Scale.Scale, 0.01)
	local stroke = root:FindFirstChildOfClass("UIStroke")
	local radius = root:FindFirstChildOfClass("UICorner").CornerRadius.Offset
	local layouts = {}
	for _, name in { "Left", "Right" } do
		local column = page[name]
		for _, s in self:_column(name) do
			s._y = (s.Root.AbsolutePosition.Y - column.AbsolutePosition.Y) / scale
			s.Root.Position = UDim2.fromOffset(0, s._y)
		end
		layouts[name] = column:FindFirstChildOfClass("UIListLayout")
	end
	local size = root.AbsoluteSize / scale
	local origin = (root.AbsolutePosition - win.Root.AbsolutePosition) / scale

	local function rounded(inst, r)
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, r)
		c.Parent = inst
	end
	-- the gap the box will drop into
	local slot = Instance.new("Frame")
	slot.Name = "Slot"
	slot.BorderSizePixel = 0
	slot.BackgroundColor3 = Theme.Accent
	slot.BackgroundTransparency = 1
	slot.Position = UDim2.fromOffset(0, section._y)
	slot.Size = UDim2.new(1, 0, 0, size.Y)
	rounded(slot, radius)
	local outline = Instance.new("UIStroke")
	outline.Color = Theme.Accent
	outline.Transparency = 1
	outline.Parent = slot
	slot.Parent = page[section.Side]
	tween(slot, 0.2, { BackgroundTransparency = 0.93 })
	tween(outline, 0.2, { Transparency = 0.6 })

	-- the layer the lifted box lives on, above the page so it is never clipped
	local lift = Instance.new("Frame")
	lift.Name = "Lift"
	lift.BackgroundTransparency = 1
	lift.Size = UDim2.fromScale(1, 1)
	lift.ZIndex = 5
	lift.Parent = win.Root
	local holder = Instance.new("Frame")
	holder.BackgroundTransparency = 1
	holder.Position = UDim2.fromOffset(origin.X, origin.Y)
	holder.Size = UDim2.fromOffset(size.X, size.Y)
	holder.Parent = lift
	local shade = {}
	for i = 1, 6 do
		local layer = Instance.new("Frame")
		layer.BorderSizePixel = 0
		layer.BackgroundColor3 = Color3.new(0, 0, 0)
		layer.BackgroundTransparency = 1
		layer.AnchorPoint = Vector2.new(0.5, 0.5)
		layer.Position = UDim2.new(0.5, 0, 0.5, 5)
		layer.Size = UDim2.new(1, i * 6, 1, i * 6)
		layer.ZIndex = 0
		rounded(layer, radius + i * 3)
		layer.Parent = holder
		shade[i] = layer
		tween(layer, 0.2, { BackgroundTransparency = 1 - 0.075 * (1 - (i - 1) / 6) })
	end

	for name, layout in layouts do layout.Parent = nil end
	root.Position = UDim2.new()
	root.Parent = holder
	setToken(stroke, "Col", "Accent", 0.12)
	local touch = UserInputService:GetLastInputType() == Enum.UserInputType.Touch
	if touch then page.ScrollingEnabled = false end

	local pointerPos = grab
	local side, index = section.Side, table.find(self:_column(section.Side), section) or 1
	-- where the box would land: the column under the pointer, before the first box whose middle is below it
	-- (measured as if the dragged box were not there, so the gap cannot flicker between two places)
	local function aim()
		local name = pointerPos.X < page.AbsolutePosition.X + page.AbsoluteSize.X / 2 and "Left" or "Right"
		local list = self:_column(name, section)
		local py = (pointerPos.Y - page[name].AbsolutePosition.Y) / scale
		local y, at = 0, #list + 1
		for i, s in list do
			local h = s.Root.AbsoluteSize.Y / scale
			if py < y + h / 2 then at = i; break end
			y += h + GAP
		end
		return name, at
	end
	local function arrange(time)
		for _, name in { "Left", "Right" } do
			local list = self:_column(name, section)
			local y = 0
			for i = 1, #list + 1 do
				if name == side and i == index then
					if slot.Parent ~= page[name] then
						slot.Parent = page[name]
						slot.Position = UDim2.fromOffset(0, y)
					elseif slot.Position.Y.Offset ~= y then
						tween(slot, time, { Position = UDim2.fromOffset(0, y) })
					end
					y += size.Y + GAP
				end
				local s = list[i]
				if s then
					if s._y ~= y then
						s._y = y
						tween(s.Root, time, { Position = UDim2.fromOffset(0, y) })
					end
					y += s.Root.AbsoluteSize.Y / scale + GAP
				end
			end
		end
	end

	local carry, step = {}, nil
	local function finish()
		step:Disconnect()
		self._carry = nil
		if Library.Unloaded then return end
		local list = self:_column(side, section)
		table.insert(list, index, section)
		section.Side = side
		for i, s in list do s.Root.LayoutOrder = i end
		root.Parent = page[side]
		for _, name in { "Left", "Right" } do
			for _, s in self:_column(name) do
				tween(s.Root, 0, { Position = UDim2.new() })
				s._y = nil
			end
			layouts[name].Parent = page[name]
		end
		slot:Destroy()
		lift:Destroy()
		if touch then page.ScrollingEnabled = true end
		self:_saveOrder()
	end

	local last = os.clock()
	local settle -- set once the box has been let go: { from, start }
	step = RunService.RenderStepped:Connect(function()
		local now = os.clock()
		local dt = math.min(now - last, 0.1)
		last = now
		if Library.Unloaded then finish(); return end
		-- the box can change height while it is held (an open dropdown closing, say)
		local h = root.AbsoluteSize.Y / scale
		if math.abs(h - size.Y) > 0.5 then
			size = Vector2.new(size.X, h)
			holder.Size = UDim2.fromOffset(size.X, h)
			slot.Size = UDim2.new(1, 0, 0, h)
		end
		if settle then
			local a = math.min((now - settle.start) / 0.24, 1)
			local e = 1 - (1 - a) ^ 4
			local goal = (slot.AbsolutePosition - win.Root.AbsolutePosition) / scale
			holder.Position = UDim2.fromOffset(settle.from.X + (goal.X - settle.from.X) * e, settle.from.Y + (goal.Y - settle.from.Y) * e)
			if a >= 1 then finish() end
			return
		end
		-- near the top or bottom edge of the page, scroll it
		local top, bottom, edge = page.AbsolutePosition.Y, page.AbsolutePosition.Y + page.AbsoluteSize.Y, 44 * scale
		local push = 0
		if pointerPos.Y < top + edge then
			push = -math.min((top + edge - pointerPos.Y) / edge, 1)
		elseif pointerPos.Y > bottom - edge then
			push = math.min((pointerPos.Y - (bottom - edge)) / edge, 1)
		end
		if push ~= 0 then
			local limit = math.max(page.AbsoluteCanvasSize.Y - page.AbsoluteWindowSize.Y, 0)
			page.CanvasPosition = Vector2.new(0, math.clamp(page.CanvasPosition.Y + push * 520 * dt, 0, limit))
		end
		local name, at = aim()
		if name ~= side or at ~= index then
			side, index = name, at
			arrange(0.24)
		end
	end)

	function carry.move(pos)
		pointerPos = pos
		local d = (pos - grab) / scale
		holder.Position = UDim2.fromOffset(origin.X + d.X, origin.Y + d.Y)
	end
	function carry.drop()
		if Library.Unloaded then return end
		settle = { from = Vector2.new(holder.Position.X.Offset, holder.Position.Y.Offset), start = os.clock() }
		setToken(stroke, "Col", "Stroke", 0.24)
		for _, layer in shade do tween(layer, 0.24, { BackgroundTransparency = 1 }) end
		tween(slot, 0.24, { BackgroundTransparency = 1 })
		tween(outline, 0.24, { Transparency = 1 })
	end
	self._carry = carry
	return carry
end

function Tab:_saveOrder()
	local saved = {}
	for _, side in { "Left", "Right" } do
		local titles = {}
		for i, s in self:_column(side) do
			s.Root.LayoutOrder = i
			titles[i] = s.Title
		end
		saved[side] = titles
	end
	Config.Order[self.Title] = saved
	saveConfig()
end

-- Puts boxes back the way they were saved. Boxes the save does not mention keep their place after the known ones.
function Tab:_applyOrder()
	local saved = Config.Order[self.Title]
	if typeof(saved) ~= "table" then return end
	for _, side in { "Left", "Right" } do
		local titles = saved[side]
		if typeof(titles) ~= "table" then continue end
		for i, title in titles do
			for _, s in self.Sections do
				if s.Title == title then
					s.Side = side
					s.Root.Parent = self.Page[side]
					s.Root.LayoutOrder = i
				end
			end
		end
	end
end

---------------------------------------------------------------------- elements
function Element:SetTitle(t)
	self.Title = t
	local label = self.Root:FindFirstChild("Title")
	if label then label.Text = t end
	if self._row then self._row.update(t) end
end
function Element:SetVisible(v)
	self.Hidden = not v
	self.Root.Visible = v
end
function Element:Destroy()
	local list = self.Section.Elements
	local i = table.find(list, self)
	if i then table.remove(list, i) end
	if self._row then self._row.remove() end
	self.Root:Destroy()
end

function Section:_add(kind, o)
	local root = Gui.Templates[kind]:Clone()
	self._order += 1
	root.LayoutOrder = self._order
	local label = root:FindFirstChild("Title")
	if label and o.Title then label.Text = o.Title end
	root.Parent = self.Items
	local el = setmetatable({ Root = root, Title = o.Title or "", Section = self, Kind = kind }, Element)
	table.insert(self.Elements, el)
	if o.Flag then Library.Flags[o.Flag] = el end
	return root, el
end

function Section:AddLabel(o)
	if typeof(o) == "string" then o = { Text = o } end
	local root, el = self:_add("Label", { Title = o.Text, Flag = o.Flag })
	root.Text = o.Text or ""
	function el:Set(t) self.Title = t; root.Text = t end
	return el
end

function Section:AddParagraph(o)
	local root, el = self:_add("Paragraph", o)
	root.Content.Text = o.Content or ""
	function el:Set(t) root.Content.Text = t end
	return el
end

function Section:AddDivider()
	local _, el = self:_add("Divider", {})
	return el
end

function Section:AddButton(o)
	local root, el = self:_add("Button", o)
	hoverToken(root, root, "Bg", "SurfaceAlt", "Stroke")
	connect(root.MouseButton1Click, function()
		local stroke = root:FindFirstChildOfClass("UIStroke")
		setToken(stroke, "Col", "Accent")
		setToken(stroke, "Col", "Stroke", 0.5)
		fire(o.Callback)
	end)
	return el
end

function Section:AddToggle(o)
	local root, el = self:_add("Toggle", o)
	local sw = root.Switch
	local knob, stroke = sw.Knob, sw:FindFirstChildOfClass("UIStroke")
	el.Value = o.Default == true
	local function render(time)
		local on = el.Value
		setToken(sw, "Bg", on and "Accent" or "SurfaceAlt", time)
		setToken(stroke, "Col", on and "Accent" or "Stroke", time)
		setToken(knob, "Bg", on and "OnAccent" or "SubText", time)
		tween(knob, time, { Position = UDim2.new(0, on and 19 or 3, 0.5, 0) })
	end
	function el:Set(v, silent)
		v = v == true
		if self.Value == v then return end
		self.Value = v
		render(0.18)
		if not silent then fire(o.Callback, v) end
	end
	connect(root.MouseButton1Click, function() el:Set(not el.Value) end)
	render(0)
	return el
end

function Section:AddSlider(o)
	local root, el = self:_add("Slider", o)
	local track = root.Hit.Track
	local fill, knob, valueBox = track.Fill, track.Grip, root.Value
	local min, max, step, suffix = o.Min or 0, o.Max or 100, o.Step or 1, o.Suffix or ""
	local decimals = 0
	do
		local frac = string.match(tostring(step), "%.(%d+)")
		if frac then decimals = #frac end
	end
	local function snap(v)
		v = math.floor((v - min) / step + 0.5) * step + min
		return math.clamp(v, min, max)
	end
	local function render(time)
		local a = (el.Value - min) / math.max(max - min, 1e-6)
		tween(fill, time, { Size = UDim2.fromScale(a, 1) })
		tween(knob, time, { Position = UDim2.fromScale(a, 0.5) })
		valueBox.Text = string.format("%." .. decimals .. "f", el.Value) .. suffix
	end
	el.Value = snap(o.Default or min)
	function el:Set(v, silent)
		v = snap(tonumber(v) or self.Value)
		if self.Value == v then render(0.08); return end
		self.Value = v
		render(0.08)
		if not silent then fire(o.Callback, v) end
	end
	dragTrack(root.Hit, function(pos, began, ended)
		if began then tween(knob, 0.12, { Size = UDim2.fromOffset(4, 20) }) end
		if ended then tween(knob, 0.12, { Size = UDim2.fromOffset(4, 16) }); return end
		local a = math.clamp((pos.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		el:Set(min + a * (max - min))
	end)
	connect(valueBox.FocusLost, function()
		local n = tonumber((string.gsub(valueBox.Text, "[^%d%.%-]", "")))
		if n then el:Set(n) else render(0) end
	end)
	render(0)
	return el
end

function Section:AddDropdown(o)
	local root, el = self:_add("Dropdown", o)
	local box, list = root.Box, root.List
	list.Size = UDim2.new(1, -2, 0, 0)
	local multi = o.Multi == true
	local options, buttons, chosen, open = {}, {}, {}, false
	local function height()
		local n = math.clamp(#options, 1, 5)
		return n * 28 + (n - 1) * 2 + 8
	end
	local function render()
		if multi then
			local picked = {}
			for _, opt in options do if chosen[opt] then table.insert(picked, tostring(opt)) end end
			el.Value = picked
			box.Value.Text = #picked > 0 and table.concat(picked, ", ") or "None"
		else
			box.Value.Text = el.Value ~= nil and tostring(el.Value) or "Select…"
		end
		for opt, b in buttons do
			local on = (multi and chosen[opt] == true) or (not multi and el.Value == opt)
			b.Check.Visible = on
			tween(b, 0.12, { BackgroundTransparency = on and 0.86 or 1 })
			setToken(b.Title, "Fg", on and "Text" or "SubText", 0.12)
		end
	end
	local function setOpen(v)
		open = v
		local h = height()
		-- the list grows with the row, so it keeps its rounded bottom edge the whole way
		tween(list, 0.25, { Size = UDim2.new(1, -2, 0, v and h or 0) })
		tween(root, 0.25, { Size = UDim2.new(1, 0, 0, v and (64 + h) or 56) })
		tween(box.Chevron, 0.25, { Rotation = v and 180 or 0 })
		setToken(box:FindFirstChildOfClass("UIStroke"), "Col", v and "Accent" or "Stroke", 0.15)
	end
	local function choose(opt, silent)
		if multi then
			chosen[opt] = not chosen[opt] or nil
		else
			el.Value = opt
			setOpen(false)
		end
		render()
		if not silent then fire(o.Callback, el.Value) end
	end
	function el:SetOptions(new)
		for _, b in buttons do b:Destroy() end
		options, buttons = table.clone(new), {}
		for i, opt in options do
			local b = Gui.Templates.DropdownOption:Clone()
			b.Name = tostring(opt)
			b.Title.Text = tostring(opt)
			b.LayoutOrder = i
			b.Parent = list
			buttons[opt] = b
			connect(b.MouseButton1Click, function() choose(opt) end)
		end
		if open then setOpen(true) end
		render()
	end
	function el:Set(v, silent)
		if multi then
			chosen = {}
			for _, opt in (typeof(v) == "table" and v or { v }) do chosen[opt] = true end
		else
			self.Value = v
		end
		render()
		if not silent then fire(o.Callback, self.Value) end
	end
	connect(box.MouseButton1Click, function() setOpen(not open) end)
	if multi then
		for _, opt in (typeof(o.Default) == "table" and o.Default or { o.Default }) do chosen[opt] = true end
	else
		el.Value = o.Default
	end
	el:SetOptions(o.Options or {})
	return el
end

function Section:AddInput(o)
	local root, el = self:_add("Input", o)
	local field = root.Box.Field
	local stroke = root.Box:FindFirstChildOfClass("UIStroke")
	field.Text = o.Default or ""
	field.PlaceholderText = o.Placeholder or "Type here"
	el.Value = field.Text
	function el:Set(v, silent)
		self.Value = tostring(v)
		field.Text = self.Value
		if not silent then fire(o.Callback, self.Value) end
	end
	connect(field.Focused, function() setToken(stroke, "Col", "Accent", 0.15) end)
	connect(field.FocusLost, function()
		setToken(stroke, "Col", "Stroke", 0.15)
		if o.Numeric then
			local n = tonumber(field.Text)
			field.Text = n and tostring(n) or el.Value
		end
		if field.Text ~= el.Value then
			el.Value = field.Text
			fire(o.Callback, el.Value)
		end
	end)
	return el
end

function Section:AddKeybind(o)
	local root, el = self:_add("Keybind", o)
	local box = root.Box
	local stroke = box:FindFirstChildOfClass("UIStroke")
	local waiting = false
	el.Value = o.Default
	local row = Library.Window and Library.Window:_bindRow(el.Title, function() return el.Value end)
	el._row = row
	local function render()
		box.Text = waiting and "…" or keyName(el.Value)
		setToken(stroke, "Col", waiting and "Accent" or "Stroke", 0.15)
		if row then row.update() end
	end
	function el:Set(key, silent)
		self.Value = key
		render()
		if not silent then fire(o.Changed, key) end
	end
	connect(box.MouseButton1Click, function()
		waiting, listening = true, true
		render()
	end)
	connect(UserInputService.InputBegan, function(input, processed)
		if waiting then
			if input.UserInputType == Enum.UserInputType.Keyboard then
				waiting = false
				task.defer(function() listening = false end)
				if input.KeyCode == Enum.KeyCode.Escape then
					render()
				elseif input.KeyCode == Enum.KeyCode.Backspace then
					el:Set(nil)
				else
					el:Set(input.KeyCode)
				end
			elseif isPress(input) then
				waiting, listening = false, false
				render()
			end
			return
		end
		if processed or listening then return end
		if el.Value and input.KeyCode == el.Value then
			if row then row.flash() end
			fire(o.Callback, el.Value)
		end
	end)
	render()
	return el
end

function Section:AddColorPicker(o)
	local root, el = self:_add("ColorPicker", o)
	local swatch, picker = root.Swatch, root.Picker
	local sv, hue, hexField = picker.SV, picker.Hue, picker.Hex.Field
	local h, s, v = (o.Default or Theme.Accent):ToHSV()
	local open = false
	local function render(skipHex)
		local c = Color3.fromHSV(h, s, v)
		el.Value = c
		swatch.BackgroundColor3 = c
		sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
		sv.Cursor.Position = UDim2.fromScale(s, 1 - v)
		hue.Cursor.Position = UDim2.fromScale(0.5, h)
		if not skipHex then hexField.Text = "#" .. string.upper(c:ToHex()) end
	end
	function el:Set(c, silent)
		h, s, v = c:ToHSV()
		render()
		if not silent then fire(o.Callback, self.Value) end
	end
	dragTrack(sv, function(pos, _, ended)
		if ended then return end
		s = math.clamp((pos.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
		v = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
		render()
		fire(o.Callback, el.Value)
	end)
	dragTrack(hue, function(pos, _, ended)
		if ended then return end
		h = math.clamp((pos.Y - hue.AbsolutePosition.Y) / math.max(hue.AbsoluteSize.Y, 1), 0, 1)
		render()
		fire(o.Callback, el.Value)
	end)
	connect(hexField.FocusLost, function()
		local ok, c = pcall(Color3.fromHex, (string.gsub(hexField.Text, "%s", "")))
		if ok and c then el:Set(c) else render() end
	end)
	connect(swatch.MouseButton1Click, function()
		open = not open
		tween(root, 0.25, { Size = UDim2.new(1, 0, 0, open and 192 or 30) })
	end)
	render()
	return el
end

-- A small 3D viewer. Model can be any Model/part, a Player, or "Character" for the local character.
function Section:AddModelPreview(o)
	o = o or {}
	local root, el = self:_add("ModelPreview", o)
	local view = root.View
	local height = tonumber(o.Height) or 170
	if o.Title then
		root.Size = UDim2.new(1, 0, 0, height + 24)
	else
		root.Title.Visible = false
		view.Position, view.Size = UDim2.new(), UDim2.fromScale(1, 1)
		root.Size = UDim2.new(1, 0, 0, height)
	end

	local vp = Instance.new("ViewportFrame")
	vp.Name = "Viewport"
	vp.BackgroundTransparency = 1
	vp.Size = UDim2.fromScale(1, 1)
	vp.ZIndex = 2
	vp.Ambient = Color3.fromRGB(170, 170, 180)
	vp.LightColor = Color3.new(1, 1, 1)
	vp.LightDirection = Vector3.new(-1, -1.2, -0.6)
	local world = Instance.new("WorldModel")
	world.Parent = vp
	local cam = Instance.new("Camera")
	cam.FieldOfView = 40
	cam.Parent = vp
	vp.CurrentCamera = cam
	vp.Parent = view

	local yaw, pitch = math.rad(o.Yaw or 25), math.rad(o.Pitch or 8)
	local center, radius = Vector3.zero, 4
	local auto, dragging, warned = o.AutoRotate ~= false, false, false
	el.Viewport, el.Overlay, el.Camera = vp, view.Overlay, cam

	local function place()
		local dist = radius / math.sin(math.rad(cam.FieldOfView / 2)) * (o.Zoom or 1.05)
		cam.CFrame = CFrame.new(center) * CFrame.Angles(0, yaw, 0) * CFrame.Angles(-pitch, 0, 0) * CFrame.new(0, 0, dist)
	end

	function el:SetModel(model)
		if self.Model then
			self.Model:Destroy()
			self.Model = nil
		end
		view.Empty.Visible = true
		if model == "Character" then model = LocalPlayer.Character end
		if typeof(model) == "Instance" and model:IsA("Player") then model = model.Character end
		if typeof(model) ~= "Instance" then return end
		local was = model.Archivable
		model.Archivable = true
		local ok, copy = pcall(function() return model:Clone() end)
		model.Archivable = was
		if not ok or not copy then return end
		if not copy:IsA("Model") then
			local wrap = Instance.new("Model")
			copy.Parent = wrap
			copy = wrap
		end
		for _, d in copy:GetDescendants() do
			if d:IsA("LuaSourceContainer") or d:IsA("Sound") or d:IsA("ForceField") then
				d:Destroy()
			elseif d:IsA("BasePart") then
				d.Anchored = true
			end
		end
		copy.Parent = world
		local cf, size = copy:GetBoundingBox()
		center, radius = cf.Position, math.max(size.Magnitude / 2, 0.5)
		self.Model = copy
		view.Empty.Visible = false
		place()
	end
	el.Set = el.SetModel
	function el:SetAutoRotate(v) auto = v == true end

	-- Where the model sits inside Overlay, as scale-based position and size: handy for drawing ESP-style previews on top.
	function el:GetBounds()
		local model = self.Model
		if not model then return nil end
		local cf, size = model:GetBoundingBox()
		local half = size / 2
		local tanY = math.tan(math.rad(cam.FieldOfView / 2))
		local aspect = view.AbsoluteSize.X / math.max(view.AbsoluteSize.Y, 1)
		local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
		for _, sx in { -1, 1 } do
			for _, sy in { -1, 1 } do
				for _, sz in { -1, 1 } do
					local p = cam.CFrame:PointToObjectSpace(cf * Vector3.new(half.X * sx, half.Y * sy, half.Z * sz))
					local depth = math.max(-p.Z, 0.05)
					local x = 0.5 + p.X / (depth * tanY * aspect) / 2
					local y = 0.5 - p.Y / (depth * tanY) / 2
					minX, minY, maxX, maxY = math.min(minX, x), math.min(minY, y), math.max(maxX, x), math.max(maxY, y)
				end
			end
		end
		return UDim2.fromScale(minX, minY), UDim2.fromScale(maxX - minX, maxY - minY)
	end

	local dragFrom, yawFrom, pitchFrom
	dragTrack(view, function(pos, began, ended)
		if began then
			dragging, dragFrom, yawFrom, pitchFrom = true, pos, yaw, pitch
			return
		end
		if ended then dragging = false; return end
		local d = pos - dragFrom
		yaw = yawFrom - d.X * 0.012
		pitch = math.clamp(pitchFrom + d.Y * 0.008, -1.2, 1.2)
	end)
	connect(RunService.RenderStepped, function(dt)
		if not el.Model then return end
		if auto and not dragging then yaw += dt * (o.Speed or 0.6) end
		place()
		if typeof(o.Update) == "function" then
			local ok, err = pcall(o.Update, el)
			if not ok and not warned then
				warned = true
				warn("[" .. NAME .. "] model preview Update error: " .. tostring(err))
			end
		end
	end)
	if o.Model ~= nil then el:SetModel(o.Model) end
	return el
end

---------------------------------------------------------------------- premium
-- A script that sells a premium version passes Premium = { Active = ..., Url = ..., Perks = ... }.
-- The free version then gets a premium box on the home page, and putting the island away becomes a
-- premium perk. Nothing is ever shown locked: what the free version cannot use is simply not there.

-- Switches between the free and the premium version while the interface is open.
function Window:SetPremium(v)
	v = v == true
	if not self.HasPremium or self.Premium == v then return end
	self.Premium = v
	if self._islandToggle then self._islandToggle:SetVisible(v) end
	if self._homeRefresh then self._homeRefresh(0.25) end
	self:_syncIsland(true)
end

function Window:_copyLink(url, what)
	if typeof(url) ~= "string" or url == "" then return end
	if env.setclipboard and pcall(env.setclipboard, url) then
		Library:Notify({ Title = what, Content = "Link copied. Paste it into your browser.", Type = "Success", Duration = 4 })
	else
		Library:Notify({ Title = what, Content = url, Duration = 10 })
	end
end

---------------------------------------------------------------------- home
-- The start page belongs to the window itself, not to the script's tabs. Underneath it is a tab that
-- simply has no place in the tab list, so boxes and controls can be added to it like to any other:
-- Window.Home:AddSection(...). Home.Back picks how people get back to it: "Button" (a house button
-- in the title bar), "Logo" (click the logo or the title), "Profile" (click the profile card) or
-- "Pinned" (a row above the tabs, the default). Several can be given as a list.
local function clockText(seconds)
	seconds = math.max(math.floor(seconds), 0)
	return string.format("%02d:%02d:%02d", seconds // 3600, seconds // 60 % 60, seconds % 60)
end
local function spanText(seconds)
	local minutes = math.max(math.ceil(seconds / 60), 1)
	if minutes >= 60 then return string.format("%dh %02dm", minutes // 60, minutes % 60) end
	return minutes .. "m"
end

function Window:ShowHome()
	if not self.Home then return end
	if not self.Visible then self:SetVisible(true) end
	if self.Minimized then self:SetMinimized(false) end
	self:SelectTab(self.Home)
end

function Window:_buildHome(h)
	h = typeof(h) == "table" and h or {}
	local tab = setmetatable({ Window = self, Title = "Home", Sections = {}, _sides = { Left = 0, Right = 0 }, IsHome = true }, Tab)
	local page = Gui.Templates.Page:Clone()
	page.Name = "Home"
	page.Visible = false
	local top = Gui.Templates.HomeTop:Clone()
	top.Name = "Top"
	top.Parent = page
	local y = 14 + top.Size.Y.Offset + 12
	page:SetAttribute("Y", y)
	page.Left.Position, page.Right.Position = UDim2.fromOffset(14, y), UDim2.new(0.5, 6, 0, y)
	page.Parent = self.Pages
	tab.Page = page
	self:_watchCanvas(page)
	self.Home = tab

	local hero = top.Hero
	hero.Avatar.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", math.max(LocalPlayer.UserId, 1))
	hero.Greeting.Text = (h.Greeting or "Welcome back") .. ", " .. LocalPlayer.DisplayName
	hero.Sub.Text = h.SubTitle or (os.date("%A, ") .. tonumber(os.date("%d")) .. os.date(" %B"))
	if not h.SubTitle then
		task.spawn(function() -- the name of the experience, when it can be looked up
			local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
			if ok and typeof(info) == "table" and typeof(info.Name) == "string" and info.Name ~= "" and not Library.Unloaded then
				hero.Sub.Text = info.Name
			end
		end)
	end

	-- the strip of small facts under the greeting
	for _, c in top.Stats:GetChildren() do c:Destroy() end
	local stats, started = {}, os.clock()
	local function stat(title, value)
		if #stats >= 4 then return nil end
		local tile = Gui.Templates.HomeStat:Clone()
		tile.Name = title
		tile.Title.Text = title
		tile.Parent = top.Stats
		local s = { Tile = tile, Value = value }
		table.insert(stats, s)
		return s
	end
	local function keyLeft() -- seconds a remembered key still has, or nil when that does not apply
		if not keyState or not keyState.saved or keyState.hours <= 0 then return nil end
		return keyState.at + keyState.hours * 3600 - os.time()
	end
	local plan = self.HasPremium and stat("Plan", function() return self.Premium and "Premium" or "Free" end) or nil
	if keyState then
		stat("Key", function()
			if self.Premium then return "Not needed" end
			local left = keyLeft()
			if left then return left > 0 and spanText(left) .. " left" or "Expired" end
			return keyState.saved and "Never expires" or "This session"
		end)
	end
	stat("Session", function() return clockText(os.clock() - started) end)
	for _, s in (typeof(h.Stats) == "table" and h.Stats or {}) do
		if typeof(s) == "table" then stat(tostring(s.Title or "Stat"), s.Value) end
	end
	if #stats < 3 then
		stat("Executor", function()
			local ok, name = pcall(function() return env.identifyexecutor and env.identifyexecutor() end)
			return ok and typeof(name) == "string" and name or (RunService:IsStudio() and "Studio" or "Unknown")
		end)
	end
	if #stats < 3 then
		stat("Server", function()
			local n = #Players:GetPlayers()
			return n .. (n == 1 and " player" or " players")
		end)
	end
	for i, s in stats do
		local n = #stats
		s.Tile.Position = UDim2.new((i - 1) / n, (i - 1) * 12 / n, 0, 0)
		s.Tile.Size = UDim2.new(1 / n, -12 * (n - 1) / n, 1, 0)
	end

	-- what's new
	local notes = h.Changelog
	if typeof(notes) == "table" and #notes > 0 then
		local box = tab:AddSection({ Title = h.ChangelogTitle or "What's new", Side = "Left" })
		for i, note in notes do
			if typeof(note) ~= "table" then note = { Lines = { tostring(note) } } end
			local row = Gui.Templates.HomeNote:Clone()
			row.LayoutOrder = i
			row.Head.Title.Text = tostring(note.Title or "")
			row.Head.Date.Text = tostring(note.Date or "")
			row.Head.Visible = note.Title ~= nil or note.Date ~= nil
			local lines = {}
			for _, line in (typeof(note.Lines) == "table" and note.Lines or { note.Text }) do
				table.insert(lines, "–  " .. tostring(line))
			end
			row.Body.Text = table.concat(lines, "\n")
			row.Parent = box.Items
		end
	end

	-- premium: what the free version is missing, or a thank-you
	local planNote, buy
	if self.HasPremium then
		local p = self._premium
		local box = tab:AddSection({ Title = p.Title or (self.Title .. " Premium"), Side = "Right" })
		planNote = box:AddParagraph({ Title = "", Content = "" })
		for _, perk in (typeof(p.Perks) == "table" and p.Perks or {}) do
			local row = Gui.Templates.HomePerk:Clone()
			row.Title.Text = tostring(perk)
			box._order += 1
			row.LayoutOrder = box._order
			row.Parent = box.Items
		end
		buy = Gui.Templates.Button:Clone()
		buy.Name = "Buy"
		buy.Title.Text = p.Button or "Get Premium"
		box._order += 1
		buy.LayoutOrder = box._order
		setToken(buy, "Bg", "Accent")
		setToken(buy.Title, "Fg", "OnAccent")
		setToken(buy:FindFirstChildOfClass("UIStroke"), "Col", "Accent")
		buy.Parent = box.Items
		connect(buy.MouseEnter, function() tween(buy, 0.12, { BackgroundTransparency = 0.15 }) end)
		connect(buy.MouseLeave, function() tween(buy, 0.2, { BackgroundTransparency = 0 }) end)
		connect(buy.MouseButton1Click, function()
			fire(p.Callback)
			self:_copyLink(p.Url, p.Title or (self.Title .. " Premium"))
		end)
	end

	local links = h.Links
	if typeof(links) == "table" and #links > 0 then
		local box = tab:AddSection({ Title = h.LinksTitle or "Links" })
		for _, link in links do
			if typeof(link) == "table" then
				box:AddButton({ Title = tostring(link.Title or link.Url), Callback = function()
					fire(link.Callback)
					self:_copyLink(link.Url, tostring(link.Title or "Link"))
				end })
			end
		end
	end

	local function refresh(time)
		for _, s in stats do
			local v = s.Value
			if typeof(v) == "function" then
				local ok, res = pcall(v)
				v = ok and res or nil
			end
			s.Tile.Value.Text = v == nil and "–" or tostring(v)
		end
		if plan then setToken(plan.Tile.Value, "Fg", self.Premium and "Accent" or "Text", time) end
		if planNote then
			local p = self._premium
			if self.Premium then
				planNote:SetTitle("Premium is active")
				planNote:Set(p.Thanks or ("Thanks for supporting " .. self.Title .. ". You have everything on this list."))
			else
				local left = keyLeft()
				planNote:SetTitle("You are on the free version")
				planNote:Set(left and left > 0 and ("Your key runs out in " .. spanText(left) .. ". Premium never asks for one.")
					or p.Text or "Premium adds everything on this list.")
			end
			buy.Visible = not self.Premium
		end
	end
	self._homeRefresh = refresh
	refresh(0)
	task.spawn(function()
		while not Library.Unloaded do
			task.wait(1)
			if page.Visible and not Library.Unloaded then refresh(0) end
		end
	end)

	-- the ways back
	local back = {}
	local list = h.Back
	if typeof(list) == "string" then list = { list } end
	for _, name in (typeof(list) == "table" and #list > 0 and list or { "Pinned" }) do back[name] = true end
	local bar, profile = self.Card.TopBar, self.TabBar.Profile
	local profileStroke = profile:FindFirstChildOfClass("UIStroke")
	local hover = { Logo = 0, Profile = false }
	-- the profile card only exists in the sidebar layout: elsewhere the logo stands in for it
	local function logoIsHome() return back.Logo or (back.Profile and not profile.Visible) end
	self._logoIsHome = logoIsHome

	function tab:_style(time)
		local on = self.Window.Selected == self
		if self.Button then Tab._style(self, time) end
		if back.Button then setToken(bar.Home.Icon, "Img", on and "Accent" or "SubText", time) end
		if back.Logo or back.Profile then
			local lit = logoIsHome() and (on or hover.Logo > 0)
			setToken(bar.Logo.Mark, "Img", lit and "Accent" or "Text", time)
			setToken(bar.Logo.Glyph, "Fg", lit and "Accent" or "Text", time)
		end
		if back.Profile then setToken(profileStroke, "Col", (on or hover.Profile) and "Accent" or "Stroke", time) end
	end

	if back.Button then
		bar.Home.Visible = true
		self._fades.Home = fader(bar.Home)
		self._titlesInset = -356
		bar.Titles.Size = UDim2.new(1, self._titlesInset, 1, 0)
		hoverFade(bar.Home, 1, 0)
		connect(bar.Home.MouseButton1Click, function() self:ShowHome() end)
	end
	if back.Logo or back.Profile then
		for _, part in { bar.Logo, bar.Titles.Title } do
			connect(part.MouseEnter, function() hover.Logo += 1; tab:_style(0.15) end)
			connect(part.MouseLeave, function() hover.Logo = math.max(hover.Logo - 1, 0); tab:_style(0.25) end)
		end
	end
	if back.Profile then
		local hit = Instance.new("TextButton")
		hit.Name = "Hit"
		hit.Text = ""
		hit.BackgroundTransparency = 1
		hit.Size = UDim2.fromScale(1, 1)
		hit.ZIndex = 5
		hit.Parent = profile
		connect(hit.MouseEnter, function() hover.Profile = true; tab:_style(0.15) end)
		connect(hit.MouseLeave, function() hover.Profile = false; tab:_style(0.25) end)
		connect(hit.MouseButton1Click, function() self:ShowHome() end)
	end
	if back.Pinned then
		local b = Gui.Templates.TabButton:Clone()
		b.Name = "Home"
		b.Title.Text = "Home"
		b.Icon.Glyph.Text = "H"
		if Icons.set(b.Icon.Image, "home") then
			b.Icon.Image.Visible, b.Icon.Glyph.Visible = true, false
			b.Icon.BackgroundTransparency = 1
			b.Icon:FindFirstChildOfClass("UIStroke").Transparency = 1
		end
		b.LayoutOrder = -1000
		b.Parent = self.List
		local gap = Instance.new("Frame") -- a little air between it and the script's own tabs
		gap.Name = "HomeGap"
		gap.BackgroundTransparency = 1
		gap.Size = UDim2.fromOffset(2, 2)
		gap.LayoutOrder = -999
		gap.Parent = self.List
		tab.Button = b
		connect(b.MouseButton1Click, function() self:ShowHome() end)
		connect(b.MouseEnter, function() if self.Selected ~= tab then tween(b, 0.12, { BackgroundTransparency = 0.5 }) end end)
		connect(b.MouseLeave, function() if self.Selected ~= tab then tween(b, 0.2, { BackgroundTransparency = 1 }) end end)
	end

	if h.Start ~= false then self:SelectTab(tab) else tab:_style(0) end
	return tab
end

---------------------------------------------------------------------- settings tab
function Window:_buildSettings()
	local tab = self:AddTab({ Title = "Settings", Icon = "gear", Order = 9999, Select = false })
	local ui = tab:AddSection({ Title = "Interface", Side = "Left" })
	local controls = {}
	local function pick(key, title, options)
		controls[key] = ui:AddDropdown({ Title = title, Options = options, Default = Config[key], Callback = function(v)
			applySetting(key, v, true)
			saveConfig()
		end })
	end
	pick("Layout", "Layout", { "Sidebar", "Topbar", "Compact" })
	pick("Palette", "Palette", { "Midnight", "Graphite", "Abyss", "Frost" })
	pick("Accent", "Accent", { "Violet", "Azure", "Mint", "Amber", "Rose", "Ruby" })
	pick("Corners", "Corners", { "Sharp", "Soft", "Round" })
	pick("Scale", "Size", { "Small", "Default", "Large" })
	if self.HasIsland then
		-- where the script has a premium version, only premium gets this switch
		self._islandToggle = ui:AddToggle({ Title = "Island", Default = Config.Island, Callback = function(v)
			Config.Island = v
			saveConfig()
			self:_syncIsland(true)
		end })
		self._islandToggle:SetVisible(not self.HasPremium or self.Premium)
	end

	local misc = tab:AddSection({ Title = "Controls", Side = "Right" })
	misc:AddKeybind({ Title = "Show / hide menu", Default = self.ToggleKey, Changed = function(key) self.ToggleKey = key end })
	misc:AddButton({ Title = "Run setup again", Callback = function()
		self:SetVisible(false)
		task.wait(0.2)
		getWelcome().Run()
		for key, control in controls do control:Set(Config[key], true) end
		self:SetVisible(true)
	end })
	misc:AddButton({ Title = "Unload", Callback = function() Library:Unload() end })
	misc:AddDivider()
	misc:AddParagraph({ Title = NAME .. " v" .. VERSION, Content = "Layout, palette, size and box order are saved and restored the next time the interface loads. More interface options live in the island at the top of the screen." })
	self.SettingsTab = tab
end

---------------------------------------------------------------------- overlays: keybind list, watermark
local function esc(str)
	return (string.gsub(tostring(str), "[&<>\"']", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;", ['"'] = "&quot;", ["'"] = "&apos;" }))
end

function Window:_syncOverlays()
	local any = false
	for _, c in Gui.Keybinds.Items:GetChildren() do
		if c:IsA("Frame") and c.Visible then any = true; break end
	end
	local instant = not self._overlaysReady
	self._showBinds(Config.KeybindList and any, instant)
	self._showMark(Config.Watermark, instant)
end

-- One line in the on-screen keybind list. get() returns the current KeyCode, or nil to hide the line.
function Window:_bindRow(title, get)
	local row = Gui.Templates.KeybindRow:Clone()
	self._bindCount += 1
	row.LayoutOrder = self._bindCount
	row.Title.Text = title
	row.Parent = Gui.Keybinds.Items
	local api = {}
	function api.update(newTitle)
		if newTitle then row.Title.Text = newTitle end
		local key = get()
		row.Visible = key ~= nil
		row.Key.Text = keyName(key)
		self:_syncOverlays()
	end
	function api.flash()
		setToken(row.Title, "Fg", "Text")
		setToken(row.Key, "Fg", "Accent")
		setToken(row.Title, "Fg", "SubText", 0.7)
		setToken(row.Key, "Fg", "SubText", 0.7)
	end
	function api.remove()
		row:Destroy()
		self:_syncOverlays()
	end
	api.update()
	return api
end

function Window:SetWatermark(text)
	self.WatermarkText = text ~= nil and tostring(text) or nil
end

-- Shows or hides a small overlay with a short fade and pop instead of a blink.
local function popper(inst, live)
	local scale = Instance.new("UIScale")
	scale.Parent = inst
	local fade = fader(inst, live)
	local shown, turn = inst.Visible, 0
	return function(show, instant)
		if show == shown then return end
		shown = show
		turn += 1
		local mine = turn
		if instant then
			inst.Visible = show
			tween(scale, 0, { Scale = 1 })
			fade.set(1, 0)
		elseif show then
			fade.set(0, 0)
			tween(scale, 0, { Scale = 0.92 })
			inst.Visible = true
			fade.set(1, 0.2)
			tween(scale, 0.3, { Scale = 1 }, BACK)
		else
			fade.set(0, 0.14)
			tween(scale, 0.14, { Scale = 0.94 }, QUAD, IN)
			task.delay(0.15, function()
				if turn == mine and not Library.Unloaded then inst.Visible = false end
			end)
		end
	end
end

-- Lets an overlay be dragged anywhere on screen by `handle` and remembers where it was left.
-- home() is where it sits until it has been moved; the saved spot is kept as offsets from that anchor.
function Window:_movable(inst, handle, key, home)
	local from, startPos, moved
	local function clamped(pos)
		local area, size, anchor = Gui.AbsoluteSize, inst.AbsoluteSize, inst.AnchorPoint
		local x = area.X * pos.X.Scale + pos.X.Offset - size.X * anchor.X
		local y = area.Y * pos.Y.Scale + pos.Y.Offset - size.Y * anchor.Y
		local nx = math.clamp(x, 4, math.max(area.X - size.X - 4, 4))
		local ny = math.clamp(y, 4, math.max(area.Y - size.Y - 4, 4))
		return UDim2.new(pos.X.Scale, pos.X.Offset + nx - x, pos.Y.Scale, pos.Y.Offset + ny - y)
	end
	local function place()
		if from then return end -- being dragged right now
		local pos, saved = home(), Config.Pos[key]
		if typeof(saved) == "table" and tonumber(saved[1]) and tonumber(saved[2]) then
			pos = clamped(UDim2.new(pos.X.Scale, saved[1], pos.Y.Scale, saved[2]))
		end
		inst.Position = pos
	end
	handle.Active = true
	dragTrack(handle, function(pos, began, ended)
		if began then
			from, startPos, moved = pos, inst.Position, false
			return
		end
		if not from then return end
		if ended then
			from = nil
			if moved then
				Config.Pos[key] = { math.floor(inst.Position.X.Offset + 0.5), math.floor(inst.Position.Y.Offset + 0.5) }
				saveConfig()
			end
			return
		end
		local d = pos - from
		if not moved and d.Magnitude < 3 then return end
		moved = true
		inst.Position = clamped(UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y))
	end)
	connect(inst:GetPropertyChangedSignal("AbsoluteSize"), place)
	connect(Gui:GetPropertyChangedSignal("AbsoluteSize"), place)
	place()
end

function Window:_buildOverlays(o)
	-- keybind list: drag it by its header
	local binds = Gui.Keybinds
	self._showBinds = popper(binds, true)
	self:_movable(binds, binds.Header, "Keybinds", function() return UDim2.new(0, 12, 0.5, 0) end)

	-- watermark: name, user, frame rate and ping. Drag it anywhere.
	local mark = Gui.Watermark
	self._showMark = popper(mark)
	if typeof(o.Watermark) == "string" then self.WatermarkText = o.Watermark end
	self:_movable(mark, mark, "Watermark", function()
		local vp = viewport()
		return UDim2.new(1, -12, 0, (vp and vp.X < 900) and 52 or 8) -- on a narrow screen it sits under the island
	end)
	local frames, last = 0, os.clock()
	connect(RunService.RenderStepped, function()
		frames += 1
		local now = os.clock()
		if now - last < 0.5 then return end
		local fps = math.floor(frames / (now - last) + 0.5)
		frames, last = 0, now
		if not mark.Visible then return end
		local okPing, ping = pcall(function() return LocalPlayer:GetNetworkPing() end)
		local parts = {
			string.format('<font color="#%s"><b>%s</b></font>', Theme.Text:ToHex(), esc(self.Title)),
			esc(self.WatermarkText or LocalPlayer.Name),
			fps .. " fps",
		}
		if okPing and typeof(ping) == "number" then table.insert(parts, math.floor(ping * 1000 + 0.5) .. " ms") end
		mark.Label.Text = table.concat(parts, string.format('<font color="#%s">  |  </font>', Theme.Stroke:ToHex()))
	end)
	self:_syncOverlays()
	self._overlaysReady = true
end

---------------------------------------------------------------------- island
-- The pill at the top of the screen: quick interface options, the chat button and the show/hide button.
function Window:_buildIsland(o)
	local root = Gui.Island
	local bar, panel = root.Card.Bar, root.Card.Panel
	local buttons = bar.Buttons
	bar.Info.Title.Text = self.Title
	bar.Logo.Glyph.Text = string.upper(string.sub(self.Title, 1, 1))

	local function tint(btn, active)
		setToken(btn.Icon, "Img", active and "Accent" or "SubText", 0.15)
		setToken(btn.Glyph, "Fg", active and "Accent" or "SubText", 0.15)
	end
	for _, b in buttons:GetChildren() do
		if b:IsA("TextButton") then hoverFade(b, 1, 0) end
	end

	-- the options are ordinary toggles living in the island's own panel
	local section = setmetatable({ Root = panel, Items = panel.Items, Elements = {}, Title = "Interface", _order = 0 }, Section)
	section:AddToggle({ Title = "Reorder boxes", Default = Config.Reorder, Callback = function(v)
		Config.Reorder = v
		saveConfig()
		for _, tab in self.Tabs do
			for _, s in tab.Sections do s.Root.Header.Grip.Visible = v end
		end
	end })
	section:AddToggle({ Title = "Compact minimize", Default = Config.SmallMinimize, Callback = function(v)
		Config.SmallMinimize = v
		saveConfig()
		if self.Minimized then self:_applyMinimize(0.3) end
	end })
	section:AddToggle({ Title = "Keybind list", Default = Config.KeybindList, Callback = function(v)
		Config.KeybindList = v
		saveConfig()
		self:_syncOverlays()
	end })
	section:AddToggle({ Title = "Watermark", Default = Config.Watermark, Callback = function(v)
		Config.Watermark = v
		saveConfig()
		self:_syncOverlays()
	end })
	self.IslandSection = section

	-- A clipped frame cuts its children off square, so a row caught at the card's rounded bottom corners
	-- would poke out while the island drops. Instead each row stays invisible until the card's edge has
	-- passed it and fades in from there (and the other way round when it closes).
	local corner = root.Card:FindFirstChildOfClass("UICorner")
	local rows = { { inst = panel.Line, fade = fader(panel.Line), bleed = true }, { inst = panel.Eyebrow, fade = fader(panel.Eyebrow) } }
	for _, el in section.Elements do
		table.insert(rows, { inst = el.Root, fade = fader(el.Root) })
	end
	local function reveal(height)
		local top = root.AbsolutePosition.Y
		for _, row in rows do
			-- anything that runs edge to edge has to clear the whole corner before it shows
			local edge = row.inst.AbsolutePosition.Y + row.inst.AbsoluteSize.Y - top + (row.bleed and corner.CornerRadius.Offset or 0)
			local a = math.clamp((height - edge) / 12, 0, 1)
			if a ~= row.alpha then
				row.alpha = a
				row.fade.set(a, 0)
			end
		end
	end

	-- The height and the rows are moved by the same step, so a row can never be a frame ahead of the edge.
	local open, anim = false, nil
	local function setOpen(v)
		open = v
		tint(buttons.Settings, v)
		local from, to = root.Size.Y.Offset, v and (36 + 32 + panel.Items.AbsoluteSize.Y) or 36
		self:_dodgeIsland(v and (8 + to) or nil)
		local length, start = v and 0.4 or 0.3, os.clock()
		if anim then anim:Disconnect() end
		anim = RunService.RenderStepped:Connect(function()
			if Library.Unloaded then anim:Disconnect(); return end
			local a = math.min((os.clock() - start) / length, 1)
			local height = from + (to - from) * (1 - (1 - a) ^ 5)
			root.Size = UDim2.fromOffset(300, height)
			reveal(height)
			if a >= 1 then
				anim:Disconnect()
				anim = nil
			end
		end)
	end
	connect(buttons.Settings.MouseButton1Click, function() setOpen(not open) end)
	connect(buttons.Eye.MouseButton1Click, function() self:Toggle() end)
	buttons.Chat.Visible = false
	connect(buttons.Chat.MouseButton1Click, function()
		if self.Chat then self.Chat:Toggle() end
	end)
	self._syncEye = function()
		Icons.set(buttons.Eye.Icon, self.Visible and "eye-open" or "eye-none")
		tint(buttons.Eye, not self.Visible)
	end

	local clock = bar.Info.Clock
	task.spawn(function()
		while not Library.Unloaded do
			clock.Text = os.date("%H:%M")
			task.wait(1)
		end
	end)

	root.Size = UDim2.fromOffset(300, 36)
	root.Position = UDim2.new(0.5, 0, 0, -48)
	root.Visible = false
	reveal(36)
	self._islandPanel = function(v) if open ~= v then setOpen(v) end end
	self:_syncIsland(true)
end

---------------------------------------------------------------------- chat
-- Messages travel through a small server you host (see chat-server). Incognito sends no name or user id.
function Window:_buildChat(o)
	local root = Gui.Chat
	local card = root.Card
	local list, header, composer = card.List, card.Header, card.Composer
	local box, sendBtn, incogBtn = composer.Input.Box, composer.Send, composer.Incog
	local inputStroke = composer.Input:FindFirstChildOfClass("UIStroke")
	local chatButton = Gui.Island.Card.Bar.Buttons.Chat
	local chat = { Open = false, Incognito = false, Unread = 0 }
	self.Chat = chat

	local room = tostring(o.Room or "global")
	local base = typeof(o.Url) == "string" and o.Url ~= "" and (string.gsub(o.Url, "/+$", "")) or nil
	local transport = o.Transport
	local session = HttpService:GenerateGUID(false)
	local byId, mine, rows, sending = {}, {}, {}, {}
	local order, lastId = 0, 0

	local function http(method, path, body)
		local headers = { ["Content-Type"] = "application/json" }
		if o.Token then headers["x-chat-token"] = tostring(o.Token) end
		local res = env.request({ Url = base .. path, Method = method, Headers = headers, Body = body and HttpService:JSONEncode(body) or nil })
		local code = typeof(res) == "table" and tonumber(res.StatusCode) or 0
		local ok, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
		if code < 200 or code >= 300 then
			error(ok and typeof(data) == "table" and typeof(data.error) == "string" and data.error or ("server returned " .. code), 0)
		end
		return ok and data or {}
	end
	if typeof(transport) ~= "table" and base and env.request then
		transport = {
			Poll = function(after)
				return http("GET", string.format("/messages?room=%s&after=%d&wait=20&sid=%s", HttpService:UrlEncode(room), after, session))
			end,
			Send = function(message) return http("POST", "/messages", message) end,
		}
	end
	if typeof(transport) ~= "table" then transport = nil end

	local function setStatus(str, token)
		header.Status.Text = str
		setToken(header.Status, "Fg", token or "SubText", 0.15)
	end
	local function toBottom(force)
		local atEnd = list.CanvasPosition.Y >= list.AbsoluteCanvasSize.Y - list.AbsoluteWindowSize.Y - 60
		if force or atEnd then
			task.defer(function() list.CanvasPosition = Vector2.new(0, 1e6) end)
		end
	end
	local function keep(row)
		table.insert(rows, row)
		if #rows > 80 then table.remove(rows, 1):Destroy() end
	end
	local function notice(str)
		local row = Gui.Templates.ChatNotice:Clone()
		order += 1
		row.LayoutOrder = order
		row.Text = str
		row.Parent = list
		keep(row)
		toBottom(true)
	end
	local function add(message, own, pending)
		local row = Gui.Templates.ChatMessage:Clone()
		order += 1
		row.LayoutOrder = order
		local nameLabel, bodyLabel, avatar = row:FindFirstChild("Name"), row.Body, row.Avatar
		local userId = typeof(message.userId) == "number" and message.userId > 0 and math.floor(message.userId) or nil
		local anon = message.incog == true or userId == nil
		if own then
			nameLabel.Text = anon and "You  ·  incognito" or "You"
		else
			nameLabel.Text = anon and "Anonymous User" or string.sub(tostring(message.name or "Unknown"), 1, 40)
		end
		bodyLabel.Text = tostring(message.text or "")
		if anon then
			avatar.Icon.Visible = Icons.Ready
		else
			avatar.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", userId)
		end
		if own then
			avatar.AnchorPoint, avatar.Position = Vector2.new(1, 0), UDim2.new(1, 0, 0, 1)
			for _, label in { nameLabel, bodyLabel } do
				label.Position = UDim2.fromOffset(0, label.Position.Y.Offset)
				label.TextXAlignment = Enum.TextXAlignment.Right
			end
		end
		if pending then bodyLabel.TextTransparency = 0.5 end
		row.Parent = list
		keep(row)
		toBottom(own)
		return row
	end

	function chat:SetIncognito(v)
		v = v == true
		if self.Incognito == v then return end
		self.Incognito = v
		setToken(incogBtn, "Bg", v and "Accent" or "SurfaceAlt", 0.15)
		setToken(incogBtn:FindFirstChildOfClass("UIStroke"), "Col", v and "Accent" or "Stroke", 0.15)
		setToken(incogBtn.Icon, "Img", v and "OnAccent" or "SubText", 0.15)
		setToken(incogBtn.Glyph, "Fg", v and "OnAccent" or "SubText", 0.15)
		notice(v and "Incognito on: your name and avatar are hidden." or "Incognito off.")
	end

	function chat:Send(str)
		str = (string.gsub(tostring(str or ""), "^%s*(.-)%s*$", "%1"))
		if str == "" or not transport then return end
		local n = utf8.len(str)
		if not n then
			str = string.sub(str, 1, 200)
		elseif n > 200 then
			str = string.sub(str, 1, utf8.offset(str, 201) - 1)
		end
		local message = { room = room, text = str, incog = self.Incognito }
		if not self.Incognito then
			message.name = tostring(o.Name or LocalPlayer.DisplayName)
			message.userId = LocalPlayer.UserId
		end
		local row = add(message, true, true)
		local entry = { text = str, incog = self.Incognito }
		table.insert(sending, entry)
		task.spawn(function()
			local ok, res = pcall(transport.Send, message)
			local at = table.find(sending, entry)
			if at then table.remove(sending, at) end
			if not row.Parent then return end
			if ok then
				row.Body.TextTransparency = 0
				local sent = typeof(res) == "table" and typeof(res.message) == "table" and res.message or nil
				local id = sent and sent.id
				if sent and typeof(sent.text) == "string" then row.Body.Text = sent.text end -- the server may have trimmed or filtered it
				if typeof(id) == "number" then
					-- the poll delivers our own message too: skip it there, or drop the copy it already made
					if byId[id] then
						byId[id]:Destroy()
						byId[id] = nil
					elseif id > lastId then
						mine[id] = true
					end
				end
			else
				row.Body.TextTransparency = 0
				setToken(row.Body, "Fg", "Danger")
				row:FindFirstChild("Name").Text = "Not sent  ·  " .. string.sub(tostring(res), 1, 60)
			end
		end)
	end

	function chat:SetOpen(v)
		v = v == true
		if self.Open == v then return end
		self.Open = v
		local scale = root:FindFirstChild("Scale")
		if not scale then
			scale = Instance.new("UIScale")
			scale.Name = "Scale"
			scale.Parent = root
		end
		if v then
			self.Unread = 0
			chatButton.Dot.Visible = false
			root.Visible = true
			scale.Scale = 0.94
			tween(scale, 0.3, { Scale = 1 }, BACK)
			toBottom(true)
		else
			tween(scale, 0.15, { Scale = 0.95 }, QUAD, IN)
			task.delay(0.15, function()
				if not self.Open and not Library.Unloaded then root.Visible = false end
			end)
		end
		setToken(chatButton.Icon, "Img", v and "Accent" or "SubText", 0.15)
	end
	function chat:Toggle() self:SetOpen(not self.Open) end

	local function submit()
		local str = box.Text
		box.Text = ""
		chat:Send(str)
	end
	connect(sendBtn.MouseButton1Click, submit)
	connect(box.FocusLost, function(enter)
		setToken(inputStroke, "Col", "Stroke", 0.15)
		if enter then
			submit()
			task.defer(function() if chat.Open and not Library.Unloaded then box:CaptureFocus() end end)
		end
	end)
	connect(box.Focused, function() setToken(inputStroke, "Col", "Accent", 0.15) end)
	connect(incogBtn.MouseButton1Click, function() chat:SetIncognito(not chat.Incognito) end)
	connect(header.Close.MouseButton1Click, function() chat:SetOpen(false) end)
	hoverFade(header.Close, 1, 0)
	hoverFade(sendBtn, 0, 0.12)

	local from, startPos
	dragTrack(header, function(pos, began, ended)
		if began then from, startPos = pos, root.Position; return end
		if ended or not from then return end
		local d = pos - from
		root.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
	end)

	chatButton.Visible = true
	if not transport then
		setStatus("Offline", "Warning")
		notice(base and "Chat needs an executor that can make web requests." or "No chat server has been set (Chat.Url).")
		box.TextEditable = false
		box.PlaceholderText = "Chat is unavailable"
		return chat
	end

	task.spawn(function()
		local fails, greeted = 0, false
		while not Library.Unloaded do
			local ok, res = pcall(transport.Poll, lastId)
			if Library.Unloaded then break end
			if ok and typeof(res) == "table" then
				fails = 0
				local fresh = 0
				for _, message in (typeof(res.messages) == "table" and res.messages or {}) do
					if typeof(message) == "table" and typeof(message.id) == "number" and message.id > lastId then
						lastId = message.id
						local echo
						for i, entry in sending do
							-- our own message can arrive here before its send has returned
							if entry.text == message.text and entry.incog == (message.incog == true)
								and (entry.incog or message.userId == LocalPlayer.UserId) then
								echo = i
								break
							end
						end
						if mine[message.id] then
							mine[message.id] = nil
						elseif echo then
							table.remove(sending, echo)
						else
							-- anything else sent from this account (earlier, or from another session) still reads as "You"
							local own = message.incog ~= true and message.userId == LocalPlayer.UserId
							byId[message.id] = add(message, own)
							if not own then fresh += 1 end
						end
					end
				end
				if greeted and fresh > 0 and not chat.Open then
					chat.Unread += fresh
					chatButton.Dot.Visible = true
				end
				greeted = true
				local online = tonumber(res.online)
				setStatus(online and string.format("%d online  ·  #%s", online, room) or ("Connected  ·  #" .. room))
				task.wait(0.25)
			else
				fails += 1
				setStatus("Reconnecting…", "Warning")
				task.wait(math.min(2 ^ fails, 20))
			end
		end
	end)
	return chat
end

---------------------------------------------------------------------- public api
function Library:CreateWindow(o)
	o = o or {}
	assert(not Library.Window, NAME .. ": only one window can exist at a time")
	Store.Folder = o.ConfigFolder or NAME
	if o.KeybindList == false then Config.KeybindList = false end
	if o.Watermark == false then Config.Watermark = false end
	loadConfig()
	init()

	local ks = o.KeySystem
	if ks and ks.Enabled ~= false then
		if ks.Title == nil then ks.Title = o.Title end
		if not runKeySystem(ks) then
			Library:Unload()
			coroutine.yield() -- the key screen was dismissed: stop the calling script here
		end
	end
	local loader = o.Loader
	if loader == true then loader = {} end
	if typeof(loader) == "table" and loader.Enabled ~= false then
		if not runLoader(loader, o.Title) then
			Library:Unload()
			coroutine.yield() -- a loading step failed
		end
	end
	if o.Welcome ~= false and not Config.SetupDone then getWelcome().Run() end

	local root = Gui.Window
	local card = root.Card
	local top = card.TopBar
	local title = o.Title or NAME
	local premium = o.Premium
	if premium == true then premium = { Active = true } end
	if typeof(premium) ~= "table" then premium = nil end
	local self = setmetatable({
		Root = root, Card = card, TabBar = card.TabBar, List = card.TabBar.List, Pages = card.Pages, Title = title,
		SearchBox = top.Search.Box, Tabs = {}, Selected = nil, Visible = false, Minimized = false, Searching = false,
		ToggleKey = o.ToggleKey or Enum.KeyCode.RightShift, _tabOrder = 0, _bindCount = 0, _found = {},
		HasIsland = o.Island ~= false,
		HasPremium = premium ~= nil, Premium = premium ~= nil and premium.Active == true, _premium = premium or {},
	}, Window)
	Library.Window = self

	top.Titles.Title.Text = title
	top.Titles.SubTitle.Text = o.SubTitle or ""
	top.Logo.Glyph.Text = string.upper(string.sub(title, 1, 1))
	card.Active = true

	-- anchor from the top so minimising collapses upward
	root.AnchorPoint = Vector2.new(0.5, 0)
	self:_place()

	local results = Gui.Templates.Page:Clone()
	results.Name = "SearchResults"
	results.Visible = false
	results.Parent = self.Pages
	local empty = Gui.Templates.SearchEmpty:Clone()
	empty.Visible = false
	empty.Parent = results
	self.SearchPage = results
	self:_watchCanvas(results)

	local profile = card.TabBar.Profile
	profile:FindFirstChild("Name").Text = LocalPlayer.DisplayName
	profile.Sub.Text = "@" .. LocalPlayer.Name
	profile.Avatar.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", math.max(LocalPlayer.UserId, 1))

	-- pieces the minimise animation works on
	top.Titles.ClipsDescendants = true
	self._fades = { Line = fader(top.Line), Search = fader(top.Search), SubTitle = fader(top.Titles.SubTitle), Close = fader(top.Close) }
	self._corners = { card:FindFirstChildOfClass("UICorner") }
	self._shadow = {}
	for _, layer in root.Shadow:GetChildren() do
		local c = layer:FindFirstChildOfClass("UICorner")
		if c then table.insert(self._corners, c) end
		if layer:IsA("GuiObject") then table.insert(self._shadow, { layer, layer.BackgroundTransparency, layer.Size }) end
	end
	self._cardStroke = card:FindFirstChildOfClass("UIStroke")
	local plus = top.Minimize.Icon.Bar:Clone()
	plus.Name = "Plus"
	plus.Rotation = 90
	plus.BackgroundTransparency = 1
	plus.Parent = top.Minimize.Icon
	self._plus = plus
	local function pill() return self.Minimized and Config.SmallMinimize end
	connect(card.MouseEnter, function() if pill() then setToken(self._cardStroke, "Col", "Accent", 0.15) end end)
	connect(card.MouseLeave, function() if pill() then setToken(self._cardStroke, "Col", "Stroke", 0.25) end end)

	-- dragging (a plain click on the pill opens the window again)
	local dragStart, startPos, moved, wasPill, onLogo
	dragTrack(top, function(pos, began, ended)
		if began then
			dragStart, startPos, moved, wasPill = pos, root.Position, 0, pill()
			local name = top.Titles.Title
			local x0, x1 = top.Logo.AbsolutePosition.X - 6, name.AbsolutePosition.X + name.AbsoluteSize.X + 6
			onLogo = self._logoIsHome ~= nil and self._logoIsHome() and pos.X >= x0 and pos.X <= x1
			return
		end
		if not dragStart then return end
		if ended then
			dragStart = nil
			if wasPill and moved < 5 and pill() then
				self:SetMinimized(false)
			elseif onLogo and moved < 5 and not wasPill then
				self:ShowHome() -- a plain click on the logo or the title
			end
			return
		end
		local d = pos - dragStart
		moved = math.max(moved, d.Magnitude)
		self._rest, self._moved = nil, true -- it stays where it is put from here on
		tween(root, 0, { Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y) })
	end)

	hoverFade(top.Minimize, 1, 0)
	hoverFade(top.Close, 1, 0)
	connect(top.Minimize.MouseButton1Click, function() self:SetMinimized(not self.Minimized) end)
	local hinted = false
	connect(top.Close.MouseButton1Click, function()
		self:SetVisible(false)
		if not hinted then
			hinted = true
			Library:Notify({ Title = title, Content = "Hidden. Press " .. keyName(self.ToggleKey) .. " or use the eye button at the top to bring it back." })
		end
	end)
	local searchStroke = top.Search:FindFirstChildOfClass("UIStroke")
	connect(self.SearchBox.Focused, function() setToken(searchStroke, "Col", "Accent", 0.15) end)
	connect(self.SearchBox.FocusLost, function() setToken(searchStroke, "Col", "Stroke", 0.15) end)
	connect(self.SearchBox:GetPropertyChangedSignal("Text"), function() self:_search() end)
	connect(UserInputService.InputBegan, function(input, processed)
		if processed or listening then return end
		if self.ToggleKey and input.KeyCode == self.ToggleKey then self:Toggle() end
	end)

	table.insert(settingHooks, function(key, _, animate)
		if key == "Layout" then
			self:_applyLayout(animate)
		elseif key == "Scale" then
			if self.Visible then tween(root.Scale, animate and 0.3 or 0, { Scale = self:_baseScale() }) end
			if not self._moved then self:_place(animate and 0.3 or 0) end
		end
	end)
	local cam = workspace.CurrentCamera
	if cam then
		connect(cam:GetPropertyChangedSignal("ViewportSize"), function()
			if self.Visible then root.Scale.Scale = self:_baseScale() end
			if not self._moved then self:_place() end
		end)
	end

	if o.Home ~= false then self:_buildHome(o.Home) end
	self:_applyLayout(false)
	self:_buildOverlays(o)
	if o.Island ~= false then self:_buildIsland(o) end
	local chat = o.Chat
	if typeof(chat) == "table" and chat.Enabled ~= false and o.Island ~= false then self:_buildChat(chat) end
	self:_buildSettings()
	self:SetVisible(true)
	task.defer(function()
		if not self.Selected and self.Tabs[1] then self:SelectTab(self.Tabs[1]) end
	end)
	return self
end

-- Every built-in icon name (Radix Icons), for Icon = "name".
function Library:GetIcons()
	Icons.load()
	return table.clone(Icons.Names)
end

function Library:Unload()
	if Library.Unloaded then return end
	Library.Unloaded = true
	for _, c in connections do c:Disconnect() end
	table.clear(connections)
	if Gui then Gui:Destroy() end
end

return Library
