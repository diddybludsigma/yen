-- Dev-time builder helpers for the Yen design file (not shipped).
local M = {}
M.T = {
	Background = Color3.fromHex("0E0F14"),
	Surface = Color3.fromHex("15171E"),
	SurfaceAlt = Color3.fromHex("1C1F28"),
	Stroke = Color3.fromHex("272B38"),
	Text = Color3.fromHex("ECEEF4"),
	SubText = Color3.fromHex("8B90A0"),
	Accent = Color3.fromHex("7C6CFF"),
	OnAccent = Color3.fromHex("FFFFFF"),
	Danger = Color3.fromHex("F0556A"),
	Success = Color3.fromHex("3DD68C"),
	Warning = Color3.fromHex("F2B84B"),
}
local FAMILY = "rbxasset://fonts/families/GothamSSm.json"
M.F = {
	Regular = Font.new(FAMILY, Enum.FontWeight.Regular),
	Medium = Font.new(FAMILY, Enum.FontWeight.Medium),
	Bold = Font.new(FAMILY, Enum.FontWeight.Bold),
}
local TOKEN = { Bg = "BackgroundColor3", Fg = "TextColor3", Img = "ImageColor3", Col = "Color", Ph = "PlaceholderColor3", Sb = "ScrollBarImageColor3" }

function M.make(class, props, children)
	local inst = Instance.new(class)
	if inst:IsA("GuiObject") then inst.BorderSizePixel = 0 end
	for k, v in props do
		if TOKEN[k] then
			if v then
				inst[TOKEN[k]] = M.T[v]
				inst:SetAttribute(k, v)
			end
		elseif k == "Attr" then
			for a, b in v do inst:SetAttribute(a, b) end
		elseif k ~= "Parent" then
			inst[k] = v
		end
	end
	if children then for _, c in children do c.Parent = inst end end
	if props.Parent then inst.Parent = props.Parent end
	return inst
end
local make = M.make

function M.corner(r) return make("UICorner", { CornerRadius = UDim.new(0, r), Attr = { R = r } }) end
function M.round() return make("UICorner", { CornerRadius = UDim.new(1, 0) }) end
function M.stroke(token, thickness, transparency)
	return make("UIStroke", { Col = token or "Stroke", Thickness = thickness or 1, Transparency = transparency or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
function M.pad(t, r, b, l)
	r = r or t; b = b or t; l = l or r
	return make("UIPadding", { PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b), PaddingLeft = UDim.new(0, l) })
end
function M.list(dir, gap, h, v)
	return make("UIListLayout", {
		FillDirection = dir or Enum.FillDirection.Vertical, Padding = UDim.new(0, gap or 0), SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = h or Enum.HorizontalAlignment.Left, VerticalAlignment = v or Enum.VerticalAlignment.Top,
	})
end
function M.frame(props, children)
	if props.BackgroundTransparency == nil then
		props.BackgroundTransparency = (props.Bg or props.BackgroundColor3) and 0 or 1
	end
	return make("Frame", props, children)
end
function M.text(props, children)
	local base = { BackgroundTransparency = 1, FontFace = M.F.Medium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Fg = "Text", Text = "" }
	for k, v in props do base[k] = v end
	return make("TextLabel", base, children)
end
function M.button(props, children)
	local base = { AutoButtonColor = false, Text = "", FontFace = M.F.Medium, TextSize = 13 }
	for k, v in props do base[k] = v end
	if base.BackgroundTransparency == nil then
		base.BackgroundTransparency = (base.Bg or base.BackgroundColor3) and 0 or 1
	end
	return make("TextButton", base, children)
end
-- Soft drop shadow made of stacked rounded frames, so its corners always match the card in front of it.
-- r = the card's corner radius (nil for a pill). applyCorners reads R (scaled) + G (fixed grow).
function M.shadow(r, strength, spread, dy)
	local layers, step = 8, (spread or 24) / 8
	local root = M.frame({ Name = "Shadow", Size = UDim2.fromScale(1, 1), ZIndex = 0 })
	for i = 1, layers do
		local g = math.floor(i * step + 0.5)
		local alpha = (strength or 0.045) * 2 * (1 - (i - 0.5) / layers)
		local corner
		if r then
			corner = make("UICorner", { CornerRadius = UDim.new(0, r + g), Attr = { R = r, G = g } })
		else
			corner = make("UICorner", { CornerRadius = UDim.new(1, 0) })
		end
		make("Frame", {
			Name = "L" .. i, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, dy or 6), Size = UDim2.new(1, g * 2, 1, g * 2),
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1 - alpha, Parent = root,
		}, { corner })
	end
	return root
end
-- An image that the library fills from its built-in icon set at runtime (Icon = Radix icon name).
function M.icon(name, token, size, props)
	local base = {
		Name = "Icon", BackgroundTransparency = 1, Size = UDim2.fromOffset(size or 15, size or 15), Img = token or "SubText",
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Attr = { Icon = name },
	}
	for k, v in props or {} do base[k] = v end
	return make("ImageLabel", base)
end
-- The Yen mark, also filled at runtime. A letter sits behind it for when images are unavailable.
function M.logo(size, props)
	local base = { Name = "Logo", Size = UDim2.fromOffset(size, size) }
	for k, v in props or {} do base[k] = v end
	return M.frame(base, {
		M.text({ Name = "Glyph", Size = UDim2.fromScale(1, 1), Text = "Y", FontFace = M.F.Bold, TextSize = math.floor(size * 0.62), TextXAlignment = Enum.TextXAlignment.Center, Fg = "Text", Visible = false }),
		make("ImageLabel", { Name = "Mark", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Img = "Text", Attr = { Logo = true } }, {
			make("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(176, 178, 186)) }),
		}),
	})
end
local function bar(w, h, x, y, rot, token)
	return make("Frame", {
		Name = "Bar", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, x, 0.5, y), Size = UDim2.fromOffset(w, h),
		Rotation = rot, Bg = token, BackgroundTransparency = 0,
	}, { M.round() })
end
M.bar = bar
function M.cross(token, s)
	s = s or 12
	return M.frame({ Name = "Cross", Size = UDim2.fromOffset(s, s) }, { bar(s, 2, 0, 0, 45, token), bar(s, 2, 0, 0, -45, token) })
end
function M.check(token)
	return M.frame({ Name = "Check", Size = UDim2.fromOffset(12, 12) }, { bar(5, 2, -3, 1, 45, token), bar(9, 2, 2, 0, -45, token) })
end
function M.chevron(token)
	return M.frame({ Name = "Chevron", Size = UDim2.fromOffset(10, 10) }, { bar(6, 2, -2, 0, 45, token), bar(6, 2, 2, 0, -45, token) })
end
return M
