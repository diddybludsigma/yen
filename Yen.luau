-- Yen interface library (single-file build). Generated from the Studio design; edit there, then re-pack.
local NAME = "Yen"
local VERSION = "1.4.6"
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local AssetService = game:GetService("AssetService")
local LocalPlayer = Players.LocalPlayer
local EMBED = function()
local U,D,V,R=UDim2.new,UDim.new,Vector2.new,Rect.new
local function O(x,y) return UDim2.new(0,x,0,y) end
local function S(x,y) return UDim2.new(x,0,y,0) end
local function C(h) return Color3.fromRGB(bit32.rshift(h,16),bit32.band(bit32.rshift(h,8),255),bit32.band(h,255)) end
local W={} for _,w in Enum.FontWeight:GetEnumItems() do W[w.Value]=w end
local FF={"rbxasset://fonts/families/GothamSSm.json","rbxasset://fonts/families/RobotoMono.json"}
local function F(f,w,i) return Font.new(FF[f],W[w],i and Enum.FontStyle.Italic or Enum.FontStyle.Normal) end
local function CS(t) local k={} for i=1,#t,2 do k[#k+1]=ColorSequenceKeypoint.new(t[i],C(t[i+1])) end return ColorSequence.new(k) end
local function NS(t) local k={} for i=1,#t,2 do k[#k+1]=NumberSequenceKeypoint.new(t[i],t[i+1]) end return NumberSequence.new(k) end
local CL={"Frame","UICorner","UIStroke","TextButton","UIPadding","UIListLayout","TextLabel","TextBox","UIGradient","ImageLabel","UIGridLayout","UIScale","ScrollingFrame","ScreenGui"}
local PR={"Name","IgnoreGuiInset","ResetOnSpawn","ZIndexBehavior","DisplayOrder","Size","BackgroundTransparency","Visible","BackgroundColor3","AnchorPoint","Position","CornerRadius","Color","ApplyStrokeMode","ZIndex","Text","FontFace","TextSize","AutoButtonColor","Rotation","PaddingTop","PaddingRight","PaddingBottom","PaddingLeft","Padding","SortOrder","HorizontalAlignment","LayoutOrder","TextColor3","Thickness","ClipsDescendants","TextXAlignment","PlaceholderText","PlaceholderColor3","ClearTextOnFocus","ImageColor3","TextYAlignment","TextWrapped","LineHeight","FillDirection","CellSize","CellPadding","VerticalAlignment","Transparency","ImageTransparency","Active","AutomaticSize","CanvasSize","AutomaticCanvasSize","ScrollBarThickness","ScrollingDirection","TextTruncate","ScrollBarImageColor3","RichText"}
local function B(n,parent)
local inst=Instance.new(CL[n[1]])
if inst:IsA("GuiObject") then inst.BorderSizePixel=0 end
local p=n[2]
for i=1,#p,2 do inst[PR[p[i]]]=p[i+1] end
if n[4] then for k,v in n[4] do inst:SetAttribute(k,v) end end
if n[3] then for _,c in n[3] do B(c,inst) end end
inst.Parent=parent
return inst
end
return B({14,{1,"Yen",2,true,3,false,4,1,5,9999},{{1,{1,"KeySystem",6,S(1,1),7,1,8,false},{{1,{1,"Backdrop",6,S(1,1),9,C(0x000000),7,.45}},{1,{1,"Holder",10,V(.5,.5),11,S(.5,.5),6,O(400,340),7,1},{{1,{1,"Card",6,S(1,1),9,C(0x0E0F14)},{{2,{12,D(0,14)},false,{R=14}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{4,{1,"Close",10,V(1,0),11,U(1,-10,0,10),6,O(28,28),9,C(0x1C1F28),7,1,15,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{1,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1},{{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(13,2),9,C(0x8B90A0),20,45},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(13,2),9,C(0x8B90A0),20,-45},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}},{Bg="SurfaceAlt"}},{1,{1,"Body",6,S(1,1),7,1},{{5,{21,D(0,30),22,D(0,30),23,D(0,24),24,D(0,30)}},{6,{25,D(0,16),26,2,27,0}},{1,{1,"Titles",6,U(1,0,0,44),7,1,28,2},{{7,{1,"Title",6,U(1,0,0,24),7,1,16,"Yen",17,F(1,700),18,20,29,C(0xECEEF4)},false,{Fg="Text"}},{7,{1,"SubTitle",11,O(0,27),6,U(1,0,0,16),7,1,16,"Enter your key to unlock the interface",17,F(1,400),18,13,29,C(0x8B90A0)},false,{Fg="SubText"}}}},{1,{1,"Input",6,U(1,0,0,42),9,C(0x1C1F28),28,3},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Lock",10,V(0,.5),11,U(0,14,.5,0),6,O(14,16),7,1},{{1,{1,"Shackle",11,O(3,1),6,O(8,10),7,1},{{2,{12,D(0,4)},false,{R=4}},{3,{13,C(0x8B90A0),30,2,14,1},false,{Col="SubText"}}}},{1,{1,"Body",11,O(0,7),6,O(14,9),9,C(0x8B90A0),15,2},{{2,{12,D(0,3)},false,{R=3}}},{Bg="SubText"}}}},{8,{1,"Box",11,O(40,0),6,U(1,-52,1,0),7,1,31,true,16,"",17,F(1,500),18,14,29,C(0xECEEF4),32,0,33,"Paste your key here",34,C(0x8B90A0),35,false},false,{Fg="Text",Ph="SubText"}}},{Bg="SurfaceAlt"}},{1,{1,"Buttons",6,U(1,0,0,40),7,1,28,4},{{4,{1,"GetKey",6,U(.5,-5,1,0),9,C(0x1C1F28),16,"Get Key",17,F(1,500),18,14,29,C(0xECEEF4),19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}}},{Bg="SurfaceAlt",Fg="Text"}},{4,{1,"Verify",11,U(.5,5,0,0),6,U(.5,-5,1,0),9,C(0x7C6CFF),16,"Verify",17,F(1,700),18,14,29,C(0xFFFFFF),19,false},{{2,{12,D(0,9)},false,{R=9}}},{Bg="Accent",Fg="OnAccent"}}}},{7,{1,"Status",6,U(1,0,0,16),7,1,28,5,16,"No key yet? Get Key copies the link to your clipboard.",17,F(1,400),18,12,29,C(0x8B90A0)},false,{Fg="SubText"}},{1,{1,"Footer",6,U(1,0,0,18),7,1,28,7},{{4,{1,"Remember",6,U(0,190,1,0),7,1,16,"",17,F(1,500),18,13,19,false},{{1,{1,"Box",10,V(0,.5),11,S(0,.5),6,O(16,16),9,C(0x7C6CFF)},{{2,{12,D(0,5)},false,{R=5}},{1,{1,"Check",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-3,.5,1),6,O(5,2),9,C(0xFFFFFF),20,45},{{2,{12,D(1,0)}}},{Bg="OnAccent"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,1,.5,0),6,O(8,2),9,C(0xFFFFFF),20,-45},{{2,{12,D(1,0)}}},{Bg="OnAccent"}}}}},{Bg="Accent"}},{7,{1,"Label",11,O(24,0),6,U(1,-24,1,0),7,1,16,"Remember for 24 hours",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Checked=true}},{7,{1,"Version",10,V(1,0),11,S(1,0),6,U(0,120,1,0),7,1,16,"v1.0.0",17,F(1,400),18,12,29,C(0x8B90A0),32,1},false,{Fg="SubText"}}}},{1,{1,"Logo",6,O(46,46),7,1,28,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,28,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}}}}},{Bg="Background"}},{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,17)},false,{G=3,R=14}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,20)},false,{G=6,R=14}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,23)},false,{G=9,R=14}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,26)},false,{G=12,R=14}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,29)},false,{G=15,R=14}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,32)},false,{G=18,R=14}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,35)},false,{G=21,R=14}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,38)},false,{G=24,R=14}}}}}}}}}},{1,{1,"Welcome",6,S(1,1),7,1,8,false},{{1,{1,"Backdrop",6,S(1,1),9,C(0x000000),7,.45}},{1,{1,"Holder",10,V(.5,.5),11,S(.5,.5),6,O(720,440),7,1},{{1,{1,"Card",6,S(1,1),9,C(0x0E0F14)},{{2,{12,D(0,14)},false,{R=14}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Left",6,U(0,320,1,0),7,1},{{5,{21,D(0,26),22,D(0,26),23,D(0,26),24,D(0,26)}},{7,{1,"Eyebrow",6,U(1,-60,0,14),7,1,16,"STAGE 1 OF 3  ·  LAYOUT",17,F(1,700),18,10,29,C(0x7C6CFF),32,0},false,{Fg="Accent"}},{4,{1,"Skip",10,V(1,0),11,S(1,0),6,O(50,14),7,1,16,"Skip",17,F(1,400),18,12,29,C(0x8B90A0),32,1,19,false},false,{Fg="SubText"}},{7,{1,"Title",11,O(0,20),6,U(1,0,0,24),7,1,16,"Pick your layout",17,F(1,700),18,20,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Desc",11,O(0,50),6,U(1,0,0,34),7,1,16,"Choose where your tabs live. You can change this any time in Settings.",17,F(1,400),18,13,29,C(0x8B90A0),32,0,37,0,38,true,39,1.15},false,{Fg="SubText"}},{1,{1,"Steps",11,O(0,98),6,U(1,0,0,4),7,1},{{6,{40,0,25,D(0,6),26,2}},{1,{1,"Step1",6,U(.3333,-4,1,0),9,C(0x7C6CFF),28,1},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Step2",6,U(.3333,-4,1,0),9,C(0x272B38),28,2},{{2,{12,D(1,0)}}},{Bg="Stroke"}},{1,{1,"Step3",6,U(.3333,-4,1,0),9,C(0x272B38),28,3},{{2,{12,D(1,0)}}},{Bg="Stroke"}}}},{1,{1,"Stages",11,O(0,118),6,U(1,0,0,218),7,1},{{1,{1,"Stage1",6,S(1,1),7,1},{{6,{25,D(0,8),26,2}},{4,{1,"Sidebar",6,U(1,0,0,62),9,C(0x15171E),28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x7C6CFF),14,1},false,{Col="Accent"}},{1,{1,"Glyph",10,V(0,.5),11,U(0,12,.5,0),6,O(38,28),9,C(0x1C1F28)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Tabs",11,O(3,3),6,O(10,22),9,C(0x7C6CFF)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Accent"}},{1,{1,"Page",11,O(15,3),6,O(20,22),9,C(0x272B38)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Stroke"}}},{Bg="SurfaceAlt"}},{7,{1,"Title",11,O(62,14),6,U(1,-74,0,16),7,1,16,"Sidebar",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Desc",11,O(62,33),6,U(1,-74,0,14),7,1,16,"Tabs down the left side",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Bg="Surface",Caption="Tabs sit in a column on the left with full labels.",Key="Layout",Value="Sidebar"}},{4,{1,"Topbar",6,U(1,0,0,62),9,C(0x15171E),28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Glyph",10,V(0,.5),11,U(0,12,.5,0),6,O(38,28),9,C(0x1C1F28)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Tabs",11,O(3,3),6,O(32,7),9,C(0x7C6CFF)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Accent"}},{1,{1,"Page",11,O(3,12),6,O(32,13),9,C(0x272B38)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Stroke"}}},{Bg="SurfaceAlt"}},{7,{1,"Title",11,O(62,14),6,U(1,-74,0,16),7,1,16,"Top bar",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Desc",11,O(62,33),6,U(1,-74,0,14),7,1,16,"Tabs across the top",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Bg="Surface",Caption="Tabs move into a bar across the top, so pages get the full width.",Key="Layout",Value="Topbar"}},{4,{1,"Compact",6,U(1,0,0,62),9,C(0x15171E),28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Glyph",10,V(0,.5),11,U(0,12,.5,0),6,O(38,28),9,C(0x1C1F28)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Tabs",11,O(3,3),6,O(5,22),9,C(0x7C6CFF)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Accent"}},{1,{1,"Page",11,O(10,3),6,O(25,22),9,C(0x272B38)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Stroke"}}},{Bg="SurfaceAlt"}},{7,{1,"Title",11,O(62,14),6,U(1,-74,0,16),7,1,16,"Compact",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Desc",11,O(62,33),6,U(1,-74,0,14),7,1,16,"Icon rail, more room",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Bg="Surface",Caption="Tabs shrink to an icon rail so pages get the most room.",Key="Layout",Value="Compact"}}},{Desc="Choose where your tabs live. You can change this any time in Settings.",Label="Layout",Title="Pick your layout"}},{1,{1,"Stage2",6,S(1,1),7,1,8,false},{{7,{1,"PaletteLabel",6,U(1,0,0,12),7,1,16,"PALETTE",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Palettes",11,O(0,20),6,U(1,0,0,96),7,1},{{11,{41,U(.5,-4,0,44),42,O(8,8),26,2}},{4,{1,"Midnight",9,C(0x0E0F14),28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{1,"Ring",13,C(0x7C6CFF),14,1},false,{Col="Accent"}},{1,{1,"A",10,V(0,.5),11,U(0,12,.5,0),6,O(14,14),9,C(0x15171E)},{{2,{12,D(1,0)}},{3,{13,C(0x272B38),14,1}}}},{1,{1,"B",10,V(0,.5),11,U(0,22,.5,0),6,O(14,14),9,C(0x272B38)},{{2,{12,D(1,0)}}}},{1,{1,"C",10,V(0,.5),11,U(0,32,.5,0),6,O(14,14),9,C(0xECEEF4)},{{2,{12,D(1,0)}}}},{7,{1,"Title",11,O(56,0),6,U(1,-60,1,0),7,1,16,"Midnight",17,F(1,700),18,12,29,C(0xECEEF4),32,0}}},{Caption="Surfaces and text switch to the Midnight palette.",Key="Palette",Value="Midnight"}},{4,{1,"Graphite",9,C(0x121212),28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"A",10,V(0,.5),11,U(0,12,.5,0),6,O(14,14),9,C(0x1A1A1A)},{{2,{12,D(1,0)}},{3,{13,C(0x2E2E2E),14,1}}}},{1,{1,"B",10,V(0,.5),11,U(0,22,.5,0),6,O(14,14),9,C(0x2E2E2E)},{{2,{12,D(1,0)}}}},{1,{1,"C",10,V(0,.5),11,U(0,32,.5,0),6,O(14,14),9,C(0xEDEDED)},{{2,{12,D(1,0)}}}},{7,{1,"Title",11,O(56,0),6,U(1,-60,1,0),7,1,16,"Graphite",17,F(1,700),18,12,29,C(0xEDEDED),32,0}}},{Caption="Surfaces and text switch to the Graphite palette.",Key="Palette",Value="Graphite"}},{4,{1,"Abyss",9,C(0x000000),28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"A",10,V(0,.5),11,U(0,12,.5,0),6,O(14,14),9,C(0x0A0A0B)},{{2,{12,D(1,0)}},{3,{13,C(0x1E1E22),14,1}}}},{1,{1,"B",10,V(0,.5),11,U(0,22,.5,0),6,O(14,14),9,C(0x1E1E22)},{{2,{12,D(1,0)}}}},{1,{1,"C",10,V(0,.5),11,U(0,32,.5,0),6,O(14,14),9,C(0xF2F2F5)},{{2,{12,D(1,0)}}}},{7,{1,"Title",11,O(56,0),6,U(1,-60,1,0),7,1,16,"Abyss",17,F(1,700),18,12,29,C(0xF2F2F5),32,0}}},{Caption="Surfaces and text switch to the Abyss palette.",Key="Palette",Value="Abyss"}},{4,{1,"Frost",9,C(0xF5F6FA),28,4,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"A",10,V(0,.5),11,U(0,12,.5,0),6,O(14,14),9,C(0xFFFFFF)},{{2,{12,D(1,0)}},{3,{13,C(0xD9DCE6),14,1}}}},{1,{1,"B",10,V(0,.5),11,U(0,22,.5,0),6,O(14,14),9,C(0xD9DCE6)},{{2,{12,D(1,0)}}}},{1,{1,"C",10,V(0,.5),11,U(0,32,.5,0),6,O(14,14),9,C(0x14161C)},{{2,{12,D(1,0)}}}},{7,{1,"Title",11,O(56,0),6,U(1,-60,1,0),7,1,16,"Frost",17,F(1,700),18,12,29,C(0x14161C),32,0}}},{Caption="Surfaces and text switch to the Frost palette.",Key="Palette",Value="Frost"}}}},{7,{1,"AccentLabel",11,O(0,132),6,U(1,0,0,12),7,1,16,"ACCENT",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Accents",11,O(0,152),6,U(1,0,0,28),7,1},{{6,{40,0,25,D(0,10),26,2,43,0}},{4,{1,"Violet",6,O(28,28),7,1,28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0x7C6CFF),30,2,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Violet.",Key="Accent",Value="Violet"}},{4,{1,"Azure",6,O(28,28),7,1,28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0x3B9CFF),30,2,44,1,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0x3B9CFF)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Azure.",Key="Accent",Value="Azure"}},{4,{1,"Mint",6,O(28,28),7,1,28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0x2FD6A3),30,2,44,1,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0x2FD6A3)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Mint.",Key="Accent",Value="Mint"}},{4,{1,"Amber",6,O(28,28),7,1,28,4,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0xF5A524),30,2,44,1,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0xF5A524)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Amber.",Key="Accent",Value="Amber"}},{4,{1,"Rose",6,O(28,28),7,1,28,5,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0xFF5C8A),30,2,44,1,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0xFF5C8A)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Rose.",Key="Accent",Value="Rose"}},{4,{1,"Ruby",6,O(28,28),7,1,28,6,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(1,0)}},{3,{1,"Ring",13,C(0xEF4458),30,2,44,1,14,1}},{1,{1,"Fill",10,V(.5,.5),11,S(.5,.5),6,O(18,18),9,C(0xEF4458)},{{2,{12,D(1,0)}}}}},{Caption="Highlights, toggles and sliders pick up Ruby.",Key="Accent",Value="Ruby"}}}}},{Desc="Pick a palette and an accent color. The whole interface follows.",Label="Theme",Title="Set the mood"}},{1,{1,"Stage3",6,S(1,1),7,1,8,false},{{7,{1,"CornersLabel",6,U(1,0,0,12),7,1,16,"CORNERS",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Corners",11,O(0,20),6,U(1,0,0,66),7,1},{{6,{40,0,25,D(0,8),26,2}},{4,{1,"Sharp",6,U(.3333,-6,1,0),9,C(0x15171E),28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Shape",10,V(.5,0),11,U(.5,0,0,13),6,O(20,20),7,1},{{2,{12,D(0,2)}},{3,{13,C(0xECEEF4),30,2,14,1},false,{Col="Text"}}}},{7,{1,"Title",11,O(0,42),6,U(1,0,0,14),7,1,16,"Sharp",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}}},{Bg="Surface",Caption="Every corner in the interface becomes sharp.",Key="Corners",Value="Sharp"}},{4,{1,"Soft",6,U(.3333,-6,1,0),9,C(0x15171E),28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x7C6CFF),14,1},false,{Col="Accent"}},{1,{1,"Shape",10,V(.5,0),11,U(.5,0,0,13),6,O(20,20),7,1},{{2,{12,D(0,6)}},{3,{13,C(0xECEEF4),30,2,14,1},false,{Col="Text"}}}},{7,{1,"Title",11,O(0,42),6,U(1,0,0,14),7,1,16,"Soft",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}}},{Bg="Surface",Caption="Every corner in the interface becomes soft.",Key="Corners",Value="Soft"}},{4,{1,"Round",6,U(.3333,-6,1,0),9,C(0x15171E),28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Shape",10,V(.5,0),11,U(.5,0,0,13),6,O(20,20),7,1},{{2,{12,D(0,10)}},{3,{13,C(0xECEEF4),30,2,14,1},false,{Col="Text"}}}},{7,{1,"Title",11,O(0,42),6,U(1,0,0,14),7,1,16,"Round",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}}},{Bg="Surface",Caption="Every corner in the interface becomes round.",Key="Corners",Value="Round"}}}},{7,{1,"ScaleLabel",11,O(0,104),6,U(1,0,0,12),7,1,16,"SIZE",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Scales",11,O(0,124),6,U(1,0,0,44),7,1},{{6,{40,0,25,D(0,8),26,2}},{4,{1,"Small",6,U(.3333,-6,1,0),9,C(0x15171E),28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Title",11,O(0,8),6,U(1,0,0,14),7,1,16,"Small",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}},{7,{1,"Pct",11,O(0,23),6,U(1,0,0,12),7,1,16,"90%",17,F(1,400),18,10,29,C(0x8B90A0)},false,{Fg="SubText"}}},{Bg="Surface",Caption="The whole interface renders at 90% size.",Key="Scale",Value="Small"}},{4,{1,"Default",6,U(.3333,-6,1,0),9,C(0x15171E),28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x7C6CFF),14,1},false,{Col="Accent"}},{7,{1,"Title",11,O(0,8),6,U(1,0,0,14),7,1,16,"Default",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}},{7,{1,"Pct",11,O(0,23),6,U(1,0,0,12),7,1,16,"100%",17,F(1,400),18,10,29,C(0x8B90A0)},false,{Fg="SubText"}}},{Bg="Surface",Caption="The whole interface renders at 100% size.",Key="Scale",Value="Default"}},{4,{1,"Large",6,U(.3333,-6,1,0),9,C(0x15171E),28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,10)},false,{R=10}},{3,{1,"Ring",13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Title",11,O(0,8),6,U(1,0,0,14),7,1,16,"Large",17,F(1,500),18,12,29,C(0xECEEF4)},false,{Fg="Text"}},{7,{1,"Pct",11,O(0,23),6,U(1,0,0,12),7,1,16,"110%",17,F(1,400),18,10,29,C(0x8B90A0)},false,{Fg="SubText"}}},{Bg="Surface",Caption="The whole interface renders at 110% size.",Key="Scale",Value="Large"}}}}},{Desc="Choose a corner style and how large the interface should be.",Label="Feel",Title="Fine-tune the feel"}}}},{1,{1,"Footer",11,U(0,0,1,-38),6,U(1,0,0,38),7,1},{{4,{1,"Back",6,O(84,38),9,C(0x1C1F28),8,false,16,"Back",17,F(1,500),18,13,29,C(0xECEEF4),19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}}},{Bg="SurfaceAlt",Fg="Text"}},{4,{1,"Next",10,V(1,0),11,S(1,0),6,O(130,38),9,C(0x7C6CFF),16,"Continue",17,F(1,700),18,13,29,C(0xFFFFFF),19,false},{{2,{12,D(0,9)},false,{R=9}}},{Bg="Accent",Fg="OnAccent"}}}}}},{1,{1,"Divider",11,O(320,0),6,U(0,1,1,0),9,C(0x272B38)},false,{Bg="Stroke"}},{1,{1,"Right",11,O(321,0),6,U(1,-321,1,0),7,1},{{5,{21,D(0,22),22,D(0,22),23,D(0,22),24,D(0,22)}},{1,{1,"Screen",6,U(1,0,0,300),9,C(0x15171E),31,true},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Mini",10,V(.5,.5),11,U(.5,0,.5,-4),6,O(280,190),9,C(0x0E0F14)},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{12,{1,"Scale"}},{1,{1,"Top",6,U(1,0,0,22),7,1},{{1,{1,"Logo",11,O(8,7),6,O(8,8),9,C(0x7C6CFF)},{{2,{12,D(0,3)},false,{R=3}}},{Bg="Accent"}},{1,{1,"Title",11,O(22,9),6,O(40,4),9,C(0xECEEF4),7,.3},{{2,{12,D(1,0)}}},{Bg="Text"}},{1,{1,"Search",10,V(1,0),11,U(1,-34,0,6),6,O(60,10),9,C(0x1C1F28)},{{2,{12,D(1,0)}}},{Bg="SurfaceAlt"}},{1,{1,"B1",10,V(1,0),11,U(1,-20,0,8),6,O(6,6),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"B2",10,V(1,0),11,U(1,-9,0,8),6,O(6,6),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Line",11,U(0,0,1,-1),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}}}},{1,{1,"Tabs",11,O(0,22),6,O(70,168),7,1},{{1,{1,"EdgeV",10,V(1,0),11,S(1,0),6,U(0,1,1,0),9,C(0x272B38)},false,{Bg="Stroke"}},{1,{1,"EdgeH",11,U(0,0,1,-1),6,U(1,0,0,1),9,C(0x272B38),7,1},false,{Bg="Stroke"}},{1,{1,"Indicator",11,O(8,8),6,O(54,14),9,C(0x7C6CFF),7,.8},{{2,{12,D(0,4)},false,{R=4}}},{Bg="Accent"}},{1,{1,"Tab1",11,O(8,8),6,O(54,14),7,1,31,true},{{1,{1,"Icon",11,O(4,4),6,O(6,6),9,C(0x7C6CFF)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Accent"}},{1,{1,"Line",11,O(15,5),6,O(26,3),9,C(0xECEEF4),7,.15},{{2,{12,D(1,0)}}},{Bg="Text"}}}},{1,{1,"Tab2",11,O(8,28),6,O(54,14),7,1,31,true},{{1,{1,"Icon",11,O(4,4),6,O(6,6),9,C(0x8B90A0)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="SubText"}},{1,{1,"Line",11,O(15,5),6,O(20,3),9,C(0x8B90A0),7,.15},{{2,{12,D(1,0)}}},{Bg="SubText"}}}},{1,{1,"Tab3",11,O(8,48),6,O(54,14),7,1,31,true},{{1,{1,"Icon",11,O(4,4),6,O(6,6),9,C(0x8B90A0)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="SubText"}},{1,{1,"Line",11,O(15,5),6,O(30,3),9,C(0x8B90A0),7,.15},{{2,{12,D(1,0)}}},{Bg="SubText"}}}},{1,{1,"Tab4",11,O(8,68),6,O(54,14),7,1,31,true},{{1,{1,"Icon",11,O(4,4),6,O(6,6),9,C(0x8B90A0)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="SubText"}},{1,{1,"Line",11,O(15,5),6,O(22,3),9,C(0x8B90A0),7,.15},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}}},{1,{1,"Content",11,O(70,22),6,O(210,168),7,1,31,true},{{1,{1,"CardA",11,O(8,8),6,U(.5,-12,1,-16),9,C(0x15171E)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Head",11,O(8,8),6,U(.4,0,0,4),9,C(0xECEEF4),7,.25},{{2,{12,D(1,0)}}},{Bg="Text"}},{1,{1,"L1",11,O(8,25),6,U(.45,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle1",10,V(1,0),11,U(1,-8,0,22),6,O(16,9),9,C(0x7C6CFF)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(9,2),6,O(5,5),9,C(0xFFFFFF)},{{2,{12,D(1,0)}}},{Bg="OnAccent"}}},{Bg="Accent",On=true}},{1,{1,"L2",11,O(8,41),6,U(.32,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle2",10,V(1,0),11,U(1,-8,0,38),6,O(16,9),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(2,2),6,O(5,5),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}},{Bg="Stroke",On=false}},{1,{1,"L3",11,O(8,57),6,U(.5,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle3",10,V(1,0),11,U(1,-8,0,54),6,O(16,9),9,C(0x7C6CFF)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(9,2),6,O(5,5),9,C(0xFFFFFF)},{{2,{12,D(1,0)}}},{Bg="OnAccent"}}},{Bg="Accent",On=true}},{1,{1,"L4",11,O(8,76),6,U(.28,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Slider",11,O(8,86),6,U(1,-16,0,3),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.6,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="Stroke"}},{1,{1,"Button",11,O(8,100),6,U(1,-16,0,15),9,C(0x1C1F28)},{{2,{12,D(0,3)},false,{R=3}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"L",11,U(.5,-12,.5,-1),6,O(24,3),9,C(0xECEEF4),7,.3},{{2,{12,D(1,0)}}},{Bg="Text"}}},{Bg="SurfaceAlt"}}},{Bg="Surface"}},{1,{1,"CardB",11,U(.5,4,0,8),6,U(.5,-12,1,-16),9,C(0x15171E)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Head",11,O(8,8),6,U(.5,0,0,4),9,C(0xECEEF4),7,.25},{{2,{12,D(1,0)}}},{Bg="Text"}},{1,{1,"L1",11,O(8,25),6,U(.36,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle1",10,V(1,0),11,U(1,-8,0,22),6,O(16,9),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(2,2),6,O(5,5),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}},{Bg="Stroke",On=false}},{1,{1,"Dropdown",11,O(8,38),6,U(1,-16,0,15),9,C(0x1C1F28)},{{2,{12,D(0,3)},false,{R=3}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"L",11,O(6,6),6,O(30,3),9,C(0xECEEF4),7,.3},{{2,{12,D(1,0)}}},{Bg="Text"}},{1,{1,"Dot",11,U(1,-10,0,6),6,O(4,4),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}},{Bg="SurfaceAlt"}},{1,{1,"L2",11,O(8,64),6,U(.3,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Slider",11,O(8,74),6,U(1,-16,0,3),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.35,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="Stroke"}},{1,{1,"L3",11,O(8,90),6,U(.42,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle2",10,V(1,0),11,U(1,-8,0,87),6,O(16,9),9,C(0x7C6CFF)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(9,2),6,O(5,5),9,C(0xFFFFFF)},{{2,{12,D(1,0)}}},{Bg="OnAccent"}}},{Bg="Accent",On=true}},{1,{1,"L4",11,O(8,106),6,U(.34,0,0,3),9,C(0x8B90A0),7,.3},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Toggle3",10,V(1,0),11,U(1,-8,0,103),6,O(16,9),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Knob",11,O(2,2),6,O(5,5),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}},{Bg="Stroke",On=false}}},{Bg="Surface"}}}},{1,{1,"Pulse",11,O(0,22),6,O(70,168),7,1,15,5},{{2,{12,D(0,6)},false,{R=6}},{3,{13,C(0x7C6CFF),30,2,44,1,14,1},false,{Col="Accent"}}}}},{Bg="Background"}},{1,{1,"Scrubber",11,U(0,12,1,-14),6,U(1,-24,0,3),9,C(0x272B38),15,6},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.35,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="Stroke"}},{1,{1,"Cursor",11,O(150,170),6,O(18,18),7,1,15,8},{{12,{1,"Scale"}},{10,{1,"Edge1",11,O(1,0),6,S(1,1),7,1,36,C(0x000000),45,.15},false,{Icon="_cursor"}},{10,{1,"Edge2",11,O(-1,0),6,S(1,1),7,1,36,C(0x000000),45,.15},false,{Icon="_cursor"}},{10,{1,"Edge3",11,O(0,1),6,S(1,1),7,1,36,C(0x000000),45,.15},false,{Icon="_cursor"}},{10,{1,"Edge4",11,O(0,-1),6,S(1,1),7,1,36,C(0x000000),45,.15},false,{Icon="_cursor"}},{10,{1,"Edge5",11,O(1,2),6,S(1,1),7,1,36,C(0x000000),45,.6},false,{Icon="_cursor"}},{10,{1,"Fill",6,S(1,1),7,1,15,2},false,{Icon="_cursor"}},{1,{1,"Fallback",6,S(1,1),7,1,8,false,15,2},{{1,{11,O(1,1),6,O(2,10),9,C(0xFFFFFF)},{{2,{12,D(1,0)}}}},{1,{11,O(1,1),6,O(10,2),9,C(0xFFFFFF)},{{2,{12,D(1,0)}}}},{1,{11,O(0,7),6,O(15,2),9,C(0xFFFFFF),20,45},{{2,{12,D(1,0)}}}}}}}}},{Bg="Surface"}},{7,{1,"CaptionTitle",11,O(0,316),6,U(1,0,0,12),7,1,16,"WHAT'S CHANGING",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"Caption",11,O(0,334),6,U(1,0,0,36),7,1,16,"Tabs sit in a column on the left with full labels.",17,F(1,500),18,13,29,C(0xECEEF4),32,0,37,0,38,true,39,1.15},false,{Fg="Text"}}}}},{Bg="Background"}},{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,17)},false,{G=3,R=14}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,20)},false,{G=6,R=14}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,23)},false,{G=9,R=14}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,26)},false,{G=12,R=14}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,29)},false,{G=15,R=14}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,32)},false,{G=18,R=14}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,35)},false,{G=21,R=14}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,38)},false,{G=24,R=14}}}}}}}}}},{1,{1,"Window",10,V(.5,.5),11,S(.5,.5),6,O(700,460),7,1,8,false},{{12,{1,"Scale"}},{1,{1,"Card",6,S(1,1),9,C(0x0E0F14)},{{2,{12,D(0,12)},false,{R=12}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"TopBar",6,U(1,0,0,48),7,1,46,true},{{1,{1,"Titles",11,O(48,0),6,U(1,-340,1,0),7,1},{{6,{40,0,25,D(0,8),26,2,43,0}},{7,{1,"Title",6,O(0,18),7,1,28,1,47,1,16,"Yen",17,F(1,700),18,14,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"SubTitle",6,O(0,18),7,1,28,2,47,1,16,"Interface Suite",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}}},{1,{1,"Search",10,V(1,.5),11,U(1,-84,.5,0),6,O(180,30),9,C(0x1C1F28)},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Icon",10,V(0,.5),11,U(0,11,.5,0),6,O(14,14),7,1},{{1,{1,"Lens",11,O(2,2),6,O(7,7),7,1},{{2,{12,D(1,0)}},{3,{13,C(0x8B90A0),30,2,14,1},false,{Col="SubText"}}}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,5,.5,5),6,O(5,2),9,C(0x8B90A0),20,45},{{2,{12,D(1,0)}}},{Bg="SubText"}}}},{8,{1,"Box",11,O(34,0),6,U(1,-44,1,0),7,1,31,true,16,"",17,F(1,500),18,13,29,C(0xECEEF4),32,0,33,"Search",34,C(0x8B90A0),35,false},false,{Fg="Text",Ph="SubText"}}},{Bg="SurfaceAlt"}},{4,{1,"Minimize",10,V(1,.5),11,U(1,-46,.5,0),6,O(28,28),9,C(0x1C1F28),7,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{1,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1},{{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(11,2),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}},{Bg="SurfaceAlt"}},{4,{1,"Close",10,V(1,.5),11,U(1,-12,.5,0),6,O(28,28),9,C(0x1C1F28),7,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{1,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1},{{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(13,2),9,C(0x8B90A0),20,45},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(13,2),9,C(0x8B90A0),20,-45},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}},{Bg="SurfaceAlt"}},{1,{1,"Line",11,U(0,0,1,-1),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}},{1,{1,"Logo",10,V(0,.5),11,U(0,14,.5,0),6,O(24,24),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,14,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{4,{1,"Home",10,V(1,.5),11,U(1,-272,.5,0),6,O(28,28),9,C(0x1C1F28),7,1,8,false,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="home",Img="SubText"}}},{Bg="SurfaceAlt"}}}},{1,{1,"TabBar",11,O(0,48),6,U(0,164,1,-48),7,1,31,true},{{1,{1,"EdgeV",10,V(1,0),11,S(1,0),6,U(0,1,1,0),9,C(0x272B38)},false,{Bg="Stroke"}},{1,{1,"EdgeH",11,U(0,0,1,-1),6,U(1,0,0,1),9,C(0x272B38),7,1},false,{Bg="Stroke"}},{13,{1,"List",6,U(1,-1,1,-66),7,1,48,O(0,0),49,2,50,0,51,2},{{5,{21,D(0,10),22,D(0,10),23,D(0,10),24,D(0,10)}},{6,{25,D(0,4),26,2}}}},{1,{1,"Profile",10,V(0,1),11,U(0,10,1,-10),6,U(1,-21,0,46),9,C(0x15171E)},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{10,{1,"Avatar",10,V(0,.5),11,U(0,9,.5,0),6,O(28,28),9,C(0x1C1F28)},{{2,{12,D(1,0)}}},{Bg="SurfaceAlt"}},{7,{1,"Name",11,O(46,8),6,U(1,-54,0,15),7,1,16,"Player",17,F(1,700),18,12,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{7,{1,"Sub",11,O(46,24),6,U(1,-54,0,13),7,1,16,"@username",17,F(1,400),18,11,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}}},{Bg="Surface"}}}},{1,{1,"Pages",11,O(164,48),6,U(1,-164,1,-48),7,1,31,true}}},{Bg="Background"}},{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,15)},false,{G=3,R=12}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,18)},false,{G=6,R=12}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,21)},false,{G=9,R=12}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,24)},false,{G=12,R=12}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,27)},false,{G=15,R=12}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,30)},false,{G=18,R=12}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,33)},false,{G=21,R=12}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,36)},false,{G=24,R=12}}}}}}}},{1,{1,"Notifications",10,V(1,1),11,U(1,-16,1,-16),6,U(0,300,1,-32),7,1},{{6,{25,D(0,8),26,2,27,2,43,2}}}},{1,{1,"Templates",6,O(260,0),7,1,8,false},{{4,{1,"TabButton",6,U(1,0,0,34),9,C(0x1C1F28),7,1,16,"",17,F(1,500),18,13,19,false},{{2,{},false,{R=8}},{1,{1,"Bar",10,V(0,.5),11,S(0,.5),6,O(3,16),9,C(0x7C6CFF),7,1},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Icon",10,V(0,.5),11,U(0,9,.5,0),6,O(20,20),9,C(0x15171E)},{{2,{12,D(0,6)},false,{R=6}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Glyph",6,S(1,1),7,1,16,"T",17,F(1,700),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}},{10,{1,"Image",10,V(.5,.5),11,S(.5,.5),6,O(16,16),7,1,8,false,36,C(0x8B90A0)},false,{Img="SubText"}}},{Bg="Surface"}},{7,{1,"Title",11,O(38,0),6,U(1,-46,1,0),7,1,16,"Tab",17,F(1,500),18,13,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}}},{Bg="SurfaceAlt"}},{13,{1,"Page",6,S(1,1),7,1,8,false,48,O(0,0),50,3,53,C(0x272B38),51,2},{{1,{1,"Left",11,O(14,14),6,U(.5,-20,0,0),7,1,47,2},{{6,{25,D(0,12),26,2}}}},{1,{1,"Right",11,U(.5,6,0,14),6,U(.5,-20,0,0),7,1,47,2},{{6,{25,D(0,12),26,2}}}}},{Sb="Stroke"}},{1,{1,"Section",6,S(1,0),9,C(0x15171E),47,2},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{6,{26,2}},{1,{1,"Header",6,U(1,0,0,38),7,1,28,1,46,true},{{7,{1,"Title",11,O(14,0),6,U(1,-44,1,0),7,1,16,"Section",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{10,{1,"Grip",10,V(1,.5),11,U(1,-10,.5,0),6,O(15,15),7,1,8,false,36,C(0x8B90A0)},false,{Icon="drag-handle-dots-2",Img="SubText"}}}},{1,{1,"Items",6,S(1,0),7,1,28,2,47,2},{{5,{22,D(0,14),23,D(0,14),24,D(0,14)}},{6,{25,D(0,8),26,2}}}}},{Bg="Surface"}},{7,{1,"Label",6,S(1,0),7,1,47,2,17,F(1,400),18,13,29,C(0x8B90A0),32,0,37,0,38,true,39,1.15},false,{Fg="SubText"}},{1,{1,"Paragraph",6,S(1,0),7,1,47,2},{{6,{25,D(0,4),26,2}},{7,{1,"Title",6,U(1,0,0,16),7,1,28,1,16,"Paragraph",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Content",6,S(1,0),7,1,28,2,47,2,16,"Content",17,F(1,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.2},false,{Fg="SubText"}}}},{1,{1,"Divider",6,U(1,0,0,9),7,1},{{1,{1,"Line",10,V(0,.5),11,S(0,.5),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}}}},{4,{1,"Button",6,U(1,0,0,34),9,C(0x1C1F28),16,"",17,F(1,500),18,13,19,false},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Title",6,S(1,1),7,1,16,"Button",17,F(1,500),18,13,29,C(0xECEEF4)},false,{Fg="Text"}}},{Bg="SurfaceAlt"}},{4,{1,"Toggle",6,U(1,0,0,30),7,1,16,"",17,F(1,500),18,13,19,false},{{7,{1,"Title",6,U(1,-50,1,0),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{1,{1,"Switch",10,V(1,.5),11,U(1,-1,.5,0),6,O(36,20),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Knob",10,V(0,.5),11,U(0,3,.5,0),6,O(14,14),9,C(0x8B90A0)},{{2,{12,D(1,0)}}},{Bg="SubText"}}},{Bg="SurfaceAlt"}}}},{1,{1,"Slider",6,U(1,0,0,44),7,1},{{7,{1,"Title",6,U(1,-70,0,18),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{8,{1,"Value",10,V(1,0),11,S(1,0),6,O(66,18),7,1,16,"50",17,F(1,500),18,12,29,C(0x8B90A0),32,1,35,false},false,{Fg="SubText"}},{4,{1,"Hit",11,O(0,22),6,U(1,0,0,22),7,1,16,"",17,F(1,500),18,13,19,false},{{1,{1,"Track",10,V(0,.5),11,U(0,3,.5,0),6,U(1,-6,0,8),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Fill",6,S(.5,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Grip",10,V(.5,.5),11,S(.5,.5),6,O(4,16),9,C(0xECEEF4),15,2},{{2,{12,D(1,0)}},{3,{13,C(0x15171E),30,2,14,1},false,{Col="Surface"}}},{Bg="Text"}}},{Bg="SurfaceAlt"}}}}}},{1,{1,"Dropdown",6,U(1,0,0,56),7,1,31,true},{{7,{1,"Title",6,U(1,0,0,18),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{4,{1,"Box",11,O(1,24),6,U(1,-2,0,31),9,C(0x1C1F28),16,"",17,F(1,500),18,13,19,false},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Value",11,O(12,0),6,U(1,-40,1,0),7,1,16,"Select…",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{1,{1,"Chevron",10,V(1,.5),11,U(1,-12,.5,-1),6,O(10,10),7,1},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-2,.5,0),6,O(6,2),9,C(0x8B90A0),20,45},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,2,.5,0),6,O(6,2),9,C(0x8B90A0),20,-45},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}},{Bg="SurfaceAlt"}},{13,{1,"List",11,O(1,62),6,U(1,-2,0,100),9,C(0x1C1F28),48,O(0,0),49,2,50,2,53,C(0x272B38),51,2},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{21,D(0,4),22,D(0,4),23,D(0,4),24,D(0,4)}},{6,{25,D(0,2),26,2}}},{Bg="SurfaceAlt",Sb="Stroke"}}}},{4,{1,"DropdownOption",6,U(1,0,0,28),9,C(0x7C6CFF),7,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,6)},false,{R=6}},{7,{1,"Title",11,O(10,0),6,U(1,-36,1,0),7,1,16,"Option",17,F(1,500),18,13,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{1,{1,"Check",10,V(1,.5),11,U(1,-8,.5,0),6,O(12,12),7,1,8,false},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-3,.5,1),6,O(5,2),9,C(0x7C6CFF),20,45},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,1,.5,0),6,O(8,2),9,C(0x7C6CFF),20,-45},{{2,{12,D(1,0)}}},{Bg="Accent"}}}}},{Bg="Accent"}},{1,{1,"Input",6,U(1,0,0,56),7,1},{{7,{1,"Title",6,U(1,0,0,18),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{1,{1,"Box",11,O(1,24),6,U(1,-2,0,31),9,C(0x1C1F28)},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{8,{1,"Field",11,O(12,0),6,U(1,-24,1,0),7,1,31,true,16,"",17,F(1,500),18,13,29,C(0xECEEF4),32,0,33,"Type here",34,C(0x8B90A0),35,false},false,{Fg="Text",Ph="SubText"}}},{Bg="SurfaceAlt"}}}},{1,{1,"Keybind",6,U(1,0,0,30),7,1},{{7,{1,"Title",6,U(1,-90,1,0),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{4,{1,"Box",10,V(1,.5),11,U(1,-1,.5,0),6,O(0,24),9,C(0x1C1F28),47,1,16,"None",17,F(1,500),18,12,29,C(0x8B90A0),19,false},{{2,{12,D(0,6)},false,{R=6}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{22,D(0,10),24,D(0,10)}}},{Bg="SurfaceAlt",Fg="SubText"}}}},{1,{1,"ColorPicker",6,U(1,0,0,30),7,1,31,true},{{7,{1,"Title",6,U(1,-50,0,30),7,1,16,"Title",17,F(1,500),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{4,{1,"Swatch",10,V(1,0),11,U(1,-1,0,5),6,O(36,20),9,C(0x7C6CFF),16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,6)},false,{R=6}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}}}},{1,{1,"Picker",11,O(1,38),6,U(1,-2,0,152),7,1},{{4,{1,"SV",6,U(1,-26,0,112),9,C(0x1400FF),16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,6)},false,{R=6}},{1,{1,"White",6,S(1,1),9,C(0xFFFFFF)},{{2,{12,D(0,6)},false,{R=6}},{9,{44,NS{0,0,1,1}}}}},{1,{1,"Black",6,S(1,1),9,C(0x000000),15,2},{{2,{12,D(0,6)},false,{R=6}},{9,{44,NS{0,1,1,0},20,90}}}},{1,{1,"Cursor",10,V(.5,.5),11,S(.58,0),6,O(10,10),7,1,15,3},{{2,{12,D(1,0)}},{3,{13,C(0xFFFFFF),30,2,14,1}}}}}},{4,{1,"Hue",10,V(1,0),11,S(1,0),6,O(16,112),9,C(0xFFFFFF),16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,6)},false,{R=6}},{9,{13,CS{0,0xFF0000,.1667,0xFFFF00,.3333,0x00FF00,.5,0x00FFFF,.6667,0x0000FF,.8333,0xFF00FF,1,0xFF0000},20,90}},{1,{1,"Cursor",10,V(.5,.5),11,S(.5,.68),6,U(1,4,0,4),9,C(0xFFFFFF),15,2},{{2,{12,D(1,0)}},{3,{44,.5,14,1}}}}}},{1,{1,"Hex",11,O(0,121),6,U(1,0,0,30),9,C(0x1C1F28)},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Tag",11,O(12,0),6,O(30,30),7,1,16,"HEX",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{8,{1,"Field",11,O(46,0),6,U(1,-58,1,0),7,1,16,"#7C6CFF",17,F(1,500),18,13,29,C(0xECEEF4),32,0,35,false},false,{Fg="Text"}}},{Bg="SurfaceAlt"}}}}}},{1,{1,"Notification",6,S(1,0),7,1,47,2},{{1,{1,"Card",6,S(1,0),9,C(0x15171E),47,2},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Accent",10,V(0,.5),11,U(0,10,.5,0),6,U(0,3,1,-24),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Body",6,S(1,0),7,1,47,2},{{5,{21,D(0,12),22,D(0,14),23,D(0,16),24,D(0,24)}},{6,{25,D(0,4),26,2}},{7,{1,"Title",6,U(1,0,0,16),7,1,28,1,16,"Notification",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Content",6,S(1,0),7,1,28,2,47,2,16,"Something happened.",17,F(1,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.2},false,{Fg="SubText"}}}},{1,{1,"Progress",10,V(0,1),11,U(0,24,1,-7),6,U(1,-38,0,2),9,C(0x272B38)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(1,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="Stroke"}}},{Bg="Surface"}}}},{1,{1,"LoaderStep",6,U(1,0,0,22),7,1},{{1,{1,"State",10,V(0,.5),11,S(0,.5),6,O(16,16),7,1},{{1,{1,"Spin",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1,8,false},{{2,{12,D(1,0)}},{3,{13,C(0x7C6CFF),30,2,14,1},{{9,{44,NS{0,0,.55,.2,1,1}}}},{Col="Accent"}}}},{1,{1,"Wait",10,V(.5,.5),11,S(.5,.5),6,O(8,2),9,C(0x272B38)},{{2,{12,D(1,0)}}},{Bg="Stroke"}},{1,{1,"Check",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1,8,false},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-3,.5,1),6,O(5,2),9,C(0x3DD68C),20,45},{{2,{12,D(1,0)}}},{Bg="Success"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,2,.5,0),6,O(9,2),9,C(0x3DD68C),20,-45},{{2,{12,D(1,0)}}},{Bg="Success"}}}},{1,{1,"Fail",10,V(.5,.5),11,S(.5,.5),6,O(10,10),7,1,8,false},{{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(10,2),9,C(0xF0556A),20,45},{{2,{12,D(1,0)}}},{Bg="Danger"}},{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(10,2),9,C(0xF0556A),20,-45},{{2,{12,D(1,0)}}},{Bg="Danger"}}}}}},{7,{1,"Title",11,O(28,0),6,U(1,-90,1,0),7,1,16,"Step",17,F(1,500),18,13,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{7,{1,"Note",10,V(1,0),11,S(1,0),6,U(0,60,1,0),7,1,16,"",17,F(1,400),18,11,29,C(0x8B90A0),32,1},false,{Fg="SubText"}}}},{1,{1,"KeybindRow",6,U(1,0,0,22),7,1},{{7,{1,"Title",6,U(1,-62,1,0),7,1,16,"Action",17,F(1,500),18,12,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{7,{1,"Key",10,V(1,.5),11,S(1,.5),6,O(0,18),9,C(0x1C1F28),47,1,16,"RShift",17,F(1,500),18,11,29,C(0x8B90A0)},{{2,{12,D(0,5)},false,{R=5}},{5,{22,D(0,6),24,D(0,6)}}},{Bg="SurfaceAlt",Fg="SubText"}}}},{1,{1,"ChatMessage",6,S(1,0),7,1,47,2},{{10,{1,"Avatar",11,O(0,1),6,O(28,28),9,C(0x1C1F28)},{{2,{},false,{R=8}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,8,false,36,C(0x8B90A0)},false,{Icon="person",Img="SubText"}}},{Bg="SurfaceAlt"}},{7,{1,"Name",11,O(38,0),6,U(1,-38,0,14),7,1,16,"username",17,F(1,500),18,11,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{7,{1,"Body",11,O(38,16),6,U(1,-38,0,0),7,1,47,2,16,"message",17,F(1,400),18,13,29,C(0xECEEF4),32,0,37,0,38,true},false,{Fg="Text"}}}},{7,{1,"ChatNotice",6,U(1,0,0,14),7,1,16,"notice",17,F(1,400),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}},{1,{1,"ModelPreview",6,U(1,0,0,196),7,1},{{7,{1,"Title",6,U(1,0,0,18),7,1,16,"Preview",17,F(1,500),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{1,{1,"View",11,O(0,24),6,U(1,0,1,-24),9,C(0x1C1F28),31,true,46,true},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Empty",6,S(1,1),7,1,16,"No model set",17,F(1,400),18,12,29,C(0x8B90A0)},false,{Fg="SubText"}},{1,{1,"Overlay",6,S(1,1),7,1,15,3}}},{Bg="SurfaceAlt"}}}},{7,{1,"SearchEmpty",11,O(14,14),6,U(1,-28,0,80),7,1,16,"Nothing matches that search.",17,F(1,400),18,13,29,C(0x8B90A0)},false,{Fg="SubText"}},{1,{1,"HomePerk",6,U(1,0,0,18),7,1},{{7,{1,"Title",11,O(22,0),6,U(1,-22,1,0),7,1,16,"No key, ever",17,F(1,500),18,12,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{1,{1,"Check",10,V(0,.5),11,U(0,1,.5,0),6,O(12,12),7,1},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-3,.5,1),6,O(5,2),9,C(0x7C6CFF),20,45},{{2,{12,D(1,0)}}},{Bg="Accent"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,2,.5,0),6,O(9,2),9,C(0x7C6CFF),20,-45},{{2,{12,D(1,0)}}},{Bg="Accent"}}}}}},{1,{1,"HomeStat",6,U(.3333,-8,1,0),9,C(0x15171E)},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Title",11,O(14,11),6,U(1,-28,0,13),7,1,16,"Session",17,F(1,500),18,11,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"Value",11,O(14,28),6,U(1,-28,0,18),7,1,16,"00:04:12",17,F(1,700),18,15,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}}},{Bg="Surface"}},{1,{1,"HomeTop",11,O(14,14),6,U(1,-28,0,146),7,1},{{1,{1,"Hero",6,U(1,0,0,76),9,C(0x15171E)},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{10,{1,"Avatar",10,V(0,.5),11,U(0,16,.5,0),6,O(44,44),9,C(0x1C1F28)},{{2,{12,D(0,10)},false,{R=10}}},{Bg="SurfaceAlt"}},{7,{1,"Greeting",11,O(74,20),6,U(1,-90,0,18),7,1,16,"Welcome back, Player",17,F(1,700),18,15,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{7,{1,"Sub",11,O(74,42),6,U(1,-90,0,14),7,1,16,"Experience name",17,F(1,400),18,12,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}}},{Bg="Surface"}},{1,{1,"Stats",11,O(0,88),6,U(1,0,0,58),7,1}}}},{1,{1,"HomeNote",6,S(1,0),7,1,47,2},{{6,{25,D(0,4),26,2}},{1,{1,"Head",6,U(1,0,0,16),7,1,28,1},{{7,{1,"Title",6,U(1,-90,1,0),7,1,16,"Version 1.2",17,F(1,700),18,12,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{7,{1,"Date",10,V(1,0),11,S(1,0),6,U(0,90,1,0),7,1,16,"5 Dec",17,F(1,400),18,11,29,C(0x8B90A0),32,1},false,{Fg="SubText"}}}},{7,{1,"Body",6,S(1,0),7,1,28,2,47,2,16,"–  First line\
–  Second line",17,F(1,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.25},false,{Fg="SubText"}}}},{4,{1,"Info",10,V(0,.5),6,O(18,18),7,1,15,3,16,"",17,F(1,500),18,13,19,false},{{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(14,14),7,1,36,C(0x8B90A0)},false,{Icon="info-circled",Img="SubText"}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"i",17,F(1,700),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}}}},{1,{1,"ButtonRow",6,U(1,0,0,34),7,1}},{1,{1,"Popup",10,V(.5,.5),11,S(.5,.5),6,O(380,200),7,1},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,17)},false,{G=3,R=14}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,20)},false,{G=6,R=14}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,23)},false,{G=9,R=14}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,26)},false,{G=12,R=14}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,29)},false,{G=15,R=14}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,32)},false,{G=18,R=14}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,35)},false,{G=21,R=14}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,38)},false,{G=24,R=14}}}}}},{1,{1,"Card",6,S(1,0),9,C(0x0E0F14),47,2},{{2,{12,D(0,14)},false,{R=14}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{21,D(0,22),22,D(0,22),23,D(0,20),24,D(0,22)}},{6,{25,D(0,14),26,2}},{1,{1,"Head",6,U(1,0,0,22),7,1,28,1},{{10,{1,"Icon",10,V(0,.5),11,S(0,.5),6,O(20,20),7,1,36,C(0x7C6CFF)},false,{Icon="info-circled",Img="Accent"}},{7,{1,"Title",11,O(30,0),6,U(1,-30,1,0),7,1,16,"Title",17,F(1,700),18,16,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}}}},{7,{1,"Content",6,S(1,0),7,1,28,2,47,2,16,"Content",17,F(1,400),18,13,29,C(0x8B90A0),32,0,37,0,38,true,39,1.2},false,{Fg="SubText"}},{1,{1,"Input",6,U(1,0,0,36),9,C(0x1C1F28),8,false,28,3},{{2,{},false,{R=8}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{8,{1,"Field",11,O(12,0),6,U(1,-24,1,0),7,1,31,true,16,"",17,F(1,500),18,13,29,C(0xECEEF4),32,0,33,"Type here",34,C(0x8B90A0),35,false},false,{Fg="Text",Ph="SubText"}}},{Bg="SurfaceAlt"}},{4,{1,"Check",6,U(1,0,0,18),7,1,8,false,28,4,16,"",17,F(1,500),18,13,19,false},{{1,{1,"Box",10,V(0,.5),11,S(0,.5),6,O(16,16),9,C(0x1C1F28)},{{2,{12,D(0,5)},false,{R=5}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Check",10,V(.5,.5),11,S(.5,.5),6,O(12,12),7,1,8,false},{{1,{1,"Bar",10,V(.5,.5),11,U(.5,-3,.5,1),6,O(5,2),9,C(0xFFFFFF),20,45},{{2,{12,D(1,0)}}},{Bg="OnAccent"}},{1,{1,"Bar",10,V(.5,.5),11,U(.5,2,.5,0),6,O(9,2),9,C(0xFFFFFF),20,-45},{{2,{12,D(1,0)}}},{Bg="OnAccent"}}}}},{Bg="SurfaceAlt"}},{7,{1,"Label",11,O(24,0),6,U(1,-24,1,0),7,1,16,"Don't show this again",17,F(1,500),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Checked=false}},{1,{1,"Buttons",6,U(1,0,0,34),7,1,28,5}}},{Bg="Background"}}}},{1,{1,"TermsSection",6,S(1,0),7,1,47,2},{{6,{25,D(0,5),26,2}},{7,{1,"Title",6,U(1,0,0,16),7,1,28,1,16,"Section",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Text",6,S(1,0),7,1,28,2,47,2,16,"Text",17,F(1,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.25},false,{Fg="SubText"}}}},{1,{1,"HeatCell",6,O(12,12),9,C(0x1C1F28)},{{2,{12,D(0,3)},false,{R=3}}},{Bg="SurfaceAlt"}},{1,{1,"ProfileTop",11,O(14,14),6,U(1,-28,0,324),7,1},{{1,{1,"Hero",6,U(1,0,0,76),9,C(0x15171E)},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{10,{1,"Avatar",10,V(0,.5),11,U(0,16,.5,0),6,O(44,44),9,C(0x1C1F28)},{{2,{12,D(0,10)},false,{R=10}}},{Bg="SurfaceAlt"}},{7,{1,"Name",11,O(74,20),6,U(1,-90,0,18),7,1,16,"Player",17,F(1,700),18,15,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Sub",11,O(74,42),6,U(1,-90,0,14),7,1,16,"@username",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}},{Bg="Surface"}},{1,{1,"Stats",11,O(0,88),6,U(1,0,0,58),7,1}},{1,{1,"Heat",11,O(0,158),6,U(1,0,0,166),9,C(0x15171E)},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Title",11,O(14,11),6,O(66,16),7,1,16,"Activity",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Readout",11,O(80,11),6,U(1,-250,0,16),7,1,16,"",17,F(1,400),18,12,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{1,{1,"Legend",10,V(1,0),11,U(1,-14,0,13),6,O(150,12),7,1},{{6,{40,0,25,D(0,3),26,2,27,2,43,0}},{7,{1,"Less",6,O(26,12),7,1,16,"Less",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"More",6,O(28,12),7,1,28,9,16,"More",17,F(1,400),18,10,29,C(0x8B90A0),32,1},false,{Fg="SubText"}},{1,{1,"L0",6,O(10,10),9,C(0x1C1F28),28,1},{{2,{12,D(0,3)},false,{R=3}}},{Bg="SurfaceAlt"}},{1,{1,"L1",6,O(10,10),9,C(0x7C6CFF),7,.72,28,2},{{2,{12,D(0,3)},false,{R=3}}},{Bg="Accent"}},{1,{1,"L2",6,O(10,10),9,C(0x7C6CFF),7,.5,28,3},{{2,{12,D(0,3)},false,{R=3}}},{Bg="Accent"}},{1,{1,"L3",6,O(10,10),9,C(0x7C6CFF),7,.25,28,4},{{2,{12,D(0,3)},false,{R=3}}},{Bg="Accent"}},{1,{1,"L4",6,O(10,10),9,C(0x7C6CFF),28,5},{{2,{12,D(0,3)},false,{R=3}}},{Bg="Accent"}}}},{1,{1,"Days",11,O(14,38),6,O(26,102),7,1},{{7,{1,"Mon",11,O(0,15),6,O(26,12),7,1,16,"Mon",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"Wed",11,O(0,45),6,O(26,12),7,1,16,"Wed",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"Fri",11,O(0,75),6,O(26,12),7,1,16,"Fri",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}}},{1,{1,"Grid",11,O(44,38),6,U(1,-58,0,102),7,1,31,true}},{1,{1,"Months",11,O(44,144),6,U(1,-58,0,12),7,1}}},{Bg="Surface"}}}},{1,{1,"BarRow",6,U(1,0,0,30),7,1},{{7,{1,"Title",6,U(1,-96,0,16),7,1,16,"Title",17,F(1,500),18,12,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{7,{1,"Value",10,V(1,0),11,S(1,0),6,O(92,16),7,1,16,"0",17,F(1,400),18,12,29,C(0x8B90A0),32,1},false,{Fg="SubText"}},{1,{1,"Track",11,O(0,22),6,U(1,0,0,6),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.5,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="SurfaceAlt"}}}},{1,{1,"HourChart",6,U(1,0,0,74),7,1},{{1,{1,"Bars",6,U(1,0,0,56),7,1}},{1,{1,"Labels",11,O(0,62),6,U(1,0,0,12),7,1},{{7,{1,"12am",6,S(.25,1),7,1,16,"12am",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"6am",11,S(.25,0),6,S(.25,1),7,1,16,"6am",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"12pm",11,S(.5,0),6,S(.25,1),7,1,16,"12pm",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"6pm",11,S(.75,0),6,S(.25,1),7,1,16,"6pm",17,F(1,400),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}}}}},{1,{1,"HourBar",10,V(0,1),11,S(0,1),6,U(.0417,-2,.5,0),9,C(0x7C6CFF)},{{2,{12,D(0,2)},false,{R=2}}},{Bg="Accent"}}}},{1,{1,"Loader",6,S(1,1),7,1,8,false},{{1,{1,"Backdrop",6,S(1,1),9,C(0x000000),7,.45}},{1,{1,"Holder",10,V(.5,.5),11,S(.5,.5),6,O(380,236),7,1},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,17)},false,{G=3,R=14}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,20)},false,{G=6,R=14}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,23)},false,{G=9,R=14}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,26)},false,{G=12,R=14}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,29)},false,{G=15,R=14}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,32)},false,{G=18,R=14}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,35)},false,{G=21,R=14}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,38)},false,{G=24,R=14}}}}}},{1,{1,"Card",6,S(1,1),9,C(0x0E0F14),31,true},{{2,{12,D(0,14)},false,{R=14}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Steps",6,S(1,1),7,1},{{1,{1,"Logo",11,O(24,22),6,O(30,30),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,18,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{7,{1,"Title",11,O(66,21),6,U(1,-90,0,17),7,1,16,"Yen",17,F(1,700),18,15,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"SubTitle",11,O(66,40),6,U(1,-90,0,14),7,1,16,"Getting things ready",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"List",11,O(24,74),6,U(1,-48,0,0),7,1,47,2},{{6,{25,D(0,6),26,2}}}},{1,{1,"Track",10,V(0,1),11,U(0,24,1,-24),6,U(1,-48,0,4),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.5,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="SurfaceAlt"}}},{W=380}},{1,{1,"Bar",6,S(1,1),7,1,8,false},{{1,{1,"Logo",10,V(.5,0),11,U(.5,0,0,28),6,O(40,40),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,24,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{7,{1,"Title",11,O(0,80),6,U(1,0,0,18),7,1,16,"Yen",17,F(1,700),18,16,29,C(0xECEEF4)},false,{Fg="Text"}},{7,{1,"Status",11,O(0,103),6,U(1,0,0,14),7,1,16,"Loading security measures",17,F(1,400),18,12,29,C(0x8B90A0)},false,{Fg="SubText"}},{1,{1,"Track",11,O(32,138),6,U(1,-64,0,6),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.45,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="SurfaceAlt"}},{7,{1,"Count",11,O(32,154),6,U(.5,-32,0,14),7,1,16,"Step 2 of 4",17,F(1,400),18,11,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{7,{1,"Percent",10,V(1,0),11,U(1,-32,0,154),6,U(.5,-32,0,14),7,1,16,"45%",17,F(1,500),18,11,29,C(0x8B90A0),32,1},false,{Fg="SubText"}}},{H=196,W=340}},{1,{1,"Terminal",6,S(1,1),7,1,8,false},{{1,{1,"Head",6,U(1,0,0,32),7,1},{{1,{1,"Logo",10,V(0,.5),11,U(0,14,.5,0),6,O(14,14),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{7,{1,"Title",11,O(36,0),6,U(1,-50,1,0),7,1,16,"yen  ~  secure loader",17,F(2,400),18,11,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Line",10,V(0,1),11,S(0,1),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}}}},{7,{1,"Log",11,O(16,44),6,U(1,-32,1,-74),7,1,16,"[ ok ] loading security measures\
[ ok ] checking whitelist\
[ .. ] verifying key_",17,F(2,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.25,54,true},false,{Fg="SubText"}},{1,{1,"Track",10,V(0,1),11,U(0,16,1,-16),6,U(1,-32,0,3),9,C(0x1C1F28)},{{2,{12,D(1,0)}},{1,{1,"Fill",6,S(.6,1),9,C(0x7C6CFF)},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="SurfaceAlt"}}},{H=232,W=420}}},{Bg="Background"}}}}}},{1,{1,"Island",10,V(.5,0),11,U(.5,0,0,8),6,O(300,36),7,1,8,false},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,4,1,4),9,C(0x000000),7,.9344},{{2,{12,D(0,20)},false,{G=2,R=18}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,10,1,10),9,C(0x000000),7,.9431},{{2,{12,D(0,23)},false,{G=5,R=18}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,14,1,14),9,C(0x000000),7,.9519},{{2,{12,D(0,25)},false,{G=7,R=18}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,18,1,18),9,C(0x000000),7,.9606},{{2,{12,D(0,27)},false,{G=9,R=18}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,22,1,22),9,C(0x000000),7,.9694},{{2,{12,D(0,29)},false,{G=11,R=18}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,28,1,28),9,C(0x000000),7,.9781},{{2,{12,D(0,32)},false,{G=14,R=18}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,32,1,32),9,C(0x000000),7,.9869},{{2,{12,D(0,34)},false,{G=16,R=18}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,36,1,36),9,C(0x000000),7,.9956},{{2,{12,D(0,36)},false,{G=18,R=18}}}}}},{1,{1,"Card",6,S(1,1),9,C(0x0E0F14),31,true,46,true},{{2,{12,D(0,18)},false,{R=18}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Bar",6,U(1,0,0,36),7,1},{{1,{1,"Logo",10,V(0,.5),11,U(0,12,.5,0),6,O(18,18),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,11,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{1,{1,"Info",11,O(38,0),6,U(1,-140,1,0),7,1},{{6,{40,0,25,D(0,7),26,2,43,0}},{7,{1,"Title",6,O(0,16),7,1,28,1,47,1,16,"Yen",17,F(1,700),18,13,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{1,{1,"Sep",6,O(1,12),9,C(0x272B38),28,2},false,{Bg="Stroke"}},{7,{1,"Clock",6,O(0,16),7,1,28,3,47,1,16,"12:41",17,F(1,500),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}}},{1,{1,"Buttons",10,V(1,.5),11,U(1,-6,.5,0),6,O(96,26),7,1},{{6,{40,0,25,D(0,2),26,2,27,2,43,0}},{4,{1,"Chat",6,O(28,26),9,C(0x1C1F28),7,1,28,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"C",17,F(1,700),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="chat-bubble",Img="SubText"}},{1,{1,"Dot",10,V(1,0),11,U(1,-4,0,4),6,O(6,6),9,C(0x7C6CFF),8,false,15,3},{{2,{12,D(1,0)}}},{Bg="Accent"}}},{Bg="SurfaceAlt"}},{4,{1,"Settings",6,O(28,26),9,C(0x1C1F28),7,1,28,2,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"S",17,F(1,700),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="mixer-horizontal",Img="SubText"}}},{Bg="SurfaceAlt"}},{4,{1,"Eye",6,O(28,26),9,C(0x1C1F28),7,1,28,3,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"H",17,F(1,700),18,11,29,C(0x8B90A0)},false,{Fg="SubText"}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="eye-open",Img="SubText"}}},{Bg="SurfaceAlt"}}}}}},{1,{1,"Panel",11,O(0,36),6,S(1,0),7,1,47,2},{{1,{1,"Line",6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}},{7,{1,"Eyebrow",11,O(14,13),6,U(1,-28,0,12),7,1,16,"INTERFACE",17,F(1,700),18,10,29,C(0x8B90A0),32,0},false,{Fg="SubText"}},{1,{1,"Items",11,O(0,32),6,S(1,0),7,1,47,2},{{5,{22,D(0,14),23,D(0,12),24,D(0,14)}},{6,{25,D(0,4),26,2}}}}}}},{Bg="Background"}}}},{1,{1,"Watermark",10,V(1,0),11,U(1,-12,0,8),6,O(0,28),9,C(0x0E0F14),8,false,47,1},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{22,D(0,12),24,D(0,10)}},{6,{40,0,25,D(0,8),26,2,43,0}},{1,{1,"Logo",6,O(14,14),7,1,28,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{7,{1,"Label",6,O(0,16),7,1,28,2,47,1,16,"Yen  ·  Player  ·  60 fps  ·  42 ms",17,F(1,500),18,12,29,C(0x8B90A0),32,0,54,true},false,{Fg="SubText"}}},{Bg="Background"}},{1,{1,"Keybinds",10,V(0,.5),11,U(0,12,.5,0),6,O(204,0),9,C(0x0E0F14),8,false,47,2,46,true},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{6,{26,2}},{1,{1,"Header",6,U(1,0,0,30),7,1,28,1,46,true},{{10,{1,"Icon",10,V(0,.5),11,U(0,10,.5,0),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="keyboard",Img="SubText"}},{7,{1,"Title",11,O(32,0),6,U(1,-40,1,0),7,1,16,"Keybinds",17,F(1,700),18,12,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{1,{1,"Line",10,V(0,1),11,S(0,1),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}}}},{1,{1,"Items",6,S(1,0),7,1,28,2,47,2},{{5,{21,D(0,6),22,D(0,10),23,D(0,8),24,D(0,10)}},{6,{25,D(0,2),26,2}}}}},{Bg="Background"}},{1,{1,"Chat",10,V(1,.5),11,U(1,-16,.5,0),6,O(320,420),7,1,8,false},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,15)},false,{G=3,R=12}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,18)},false,{G=6,R=12}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,21)},false,{G=9,R=12}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,24)},false,{G=12,R=12}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,27)},false,{G=15,R=12}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,30)},false,{G=18,R=12}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,33)},false,{G=21,R=12}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,36)},false,{G=24,R=12}}}}}},{1,{1,"Card",6,S(1,1),9,C(0x0E0F14),31,true,46,true},{{2,{12,D(0,12)},false,{R=12}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Header",6,U(1,0,0,44),7,1,46,true},{{10,{1,"Icon",10,V(0,.5),11,U(0,14,.5,0),6,O(15,15),7,1,36,C(0x7C6CFF)},false,{Icon="chat-bubble",Img="Accent"}},{7,{1,"Title",11,O(38,0),6,U(0,40,1,0),7,1,16,"Chat",17,F(1,700),18,14,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"Status",11,O(80,1),6,U(1,-124,1,0),7,1,16,"Connecting…",17,F(1,400),18,11,29,C(0x8B90A0),32,0,52,1},false,{Fg="SubText"}},{4,{1,"Close",10,V(1,.5),11,U(1,-8,.5,0),6,O(28,28),9,C(0x1C1F28),7,1,16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,7)},false,{R=7}},{1,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(11,11),7,1},{{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(11,2),9,C(0x8B90A0),20,45},{{2,{12,D(1,0)}}},{Bg="SubText"}},{1,{1,"Bar",10,V(.5,.5),11,S(.5,.5),6,O(11,2),9,C(0x8B90A0),20,-45},{{2,{12,D(1,0)}}},{Bg="SubText"}}}}},{Bg="SurfaceAlt"}},{1,{1,"Line",10,V(0,1),11,S(0,1),6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}}}},{13,{1,"List",11,O(0,44),6,U(1,0,1,-100),7,1,48,O(0,0),49,2,50,3,53,C(0x272B38),51,2},{{5,{21,D(0,12),22,D(0,14),23,D(0,12),24,D(0,14)}},{6,{25,D(0,12),26,2}}},{Sb="Stroke"}},{1,{1,"Composer",10,V(0,1),11,S(0,1),6,U(1,0,0,56),7,1},{{1,{1,"Line",6,U(1,0,0,1),9,C(0x272B38)},false,{Bg="Stroke"}},{1,{1,"Input",10,V(0,.5),11,U(0,12,.5,0),6,U(1,-108,0,36),9,C(0x1C1F28)},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{8,{1,"Box",11,O(12,0),6,U(1,-24,1,0),7,1,31,true,16,"",17,F(1,500),18,13,29,C(0xECEEF4),32,0,33,"Type here…",34,C(0x8B90A0),35,false},false,{Fg="Text",Ph="SubText"}}},{Bg="SurfaceAlt"}},{4,{1,"Send",10,V(1,.5),11,U(1,-52,.5,0),6,O(36,36),9,C(0x7C6CFF),16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,">",17,F(1,700),18,14,29,C(0xFFFFFF)},false,{Fg="OnAccent"}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1},false,{Icon="paper-plane",Img="OnAccent"}}},{Bg="Accent"}},{4,{1,"Incog",10,V(1,.5),11,U(1,-12,.5,0),6,O(36,36),9,C(0x1C1F28),16,"",17,F(1,500),18,13,19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"?",17,F(1,700),18,14,29,C(0x8B90A0)},false,{Fg="SubText"}},{10,{1,"Icon",10,V(.5,.5),11,S(.5,.5),6,O(15,15),7,1,36,C(0x8B90A0)},false,{Icon="eye-none",Img="SubText"}}},{Bg="SurfaceAlt"}}}}},{Bg="Background"}}}},{1,{1,"Hint",6,O(250,60),7,1,8,false},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,4,1,4),9,C(0x000000),7,.9344},{{2,{12,D(0,12)},false,{G=2,R=10}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,8,1,8),9,C(0x000000),7,.9431},{{2,{12,D(0,14)},false,{G=4,R=10}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,10,1,10),9,C(0x000000),7,.9519},{{2,{12,D(0,15)},false,{G=5,R=10}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,14,1,14),9,C(0x000000),7,.9606},{{2,{12,D(0,17)},false,{G=7,R=10}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,18,1,18),9,C(0x000000),7,.9694},{{2,{12,D(0,19)},false,{G=9,R=10}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,22,1,22),9,C(0x000000),7,.9781},{{2,{12,D(0,21)},false,{G=11,R=10}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,24,1,24),9,C(0x000000),7,.9869},{{2,{12,D(0,22)},false,{G=12,R=10}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,4),6,U(1,28,1,28),9,C(0x000000),7,.9956},{{2,{12,D(0,24)},false,{G=14,R=10}}}}}},{1,{1,"Card",6,S(1,0),9,C(0x0E0F14),47,2},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{21,D(0,10),22,D(0,12),23,D(0,12),24,D(0,12)}},{6,{25,D(0,4),26,2}},{7,{1,"Title",6,U(1,0,0,16),7,1,28,1,16,"",17,F(1,700),18,13,29,C(0xECEEF4),32,0,52,1},false,{Fg="Text"}},{7,{1,"Content",6,S(1,0),7,1,28,2,47,2,16,"",17,F(1,400),18,12,29,C(0x8B90A0),32,0,37,0,38,true,39,1.15},false,{Fg="SubText"}}},{Bg="Background"}}}},{1,{1,"Popup",6,S(1,1),7,1,8,false},{{1,{1,"Backdrop",6,S(1,1),9,C(0x000000),7,.45}}}},{1,{1,"Terms",6,S(1,1),7,1,8,false},{{1,{1,"Backdrop",6,S(1,1),9,C(0x000000),7,.45}},{1,{1,"Holder",10,V(.5,.5),11,S(.5,.5),6,O(460,520),7,1},{{1,{1,"Shadow",6,S(1,1),7,1,15,0},{{1,{1,"L1",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,6,1,6),9,C(0x000000),7,.9156},{{2,{12,D(0,17)},false,{G=3,R=14}}}},{1,{1,"L2",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,12,1,12),9,C(0x000000),7,.9269},{{2,{12,D(0,20)},false,{G=6,R=14}}}},{1,{1,"L3",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,18,1,18),9,C(0x000000),7,.9381},{{2,{12,D(0,23)},false,{G=9,R=14}}}},{1,{1,"L4",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,24,1,24),9,C(0x000000),7,.9494},{{2,{12,D(0,26)},false,{G=12,R=14}}}},{1,{1,"L5",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,30,1,30),9,C(0x000000),7,.9606},{{2,{12,D(0,29)},false,{G=15,R=14}}}},{1,{1,"L6",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,36,1,36),9,C(0x000000),7,.9719},{{2,{12,D(0,32)},false,{G=18,R=14}}}},{1,{1,"L7",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,42,1,42),9,C(0x000000),7,.9831},{{2,{12,D(0,35)},false,{G=21,R=14}}}},{1,{1,"L8",10,V(.5,.5),11,U(.5,0,.5,6),6,U(1,48,1,48),9,C(0x000000),7,.9944},{{2,{12,D(0,38)},false,{G=24,R=14}}}}}},{1,{1,"Card",6,S(1,1),9,C(0x0E0F14)},{{2,{12,D(0,14)},false,{R=14}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{1,{1,"Head",11,O(28,26),6,U(1,-56,0,42),7,1},{{1,{1,"Logo",10,V(0,.5),11,S(0,.5),6,O(38,38),7,1},{{7,{1,"Glyph",6,S(1,1),7,1,8,false,16,"Y",17,F(1,700),18,23,29,C(0xECEEF4)},false,{Fg="Text"}},{10,{1,"Mark",6,S(1,1),7,1,36,C(0xECEEF4)},{{9,{13,CS{0,0xFFFFFF,1,0xB0B2BA},20,90}}},{Img="Text",Logo=true}}}},{7,{1,"Title",11,O(52,2),6,U(1,-52,0,20),7,1,16,"Terms of Service",17,F(1,700),18,17,29,C(0xECEEF4),32,0},false,{Fg="Text"}},{7,{1,"SubTitle",11,O(52,24),6,U(1,-52,0,16),7,1,16,"Read this before you continue",17,F(1,400),18,12,29,C(0x8B90A0),32,0},false,{Fg="SubText"}}}},{13,{1,"Body",11,O(28,84),6,U(1,-56,1,-160),9,C(0x15171E),48,O(0,0),49,2,50,3,53,C(0x272B38),51,2},{{2,{12,D(0,10)},false,{R=10}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}},{5,{21,D(0,14),22,D(0,16),23,D(0,14),24,D(0,16)}},{6,{25,D(0,14),26,2}}},{Bg="Surface",Sb="Stroke"}},{1,{1,"Footer",10,V(0,1),11,U(0,28,1,-24),6,U(1,-56,0,38),7,1},{{7,{1,"Note",6,U(1,-244,1,0),7,1,16,"Scroll to the end to accept",17,F(1,400),18,12,29,C(0x8B90A0),32,0,38,true},false,{Fg="SubText"}},{4,{1,"Decline",10,V(1,0),11,U(1,-128,0,0),6,U(0,108,1,0),9,C(0x1C1F28),16,"Decline",17,F(1,500),18,14,29,C(0xECEEF4),19,false},{{2,{12,D(0,9)},false,{R=9}},{3,{13,C(0x272B38),14,1},false,{Col="Stroke"}}},{Bg="SurfaceAlt",Fg="Text"}},{4,{1,"Accept",10,V(1,0),11,S(1,0),6,U(0,118,1,0),9,C(0x7C6CFF),16,"Accept",17,F(1,700),18,14,29,C(0xFFFFFF),19,false},{{2,{12,D(0,9)},false,{R=9}}},{Bg="Accent",Fg="OnAccent"}}}}},{Bg="Background"}}}}}}}})
end
local ICONS = {Version="d20041cd",Width=640,Height=672,Cell=32,Cols=20,Logo={X=0,Y=544,Size=128},Names="accessibility,activity-log,align-baseline,align-bottom,align-center-horizontally,align-center-vertically,align-left,align-right,align-top,all-sides,angle,archive,arrow-bottom-left,arrow-bottom-right,arrow-down,arrow-left,arrow-right,arrow-top-left,arrow-top-right,arrow-up,aspect-ratio,avatar,backpack,badge,bar-chart,bell,blending-mode,bookmark,bookmark-filled,border-all,border-bottom,border-dashed,border-dotted,border-left,border-none,border-right,border-solid,border-split,border-style,border-top,border-width,box,box-model,button,calendar,camera,card-stack,card-stack-minus,card-stack-plus,caret-down,caret-left,caret-right,caret-sort,caret-up,chat-bubble,check,check-circled,checkbox,chevron-down,chevron-left,chevron-right,chevron-up,circle,circle-backslash,clipboard,clipboard-copy,clock,code,codesandbox-logo,color-wheel,column-spacing,columns,commit,component-1,component-2,component-boolean,component-instance,component-none,component-placeholder,container,cookie,copy,corner-bottom-left,corner-bottom-right,corner-top-left,corner-top-right,corners,countdown-timer,counter-clockwise-clock,crop,cross-1,cross-2,cross-circled,crosshair-1,crosshair-2,crumpled-paper,cube,cursor-arrow,cursor-text,dash,dashboard,database,desktop,dimensions,disc,discord-logo,divider-horizontal,divider-vertical,dot,dot-filled,dots-horizontal,dots-vertical,double-arrow-down,double-arrow-left,double-arrow-right,double-arrow-up,download,drag-handle-dots-1,drag-handle-dots-2,drag-handle-horizontal,drag-handle-vertical,drawing-pin,drawing-pin-filled,dropdown-menu,enter,enter-full-screen,envelope-closed,envelope-open,eraser,exclamation-circled,exclamation-mark,exclamation-triangle,exit,exit-full-screen,external-link,eye-closed,eye-none,eye-open,face,figma-logo,file,file-minus,file-plus,file-text,filter,font-bold,font-family,font-italic,font-roman,font-size,font-style,frame,framer-logo,gear,github-logo,globe,globe-2,grid,group,half-1,half-2,hamburger-menu,hand,heading,heart,heart-filled,height,hobby-knife,home,iconjar-logo,id-card,image,info-circled,input,instagram-logo,keyboard,lap-timer,laptop,layers,layout,letter-case-capitalize,letter-case-lowercase,letter-case-toggle,letter-case-uppercase,letter-spacing,lightning-bolt,line-height,link-1,link-2,link-break-1,link-break-2,link-none-1,link-none-2,linkedin-logo,list-bullet,lock-closed,lock-open-1,lock-open-2,loop,magic-wand,magnifying-glass,margin,mask-off,mask-on,minimize,minus,minus-circled,mix,mixer-horizontal,mixer-vertical,mobile,modulz-logo,moon,move,notion-logo,opacity,open-in-new-window,overline,padding,panel-bottom,panel-bottom-minimized,panel-left,panel-left-minimized,panel-right,panel-right-minimized,paper-plane,pause,pencil-1,pencil-2,people,person,pie-chart,pilcrow,pin-bottom,pin-left,pin-right,pin-top,play,plus,plus-circled,question-mark,question-mark-circled,quote,radiobutton,reader,reload,reset,resume,rocket,rotate-counter-clockwise,row-spacing,rows,ruler-horizontal,ruler-square,scissors,section,server,sewing-pin,sewing-pin-filled,shadow,shadow-inner,shadow-none,shadow-outer,share-1,share-2,shuffle,size,sketch-logo,slash,slider,space-between-horizontally,space-between-vertically,space-evenly-horizontally,space-evenly-vertically,speaker-loud,speaker-moderate,speaker-off,speaker-quiet,square,stack,star,star-filled,stitches-logo,stop,stopwatch,stretch-horizontally,stretch-vertically,strikethrough,sun,switch,symbol,table,target,text,text-align-bottom,text-align-center,text-align-justify,text-align-left,text-align-middle,text-align-right,text-align-top,text-none,thick-arrow-down,thick-arrow-left,thick-arrow-right,thick-arrow-up,timer,tokens,track-next,track-previous,transform,transparency-grid,trash,triangle-down,triangle-left,triangle-right,triangle-up,twitter-logo,underline,update,upload,value,value-none,vercel-logo,video,view-grid,view-horizontal,view-none,view-vertical,width,zoom-in,zoom-out,_cursor",Data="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"}
local Library = { Version = VERSION, Flags = {}, Unloaded = false }
local Gui
local Theme = {}
local connections = {}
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
function Store.load(file)
local raw = Store.read(file)
if not raw then return nil end
local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
return ok and typeof(data) == "table" and data or nil
end
function Store.save(file, data)
local ok, raw = pcall(function() return HttpService:JSONEncode(data) end)
return ok and Store.write(file, raw) or false
end
local Usage = { Data = nil, Game = nil, Began = os.clock(), Quiet = false }
do
local file, last, carry, dirty = nil, os.clock(), 0, false
function Usage.day(t) return os.date("%Y-%m-%d", t) end
function Usage.tick()
local d = Usage.Data
if not d then return end
local now = os.clock()
carry += math.clamp(now - last, 0, 60) -- a client that froze for minutes was not being used
last = now
local whole = math.floor(carry)
if whole < 1 then return end
carry -= whole
local t = os.time()
local day, hour = Usage.day(t), tonumber(os.date("%H", t)) + 1
d.total += whole
d.days[day] = (tonumber(d.days[day]) or 0) + whole
d.hours[hour] += whole
if Usage.Game then d.games[Usage.Game] = (tonumber(d.games[Usage.Game]) or 0) + whole end
dirty = true
end
function Usage.save()
if Usage.Data and dirty then
dirty = false
Store.save(file, Usage.Data)
end
end
function Usage.feature(name)
local d = Usage.Data
if not d or Usage.Quiet or typeof(name) ~= "string" or name == "" then return end
d.features[name] = (tonumber(d.features[name]) or 0) + 1
dirty = true
end
function Usage.start(gameName)
if Usage.Data then return end
file = "stats_" .. tostring(LocalPlayer.UserId) .. ".json"
local d = Store.load(file) or {}
d.first = tonumber(d.first) or os.time()
d.sessions = (tonumber(d.sessions) or 0) + 1
d.total = tonumber(d.total) or 0
for _, k in { "days", "games", "features", "hours" } do
if typeof(d[k]) ~= "table" then d[k] = {} end
end
for h = 1, 24 do d.hours[h] = tonumber(d.hours[h]) or 0 end
Usage.Data, Usage.Game = d, gameName
last, dirty = os.clock(), true
task.spawn(function()
local n = 0
while true do
task.wait(10)
if Library.Unloaded then return end
Usage.tick()
n += 1
if n % 3 == 0 then Usage.save() end
end
end)
end
end
local function connect(signal, fn)
local c = signal:Connect(fn)
table.insert(connections, c)
return c
end
local function exactWidth(text, size, face)
local ok, bounds = pcall(function()
local params = Instance.new("GetTextBoundsParams")
params.Text, params.Font, params.Size, params.Width = text, face, size, 2000
return TextService:GetTextBoundsAsync(params)
end)
return ok and bounds.X or nil
end
local QUINT, QUAD, LINEAR, BACK = Enum.EasingStyle.Quint, Enum.EasingStyle.Quad, Enum.EasingStyle.Linear, Enum.EasingStyle.Back
local OUT, IN, INOUT = Enum.EasingDirection.Out, Enum.EasingDirection.In, Enum.EasingDirection.InOut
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
local function pointer(input)
if input.UserInputType == Enum.UserInputType.Touch then
return Vector2.new(input.Position.X, input.Position.Y)
end
return UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
end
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
if not vp or vp.X < 64 or vp.Y < 64 then return nil end
return vp
end
local function fitScale(w, h, reserve)
local vp = viewport()
if not vp then return 1 end
return math.clamp(math.min((vp.X - 24) / w, (vp.Y - 24 - (reserve or 0)) / h), 0.4, 1)
end
local Icons = { Ready = false, Names = {} }
do
local data, content
local index = {}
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
Theme = "", -- the name of a theme somebody made; while it is set it stands in for the palette and the accent
MenuKey = "", -- the show/hide key picked in Settings, by name; empty means the one the script asks for
}
local THEME_KEYS = { "Background", "Surface", "SurfaceAlt", "Stroke", "Text", "SubText", "Accent", "OnAccent" }
local CUSTOM = {} -- name -> { Background = "0E0F14", ... }
local draft -- colours being tried out in the theme maker (Color3 by key); shown instead of the saved pick
local function cleanTheme(colors)
if typeof(colors) ~= "table" then return nil end
local out = {}
for _, key in THEME_KEYS do
local c = colors[key]
if typeof(c) == "Color3" then c = c:ToHex() end
if typeof(c) ~= "string" then return nil end
c = string.upper((string.gsub(c, "^#", "")))
if not string.match(c, "^%x%x%x%x%x%x$") then return nil end
out[key] = c
end
return out
end
local function themeName(name)
if typeof(name) ~= "string" then return nil end
name = string.sub((string.gsub((string.gsub(name, "[^%w _%-]", "")), "^%s*(.-)%s*$", "%1")), 1, 24)
return name ~= "" and name or nil
end
local function saveThemes()
local out = {}
for name, colors in CUSTOM do
if not colors.Temp then
out[name] = {}
for _, key in THEME_KEYS do out[name][key] = colors[key] end
end
end
Store.save("themes.json", out)
end
local VALID = { Layout = LAYOUTS, Palette = PALETTES, Accent = ACCENTS, Corners = CORNERS, Scale = SCALES }
local FLAGS = { SetupDone = true, Reorder = true, SmallMinimize = true, KeybindList = true, Watermark = true, Island = true }
local function keyFrom(name)
if typeof(name) ~= "string" or name == "" or name == "Unknown" then return nil end
local ok, key = pcall(function() return Enum.KeyCode[name] end)
return ok and key or nil
end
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
elseif key == "Theme" then
if typeof(value) == "string" then Config.Theme = value end
elseif key == "MenuKey" then
if keyFrom(value) then Config.MenuKey = value end
elseif VALID[key] and VALID[key][value] then
Config[key] = value
end
end
end
local function loadThemes()
for name, colors in Store.load("themes.json") or {} do
local clean, as = cleanTheme(colors), themeName(name)
if clean and as and not CUSTOM[as] then CUSTOM[as] = clean end
end
end
local function saveConfig()
Store.write("config.json", HttpService:JSONEncode(Config))
end
local function computeTheme()
local custom = Config.Theme ~= "" and CUSTOM[Config.Theme] or nil
if draft then
for _, k in THEME_KEYS do Theme[k] = draft[k] end
elseif custom then
for _, k in THEME_KEYS do Theme[k] = Color3.fromHex(custom[k]) end
else
for k, v in PALETTES[Config.Palette] or PALETTES.Midnight do Theme[k] = Color3.fromHex(v) end
local a = ACCENTS[Config.Accent] or ACCENTS.Violet
Theme.Accent, Theme.OnAccent = Color3.fromHex(a[1]), Color3.fromHex(a[2])
end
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
local function setToken(inst, key, token, time)
inst:SetAttribute(key, token)
tween(inst, time or 0, { [TOKEN_PROPS[key]] = Theme[token] })
end
local function applyCorners(animate)
local mult = CORNERS[Config.Corners] or 1
for _, inst in Gui:GetDescendants() do
if inst:IsA("UICorner") then
local r = inst:GetAttribute("R")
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
local function drawnWrong(hui)
if not hui:IsA("CoreGui") or hui == game:GetService("CoreGui") then return false end
local ok, scale = pcall(function() return GuiService:GetRawScreenScale() end)
return not ok or type(scale) ~= "number" or math.abs(scale - 1) > 0.01
end
local function mount(gui)
local parent, second
if env.gethui then
local ok, hui = pcall(env.gethui)
if ok and typeof(hui) == "Instance" then
if drawnWrong(hui) then second = hui else parent = hui end
end
end
if not parent then
local ok, core = pcall(function()
local c = game:GetService("CoreGui")
local probe = Instance.new("Folder"); probe.Parent = c; probe:Destroy()
return c
end)
parent = ok and core or second
end
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
gui.Parent = parent or playerGui
if not EMBED then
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
for name, z in { Window = 1, Keybinds = 2, Chat = 3, Watermark = 4, Island = 6, Hint = 8, KeySystem = 10, Loader = 10, Welcome = 10, Terms = 10, Popup = 20, Templates = 0 } do
Gui[name].Visible = false
Gui[name].ZIndex = z
end
Gui.Notifications.ZIndex = 50
Gui.Notifications:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 0) -- each card carries its own gap
Gui.KeySystem.Backdrop.Active, Gui.Loader.Backdrop.Active, Gui.Welcome.Backdrop.Active = true, true, true
Gui.Terms.Backdrop.Active, Gui.Popup.Backdrop.Active = true, true
Gui.Popup.Backdrop.BackgroundTransparency = 1
Icons.load()
Icons.apply(Gui)
applyTheme(false)
applyCorners(false)
mount(Gui)
local waited = 0
while not viewport() and waited < 3 do waited += task.wait() end
end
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
local gap = Instance.new("UIPadding")
gap.PaddingTop = UDim.new(0, 8)
gap.Parent = root
root.AutomaticSize = Enum.AutomaticSize.None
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
local keyState -- { at, hours, saved } once a key has been accepted (the home page shows how long it has left)
local function runKeySystem(o)
local saveKey = o.SaveKey ~= false
local hours = tonumber(o.Duration) or 24 -- how long a remembered key stays valid; 0 keeps it until it stops validating
local function validate(key)
if typeof(o.Validate) == "function" then
local ok, valid, msg, left = pcall(o.Validate, key)
if not ok then return false, "Could not check that key. Try again." end
return valid == true, msg, tonumber(left)
end
if typeof(o.Key) == "string" and key == o.Key then return true end
for _, k in o.Keys or {} do
if key == k then return true end
end
return false
end
local expired = false
if saveKey then
local ok, saved = pcall(function() return HttpService:JSONDecode(Store.read("key.json")) end)
if ok and typeof(saved) == "table" and typeof(saved.key) == "string" and saved.key ~= "" then
local age = os.time() - (tonumber(saved.at) or 0)
if hours > 0 and (age < 0 or age >= hours * 3600) then
expired = true
else
local valid, _, left = validate(saved.key)
if valid then
keyState = { at = tonumber(saved.at) or os.time(), hours = hours, saved = true, ends = left and os.time() + left or nil }
return true
end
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
local ok, msg, left = validate(key)
if ok then
setStatus(msg or "Key accepted.", "Success")
setToken(inputStroke, "Col", "Success", 0.2)
verify.Text = "Unlocked"
if saveKey and remember:GetAttribute("Checked") then
Store.write("key.json", HttpService:JSONEncode({ key = key, at = os.time() }))
end
keyState = { at = os.time(), hours = hours, saved = saveKey and remember:GetAttribute("Checked") == true, ends = left and os.time() + left or nil }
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
local POPUP_KINDS = {
Info = { "Accent", "info-circled" }, Warning = { "Warning", "exclamation-triangle" }, Error = { "Danger", "cross-circled" },
Success = { "Success", "check-circled" }, Question = { "Accent", "question-mark-circled" },
}
local popupQueue, popupOpen, popupWired = {}, nil, false
local function nextPopup()
if popupOpen or Library.Unloaded then return end
local root = Gui.Popup
local p = table.remove(popupQueue, 1)
if not p then
tween(root.Backdrop, 0.25, { BackgroundTransparency = 1 })
task.delay(0.26, function()
if not popupOpen and not Library.Unloaded then root.Visible = false end
end)
return
end
popupOpen = p
p._show()
end
function Library:Popup(o)
if typeof(o) == "string" then o = { Content = o } end
o = o or {}
init()
local self = { Closed = false, Result = nil, Text = nil, Checked = false }
local done = Instance.new("BindableEvent")
local list, styled = {}, false
for _, b in (typeof(o.Buttons) == "table" and o.Buttons or {}) do
if typeof(b) == "string" then b = { Title = b } end
if typeof(b) == "table" then
b = table.clone(b)
b.Title = tostring(b.Title or "OK")
if b.Style then styled = true end
table.insert(list, b)
end
end
if #list == 0 then list = { { Title = "OK" } } end
if not styled then list[#list].Style = "Primary" end
local remember = typeof(o.Remember) == "string" and o.Remember ~= "" and o.Remember or nil
self._dismiss = o.Dismiss == true or (o.Dismiss == nil and o.Buttons == nil)
local holder, fade, shown
local function finish(button)
if self.Closed then return end
self.Closed = true
self.Result = button and button.Title or nil
if button and remember and self.Checked then
local saved = Store.load("popups.json") or {}
saved[remember] = button.Title
Store.save("popups.json", saved)
end
if holder then
local function gone()
holder:Destroy()
if popupOpen == self then popupOpen = nil end
if not Library.Unloaded then nextPopup() end
end
if shown then
local s = holder.Scale
tween(s, 0.18, { Scale = s.Scale * 0.95 }, QUAD, IN)
fade.set(0, 0.16)
task.delay(0.19, gone)
else
gone()
end
else
local i = table.find(popupQueue, self)
if i then table.remove(popupQueue, i) end
end
if button then fire(button.Callback, self.Text, self.Checked) end
fire(o.Closed, self.Result, self.Text, self.Checked)
done:Fire()
end
function self:Close() finish(nil) end
function self:Wait()
if not self.Closed then done.Event:Wait() end
return self.Result, self.Text, self.Checked
end
if remember then
local saved = Store.load("popups.json")
local was = saved and saved[remember]
for _, b in list do
if was ~= nil and b.Title == was then
self.Closed, self.Result, self.Checked = true, was, true
fire(b.Callback, nil, true)
fire(o.Closed, was, nil, true)
return self
end
end
end
function self._show()
local root = Gui.Popup
if not popupWired then
popupWired = true
connect(root.Backdrop.InputBegan, function(input)
if isPress(input) and popupOpen and popupOpen._dismiss then popupOpen:Close() end
end)
end
holder = Gui.Templates.Popup:Clone()
holder.Name = "Holder"
local card = holder.Card
card.Active = true
local kind = POPUP_KINDS[o.Type] or POPUP_KINDS.Info
local icon, head = card.Head.Icon, card.Head.Title
setToken(icon, "Img", kind[1])
if not ((typeof(o.Icon) == "string" and Icons.set(icon, o.Icon)) or Icons.set(icon, kind[2])) then
icon.Visible = false
head.Position, head.Size = UDim2.new(), UDim2.fromScale(1, 1)
end
head.Text = tostring(o.Title or NAME)
card.Content.Text = tostring(o.Content or "")
card.Content.RichText = o.RichText == true
card.Content.Visible = card.Content.Text ~= ""
local width = math.clamp(tonumber(o.Width) or 380, 260, 640)
if typeof(o.Custom) == "function" then
local slot = Instance.new("Frame")
slot.Name = "Custom"
slot.BackgroundTransparency = 1
slot.Size = UDim2.new(1, 0, 0, 0)
slot.AutomaticSize = Enum.AutomaticSize.Y
slot.LayoutOrder = 3
card.Input.LayoutOrder, card.Check.LayoutOrder, card.Buttons.LayoutOrder = 4, 5, 6
slot.Parent = card
local ok, err = pcall(o.Custom, slot, self)
if not ok then warn("[" .. NAME .. "] pop-up Custom error: " .. tostring(err)) end
end
local input = (typeof(o.Input) == "table" and o.Input) or (o.Input == true and {}) or nil
local field = card.Input.Field
if input then
card.Input.Visible = true
field.Text = tostring(input.Default or "")
field.PlaceholderText = input.Placeholder or "Type here"
self.Text = field.Text
local stroke = card.Input:FindFirstChildOfClass("UIStroke")
connect(field.Focused, function() setToken(stroke, "Col", "Accent", 0.15) end)
connect(field:GetPropertyChangedSignal("Text"), function()
if input.Numeric then
local clean = string.gsub(field.Text, "[^%d%.%-]", "")
if clean ~= field.Text then field.Text = clean; return end
end
self.Text = field.Text
end)
end
if remember or o.Checkbox then
local check = card.Check
check.Visible = true
if typeof(o.Checkbox) == "string" then check.Label.Text = o.Checkbox end
if typeof(o.Checkbox) == "table" then
check.Label.Text = tostring(o.Checkbox.Title or check.Label.Text)
self.Checked = o.Checkbox.Default == true
end
local function render(time)
setToken(check.Box, "Bg", self.Checked and "Accent" or "SurfaceAlt", time)
setToken(check.Box:FindFirstChildOfClass("UIStroke"), "Col", self.Checked and "Accent" or "Stroke", time)
check.Box.Check.Visible = self.Checked
end
render(0)
connect(check.MouseButton1Click, function()
self.Checked = not self.Checked
render(0.15)
end)
end
local n, gap, locked, main = #list, 8, {}, nil
local wait = math.max(tonumber(o.Countdown) or 0, 0)
for i, b in list do
local btn = Gui.Templates.Button:Clone()
btn.Name = b.Title
btn.Title.Text = b.Title
btn.Position = UDim2.new((i - 1) / n, (i - 1) * gap / n, 0, 0)
btn.Size = UDim2.new(1 / n, -gap * (n - 1) / n, 1, 0)
local token = (b.Style == "Primary" and "Accent") or (b.Style == "Danger" and "Danger") or nil
if token then
setToken(btn, "Bg", token)
setToken(btn:FindFirstChildOfClass("UIStroke"), "Col", token)
if token == "Accent" then
setToken(btn.Title, "Fg", "OnAccent")
else
btn.Title:SetAttribute("Fg", nil)
btn.Title.TextColor3 = Color3.new(1, 1, 1)
end
main = main or b
if wait > 0 then
b._locked = true
btn.BackgroundTransparency = 0.6
table.insert(locked, { b, btn })
end
connect(btn.MouseEnter, function() if not b._locked then tween(btn, 0.12, { BackgroundTransparency = 0.15 }) end end)
connect(btn.MouseLeave, function() if not b._locked then tween(btn, 0.2, { BackgroundTransparency = 0 }) end end)
else
hoverToken(btn, btn, "Bg", "SurfaceAlt", "Stroke")
end
btn.Parent = card.Buttons
connect(btn.MouseButton1Click, function()
if not b._locked then finish(b) end
end)
end
if input then
connect(field.FocusLost, function(enter)
setToken(card.Input:FindFirstChildOfClass("UIStroke"), "Col", "Stroke", 0.15)
if enter and main and not main._locked then finish(main) end
end)
end
local scale = Instance.new("UIScale")
scale.Name = "Scale"
scale.Parent = holder
holder.Size = UDim2.fromOffset(width, 2000)
holder.Visible = false
holder.Parent = root
root.Visible = true
task.spawn(function()
RunService.RenderStepped:Wait() -- the card needs a frame to size itself around its text
if self.Closed or Library.Unloaded then return end
local height = card.AbsoluteSize.Y
holder.Size = UDim2.fromOffset(width, height)
local fit = fitScale(width, height)
fade = fader(holder)
fade.set(0, 0)
holder.Visible = true
shown = true
fade.set(1, 0.18)
tween(root.Backdrop, 0.3, { BackgroundTransparency = 0.45 })
scale.Scale = fit * 0.92
tween(scale, 0.4, { Scale = fit }, BACK)
if input and input.Focus ~= false then field:CaptureFocus() end
for t = wait, 1, -1 do
for _, pair in locked do pair[2].Title.Text = pair[1].Title .. " (" .. t .. ")" end
task.wait(1)
if self.Closed or Library.Unloaded then return end
end
for _, pair in locked do
pair[1]._locked = nil
pair[2].Title.Text = pair[1].Title
tween(pair[2], 0.2, { BackgroundTransparency = 0 })
end
end)
end
table.insert(popupQueue, self)
nextPopup()
return self
end
function Library:Alert(title, content, kind)
self:Popup({ Title = title, Content = content, Type = kind, Dismiss = true, Buttons = { { Title = "OK" } } }):Wait()
end
function Library:Confirm(o)
if typeof(o) == "string" then o = { Content = o } end
o = o or {}
local yes = o.Confirm or "Confirm"
local result = self:Popup({
Title = o.Title or "Are you sure?", Content = o.Content, Type = o.Type or (o.Danger and "Warning" or "Question"), Icon = o.Icon,
Buttons = { { Title = o.Cancel or "Cancel" }, { Title = yes, Style = o.Danger and "Danger" or "Primary" } },
Countdown = o.Countdown, Remember = o.Remember, Checkbox = o.Checkbox, Width = o.Width,
}):Wait()
return result == yes
end
function Library:Prompt(o)
if typeof(o) == "string" then o = { Title = o } end
o = o or {}
local yes = o.Confirm or "OK"
local result, typed = self:Popup({
Title = o.Title or "Enter a value", Content = o.Content, Type = o.Type or "Question", Icon = o.Icon, Width = o.Width,
Input = { Placeholder = o.Placeholder, Default = o.Default, Numeric = o.Numeric },
Buttons = { { Title = o.Cancel or "Cancel" }, { Title = yes, Style = "Primary" } },
}):Wait()
return result == yes and typed or nil
end
local TERMS_W, TERMS_H = 460, 520
local function runTerms(o)
local version = tostring(o.Version or "1")
local uid = tostring(LocalPlayer.UserId)
local keep = o.Remember ~= false
local saved = keep and Store.load("terms.json") or nil
if saved and saved.version == version and typeof(saved.accepted) == "table" and saved.accepted[uid] then return true end
local root = Gui.Terms
local card = root.Holder.Card
local body, footer = card.Body, card.Footer
local accept, decline, note = footer.Accept, footer.Decline, footer.Note
local done = Instance.new("BindableEvent")
local result, ready, finished = false, true, false
card.Head.Title.Text = tostring(o.Title or "Terms of Service")
card.Head.SubTitle.Text = tostring(o.SubTitle or "Read this before you continue")
accept.Text, decline.Text = tostring(o.Accept or "Accept"), tostring(o.Decline or "Decline")
for _, c in body:GetChildren() do
if c:IsA("Frame") then c:Destroy() end
end
local guess = 28 -- how tall the words will be, to give a short text a shorter card
for i, s in (typeof(o.Sections) == "table" and o.Sections or { { Text = o.Content or "" } }) do
if typeof(s) ~= "table" then s = { Text = tostring(s) } end
local row = Gui.Templates.TermsSection:Clone()
row.LayoutOrder = i
row.Title.Text = tostring(s.Title or "")
row.Title.Visible = row.Title.Text ~= ""
row.Text.Text = tostring(s.Text or s.Content or "")
row.Parent = body
local ok, size = pcall(function() return TextService:GetTextSize(row.Text.Text, 12, Enum.Font.Gotham, Vector2.new(TERMS_W - 88, 100000)) end)
guess += (i > 1 and 14 or 0) + (row.Title.Visible and 21 or 0) + (ok and size.Y * 1.25 - 3 or 100000)
end
local full = TERMS_H - 160
local short = guess + 2 <= full
local height = short and TERMS_H - full + math.max(math.ceil(guess), 48) or TERMS_H
root.Holder.Size = UDim2.fromOffset(TERMS_W, height)
body.CanvasPosition = Vector2.zero
local layout = body:FindFirstChildOfClass("UIListLayout")
local function shrink()
local s = root.Holder:FindFirstChild("Scale")
return math.max(s and s.Scale or 1, 0.01)
end
local function canvas()
if layout.AbsoluteContentSize.Y <= 0 then return end -- not laid out yet
local words = layout.AbsoluteContentSize.Y / shrink() + 28
if short and words > full + 2 then short = false end -- longer than it was guessed to be: it scrolls after all
body.CanvasSize = UDim2.fromOffset(0, short and 0 or words)
if not short then return end
local exact = TERMS_H - full + math.max(math.ceil(words), 48) -- the real height of the words settles the card's
if math.abs(exact - height) > 2 then
height = exact
tween(root.Holder, 0.2, { Size = UDim2.fromOffset(TERMS_W, exact) })
end
end
body.AutomaticCanvasSize = Enum.AutomaticSize.None
connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"), canvas)
local idle = tostring(o.Note or ("Version " .. version))
local function setReady(v, time)
if ready == v then return end
ready = v
tween(accept, time, { BackgroundTransparency = v and 0 or 0.65, TextTransparency = v and 0 or 0.5 })
note.Text = v and idle or "Scroll to the end to accept"
end
local function check()
if layout.AbsoluteContentSize.Y <= 0 or body.AbsoluteWindowSize.Y <= 0 then return end -- not laid out yet
local room = body.CanvasSize.Y.Offset * shrink() - body.AbsoluteWindowSize.Y
if room <= 4 or body.CanvasPosition.Y >= room - 12 then setReady(true, 0.2) end
end
if o.MustScroll ~= false and not short then
setReady(false, 0)
connect(body:GetPropertyChangedSignal("CanvasPosition"), check)
connect(body:GetPropertyChangedSignal("AbsoluteWindowSize"), function()
if body.CanvasPosition.Y > 0 then check() end
end)
else
note.Text = idle
end
connect(accept.MouseButton1Click, function()
if finished then return end
if not ready then
setToken(note, "Fg", "Warning")
setToken(note, "Fg", "SubText", 0.9)
return
end
finished = true
if keep then
local file = Store.load("terms.json") or {}
if file.version ~= version or typeof(file.accepted) ~= "table" then file = { version = version, accepted = {} } end
file.accepted[uid] = os.time()
Store.save("terms.json", file)
end
result = true
done:Fire()
end)
connect(decline.MouseButton1Click, function()
if finished then return end
finished = true
done:Fire()
end)
connect(accept.MouseEnter, function() if ready then tween(accept, 0.12, { BackgroundTransparency = 0.12 }) end end)
connect(accept.MouseLeave, function() if ready then tween(accept, 0.2, { BackgroundTransparency = 0 }) end end)
hoverToken(decline, decline, "Bg", "SurfaceAlt", "Stroke")
popIn(root, TERMS_W, height)
task.spawn(function()
for _ = 1, 3 do RunService.RenderStepped:Wait() end
if finished or Library.Unloaded then return end
canvas()
if short then return end
if o.MustScroll ~= false then check() end -- words that fit without scrolling can be accepted at once
end)
done.Event:Wait()
popOut(root)
return result
end
function Library:Terms(o)
o = o or {}
if o.ConfigFolder then Store.Folder = o.ConfigFolder end
init()
return runTerms(o)
end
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
local settingHooks = {}
local function applySetting(key, value, animate)
if not (VALID[key] and VALID[key][value]) then return end
Config[key] = value
if key == "Palette" or key == "Accent" then
draft = nil
if Config.Theme ~= "" then
Config.Theme = ""
for _, hook in settingHooks do hook("Theme", "", animate) end
end
applyTheme(animate)
elseif key == "Corners" then
applyCorners(animate)
end
for _, hook in settingHooks do hook(key, value, animate) end
end
local function setTheme(name, animate)
draft = nil
Config.Theme = (name and CUSTOM[name]) and name or ""
if Gui then applyTheme(animate) end
for _, hook in settingHooks do hook("Theme", Config.Theme, animate) end
end
function Library:GetThemes()
local names = {}
for name in CUSTOM do table.insert(names, name) end
table.sort(names, function(a, b) return string.lower(a) < string.lower(b) end)
return names
end
function Library:GetTheme()
return Config.Theme ~= "" and Config.Theme or nil
end
function Library:AddTheme(name, colors, keep)
local as, clean = themeName(name), cleanTheme(colors)
if not as or not clean then return nil end
if keep == false then clean.Temp = true end
CUSTOM[as] = clean
if keep ~= false then saveThemes() end
if Config.Theme == as and Gui and not draft then applyTheme(true) end
for _, hook in settingHooks do hook("Themes") end
return as
end
function Library:RemoveTheme(name)
if not CUSTOM[name] then return false end
CUSTOM[name] = nil
saveThemes()
if Config.Theme == name then
setTheme(nil, true)
saveConfig()
end
for _, hook in settingHooks do hook("Themes") end
return true
end
function Library:SetTheme(name)
setTheme(name, true)
saveConfig()
end
function Library:ExportTheme(name)
local colors = CUSTOM[name]
if not colors then return nil end
local parts = {}
for i, key in THEME_KEYS do parts[i] = colors[key] end
return "YEN-THEME:" .. name .. ":" .. table.concat(parts, "-")
end
function Library:ImportTheme(code)
if typeof(code) ~= "string" then return nil end
local name, hexes = string.match((string.gsub(code, "^%s*(.-)%s*$", "%1")), "^YEN%-THEME:(.-):([%x%-]+)$")
if not name then return nil end
local parts, colors = string.split(hexes, "-"), {}
if #parts ~= #THEME_KEYS then return nil end
for i, key in THEME_KEYS do colors[key] = parts[i] end
return self:AddTheme(name, colors)
end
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
function Window:_islandShift(top)
local bottom = self._islandBottom
if not bottom then return 0 end
local root, area = self.Root, Gui.AbsoluteSize
local left, size = root.AbsolutePosition.X - Gui.AbsolutePosition.X, root.AbsoluteSize
if left > area.X / 2 + 150 or left + size.X < area.X / 2 - 150 then return 0 end
return math.clamp(bottom + 10 - top, 0, math.max(area.Y - 8 - top - size.Y, 0))
end
function Window:_place(time)
local area = viewport() or Gui.AbsoluteSize
local top = (area.Y - HEIGHT * self:_baseScale()) / 2
if self:_islandUp() then top = math.max(top, ISLAND_BAR + 8) end
local rest = area.Y > 0 and top - area.Y / 2 or -HEIGHT / 2
self._rest = rest
tween(self.Root, time or 0, { Position = UDim2.new(0.5, 0, 0.5, rest + self:_islandShift(top)) })
end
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
self.Rest.Size = UDim2.fromOffset(WIDTH + pageSize.X.Offset, HEIGHT + pageSize.Y.Offset)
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
function Window:_showPage(page, on)
page.Visible = on
local at = page.Parent
if not at or not on and at ~= self.Pages then return end
self.Rest.Scale.Scale = self:_baseScale()
page.Parent = on and self.Pages or self.Rest
end
function Window:SelectTab(tab)
if self.Searching then self.SearchBox.Text = "" end -- leaving search puts every control back first
if self.Selected == tab then return end
local prev = self.Selected
self.Selected = tab
if prev then
self:_showPage(prev.Page, false)
prev:_style(0.18)
end
self:_showPage(tab.Page, true)
tab:_style(0.18)
tab.Page.CanvasPosition = Vector2.zero
self:_slideIn(tab.Page)
end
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
local at = page.Parent
local s = at == self.Pages and self.Root.Scale.Scale or at == self.Rest and at.Scale.Scale or 1
local h = math.max(page.Left.AbsoluteSize.Y, page.Right.AbsoluteSize.Y) / math.max(s, 0.01)
page.CanvasSize = UDim2.fromOffset(0, h + 14 + (page:GetAttribute("Y") or 14))
end
connect(page.Left:GetPropertyChangedSignal("AbsoluteSize"), canvas)
connect(page.Right:GetPropertyChangedSignal("AbsoluteSize"), canvas)
end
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
self:_showPage(page, false)
if self.Selected then
self:_showPage(self.Selected.Page, true)
self:_slideIn(self.Selected.Page)
end
end
return
end
if not self.Searching then
self.Searching = true
if self.Selected then self:_showPage(self.Selected.Page, false) end
self:_showPage(page, true)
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
local function part(name, inst, show)
local fade = self._fades[name]
if show then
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
local mult = CORNERS[Config.Corners] or 1
for _, c in self._corners do
local r = small and 18 or 12
c:SetAttribute("R", r)
tween(c, time, { CornerRadius = UDim.new(0, math.floor(r * mult + 0.5) + (c:GetAttribute("G") or 0)) })
end
for _, layer in self._shadow do
local inst, size, k = layer[1], layer[3], small and 0.5 or 1
tween(inst, time, {
BackgroundTransparency = 1 - (1 - layer[2]) * (small and 0.7 or 1),
Size = UDim2.new(size.X.Scale, size.X.Offset * k, size.Y.Scale, size.Y.Offset * k),
})
end
if not small then setToken(self._cardStroke, "Col", "Stroke", 0.2) end
if not v and self._wasPill then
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
local function body(visible) self.TabBar.Visible, self.Pages.Visible = visible, visible end
if not v then
body(true)
else
later(time * (small and 0.4 or 0.6), function() body(false) end)
end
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
page.Parent = self.Rest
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
local title, known = self.Title, self._titleWidth
if known and known.title == title then
b.Size = UDim2.fromOffset(math.ceil(known.width) + 52, 30)
else
local ok, size = pcall(function() return TextService:GetTextSize(title, 13, Enum.Font.GothamMedium, Vector2.new(1000, 30)) end)
b.Size = UDim2.fromOffset(math.ceil(ok and size.X or #title * 7) + 52, 30)
if self._measuring ~= title then
self._measuring = title
task.spawn(function()
local w = exactWidth(title, 13, b.Title.FontFace)
if self._measuring == title then self._measuring = nil end
if not w or Library.Unloaded or self.Title ~= title then return end
self._titleWidth = { title = title, width = w }
if not b.Parent then return end
if (self.Window._styleAs or Config.Layout) == "Topbar" then b.Size = UDim2.fromOffset(math.ceil(w) + 52, 30) end
end)
end
end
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
if o.Description then section:SetDescription(o.Description) end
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
local Configs = { Scope = nil, Data = { configs = {}, auto = nil, autosave = false }, Pending = nil, Active = nil, Loading = false, Hooks = {} }
do
local SAVED = { Toggle = true, Slider = true, Dropdown = true, Input = true, Keybind = true, ColorPicker = true }
local saveTurn = 0
local function file() return "configs_" .. Configs.Scope .. ".json" end
local function changed()
for _, hook in Configs.Hooks do hook() end
end
local function plain(v)
local t = typeof(v)
return t == "string" or t == "number" or t == "boolean"
end
local function pack(el)
local v = el.Value
if el.Kind == "Keybind" then return { Key = v and v.Name or "" } end
if el.Kind == "ColorPicker" then return typeof(v) == "Color3" and { Color = v:ToHex() } or nil end
if plain(v) then return v end
if typeof(v) == "table" then
local list = {}
for _, item in v do
if plain(item) then table.insert(list, item) end
end
return { List = list }
end
return nil
end
local function put(el, v)
local kind = el.Kind
if kind == "Toggle" then
if typeof(v) == "boolean" then el:Set(v) end
elseif kind == "Slider" then
if typeof(v) == "number" then el:Set(v) end
elseif kind == "Input" then
if typeof(v) == "string" and v ~= el.Value then el:Set(v) end
elseif kind == "Keybind" then
if typeof(v) == "table" and typeof(v.Key) == "string" then
local ok, key = pcall(function() return Enum.KeyCode[v.Key] end)
key = v.Key ~= "" and ok and key or nil
if key ~= el.Value then el:Set(key) end
end
elseif kind == "ColorPicker" then
if typeof(v) == "table" and typeof(v.Color) == "string" then
local ok, c = pcall(Color3.fromHex, v.Color)
if ok and c and c:ToHex() ~= el.Value:ToHex() then el:Set(c) end
end
elseif kind == "Dropdown" then
if typeof(v) == "table" then
if typeof(v.List) == "table" then
local list = {}
for _, item in v.List do
if el:HasOption(item) then table.insert(list, item) end
end
el:Set(list)
end
elseif v ~= el.Value and el:HasOption(v) then
el:Set(v)
end
end
end
local function quietly(fn, ...)
local wasQuiet, wasLoading = Usage.Quiet, Configs.Loading
Usage.Quiet, Configs.Loading = true, true
local ok, err = pcall(fn, ...)
Usage.Quiet, Configs.Loading = wasQuiet, wasLoading
if not ok then warn("[" .. NAME .. "] config value skipped: " .. tostring(err)) end
end
function Configs.names()
local names = {}
for name in Configs.Data.configs do table.insert(names, name) end
table.sort(names, function(a, b) return string.lower(a) < string.lower(b) end)
return names
end
function Configs.write()
if Configs.Scope then Store.save(file(), Configs.Data) end
end
function Configs.snapshot()
local out = {}
for flag, el in Library.Flags do
if el._saved then
local v = pack(el)
if v ~= nil then out[flag] = v end
end
end
return out
end
function Configs.apply(values)
for flag, v in values do
local el = Library.Flags[flag]
if el and el._saved and el.Set and el.Root.Parent then quietly(put, el, v) end
end
end
function Configs.adopt(el, o)
if o.Save == false or not SAVED[el.Kind] then return end
el._saved = true
local key = el.Kind == "Keybind" and "Changed" or "Callback"
local inner = o[key]
o[key] = function(...)
if el.Kind == "Toggle" and (...) == true then Usage.feature(el.Title) end
Configs.touched()
if typeof(inner) == "function" then return inner(...) end
return nil
end
task.defer(function()
local pending = Configs.Pending
if pending and pending[el.Flag] ~= nil and el.Set and el.Root.Parent and not Library.Unloaded then
quietly(put, el, pending[el.Flag])
end
end)
end
function Configs.touched()
if Configs.Loading or not Configs.Data.autosave or not Configs.Active then return end
saveTurn += 1
local turn = saveTurn
task.delay(1, function()
if saveTurn == turn and not Library.Unloaded and Configs.Active then Configs.save(Configs.Active, true) end
end)
end
function Configs.save(name, quiet)
Configs.Data.configs[name] = Configs.snapshot()
Configs.Pending, Configs.Active = Configs.Data.configs[name], name
Configs.write()
if not quiet then changed() end
end
function Configs.load(name)
local values = Configs.Data.configs[name]
if typeof(values) ~= "table" then return false end
Configs.Pending, Configs.Active = values, name
Configs.apply(values)
changed()
return true
end
function Configs.delete(name)
if Configs.Data.configs[name] == nil then return false end
Configs.Data.configs[name] = nil
if Configs.Data.auto == name then Configs.Data.auto = nil end
if Configs.Active == name then Configs.Active, Configs.Pending = nil, nil end
Configs.write()
changed()
return true
end
function Configs.init(scope)
scope = string.gsub(tostring(scope or game.GameId), "[^%w_%-]", "")
Configs.Scope = scope ~= "" and scope or "default"
local d = Store.load(file())
if d and typeof(d.configs) == "table" then
local configs = {}
for name, values in d.configs do
if typeof(name) == "string" and typeof(values) == "table" then configs[name] = values end
end
Configs.Data = { configs = configs, auto = typeof(d.auto) == "string" and configs[d.auto] and d.auto or nil, autosave = d.autosave == true }
end
local auto = Configs.Data.auto
if auto then
Configs.Pending, Configs.Active = Configs.Data.configs[auto], auto
Configs.apply(Configs.Pending)
end
end
end
function Library:GetConfigs() return Configs.names() end
function Library:GetConfig() return Configs.Active end
function Library:SaveConfig(name)
name = themeName(name)
if not name or not Configs.Scope then return false end
Configs.save(name)
return true
end
function Library:LoadConfig(name) return Configs.Scope ~= nil and Configs.load(name) end
function Library:DeleteConfig(name) return Configs.Scope ~= nil and Configs.delete(name) end
function Library:SetAutoLoad(name)
if not Configs.Scope then return false end
Configs.Data.auto = name ~= nil and Configs.Data.configs[name] ~= nil and name or nil
Configs.write()
for _, hook in Configs.Hooks do hook() end
return Configs.Data.auto == name
end
function Library:GetAutoLoad() return Configs.Data.auto end
function Library:ExportConfig(name)
local values = name and Configs.Data.configs[name] or (name == nil and Configs.snapshot()) or nil
if typeof(values) ~= "table" then return nil end
local ok, text = pcall(function() return HttpService:JSONEncode({ name = name or Configs.Active or "Shared", values = values }) end)
return ok and ("YEN-CONFIG:" .. text) or nil
end
function Library:ImportConfig(code, name)
if typeof(code) ~= "string" or not Configs.Scope then return nil end
local text = string.match((string.gsub(code, "^%s*(.-)%s*$", "%1")), "^YEN%-CONFIG:(.+)$")
if not text then return nil end
local ok, data = pcall(function() return HttpService:JSONDecode(text) end)
if not ok or typeof(data) ~= "table" or typeof(data.values) ~= "table" then return nil end
name = themeName(name) or themeName(data.name) or "Shared"
Configs.Data.configs[name] = data.values
Configs.write()
for _, hook in Configs.Hooks do hook() end
return name
end
local Hint = { el = nil, skip = nil, turn = 0, fade = nil }
local INFO_KINDS = { Toggle = true, Slider = true, Dropdown = true, Input = true, Keybind = true, ColorPicker = true, Button = true, Section = true }
local function textWidth(str, size, bold)
local ok, bounds = pcall(function() return TextService:GetTextSize(str, size, bold and Enum.Font.GothamBold or Enum.Font.GothamMedium, Vector2.new(2000, 40)) end)
return ok and bounds.X or #str * size * 0.55
end
local function placeInfo(el)
local root = el.Root
local b, title = root:FindFirstChild("Info"), root:FindFirstChild("Title")
if not (b and title) then return end
local function put(w)
w = math.ceil(w)
if title.TextXAlignment == Enum.TextXAlignment.Center then
b.Position = UDim2.new(0.5, w / 2 + 4, 0.5, 0)
elseif title.Size.Y.Scale > 0 then
b.Position = UDim2.new(0, title.Position.X.Offset + w + 4, 0.5, 0)
else
b.Position = UDim2.fromOffset(title.Position.X.Offset + w + 4, title.Position.Y.Offset + title.Size.Y.Offset / 2)
end
end
local text, size, face = title.Text, title.TextSize, title.FontFace
put(textWidth(text, size, face.Weight == Enum.FontWeight.Bold))
el._infoTurn = (el._infoTurn or 0) + 1
local turn = el._infoTurn
task.spawn(function()
local w = exactWidth(text, size, face)
if w and el._infoTurn == turn and not Library.Unloaded and b.Parent and title.Text == text then put(w) end
end)
end
local function closeHint()
local el = Hint.el
if not el then return end
Hint.el = nil
Hint.turn += 1
local turn, root = Hint.turn, Gui.Hint
if Hint.step then Hint.step:Disconnect(); Hint.step = nil end
local b = el.Root:FindFirstChild("Info")
if b then setToken(b.Icon, "Img", "SubText", 0.15); setToken(b.Glyph, "Fg", "SubText", 0.15) end
Hint.fade.set(0, 0.12)
task.delay(0.13, function()
if Hint.turn == turn and not Library.Unloaded then root.Visible = false end
end)
end
local function openHint(el)
closeHint()
local root, b = Gui.Hint, el.Root:FindFirstChild("Info")
if not b or not el.Description then return end
local card = root.Card
if not Hint.fade then
Hint.fade = fader(root)
connect(UserInputService.InputBegan, function(input)
local open = Hint.el
if not open or not isPress(input) then return end
local info = open.Root:FindFirstChild("Info")
local p = pointer(input)
if info then
local at, size = info.AbsolutePosition, info.AbsoluteSize
if p.X >= at.X and p.X <= at.X + size.X and p.Y >= at.Y and p.Y <= at.Y + size.Y then
Hint.skip = open -- the click that follows would open it again
task.delay(0.4, function() if Hint.skip == open then Hint.skip = nil end end)
end
end
closeHint()
end)
end
Hint.turn += 1
local turn = Hint.turn
Hint.el = el
card.Title.Text = el.Title or ""
card.Title.Visible = card.Title.Text ~= ""
card.Content.Text = el.Description
setToken(b.Icon, "Img", "Accent", 0.15)
setToken(b.Glyph, "Fg", "Accent", 0.15)
Hint.fade.set(0, 0)
root.Size = UDim2.fromOffset(250, 2000)
root.Visible = true
local function where()
local area = Gui.AbsoluteSize
local at = b.AbsolutePosition - Gui.AbsolutePosition
local w, h = root.AbsoluteSize.X, card.AbsoluteSize.Y
local x = math.clamp(at.X - 12, 8, math.max(area.X - w - 8, 8))
local y = at.Y + b.AbsoluteSize.Y + 6
if y + h > area.Y - 8 then y = at.Y - h - 6 end
return x, y, h
end
task.spawn(function()
RunService.RenderStepped:Wait() -- the card sizes itself around the words first
if Hint.turn ~= turn or Library.Unloaded then return end
local x, y, h = where()
root.Size = UDim2.fromOffset(250, h)
tween(root, 0, { Position = UDim2.fromOffset(x, y + 6) })
tween(root, 0.22, { Position = UDim2.fromOffset(x, y) })
Hint.fade.set(1, 0.16)
local anchor = b.AbsolutePosition
Hint.step = RunService.RenderStepped:Connect(function()
if Hint.el ~= el or Library.Unloaded then return end
local now, item, seen = b.AbsolutePosition, b, b.Parent ~= nil
while seen and item and item ~= Gui do
if item:IsA("GuiObject") then
seen = item.Visible
if seen and item:IsA("ScrollingFrame") then
local top = item.AbsolutePosition.Y
seen = now.Y >= top - 2 and now.Y <= top + item.AbsoluteSize.Y - 10
end
end
item = item.Parent
end
if not seen or item ~= Gui or (now - anchor).Magnitude > 3 then closeHint() end
end)
end)
end
function Element:SetDescription(words)
local root = self.Root
local b = root:FindFirstChild("Info")
words = typeof(words) == "string" and words ~= "" and words or nil
self.Description = words
if not words then
if Hint.el == self then closeHint() end
if b then b.Visible = false end
return
end
if not INFO_KINDS[self.Kind] or not root:FindFirstChild("Title") then return end
if b then
b.Visible = true
return
end
b = Gui.Templates.Info:Clone()
b.Parent = root
placeInfo(self)
connect(b.MouseEnter, function()
if Hint.el ~= self then setToken(b.Icon, "Img", "Text", 0.12); setToken(b.Glyph, "Fg", "Text", 0.12) end
end)
connect(b.MouseLeave, function()
if Hint.el ~= self then setToken(b.Icon, "Img", "SubText", 0.2); setToken(b.Glyph, "Fg", "SubText", 0.2) end
end)
connect(b.MouseButton1Click, function()
if Hint.skip == self then Hint.skip = nil; return end
openHint(self)
end)
end
function Section:SetDescription(words)
if not self._info then self._info = setmetatable({ Root = self.Root.Header, Kind = "Section" }, Element) end
self._info.Title = self.Title
self._info:SetDescription(words)
end
function Element:SetTitle(t)
self.Title = t
local label = self.Root:FindFirstChild("Title")
if label then label.Text = t end
if self._row then self._row.update(t) end
placeInfo(self)
end
function Element:SetVisible(v)
self.Hidden = not v
self.Root.Visible = v
end
function Element:Destroy()
if Hint.el == self then closeHint() end
if self.Flag and Library.Flags[self.Flag] == self then Library.Flags[self.Flag] = nil end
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
if o.Flag then
Library.Flags[o.Flag] = el
el.Flag = o.Flag
Configs.adopt(el, o)
end
if o.Description then el:SetDescription(o.Description) end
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
function Section:AddButtonRow(list)
if typeof(list) == "table" and typeof(list.Buttons) == "table" then list = list.Buttons end
list = typeof(list) == "table" and list or {}
local names = {}
for i, b in list do names[i] = tostring(b.Title or "") end
local root, el = self:_add("ButtonRow", { Title = table.concat(names, " ") })
local n, gap = math.max(#list, 1), 8
el.Buttons = {}
for i, b in list do
local btn = Gui.Templates.Button:Clone()
btn.Name = names[i]
btn.Title.Text = names[i]
btn.Position = UDim2.new((i - 1) / n, (i - 1) * gap / n, 0, 0)
btn.Size = UDim2.new(1 / n, -gap * (n - 1) / n, 1, 0)
local stroke = btn:FindFirstChildOfClass("UIStroke")
local token = (b.Style == "Primary" and "Accent") or (b.Style == "Danger" and "Danger") or nil
if token then
setToken(btn, "Bg", token)
setToken(stroke, "Col", token)
if token == "Accent" then
setToken(btn.Title, "Fg", "OnAccent")
else
btn.Title:SetAttribute("Fg", nil)
btn.Title.TextColor3 = Color3.new(1, 1, 1)
end
connect(btn.MouseEnter, function() tween(btn, 0.12, { BackgroundTransparency = 0.15 }) end)
connect(btn.MouseLeave, function() tween(btn, 0.2, { BackgroundTransparency = 0 }) end)
else
hoverToken(btn, btn, "Bg", "SurfaceAlt", "Stroke")
end
btn.Parent = root
connect(btn.MouseButton1Click, function()
if not token then
setToken(stroke, "Col", "Accent")
setToken(stroke, "Col", "Stroke", 0.5)
end
fire(b.Callback)
end)
el.Buttons[names[i]] = btn
end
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
local options, buttons, chosen, open = {}, nil, {}, false -- the rows are only made when the list is first opened
local function height()
local n = math.clamp(#options, 1, 5)
return n * 28 + (n - 1) * 2 + 8
end
local function render(time)
if multi then
local picked = {}
for _, opt in options do if chosen[opt] then table.insert(picked, tostring(opt)) end end
el.Value = picked
box.Value.Text = #picked > 0 and table.concat(picked, ", ") or "None"
else
box.Value.Text = el.Value ~= nil and tostring(el.Value) or "Select…"
end
for opt, b in buttons or {} do
local on = (multi and chosen[opt] == true) or (not multi and el.Value == opt)
b.Check.Visible = on
tween(b, time, { BackgroundTransparency = on and 0.86 or 1 })
setToken(b.Title, "Fg", on and "Text" or "SubText", time)
end
end
local choose
local function fill()
buttons = {}
for i, opt in options do
local b = Gui.Templates.DropdownOption:Clone()
b.Name = tostring(opt)
b.Title.Text = tostring(opt)
b.LayoutOrder = i
b.Parent = list
buttons[opt] = b
b.MouseButton1Click:Connect(function() choose(opt) end)
end
render(0)
end
local function setOpen(v)
open = v
if v and not buttons then fill() end
local h = height()
tween(list, 0.25, { Size = UDim2.new(1, -2, 0, v and h or 0) })
tween(root, 0.25, { Size = UDim2.new(1, 0, 0, v and (64 + h) or 56) })
tween(box.Chevron, 0.25, { Rotation = v and 180 or 0 })
setToken(box:FindFirstChildOfClass("UIStroke"), "Col", v and "Accent" or "Stroke", 0.15)
end
function choose(opt, silent)
if multi then
chosen[opt] = not chosen[opt] or nil
else
el.Value = opt
setOpen(false)
end
render(0.12)
if not silent then fire(o.Callback, el.Value) end
end
function el:HasOption(opt) return table.find(options, opt) ~= nil end
function el:SetOptions(new)
for _, b in buttons or {} do b:Destroy() end
options, buttons = table.clone(new), nil
if open then setOpen(true) end
render(0)
end
function el:Set(v, silent)
if multi then
chosen = {}
for _, opt in (typeof(v) == "table" and v or { v }) do chosen[opt] = true end
else
self.Value = v
end
render(0.12)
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
page.Parent = self.Rest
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
local function keyLeft() -- seconds the key still has, or nil when that does not apply
if keyState and keyState.ends then return keyState.ends - os.time() end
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
local back = {}
local list = h.Back
if typeof(list) == "string" then list = { list } end
for _, name in (typeof(list) == "table" and #list > 0 and list or { "Pinned" }) do back[name] = true end
local bar, profile = self.Card.TopBar, self.TabBar.Profile
local profileStroke = profile:FindFirstChildOfClass("UIStroke")
local hover = { Logo = 0, Profile = false }
local function logoIsHome() return back.Logo or (back.Profile and not profile.Visible) end
self._logoIsHome = logoIsHome
self._profileBack = back.Profile == true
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
local MONTHS = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec" }
local WEEKDAYS = { "Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat" }
local HOURS_TIERS = { 1, 5, 10, 25, 50, 100, 250, 500, 1000 }
local STREAK_TIERS = { 3, 7, 14, 30, 60, 100, 200, 365 }
local DAYS_TIERS = { 7, 30, 60, 100, 200, 365, 730 }
local function longSpan(seconds)
local minutes = math.floor(seconds / 60)
if minutes >= 60 then return string.format("%dh %02dm", minutes // 60, minutes % 60) end
return minutes .. "m"
end
local function plural(n, word)
return n .. " " .. word .. (n == 1 and "" or "s")
end
local function hourName(h) -- 0..23
return (h % 12 == 0 and 12 or h % 12) .. (h < 12 and "am" or "pm")
end
local function noonToday()
local t = os.date("*t")
return os.time({ year = t.year, month = t.month, day = t.day, hour = 12 }), t.wday
end
function Window:ShowProfile()
if not self.Profile then return end
if not self.Visible then self:SetVisible(true) end
if self.Minimized then self:SetMinimized(false) end
self:SelectTab(self.Profile)
end
function Window:_buildProfile()
local data = Usage.Data
local tab = setmetatable({ Window = self, Title = "Profile", Sections = {}, _sides = { Left = 0, Right = 0 }, IsHome = true }, Tab)
local page = Gui.Templates.Page:Clone()
page.Name = "Profile"
page.Visible = false
local top = Gui.Templates.ProfileTop:Clone()
top.Name = "Top"
top.Parent = page
local y = 14 + top.Size.Y.Offset + 12
page:SetAttribute("Y", y)
page.Left.Position, page.Right.Position = UDim2.fromOffset(14, y), UDim2.new(0.5, 6, 0, y)
page.Parent = self.Rest
tab.Page = page
self:_watchCanvas(page)
self.Profile = tab
local hero, heat = top.Hero, top.Heat
local since = os.date("*t", data.first)
hero.Avatar.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", math.max(LocalPlayer.UserId, 1))
hero:FindFirstChild("Name").Text = LocalPlayer.DisplayName
hero.Sub.Text = string.format("@%s  ·  with %s since %d %s %d", LocalPlayer.Name, self.Title, since.day, MONTHS[since.month], since.year)
local tiles = {}
local function tile(title)
local t = Gui.Templates.HomeStat:Clone()
t.Name = title
t.Title.Text = title
t.Parent = top.Stats
table.insert(tiles, t)
return t.Value
end
local timeValue, daysValue, streakValue, sessionValue = tile("Time used"), tile("Days active"), tile("Day streak"), tile("This session")
for i, t in tiles do
local n = #tiles
t.Position = UDim2.new((i - 1) / n, (i - 1) * 12 / n, 0, 0)
t.Size = UDim2.new(1 / n, -12 * (n - 1) / n, 1, 0)
end
local function streaks()
local days = data.days
local noon = noonToday()
local current = 0
while (tonumber(days[Usage.day(noon - current * 86400)]) or 0) > 0 do current += 1 end
local keys = {}
for k, v in days do
if (tonumber(v) or 0) > 0 then table.insert(keys, k) end
end
table.sort(keys)
local best, run, prev = 0, 0, nil
for _, k in keys do
local yy, mm, dd = string.match(k, "^(%d+)%-(%d+)%-(%d+)$")
if yy then
local at = os.time({ year = tonumber(yy), month = tonumber(mm), day = tonumber(dd), hour = 12 })
run = (prev and math.abs(at - prev - 86400) < 7200) and run + 1 or 1
best, prev = math.max(best, run), at
end
end
return current, math.max(best, current), #keys
end
local CELL, PITCH, ALPHA = 12, 15, { 0.72, 0.5, 0.25, 0 }
local grid, months, readout = heat.Grid, heat.Months, heat.Readout
months.ClipsDescendants = false
local shownWeeks, summary = 0, ""
local function weeksThatFit()
local width = math.round(grid.AbsoluteSize.X * top.Size.Y.Offset / math.max(top.AbsoluteSize.Y, 1))
return math.clamp(math.floor((width + (PITCH - CELL)) / PITCH), 4, 53), width
end
local function drawHeat()
local weeks, width = weeksThatFit()
for _, c in grid:GetChildren() do c:Destroy() end
for _, c in months:GetChildren() do c:Destroy() end
shownWeeks = weeks
local noon, weekday = noonToday()
local first = noon - ((weeks - 1) * 7 + (weekday - 1)) * 86400
local list, peak, active = {}, 1, 0
for i = 0, weeks * 7 - 1 do
local at = first + i * 86400
if at > noon + 3600 then break end
local v = tonumber(data.days[Usage.day(at)]) or 0
if v > 0 then active += 1 end
peak = math.max(peak, v)
list[i] = { at = at, v = v }
end
summary = plural(active, "day") .. " in the last " .. weeks .. " weeks"
readout.Text = summary
local x0 = math.max(math.floor(width - (weeks * PITCH - (PITCH - CELL))), 0)
local function monthOf(col)
local e = list[col * 7]
return e and os.date("*t", e.at).month or nil
end
for col = 0, weeks - 1 do
local m = monthOf(col)
local starts = m ~= nil and ((col == 0 and monthOf(2) == m) or (col > 0 and monthOf(col - 1) ~= m))
if starts then
local label = heat.Days:FindFirstChildOfClass("TextLabel"):Clone()
label.Name = MONTHS[m]
label.Text = MONTHS[m]
label.Position = UDim2.fromOffset(x0 + col * PITCH, 0)
label.Size = UDim2.fromOffset(40, 12)
label.Parent = months
end
for row = 0, 6 do
local e = list[col * 7 + row]
if not e then break end
local cell = Gui.Templates.HeatCell:Clone()
cell.Position = UDim2.fromOffset(x0 + col * PITCH, row * PITCH)
local level = e.v > 0 and math.clamp(math.ceil(e.v / peak * 4), 1, 4) or 0
if level > 0 then
setToken(cell, "Bg", "Accent")
cell.BackgroundTransparency = ALPHA[level]
end
cell.Parent = grid
cell.MouseEnter:Connect(function()
local d = os.date("*t", e.at)
readout.Text = string.format("%s %d %s  ·  %s", WEEKDAYS[d.wday], d.day, MONTHS[d.month], e.v > 0 and longSpan(math.max(e.v, 60)) or "not used")
end)
cell.MouseLeave:Connect(function() readout.Text = summary end)
end
end
end
local gamesBox = tab:AddSection({ Title = "Games", Side = "Left" })
local goalsBox = tab:AddSection({ Title = "Milestones", Side = "Left" })
local hoursBox = tab:AddSection({ Title = "Busiest hours", Side = "Right" })
local usedBox = tab:AddSection({ Title = "Most used", Side = "Right" })
local function clear(box)
for _, c in box.Items:GetChildren() do
if c:IsA("GuiObject") then c:Destroy() end
end
end
local function bar(box, order, title, value, fraction)
local row = Gui.Templates.BarRow:Clone()
row.LayoutOrder = order
row.Title.Text = title
row.Value.Text = value
row.Track.Fill.Size = UDim2.fromScale(0, 1)
row.Parent = box.Items
tween(row.Track.Fill, 0.6, { Size = UDim2.fromScale(math.clamp(fraction, 0, 1), 1) })
end
local function note(box, words)
local row = Gui.Templates.Paragraph:Clone()
row.Title.Visible = false
row.Content.Text = words
row.Parent = box.Items
end
local function ranked(map, limit)
local list = {}
for k, v in map do
if typeof(k) == "string" and (tonumber(v) or 0) > 0 then table.insert(list, { k, tonumber(v) }) end
end
table.sort(list, function(a, b) return a[2] > b[2] end)
while #list > limit do table.remove(list) end
return list
end
local function goal(order, title, value, tiers, toGo, past)
local target
for _, t in tiers do
if value < t then target = t; break end
end
if target then
bar(goalsBox, order, title, string.format(toGo, math.floor(value), target), value / target)
else
bar(goalsBox, order, title, string.format(past, math.floor(value)), 1)
end
end
local function drawBoxes(best, activeDays)
clear(gamesBox)
local games = ranked(data.games, 6)
for i, g in games do bar(gamesBox, i, g[1], longSpan(g[2]), g[2] / games[1][2]) end
if #games == 0 then note(gamesBox, "The games you use " .. self.Title .. " in show up here.") end
clear(goalsBox)
goal(1, "Hours", data.total / 3600, HOURS_TIERS, "%dh of %dh", "%dh")
goal(2, "Best streak", best, STREAK_TIERS, "%d of %d days", "%d days")
goal(3, "Days active", activeDays, DAYS_TIERS, "%d of %d days", "%d days")
clear(hoursBox)
local chart = Gui.Templates.HourChart:Clone()
chart.Parent = hoursBox.Items
local peak, peakHour = 0, nil
for h = 1, 24 do
if data.hours[h] > peak then peak, peakHour = data.hours[h], h end
end
for h = 1, 24 do
local b = Gui.Templates.HourBar:Clone()
local v = data.hours[h]
b.Position = UDim2.new((h - 1) / 24, 1, 1, 0)
b.Size = UDim2.new(1 / 24, -2, 0, 2)
if v > 0 then
b.BackgroundTransparency = h == peakHour and 0 or 0.45
tween(b, 0.6, { Size = UDim2.new(1 / 24, -2, math.max(v / peak, 0.06), 0) })
else
setToken(b, "Bg", "SurfaceAlt")
end
b.Parent = chart.Bars
end
if peakHour then
local row = Gui.Templates.Paragraph:Clone()
row.LayoutOrder = 2
row.Title.Visible = false
row.Content.Text = "Most of your time is around " .. hourName(peakHour - 1) .. "."
row.Parent = hoursBox.Items
end
clear(usedBox)
local used = ranked(data.features, 5)
for i, f in used do bar(usedBox, i, f[1], plural(f[2], "time"), f[2] / used[1][2]) end
if #used == 0 then note(usedBox, "Switch features on and the ones you use most show up here.") end
end
local function refresh(full)
Usage.tick()
local current, best, activeDays = streaks()
timeValue.Text = longSpan(data.total)
daysValue.Text = tostring(activeDays)
streakValue.Text = plural(current, "day")
sessionValue.Text = clockText(os.clock() - Usage.Began)
if full then
drawHeat()
drawBoxes(best, activeDays)
end
end
self._profileRefresh = refresh
refresh(false)
task.spawn(function()
while not Library.Unloaded do
task.wait(1)
if page.Visible and not Library.Unloaded then refresh(false) end
end
end)
local sizeTurn = 0
connect(grid:GetPropertyChangedSignal("AbsoluteSize"), function()
sizeTurn += 1
local turn = sizeTurn
task.delay(0.45, function()
if sizeTurn == turn and page.Visible and not Library.Unloaded and weeksThatFit() ~= shownWeeks then drawHeat() end
end)
end)
local card = self.TabBar.Profile
local cardStroke = card:FindFirstChildOfClass("UIStroke")
local hover, wasOn = false, false
local function hitOver(target)
local hit = Instance.new("TextButton")
hit.Name = "Hit"
hit.Text = ""
hit.BackgroundTransparency = 1
hit.Size = UDim2.fromScale(1, 1)
hit.ZIndex = 5
hit.Parent = target
connect(hit.MouseButton1Click, function() self:ShowProfile() end)
return hit
end
function tab:_style(time)
local on = self.Window.Selected == self
if not self.Window._profileBack then setToken(cardStroke, "Col", (on or hover) and "Accent" or "Stroke", time) end
if on and not wasOn then task.defer(refresh, true) end
wasOn = on
end
if not self._profileBack then
local hit = hitOver(card)
connect(hit.MouseEnter, function() hover = true; tab:_style(0.15) end)
connect(hit.MouseLeave, function() hover = false; tab:_style(0.25) end)
end
if self.Home then
local greeting = self.Home.Page.Top.Hero
local stroke = greeting:FindFirstChildOfClass("UIStroke")
local hit = hitOver(greeting)
connect(hit.MouseEnter, function() setToken(stroke, "Col", "Accent", 0.15) end)
connect(hit.MouseLeave, function() setToken(stroke, "Col", "Stroke", 0.25) end)
end
tab:_style(0)
return tab
end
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
self._islandToggle = ui:AddToggle({ Title = "Island", Default = Config.Island, Callback = function(v)
Config.Island = v
saveConfig()
self:_syncIsland(true)
end })
self._islandToggle:SetVisible(not self.HasPremium or self.Premium)
end
local function say(title, words, kind)
Library:Notify({ Title = title, Content = words, Type = kind, Duration = 4 })
end
local LABELS = { Background = "Background", Surface = "Boxes", SurfaceAlt = "Controls", Stroke = "Outlines", Text = "Text", SubText = "Quiet text", Accent = "Accent", OnAccent = "Text on accent" }
local maker = tab:AddSection({ Title = "Themes", Side = "Left" })
local pickers, themeList, themeBox, pasteTheme = {}, nil, nil, nil
local function themeOptions()
local list = Library:GetThemes()
table.insert(list, 1, "None")
return list
end
themeList = maker:AddDropdown({
Title = "My themes", Options = themeOptions(), Default = Library:GetTheme() or "None",
Description = "Themes you made or pasted in. None goes back to the palette and accent picked above.",
Callback = function(v) Library:SetTheme(v ~= "None" and v or nil) end,
})
local painting = false
for _, key in THEME_KEYS do
pickers[key] = maker:AddColorPicker({ Title = LABELS[key], Default = Theme[key], Callback = function(c)
if not draft then
draft = {}
for _, k in THEME_KEYS do draft[k] = Theme[k] end
end
draft[key] = c
if painting then return end
painting = true -- the whole interface is recoloured at most thirty times a second while dragging
task.delay(0.03, function()
painting = false
if draft and not Library.Unloaded then applyTheme(false) end
end)
end })
end
themeBox = maker:AddInput({ Title = "Theme name", Placeholder = "My theme", Default = Library:GetTheme() or "" })
maker:AddButtonRow({
{ Title = "Save", Style = "Primary", Callback = function()
local name = themeName(themeBox.Value)
if not name or name == "None" then say("Themes", "Give the theme a name first.", "Warning"); return end
local colors = {}
for _, k in THEME_KEYS do colors[k] = pickers[k].Value end
Library:AddTheme(name, colors)
Library:SetTheme(name)
say("Themes", "Saved \"" .. name .. "\".", "Success")
end },
{ Title = "Undo", Callback = function()
if not draft then return end
draft = nil
applyTheme(true)
for _, hook in settingHooks do hook("Theme", Config.Theme, true) end
end },
{ Title = "Delete", Callback = function()
local name = Library:GetTheme()
if not name then say("Themes", "Pick one of your themes first.", "Warning"); return end
if Library:Confirm({ Title = "Delete this theme?", Content = "\"" .. name .. "\" will be gone for good.", Confirm = "Delete", Danger = true }) then
Library:RemoveTheme(name)
end
end },
})
maker:AddButton({ Title = "Copy theme code", Description = "Copies the theme you are using as one line of text. Anyone can paste it into their own Themes box.", Callback = function()
local name = Library:GetTheme()
local code = name and not draft and Library:ExportTheme(name) or nil
if not code then say("Themes", "Save the theme first, then copy its code.", "Warning"); return end
if env.setclipboard and pcall(env.setclipboard, code) then
say("Themes", "Theme code copied.", "Success")
else
Library:Popup({ Title = "Theme code", Content = "Copy this line and send it to whoever wants the theme.", Input = { Default = code }, Dismiss = true })
end
end })
pasteTheme = maker:AddInput({ Title = "Paste a theme code", Placeholder = "YEN-THEME:…", Callback = function(code)
if code == "" then return end
local name = Library:ImportTheme(code)
pasteTheme:Set("", true)
if name then
Library:SetTheme(name)
say("Themes", "Added \"" .. name .. "\".", "Success")
else
say("Themes", "That is not a theme code.", "Error")
end
end })
table.insert(settingHooks, function(key)
if key ~= "Theme" and key ~= "Themes" and key ~= "Palette" and key ~= "Accent" then return end
if key == "Themes" then themeList:SetOptions(themeOptions()) end
themeList:Set(Library:GetTheme() or "None", true)
if Library:GetTheme() then themeBox:Set(Library:GetTheme(), true) end
if not draft then
for k, picker in pickers do picker:Set(Theme[k], true) end
end
end)
if self.HasConfigs then
local box = tab:AddSection({ Title = "Configs", Side = "Right" })
local nameBox, listBox, autoLoad, pasteConfig
nameBox = box:AddInput({ Title = "Config name", Placeholder = "My config", Default = Configs.Active or "" })
listBox = box:AddDropdown({
Title = "Saved configs", Options = Configs.names(), Default = Configs.Active,
Description = "Configs belong to the game you are in. Each one remembers every option in that game's tabs.",
Callback = function(v)
nameBox:Set(v or "", true)
autoLoad:Set(v ~= nil and Configs.Data.auto == v, true)
end,
})
box:AddButtonRow({
{ Title = "Save", Style = "Primary", Callback = function()
local name = themeName(nameBox.Value)
if not name then say("Configs", "Type a name for the config first.", "Warning"); return end
Configs.save(name)
say("Configs", "Saved \"" .. name .. "\".", "Success")
end },
{ Title = "Load", Callback = function()
local name = listBox.Value
if not name or not Configs.load(name) then say("Configs", "Pick a saved config first.", "Warning"); return end
say("Configs", "Loaded \"" .. name .. "\".", "Success")
end },
{ Title = "Delete", Callback = function()
local name = listBox.Value
if not name then say("Configs", "Pick a saved config first.", "Warning"); return end
if Library:Confirm({ Title = "Delete this config?", Content = "\"" .. name .. "\" will be gone for good.", Confirm = "Delete", Danger = true }) then
Configs.delete(name)
end
end },
})
autoLoad = box:AddToggle({
Title = "Load on start", Default = Configs.Active ~= nil and Configs.Data.auto == Configs.Active,
Description = "The picked config is loaded by itself every time the script starts in this game.",
Callback = function(on)
local name = listBox.Value
if on and not name then
autoLoad:Set(false, true)
say("Configs", "Pick a saved config first.", "Warning")
return
end
if on then
Configs.Data.auto = name
elseif Configs.Data.auto == name then
Configs.Data.auto = nil
end
Configs.write()
end,
})
box:AddToggle({
Title = "Autosave", Default = Configs.Data.autosave,
Description = "Every change you make is written to the config you last saved or loaded, a moment after you make it.",
Callback = function(on)
Configs.Data.autosave = on
Configs.write()
end,
})
box:AddButton({ Title = "Copy config code", Description = "Copies the picked config as one line of text that somebody else can paste in.", Callback = function()
local name = listBox.Value
local code = name and Library:ExportConfig(name) or nil
if not code then say("Configs", "Pick a saved config first.", "Warning"); return end
if env.setclipboard and pcall(env.setclipboard, code) then
say("Configs", "Config code copied.", "Success")
else
Library:Popup({ Title = "Config code", Content = "Copy this line and send it to whoever wants the config.", Input = { Default = code }, Dismiss = true })
end
end })
pasteConfig = box:AddInput({ Title = "Paste a config code", Placeholder = "YEN-CONFIG:…", Callback = function(code)
if code == "" then return end
local name = Library:ImportConfig(code)
pasteConfig:Set("", true)
if name then
listBox:Set(name, true)
nameBox:Set(name, true)
say("Configs", "Added \"" .. name .. "\". Press Load to use it.", "Success")
else
say("Configs", "That is not a config code.", "Error")
end
end })
table.insert(Configs.Hooks, function()
listBox:SetOptions(Configs.names())
local keep = Configs.Active or listBox.Value
if keep ~= nil and Configs.Data.configs[keep] == nil then keep = nil end
listBox:Set(keep, true)
if keep then nameBox:Set(keep, true) end
autoLoad:Set(keep ~= nil and Configs.Data.auto == keep, true)
end)
end
local misc = tab:AddSection({ Title = "Controls", Side = "Right" })
misc:AddKeybind({ Title = "Show / hide menu", Default = self.ToggleKey, Changed = function(key)
self.ToggleKey = key
Config.MenuKey = key and key.Name or ""
saveConfig()
end })
misc:AddButton({ Title = "Run setup again", Callback = function()
self:SetVisible(false)
task.wait(0.2)
getWelcome().Run()
for key, control in controls do control:Set(Config[key], true) end
self:SetVisible(true)
end })
misc:AddButton({ Title = "Unload", Callback = function() Library:Unload() end })
misc:AddDivider()
misc:AddParagraph({ Title = NAME .. " v" .. VERSION, Content = "Layout, palette, size, box order and the menu key are saved and restored the next time the interface loads. More interface options live in the island at the top of the screen." })
self.SettingsTab = tab
end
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
local binds = Gui.Keybinds
self._showBinds = popper(binds, true)
self:_movable(binds, binds.Header, "Keybinds", function() return UDim2.new(0, 12, 0.5, 0) end)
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
local corner = root.Card:FindFirstChildOfClass("UICorner")
local rows = { { inst = panel.Line, fade = fader(panel.Line), bleed = true }, { inst = panel.Eyebrow, fade = fader(panel.Eyebrow) } }
for _, el in section.Elements do
table.insert(rows, { inst = el.Root, fade = fader(el.Root) })
end
local function reveal(height)
local top = root.AbsolutePosition.Y
for _, row in rows do
local edge = row.inst.AbsolutePosition.Y + row.inst.AbsoluteSize.Y - top + (row.bleed and corner.CornerRadius.Offset or 0)
local a = math.clamp((height - edge) / 12, 0, 1)
if a ~= row.alpha then
row.alpha = a
row.fade.set(a, 0)
end
end
end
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
function Library:CreateWindow(o)
o = o or {}
assert(not Library.Window, NAME .. ": only one window can exist at a time")
Store.Folder = o.ConfigFolder or NAME
if o.KeybindList == false then Config.KeybindList = false end
if o.Watermark == false then Config.Watermark = false end
loadConfig()
loadThemes()
init()
local terms = o.Terms
if typeof(terms) == "table" and terms.Enabled ~= false then
if not runTerms(terms) then
fire(terms.Declined)
Library:Unload()
coroutine.yield() -- the terms were declined: stop the calling script here
end
end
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
ToggleKey = keyFrom(Config.MenuKey) or o.ToggleKey or Enum.KeyCode.RightShift, _tabOrder = 0, _bindCount = 0, _found = {},
HasIsland = o.Island ~= false,
HasPremium = premium ~= nil, Premium = premium ~= nil and premium.Active == true, _premium = premium or {},
}, Window)
Library.Window = self
self.HasConfigs = o.Configs ~= false
if self.HasConfigs then Configs.init(typeof(o.Configs) == "table" and o.Configs.Scope or nil) end
top.Titles.Title.Text = title
top.Titles.SubTitle.Text = o.SubTitle or ""
top.Logo.Glyph.Text = string.upper(string.sub(title, 1, 1))
card.Active = true
root.AnchorPoint = Vector2.new(0.5, 0)
self:_place()
local rest = Instance.new("Frame") -- where the pages that are not on show wait, see _showPage
rest.Name = "Rest"
rest.BackgroundTransparency = 1
rest.Visible = false
root.Scale:Clone().Parent = rest
rest.Parent = Gui
self.Rest = rest
local results = Gui.Templates.Page:Clone()
results.Name = "SearchResults"
results.Visible = false
results.Parent = self.Rest
local empty = Gui.Templates.SearchEmpty:Clone()
empty.Visible = false
empty.Parent = results
self.SearchPage = results
self:_watchCanvas(results)
local profile = card.TabBar.Profile
profile:FindFirstChild("Name").Text = LocalPlayer.DisplayName
profile.Sub.Text = "@" .. LocalPlayer.Name
profile.Avatar.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48", math.max(LocalPlayer.UserId, 1))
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
if o.Profile ~= false then
local named = typeof(o.Profile) == "table" and typeof(o.Profile.Game) == "string" and o.Profile.Game or nil
Usage.start(named)
if not named then
task.spawn(function() -- the name of the experience, when it can be looked up
local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
Usage.Game = ok and typeof(info) == "table" and typeof(info.Name) == "string" and info.Name ~= "" and info.Name or ("Place " .. game.PlaceId)
end)
end
self:_buildProfile()
end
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
function Library:GetIcons()
Icons.load()
return table.clone(Icons.Names)
end
function Library:Unload()
if Library.Unloaded then return end
Usage.tick()
Usage.save()
Library.Unloaded = true
for _, c in connections do c:Disconnect() end
table.clear(connections)
if Gui then Gui:Destroy() end
end
return Library
