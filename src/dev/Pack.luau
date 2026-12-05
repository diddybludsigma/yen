-- Packs StarterGui.Yen + ReplicatedStorage.Yen (and its IconData) into one compact Luau file.
-- Run from the command bar:  require(game.ServerStorage.YenDev.Pack:Clone())()
-- The result is returned as .source and, when it fits in a script, written to ServerStorage.YenDev.Built.
-- Every pack rebuilds the tree from the packed text and compares it with the design (.mismatches should be empty).
local GROUPS = {
	Base = { "Name" },
	Gui = { "AnchorPoint", "Position", "Size", "BackgroundColor3", "BackgroundTransparency", "BorderSizePixel", "Visible", "ZIndex", "LayoutOrder", "ClipsDescendants", "Rotation", "AutomaticSize", "Active", "Interactable" },
	Text = { "Text", "FontFace", "TextSize", "TextColor3", "TextTransparency", "TextXAlignment", "TextYAlignment", "TextWrapped", "TextTruncate", "LineHeight", "RichText", "TextScaled", "TextStrokeTransparency", "TextStrokeColor3", "MaxVisibleGraphemes" },
	Button = { "AutoButtonColor", "Modal" },
	Box = { "PlaceholderText", "PlaceholderColor3", "ClearTextOnFocus", "MultiLine", "TextEditable", "ShowNativeInput" },
	Image = { "Image", "ImageColor3", "ImageTransparency", "ScaleType", "SliceCenter", "SliceScale", "ImageRectOffset", "ImageRectSize", "ResampleMode", "TileSize" },
	Scroll = { "CanvasSize", "CanvasPosition", "AutomaticCanvasSize", "ScrollBarThickness", "ScrollBarImageColor3", "ScrollBarImageTransparency", "ScrollingDirection", "ScrollingEnabled", "ElasticBehavior", "VerticalScrollBarInset", "HorizontalScrollBarInset", "VerticalScrollBarPosition" },
	Canvas = { "GroupTransparency", "GroupColor3" },
	Corner = { "CornerRadius" },
	Stroke = { "Color", "Thickness", "Transparency", "ApplyStrokeMode", "LineJoinMode", "Enabled" },
	Padding = { "PaddingTop", "PaddingRight", "PaddingBottom", "PaddingLeft" },
	List = { "FillDirection", "Padding", "SortOrder", "HorizontalAlignment", "VerticalAlignment", "Wraps", "HorizontalFlex", "VerticalFlex", "ItemLineAlignment" },
	Grid = { "CellSize", "CellPadding", "SortOrder", "FillDirection", "HorizontalAlignment", "VerticalAlignment", "FillDirectionMaxCells", "StartCorner" },
	Gradient = { "Color", "Transparency", "Rotation", "Offset", "Enabled" },
	Scale = { "Scale" },
	Aspect = { "AspectRatio", "AspectType", "DominantAxis" },
	SizeLimit = { "MinSize", "MaxSize" },
	TextLimit = { "MinTextSize", "MaxTextSize" },
	Flex = { "FlexMode", "GrowRatio", "ShrinkRatio", "ItemLineAlignment" },
	Screen = { "IgnoreGuiInset", "ResetOnSpawn", "ZIndexBehavior", "DisplayOrder" },
}
local CLASSES = {
	ScreenGui = { "Base", "Screen" },
	Frame = { "Base", "Gui" }, TextLabel = { "Base", "Gui", "Text" }, TextButton = { "Base", "Gui", "Text", "Button" },
	TextBox = { "Base", "Gui", "Text", "Box" }, ImageLabel = { "Base", "Gui", "Image" }, ImageButton = { "Base", "Gui", "Image", "Button" },
	ScrollingFrame = { "Base", "Gui", "Scroll" }, CanvasGroup = { "Base", "Gui", "Canvas" },
	UICorner = { "Base", "Corner" }, UIStroke = { "Base", "Stroke" }, UIPadding = { "Base", "Padding" }, UIListLayout = { "Base", "List" },
	UIGridLayout = { "Base", "Grid" }, UIGradient = { "Base", "Gradient" }, UIScale = { "Base", "Scale" },
	UIAspectRatioConstraint = { "Base", "Aspect" }, UISizeConstraint = { "Base", "SizeLimit" }, UITextSizeConstraint = { "Base", "TextLimit" },
	UIFlexItem = { "Base", "Flex" },
}
local NAME = "Yen"
-- value types the packed format can carry (anything else a design uses is reported by the self-check)
local PLAIN = { string = true, number = true, boolean = true, EnumItem = true, UDim2 = true, UDim = true, Vector2 = true, Color3 = true, Rect = true, Font = true, ColorSequence = true, NumberSequence = true }
-- read-only mirrors and layout results that always differ or never matter
local IGNORE = { AbsolutePosition = true, AbsoluteSize = true, AbsoluteRotation = true, AbsoluteCanvasSize = true, AbsoluteWindowSize = true, AbsoluteContentSize = true, AbsoluteCellSize = true, AbsoluteCellCount = true, TextBounds = true, TextFits = true, ContentText = true, IsLoaded = true, GuiState = true, CursorPosition = true, SelectionStart = true, UniqueId = true, HistoryId = true, Capabilities = true, Sandboxed = true, Archivable = true, SourceAssetId = true, DefinesCapabilities = true, LocalizationMatchIdentifier = true, LocalizationMatchedSourceText = true }

return function()
	local design = game:GetService("StarterGui"):FindFirstChild(NAME)
	local logic = game:GetService("ReplicatedStorage"):FindFirstChild(NAME)
	assert(design and logic, "Pack: StarterGui." .. NAME .. " and ReplicatedStorage." .. NAME .. " are both required")

	local classIndex, classList, propIndex, propList, fontIndex, fontList = {}, {}, {}, {}, {}, {}
	local defaults, skipped, count = {}, {}, 0
	local function index(map, list, key)
		if not map[key] then table.insert(list, key); map[key] = #list end
		return map[key]
	end
	local function num(n)
		if n == math.floor(n) then return string.format("%d", n) end
		local s = string.format("%.4f", n)
		s = string.gsub(s, "0+$", "")
		s = string.gsub(s, "^0%.", ".")
		s = string.gsub(s, "^%-0%.", "-.")
		return s
	end
	local function hex(c)
		return string.format("0x%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
	end
	local function value(v)
		local t = typeof(v)
		if t == "string" then return string.format("%q", v)
		elseif t == "number" then return num(v)
		elseif t == "boolean" then return tostring(v)
		elseif t == "EnumItem" then return tostring(v.Value)
		elseif t == "UDim2" then
			if v.X.Scale == 0 and v.Y.Scale == 0 then return "O(" .. num(v.X.Offset) .. "," .. num(v.Y.Offset) .. ")" end
			if v.X.Offset == 0 and v.Y.Offset == 0 then return "S(" .. num(v.X.Scale) .. "," .. num(v.Y.Scale) .. ")" end
			return "U(" .. num(v.X.Scale) .. "," .. num(v.X.Offset) .. "," .. num(v.Y.Scale) .. "," .. num(v.Y.Offset) .. ")"
		elseif t == "UDim" then return "D(" .. num(v.Scale) .. "," .. num(v.Offset) .. ")"
		elseif t == "Vector2" then return "V(" .. num(v.X) .. "," .. num(v.Y) .. ")"
		elseif t == "Color3" then return "C(" .. hex(v) .. ")"
		elseif t == "Rect" then return "R(" .. num(v.Min.X) .. "," .. num(v.Min.Y) .. "," .. num(v.Max.X) .. "," .. num(v.Max.Y) .. ")"
		elseif t == "Font" then
			local f = index(fontIndex, fontList, v.Family)
			return "F(" .. f .. "," .. v.Weight.Value .. (v.Style == Enum.FontStyle.Italic and ",1" or "") .. ")"
		elseif t == "ColorSequence" then
			local parts = {}
			for _, k in v.Keypoints do table.insert(parts, num(k.Time)); table.insert(parts, hex(k.Value)) end
			return "CS{" .. table.concat(parts, ",") .. "}"
		elseif t == "NumberSequence" then
			local parts = {}
			for _, k in v.Keypoints do table.insert(parts, num(k.Time)); table.insert(parts, num(k.Value)) end
			return "NS{" .. table.concat(parts, ",") .. "}"
		end
		error("Pack: cannot serialise a " .. t)
	end
	local function default(class)
		if not defaults[class] then
			local d = Instance.new(class)
			if d:IsA("GuiObject") then d.BorderSizePixel = 0 end
			defaults[class] = d
		end
		return defaults[class]
	end
	local function packed(inst)
		return CLASSES[inst.ClassName] ~= nil and not inst:GetAttribute("Sample")
	end

	local function node(inst)
		local groups = CLASSES[inst.ClassName]
		if not groups then skipped[inst.ClassName] = true; return nil end
		if inst:GetAttribute("Sample") then return nil end
		count += 1
		local base = default(inst.ClassName)
		local props = {}
		for _, g in groups do
			for _, p in GROUPS[g] do
				local ok, v = pcall(function() return inst[p] end)
				if ok and v ~= base[p] then
					table.insert(props, index(propIndex, propList, p) .. "," .. value(v))
				end
			end
		end
		local kids = {}
		for _, c in inst:GetChildren() do
			local s = node(c)
			if s then table.insert(kids, s) end
		end
		local attrs = {}
		local names = {}
		for k in inst:GetAttributes() do table.insert(names, k) end
		table.sort(names)
		for _, k in names do
			local key = string.match(k, "^[%a_][%w_]*$") and k or ("[" .. string.format("%q", k) .. "]")
			table.insert(attrs, key .. "=" .. value(inst:GetAttribute(k)))
		end
		local out = "{" .. index(classIndex, classList, inst.ClassName) .. ",{" .. table.concat(props, ",") .. "}"
		if #kids > 0 or #attrs > 0 then out ..= "," .. (#kids > 0 and ("{" .. table.concat(kids, ",") .. "}") or "false") end
		if #attrs > 0 then out ..= ",{" .. table.concat(attrs, ",") .. "}" end
		return out .. "}"
	end
	local tree = node(design)

	local function quoteList(list)
		local q = {}
		for i, s in list do q[i] = string.format("%q", s) end
		return "{" .. table.concat(q, ",") .. "}"
	end
	local embed = table.concat({
		"function()",
		"local U,D,V,R=UDim2.new,UDim.new,Vector2.new,Rect.new",
		"local function O(x,y) return UDim2.new(0,x,0,y) end",
		"local function S(x,y) return UDim2.new(x,0,y,0) end",
		"local function C(h) return Color3.fromRGB(bit32.rshift(h,16),bit32.band(bit32.rshift(h,8),255),bit32.band(h,255)) end",
		"local W={} for _,w in Enum.FontWeight:GetEnumItems() do W[w.Value]=w end",
		"local FF=" .. quoteList(fontList),
		"local function F(f,w,i) return Font.new(FF[f],W[w],i and Enum.FontStyle.Italic or Enum.FontStyle.Normal) end",
		"local function CS(t) local k={} for i=1,#t,2 do k[#k+1]=ColorSequenceKeypoint.new(t[i],C(t[i+1])) end return ColorSequence.new(k) end",
		"local function NS(t) local k={} for i=1,#t,2 do k[#k+1]=NumberSequenceKeypoint.new(t[i],t[i+1]) end return NumberSequence.new(k) end",
		"local CL=" .. quoteList(classList),
		"local PR=" .. quoteList(propList),
		"local function B(n,parent)",
		"local inst=Instance.new(CL[n[1]])",
		"if inst:IsA(\"GuiObject\") then inst.BorderSizePixel=0 end",
		"local p=n[2]",
		"for i=1,#p,2 do inst[PR[p[i]]]=p[i+1] end",
		"if n[4] then for k,v in n[4] do inst:SetAttribute(k,v) end end",
		"if n[3] then for _,c in n[3] do B(c,inst) end end",
		"inst.Parent=parent",
		"return inst",
		"end",
		"return B(" .. tree .. ")",
		"end",
	}, "\n")

	-- icon atlas and logo, inlined so the single file needs no assets
	local iconModule = logic:FindFirstChild("IconData")
	assert(iconModule, "Pack: " .. NAME .. ".IconData is missing")
	local data = require(iconModule:Clone())
	local icons = string.format("{Version=%q,Width=%d,Height=%d,Cell=%d,Cols=%d,Logo={X=%d,Y=%d,Size=%d},Names=%q,Data=%q}",
		data.Version, data.Width, data.Height, data.Cell, data.Cols, data.Logo.X, data.Logo.Y, data.Logo.Size, data.Names, data.Data)

	-- compact the logic: drop comment-only lines, indentation and blank lines
	local lines, gotEmbed, gotIcons = {}, false, false
	for line in string.gmatch(logic.Source, "[^\n]*") do
		local s = string.gsub(line, "^%s+", "")
		s = string.gsub(s, "%s+$", "")
		if string.find(s, "--@EMBED", 1, true) then
			table.insert(lines, "local EMBED = " .. embed)
			gotEmbed = true
		elseif string.find(s, "--@ICONS", 1, true) then
			table.insert(lines, "local ICONS = " .. icons)
			gotIcons = true
		elseif s ~= "" and string.sub(s, 1, 2) ~= "--" then
			table.insert(lines, s)
		end
	end
	assert(gotEmbed, "Pack: the --@EMBED marker is missing from the library source")
	assert(gotIcons, "Pack: the --@ICONS marker is missing from the library source")
	local built = "-- " .. NAME .. " interface library (single-file build). Generated from the Studio design; edit there, then re-pack.\n" .. table.concat(lines, "\n") .. "\n"

	-- self-check 1: the whole file compiles
	local compiled, compileError = loadstring(built)

	-- self-check 2: rebuild the tree from the packed text and compare it with the design, property by property
	local mismatches, seen = {}, {}
	local function note(text)
		if not seen[text] then seen[text] = true; table.insert(mismatches, text) end
	end
	local okBuild, rebuilt = pcall(function() return loadstring("return " .. embed)()() end)
	if not okBuild then
		note("rebuild failed: " .. tostring(rebuilt))
	else
		local Reflection = game:GetService("ReflectionService")
		local propsOf = {}
		local function props(class)
			if not propsOf[class] then
				local list = {}
				local ok, all = pcall(function() return Reflection:GetPropertiesOfClass(class) end)
				for _, p in (ok and all or {}) do
					if p.Serialized and not IGNORE[p.Name] then table.insert(list, p.Name) end
				end
				propsOf[class] = list
			end
			return propsOf[class]
		end
		local function same(a, b)
			if typeof(a) ~= typeof(b) then return false end
			local t = typeof(a)
			if t == "number" then return math.abs(a - b) < 1e-3 end
			if t == "Color3" then return hex(a) == hex(b) end
			if t == "UDim2" or t == "UDim" or t == "Vector2" or t == "Rect" or t == "ColorSequence" or t == "NumberSequence" then return value(a) == value(b) end
			return a == b
		end
		local function compare(a, b, path)
			if a.ClassName ~= b.ClassName then note(path .. ": class " .. a.ClassName .. " vs " .. b.ClassName); return end
			for _, p in props(a.ClassName) do
				local okA, va = pcall(function() return a[p] end)
				local okB, vb = pcall(function() return b[p] end)
				if okA and okB then
					if PLAIN[typeof(va)] then
						if not same(va, vb) then note(a.ClassName .. "." .. p .. " differs (first at " .. path .. ")") end
					elseif va ~= nil and typeof(va) ~= "Instance" and va ~= vb and tostring(va) ~= tostring(vb) then
						note(a.ClassName .. "." .. p .. " has a " .. typeof(va) .. " value the packer cannot carry (first at " .. path .. ")")
					end
				end
			end
			local attrsA, attrsB = a:GetAttributes(), b:GetAttributes()
			for k, v in attrsA do if not same(v, attrsB[k]) then note("attribute " .. k .. " differs at " .. path) end end
			for k in attrsB do if attrsA[k] == nil then note("extra attribute " .. k .. " at " .. path) end end
			local kidsA, kidsB = {}, b:GetChildren()
			for _, c in a:GetChildren() do if packed(c) then table.insert(kidsA, c) end end
			if #kidsA ~= #kidsB then note(path .. ": " .. #kidsA .. " children vs " .. #kidsB) end
			for i = 1, math.min(#kidsA, #kidsB) do compare(kidsA[i], kidsB[i], path .. "." .. kidsA[i].Name) end
		end
		compare(design, rebuilt, NAME)
		rebuilt:Destroy()
	end
	for _, d in defaults do d:Destroy() end

	-- A copy is kept in Studio for testing. Studio caps a script at 200,000 characters, so once the file
	-- outgrows that the copy carries its two big data lines in child modules instead ("split"). To run
	-- it, give ReplicatedStorage.Yen this source and clones of the children. The returned text (the file
	-- on disk) is always the real single file.
	local holder = game:GetService("ServerStorage"):FindFirstChild(NAME .. "Dev")
	local stored = false
	if holder then
		local old = holder:FindFirstChild("Built")
		if old then old:Destroy() end
		local out = Instance.new("ModuleScript")
		out.Name = "Built"
		if #built <= 199000 then
			out.Source = built
			stored = true
		else
			local function child(name, text)
				local m = Instance.new("ModuleScript")
				m.Name = name
				m.Source = "return " .. text
				m.Parent = out
			end
			local test = {}
			for _, line in lines do
				if string.sub(line, 1, 14) == "local EMBED = " then
					child("Embed", embed)
					line = "local EMBED = require(script.Embed)"
				elseif string.sub(line, 1, 14) == "local ICONS = " then
					child("Icons", icons)
					line = "local ICONS = require(script.Icons)"
				end
				table.insert(test, line)
			end
			out.Source = table.concat(test, "\n") .. "\n"
			stored = "split"
		end
		out.Parent = holder
	end
	local skippedList = {}
	for k in skipped do table.insert(skippedList, k) end
	return {
		source = built, bytes = #built, tree = #tree, icons = #icons, instances = count, logic = #logic.Source,
		skipped = skippedList, mismatches = mismatches, compiles = compiled ~= nil, compileError = compileError, stored = stored,
	}
end
