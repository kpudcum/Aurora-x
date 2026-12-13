--[[
  AURORA X - ULTIMATE INTEGRATED SCRIPT (Mobile Optimized Edition)
  - Mobil cihazlar icin ekran olceklendirmesi ve baslangic boyutu optimize edildi.
]]

print("[Aurora] script basladi")

local __ok, __err = xpcall(function()

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Stats = game:GetService("Stats")

local lp = Players.LocalPlayer
local Aurora = {}

------------------------------------------------------------------ TEMA & RENKLER
local DEFAULT_T = {
	bg0 = Color3.fromRGB(20, 22, 33),
	bg1 = Color3.fromRGB(9, 10, 15),
	side = Color3.fromRGB(11, 12, 18),
	card = Color3.fromRGB(21, 24, 34),
	row = Color3.fromRGB(28, 32, 45),
	row2 = Color3.fromRGB(36, 41, 57),
	line = Color3.fromRGB(42, 47, 64),
	text = Color3.fromRGB(238, 241, 249),
	sub = Color3.fromRGB(152, 160, 184),
	dim = Color3.fromRGB(100, 108, 132),
	ok = Color3.fromRGB(74, 222, 155),
	warn = Color3.fromRGB(245, 185, 76),
	err = Color3.fromRGB(255, 107, 122),
	scroll = Color3.fromRGB(42, 47, 64),
}

local T = {}
for k, v in pairs(DEFAULT_T) do T[k] = v end

local ACCENTS = {
	Violet = Color3.fromRGB(139, 108, 255),
	Ocean = Color3.fromRGB(64, 160, 255),
	Mint = Color3.fromRGB(52, 214, 168),
	Rose = Color3.fromRGB(255, 94, 145),
	Amber = Color3.fromRGB(255, 176, 64),
	Crimson = Color3.fromRGB(225, 40, 65),
	Red = Color3.fromRGB(255, 70, 70),
	Orange = Color3.fromRGB(255, 120, 40),
	Gold = Color3.fromRGB(255, 205, 60),
	Lime = Color3.fromRGB(160, 235, 60),
	Emerald = Color3.fromRGB(30, 205, 105),
	Teal = Color3.fromRGB(20, 185, 170),
	Cyan = Color3.fromRGB(40, 220, 240),
	Sky = Color3.fromRGB(105, 185, 255),
	Blue = Color3.fromRGB(65, 110, 255),
	Indigo = Color3.fromRGB(105, 90, 240),
	Purple = Color3.fromRGB(180, 90, 255),
	Magenta = Color3.fromRGB(240, 60, 220),
	Pink = Color3.fromRGB(255, 135, 200),
	Silver = Color3.fromRGB(190, 198, 215),
	White = Color3.fromRGB(240, 240, 250),
}

local function shift(c)
	local h, s, v = c:ToHSV()
	return Color3.fromHSV((h + 0.09) % 1, s, v)
end

local accent = ACCENTS.Violet
local accent2 = shift(accent)
local savedAccent = accent
local hooks = {}
local themeHooks = {}
local isRainbowAccent = false

local function onAccent(fn)
	table.insert(hooks, fn)
	fn(accent, accent2)
end

local function onThemeChange(fn)
	table.insert(themeHooks, fn)
end

function Aurora:SetAccent(c, save)
	if type(c) == "string" then c = ACCENTS[c] end
	if typeof(c) ~= "Color3" then return end
	accent, accent2 = c, shift(c)
	if save then savedAccent = c end
	for _, fn in ipairs(hooks) do fn(accent, accent2) end
end

function Aurora:UpdateThemeColor(key, col)
	T[key] = col
	for _, fn in ipairs(themeHooks) do fn(key, col) end
end

function Aurora:ResetTheme()
	for k, v in pairs(DEFAULT_T) do
		T[k] = v
		for _, fn in ipairs(themeHooks) do fn(k, v) end
	end
	Aurora:SetAccent(ACCENTS.Violet, true)
end

------------------------------------------------------------------ DIL / LANGUAGE
-- Turkce -> Ingilizce sozlugu. Zaten Ingilizce olan metinler sozlukte yoksa oldugu gibi kalir.
local TR_EN = {
	["EMEGI GECENLER"] = "CREDITS",
	["Server Hop (rastgele)"] = "Server Hop (random)",
	["Server Hop (en bos sunucu)"] = "Server Hop (emptiest server)",
	["Apply Preset Time (gece/gunduz)"] = "Apply Preset Time (day/night)",
	["Sky Time (saat)"] = "Sky Time (hour)",
	["Menu Scale (Boyut)"] = "Menu Scale (Size)",
	["Go Back (onceki konum)"] = "Go Back (previous location)",
	["Theme Pack (renk + arka plan)"] = "Theme Pack (color + background)",
	["PC: Ctrl basili tut + tikla. Mobil: ekrana dokun."] = "PC: hold Ctrl + click. Mobile: tap the screen.",
	["Dokun: Toggle'da ac/kapat, Hold'da basili tut. Surukleyerek tasi."] = "Tap: toggles on/off in Toggle mode, hold in Hold mode. Drag to move.",
	["Emegi gecen"] = "Contributor",
	["Language"] = "Language",
	["Dil"] = "Language",
	["Arayuz dili"] = "Interface language",
	["Etiket ve baslik metinlerini aninda Turkce / Ingilizce arasinda degistirir."] = "Instantly switches labels and titles between Turkish and English.",
	["Davet linki kopyalandi."] = "Invite link copied.",
	["Aktif: AFK atilmayacaksin"] = "Active: you will not be kicked for AFK",
	["Gokyuzu sifirlandi"] = "Sky reset",
	["Sifirlandi"] = "Reset",
	["Tum tema renkleri ve arka planlar varsayilan ayarlara donduruldu."] = "All theme colors and backgrounds were restored to defaults.",
	["Dosya sistemi yok: kayitlar sadece bu oturumda kalir."] = "No file system: saves last only for this session.",
	["Config yuklendi"] = "Config loaded",
	["Config silindi"] = "Config deleted",
	["Config guncellendi"] = "Config updated",
	["Emin misin?"] = "Are you sure?",
	[" - tekrar basarak onayla"] = " - press again to confirm",
	["Once listeden bir config sec"] = "Select a config from the list first",
	["Config kaydedildi"] = "Config saved",
	["Kayitli config yok."] = "No saved config.",
	["Acilista sorma kapatildi. Settings > Config'ten tekrar acabilirsin."] = "Ask-on-open is off. You can turn it on again in Settings > Config.",
	["Ayni sunucuya yeniden baglaniliyor..."] = "Reconnecting to the same server...",
	["Rejoin basarisiz"] = "Rejoin failed",
	["Sunucu listesi alinamadi, rastgele sunucuya geciliyor"] = "Could not get server list, hopping to a random server",
	["Server hop basarisiz"] = "Server hop failed",
	["Karakter bulunamadi"] = "Character not found",
	["Oyuncu bulunamadi veya karakteri yok"] = "Player not found or has no character",
	["Once listeden bir oyuncuya dokun"] = "Tap a player in the list first",
	["Yakinda oyuncu yok"] = "No player nearby",
	["Oyuncu yok"] = "No players",
	["Once listeden bir oyuncu sec"] = "Select a player from the list first",
	["3 sayi gir: x y z"] = "Enter 3 numbers: x y z",
	["Koordinata isinlandin"] = "Teleported to coordinates",
	["Onceki konum yok"] = "No previous location",
	["Geri donuldu"] = "Went back",
	["Spawn noktasi bulunamadi"] = "Spawn point not found",
	["Spawn noktasina isinlandin"] = "Teleported to spawn",
	["Sunucuya geciliyor ("] = "Joining server (",
	[" oyuncu)"] = " players)",
	["Kaydedildi: "] = "Saved: ",
	["Kopyalandi: "] = "Copied: ",
	["Konum: "] = "Location: ",
	["Gokyuzu: "] = "Sky: ",
	[" ayar uygulandi"] = " settings applied",
	[" ayar, "] = " settings, ",
	[" acik ozellik"] = " features on",
	["Henuz kayitli config yok. Ozellikleri ac (ornek: ESP), isim yaz ve 'Save Current UI'a bas."] = "No saved config yet. Turn on some features (e.g. ESP), type a name and press 'Save Current UI'.",
	["KAYITLI CONFIG BULUNDU"] = "SAVED CONFIG FOUND",
	["Bu config'i simdi yuklemek istiyor musunuz?"] = "Do you want to load this config now?",
	["EVET, YUKLE"] = "YES, LOAD",
	["HAYIR"] = "NO",
	["Bir daha sorma"] = "Don't ask again",
}


-- Dil sabit Ingilizce: key Turkce ise TR_EN'den cevirir, zaten Ingilizce ise oldugu gibi kalir.
local Lang = "en" -- ESP envanter metinleri gibi birkac yer bu degere bakiyor, sabit "en" kalmali
local function T_(key)
	return TR_EN[key] or key
end

local function upperL(str)
	return string.upper(str)
end

-- Eskiden dil degisince etiketleri guncellemek icin kullanilirdi; dil artik sabit oldugundan no-op.
local function regT(obj, key, xform) end

------------------------------------------------------------------ YARDIMCILAR
local function tween(o, t, p, style, dir)
	local tw = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), p)
	tw:Play()
	return tw
end

local function new(class, props, kids)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	for _, c in ipairs(kids or {}) do c.Parent = o end
	return o
end

local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function stroke(c, t, tr)
	return new("UIStroke", { Color = c or T.line, Thickness = t or 1, Transparency = tr or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
end
local function pad(l, t, r, b)
	return new("UIPadding", { PaddingLeft = UDim.new(0, l), PaddingTop = UDim.new(0, t), PaddingRight = UDim.new(0, r), PaddingBottom = UDim.new(0, b) })
end
local function list(gap)
	return new("UIListLayout", { Padding = UDim.new(0, gap or 8), SortOrder = Enum.SortOrder.LayoutOrder })
end
local function label(p)
	p.BackgroundTransparency = 1
	p.Font = p.Font or Enum.Font.GothamMedium
	p.TextColor3 = p.TextColor3 or T.text
	p.TextSize = p.TextSize or 13
	p.TextXAlignment = p.TextXAlignment or Enum.TextXAlignment.Left
	local l = new("TextLabel", p)
	onThemeChange(function(k, c)
		if k == "text" and (p.TextColor3 == T.text or p.TextColor3 == nil) then l.TextColor3 = c end
		if (k == "sub" or k == "dim") and (p.TextColor3 == T.sub or p.TextColor3 == T.dim) then l.TextColor3 = c end
	end)
	return l
end
local function accentGrad(parent, rot)
	local g = new("UIGradient", { Rotation = rot or 0 })
	onAccent(function(a, b) g.Color = ColorSequence.new(a, b) end)
	g.Parent = parent
	return g
end

local function makeDrag(track, fn)
	local dragging = false
	local sf = nil
	track.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			sf = track:FindFirstAncestorOfClass("ScrollingFrame")
			if sf then sf.ScrollingEnabled = false end
			fn(math.clamp((i.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1))
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			fn(math.clamp((i.Position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1))
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
			if sf then sf.ScrollingEnabled = true sf = nil end
		end
	end)
end

------------------------------------------------------------------ SCREENGUI
local function getParent()
	local ok, ui = pcall(function() return gethui() end)
	if ok and ui then return ui end
	return lp:WaitForChild("PlayerGui")
end
local host = getParent()
local oldGui = host:FindFirstChild("AuroraX")
if oldGui then warn("[Aurora] eski pencere kapatildi (script ikinci kez calistirildi)") oldGui:Destroy() end

local gui = new("ScreenGui", { Name = "AuroraX", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100, IgnoreGuiInset = true })
gui.Parent = host

local conns = {}
gui.Destroying:Connect(function() for _, c in ipairs(conns) do c:Disconnect() end end)
-- panic icin oyunun orijinal degerleri
Aurora.Orig = { Gravity = workspace.Gravity, FOV = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70 }

------------------------------------------------------------------ BILDIRIMLER
local notifHolder = new("Frame", { Size = UDim2.new(0, 300, 1, -28), Position = UDim2.new(1, -316, 0, 14), BackgroundTransparency = 1 }, {
	new("UIListLayout", { Padding = UDim.new(0, 10), VerticalAlignment = Enum.VerticalAlignment.Bottom, SortOrder = Enum.SortOrder.LayoutOrder }),
})
notifHolder.Parent = gui

local notifN = 0
function Aurora:Notify(title, body, duration, kind)
	if not notifHolder.Parent then return end
	title = T_(tostring(title)); body = T_(tostring(body))
	duration = duration or 4
	notifN = notifN + 1
	local col = ({ success = T.ok, warn = T.warn, error = T.err })[kind]
	local glyph = ({ success = "+", warn = "!", error = "X" })[kind] or "i"

	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = notifN })
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(1.3, 0, 0, 0), BackgroundColor3 = T.card, BorderSizePixel = 0 }, {
		corner(14), pad(14, 12, 14, 12), list(8),
	})
	onThemeChange(function(k, c) if k == "card" then card.BackgroundColor3 = c end end)
	local edge = stroke(T.line)
	edge.Parent = card
	edge.Transparency = 0.35

	local head = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = 1 })
	local ic = new("Frame", { Size = UDim2.fromOffset(34, 34), BackgroundColor3 = col or accent, BorderSizePixel = 0 }, { corner(10) })
	ic.Parent = head
	label({ Text = glyph, Font = Enum.Font.GothamBlack, TextSize = 16, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) }).Parent = ic
	label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, -46, 0, 16), Position = UDim2.fromOffset(46, 1) }).Parent = head
	label({ Text = body, TextSize = 12, TextColor3 = T.sub, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -46, 0, 14), Position = UDim2.fromOffset(46, 19) }).Parent = head
	head.Parent = card

	local track = new("Frame", { Size = UDim2.new(1, 0, 0, 3), BackgroundColor3 = T.row2, BorderSizePixel = 0, LayoutOrder = 2 }, { corner(2) })
	onThemeChange(function(k, c) if k == "row2" then track.BackgroundColor3 = c end end)
	local bar = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = col or accent, BorderSizePixel = 0 }, { corner(2) })
	bar.Parent = track
	track.Parent = card

	-- rainbow aciksa bildirim rengi (cerceve, ikon, sure cubugu) de gokkusagi renginde akar; kapaliysa turune gore sabit renk
	local function paint(a)
		local c = (isRainbowAccent or not col) and a or col
		edge.Color = c; ic.BackgroundColor3 = c; bar.BackgroundColor3 = c
	end
	paint(accent)
	table.insert(hooks, paint)
	local function unhook()
		local ix = table.find(hooks, paint)
		if ix then table.remove(hooks, ix) end
	end

	card.Parent = holder
	holder.Parent = notifHolder
	tween(card, 0.45, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Back)
	tween(bar, duration, { Size = UDim2.new(0, 0, 1, 0) }, Enum.EasingStyle.Linear)
	task.delay(duration, function()
		if not card.Parent then unhook() return end
		tween(card, 0.35, { Position = UDim2.new(1.3, 0, 0, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In).Completed:Wait()
		unhook()
		holder:Destroy()
	end)
end

------------------------------------------------------------------ KONTROL KAYIT DEFTERI (config kaydet/yukle icin)
local CTL = { list = {}, map = {} }
local function regCtl(sid, lbl, kind, get, set)
	local k0 = sid .. "/" .. tostring(lbl)
	-- tema kontrolleri ayri yakalanir, config bolumunun kendisi kaydedilmez
	if sid == "Settings/Config" or sid == "Settings/Theme Packs & Backgrounds" or sid == "Settings/Theme Backgrounds"
		or k0 == "Settings/Appearance & Scale/Theme" or k0 == "Settings/Appearance & Scale/Custom accent" then
		return
	end
	local key, n = k0, 1
	while CTL.map[key] do
		n = n + 1
		key = k0 .. "#" .. n
	end
	local e = { key = key, kind = kind, get = get, set = set }
	CTL.map[key] = e
	table.insert(CTL.list, e)
end

------------------------------------------------------------------ PENCERE & UI MIMARISI
function Aurora:CreateWindow(titleText, subtitle)
	local Window = {}
	local tabs, tabBtns, rows = {}, {}, {}
	local W, H = 760, 500
	local TOP, STATUS, SIDE = 54, 28, 184

	local holder = new("Frame", { Name = "Holder", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1, Visible = false })
	
	-- MOBIL ICIN DUZENLENDI: Telefon ekranlarinda devasa durmamasi icin otomatik kucultme orani eklendi
	local isMobile = UIS.TouchEnabled and not UIS.MouseEnabled
	local initialScale = isMobile and 0.65 or 0.85
	local customScale = nil
	local uiscale = new("UIScale", { Scale = initialScale })
	uiscale.Parent = holder
	holder.Parent = gui

	local function fitScale()
		local vp = workspace.CurrentCamera.ViewportSize
		local s = math.min((vp.X - 24) / W, (vp.Y - 24) / H, vp.Y / 720)
		if isMobile then
			return math.clamp(s, 0.4, 0.75)
		end
		return math.max(0.4, math.min(3, s))
	end

	-- slider surukleme sirasinda her harekette tum arayuzu yeniden olceklemek takiliyordu (ve slider'in kendisi de oynuyordu):
	-- deger kisa bir duraklamadan sonra tek seferde, yumusak bir gecisle uygulanir
	local scaleTok = 0
	local function targetScale()
		return customScale or fitScale()
	end
	function Aurora:SetMenuScale(scaleVal)
		local target = math.clamp(scaleVal, 0.4, 1.5)
		customScale = target
		scaleTok = scaleTok + 1
		local my = scaleTok
		task.delay(0.12, function()
			if my == scaleTok and uiscale.Parent then tween(uiscale, 0.18, { Scale = target }, Enum.EasingStyle.Quad) end
		end)
	end
	function Aurora:GetMenuScale()
		return customScale or uiscale.Scale
	end

	new("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.new(1, 90, 1, 90),
		BackgroundTransparency = 1, Image = "rbxassetid://6014261993", ImageColor3 = Color3.new(0, 0, 0), ImageTransparency = 0.35,
		ScaleType = Enum.ScaleType.Slice, SliceCenter = Rect.new(49, 49, 450, 450), ZIndex = 0,
	}).Parent = holder

	local win = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1 })
	local bgLayer = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 0 }, { corner(18) })
	bgLayer.Parent = win
	
	local bgGrad = new("UIGradient", { Rotation = 90, Color = ColorSequence.new(T.bg0, T.bg1) })
	local bgBase = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { bgGrad })
	bgBase.Parent = bgLayer
	win.Parent = holder

	local blob1 = new("Frame", { Size = UDim2.fromOffset(380, 380), Position = UDim2.fromOffset(-140, -170), BackgroundTransparency = 0.9, BorderSizePixel = 0 }, { corner(190) })
	local blob2 = new("Frame", { Size = UDim2.fromOffset(340, 340), Position = UDim2.new(1, -180, 1, -150), BackgroundTransparency = 0.92, BorderSizePixel = 0 }, { corner(170) })
	onAccent(function(a, b) blob1.BackgroundColor3 = a blob2.BackgroundColor3 = b end)
	blob1.Parent, blob2.Parent = bgLayer, bgLayer

	local sideBar = new("Frame", { Size = UDim2.new(0, SIDE, 1, -TOP - STATUS), Position = UDim2.fromOffset(0, TOP), BackgroundColor3 = T.side, BackgroundTransparency = 0.25, BorderSizePixel = 0 })
	sideBar.Parent = bgLayer
	onThemeChange(function(k, c)
		if k == "side" then sideBar.BackgroundColor3 = c end
		if k == "bg0" or k == "bg1" then bgGrad.Color = ColorSequence.new(T.bg0, T.bg1) end
	end)

	local statusBar = new("Frame", { Size = UDim2.new(1, 0, 0, STATUS), Position = UDim2.new(0, 0, 1, -STATUS), BackgroundColor3 = T.bg1, BackgroundTransparency = 0.2, BorderSizePixel = 0 })
	statusBar.Parent = bgLayer
	onThemeChange(function(k, c) if k == "bg1" then statusBar.BackgroundColor3 = c end end)

	local border = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10 }, { corner(18) })
	local bStroke = stroke(Color3.new(1, 1, 1), 1.6, 0)
	local bGrad = new("UIGradient", { Rotation = 0 })
	onAccent(function(a, b)
		bGrad.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(0.3, T.line),
			ColorSequenceKeypoint.new(0.6, T.line), ColorSequenceKeypoint.new(1, b),
		})
	end)
	bGrad.Parent = bStroke
	bStroke.Parent = border
	border.Parent = holder
	table.insert(conns, RunService.Heartbeat:Connect(function()
		pcall(function()
			bGrad.Rotation = (os.clock() * 45) % 360
			if isRainbowAccent then
				local rc = Color3.fromHSV((os.clock() * 0.25) % 1, 0.85, 1)
				Aurora:SetAccent(rc, false)
			end
		end)
	end))

	------------------------------------------------ UST CUBUK
	local top = new("Frame", { Size = UDim2.new(1, 0, 0, TOP), BackgroundTransparency = 1, ZIndex = 2 })
	top.Parent = win
	local topDivider = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = T.line, BackgroundTransparency = 0.3, BorderSizePixel = 0 })
	topDivider.Parent = top
	onThemeChange(function(k, c) if k == "line" then topDivider.BackgroundColor3 = c end end)

	local logo = new("Frame", { Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(18, 11), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(10) })
	accentGrad(logo, 45)
	label({ Text = "A", Font = Enum.Font.GothamBlack, TextSize = 17, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) }).Parent = logo
	logo.Parent = top
	label({ Text = titleText or "Aurora X", Font = Enum.Font.GothamBold, TextSize = 16, Size = UDim2.fromOffset(180, 20), Position = UDim2.fromOffset(60, 9), TextColor3 = T.text }).Parent = top
	local subtitleLabel = label({ Text = subtitle or "v2.0", TextSize = 11, TextColor3 = T.dim, Size = UDim2.fromOffset(180, 14), Position = UDim2.fromOffset(60, 29) })
	subtitleLabel.Parent = top
	onThemeChange(function(k, c) if k == "dim" then subtitleLabel.TextColor3 = c end end)

	local searchBox = new("Frame", { Size = UDim2.fromOffset(210, 32), Position = UDim2.new(1, -330, 0, 11), BackgroundColor3 = T.row, BorderSizePixel = 0, ClipsDescendants = true }, { corner(10), stroke(T.line, 1, 0.3) })
	onThemeChange(function(k, c) if k == "row" then searchBox.BackgroundColor3 = c end end)
	label({ Text = "?", TextSize = 17, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 32) }).Parent = searchBox
	local search = new("TextBox", {
		Size = UDim2.new(1, -38, 1, 0), Position = UDim2.fromOffset(30, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = "Search features...",
		PlaceholderColor3 = T.dim, TextColor3 = T.text, Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		ClipsDescendants = true, TextWrapped = false, MultiLine = false,
	})
	search.Parent = searchBox
	searchBox.Parent = top
	local sStroke = searchBox:FindFirstChildOfClass("UIStroke")
	local sFocused = false
	search.Focused:Connect(function()
		sFocused = true
		tween(sStroke, 0.2, { Color = accent, Transparency = 0 })
	end)
	search.FocusLost:Connect(function()
		sFocused = false
		tween(sStroke, 0.2, { Color = T.line, Transparency = 0.3 })
	end)
	onAccent(function(a) if sFocused then sStroke.Color = a end end)
	onThemeChange(function(k, c) if k == "line" and not sFocused then sStroke.Color = c end end)

	local function topBtn(txt, x, hover)
		local b = new("TextButton", { Text = txt, Size = UDim2.fromOffset(32, 32), Position = UDim2.new(1, x, 0, 11), BackgroundColor3 = hover, BackgroundTransparency = 1, TextColor3 = T.sub, Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false }, { corner(10) })
		b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundTransparency = 0.6, TextColor3 = T.text }) end)
		b.MouseLeave:Connect(function() tween(b, 0.15, { BackgroundTransparency = 1, TextColor3 = T.sub }) end)
		b.Parent = top
		return b
	end
	local closeB = topBtn("X", -46, T.err)
	local minB = topBtn("-", -82, T.row2)

	------------------------------------------------ YAN MENU
	local side = new("Frame", { Size = UDim2.new(0, SIDE, 1, -TOP - STATUS), Position = UDim2.fromOffset(0, TOP), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2 })
	side.Parent = win
	local sideDivider = new("Frame", { Size = UDim2.new(0, 1, 1, -TOP - STATUS), Position = UDim2.fromOffset(SIDE, TOP), BackgroundColor3 = T.line, BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 2 })
	sideDivider.Parent = win
	onThemeChange(function(k, c) if k == "line" then sideDivider.BackgroundColor3 = c end end)

	-- sekme sayisi artinca profil kartinin altina girmesin: kaydirilabilir liste, profil kartindan once biter
	local tabList = new("ScrollingFrame", { Size = UDim2.new(1, 0, 1, -82), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ClipsDescendants = true, ElasticBehavior = Enum.ElasticBehavior.Never }, { pad(12, 10, 12, 8), list(4) })
	tabList.Parent = side

	local prof = new("Frame", { Size = UDim2.new(1, -20, 0, 56), Position = UDim2.new(0, 10, 1, -66), BackgroundColor3 = T.card, BorderSizePixel = 0 }, { corner(14), stroke(T.line, 1, 0.3) })
	onThemeChange(function(k, c) if k == "card" then prof.BackgroundColor3 = c end end)
	local av = new("ImageLabel", { Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(9, 9), BackgroundColor3 = T.row2, BorderSizePixel = 0, Image = "" }, { corner(19) })
	av.Parent = prof
	onThemeChange(function(k, c) if k == "row2" then av.BackgroundColor3 = c end end)
	local avRing = stroke(accent, 2)
	onAccent(function(a) avRing.Color = a end)
	avRing.Parent = av
	task.spawn(function()
		local ok, img = pcall(function() return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420) end)
		if ok then av.Image = img end
	end)
	label({ Text = lp.DisplayName, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = T.text, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -60, 0, 16), Position = UDim2.fromOffset(54, 10) }).Parent = prof
	local badge = new("Frame", { Size = UDim2.fromOffset(62, 16), Position = UDim2.fromOffset(54, 29), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(8) })
	accentGrad(badge, 0)
	label({ Text = "PREMIUM", Font = Enum.Font.GothamBlack, TextSize = 9, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) }).Parent = badge
	badge.Parent = prof
	prof.Parent = side

	------------------------------------------------ SAYFALAR
	local pagesHolder = new("Frame", { Size = UDim2.new(1, -SIDE - 1, 1, -TOP - STATUS), Position = UDim2.fromOffset(SIDE + 1, TOP), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 2 })
	pagesHolder.Parent = win

	------------------------------------------------ DURUM CUBUGU
	local sb = new("Frame", { Size = UDim2.new(1, 0, 0, STATUS), Position = UDim2.new(0, 0, 1, -STATUS), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3 })
	local sbDivider = new("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = T.line, BackgroundTransparency = 0.3, BorderSizePixel = 0 })
	sbDivider.Parent = sb
	onThemeChange(function(k, c) if k == "line" then sbDivider.BackgroundColor3 = c end end)

	local dot = new("Frame", { Size = UDim2.fromOffset(7, 7), Position = UDim2.fromOffset(16, 11), BackgroundColor3 = T.ok, BorderSizePixel = 0 }, { corner(4) })
	dot.Parent = sb
	task.spawn(function()
		while dot.Parent do
			tween(dot, 1, { BackgroundTransparency = 0.7 }, Enum.EasingStyle.Sine)
			task.wait(1)
			tween(dot, 1, { BackgroundTransparency = 0 }, Enum.EasingStyle.Sine)
			task.wait(1)
		end
	end)
	label({ Text = "Connected", Font = Enum.Font.GothamSemibold, TextSize = 11, TextColor3 = T.sub, Size = UDim2.fromOffset(80, STATUS), Position = UDim2.fromOffset(30, 0) }).Parent = sb
	local fpsL = label({ Text = "60 FPS", Font = Enum.Font.Code, TextSize = 11, TextColor3 = T.sub, Size = UDim2.fromOffset(70, STATUS), Position = UDim2.fromOffset(130, 0) })
	local pingL = label({ Text = "0 ms", Font = Enum.Font.Code, TextSize = 11, TextColor3 = T.sub, Size = UDim2.fromOffset(70, STATUS), Position = UDim2.fromOffset(205, 0) })
	local clockL = label({ Text = os.date("%H:%M"), Font = Enum.Font.Code, TextSize = 11, TextColor3 = T.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(60, STATUS), Position = UDim2.new(1, -76, 0, 0) })
	label({ Text = "RightShift / Mobile  -  hide", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.fromOffset(160, STATUS), Position = UDim2.new(1, -240, 0, 0) }).Parent = sb
	fpsL.Parent, pingL.Parent, clockL.Parent = sb, sb, sb
	sb.Parent = win
	do
		local frames, last = 0, os.clock()
		table.insert(conns, RunService.RenderStepped:Connect(function()
			frames = frames + 1
			local n = os.clock()
			if n - last >= 0.5 then
				fpsL.Text = string.format("%d FPS", math.floor(frames / (n - last) + 0.5))
				frames, last = 0, n
				local ok, p = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
				pingL.Text = ok and string.format("%d ms", math.floor(p + 0.5)) or "-- ms"
				clockL.Text = os.date("%H:%M")
			end
		end))
	end

	------------------------------------------------ SURUKLEME
	do
		local dragging, startPos, startIn
		top.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				dragging, startIn, startPos = true, i.Position, holder.Position
				i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then dragging = false end end)
			end
		end)
		UIS.InputChanged:Connect(function(i)
			if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - startIn
				holder.Position = UDim2.new(startPos.X.Scale, math.floor(startPos.X.Offset + d.X), startPos.Y.Scale, math.floor(startPos.Y.Offset + d.Y))
			end
		end)
	end

	------------------------------------------------ AC / KAPA & MOBIL LAUNCHER
	local lBase = math.min(2, math.max(1, fitScale()))
	local launcher = new("TextButton", { Name = "Launcher", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 20, 1, -20), Size = UDim2.fromOffset(56, 56), BackgroundColor3 = T.bg0, BorderSizePixel = 0, Visible = true, ZIndex = 20 }, { corner(18) })
	onThemeChange(function(k, c) if k == "bg0" then launcher.BackgroundColor3 = c end end)
	local lStroke = stroke(accent, 1.6, 0.1)
	onAccent(function(a) lStroke.Color = a end)
	lStroke.Parent = launcher
	local lScale = new("UIScale", { Scale = lBase })
	lScale.Parent = launcher
	local lLogo = new("Frame", { Size = UDim2.fromOffset(34, 34), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 21 }, { corner(11) })
	accentGrad(lLogo, 45)
	label({ Text = "A", Font = Enum.Font.GothamBlack, TextSize = 18, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 22 }).Parent = lLogo
	lLogo.Parent = launcher
	launcher.Parent = gui
	launcher.MouseEnter:Connect(function() tween(lScale, 0.15, { Scale = lBase * 1.1 }) end)
	launcher.MouseLeave:Connect(function() tween(lScale, 0.15, { Scale = lBase }) end)

	-- kutuyu basili tutup surukle (mouse ve dokunmatik)
	local lMoved = false
	do
		local ldrag, lstartIn, lstartPos = false, nil, nil
		launcher.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				ldrag, lMoved, lstartIn, lstartPos = true, false, i.Position, launcher.Position
				i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then ldrag = false end end)
			end
		end)
		table.insert(conns, UIS.InputChanged:Connect(function(i)
			if ldrag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
				local d = i.Position - lstartIn
				if not lMoved and d.Magnitude > 8 then lMoved = true end
				if lMoved then
					local vp = workspace.CurrentCamera.ViewportSize
					local sz = 58 * lScale.Scale
					local nx = math.clamp(lstartPos.X.Offset + d.X, 0, math.max(0, vp.X - sz))
					local ny = math.clamp(lstartPos.Y.Offset + d.Y, -math.max(0, vp.Y - sz), 0)
					launcher.Position = UDim2.new(lstartPos.X.Scale, math.floor(nx), lstartPos.Y.Scale, math.floor(ny))
				end
			end
		end))
	end

	local isOpen, snapped = false, false
	local function setOpen(v)
		isOpen = v
		if v then
			launcher.Visible = false
			if not snapped then
				snapped = true
				local vp = workspace.CurrentCamera.ViewportSize
				holder.Position = UDim2.fromOffset(math.floor(vp.X / 2), math.floor(vp.Y / 2))
			end
			holder.Visible = true
			tween(uiscale, 0.5, { Scale = targetScale() }, Enum.EasingStyle.Back)
			tween(bgLayer, 0.35, { GroupTransparency = 0 })
		else
			tween(uiscale, 0.25, { Scale = targetScale() * 0.88 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(bgLayer, 0.25, { GroupTransparency = 1 })
			task.delay(0.26, function() if not isOpen then holder.Visible = false end end)
		end
	end
	table.insert(conns, UIS.InputBegan:Connect(function(i, gp)
		if not gp and i.KeyCode == Enum.KeyCode.RightShift then setOpen(not isOpen) end
	end))
	closeB.MouseButton1Click:Connect(function()
		if Aurora.FCActive or os.clock() < (Aurora.NoClose or 0) then return end
		warn("[Aurora] X butonuna basildi, pencere kapatiliyor")
		setOpen(false)
		task.delay(0.3, function() gui:Destroy() end)
	end)
	minB.MouseButton1Click:Connect(function()
		if Aurora.FCActive or os.clock() < (Aurora.NoClose or 0) then return end
		setOpen(false)
		task.delay(0.27, function()
			if not isOpen then
				launcher.Visible = true
				lScale.Scale = 0.01
				tween(lScale, 0.35, { Scale = lBase }, Enum.EasingStyle.Back)
			end
		end)
	end)
	launcher.MouseButton1Click:Connect(function()
		if lMoved then lMoved = false return end -- surukleme tiklama sayilmasin
		setOpen(true)
	end)

	------------------------------------------------ ARAMA
	local searchToken = 0
	search:GetPropertyChangedSignal("Text"):Connect(function()
		-- cok uzun yazi kutudan tasmasin / fps dusurmesin: 32 karakterle sinirla
		if #search.Text > 32 then
			search.Text = string.sub(search.Text, 1, 32)
			return
		end
		-- her tusta tum satirlari taramak yerine kisa bir bekleme (debounce) ile bir kez filtrele
		searchToken = searchToken + 1
		local my = searchToken
		task.delay(0.12, function()
			if my ~= searchToken then return end
			local q = string.lower(search.Text)
			for _, r in ipairs(rows) do
				if r.frame.Parent then
					r.frame.Visible = q == "" or string.find(r.name, q, 1, true) ~= nil
				end
			end
		end)
	end)

	------------------------------------------------ SEKMELER
	local current, firstName
	local function selectTab(name)
		current = name
		for n, p in pairs(tabs) do
			if n ~= name then p.Visible = false end
		end
		local p = tabs[name]
		p.Position = UDim2.fromOffset(0, 14)
		p.Visible = true
		tween(p, 0.35, { Position = UDim2.fromOffset(0, 0) })
		for n, b in pairs(tabBtns) do
			local on = n == name
			b.bg.BackgroundColor3 = accent
			tween(b.bg, 0.25, { BackgroundTransparency = on and 0.82 or 1 })
			tween(b.text, 0.25, { TextColor3 = on and T.text or T.sub })
			tween(b.glyph, 0.25, { TextColor3 = on and accent or T.dim })
			tween(b.bar, 0.3, { Size = UDim2.fromOffset(3, on and 20 or 0), Position = UDim2.fromOffset(-12, on and 10 or 20) })
		end
	end

	onThemeChange(function()
		if current then
			for n, b in pairs(tabBtns) do
				local on = n == current
				b.bg.BackgroundColor3 = accent
				b.bg.BackgroundTransparency = on and 0.82 or 1
				b.text.TextColor3 = on and T.text or T.sub
				b.glyph.TextColor3 = on and accent or T.dim
			end
		end
	end)

	-- Sekme simgeleri: emoji/font yok, tamamen Frame ile cizilir ve tema/vurgu rengine uyar.
	-- Sekme adina gore secilir (adi icinde anahtar kelime gecenler de eslesir).
	local ICON_KEYS = {
		{ "home", "home" }, { "player", "player" }, { "server", "server" }, { "visual", "visuals" }, { "esp", "esp" },
		{ "aim", "aimbot" }, { "shoot", "aimbot" }, { "hit", "hitbox" }, { "reach", "hitbox" }, { "auto", "hitbox" }, { "setting", "settings" }, { "config", "settings" }, { "teleport", "teleport" },
		{ "grab", "grab" }, { "combat", "aimbot" }, { "toy", "hitbox" }, { "move", "teleport" },
	}
	local function tabIconKind(tabName)
		local lower = string.lower(tabName or "")
		for _, k in ipairs(ICON_KEYS) do
			if string.find(lower, k[1], 1, true) then return k[2] end
		end
		return nil
	end

	-- 20x20 alana simge cizer, renk degistirme fonksiyonu dondurur
	local function buildTabIcon(kind, parent)
		local fills, strokes = {}, {}
		local box = new("Frame", { Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1 })
		local function round(f, r)
			if r == "c" then
				new("UICorner", { CornerRadius = UDim.new(0.5, 0) }).Parent = f
			elseif r then
				new("UICorner", { CornerRadius = UDim.new(0, r) }).Parent = f
			end
		end
		local function rect(x, y, w, h, r, rot, alpha) -- dolu parca (alpha: yari saydam ikinci ton)
			local f = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = T.dim, BackgroundTransparency = alpha or 0, BorderSizePixel = 0, Rotation = rot or 0 })
			round(f, r)
			f.Parent = box
			table.insert(fills, f)
		end
		local function ring(x, y, w, h, r, thick, alpha) -- cizgi (ici bos) parca
			local f = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, BorderSizePixel = 0 })
			round(f, r)
			local st = new("UIStroke", { Thickness = thick or 1.6, Color = T.dim, Transparency = alpha or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
			st.Parent = f
			f.Parent = box
			table.insert(strokes, st)
		end

		if kind == "home" then
			rect(3, 9, 14, 9, 3, 0, 0.55)
			rect(5, 2.5, 10, 10, 2, 45)
			rect(8, 12, 4, 6, 1.5)
		elseif kind == "player" then
			rect(6.5, 1, 7, 7, "c")
			rect(3, 11, 14, 8, 4, 0, 0.55)
			ring(3, 11, 14, 8, 4, 1.4)
		elseif kind == "visuals" then
			ring(1, 4, 18, 12, 6, 1.6)
			ring(6.5, 6.5, 7, 7, "c", 1.4, 0.45)
			rect(8.5, 8.5, 3, 3, "c")
		elseif kind == "esp" then
			rect(1, 1, 6, 2, 1) rect(1, 1, 2, 6, 1)
			rect(13, 1, 6, 2, 1) rect(17, 1, 2, 6, 1)
			rect(1, 17, 6, 2, 1) rect(1, 13, 2, 6, 1)
			rect(13, 17, 6, 2, 1) rect(17, 13, 2, 6, 1)
			ring(6, 6, 8, 8, "c", 1.4, 0.5)
			rect(9, 9, 2, 2, "c")
		elseif kind == "aimbot" then
			ring(3, 3, 14, 14, "c", 1.6)
			ring(6.5, 6.5, 7, 7, "c", 1.2, 0.5)
			rect(9.2, 0, 1.6, 4, 1) rect(9.2, 16, 1.6, 4, 1)
			rect(0, 9.2, 4, 1.6, 1) rect(16, 9.2, 4, 1.6, 1)
			rect(9, 9, 2, 2, "c")
		elseif kind == "hitbox" then
			ring(7, 1.5, 11, 11, 2.5, 1.4, 0.5)
			rect(2, 7.5, 11, 11, 2.5, 0, 0.8)
			ring(2, 7.5, 11, 11, 2.5, 1.7)
		elseif kind == "teleport" then
			ring(4, 1, 12, 18, "c", 1.6)
			ring(7, 5, 6, 10, "c", 1.3, 0.5)
			rect(9, 9, 2, 2, "c")
			rect(0, 9, 3, 2, 1)
			rect(17, 9, 3, 2, 1, 0, 0.5)
		elseif kind == "settings" then
			rect(2, 3, 16, 2, 1, 0, 0.55) rect(2, 9, 16, 2, 1, 0, 0.55) rect(2, 15, 16, 2, 1, 0, 0.55)
			rect(10, 1, 6, 6, "c") rect(4, 7, 6, 6, "c") rect(11, 13, 6, 6, "c")
		elseif kind == "server" then
			rect(1, 1, 18, 5, 1.5, 0, 0.55) rect(1, 7.5, 18, 5, 1.5, 0, 0.55) rect(1, 14, 18, 5, 1.5, 0, 0.55)
			rect(15.3, 2.5, 2, 2, "c") rect(15.3, 9, 2, 2, "c") rect(15.3, 15.5, 2, 2, "c")
		elseif kind == "grab" then
			ring(2, 2, 16, 16, "c", 1.5, 0.45)
			rect(7, 7, 6, 6, "c")
			rect(9, 1, 2, 4, 1)
			rect(9, 15, 2, 4, 1)
			rect(1, 9, 4, 2, 1)
			rect(15, 9, 4, 2, 1)
		end

		box.Parent = parent
		return function(c)
			for _, f in ipairs(fills) do f.BackgroundColor3 = c end
			for _, st in ipairs(strokes) do st.Color = c end
		end
	end

	function Window:AddTab(name, glyph)
		local btn = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, AutoButtonColor = false, LayoutOrder = #tabList:GetChildren() })
		local bg = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = accent, BackgroundTransparency = 1, BorderSizePixel = 0 }, { corner(11) })
		onAccent(function(a) bg.BackgroundColor3 = a end)
		bg.Parent = btn
		local bar = new("Frame", { Size = UDim2.fromOffset(3, 0), Position = UDim2.fromOffset(-12, 20), BackgroundColor3 = accent, BorderSizePixel = 0 }, { corner(2) })
		onAccent(function(a) bar.BackgroundColor3 = a end)
		bar.Parent = btn
		local g = label({ Text = "", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(34, 40), Position = UDim2.fromOffset(4, 0) })
		g.Parent = btn
		local ikind = tabIconKind(name)
		if ikind then
			-- cizilmis simge: glyph etiketinin rengi (secili/degil/vurgu) simgeyi de boyar
			local setIc = buildTabIcon(ikind, g)
			setIc(g.TextColor3)
			g:GetPropertyChangedSignal("TextColor3"):Connect(function() setIc(g.TextColor3) end)
		else
			g.Text = (glyph and glyph ~= "" and glyph ~= "o") and glyph or string.upper(string.sub(name or "?", 1, 1))
		end
		local tx = label({ Text = T_(name), Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = T.sub, Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(40, 0) })
		tx.Parent = btn
		regT(tx, name)
		onAccent(function(a) if current == name then g.TextColor3 = a end end)
		btn.MouseEnter:Connect(function() if current ~= name then tween(bg, 0.15, { BackgroundTransparency = 0.93 }) end end)
		btn.MouseLeave:Connect(function() if current ~= name then tween(bg, 0.15, { BackgroundTransparency = 1 }) end end)
		btn.MouseButton1Click:Connect(function() selectTab(name) end)
		btn.Parent = tabList
		tabBtns[name] = { bg = bg, text = tx, glyph = g, bar = bar }

		local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ClipsDescendants = true })
		local scroll = new("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = T.scroll, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y }, { pad(18, 16, 18, 16), list(14) })
		onThemeChange(function(k, c) if k == "scroll" then scroll.ScrollBarImageColor3 = c end end)
		scroll.Parent = page
		page.Parent = pagesHolder
		tabs[name] = page
		if not firstName then
			firstName = name
			task.defer(selectTab, name)
		end

		local Tab = {}

		function Tab:AddSection(title, collapsed)
			local sid = name .. "/" .. title
			local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = T.card, BackgroundTransparency = 0.15, BorderSizePixel = 0, LayoutOrder = #scroll:GetChildren() }, { corner(14), stroke(T.line, 1, 0.35), list(0) })
			onThemeChange(function(k, c) if k == "card" then card.BackgroundColor3 = c end end)
			local head = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, AutoButtonColor = false, LayoutOrder = 0 })
			local dotS = new("Frame", { Size = UDim2.fromOffset(6, 6), Position = UDim2.fromOffset(16, 16), BackgroundColor3 = accent, BorderSizePixel = 0 }, { corner(3) })
			onAccent(function(a) dotS.BackgroundColor3 = a end)
			dotS.Parent = head
			local __trSec = label({ Text = upperL(T_(title)), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = T.sub, Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(30, 0) })
			__trSec.Parent = head
			regT(__trSec, title, upperL)
			local arrow = label({ Text = "v", TextSize = 13, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 38), Position = UDim2.new(1, -38, 0, 0) })
			arrow.Parent = head
			head.Parent = card
			local content = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 }, { pad(10, 0, 10, 10), list(6) })
			-- icerik, yuksekligi canli olculen bir kirpici (wrap) icinde durur: satirlar sonradan uzasa/gec yerlesse bile kirpilmaz
			local wrap = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = 1 })
			content.Parent = wrap
			wrap.Parent = card
			card.Parent = scroll
			-- kategori acma/kapama: her karede kirpici yuksekligi = ease * icerigin GERCEK yuksekligi (sabit bir olcuye bagli degil)
			local isOpen = not collapsed
			local anim = 0
			if collapsed then
				wrap.AutomaticSize = Enum.AutomaticSize.None
				wrap.Size = UDim2.new(1, 0, 0, 0)
				wrap.ClipsDescendants = true
				wrap.Visible = false
				arrow.Rotation = -90
			end
			local function settle(open)
				if open then
					wrap.AutomaticSize = Enum.AutomaticSize.Y
					wrap.Size = UDim2.new(1, 0, 0, 0)
					wrap.ClipsDescendants = false
				else
					wrap.Size = UDim2.new(1, 0, 0, 0)
					wrap.Visible = false
				end
			end
			head.MouseButton1Click:Connect(function()
				isOpen = not isOpen
				anim = anim + 1
				local my = anim
				local opening = isOpen
				tween(arrow, 0.22, { Rotation = opening and 0 or -90 }, Enum.EasingStyle.Quad)
				task.spawn(function()
					-- AbsoluteSize ekran pikselidir; menu UIScale ile kucultuldugu icin yerel birime cevrilir (yoksa son satir kirpilir)
					local function lh(px) return px / math.max(uiscale.Scale, 0.05) end
					local startH = lh(wrap.AbsoluteSize.Y)
					wrap.AutomaticSize = Enum.AutomaticSize.None
					wrap.ClipsDescendants = true
					if opening then
						wrap.Size = UDim2.new(1, 0, 0, startH)
						wrap.Visible = true
						-- ilk yerlesim/cizim takilmasi animasyonun icine binmesin: bir kare bekle
						RunService.Heartbeat:Wait()
					end
					local dur = opening and 0.28 or 0.22
					local t0 = os.clock()
					while my == anim do
						local a = math.min(1, (os.clock() - t0) / dur)
						local e = 1 - (1 - a) * (1 - a)
						local full = lh(content.AbsoluteSize.Y)
						local h = opening and (startH + (full - startH) * e) or (startH * (1 - e))
						wrap.Size = UDim2.new(1, 0, 0, math.floor(h + 0.5))
						if a >= 1 then break end
						RunService.Heartbeat:Wait()
					end
					if my == anim then settle(opening) end
				end)
			end)

			local Section = {}
			local order = 0

			local function row(h, name, class)
				order = order + 1
				local r = new(class or "Frame", { Size = UDim2.new(1, 0, 0, h or 40), BackgroundColor3 = T.row, BorderSizePixel = 0, LayoutOrder = order }, { corner(10) })
				onThemeChange(function(k, c) if k == "row" then r.BackgroundColor3 = c end end)
				r.Parent = content
				table.insert(rows, { frame = r, name = string.lower(name or "") })
				return r
			end
			local function hover(r)
				r.MouseEnter:Connect(function() tween(r, 0.15, { BackgroundColor3 = T.row2 }) end)
				r.MouseLeave:Connect(function() tween(r, 0.15, { BackgroundColor3 = T.row }) end)
			end

			function Section:AddLabel(t)
				local r = row(0, t)
				r.AutomaticSize = Enum.AutomaticSize.Y
				pad(6, 14, 6, 14).Parent = r
				local __trLb = label({ Text = T_(t), TextSize = 12, TextColor3 = T.sub, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextWrapped = true })
				__trLb.Parent = r
				regT(__trLb, t)
				return {
					Set = function(selfOrVal, val)
						local txt = (val ~= nil) and val or selfOrVal
						__trLb.Text = tostring(txt or "")
					end,
					Label = __trLb,
				}
			end

			-- Ozel icerik icin bos, otomatik boyutlanan kap (liste vb.)
			function Section:AddContainer()
				local r = row(0, "")
				r.BackgroundTransparency = 1
				r.AutomaticSize = Enum.AutomaticSize.Y
				r.Size = UDim2.new(1, 0, 0, 0)
				list(4).Parent = r
				return r
			end

			-- Tiklayinca verilen metni panoya kopyalayan kart (Discord daveti vb.)
			function Section:AddCopyCard(title, sub, copyText)
				local r = row(58, title .. " " .. sub)
				r.ClipsDescendants = true
				hover(r)
				local ic = new("Frame", { Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(12, 10), BackgroundColor3 = Color3.fromRGB(88, 101, 242), BorderSizePixel = 0 }, { corner(12) })
				new("Frame", { Size = UDim2.fromOffset(22, 15), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.45), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(7) }).Parent = ic
				new("Frame", { Size = UDim2.fromOffset(7, 7), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, -6, 0.45, 9), Rotation = 45, BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }).Parent = ic
				new("Frame", { Size = UDim2.fromOffset(4, 4), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, -4, 0.45, 0), BackgroundColor3 = Color3.fromRGB(88, 101, 242), BorderSizePixel = 0, ZIndex = 2 }, { corner(2) }).Parent = ic
				new("Frame", { Size = UDim2.fromOffset(4, 4), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 4, 0.45, 0), BackgroundColor3 = Color3.fromRGB(88, 101, 242), BorderSizePixel = 0, ZIndex = 2 }, { corner(2) }).Parent = ic
				ic.Parent = r
				label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 14, Size = UDim2.new(1, -170, 0, 20), Position = UDim2.fromOffset(60, 11) }).Parent = r
				label({ Text = sub, TextSize = 11, TextColor3 = T.dim, Size = UDim2.new(1, -170, 0, 16), Position = UDim2.fromOffset(60, 31) }).Parent = r
				local pill = new("Frame", { Size = UDim2.fromOffset(76, 26), Position = UDim2.new(1, -90, 0.5, -13), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(13) })
				accentGrad(pill, 0)
				local pillL = label({ Text = "COPY", Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) })
				pillL.Parent = pill
				pill.Parent = r
				local b = new("TextButton", { Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 5 })
				b.Parent = r
				local token = 0
				b.MouseButton1Click:Connect(function()
					local mp = UIS:GetMouseLocation()
					local rip = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(mp.X - r.AbsolutePosition.X, mp.Y - r.AbsolutePosition.Y), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = accent, BackgroundTransparency = 0.6, BorderSizePixel = 0 }, { corner(200) })
					rip.Parent = r
					tween(rip, 0.55, { Size = UDim2.fromOffset(300, 300), BackgroundTransparency = 1 }).Completed:Connect(function() rip:Destroy() end)
					local ok = pcall(function()
						local clip = setclipboard or toclipboard
						clip(copyText)
					end)
					token = token + 1
					local my = token
					if ok then
						pillL.Text = "COPIED"
						Aurora:Notify("Discord", "Invite link copied.", 3, "success")
					else
						pillL.Text = "LINK"
						Aurora:Notify("Discord", copyText, 8)
					end
					task.delay(1.5, function()
						if my == token then pillL.Text = "COPY" end
					end)
				end)
			end

			-- Emegi gecen kisi satiri (avatar rozeti + isim + etiket)
			function Section:AddCredit(name, role)
				local r = row(52, name .. " " .. (role or ""))
				hover(r)
				local av = new("Frame", { Size = UDim2.fromOffset(34, 34), Position = UDim2.fromOffset(12, 9), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(17) })
				accentGrad(av, 45)
				label({ Text = string.upper(string.sub(name, 1, 1)), Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) }).Parent = av
				av.Parent = r
				label({ Text = name, Font = Enum.Font.GothamBold, TextSize = 14, Size = UDim2.new(1, -150, 0, 20), Position = UDim2.fromOffset(56, 9) }).Parent = r
				label({ Text = role or "Contributor", TextSize = 11, TextColor3 = T.dim, Size = UDim2.new(1, -150, 0, 14), Position = UDim2.fromOffset(56, 29) }).Parent = r
				local tag = new("Frame", { Size = UDim2.fromOffset(60, 20), Position = UDim2.new(1, -74, 0.5, -10), BackgroundColor3 = accent, BackgroundTransparency = 0.8, BorderSizePixel = 0 }, { corner(10) })
				local tagL = label({ Text = "TEAM", Font = Enum.Font.GothamBlack, TextSize = 10, TextColor3 = accent, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) })
				tagL.Parent = tag
				onAccent(function(a)
					tag.BackgroundColor3 = a
					tagL.TextColor3 = a
				end)
				tag.Parent = r
			end

			function Section:AddButton(t, cb)
				local r = row(40, t)
				r.ClipsDescendants = true
				hover(r)
				local b = new("TextButton", { Text = T_(t), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = T.text, AutoButtonColor = false })
				b.Parent = r
				regT(b, t)
				label({ Text = ">", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 40), Position = UDim2.new(1, -34, 0, 0) }).Parent = r
				b.MouseButton1Click:Connect(function()
					local mp = UIS:GetMouseLocation()
					local rip = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(mp.X - r.AbsolutePosition.X, mp.Y - r.AbsolutePosition.Y), Size = UDim2.fromOffset(0, 0), BackgroundColor3 = accent, BackgroundTransparency = 0.6, BorderSizePixel = 0 }, { corner(200) })
					rip.Parent = r
					tween(rip, 0.55, { Size = UDim2.fromOffset(300, 300), BackgroundTransparency = 1 }).Completed:Connect(function() rip:Destroy() end)
					if cb then task.spawn(cb) end
				end)
			end

			function Section:AddToggle(t, default, cb)
				local state = default and true or false
				local r = row(40, t)
				hover(r)
				local __trTg = label({ Text = T_(t), Size = UDim2.new(1, -80, 1, 0), Position = UDim2.fromOffset(14, 0), TextColor3 = T.text })
				__trTg.Parent = r
				regT(__trTg, t)
				local pill = new("TextButton", { Text = "", Size = UDim2.fromOffset(42, 22), Position = UDim2.new(1, -56, 0.5, -11), BackgroundColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, BorderSizePixel = 0 }, { corner(11) })
				local pg = new("UIGradient", {})
				pg.Parent = pill
				local knob = new("Frame", { Size = UDim2.fromOffset(16, 16), Position = UDim2.fromOffset(3, 3), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(8) })
				knob.Parent = pill
				pill.Parent = r
				local function paint(anim)
					local d = anim and 0.2 or 0
					pg.Color = state and ColorSequence.new(accent, accent2) or ColorSequence.new(T.row2, T.row2)
					tween(knob, d, { Position = state and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }, Enum.EasingStyle.Back)
				end
				onAccent(function() paint(false) end)
				pill.MouseButton1Click:Connect(function()
					state = not state
					paint(true)
					if cb then task.spawn(cb, state) end
				end)
				local obj = {
					Set = function(v) state = v and true or false paint(true) if cb then task.spawn(cb, state) end end,
					Get = function() return state end,
				}
				regCtl(sid, t, "toggle", obj.Get, obj.Set)
				return obj
			end

			function Section:AddSlider(t, min, max, default, cb, step)
				step = step or 1
				local value = default or min
				local r = row(58, t)
				hover(r)
				local __trSl = label({ Text = T_(t), Size = UDim2.new(1, -100, 0, 28), Position = UDim2.fromOffset(14, 4), TextColor3 = T.text })
				__trSl.Parent = r
				regT(__trSl, t)
				local vbox = new("Frame", { Size = UDim2.fromOffset(54, 22), Position = UDim2.new(1, -68, 0, 7), BackgroundColor3 = T.bg1, BackgroundTransparency = 0.3, BorderSizePixel = 0 }, { corner(7) })
				onThemeChange(function(k, c) if k == "bg1" then vbox.BackgroundColor3 = c end end)
				local val = label({ Text = tostring(value), Font = Enum.Font.Code, TextSize = 12, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) })
				val.Parent = vbox
				vbox.Parent = r
				local track = new("Frame", { Size = UDim2.new(1, -28, 0, 6), Position = UDim2.fromOffset(14, 42), BackgroundColor3 = T.bg1, BorderSizePixel = 0 }, { corner(3) })
				onThemeChange(function(k, c) if k == "bg1" then track.BackgroundColor3 = c end end)
				local fill = new("Frame", { Size = UDim2.new((value - min) / (max - min), 0, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(3) })
				accentGrad(fill, 0)
				fill.Parent = track
				local knob = new("Frame", { Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(7) })
				local ks = stroke(accent, 3, 0.55)
				onAccent(function(a) ks.Color = a end)
				ks.Parent = knob
				knob.Parent = fill
				track.Parent = r
				local function setRel(rel, fire)
					value = math.floor((min + (max - min) * rel) / step + 0.5) * step
					value = math.clamp(value, min, max)
					local shown = step < 1 and string.format("%.2f", value) or tostring(value)
					val.Text = shown
					tween(fill, 0.08, { Size = UDim2.new((value - min) / (max - min), 0, 1, 0) })
					if fire and cb then cb(value) end
				end
				makeDrag(track, function(rel) setRel(rel, true) end)
				local obj = {
					Set = function(v) setRel((v - min) / (max - min), true) end,
					Get = function() return value end,
				}
				regCtl(sid, t, "slider", obj.Get, obj.Set)
				return obj
			end

			function Section:AddDropdown(t, options, default, cb)
				local current = default or options[1]
				local itemH, gap = 30, 3
				local openH = 40 + #options * (itemH + gap) + 6
				local r = row(40, t)
				r.ClipsDescendants = true
				local head = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, AutoButtonColor = false })
				head.Parent = r
				local __trDd = label({ Text = T_(t), Size = UDim2.new(0.5, 0, 1, 0), Position = UDim2.fromOffset(14, 0), TextColor3 = T.text })
				__trDd.Parent = head
				regT(__trDd, t)
				local cur = label({ Text = current, TextSize = 12, TextColor3 = T.sub, TextXAlignment = Enum.TextXAlignment.Right, Size = UDim2.new(0.5, -40, 1, 0), Position = UDim2.new(0.5, 0, 0, 0) })
				cur.Parent = head
				local arr = label({ Text = "v", TextSize = 12, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(26, 40), Position = UDim2.new(1, -30, 0, 0) })
				arr.Parent = head
				local opts = new("Frame", { Size = UDim2.new(1, -12, 0, #options * (itemH + gap)), Position = UDim2.fromOffset(6, 42), BackgroundTransparency = 1 }, { list(gap) })
				opts.Parent = r
				local btns = {}
				local function paintSel()
					for o, b in pairs(btns) do
						local sel = o == current
						tween(b, 0.15, { TextColor3 = sel and T.text or T.sub, BackgroundTransparency = sel and 0.75 or 1 })
					end
				end
				for _, o in ipairs(options) do
					local ob = new("TextButton", { Text = o, Size = UDim2.new(1, 0, 0, itemH), BackgroundColor3 = accent, BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = T.sub, AutoButtonColor = false }, { corner(8) })
					onAccent(function(a) ob.BackgroundColor3 = a end)
					ob.MouseButton1Click:Connect(function()
						current = o
						cur.Text = o
						paintSel()
						if cb then task.spawn(cb, o) end
					end)
					ob.Parent = opts
					btns[o] = ob
				end
				paintSel()
				local open = false
				head.MouseButton1Click:Connect(function()
					open = not open
					tween(r, 0.3, { Size = UDim2.new(1, 0, 0, open and openH or 40) })
					tween(arr, 0.25, { Rotation = open and 180 or 0 })
				end)
				local obj = {
					Get = function() return btns[current] and current or nil end,
					Set = function(v)
						if not btns[v] then return end
						current = v
						cur.Text = v
						paintSel()
						if cb then task.spawn(cb, v) end
					end,
				}
				regCtl(sid, t, "dropdown", obj.Get, obj.Set)
				return obj
			end

			function Section:AddKeybind(t, default, cb)
				local key = default
				local listening = false
				local r = row(40, t)
				hover(r)
				local __trKb = label({ Text = T_(t), Size = UDim2.new(1, -110, 1, 0), Position = UDim2.fromOffset(14, 0), TextColor3 = T.text })
				__trKb.Parent = r
				regT(__trKb, t)
				
				local function getBindName(b)
					if not b then return "None" end
					if type(b) == "table" then
						if b.kind == "mouse" then
							return (b.value == Enum.UserInputType.MouseButton2 and "Mouse 2") or (b.value == Enum.UserInputType.MouseButton3 and "Mouse 3") or "Mouse"
						elseif b.kind == "key" then
							return b.value.Name
						end
					elseif typeof(b) == "EnumItem" then
						return b.Name
					end
					return "None"
				end

				local kb = new("TextButton", { Text = getBindName(key), Size = UDim2.fromOffset(84, 26), Position = UDim2.new(1, -98, 0.5, -13), BackgroundColor3 = T.bg1, BackgroundTransparency = 0.3, Font = Enum.Font.Code, TextSize = 12, TextColor3 = T.sub, AutoButtonColor = false, BorderSizePixel = 0 }, { corner(8), stroke(T.line, 1, 0.3) })
				onThemeChange(function(k, c) if k == "bg1" then kb.BackgroundColor3 = c end end)
				kb.Parent = r
				
				kb.MouseButton1Click:Connect(function()
					if listening then return end
					listening = true
					Aurora._keyListening = true
					kb.Text = "..."
					kb.TextColor3 = accent
				end)

				table.insert(conns, UIS.InputBegan:Connect(function(i, gp)
					if listening then
						if i.UserInputType == Enum.UserInputType.Keyboard then
							if i.KeyCode ~= Enum.KeyCode.Escape and i.KeyCode ~= Enum.KeyCode.Unknown then
								listening = false
								Aurora._keyListening = false
								Aurora._keySkipUntil = os.clock() + 0.35
								key = { kind = "key", value = i.KeyCode }
								kb.Text = i.KeyCode.Name
								kb.TextColor3 = T.sub
								if cb then cb(key) end
							else
								listening = false
								Aurora._keyListening = false
								Aurora._keySkipUntil = os.clock() + 0.25
								kb.Text = getBindName(key)
								kb.TextColor3 = T.sub
							end
						elseif i.UserInputType == Enum.UserInputType.MouseButton2 or i.UserInputType == Enum.UserInputType.MouseButton3 then
							listening = false
							Aurora._keyListening = false
							Aurora._keySkipUntil = os.clock() + 0.35
							key = { kind = "mouse", value = i.UserInputType }
							kb.Text = (i.UserInputType == Enum.UserInputType.MouseButton2 and "Mouse 2") or "Mouse 3"
							kb.TextColor3 = T.sub
							if cb then cb(key) end
						end
					end
				end))
				local obj = {
					Get = function() return key end,
					Set = function(b)
						if type(b) ~= "table" or not b.value then return end
						key = b
						kb.Text = getBindName(key)
						if cb then task.spawn(cb, key) end
					end,
				}
				regCtl(sid, t, "keybind", obj.Get, obj.Set)
				return obj
			end

			function Section:AddColorPicker(t, default, cb)
				local h, s, v = (default or accent):ToHSV()
				local r = row(40, t)
				r.ClipsDescendants = true
				local head = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, AutoButtonColor = false })
				head.Parent = r
				local __trCp = label({ Text = T_(t), Size = UDim2.new(1, -80, 1, 0), Position = UDim2.fromOffset(14, 0), TextColor3 = T.text })
				__trCp.Parent = head
				regT(__trCp, t)
				local sw = new("Frame", { Size = UDim2.fromOffset(34, 20), Position = UDim2.new(1, -48, 0.5, -10), BackgroundColor3 = Color3.fromHSV(h, s, v), BorderSizePixel = 0 }, { corner(6), stroke(T.line, 1, 0.2) })
				sw.Parent = head
				local satG, valG
				-- doygunluk / parlaklik cubuklari secili tona gore renklenir
				local function tintBars()
					if satG then satG.Color = ColorSequence.new(Color3.fromHSV(h, 0, 1), Color3.fromHSV(h, 1, 1)) end
					if valG then valG.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromHSV(h, s, 1)) end
				end
				local function apply()
					local c = Color3.fromHSV(h, s, v)
					sw.BackgroundColor3 = c
					tintBars()
					if cb then cb(c) end
				end
				local function bar(y, seq, onRel)
					local grad = new("UIGradient", { Color = seq })
					local tr = new("Frame", { Size = UDim2.new(1, -28, 0, 10), Position = UDim2.fromOffset(14, y), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(5), grad })
					local k = new("Frame", { Size = UDim2.fromOffset(6, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(3), stroke(Color3.new(0, 0, 0), 1, 0.4) })
					k.Parent = tr
					tr.Parent = r
					makeDrag(tr, function(rel) k.Position = UDim2.fromScale(rel, 0.5) onRel(rel) end)
					return k, grad
				end
				local hueSeq = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)), ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
					ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)),
					ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)), ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
					ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1)),
				})
				local hueK = bar(48, hueSeq, function(rel) h = rel apply() end)
				hueK.Position = UDim2.fromScale(h, 0.5)
				local satK
				satK, satG = bar(70, ColorSequence.new(Color3.new(1, 1, 1), Color3.new(1, 0, 0)), function(rel) s = rel apply() end)
				satK.Position = UDim2.fromScale(s, 0.5)
				local valK
				valK, valG = bar(92, ColorSequence.new(Color3.new(0, 0, 0), Color3.new(1, 1, 1)), function(rel) v = rel apply() end)
				valK.Position = UDim2.fromScale(v, 0.5)
				tintBars()
				local open = false
				head.MouseButton1Click:Connect(function()
					open = not open
					tween(r, 0.3, { Size = UDim2.new(1, 0, 0, open and 120 or 40) })
				end)
				local obj = {
					Get = function() return Color3.fromHSV(h, s, v) end,
					Set = function(c)
						if typeof(c) ~= "Color3" then return end
						h, s, v = c:ToHSV()
						hueK.Position = UDim2.fromScale(h, 0.5)
						satK.Position = UDim2.fromScale(s, 0.5)
						valK.Position = UDim2.fromScale(v, 0.5)
						apply()
					end,
				}
				regCtl(sid, t, "color", obj.Get, obj.Set)
				return obj
			end

			function Section:AddTextbox(t, placeholder, cb)
				local r = row(40, t)
				hover(r)
				local __trTb = label({ Text = T_(t), Size = UDim2.new(0.45, 0, 1, 0), Position = UDim2.fromOffset(14, 0), TextColor3 = T.text })
				__trTb.Parent = r
				regT(__trTb, t)
				local tb = new("TextBox", { Size = UDim2.new(0.5, -20, 0, 26), Position = UDim2.new(0.5, 6, 0.5, -13), BackgroundColor3 = T.bg1, BackgroundTransparency = 0.3, BorderSizePixel = 0, Text = "", PlaceholderText = placeholder or "...", PlaceholderColor3 = T.dim, TextColor3 = T.text, Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false }, { corner(8), pad(10, 0, 10, 0), stroke(T.line, 1, 0.3) })
				onThemeChange(function(k, c) if k == "bg1" then tb.BackgroundColor3 = c end end)
				tb.Parent = r
				local st = tb:FindFirstChildOfClass("UIStroke")
				tb.Focused:Connect(function() tween(st, 0.2, { Color = accent, Transparency = 0 }) end)
				tb:GetPropertyChangedSignal("Text"):Connect(function()
					if cb then task.spawn(cb, tb.Text, false) end
				end)
				tb.FocusLost:Connect(function(enter)
					tween(st, 0.2, { Color = T.line, Transparency = 0.3 })
					if cb then task.spawn(cb, tb.Text, enter) end
				end)
			end

			return Section
		end

		function Tab:GetPage() return scroll end

		------------------------------------------------ DASHBOARD
		function Tab:AddDashboard()
			local MarketplaceService = game:GetService("MarketplaceService")
			local rnd = Random.new(7)

			local hero = new("Frame", { Size = UDim2.new(1, 0, 0, 176), BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = -100 })
			local decor = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0 }, { corner(18) })
			decor.Parent = hero
			local heroBg = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 })
			accentGrad(heroBg, 20)
			heroBg.Parent = decor
			new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0 }, {
				new("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 0.9) }) }),
			}).Parent = decor

			for i = 1, 16 do
				new("Frame", { Size = UDim2.new(0, 1, 1, 0), Position = UDim2.fromOffset(i * 40, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0 }).Parent = decor
			end
			for j = 1, 4 do
				new("Frame", { Size = UDim2.new(1, 0, 0, 1), Position = UDim2.fromOffset(0, j * 40), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.93, BorderSizePixel = 0 }).Parent = decor
			end

			local orbs = {}
			local function orb(size, x, y, ax, ay, sp, tr)
				local f = new("Frame", { Size = UDim2.fromOffset(size, size), Position = UDim2.fromOffset(x, y), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = tr, BorderSizePixel = 0 }, { corner(math.floor(size / 2)) })
				f.Parent = decor
				table.insert(orbs, { f, x, y, ax, ay, sp })
			end
			orb(130, 300, -40, 14, 10, 0.7, 0.88)
			orb(70, 190, 104, 10, 14, 0.9, 0.86)
			orb(46, 470, 24, 8, 8, 1.2, 0.8)
			table.insert(conns, RunService.Heartbeat:Connect(function()
				local t = os.clock()
				for _, o in ipairs(orbs) do
					pcall(function()
						o[1].Position = UDim2.fromOffset(o[2] + math.sin(t * o[6]) * o[4], o[3] + math.cos(t * o[6] * 0.8) * o[5])
					end)
				end
			end))

			for _ = 1, 22 do
				local sz = rnd:NextInteger(2, 3)
				new("Frame", { Size = UDim2.fromOffset(sz, sz), Position = UDim2.fromScale(rnd:NextNumber(), rnd:NextNumber()), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = rnd:NextNumber(0.4, 0.8), BorderSizePixel = 0 }, { corner(2) }).Parent = decor
			end

			new("Frame", { Size = UDim2.fromOffset(160, 160), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, BorderSizePixel = 0 }, { corner(80) }).Parent = decor
			local bust = new("ImageLabel", { Size = UDim2.fromOffset(176, 176), AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, 0), BackgroundTransparency = 1, Image = "", ZIndex = 3 })
			bust.Parent = hero
			task.spawn(function()
				local ok, img = pcall(function() return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420) end)
				if not ok then
					ok, img = pcall(function() return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420) end)
				end
				if ok and bust.Parent then bust.Image = img end
			end)

			local hr = tonumber(os.date("%H")) or 12
			local greet = hr < 5 and "GOOD NIGHT" or hr < 12 and "GOOD MORNING" or hr < 18 and "GOOD AFTERNOON" or "GOOD EVENING"
			label({ Text = greet, Font = Enum.Font.GothamBold, TextSize = 11, TextTransparency = 0.25, Size = UDim2.new(1, -230, 0, 14), Position = UDim2.fromOffset(24, 22), TextColor3 = T.text }).Parent = hero
			label({ Text = "Welcome back,", Font = Enum.Font.GothamMedium, TextSize = 14, TextTransparency = 0.1, Size = UDim2.new(1, -230, 0, 18), Position = UDim2.fromOffset(24, 40), TextColor3 = T.text }).Parent = hero
			label({ Text = lp.DisplayName, Font = Enum.Font.GothamBlack, TextSize = 30, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -230, 0, 38), Position = UDim2.fromOffset(24, 58), TextColor3 = T.text }).Parent = hero
			label({ Text = "Aurora X is ready. Pick a tab to get started.", TextSize = 12, TextTransparency = 0.15, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -230, 0, 16), Position = UDim2.fromOffset(24, 100), TextColor3 = T.text }).Parent = hero

			local function chip(txt, x, w)
				local c = new("Frame", { Size = UDim2.fromOffset(w, 24), Position = UDim2.fromOffset(x, 130), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.5, BorderSizePixel = 0 }, { corner(12) })
				label({ Text = txt, RichText = true, Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), TextColor3 = T.text }).Parent = c
				c.Parent = hero
			end
			chip('<font color="#4ADE9B">*</font>  ONLINE', 24, 84)
			chip("PREMIUM", 116, 76)
			chip("v2.0", 200, 52)
			hero.Parent = scroll

			local statsRow = new("Frame", { Size = UDim2.new(1, 0, 0, 92), BackgroundTransparency = 1, LayoutOrder = -99 }, {
				new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
			})
			statsRow.Parent = scroll

			local function statCard(title, order)
				local card = new("Frame", { Size = UDim2.new(1 / 3, -7, 1, 0), BackgroundColor3 = T.card, BackgroundTransparency = 0.15, BorderSizePixel = 0, LayoutOrder = order }, { corner(14), stroke(T.line, 1, 0.35) })
				onThemeChange(function(k, c) if k == "card" then card.BackgroundColor3 = c end end)
				label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.dim, Size = UDim2.new(1, -28, 0, 14), Position = UDim2.fromOffset(14, 12) }).Parent = card
				local value = label({ Text = "--", Font = Enum.Font.GothamBold, TextSize = 24, Size = UDim2.new(0.6, 0, 0, 30), Position = UDim2.fromOffset(14, 28), TextColor3 = T.text })
				value.Parent = card
				local sub = label({ Text = "", TextSize = 11, TextColor3 = T.dim, Size = UDim2.new(1, -28, 0, 14), Position = UDim2.fromOffset(14, 64) })
				sub.Parent = card
				local bars, hist = {}, {}
				for i = 1, 12 do
					hist[i] = 0
					local b = new("Frame", { Size = UDim2.fromOffset(4, 3), AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(1, -76 + (i - 1) * 6, 0, 56), BackgroundColor3 = accent, BorderSizePixel = 0 }, { corner(2) })
					onAccent(function(a) b.BackgroundColor3 = a end)
					b.Parent = card
					bars[i] = b
				end
				card.Parent = statsRow
				return function(txt, subTxt, norm)
					value.Text = txt
					sub.Text = subTxt
					table.remove(hist, 1)
					table.insert(hist, math.clamp(norm, 0, 1))
					for i = 1, 12 do
						bars[i].Size = UDim2.fromOffset(4, math.max(3, hist[i] * 36))
					end
				end
			end
			local setFps = statCard("FRAMERATE", 1)
			local setPing = statCard("LATENCY", 2)
			local setPlayers = statCard("PLAYERS", 3)

			local infoRow = new("Frame", { Size = UDim2.new(1, 0, 0, 176), BackgroundTransparency = 1, LayoutOrder = -98 }, {
				new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }),
			})
			infoRow.Parent = scroll

			local function infoCard(title, order)
				local card = new("Frame", { Size = UDim2.new(0.5, -5, 1, 0), BackgroundColor3 = T.card, BackgroundTransparency = 0.15, BorderSizePixel = 0, LayoutOrder = order }, { corner(14), stroke(T.line, 1, 0.35) })
				onThemeChange(function(k, c) if k == "card" then card.BackgroundColor3 = c end end)
				label({ Text = title, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.dim, Size = UDim2.new(1, -32, 0, 14), Position = UDim2.fromOffset(16, 12) }).Parent = card
				local idiv = new("Frame", { Size = UDim2.new(1, -32, 0, 1), Position = UDim2.fromOffset(16, 106), BackgroundColor3 = T.line, BackgroundTransparency = 0.3, BorderSizePixel = 0 })
				onThemeChange(function(k, c) if k == "line" then idiv.BackgroundColor3 = c end end)
				idiv.Parent = card
				card.Parent = infoRow
				return card
			end
			local function kv(card, y, k, v)
				label({ Text = k, TextSize = 12, TextColor3 = T.dim, Size = UDim2.new(0.5, -16, 0, 18), Position = UDim2.fromOffset(16, y) }).Parent = card
				local vl = label({ Text = tostring(v), Font = Enum.Font.GothamSemibold, TextSize = 12, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(0.5, -16, 0, 18), Position = UDim2.new(0.5, 0, 0, y) })
				vl.Parent = card
				return vl
			end

			local pc = infoCard("PLAYER PROFILE", 1)
			local pav = new("ImageLabel", { Size = UDim2.fromOffset(60, 60), Position = UDim2.fromOffset(16, 34), BackgroundColor3 = T.row2, BorderSizePixel = 0, Image = "" }, { corner(30) })
			onThemeChange(function(k, c) if k == "row2" then pav.BackgroundColor3 = c end end)
			local pring = stroke(accent, 2)
			onAccent(function(a) pring.Color = a end)
			pring.Parent = pav
			pav.Parent = pc
			task.spawn(function()
				local ok, img = pcall(function() return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420) end)
				if ok and pav.Parent then pav.Image = img end
			end)
			label({ Text = lp.DisplayName, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = T.text, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -96, 0, 20), Position = UDim2.fromOffset(88, 44) }).Parent = pc
			label({ Text = "@" .. lp.Name, TextSize = 12, TextColor3 = T.sub, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -96, 0, 16), Position = UDim2.fromOffset(88, 66) }).Parent = pc
			kv(pc, 114, "User ID", lp.UserId)
			kv(pc, 132, "Account age", lp.AccountAge .. " days")
			kv(pc, 150, "Membership", lp.MembershipType.Name)

			local gc = infoCard("CURRENT EXPERIENCE", 2)
			local gameIcon = new("ImageLabel", {
				Size = UDim2.fromOffset(60, 60),
				Position = UDim2.fromOffset(16, 34),
				BackgroundColor3 = T.row2,
				BorderSizePixel = 0,
				Image = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150"
			}, { corner(14) })
			gameIcon.Parent = gc
			onThemeChange(function(k, c)
				if k == "row2" then
					gameIcon.BackgroundColor3 = c
				end
			end)
			local gname = label({ Text = game.Name ~= "" and game.Name or "Unknown place", Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = T.text, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -96, 0, 20), Position = UDim2.fromOffset(88, 44) })
			gname.Parent = gc
			label({ Text = "Place " .. game.PlaceId, TextSize = 12, TextColor3 = T.sub, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -96, 0, 16), Position = UDim2.fromOffset(88, 66) }).Parent = gc
			task.spawn(function()
				local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
				if ok and info and info.Name and gname.Parent then gname.Text = info.Name end
			end)
			kv(gc, 114, "Server", game.JobId ~= "" and string.sub(game.JobId, 1, 8) or "Studio")
			local gPlayers = kv(gc, 132, "Players", "")
			kv(gc, 150, "Version", game.PlaceVersion)

			local frames, last = 0, os.clock()
			table.insert(conns, RunService.RenderStepped:Connect(function()
				frames = frames + 1
				local n = os.clock()
				if n - last < 0.5 then return end
				local fps = frames / (n - last)
				frames, last = 0, n
				setFps(string.format("%d", math.floor(fps + 0.5)), "frames per second", fps / 60)
				local ok, p = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
				if ok then
					setPing(string.format("%d ms", math.floor(p + 0.5)), "server latency", 1 - p / 300)
				else
					setPing("-- ms", "server latency", 0)
				end
				local count, max = #Players:GetPlayers(), Players.MaxPlayers
				setPlayers(tostring(count), "of " .. max .. " slots", count / math.max(1, max))
				gPlayers.Text = count .. " / " .. max
			end))
		end

		return Tab
	end

	function Window:Open()
		local splash = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 170), BackgroundColor3 = T.bg0, BorderSizePixel = 0 }, { corner(20), stroke(accent, 1.5, 0.2) })
		onThemeChange(function(k, c) if k == "bg0" then splash.BackgroundColor3 = c end end)
		local sScale = new("UIScale", { Scale = 0.6 })
		sScale.Parent = splash
		local sl = new("Frame", { Size = UDim2.fromOffset(52, 52), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(16) })
		accentGrad(sl, 45)
		label({ Text = "A", Font = Enum.Font.GothamBlack, TextSize = 28, TextColor3 = Color3.new(1, 1, 1), TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1) }).Parent = sl
		sl.Parent = splash
		label({ Text = string.upper(titleText or "Aurora X"), Font = Enum.Font.GothamBlack, TextSize = 15, TextColor3 = T.text, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 20), Position = UDim2.fromOffset(0, 84) }).Parent = splash
		local st = label({ Text = "Loading modules...", TextSize = 11, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 14), Position = UDim2.fromOffset(0, 106) })
		st.Parent = splash
		local tr = new("Frame", { Size = UDim2.new(1, -56, 0, 5), Position = UDim2.fromOffset(28, 136), BackgroundColor3 = T.bg1, BorderSizePixel = 0 }, { corner(3) })
		onThemeChange(function(k, c) if k == "bg1" then tr.BackgroundColor3 = c end end)
		local fl = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, { corner(3) })
		accentGrad(fl, 0)
		fl.Parent = tr
		tr.Parent = splash
		splash.Parent = gui

		tween(sScale, 0.5, { Scale = 1 }, Enum.EasingStyle.Back)
		task.spawn(function()
			local steps = { { "Loading modules...", 0.35 }, { "Applying theme...", 0.7 }, { "Almost there...", 1 } }
			for _, s in ipairs(steps) do
				st.Text = s[1]
				tween(fl, 0.4, { Size = UDim2.fromScale(s[2], 1) })
				task.wait(0.45)
			end
			tween(sScale, 0.3, { Scale = 0.8 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(splash, 0.3, { BackgroundTransparency = 1 })
			task.wait(0.25)
			splash:Destroy()
			setOpen(true)
			if Window.AfterOpen then task.spawn(Window.AfterOpen) end
		end)
	end

	Window.SetOpen = setOpen
	Window.IsOpen = function() return isOpen end
	Window.Instance = holder
	return Window
end

------------------------------------------------------------------ OYUNCU & VISUALS KONTROL ENFORCER
local customWalkSpeed = 16
local walkSpeedEnabled = false
local customJumpPower = 50
local jumpPowerEnabled = false

local enforcedClockTime = nil
local enforcedAmbient = nil

table.insert(conns, RunService.Heartbeat:Connect(function()
	local char = lp.Character
	if char then
		local hum = char:FindFirstChildOfClass("Humanoid")
		if hum then
			if walkSpeedEnabled and hum.WalkSpeed ~= customWalkSpeed then
				hum.WalkSpeed = customWalkSpeed
			end
			if jumpPowerEnabled and hum.JumpPower ~= customJumpPower then
				hum.UseJumpPower = true
				hum.JumpPower = customJumpPower
			end
		end
	end

	if enforcedClockTime then
		Lighting.ClockTime = enforcedClockTime
	end
	if enforcedAmbient then
		Lighting.Ambient = enforcedAmbient
	end
end))



------------------------------------------------------------------ CUSTOM SKY
local SkyAPI = (function()
	local function C(r, g, b) return Color3.fromRGB(r, g, b) end
	local SKY = { Name = "Default", Cur = nil, Particles = true, Density = 1, useTime = true, Detail = true, Shooting = true, Screen = true, Lightning = true, Sound = true, Thunder = true, Vol = 0.6, over = {} }
	local nebPart, nebLow, nebGlit, cloudOrig = nil, nil, nil, nil
	local shootT = 3
	local lastNeb = 0
	local orig = nil
	local hidden = {}
	local fxPart, fxEm = nil, nil
	local acc = 0

	local PRESETS = {
		Space = { time = 0, amb = C(8, 8, 28), out = C(25, 20, 60), top = C(90, 50, 220), bot = C(10, 10, 40), fog = C(4, 4, 18), fs = 0, fe = 100000, bri = 1, exp = 0.2,
			atmo = { d = 0, col = C(0, 0, 0), dec = C(0, 0, 0), gl = 0, hz = 0 }, tint = C(205, 195, 255), sat = 0.25, con = 0.15, cb = -0.02,
			bloom = { 0.9, 30, 1.4 }, rays = 0, stars = 5000, blank = true,
			fx = { rate = 25, c1 = C(255, 255, 255), c2 = C(170, 150, 255), size = 0.35, speed = 1.5, life = 12, acc = Vector3.new(0, 0, 0), light = 1, tr = 0.1, spread = 180, up = false } },
		Galaxy = { time = 0, amb = C(40, 15, 70), out = C(70, 25, 120), top = C(255, 80, 200), bot = C(40, 20, 120), fog = C(30, 10, 60), fs = 0, fe = 6000, bri = 1.2, exp = 0.1,
			atmo = { d = 0.1, col = C(160, 60, 220), dec = C(255, 90, 200), gl = 1, hz = 1 }, tint = C(255, 190, 255), sat = 0.35, con = 0.12, cb = 0,
			bloom = { 1.2, 40, 1.2 }, rays = 0, stars = 5000, blank = true,
			fx = { rate = 35, c1 = C(255, 120, 230), c2 = C(120, 160, 255), size = 0.45, speed = 2, life = 10, acc = Vector3.new(0, 0, 0), light = 1, tr = 0.1, spread = 180, up = false } },
		Snow = { time = 12, amb = C(150, 160, 175), out = C(180, 190, 205), top = C(220, 235, 255), bot = C(150, 165, 185), fog = C(215, 225, 238), fs = 20, fe = 600, bri = 2, exp = 0,
			atmo = { d = 0.4, col = C(215, 225, 240), dec = C(190, 205, 225), gl = 0.2, hz = 2 }, tint = C(225, 235, 255), sat = -0.15, con = 0.05, cb = 0.03,
			bloom = { 0.3, 20, 2 }, rays = 0, stars = 0,
			fx = { rate = 80, c1 = C(255, 255, 255), c2 = C(225, 240, 255), size = 0.4, speed = 8, life = 7, acc = Vector3.new(2, 0, 0), light = 0.3, tr = 0, spread = 20, up = false } },
		Rain = { time = 14, amb = C(110, 120, 135), out = C(130, 140, 155), top = C(130, 140, 155), bot = C(90, 100, 115), fog = C(120, 130, 145), fs = 20, fe = 700, bri = 1.2, exp = -0.1,
			atmo = { d = 0.6, col = C(125, 135, 150), dec = C(95, 105, 120), gl = 0, hz = 3 }, tint = C(200, 210, 225), sat = -0.3, con = 0.05, cb = -0.02,
			bloom = { 0.2, 20, 2 }, rays = 0, stars = 0,
			rain = { amount = 1, wind = 8, tint = C(195, 212, 235), lightning = false, distant = true } },
		Storm = { time = 17.6, amb = C(80, 90, 110), out = C(95, 105, 125), top = C(90, 100, 125), bot = C(50, 58, 75), fog = C(70, 78, 95), fs = 10, fe = 500, bri = 1, exp = -0.2,
			atmo = { d = 0.7, col = C(90, 98, 116), dec = C(60, 68, 85), gl = 0, hz = 3.5 }, tint = C(180, 195, 220), sat = -0.35, con = 0.1, cb = -0.04,
			bloom = { 0.2, 20, 2 }, rays = 0, stars = 0,
			rain = { amount = 1.7, wind = 26, tint = C(185, 205, 235), lightning = true } },
		Sunset = { time = 18.2, amb = C(150, 100, 90), out = C(210, 130, 90), top = C(255, 140, 70), bot = C(190, 90, 100), fog = C(255, 160, 100), fs = 60, fe = 1500, bri = 2.4, exp = 0.15,
			atmo = { d = 0.38, col = C(255, 170, 110), dec = C(255, 110, 70), gl = 1.5, hz = 1.5 }, tint = C(255, 225, 200), sat = 0.2, con = 0.1, cb = 0,
			bloom = { 0.6, 28, 1.6 }, rays = 0.25, stars = 0 },
		Dawn = { time = 6.1, amb = C(150, 140, 175), out = C(190, 170, 200), top = C(255, 190, 170), bot = C(170, 160, 200), fog = C(240, 200, 210), fs = 40, fe = 1200, bri = 2, exp = 0.05,
			atmo = { d = 0.33, col = C(250, 205, 215), dec = C(240, 170, 180), gl = 0.8, hz = 1.3 }, tint = C(255, 235, 240), sat = 0.1, con = 0.04, cb = 0.02,
			bloom = { 0.4, 24, 1.8 }, rays = 0.15, stars = 0 },
		Midnight = { time = 0, amb = C(30, 40, 80), out = C(45, 60, 110), top = C(60, 80, 160), bot = C(20, 25, 55), fog = C(15, 20, 45), fs = 50, fe = 1500, bri = 1.2, exp = -0.1,
			atmo = { d = 0.3, col = C(40, 55, 110), dec = C(25, 35, 80), gl = 0, hz = 1 }, tint = C(190, 205, 255), sat = -0.1, con = 0.1, cb = -0.02,
			bloom = { 0.4, 24, 1.8 }, rays = 0, stars = 3500 },
		Neon = { time = 0, amb = C(60, 20, 90), out = C(40, 60, 120), top = C(255, 40, 200), bot = C(40, 220, 255), fog = C(50, 10, 80), fs = 30, fe = 1200, bri = 1.6, exp = 0.15,
			atmo = { d = 0.3, col = C(255, 60, 210), dec = C(60, 220, 255), gl = 2, hz = 1.5 }, tint = C(255, 200, 255), sat = 0.5, con = 0.2, cb = 0,
			bloom = { 1.5, 40, 1 }, rays = 0, stars = 2500,
			fx = { rate = 30, c1 = C(255, 60, 220), c2 = C(60, 230, 255), size = 0.4, speed = 5, life = 8, acc = Vector3.new(0, 0, 0), light = 1, tr = 0.1, spread = 30, up = false } },
		BloodMoon = { time = 0, amb = C(110, 20, 25), out = C(140, 25, 30), top = C(220, 30, 30), bot = C(70, 10, 15), fog = C(80, 10, 15), fs = 30, fe = 900, bri = 1.4, exp = 0,
			atmo = { d = 0.42, col = C(180, 30, 30), dec = C(120, 15, 20), gl = 1, hz = 2 }, tint = C(255, 170, 170), sat = 0.1, con = 0.15, cb = -0.03,
			bloom = { 0.5, 24, 1.6 }, rays = 0, stars = 1500,
			fx = { rate = 22, c1 = C(255, 60, 40), c2 = C(140, 10, 10), size = 0.4, speed = 3, life = 9, acc = Vector3.new(0, 0, 0), light = 0.6, tr = 0.2, spread = 25, up = true } },
		Toxic = { time = 16, amb = C(50, 110, 40), out = C(80, 150, 50), top = C(150, 255, 60), bot = C(40, 90, 30), fog = C(90, 150, 40), fs = 20, fe = 700, bri = 1.8, exp = 0,
			atmo = { d = 0.45, col = C(140, 220, 60), dec = C(80, 160, 30), gl = 0.4, hz = 2.5 }, tint = C(220, 255, 190), sat = 0.2, con = 0.1, cb = 0,
			bloom = { 0.6, 24, 1.6 }, rays = 0, stars = 0,
			fx = { rate = 25, c1 = C(170, 255, 80), c2 = C(90, 200, 40), size = 0.5, speed = 2.5, life = 9, acc = Vector3.new(0, 0, 0), light = 0.6, tr = 0.2, spread = 30, up = true } },
		Aurora = { time = 0, amb = C(20, 70, 70), out = C(30, 110, 100), top = C(60, 255, 190), bot = C(30, 60, 120), fog = C(15, 50, 60), fs = 60, fe = 2000, bri = 1.5, exp = 0,
			atmo = { d = 0.25, col = C(70, 230, 190), dec = C(110, 90, 230), gl = 1.2, hz = 1 }, tint = C(200, 255, 235), sat = 0.3, con = 0.1, cb = 0,
			bloom = { 1, 34, 1.3 }, rays = 0, stars = 4500,
			fx = { rate = 18, c1 = C(90, 255, 200), c2 = C(140, 120, 255), size = 0.5, speed = 1.5, life = 12, acc = Vector3.new(1, 0, 0), light = 1, tr = 0.3, spread = 180, up = false } },
		Mist = { time = 9, amb = C(110, 125, 115), out = C(130, 145, 135), top = C(170, 190, 180), bot = C(110, 125, 118), fog = C(170, 185, 175), fs = 5, fe = 250, bri = 1.4, exp = -0.05,
			atmo = { d = 0.55, col = C(180, 195, 185), dec = C(150, 170, 160), gl = 0, hz = 3 }, tint = C(220, 235, 225), sat = -0.2, con = 0.05, cb = 0,
			bloom = { 0.2, 20, 2 }, rays = 0, stars = 0 },
		Volcano = { time = 19, amb = C(120, 50, 20), out = C(160, 60, 20), top = C(255, 90, 20), bot = C(90, 30, 15), fog = C(100, 35, 15), fs = 20, fe = 800, bri = 1.8, exp = 0.1,
			atmo = { d = 0.45, col = C(220, 90, 40), dec = C(150, 50, 20), gl = 1, hz = 2.5 }, tint = C(255, 195, 150), sat = 0.2, con = 0.15, cb = 0,
			bloom = { 0.8, 28, 1.4 }, rays = 0.1, stars = 0,
			fx = { rate = 40, c1 = C(255, 170, 40), c2 = C(255, 60, 10), size = 0.35, speed = 6, life = 6, acc = Vector3.new(1, 0, 0), light = 1, tr = 0.1, spread = 35, up = true } },
	}

	-- varsayilan mavi Roblox skybox'i hicbir gokyuzunde gorunmesin: tum renk atmosfer + bulut/nebula katmanlarindan gelir
	for _, pr in pairs(PRESETS) do pr.blank = true end

	-- Her gokyuzu icin: bulut (Clouds), gokyuzu yildiz/nebula katmani (buyuk parcacik dokusu), gunes/ay boyutu
	local DETAIL = {
		Space = { cover = 0, den = 0, col = C(255, 255, 255), c1 = C(110, 60, 255), c2 = C(255, 70, 200), c3 = C(70, 50, 200), rate = 0.7, size = 380, tr = 0.86, light = 1, h = 650, moon = 28 },
		Galaxy = { cover = 0, den = 0, col = C(255, 255, 255), c1 = C(255, 70, 200), c2 = C(80, 120, 255), c3 = C(170, 60, 255), rate = 0.9, size = 420, tr = 0.82, light = 1, h = 650, moon = 35 },
		Snow = { cover = 0.9, den = 0.85, col = C(215, 225, 240), c1 = C(235, 240, 250), c2 = C(200, 210, 225), c3 = C(190, 220, 255), rate = 0.6, size = 340, tr = 0.88, light = 0.1, h = 550, sun = 14 },
		Rain = { cover = 1, den = 1, col = C(75, 82, 96), c1 = C(95, 105, 122), c2 = C(60, 68, 82), c3 = C(80, 90, 105), rate = 0.9, size = 420, tr = 0.7, light = 0, flat = true, h = 450, sun = 6 },
		Storm = { cover = 1, den = 1, col = C(45, 50, 62), c1 = C(60, 68, 85), c2 = C(30, 35, 48), c3 = C(50, 58, 72), rate = 1, size = 440, tr = 0.65, light = 0, flat = true, h = 450, sun = 6 },
		Sunset = { cover = 0.6, den = 0.7, col = C(255, 160, 110), c1 = C(255, 140, 80), c2 = C(255, 90, 140), c3 = C(255, 190, 110), rate = 0.6, size = 360, tr = 0.86, light = 0.6, h = 450, sun = 40 },
		Dawn = { cover = 0.5, den = 0.6, col = C(255, 205, 200), c1 = C(255, 200, 170), c2 = C(200, 170, 230), c3 = C(255, 160, 200), rate = 0.5, size = 330, tr = 0.88, light = 0.5, h = 500, sun = 32 },
		Midnight = { cover = 0.35, den = 0.5, col = C(70, 85, 140), c1 = C(60, 80, 170), c2 = C(30, 40, 100), c3 = C(40, 60, 150), rate = 0.5, size = 340, tr = 0.88, light = 0.8, h = 600, moon = 24 },
		Neon = { cover = 0.3, den = 0.6, col = C(255, 80, 220), c1 = C(255, 60, 220), c2 = C(60, 230, 255), c3 = C(150, 90, 255), rate = 1, size = 360, tr = 0.8, light = 1, h = 600, moon = 18 },
		BloodMoon = { cover = 0.5, den = 0.8, col = C(120, 20, 25), c1 = C(200, 30, 30), c2 = C(90, 10, 20), c3 = C(255, 60, 40), rate = 0.6, size = 360, tr = 0.84, light = 0.9, h = 600, moon = 48 },
		Toxic = { cover = 0.7, den = 0.8, col = C(120, 190, 50), c1 = C(150, 255, 70), c2 = C(70, 150, 30), c3 = C(200, 255, 60), rate = 0.7, size = 340, tr = 0.86, light = 0.7, h = 500, sun = 18 },
		Aurora = { cover = 0.15, den = 0.3, col = C(150, 230, 200), c1 = C(70, 255, 190), c2 = C(150, 110, 255), c3 = C(60, 200, 255), rate = 1.1, size = 300, tr = 0.78, light = 1, h = 520, moon = 14 },
		Mist = { cover = 1, den = 1, col = C(170, 185, 175), c1 = C(190, 200, 195), c2 = C(150, 165, 158), c3 = C(210, 225, 215), rate = 0.6, size = 400, tr = 0.86, light = 0.2, h = 450, sun = 10 },
		Volcano = { cover = 0.85, den = 0.9, col = C(60, 35, 30), c1 = C(255, 90, 30), c2 = C(70, 40, 35), c3 = C(255, 150, 30), rate = 0.7, size = 380, tr = 0.84, light = 0.6, h = 500, sun = 25 },
	}
	local ORDER = { "Default", "Space", "Galaxy", "Snow", "Rain", "Storm", "Sunset", "Dawn", "Midnight", "Neon", "BloodMoon", "Toxic", "Aurora", "Mist", "Volcano" }

	local function save()
		if orig then return end
		orig = { Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Top = Lighting.ColorShift_Top, Bot = Lighting.ColorShift_Bottom,
			FogColor = Lighting.FogColor, FogStart = Lighting.FogStart, FogEnd = Lighting.FogEnd, Brightness = Lighting.Brightness,
			Exposure = Lighting.ExposureCompensation, ClockTime = Lighting.ClockTime }
	end
	local function ensure(class, name)
		local o = Lighting:FindFirstChild(name)
		if o and not o:IsA(class) then o:Destroy() o = nil end
		if not o then
			o = Instance.new(class)
			o.Name = name
			o.Parent = Lighting
		end
		return o
	end
	local function hideForeign()
		for _, o in ipairs(Lighting:GetChildren()) do
			if (o:IsA("Sky") or o:IsA("Atmosphere")) and string.sub(o.Name, 1, 10) ~= "AuroraSky_" then
				table.insert(hidden, { o, o.Parent })
				o.Parent = nil
			end
		end
	end

	local function cloudsOf(create)
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if not terrain then return nil end
		local cl = terrain:FindFirstChildOfClass("Clouds")
		if not cl and create then
			cl = Instance.new("Clouds")
			cl.Name = "AuroraSky_Clouds"
			cl.Parent = terrain
		end
		return cl
	end
	local function unClouds()
		local cl = cloudsOf(false)
		if not cl then cloudOrig = nil return end
		if cl.Name == "AuroraSky_Clouds" then
			cl:Destroy()
		elseif cloudOrig and cloudOrig[1] == cl then
			pcall(function()
				cl.Cover, cl.Density, cl.Color, cl.Enabled = cloudOrig[2], cloudOrig[3], cloudOrig[4], cloudOrig[5]
			end)
		end
		cloudOrig = nil
	end
	local function applyClouds(dt)
		if not SKY.Detail or not dt then return end
		local cl = cloudsOf(true)
		if not cl then return end
		if cl.Name ~= "AuroraSky_Clouds" and not cloudOrig then
			cloudOrig = { cl, cl.Cover, cl.Density, cl.Color, cl.Enabled }
		end
		cl.Enabled = true
		cl.Cover = SKY.over.cover or dt.cover
		cl.Density = dt.den
		cl.Color = dt.col
	end

	local function nebClear()
		if nebPart then nebPart:Destroy() end
		nebPart, nebLow, nebGlit = nil, nil, nil
	end
	-- emitter ancak dunyaya (kameraya) baglandiktan sonra parcacik uretir: on doldurma bu yuzden parent'tan SONRA yapilir
	local function nebPrefill()
		for _, p in ipairs({ nebPart, nebLow, nebGlit }) do
			local em = p and p:FindFirstChildOfClass("ParticleEmitter")
			if em then pcall(function() em:Emit(math.floor(em.Rate * 12)) end) end
		end
	end
	local function nebBuild(dt)
		nebClear()
		if not dt or not SKY.Detail then return end
		local function layer(name, sx, sy, rateMul, sizeMul, tr, ca, cb)
			local part = Instance.new("Part")
			part.Name = name
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.CastShadow = false
			part.Transparency = 1
			part.Size = Vector3.new(sx, sy, sx)
			local em = Instance.new("ParticleEmitter")
			em.Texture = "rbxasset://textures/particles/smoke_main.dds"
			local mid = dt.c3 or ca:Lerp(cb, 0.5)
			em.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, ca), ColorSequenceKeypoint.new(0.5, mid), ColorSequenceKeypoint.new(1, cb) })
			local sz = dt.size * sizeMul
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, sz, sz * 0.4), NumberSequenceKeypoint.new(1, sz, sz * 0.4) })
			em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, tr), NumberSequenceKeypoint.new(0.75, tr), NumberSequenceKeypoint.new(1, 1) })
			em.Lifetime = NumberRange.new(16, 28)
			em.Speed = NumberRange.new(0, 0.4)
			em.Rate = dt.rate * rateMul
			em.Rotation = NumberRange.new(0, 360)
			em.RotSpeed = NumberRange.new(-1, 1)
			em.LightEmission = dt.flat and dt.light or math.max(dt.light, 0.5)
			em.LightInfluence = 0
			em.LockedToPart = true
			em.Shape = Enum.ParticleEmitterShape.Box
			em.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			em.Parent = part
			return part
		end
		-- ust katman (tepe) + ufuk katmani: yakin ve belirgin renk, tum gokyuzunu boyar
		local top = layer("AuroraSkyNebula", 1300, 300, 3.2, 0.8, math.max(0.45, dt.tr - 0.3), dt.c1, dt.c2)
		top:SetAttribute("h", 300)
		top.Parent = workspace.CurrentCamera
		local low = layer("AuroraSkyNebulaLow", 1500, 50, 4, 0.7, math.max(0.4, dt.tr - 0.38), dt.c2, dt.c1)
		low.Parent = top
		-- gece gokyuzlerinde: parlayan yildiz tozu katmani
		local pp = PRESETS[SKY.Name]
		local gl = nil
		if pp and (SKY.over.stars or pp.stars or 0) > 0 then
			gl = Instance.new("Part")
			gl.Name = "AuroraSkyGlitter"
			gl.Anchored = true
			gl.CanCollide = false
			gl.CanQuery = false
			gl.CanTouch = false
			gl.CastShadow = false
			gl.Transparency = 1
			gl.Size = Vector3.new(1300, 500, 1300)
			local ge = Instance.new("ParticleEmitter")
			ge.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			ge.Color = ColorSequence.new(Color3.new(1, 1, 1), dt.c1:Lerp(Color3.new(1, 1, 1), 0.5))
			ge.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 10, 6), NumberSequenceKeypoint.new(1, 10, 6) })
			ge.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.1), NumberSequenceKeypoint.new(0.8, 0.1), NumberSequenceKeypoint.new(1, 1) })
			ge.Lifetime = NumberRange.new(10, 18)
			ge.Speed = NumberRange.new(0, 0.2)
			ge.Rate = 8
			ge.Rotation = NumberRange.new(0, 360)
			ge.RotSpeed = NumberRange.new(-20, 20)
			ge.LightEmission = 1
			ge.LightInfluence = 0
			ge.LockedToPart = true
			ge.Shape = Enum.ParticleEmitterShape.Box
			ge.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
			ge.Parent = gl
			gl.Parent = top
		end
		nebPart, nebLow, nebGlit = top, low, gl
		if top.Parent then nebPrefill() else top:SetAttribute("need", true) end
	end

	-- kayan yildiz: kameranin etrafinda rastgele bir yonde, uzakta hizla gecen parlak bir iz
	local function shoot()
		local cam = workspace.CurrentCamera
		if not cam then return end
		local cp = cam.CFrame.Position
		local ang = math.random() * math.pi * 2
		local startP = cp + Vector3.new(math.cos(ang) * 700, math.random(380, 650), math.sin(ang) * 700)
		local dir = Vector3.new(-math.sin(ang), -0.3, math.cos(ang)).Unit
		if math.random() < 0.5 then dir = -dir end
		local part = Instance.new("Part")
		part.Name = "AuroraShootingStar"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Transparency = 1
		part.Size = Vector3.new(2, 2, 2)
		part.Position = startP
		local a0 = Instance.new("Attachment")
		a0.Position = Vector3.new(0, 7, 0)
		a0.Parent = part
		local a1 = Instance.new("Attachment")
		a1.Position = Vector3.new(0, -7, 0)
		a1.Parent = part
		local tr = Instance.new("Trail")
		tr.Attachment0, tr.Attachment1 = a0, a1
		tr.Lifetime = 0.8
		tr.LightEmission = 1
		tr.LightInfluence = 0
		tr.FaceCamera = true
		tr.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 190, 255))
		tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) })
		tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
		tr.Parent = part
		part.Parent = cam
		tween(part, 0.9, { Position = startP + dir * 520 }, Enum.EasingStyle.Linear)
		task.delay(2, function() part:Destroy() end)
	end

	local function applyLight(p)
		local tm = SKY.over.time
		if tm == nil and SKY.useTime then tm = p.time end
		if tm ~= nil then
			Lighting.ClockTime = tm
			enforcedClockTime = tm
		else
			enforcedClockTime = nil
		end
		Lighting.FogEnd = 100000
		Lighting.FogStart = 0
		local a = ensure("Atmosphere", "AuroraSky_Atmo")
		a.Density = SKY.over.dens or (p.atmo.d > 0 and math.max(p.atmo.d, 0.5) or 0)
		a.Offset = p.atmo.d > 0 and 0.15 or 0
		a.Color = SKY.over.acol or p.atmo.col
		a.Decay = SKY.over.dec or p.atmo.dec
		a.Glare = p.atmo.gl
		a.Haze = p.atmo.hz
		for _, n in ipairs({ "AuroraSky_CC", "AuroraSky_Bloom", "AuroraSky_Rays" }) do
			local o = Lighting:FindFirstChild(n)
			if o then o:Destroy() end
		end
		local sk = Lighting:FindFirstChild("AuroraSky_Sky")
		if sk and sk:GetAttribute("blank") ~= (p.blank and true or false) then sk:Destroy() end
		sk = ensure("Sky", "AuroraSky_Sky")
		sk:SetAttribute("blank", p.blank and true or false)
		sk.StarCount = SKY.over.stars or p.stars or 0
		sk.CelestialBodiesShown = true
		local dt = DETAIL[SKY.Name]
		pcall(function()
			sk.SunAngularSize = dt and dt.sun or 21
			sk.MoonAngularSize = dt and dt.moon or 11
		end)
		pcall(applyClouds, dt)
		if p.blank then
			sk.SkyboxBk = "" sk.SkyboxDn = "" sk.SkyboxFt = "" sk.SkyboxLf = "" sk.SkyboxRt = "" sk.SkyboxUp = ""
		end
	end

	local function fxClear()
		if fxPart then fxPart:Destroy() end
		fxPart, fxEm = nil, nil
	end
	local function fxBuild(p)
		fxClear()
		if not p or not p.fx or not SKY.Particles then return end
		local f = p.fx
		local part = Instance.new("Part")
		part.Name = "AuroraSkyFX"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Transparency = 1
		part.Size = Vector3.new(80, 1, 80)
		local em = Instance.new("ParticleEmitter")
		em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
		em.Color = ColorSequence.new(f.c1, f.c2)
		em.Size = NumberSequence.new(f.size)
		em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, f.tr), NumberSequenceKeypoint.new(0.85, f.tr), NumberSequenceKeypoint.new(1, 1) })
		em.Lifetime = NumberRange.new(f.life * 0.8, f.life * 1.2)
		em.Speed = NumberRange.new(f.speed * 0.7, f.speed * 1.3)
		em.Rate = f.rate * SKY.Density
		em.Acceleration = f.acc
		em.EmissionDirection = f.up and Enum.NormalId.Top or Enum.NormalId.Bottom
		em.SpreadAngle = Vector2.new(f.spread, f.spread)
		em.Rotation = NumberRange.new(0, 360)
		em.RotSpeed = NumberRange.new(-60, 60)
		em.LightEmission = f.light
		em.LockedToPart = false
		em.Parent = part
		part.Parent = workspace.CurrentCamera
		fxPart, fxEm = part, em
		fxPart:SetAttribute("up", f.up and true or false)
	end

	------------------------------------------------ YAGMUR / FIRTINA: 3 katmanli dunya yagmuru + yere carpan damlalar + simsek + sesler + ekran efektleri
	local LITE = UIS.TouchEnabled and not UIS.MouseEnabled
	local rain = { thT = 25, folder = nil, layers = {}, splash = nil, gui = nil, root = nil, flash = nil, streaks = {}, drops = {}, cfg = nil, covered = false, chk = 0, spawn = 0, boltT = 6, rb = 0, lean = 0, gy = nil, exp0 = nil, gust = 0.5, sndT = 0, sndHold = 0, cellT = 55, lull = 20, sinceNear = 30 }
	local rainRP = RaycastParams.new()
	rainRP.FilterType = Enum.RaycastFilterType.Exclude
	rainRP.IgnoreWater = true

	-- yagmur/gok gurultusu sesleri ve yagmur/sicrama dokulari dosya olarak yazilip executor'un getcustomasset'i ile yuklenir
	local AUDIO = {
		rain = table.concat({
			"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ISsCgCgAAMAYpRRTyjBGpaRUGsaklFRKJSWllFKpIKTWUggVlNRaCiWjlFJqsVVQUiktxkpCKiW1WAAA2IEDANiBhVBoyEoAIA8AACBGKcacc05KyZhzDkIopVTMOeegk1Iy5hyEEEopGXMOQgellM5BCCGElFLnIIQQSkkphBBCCCWlVFIIIZSQUiqplBBKSSmlFEIIpRQAAFTgAAAQYKPI5gQjQYWGrAQAUgEADI6jaZqmWZ5nmpZkeZ7neZ4nmqZmWZ7neZ7neabJ8zxP9ERRNE2T6HmeKHqeKJomV/U8URRF01RNrux5oimKqqq68DzPM0VXdm14nieapuvKNmRZFFUVG2zbNF3VtW0bqKos27JtA1eWXdm2bQEA4AkOAEAFNqyOcFI0FlhoyEoAIAMAADAEIcaYUowxhBhjSjHGlBIAADDgAAAQYEIZKDRkRQAQBQAAOOecc84555xzzjnnnHPOOeecc84xxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYYY4wJANiJcADYibAQCg1ZCQCEAwAACCEEKZVSSiklU0opKaWUUkopmVJKSSillFJKKRlzUEoppZRSSumYlBJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZQCAEweHACgEmycYSXprHA0uNCQlQBAbgAAgBBzjkEIraXWSkmttdRaBx2DUlIqqZVWWmuppdA5KKGD0lpKLZXUUmsdhFBSSy2llFpLqbWUQuggpBBKSCmlllJprYWWSkoptdZSSq201koJJZQSQiillZRCSiWlVEoJoZQQSkollVRSKimlEkoJJYQUQiolpVJSSR2kVEJJqaRUSkkllJJCKSGVUkoqKYVUUikplVJCKSmlUEopJZVSQimplFJKKKmUUlJKpZRSUkkllVJCSqWUlEoppZRSUgqllFRSKSWFkkoqJZRSUkmllFJSKimVklIJoZRSSkihlJJSKaWklEoIpaRSSikppVJKSimUUkoooaSSSkmppJRSKqmUElIqKaWUUkqppFJKSaWkUEopAADowAEAIMCISgux04wrj8ARhQwTUAAAIAgAMBAhM4FAARQYyACAA4QEKQCgsMBQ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",
		}),
		th1 = table.concat({
			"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ISsCgCgAAMAYpRRTyjBGpaRUGsaklFRKJSWllFKpIKTWUggVlNRaCiWjlFJqsVVQUiktxkpCKiW1WAAA2IEDANiBhVBoyEoAIA8AACBGKcacc05KyZhzDkIopVTMOeegk1Iy5hyEEEopGXMOQgellM5BCCGElFLnIIQQSkkphBBCCCWlVFIIIZSQUiqplBBKSSmlFEIIpRQAAFTgAAAQYKPI5gQjQYWGrAQAUgEADI6jaZqmWZ5nmpZkeZ7neZ4nmqZmWZ7neZ7neabJ8zxP9ERRNE2T6HmeKHqeKJomV/U8URRF01RNrux5oimKqqq68DzPM0VXdm14nieapuvKNmRZFFUVG2zbNF3VtW0bqKos27JtA1eWXdm2bQEA4AkOAEAFNqyOcFI0FlhoyEoAIAMAADAEIcaYUowxhBhjSjHGlBIAADDgAAAQYEIZKDRkRQAQBQAAOOecc84555xzzjnnnHPOOeecc84xxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYYY4wJANiJcADYibAQCg1ZCQCEAwAACCEEKZVSSiklU0opKaWUUkopmVJKSSillFJKKRlzUEoppZRSSumYlBJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZQCAEweHACgEmycYSXprHA0uNCQlQBAbgAAgBBzjkEIraXWSkmttdRaBx2DUlIqqZVWWmuppdA5KKGD0lpKLZXUUmsdhFBSSy2llFpLqbWUQuggpBBKSCmlllJprYWWSkoptdZSSq201koJJZQSQiillZRCSiWlVEoJoZQQSkollVRSKimlEkoJJYQUQiolpVJSSR2kVEJJqaRUSkkllJJCKSGVUkoqKYVUUikplVJCKSmlUEopJZVSQimplFJKKKmUUlJKpZRSUkkllVJCSqWUlEoppZRSUgqllFRSKSWFkkoqJZRSUkmllFJSKimVklIJoZRSSkihlJJSKaWklEoIpaRSSikppVJKSimUUkoooaSSSkmppJRSKqmUElIqKaWUUkqppFJKSaWkUEopAADowAEAIMCISgux04wrj8ARhQwTUAAAIAgAMBAhM4FAARQYyACAA4QEKQCgsMBQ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",
		}),
		th2 = table.concat({
			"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ISsCgCgAAMAYpRRTyjBGpaRUGsaklFRKJSWllFKpIKTWUggVlNRaCiWjlFJqsVVQUiktxkpCKiW1WAAA2IEDANiBhVBoyEoAIA8AACBGKcacc05KyZhzDkIopVTMOeegk1Iy5hyEEEopGXMOQgellM5BCCGElFLnIIQQSkkphBBCCCWlVFIIIZSQUiqplBBKSSmlFEIIpRQAAFTgAAAQYKPI5gQjQYWGrAQAUgEADI6jaZqmWZ5nmpZkeZ7neZ4nmqZmWZ7neZ7neabJ8zxP9ERRNE2T6HmeKHqeKJomV/U8URRF01RNrux5oimKqqq68DzPM0VXdm14nieapuvKNmRZFFUVG2zbNF3VtW0bqKos27JtA1eWXdm2bQEA4AkOAEAFNqyOcFI0FlhoyEoAIAMAADAEIcaYUowxhBhjSjHGlBIAADDgAAAQYEIZKDRkRQAQBQAAOOecc84555xzzjnnnHPOOeecc84xxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYYY4wJANiJcADYibAQCg1ZCQCEAwAACCEEKZVSSiklU0opKaWUUkopmVJKSSillFJKKRlzUEoppZRSSumYlBJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZQCAEweHACgEmycYSXprHA0uNCQlQBAbgAAgBBzjkEIraXWSkmttdRaBx2DUlIqqZVWWmuppdA5KKGD0lpKLZXUUmsdhFBSSy2llFpLqbWUQuggpBBKSCmlllJprYWWSkoptdZSSq201koJJZQSQiillZRCSiWlVEoJoZQQSkollVRSKimlEkoJJYQUQiolpVJSSR2kVEJJqaRUSkkllJJCKSGVUkoqKYVUUikplVJCKSmlUEopJZVSQimplFJKKKmUUlJKpZRSUkkllVJCSqWUlEoppZRSUgqllFRSKSWFkkoqJZRSUkmllFJSKimVklIJoZRSSkihlJJSKaWklEoIpaRSSikppVJKSimUUkoooaSSSkmppJRSKqmUElIqKaWUUkqppFJKSaWkUEopAADowAEAIMCISgux04wrj8ARhQwTUAAAIAgAMBAhM4FAARQYyACAA4QEKQCgsMBQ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",
		}),
		th3 = table.concat({
			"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ISsCgCgAAMAYpRRTyjBGpaRUGsaklFRKJSWllFKpIKTWUggVlNRaCiWjlFJqsVVQUiktxkpCKiW1WAAA2IEDANiBhVBoyEoAIA8AACBGKcacc05KyZhzDkIopVTMOeegk1Iy5hyEEEopGXMOQgellM5BCCGElFLnIIQQSkkphBBCCCWlVFIIIZSQUiqplBBKSSmlFEIIpRQAAFTgAAAQYKPI5gQjQYWGrAQAUgEADI6jaZqmWZ5nmpZkeZ7neZ4nmqZmWZ7neZ7neabJ8zxP9ERRNE2T6HmeKHqeKJomV/U8URRF01RNrux5oimKqqq68DzPM0VXdm14nieapuvKNmRZFFUVG2zbNF3VtW0bqKos27JtA1eWXdm2bQEA4AkOAEAFNqyOcFI0FlhoyEoAIAMAADAEIcaYUowxhBhjSjHGlBIAADDgAAAQYEIZKDRkRQAQBQAAOOecc84555xzzjnnnHPOOeecc84xxhhjjDHGGGOMMcYYY4wxxhhjjDHGGGOMMcYYY4wJANiJcADYibAQCg1ZCQCEAwAACCEEKZVSSiklU0opKaWUUkopmVJKSSillFJKKRlzUEoppZRSSumYlBJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZQCAEweHACgEmycYSXprHA0uNCQlQBAbgAAgBBzjkEIraXWSkmttdRaBx2DUlIqqZVWWmuppdA5KKGD0lpKLZXUUmsdhFBSSy2llFpLqbWUQuggpBBKSCmlllJprYWWSkoptdZSSq201koJJZQSQiillZRCSiWlVEoJoZQQSkollVRSKimlEkoJJYQUQiolpVJSSR2kVEJJqaRUSkkllJJCKSGVUkoqKYVUUikplVJCKSmlUEopJZVSQimplFJKKKmUUlJKpZRSUkkllVJCSqWUlEoppZRSUgqllFRSKSWFkkoqJZRSUkmllFJSKimVklIJoZRSSkihlJJSKaWklEoIpaRSSikppVJKSimUUkoooaSSSkmppJRSKqmUElIqKaWUUkqppFJKSaWkUEopAADowAEAIMCISgux04wrj8ARhQwTUAAAIAgAMBAhM4FAARQYyACAA4QEKQCgsMBQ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",
		}),
		rainA = table.concat({
			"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",
		}),
		rainB = table.concat({
			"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",
		}),
		wind = table.concat({
			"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",
		}),
		thC = table.concat({
			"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",
		}),
		streak = table.concat({
			"iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAB80lEQVR42u3dO2oDQRAE0NpPIvD97+hcyJnaySKEET7A1GtwYIXWU3XNLMLbzMT0zu5PAIABwABgADAAGAAMAAYAA4ABwACw9mzXDwCmc06f/teMBIAAAANA26e/OgXOWAFKIAAAtBdAK0ACACABAJAAAEgA9wBFn/x6BBJAB4ibUB1AAgDgFABA4Zu/SwArAAAl0AqQAABUlr/9z2sDgAQAwCkAAAkAgFMAAFYAAFYAACu/+Xv7N4R0AB1AB7ACAAAAAACcAgCofxgEgBUAAAAAAAAAAAAUADgA8CzAswArQAIAAAAAAAAAgFMAAE4BAFgBAFgBAEgAAAAAYOkSeCiBEkACKIEASAAAJAAAbgIBkAAApOiLoUf7l0SVQAngIkgH0AEkgBUAgAQAwCkAACUQAB0AAB0AAB0AAB0AACsAAAAA0AEAWG//f+oAdf83yAqwAqwAK0ACSAD3AO4BrAAArAAAAACg6FHw+wrQASQAAG0l8FQCHQMdA60AK8A9AACVCXBKAMdAx0AdQALoAADoAADoAABIAAB0AABcBQPgYRAA7gEAkAAA6ACrfwpMeQya4mldAc8kjyTf1++P6zUAAAAAAACWnvkHwAAgAQAAAAAAAACgYbaZab0KviX5un6/J/lpLIGtAExcBRsADADl8wvQMzse+X3KRgAAAABJRU5ErkJggg",
		}),
		splash = table.concat({
			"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",
		}),
	}
	local B64M = {}
	do
		local alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
		for i = 1, 64 do B64M[string.byte(alpha, i)] = i - 1 end
	end
	local function b64dec(s)
		local out, n, len, i = {}, 0, #s, 1
		while i <= len do
			local a, b, c, d = string.byte(s, i, i + 3)
			a, b = B64M[a], B64M[b]
			c = c and B64M[c]
			d = d and B64M[d]
			n = n + 1
			if c == nil then
				out[n] = string.char(math.floor((a * 64 + b) / 16))
			elseif d == nil then
				local v = math.floor((a * 4096 + b * 64 + c) / 4)
				out[n] = string.char(math.floor(v / 256), v % 256)
			else
				local v = a * 262144 + b * 4096 + c * 64 + d
				out[n] = string.char(math.floor(v / 65536), math.floor(v / 256) % 256, v % 256)
			end
			i = i + 4
		end
		return table.concat(out)
	end
	local snd = { tried = false, ok = false, ids = {}, loop = nil, eq = nil }
	local function loadSnd()
		if snd.tried then return snd.ok end
		snd.tried = true
		snd.ok = pcall(function()
			local gca = getcustomasset or getsynasset
			if not (writefile and gca) then error("no file api") end
			local names = { rain = "AuroraX_rain2.ogg", th1 = "AuroraX_th1.ogg", th2 = "AuroraX_th2.ogg", th3 = "AuroraX_th3.ogg", rainA = "AuroraX_rainA3.ogg", rainB = "AuroraX_rainB3.ogg", wind = "AuroraX_wind3.ogg", thC = "AuroraX_thC3.ogg", streak = "AuroraX_streak.png", splash = "AuroraX_splash.png" }
			for k, fn in pairs(names) do
				writefile(fn, b64dec(AUDIO[k]))
				snd.ids[k] = gca(fn)
			end
		end)
		AUDIO = nil
		return snd.ok
	end
	local function volTarget()
		local amt = rain.cfg and rain.cfg.amount or 1
		return SKY.Vol * (amt >= 1.5 and 1 or 0.7) * (rain.covered and 0.35 or 1)
	end
	-- yagmur ses katmanlari: her biri ayri dongu; ses, esinti (gust) ve kapali alan durumuna gore ayarlanir
	snd.layers = {}
	local function layerVol(l)
		local gv
		if l.kind == "wind" then
			local wv = rain.cfg and rain.cfg.wind or 4
			gv = (0.3 + rain.gust * 1.0) * math.clamp(math.abs(wv) / 9, 0.3, 1.3)
		else
			gv = 0.78 + rain.gust * 0.42
		end
		return volTarget() * l.base * gv
	end
	local function retuneRain(t)
		for _, l in ipairs(snd.layers) do
			if l.s.Parent then
				local v = layerVol(l)
				if t then
					tween(l.s, t, { Volume = v })
					tween(l.eq, t, { HighGain = rain.covered and (l.kind == "wind" and -6 or -25) or 0 })
				else
					l.s.Volume = v
				end
			end
		end
	end
	local function stopRainSound()
		for _, l in ipairs(snd.layers) do
			local s = l.s
			tween(s, 0.6, { Volume = 0 })
			task.delay(0.7, function() s:Destroy() end)
		end
		snd.layers = {}
		snd.loop, snd.eq = nil, nil
	end
	local function addLayer(key, id, base, speed, kind)
		for _, l in ipairs(snd.layers) do if l.key == key then return end end
		local s = Instance.new("Sound")
		s.Name = "AuroraRain_" .. key
		s.SoundId = id
		s.Looped = true
		s.Volume = 0
		s.PlaybackSpeed = speed
		local eq = Instance.new("EqualizerSoundEffect")
		eq.HighGain = rain.covered and (kind == "wind" and -6 or -25) or 0
		eq.Parent = s
		local rv = Instance.new("ReverbSoundEffect")
		rv.DecayTime = 1.2
		rv.Density = 0.6
		rv.Diffusion = 0.7
		rv.DryLevel = 0
		rv.WetLevel = -14
		rv.Parent = s
		s.Parent = game:GetService("SoundService")
		local l = { key = key, s = s, eq = eq, base = base, kind = kind }
		table.insert(snd.layers, l)
		snd.loop, snd.eq = snd.layers[1].s, snd.layers[1].eq
		s:Play()
		tween(s, 1.8, { Volume = layerVol(l) })
	end
	-- yagmur: iki farkli uzunlukta dongu ust uste (tekrar belli olmaz) + ruzgar yatagi; yoksa eski kayit
	local function startRainSound()
		if not rain.cfg or not SKY.Sound or not loadSnd() then return end
		if snd.ids.rainA then addLayer("A", snd.ids.rainA, 1.0, 1.0, "rain") end
		if snd.ids.rainB then addLayer("B", snd.ids.rainB, 0.75, 1.03, "rain") end
		if snd.ids.wind then addLayer("W", snd.ids.wind, 0.6, 1.0, "wind") end
		if not snd.ids.rainA and snd.ids.rain then addLayer("O", snd.ids.rain, 1.0, 1.0, "rain") end
	end
	local shake = { amp = 0, on = false }
	local function stormShake(amp)
		shake.amp = math.max(shake.amp, amp)
		if shake.on then return end
		local ch = lp.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		shake.on = true
		local base = hum.CameraOffset
		task.spawn(function()
			while shake.amp > 0.01 and rain.cfg do
				shake.amp = shake.amp * 0.9
				local k = shake.amp
				hum.CameraOffset = base + Vector3.new((math.random() - 0.5) * 0.9 * k, (math.random() - 0.5) * 0.7 * k, 0)
				task.wait()
			end
			hum.CameraOffset = base
			shake.amp, shake.on = 0, false
		end)
	end
	local function playThunder(distant, dist, kind)
		if not SKY.Sound or not SKY.Thunder or not loadSnd() then return end
		dist = dist or (distant and 1500 or 700)
		local near = dist < 300
		local far = dist > 1000
		local keys
		if near then keys = { "th1", "th3" }
		elseif far then keys = { "th2" }
		else keys = { "th1", "th3", "th2" } end
		local pool = {}
		for _, k in ipairs(keys) do if snd.ids[k] then table.insert(pool, snd.ids[k]) end end
		if #pool == 0 then return end
		local function fire(id, vol, speed, delay)
			local s = Instance.new("Sound")
			s.SoundId = id
			s.Volume = math.clamp(SKY.Vol * vol, 0, 6) * (rain.covered and 0.55 or 1)
			s.PlaybackSpeed = speed
			local eq = Instance.new("EqualizerSoundEffect")
			eq.HighGain = near and -1 or (far and -16 or -9) -- havada yuksek frekanslar sonumlenir
			eq.MidGain = near and 0 or (far and -5 or -2)
			eq.LowGain = near and 5 or 3
			eq.Parent = s
			local rv = Instance.new("ReverbSoundEffect")
			rv.DecayTime = near and 2.6 or 5
			rv.Wetness = near and -5 or -2
			rv.Parent = s
			s.Parent = game:GetService("SoundService")
			task.delay(delay, function()
				s:Play()
				task.delay(18, function() s:Destroy() end)
			end)
		end
		local vol = near and 2.2 or (far and 0.8 or 1.3)
		-- cok yakin: once keskin catirti + bas vurusu, hemen ardindan gurultu
		if near and snd.ids.thC then
			pcall(stormShake, 0.55 + math.random() * 0.3)
			fire(snd.ids.thC, 2.8, 0.95 + math.random() * 0.1, 0)
			fire(pool[math.random(1, #pool)], vol * 0.9, 0.82 + math.random() * 0.08, 0.2 + math.random() * 0.15)
		else
			fire(pool[math.random(1, #pool)], vol, (far and 0.9 or 0.95) + math.random() * 0.14, 0)
			-- yuvarlanma yankisi: ikinci, daha alcak ve gecikmeli katman
			if not far and #pool > 1 and math.random() < 0.6 then
				fire(pool[math.random(1, #pool)], vol * 0.45, 0.76 + math.random() * 0.08, 0.9 + math.random() * 0.8)
			end
		end
	end

	-- ===== FIRTINA ISIGI: ekrana beyaz parlama yok; bulutlar, atmosfer, ortam isigi ve bloom icten parlar =====
	local storm = { n = 0, base = nil, bloom = nil, cc = nil }
	local C_FLASH = Color3.fromRGB(196, 210, 255)
	local function stormBegin()
		storm.n = storm.n + 1
		if storm.base then return end
		local cl = cloudsOf(false)
		local a = Lighting:FindFirstChild("AuroraSky_Atmo")
		storm.base = { cl = cl, clc = cl and cl.Color, a = a, ac = a and a.Color, ad = a and a.Decay, amb = Lighting.Ambient, oamb = Lighting.OutdoorAmbient }
		if not storm.bloom or not storm.bloom.Parent then
			local b = Instance.new("BloomEffect")
			b.Name = "AuroraStormBloom"
			b.Intensity = 0
			b.Size = 40
			b.Threshold = 0.9
			b.Parent = Lighting
			storm.bloom = b
		end
		if not storm.cc or not storm.cc.Parent then
			local c = Instance.new("ColorCorrectionEffect")
			c.Name = "AuroraStormCC"
			c.Parent = Lighting
			storm.cc = c
		end
	end
	local function stormSet(L, power, near)
		local b = storm.base
		if not b then return end
		local k = math.clamp(L * power, 0, 1.2)
		local k1 = math.clamp(k, 0, 1)
		if b.cl and b.cl.Parent and b.clc then b.cl.Color = b.clc:Lerp(C_FLASH, math.clamp(k * 0.95, 0, 1)) end
		if b.a and b.a.Parent and b.ac then
			b.a.Color = b.ac:Lerp(C_FLASH, math.clamp(k * 0.55, 0, 1))
			b.a.Decay = b.ad:Lerp(Color3.fromRGB(140, 160, 255), math.clamp(k * 0.5, 0, 1))
		end
		Lighting.OutdoorAmbient = b.oamb:Lerp(Color3.fromRGB(140, 155, 215), k1 * 0.62)
		Lighting.Ambient = b.amb:Lerp(Color3.fromRGB(130, 145, 205), k1 * 0.5)
		if storm.bloom then storm.bloom.Intensity = k * (near and 2.4 or 1.35) end
		-- yagmur damlalari simsegin isigini yakalar
		for _, l in ipairs(rain.layers) do
			if l.em.Parent then l.em.LightEmission = 0.25 + k1 * 0.75 end
		end
		if storm.cc then
			storm.cc.Brightness = k * (near and 0.17 or 0.075)
			storm.cc.Contrast = k * (near and 0.2 or 0.1)
			storm.cc.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(215, 228, 255), k1)
		end
	end
	local function stormEnd()
		storm.n = math.max(0, storm.n - 1)
		if storm.n > 0 then return end
		local b = storm.base
		storm.base = nil
		if b then
			pcall(function()
				if b.cl and b.cl.Parent and b.clc then b.cl.Color = b.clc end
				if b.a and b.a.Parent and b.ac then b.a.Color = b.ac b.a.Decay = b.ad end
				Lighting.OutdoorAmbient = b.oamb
				Lighting.Ambient = b.amb
			end)
		end
		if storm.bloom then storm.bloom.Intensity = 0 end
		for _, l in ipairs(rain.layers) do
			if l.em.Parent then l.em.LightEmission = 0.25 end
		end
		if storm.cc then
			storm.cc.Brightness, storm.cc.Contrast, storm.cc.TintColor = 0, 0, Color3.new(1, 1, 1)
		end
	end
	local function stormCleanup()
		storm.n = 1
		stormEnd()
		if storm.bloom then storm.bloom:Destroy() storm.bloom = nil end
		if storm.cc then storm.cc:Destroy() storm.cc = nil end
		local cam = workspace.CurrentCamera
		if cam then
			for _, o in ipairs(cam:GetChildren()) do
				if o.Name == "AuroraBolt" or o.Name == "AuroraStormBlob" then o:Destroy() end
			end
		end
	end

	local function rainClear()
		stopRainSound()
		stormCleanup()
		if rain.folder then rain.folder:Destroy() end
		if rain.gui then rain.gui:Destroy() end
		if rain.exp0 then
			Lighting.ExposureCompensation = rain.exp0
			rain.exp0 = nil
		end
		rain.folder, rain.splash, rain.gui, rain.root, rain.flash = nil, nil, nil, nil, nil
		rain.layers, rain.streaks, rain.drops, rain.cfg = {}, {}, {}, nil
	end
	gui.Destroying:Connect(rainClear)

	local function rainBuild(p)
		rainClear()
		if not p or not p.rain or not SKY.Particles then return end
		local c = p.rain
		rain.cfg = c
		rain.covered = false
		rain.gy = nil
		loadSnd()
		local texS = snd.ids.streak or "rbxasset://textures/particles/sparkles_main.dds"
		local texP = snd.ids.splash or "rbxasset://textures/particles/sparkles_main.dds"
		local k = math.min(2.2, SKY.Density * c.amount) * (LITE and 0.6 or 1)
		rain.exp0 = Lighting.ExposureCompensation

		local folder = Instance.new("Folder")
		folder.Name = "AuroraRainFX"
		folder.Parent = workspace.CurrentCamera
		rain.folder = folder
		local function mkPart(name, sx, sy)
			local part = Instance.new("Part")
			part.Name = name
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.CastShadow = false
			part.Transparency = 1
			part.Size = Vector3.new(sx, sy, sx)
			part.Parent = folder
			return part
		end
		-- yakin / orta / uzak: uc ayri katman derinlik hissi verir, yagmur golgesi gibi her yonde gorunur
		local function layer(name, area, height, rate, life, spd, size, env, tr)
			local part = mkPart(name, area, 1)
			local em = Instance.new("ParticleEmitter")
			em.Texture = texS
			em.Color = ColorSequence.new(c.tint)
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, size, env), NumberSequenceKeypoint.new(1, size, env) })
			em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.12, tr), NumberSequenceKeypoint.new(0.85, tr), NumberSequenceKeypoint.new(1, 1) })
			em.Lifetime = NumberRange.new(life * 0.9, life * 1.1)
			em.Speed = NumberRange.new(spd * 0.92, spd * 1.08)
			em.Acceleration = Vector3.new(c.wind, 0, c.wind * 0.3)
			em.EmissionDirection = Enum.NormalId.Bottom
			em.SpreadAngle = Vector2.new(1.5, 1.5)
			em.Rate = rate * k
			em.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
			em.LightEmission = 0.25
			em.LightInfluence = 0.5
			em.LockedToPart = false
			em.Parent = part
			table.insert(rain.layers, { part = part, em = em, h = height })
		end
		layer("Near", 46, 32, 520, 0.6, 68, 3.2, 0.8, 0.5)
		layer("Mid", 110, 44, 720, 0.95, 92, 6.5, 1.5, 0.62)
		layer("Far", 230, 58, 700, 1.4, 108, 11, 2.5, 0.74)

		-- yere carpan damlalarin halka seklindeki sicramalari (zemine yatay yatar)
		local sp = mkPart("Splash", 70, 0.2)
		local se = Instance.new("ParticleEmitter")
		se.Texture = texP
		se.Color = ColorSequence.new(c.tint)
		se.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(1, 2.1) })
		se.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.25), NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 1) })
		se.Lifetime = NumberRange.new(0.3, 0.5)
		se.Speed = NumberRange.new(0.05, 0.05)
		se.EmissionDirection = Enum.NormalId.Top
		se.SpreadAngle = Vector2.new(0, 0)
		se.Rate = 170 * k
		se.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		se.LightEmission = 0.2
		se.LightInfluence = 0.5
		se.LockedToPart = false
		se.Enabled = false
		se.Parent = sp
		rain.splash = { part = sp, em = se }

		-- ekran katmani: seyrek yagmur cizgileri + lens damlalari + simsek patlamasi
		local sg = Instance.new("ScreenGui")
		sg.Name = "AuroraRain"
		sg.ResetOnSpawn = false
		sg.IgnoreGuiInset = true
		sg.DisplayOrder = 90
		sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		local root = Instance.new("Frame")
		root.Size = UDim2.fromScale(1, 1)
		root.BackgroundTransparency = 1
		root.BorderSizePixel = 0
		root.Active = false
		root.Parent = sg
		local flash = Instance.new("Frame")
		flash.Size = UDim2.fromScale(1, 1)
		flash.BackgroundColor3 = Color3.fromRGB(225, 235, 255)
		flash.BackgroundTransparency = 1
		flash.BorderSizePixel = 0
		flash.ZIndex = 10
		flash.Active = false
		flash.Parent = sg
		rain.lean = math.clamp(c.wind * 1.2, 0, 25)
		local cam = workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local n = math.min(40, math.floor(26 * k))
		for i = 1, n do
			local f = Instance.new("Frame")
			f.BorderSizePixel = 0
			f.BackgroundColor3 = c.tint
			f.BackgroundTransparency = 0.82 + math.random() * 0.1
			f.Size = UDim2.fromOffset(math.random(1, 2), math.random(24, 60))
			f.Rotation = -rain.lean
			f.Active = false
			f.Parent = root
			local sp2 = 1100 + math.random() * 700
			table.insert(rain.streaks, { f = f, x = math.random() * vp.X, y = math.random() * vp.Y, sp = sp2, dx = sp2 * math.tan(math.rad(rain.lean)) })
		end
		sg.Parent = host
		rain.gui, rain.root, rain.flash = sg, root, flash
		startRainSound()
	end

	local function rainDrop(vp)
		local sz = math.random(5, 15)
		local f = Instance.new("Frame")
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.Size = UDim2.fromOffset(sz, math.floor(sz * 1.25))
		f.Position = UDim2.fromOffset(math.random() * vp.X, math.random() * vp.Y)
		f.BackgroundColor3 = Color3.fromRGB(235, 242, 255)
		f.BackgroundTransparency = 0.85
		f.BorderSizePixel = 0
		f.Active = false
		local cr = Instance.new("UICorner")
		cr.CornerRadius = UDim.new(0.5, 0)
		cr.Parent = f
		local st = Instance.new("UIStroke")
		st.Color = Color3.fromRGB(255, 255, 255)
		st.Thickness = 1
		st.Transparency = 0.5
		st.Parent = f
		f.Parent = rain.root
		table.insert(rain.drops, { f = f, st = st, age = 0, life = 4 + math.random() * 5, vy = math.random() * 4, y = f.Position.Y.Offset })
	end

	-- ===== SIMSEK: titresen isik dizisi calar; kanal, bulut parlamasi ve zemin vurusu ayni dizi ile oynar =====
	local function stormSeq(seq, power, near, apply, onDone)
		task.spawn(function()
			stormBegin()
			for _, st in ipairs(seq) do
				if not rain.cfg then break end
				stormSet(st[1], power, near)
				if apply then apply(st[1]) end
				task.wait(st[2])
			end
			local last = seq[#seq][1]
			for i = 1, 7 do
				if not rain.cfg then break end
				local L = last * (1 - i / 7) ^ 1.6
				stormSet(L, power, near)
				if apply then apply(L) end
				task.wait(0.05)
			end
			stormSet(0, power, near)
			if apply then apply(0) end
			stormEnd()
			if onDone then onDone() end
		end)
	end

	local function stormBlob(pos, size)
		local cam = workspace.CurrentCamera
		local p = Instance.new("Part")
		p.Name = "AuroraStormBlob"
		p.Shape = Enum.PartType.Ball
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.CastShadow = false
		p.Material = Enum.Material.Neon
		p.Color = Color3.fromRGB(165, 185, 255)
		p.Transparency = 1
		p.Size = Vector3.new(size, size * 0.55, size)
		p.CFrame = CFrame.new(pos)
		p.Parent = cam
		return p
	end

	-- bulut ici / yaprak simsegi: kanal gorunmez, bulutlar icten titreyerek parlar
	local function sheetLightning(power, dist)
		local cam = workspace.CurrentCamera
		if not cam then return end
		local cp = cam.CFrame.Position
		local ang = math.random() * math.pi * 2
		dist = dist or (550 + math.random() * 450)
		local gy = rain.gy or (cp.Y - 4)
		local pos = Vector3.new(cp.X + math.cos(ang) * dist, gy + 420 + math.random() * 200, cp.Z + math.sin(ang) * dist)
		local blob = stormBlob(pos, 520 + math.random() * 380)
		local seq = {}
		local n = math.random(6, 13)
		for i = 1, n do
			local e = math.sin(i / (n + 1) * math.pi)
			seq[i] = { math.clamp(e * (0.3 + math.random() * 0.7), 0.05, 1), 0.035 + math.random() * 0.1 }
		end
		stormSeq(seq, power, false, function(L)
			if blob.Parent then blob.Transparency = 1 - math.clamp(L * power * 0.24, 0, 0.3) end
		end, function() blob:Destroy() end)
	end

	-- kind: "ground" (bulutten yere dallanan), "near" (cok yakin, sok etkisi), "crawler" (bulutlar arasi yatay simsek)
	-- doner: gorunen mesafe, ses icin sanal mesafe
	local function stormStrike(kind)
		local cam = workspace.CurrentCamera
		if not cam then return 900, 900 end
		local cp = cam.CFrame.Position
		local ang = math.random() * math.pi * 2
		local dist
		if kind == "near" then dist = 200 + math.random() * 120
		elseif kind == "crawler" then dist = 650 + math.random() * 450
		else dist = 520 + math.random() * 600 end
		local vdist = kind == "near" and dist * 0.5 or dist * (1 + math.random() * 1.1)
		local H = 440 + math.random() * 180
		local gy = rain.gy or (cp.Y - 4)
		local base = Vector3.new(cp.X + math.cos(ang) * dist, gy, cp.Z + math.sin(ang) * dist)
		local top = Vector3.new(base.X + math.random(-90, 90), gy + H, base.Z + math.random(-90, 90))
		local w = math.max(1.5, dist * 0.0042)
		if kind == "near" then w = math.max(w, 2.4) end
		local folder = Instance.new("Folder")
		folder.Name = "AuroraBolt"
		local segs = {}
		local layers = { { 1, Color3.fromRGB(255, 255, 255), 1 }, { 2.4, Color3.fromRGB(175, 195, 255), 0.4 }, { 5.5, Color3.fromRGB(120, 150, 255), 0.16 } }
		if LITE then layers = { layers[1], layers[2] } end
		local function mkseg(a, b, wd, t)
			local len = (b - a).Magnitude
			if len < 0.4 then return end
			local cf = CFrame.lookAt(a, b) * CFrame.new(0, 0, -len / 2)
			local seg = { t = t, shown = false, ps = {} }
			for _, L in ipairs(layers) do
				local pt = Instance.new("Part")
				pt.Anchored = true
				pt.CanCollide = false
				pt.CanQuery = false
				pt.CanTouch = false
				pt.CastShadow = false
				pt.Material = Enum.Material.Neon
				pt.Color = L[2]
				pt.Transparency = 1
				local sz = wd * L[1]
				pt.Size = Vector3.new(sz, sz, len + sz * 0.3)
				pt.CFrame = cf
				pt.Parent = folder
				seg.ps[#seg.ps + 1] = { pt, L[3] }
			end
			segs[#segs + 1] = seg
		end
		-- kirik kanal: orta nokta bolme (fraktal), dikey kanalda yatay sapma, yatayda yukari/asagi sapma
		local function channel(a, b, off, depth, vert, out)
			if depth == 0 then out[#out + 1] = b return end
			local o = Vector3.new((math.random() - 0.5) * off, vert and 0 or (math.random() - 0.5) * off * 0.55, (math.random() - 0.5) * off)
			local mid = (a + b) / 2 + o
			channel(a, mid, off * 0.56, depth - 1, vert, out)
			channel(mid, b, off * 0.56, depth - 1, vert, out)
		end
		local unit = H / 26
		local function branch(from, dir, un, wd, steps, t0)
			local cur = from
			for k = 1, steps do
				dir = (dir + Vector3.new((math.random() - 0.5) * 0.9, (math.random() - 0.5) * 0.35, (math.random() - 0.5) * 0.9)).Unit
				local nx = cur + dir * un * (0.7 + math.random() * 0.7)
				mkseg(cur, nx, math.max(wd * (1 - k / (steps + 1)), w * 0.18), t0 + k * 0.012)
				cur = nx
				if k > 2 and steps > 3 and math.random() < 0.15 then
					local d2 = (dir + Vector3.new((math.random() - 0.5) * 1.4, -0.15, (math.random() - 0.5) * 1.4)).Unit
					branch(cur, d2, un * 0.8, wd * 0.6, math.floor(steps / 2), t0 + k * 0.012)
				end
			end
		end
		local bolt
		if kind == "crawler" then
			local hd = Vector3.new(math.cos(ang + 1.57 + (math.random() - 0.5)), 0, math.sin(ang + 1.57 + (math.random() - 0.5))).Unit
			local len = 300 + math.random() * 260
			local a = Vector3.new(top.X, gy + H + 40, top.Z) - hd * len * 0.5
			local b = a + hd * len
			bolt = { a }
			channel(a, b, len * 0.22, 5, false, bolt)
			for i = 1, #bolt - 1 do mkseg(bolt[i], bolt[i + 1], w * 1.1, (i - 1) / #bolt * 0.9) end
			for i = 3, #bolt - 3 do
				if math.random() < 0.2 then
					branch(bolt[i], Vector3.new((math.random() - 0.5), -0.8, (math.random() - 0.5)).Unit, unit * 0.7, math.random(3, 6), (i - 1) / #bolt * 0.9)
				end
			end
		else
			bolt = { top }
			channel(top, base, (top - base).Magnitude * 0.2, 5, true, bolt)
			local n = #bolt - 1
			for i = 1, n do
				local t = (i - 1) / n
				mkseg(bolt[i], bolt[i + 1], w * (1.15 - t * 0.45), t * 0.9)
			end
			-- yan dallar: asagi dogru dagilan
			for i = 3, n - 4 do
				if math.random() < 0.17 then
					local d = Vector3.new((math.random() - 0.5) * 1.3, -0.7 - math.random() * 0.4, (math.random() - 0.5) * 1.3).Unit
					branch(bolt[i], d, unit, w * 0.75, math.random(4, 9), (i - 1) / n * 0.9)
				end
			end
			-- bulut tabaninda sürünen yatay dallar
			if math.random() < 0.7 then
				for _ = 1, math.random(1, 3) do
					local hd = Vector3.new(math.random() - 0.5, 0, math.random() - 0.5).Unit
					branch(top, hd, unit * 1.2, w * 0.7, math.random(7, 12), 0)
				end
			end
		end
		folder.Parent = cam
		-- zemin vurusu: parlak nokta + yakin cevreyi aydinlatan isik + kivilcim
		local gball, glight
		if kind ~= "crawler" then
			gball = Instance.new("Part")
			gball.Shape = Enum.PartType.Ball
			gball.Anchored = true
			gball.CanCollide = false
			gball.CanQuery = false
			gball.CanTouch = false
			gball.CastShadow = false
			gball.Material = Enum.Material.Neon
			gball.Color = Color3.fromRGB(215, 225, 255)
			gball.Transparency = 1
			local gs = math.max(10, dist * 0.03)
			gball.Size = Vector3.new(gs, gs * 0.5, gs)
			gball.CFrame = CFrame.new(base + Vector3.new(0, 1, 0))
			glight = Instance.new("PointLight")
			glight.Color = Color3.fromRGB(190, 205, 255)
			glight.Range = 60
			glight.Brightness = 0
			glight.Parent = gball
			gball.Parent = folder
		end
		local blob = stormBlob(Vector3.new(top.X, gy + H + 60, top.Z), 420 + math.random() * 260)
		-- carpma noktasi: kivilcim patlamasi + yayilan sok dalgasi halkasi
		local function impact(near)
			if not gball or not gball.Parent then return end
			local em = Instance.new("ParticleEmitter")
			em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			em.Color = ColorSequence.new(Color3.fromRGB(220, 230, 255))
			em.LightEmission = 1
			em.Lifetime = NumberRange.new(0.3, 0.8)
			em.Speed = NumberRange.new(near and 30 or 18, near and 90 or 55)
			em.SpreadAngle = Vector2.new(70, 70)
			em.Acceleration = Vector3.new(0, -70, 0)
			em.EmissionDirection = Enum.NormalId.Top
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, gball.Size.X * 0.09), NumberSequenceKeypoint.new(1, 0) })
			em.Rate = 0
			em.Parent = gball
			em:Emit(near and 60 or 28)
			local ring = Instance.new("Part")
			ring.Shape = Enum.PartType.Cylinder
			ring.Anchored = true
			ring.CanCollide = false
			ring.CanQuery = false
			ring.CanTouch = false
			ring.CastShadow = false
			ring.Material = Enum.Material.Neon
			ring.Color = Color3.fromRGB(190, 205, 255)
			ring.Transparency = 0.3
			ring.Size = Vector3.new(0.4, 4, 4)
			ring.CFrame = CFrame.new(base + Vector3.new(0, 0.6, 0)) * CFrame.Angles(0, 0, math.rad(90))
			ring.Parent = folder
			local R = math.max(40, dist * 0.18)
			tween(ring, 0.55, { Size = Vector3.new(0.4, R, R), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		end
		task.spawn(function()
			-- 1) kademeli oncu (stepped leader): kanal yukaridan asagi sonuk sekilde uzar
			local S = 7
			for s = 1, S do
				if not rain.cfg then break end
				for _, sg in ipairs(segs) do
					if not sg.shown and sg.t <= s / S then
						sg.shown = true
						sg.ps[1][1].Transparency = 0.62
					end
				end
				task.wait(0.018)
			end
			for _, sg in ipairs(segs) do
				if not sg.shown then sg.shown = true sg.ps[1][1].Transparency = 0.62 end
			end
			-- 2) donus vurusu + yeniden vuruslar
			local near = kind == "near"
			local power = near and 1.35 or math.clamp(1.15 - dist / 1500, 0.5, 1)
			local seq = {}
			local strokes = near and math.random(3, 5) or math.random(2, 4)
			for i = 1, strokes do
				seq[#seq + 1] = { (i == 1) and 1 or (0.65 + math.random() * 0.35), 0.04 + math.random() * 0.035 }
				seq[#seq + 1] = { 0.08 + math.random() * 0.2, 0.035 + math.random() * 0.08 }
			end
			local hold = 0.1
			task.spawn(function() task.wait(0.02) pcall(impact, near) end)
			stormSeq(seq, power, near, function(L)
				local b = math.max(L, hold)
				for _, sg in ipairs(segs) do
					for _, e in ipairs(sg.ps) do
						if e[1].Parent then e[1].Transparency = 1 - b * e[2] end
					end
				end
				if blob.Parent then blob.Transparency = 1 - math.clamp(L * power * 0.22, 0, 0.3) end
				if gball and gball.Parent then
					gball.Transparency = 1 - math.clamp(L * 0.85, 0, 0.9)
					glight.Brightness = L * (near and 14 or 7)
				end
			end, function()
				for _, sg in ipairs(segs) do
					for _, e in ipairs(sg.ps) do
						if e[1].Parent then tween(e[1], 0.5, { Transparency = 1 }) end
					end
				end
				if blob.Parent then blob:Destroy() end
				task.delay(0.7, function() folder:Destroy() end)
			end)
		end)
		return dist, vdist
	end

	local function rainUpdate(dt)
		local cfg = rain.cfg
		local cam = workspace.CurrentCamera
		if not cfg or not cam or not rain.folder then return end
		local cp = cam.CFrame.Position
		-- ruzgar esintileri: yagmurun yogunlugu, egimi ve sesi dalga dalga degisir
		local clk = os.clock()
		local gt = math.noise(clk * 0.12, 3.7) * 0.5 + 0.5
		local g2 = math.noise(clk * 0.9, 9.1) * 0.5 + 0.5
		local gust = gt * 0.75 + g2 * 0.25
		if cfg.lightning then gust = math.clamp(gust * 1.25, 0, 1) end
		rain.gust = rain.gust + (gust - rain.gust) * math.min(1, dt * 1.2)
		local windNow = cfg.wind * (0.55 + rain.gust * 0.9)
		local amt = 0.7 + rain.gust * 0.6
		for _, l in ipairs(rain.layers) do
			l.part.CFrame = CFrame.new(cp + Vector3.new(windNow * -0.9, l.h, windNow * -0.3))
			l.em.Acceleration = Vector3.new(windNow, 0, windNow * 0.3)
			if not l.baseRate then l.baseRate = l.em.Rate end
			l.em.Rate = l.baseRate * amt
		end
		if rain.splash then
			if rain.gy then rain.splash.part.CFrame = CFrame.new(cp.X, rain.gy + 0.15, cp.Z) end
			if not rain.splash.baseRate then rain.splash.baseRate = rain.splash.em.Rate end
			rain.splash.em.Rate = rain.splash.baseRate * amt
		end
		-- ust/alt kontrolu: tavan varsa yagmur kapanir, zemin yuksekligi sicramalar icin bulunur
		rain.chk = rain.chk - dt
		if rain.chk <= 0 then
			rain.chk = 0.3
			local ign = { cam }
			if lp.Character then table.insert(ign, lp.Character) end
			rainRP.FilterDescendantsInstances = ign
			local up = workspace:Raycast(cp, Vector3.new(0, 90, 0), rainRP)
			local down = workspace:Raycast(cp, Vector3.new(0, -250, 0), rainRP)
			rain.gy = down and down.Position.Y or nil
			local was = rain.covered
			rain.covered = up ~= nil and up.Instance.Transparency < 0.9
			for _, l in ipairs(rain.layers) do l.em.Enabled = not rain.covered end
			if rain.splash then rain.splash.em.Enabled = (not rain.covered) and rain.gy ~= nil end
			if was ~= rain.covered then
				retuneRain(0.5)
				rain.sndHold = 0.6
			end
		end
		-- yagmur/ruzgar sesi esintiyle dalgalanir
		rain.sndHold = rain.sndHold - dt
		rain.sndT = rain.sndT - dt
		if rain.sndT <= 0 and rain.sndHold <= 0 then
			rain.sndT = 0.1
			retuneRain()
		end
		rain.sinceNear = rain.sinceNear + dt

		-- uzaktan gok gurultusu (yagmur presetinde): soluk bir bulut ici cakma + gecikmeli gurultu
		if cfg.distant then
			rain.thT = rain.thT - dt
			if rain.thT <= 0 then
				rain.thT = 30 + math.random() * 40
				local vd = 1400 + math.random() * 900
				if SKY.Lightning and math.random() < 0.7 then pcall(sheetLightning, 0.28 + math.random() * 0.15, 700 + math.random() * 300) end
				task.delay(vd / 330, function()
					if rain.cfg then pcall(playThunder, true, vd) end
				end)
			end
		end
		local show = SKY.Screen and not rain.covered

		-- firtina hucresi: aktif donemde sik simsek, sonra sakin donem (sadece uzaktan bulut cakmasi)
		if cfg.lightning and SKY.Lightning then
			rain.cellT = rain.cellT - dt
			if rain.cellT <= -rain.lull then
				rain.cellT = 40 + math.random() * 40
				rain.lull = 40 + math.random() * 60
			end
			rain.boltT = rain.boltT - dt
			if rain.boltT <= 0 then
				local active = rain.cellT > 0
				local r = math.random()
				local kind
				if active then
					if r < 0.05 and rain.sinceNear > 60 then kind = "near"
					elseif r < 0.5 then kind = "ground"
					elseif r < 0.8 then kind = "sheet"
					else kind = "crawler" end
					-- bazen arka arkaya ikinci cakma, genelde 6-16 sn ara
					if rain.follow then
						rain.follow = false
						rain.boltT = 7 + math.random() * 10
					elseif math.random() < 0.2 then
						rain.follow = true
						rain.boltT = 0.5 + math.random() * 1.2
					else
						rain.boltT = 6 + math.random() * 10
					end
				else
					kind = "sheet"
					rain.boltT = 16 + math.random() * 18
				end
				local dist, vd
				if kind == "sheet" then
					dist = 550 + math.random() * 450
					vd = dist * (1.2 + math.random() * 1.6)
					pcall(sheetLightning, active and (0.55 + math.random() * 0.45) or (0.3 + math.random() * 0.25), dist)
				else
					if kind == "near" then rain.sinceNear = 0 end
					local ok, d, v = pcall(stormStrike, kind)
					dist, vd = ok and d or 800, ok and v or 1000
				end
				-- ses isiktan sonra gelir: sanal mesafe / ses hizi
				task.delay(vd / 330 + math.random() * 0.25, function()
					if rain.cfg then pcall(playThunder, false, vd, kind) end
				end)
			end
		end

		if rain.root then rain.root.Visible = show end
		if not show then return end
		local vp = cam.ViewportSize
		-- ekran cizgileri ruzgara gore yatar
		local leanNow = math.clamp(windNow * 1.2, 0, 28)
		for _, s in ipairs(rain.streaks) do
			s.f.Rotation = -leanNow
			s.dx = s.sp * math.tan(math.rad(leanNow))
			s.y = s.y + s.sp * dt
			s.x = s.x + s.dx * dt
			if s.y > vp.Y + 60 then
				s.y = -60
				s.x = math.random() * vp.X
			end
			if s.x > vp.X + 60 then s.x = -40 end
			s.f.Position = UDim2.fromOffset(s.x, s.y)
		end
		-- lens damlalari: belirir, yavasca kayar, solar
		rain.spawn = rain.spawn - dt
		if rain.spawn <= 0 then
			rain.spawn = (0.35 / math.max(0.2, cfg.amount * SKY.Density * amt)) * (0.6 + math.random() * 0.8)
			if #rain.drops < math.floor(36 * cfg.amount) then rainDrop(vp) end
		end
		for i = #rain.drops, 1, -1 do
			local d = rain.drops[i]
			d.age = d.age + dt
			if d.age >= d.life then
				d.f:Destroy()
				table.remove(rain.drops, i)
			else
				d.vy = d.vy + (d.age > d.life * 0.45 and 14 or 3) * dt * math.random()
				d.y = d.y + d.vy * dt
				d.f.Position = UDim2.fromOffset(d.f.Position.X.Offset, d.y)
				local left = d.life - d.age
				local fade = left < 1.2 and (1 - left / 1.2) or 0
				d.f.BackgroundTransparency = 0.85 + 0.15 * fade
				d.st.Transparency = 0.5 + 0.5 * fade
			end
		end
	end

	local function reset()
		SKY.Cur = nil
		SKY.Name = "Default"
		SKY.over = {}
		fxClear()
		rainClear()
		nebClear()
		unClouds()
		for _, n in ipairs({ "AuroraSky_Atmo", "AuroraSky_CC", "AuroraSky_Bloom", "AuroraSky_Rays", "AuroraSky_Sky" }) do
			local o = Lighting:FindFirstChild(n)
			if o then o:Destroy() end
		end
		for _, h in ipairs(hidden) do
			if h[1] and h[2] then pcall(function() h[1].Parent = h[2] end) end
		end
		hidden = {}
		if orig then
			Lighting.Ambient = orig.Ambient
			Lighting.OutdoorAmbient = orig.OutdoorAmbient
			Lighting.ColorShift_Top = orig.Top
			Lighting.ColorShift_Bottom = orig.Bot
			Lighting.FogColor = orig.FogColor
			Lighting.FogStart = orig.FogStart
			Lighting.FogEnd = orig.FogEnd
			Lighting.Brightness = orig.Brightness
			Lighting.ExposureCompensation = orig.Exposure
			Lighting.ClockTime = orig.ClockTime
		end
		enforcedAmbient = nil
		enforcedClockTime = nil
	end

	local function setPreset(name)
		if name == "Default" or not PRESETS[name] then
			reset()
			return
		end
		save()
		if #hidden == 0 then hideForeign() end
		local p = PRESETS[name]
		SKY.Cur = p
		SKY.Name = name
		applyLight(p)
		fxBuild(p)
		rainBuild(p)
		nebBuild(DETAIL[name])
	end

	-- oyun ayarlari ezmesin diye ayarlari yarim saniyede bir tekrar uygula; parcaciklar kamerayi takip eder
	table.insert(conns, RunService.Heartbeat:Connect(function(dt)
		if not SKY.Cur then return end
		acc = acc + dt
		if rain.cfg then pcall(rainUpdate, dt) end
		if acc >= 0.5 then
			acc = 0
			pcall(applyLight, SKY.Cur)
			-- oyun kendi Sky/Atmosphere'ini geri koyduysa tekrar gizle (kendi gokyuzumuzun ustune binmesin)
			pcall(hideForeign)
			-- katman bir sekilde yok olduysa (oyun temizledi vb.) kendini yeniden kurar
			local dtl = DETAIL[SKY.Name]
			if SKY.Detail and dtl and os.clock() - lastNeb > 3 and (not nebPart or not nebPart.Parent or not nebPart:FindFirstChildOfClass("ParticleEmitter")) then
				lastNeb = os.clock()
				warn("[Aurora Sky] nebula layer rebuilt")
				pcall(nebBuild, dtl)
			end
		end
		if nebPart then
			local cam = workspace.CurrentCamera
			if cam then
				if nebPart.Parent ~= cam then nebPart.Parent = cam end
				if nebPart:GetAttribute("need") then nebPart:SetAttribute("need", nil) nebPrefill() end
				local cp = cam.CFrame.Position
				local clk = os.clock()
				-- katmanlar kameraya sabit ama cok yavas ve farkli hizlarda doner: canli bir gokyuzu hissi
				nebPart.CFrame = CFrame.new(cp + Vector3.new(0, nebPart:GetAttribute("h") or 300, 0)) * CFrame.Angles(0, clk * 0.006, 0)
				if nebLow then nebLow.CFrame = CFrame.new(cp + Vector3.new(0, 60, 0)) * CFrame.Angles(0, -clk * 0.004, 0) end
				if nebGlit then nebGlit.CFrame = CFrame.new(cp + Vector3.new(0, 250, 0)) * CFrame.Angles(0, clk * 0.003, 0) end
			end
		end
		if SKY.Shooting and SKY.Detail and (SKY.over.stars or SKY.Cur.stars or 0) > 0 then
			shootT = shootT - dt
			if shootT <= 0 then
				shootT = 5 + math.random() * 8
				pcall(shoot)
			end
		end
		if fxPart then
			local cam = workspace.CurrentCamera
			if cam then
				if fxPart.Parent ~= cam then fxPart.Parent = cam end
				local up = fxPart:GetAttribute("up")
				fxPart.CFrame = CFrame.new(cam.CFrame.Position + Vector3.new(0, up and -8 or 40, 0))
			end
		end
	end))

	return {
		Order = ORDER,
		Set = function(n) pcall(setPreset, n) end,
		Reset = function() pcall(reset) end,
		SetClock = function(v)
			SKY.over.time = v
			Lighting.ClockTime = v
			enforcedClockTime = v
			if SKY.Cur then pcall(applyLight, SKY.Cur) end
		end,
		SetTime = function(on)
			SKY.useTime = on
			if SKY.Cur then pcall(applyLight, SKY.Cur) end
		end,
		SetDetail = function(on)
			SKY.Detail = on
			if SKY.Cur then
				if on then
					pcall(nebBuild, DETAIL[SKY.Name])
					pcall(applyClouds, DETAIL[SKY.Name])
				else
					nebClear()
					unClouds()
				end
			end
		end,
		SetShooting = function(on) SKY.Shooting = on end,
		SetParticles = function(on)
			SKY.Particles = on
			if SKY.Cur then
				pcall(fxBuild, SKY.Cur)
				pcall(rainBuild, SKY.Cur)
			end
		end,
		SetDensity = function(v)
			SKY.Density = v
			if fxEm and SKY.Cur and SKY.Cur.fx then fxEm.Rate = SKY.Cur.fx.rate * v end
			if rain.cfg then
				rain.rb = rain.rb + 1
				local t = rain.rb
				task.delay(0.25, function()
					if t == rain.rb and SKY.Cur then pcall(rainBuild, SKY.Cur) end
				end)
			end
		end,
		SetSound = function(on)
			SKY.Sound = on
			if on then
				if rain.cfg then pcall(startRainSound) end
			else
				stopRainSound()
			end
		end,
		SetThunder = function(on) SKY.Thunder = on end,
		SetVolume = function(v)
			SKY.Vol = v
			retuneRain()
		end,
		SetScreen = function(on) SKY.Screen = on end,
		SetLightning = function(on) SKY.Lightning = on end,
		Over = function(k, v)
			SKY.over[k] = v
			if SKY.Cur then pcall(applyLight, SKY.Cur) end
		end,
	}
end)()

local AIM_MOBILE = UIS.TouchEnabled and not UIS.MouseEnabled
local Aim = { Enabled = false }
local Hit = { Enabled = false }
local FovLock = { Value = false, On = false }
local function matchesKey(input, bind)
	if not bind then return false end
	if type(bind) == "table" then
		if bind.kind == "key" then
			return input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == bind.value
		elseif bind.kind == "mouse" then
			return input.UserInputType == bind.value
		end
	elseif typeof(bind) == "EnumItem" then
		return input.KeyCode == bind or input.UserInputType == bind
	end
	return false
end

local Window = Aurora:CreateWindow("Aurora X", "v2.0 - Premium Edition")

-- 1. HOME SEKME
local Home = Window:AddTab("Home", "o")
Home:AddDashboard()
local hDiscord = Home:AddSection("DISCORD")
hDiscord:AddCopyCard("Discord Server", "discord.gg/tHUHTVzxxV", "https://discord.gg/tHUHTVzxxV")
local hCredits = Home:AddSection("CREDITS")
hCredits:AddCredit("kpudfr", "UI Designer")
hCredits:AddCredit("3qr311", "Scripter")



-- ============================================================
-- CADDE X MODULE (CADDE FOOTBALL) — AURORA X EDITION
-- ============================================================
;(function()
	local Players = game:GetService("Players")
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local RunService = game:GetService("RunService")
	local UserInputService = game:GetService("UserInputService")
	local Lighting = game:GetService("Lighting")
	local Workspace = game:GetService("Workspace")
	local LP = Players.LocalPlayer
	if not LP then return end

	local alive = true
	local caddeConns = {}
	local function track(c)
		if c then table.insert(caddeConns, c) end
		return c
	end

	local S = {
		power = 1.0,
		powerLock = false,
		smartPower = false,
		lmbAutoAim = false,
		reachOn = false,
		reach = 14,
		goalSide = "Auto",
		aim = "Center",
		autoAim = false,
		curveR = false,
		curveL = false,
		ground = false,

		autoShoot = false,
		autoShootRange = 16,
		autoShootDelay = 0,
		autoDribble = false,
		autoDribbleRange = 12,
		autoDribbleDelay = 0,
		autoSave = false,
		autoSaveRange = 22,
		autoTackle = false,
		autoTackleRange = 14,
		manShoot = false,
		manShootRange = 16,
		manFullPower = false,
		manDribble = false,
		manDribbleRange = 12,
		manTackle = false,
		manTackleRange = 14,
		manSave = false,
		manSaveRange = 22,
		autoSkill = false,
		noTackleSlow = false,

		defaultWalk = 22,
		jumpOn = false,
		jump = 18,
		defaultJump = 7,
		defaultUseJumpPower = false,
		infJump = false,
		antiRagdoll = false,
		autoChase = false,
		chaseSpeed = 28,
		faceBall = false,
		antiAfk = false,

		ballEsp = false,
		trajectory = false,
		landingMarker = false,
		goalMarker = false,
		reachVisual = false,
		rainbowRings = false,
		ringColors = {
			reach = Color3.fromRGB(0, 175, 255),
			shoot = Color3.fromRGB(255, 82, 95),
			dribble = Color3.fromRGB(0, 235, 160),
			tackle = Color3.fromRGB(175, 105, 255),
			save = Color3.fromRGB(255, 191, 71),
		},
		nativeHitbox = false,
		antiVotekick = false,
		clearNets = false,
		fullbright = false,
		fpsBoost = false,
		crosshair = false,
		fov = 85,
		lastKick = 0,
	}

	local COL = {
		accent = Color3.fromRGB(0, 235, 160),
		accent2 = Color3.fromRGB(0, 175, 255),
		warn = Color3.fromRGB(255, 191, 71),
		danger = Color3.fromRGB(255, 82, 95),
		pink = Color3.fromRGB(255, 110, 255),
	}

	local function clamp(v, a, b)
		if v < a then return a end
		if v > b then return b end
		return v
	end

	local function fmt(n)
		if type(n) ~= "number" or n ~= n then return "?" end
		return tostring(math.floor(n * 10 + 0.5) / 10)
	end

	local function flatUnit(vec, fallback)
		if vec then
			local f = Vector3.new(vec.X, 0, vec.Z)
			if f.Magnitude >= 0.05 then return f.Unit end
		end
		if fallback then
			local f = Vector3.new(fallback.X, 0, fallback.Z)
			if f.Magnitude >= 0.05 then return f.Unit end
		end
		return Vector3.new(0, 0, -1)
	end

	local function isRemoteEventLike(obj)
		return obj ~= nil and (obj:IsA("RemoteEvent") or obj:IsA("UnreliableRemoteEvent"))
	end

	local function getCharFor(pl)
		if not pl then return nil end
		local c = pl.Character
		if c and c.Parent then return c end
		local chars = Workspace:FindFirstChild("Characters")
		return chars and chars:FindFirstChild(pl.Name) or nil
	end

	local function getChar() return getCharFor(LP) end

	local function getHRP()
		local c = getChar()
		if not c then return nil end
		local hrp = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("HumanoidRootPart", true)
		return (hrp and hrp:IsA("BasePart")) and hrp or nil
	end

	local function getHum()
		local c = getChar()
		if not c then return nil end
		return c:FindFirstChildOfClass("Humanoid") or c:FindFirstChild("Humanoid", true)
	end

	local function getValues()
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		return mainGui and mainGui:FindFirstChild("Values") or nil
	end

	local function canAct()
		local vals = getValues()
		if vals then
			local inMenu = vals:FindFirstChild("InMenu")
			local active = vals:FindFirstChild("Active")
			local ragdoll = vals:FindFirstChild("Ragdoll")
			if inMenu and inMenu.Value == true then return false, "In menu" end
			if active and active.Value == false then return false, "Not active in match" end
			if ragdoll and ragdoll.Value == true then return false, "Currently ragdolled" end
		end
		return true
	end

	local function getTouchRemote()
		local r = ReplicatedStorage:FindFirstChild("Remotes")
		local g = r and r:FindFirstChild("Game")
		return g and g:FindFirstChild("Touch") or nil
	end

	local function getBalls()
		local out = {}
		local folder = Workspace:FindFirstChild("Footballs")
		if not folder then return out end
		for _, child in ipairs(folder:GetChildren()) do
			if child:IsA("BasePart") and child.Name == "Ball" then
				table.insert(out, child)
			else
				local inner = child:FindFirstChild("Ball")
				if inner and inner:IsA("BasePart") then
					table.insert(out, inner)
				else
					for _, d in ipairs(child:GetDescendants()) do
						if d:IsA("BasePart") and d.Name == "Ball" then
							table.insert(out, d)
							break
						end
					end
				end
			end
		end
		return out
	end

	local cachedBall, cachedBallAt = nil, 0
	local function getBall()
		local now = os.clock()
		if cachedBall and cachedBall.Parent and not cachedBall.Anchored and (now - cachedBallAt) < 0.20 then
			return cachedBall
		end
		cachedBallAt = now
		local balls = getBalls()
		if #balls == 0 then cachedBall = nil return nil end
		if #balls == 1 then cachedBall = balls[1] return cachedBall end
		local hrp = getHRP()
		local bestFree, bestFreeD = nil, math.huge
		local bestAny, bestAnyD = nil, math.huge
		for _, b in ipairs(balls) do
			if b and b.Parent then
				local d = hrp and (b.Position - hrp.Position).Magnitude or 0
				if not b.Anchored and d < bestFreeD then bestFree, bestFreeD = b, d end
				if d < bestAnyD then bestAny, bestAnyD = b, d end
			end
		end
		cachedBall = bestFree or bestAny
		return cachedBall
	end

	local function getBallOwner(ball)
		if not ball then return "?" end
		if type(isnetworkowner) == "function" then
			local ok, owned = pcall(isnetworkowner, ball)
			if ok then return owned and "Sen" or "Sunucu" end
		end
		return "?"
	end

	local function getBox(obj)
		if not obj then return nil end
		if obj:IsA("BasePart") then return obj.CFrame, obj.Size end
		if obj:IsA("Model") then
			local ok, cf, size = pcall(function() return obj:GetBoundingBox() end)
			if ok and cf and size then return cf, size end
		end
		local minV, maxV
		for _, d in ipairs(obj:GetDescendants()) do
			if d:IsA("BasePart") then
				local p, hs = d.Position, d.Size * 0.5
				local lo, hi = p - hs, p + hs
				if not minV then
					minV, maxV = lo, hi
				else
					minV = Vector3.new(math.min(minV.X, lo.X), math.min(minV.Y, lo.Y), math.min(minV.Z, lo.Z))
					maxV = Vector3.new(math.max(maxV.X, hi.X), math.max(maxV.Y, hi.Y), math.max(maxV.Z, hi.Z))
				end
			end
		end
		if minV and maxV then return CFrame.new((minV + maxV) * 0.5), (maxV - minV) end
		return nil
	end

	local function getField()
		local stadium = Workspace:FindFirstChild("Stadium")
		local fields = stadium and stadium:FindFirstChild("Fields")
		if not fields then return nil end
		local kids = fields:GetChildren()
		if #kids == 0 then return nil end
		if #kids == 1 then return kids[1] end
		local ref = getHRP() or getBall()
		if ref then
			local bestF, bestD = nil, math.huge
			for _, f in ipairs(kids) do
				local decor = f:FindFirstChild("Decor")
				local nets = decor and decor:FindFirstChild("Nets")
				local sample = (nets and nets:FindFirstChild("Home")) or f
				local cf = getBox(sample)
				if cf then
					local d = (cf.Position - ref.Position).Magnitude
					if d < bestD then bestD, bestF = d, f end
				end
			end
			if bestF then return bestF end
		end
		return fields:FindFirstChild("1") or kids[1]
	end

	local function getGoalTargetObj(side)
		local field = getField()
		if not field then return nil end
		local hitboxes = field:FindFirstChild("Hitboxes")
		local goals = hitboxes and hitboxes:FindFirstChild("Goals")
		if goals then
			local g = goals:FindFirstChild(side)
			if g then return g end
		end
		local decor = field:FindFirstChild("Decor")
		local nets = decor and decor:FindFirstChild("Nets")
		return nets and nets:FindFirstChild(side) or nil
	end

	local function getGoalPoint(side, cornerMode)
		local obj = getGoalTargetObj(side)
		if not obj then return nil end
		local cf, size = getBox(obj)
		if not cf or not size then return nil end
		local otherSide = side == "Home" and "Away" or "Home"
		local otherCF = getBox(getGoalTargetObj(otherSide))
		local toward = otherCF and flatUnit(otherCF.Position - cf.Position) or Vector3.new(0, 0, 1)
		local right = Vector3.new(-toward.Z, 0, toward.X)
		local lateral = math.abs(right.X) * size.X + math.abs(right.Z) * size.Z
		local depth = math.abs(toward.X) * size.X + math.abs(toward.Z) * size.Z
		local base = cf.Position + toward * clamp(depth * 0.12, 0.3, 2.0)
		local xOff = 0
		local yOff = clamp(size.Y * 0.08, 0.4, 2.0)
		if cornerMode == "Left" then xOff = -lateral * 0.28
		elseif cornerMode == "Right" then xOff = lateral * 0.28
		elseif cornerMode == "Random" then xOff = (math.random() - 0.5) * lateral * 0.54 end
		return base + right * xOff + Vector3.new(0, yOff, 0), obj
	end

	local function getAttackSide()
		if S.goalSide == "Home" or S.goalSide == "Away" then return S.goalSide end
		local t = LP.Team and LP.Team.Name
		if t == "Home" then return "Away" end
		if t == "Away" then return "Home" end
		local ref = getBall() or getHRP()
		if ref then
			local hcf = getBox(getGoalTargetObj("Home"))
			local acf = getBox(getGoalTargetObj("Away"))
			if hcf and acf then
				return (ref.Position - hcf.Position).Magnitude < (ref.Position - acf.Position).Magnitude and "Home" or "Away"
			end
		end
		return "Away"
	end

	local function getAimPoint()
		local side = getAttackSide()
		return getGoalPoint(side, S.aim), side
	end

	local function applySmartPowerCap(pwr, ball)
		local p = clamp(pwr or 0.35, 0.05, 1)
		if S.smartPower then
			local b = ball or getBall()
			local aimPt = getAimPoint() or cachedAimPt
			if b and aimPt then
				local goalDist = (Vector3.new(b.Position.X, 0, b.Position.Z) - Vector3.new(aimPt.X, 0, aimPt.Z)).Magnitude
				if goalDist <= 14 then p = math.min(p, 0.45)
				elseif goalDist <= 28 then p = math.min(p, 0.65)
				elseif goalDist <= 45 then p = math.min(p, 0.85) end
			end
		end
		return math.floor(p * 100 + 0.0001) / 100
	end

	local function getEffectivePower(action, ball)
		local p = clamp(S.power or 1, 0.05, 1)
		if action == nil or action == "Shoot" then
			return applySmartPowerCap(p, ball)
		end
		return math.floor(p * 100 + 0.0001) / 100
	end

	local function isOpponentHoldingBall(ball)
		if not ball then return false end
		local myHrp = getHRP()
		local myDist = myHrp and (ball.Position - myHrp.Position).Magnitude or math.huge
		if getBallOwner(ball) == "Sen" and myDist < 4.5 then return false end
		local closestOpp = math.huge
		local myTeam = LP.Team and LP.Team.Name or nil
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= LP then
				local theirTeam = pl.Team and pl.Team.Name or nil
				local isOpp = (myTeam ~= "Home" and myTeam ~= "Away") or (theirTeam ~= myTeam and theirTeam ~= "Spectating")
				if isOpp then
					local c = getCharFor(pl)
					local oHrp = c and c:FindFirstChild("HumanoidRootPart")
					if oHrp then
						local d = (ball.Position - oHrp.Position).Magnitude
						if d < closestOpp then closestOpp = d end
					end
				end
			end
		end
		return closestOpp <= 7.5 and (myDist > 3.2 or closestOpp < myDist + 1.0)
	end

	local function getGroundY(x, z, fallbackY)
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		local ignore = {}
		local c = getChar()
		if c then table.insert(ignore, c) end
		local fb = Workspace:FindFirstChild("Footballs")
		if fb then table.insert(ignore, fb) end
		params.FilterDescendantsInstances = ignore
		local res = Workspace:Raycast(Vector3.new(x, (fallbackY or 10) + 12, z), Vector3.new(0, -80, 0), params)
		if res and res.Position then return res.Position.Y + 3.0 end
		return fallbackY or 4
	end

	-- Modül Kancaları & Touch Payload ---------------------------------------
	local gameTouchMod, gameChargeMod, gameOptionsMod = nil, nil, nil
	local origChargeGet, origChargeCharge, origChargeReset, origTouchDetect, origChargeLength = nil, nil, nil, nil, nil
	local namecallHooked = false

	local function getOptionsMod()
		if gameOptionsMod then return gameOptionsMod end
		local ok, mod = pcall(function() return require(ReplicatedStorage.Modules.Options) end)
		if ok and type(mod) == "table" and type(mod.Settings) == "table" then
			gameOptionsMod = mod
			if origChargeLength == nil or origChargeLength < 0.2 then
				origChargeLength = (type(mod.Settings.ChargeLength) == "number" and mod.Settings.ChargeLength >= 0.2) and mod.Settings.ChargeLength or 0.5
			end
		end
		return gameOptionsMod
	end

	local function setLocalOption(k, v)
		local opt = getOptionsMod()
		if opt then opt.Settings[k] = v end
	end

	local function applyInstantChargeOption(on)
		local opt = getOptionsMod()
		if not opt then return end
		if on then
			opt.Settings.ChargeLength = 0.01
		else
			local restoreVal = (type(origChargeLength) == "number" and origChargeLength >= 0.2) and origChargeLength or 0.5
			opt.Settings.ChargeLength = restoreVal
		end
	end

	local function applyChargeBarPower()
		if not S.powerLock then return end
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		local gameGui = mainGui and mainGui:FindFirstChild("Game")
		local charge = gameGui and gameGui:FindFirstChild("Charge")
		if charge then
			charge.ClipsDescendants = true
			local bar = charge:FindFirstChild("Bar")
			if bar and bar:IsA("GuiObject") then
				bar.Size = UDim2.new(getEffectivePower("Shoot"), 0, 1, 0)
			end
		end
	end

	local function getLiveChargePower()
		local best = 0
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		local gameGui = mainGui and mainGui:FindFirstChild("Game")
		local charge = gameGui and gameGui:FindFirstChild("Charge")
		local chargeVis = charge and charge:IsA("GuiObject") and charge.Visible or false
		if chargeVis then
			local amt = charge:FindFirstChild("Amount")
			if amt and amt:IsA("TextLabel") and amt.Visible then
				local n = tonumber(amt.Text)
				if n and (n / 100) > best then best = clamp(n / 100, 0, 1) end
			end
			local bar = charge:FindFirstChild("Bar")
			if bar and bar:IsA("GuiObject") and bar.Size.X.Scale > best then
				best = clamp(bar.Size.X.Scale, 0, 1)
			end
			if origChargeGet then
				local ok, val = pcall(origChargeGet)
				if ok and type(val) == "number" and val > best then best = clamp(val, 0, 1) end
			end
		else
			local hrp = getHRP()
			local charCharge = hrp and hrp:FindFirstChild("Charge")
			local charFill = charCharge and charCharge:FindFirstChild("Fill")
			if charFill and charFill:IsA("GuiObject") and charFill.Visible then
				local charBar = charFill:FindFirstChild("Bar")
				if charBar and charBar:IsA("GuiObject") and charBar.Size.X.Scale > best then
					best = clamp(charBar.Size.X.Scale, 0, 1)
				end
			end
		end
		return math.floor(best * 100 + 0.0001) / 100
	end

	local function isGameChargeVisible()
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		local gameGui = mainGui and mainGui:FindFirstChild("Game")
		local charge = gameGui and gameGui:FindFirstChild("Charge")
		if charge and charge:IsA("GuiObject") and charge.Visible then
			local amt = charge:FindFirstChild("Amount")
			if amt and amt:IsA("GuiObject") and amt.Visible then
				return true, true
			end
			return true, false
		end
		local mobG = gameGui and gameGui:FindFirstChild("Mobile")
		local chBtn = mobG and mobG:FindFirstChild("Charge")
		if chBtn then
			local uw = chBtn:FindFirstChild("UnderWhite")
			local iw = chBtn:FindFirstChild("IconWhite")
			if (uw and uw:IsA("GuiObject") and uw.Visible) or (iw and iw:IsA("GuiObject") and iw.Visible) then
				return true, false
			end
		end
		return false, false
	end

	local function getLiveKickModifiers()
		local ground = S.ground == true
		local right = S.curveR == true
		local left = S.curveL == true
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		local gameGui = mainGui and mainGui:FindFirstChild("Game")
		local toggles = gameGui and gameGui:FindFirstChild("Toggles")
		if toggles then
			local gObj = toggles:FindFirstChild("Ground")
			local rObj = toggles:FindFirstChild("Right")
			local lObj = toggles:FindFirstChild("Left")
			if gObj and gObj:IsA("GuiObject") and gObj.Visible then ground = true end
			if rObj and rObj:IsA("GuiObject") and rObj.Visible then right = true end
			if lObj and lObj:IsA("GuiObject") and lObj.Visible then left = true end
		else
			if UIS:IsKeyDown(Enum.KeyCode.C) then ground = true end
			if UIS:IsKeyDown(Enum.KeyCode.E) then right = true end
			if UIS:IsKeyDown(Enum.KeyCode.Q) then left = true end
		end
		return { Ground = ground, Right = right, Left = left }
	end

	local function buildPayload(ball, action, power, shooterCF, worldDir, moveVec)
		local hrp = getHRP()
		local cf = shooterCF or (hrp and hrp.CFrame) or CFrame.new()
		local dir = flatUnit(worldDir, cf.LookVector)
		local mv = moveVec
		if mv == nil then
			local hum = getHum()
			mv = (hum and hum.MoveDirection.Magnitude >= 0.05) and hum.MoveDirection or dir
		end
		local qPower = math.floor(clamp(power or 0, 0, 1) * 100 + 0.0001) / 100
		return {
			ball,
			action,
			qPower,
			getLiveKickModifiers(),
			cf,
			cf:VectorToObjectSpace(mv),
		}
	end

	local cachedTouch, cachedKick, cachedAimPt, cachedVotekickRespond = nil, nil, nil, nil
	local syncVotekickConns = nil
	local StarterGuiSvc = game:GetService("StarterGui")
	local function getVotekickRespondRemote()
		local rem = ReplicatedStorage:FindFirstChild("Remotes")
		local menu = rem and rem:FindFirstChild("Menu")
		local vk = menu and menu:FindFirstChild("Votekick")
		return vk and vk:FindFirstChild("Respond") or nil
	end
	local function firePayload(payload, onResult)
		local touch = cachedTouch or getTouchRemote()
		if not touch then return false end
		task.spawn(function()
			local ok, res = pcall(function() return touch:InvokeServer(payload) end)
			local confirmed = (ok and res == true)
			if onResult then onResult(confirmed) end
			if confirmed and gameTouchMod and type(gameTouchMod.Confirm) == "function" then
				task.spawn(function() pcall(gameTouchMod.Confirm, true) end)
			end
		end)
		local kickEv = cachedKick or touch:FindFirstChild("Kick")
		if isRemoteEventLike(kickEv) then
			pcall(function() kickEv:FireServer(payload) end)
		end
		return true
	end

	local cachedLimbChar = nil
	local cachedLimbs = {}
	local function getLimbs(char)
		if char ~= cachedLimbChar then
			cachedLimbChar = char
			cachedLimbs = {}
			if char then
				for _, part in ipairs(char:GetChildren()) do
					if part:IsA("BasePart") then
						table.insert(cachedLimbs, part)
					end
				end
			end
		end
		return cachedLimbs
	end

	local function getClosestLimbDist(hrp, ball)
		local bp = ball.Position
		local best = math.huge
		local limbs = getLimbs(hrp.Parent)
		for i = 1, #limbs do
			local part = limbs[i]
			if part and part.Parent then
				local hp = part.Position
				local dx, dz = bp.X - hp.X, bp.Z - hp.Z
				local dNow = math.sqrt(dx * dx + dz * dz)
				if dNow < best then best = dNow end
			end
		end
		if best == math.huge then
			local hp = hrp.Position
			local dx, dz = bp.X - hp.X, bp.Z - hp.Z
			best = math.sqrt(dx * dx + dz * dz)
		end
		return best
	end

	local function touchBallWithLimbs(hrp, ball)
		if type(firetouchinterest) ~= "function" or not hrp or not ball then return end
		local limbs = getLimbs(hrp.Parent)
		task.spawn(function()
			for i = 1, #limbs do
				local part = limbs[i]
				if part and part.Parent then
					pcall(firetouchinterest, part, ball, 0)
				end
			end
			for i = 1, #limbs do
				local part = limbs[i]
				if part and part.Parent then
					pcall(firetouchinterest, part, ball, 1)
				end
			end
		end)
	end

	local function inRange(hrp, ball, rangeStuds)
		local radius = clamp(rangeStuds, 1, 30) * 0.5
		return getClosestLimbDist(hrp, ball) <= (radius + 2.2)
	end

	local reachToken = 0
	local lastDetectAt = 0
	local kickCharging = false
	local peakChargePower = 0
	local lastReleasedPower = 0
	local lastReleasedAt = 0
	local touchAimUntil = 0
	local function runReachWindow(duration, action, fixedPower)
		reachToken = reachToken + 1
		local myTok = reachToken
		local dur = math.max(tonumber(duration) or 0.55, 0.55)
		local act = action
		local livePwr = fixedPower
		if livePwr == nil then
			livePwr = S.powerLock and getEffectivePower(act or "Shoot") or math.max(getLiveChargePower(), peakChargePower or 0)
		end
		if not act then
			local vals = getValues()
			local goalie = vals and vals:FindFirstChild("Goalie")
			if livePwr <= 0.3 then
				act = (goalie and goalie.Value == true) and "Save" or "Dribble"
			else
				act = "Shoot"
			end
		end

		local confirmed = false

		local function trySend()
			if confirmed then return end
			local hrp, ball = getHRP(), getBall()
			if not (hrp and ball and not ball.Anchored) then return end
			local hitOk = S.reachOn and inRange(hrp, ball, S.reach) or inRange(hrp, ball, 9)
			if not hitOk then return end

			local hum = getHum()
			local dir = flatUnit(hrp.CFrame.LookVector)
			local aimed = false
			if S.lmbAutoAim and act == "Shoot" then
				local aimPt = getAimPoint() or cachedAimPt
				if aimPt then
					dir = flatUnit(aimPt - ball.Position, dir)
					aimed = true
				end
			end
			local useCF = aimed and CFrame.lookAt(hrp.Position, hrp.Position + dir) or hrp.CFrame
			if aimed then hrp.CFrame = useCF end
			local moveVec = aimed and dir or (hum and hum.MoveDirection or Vector3.zero)
			local pwr = S.powerLock and getEffectivePower(act, ball) or livePwr
			if act == "Shoot" then
				pwr = applySmartPowerCap(pwr, ball)
				if pwr <= 0.3 then pwr = 0.35 end
			end
			local payload = buildPayload(ball, act, pwr, useCF, dir, moveVec)
			local touch = getTouchRemote()
			if not touch then return end
			local kickEv = touch:FindFirstChild("Kick")
			if isRemoteEventLike(kickEv) then
				pcall(function() kickEv:FireServer(payload) end)
			end
			task.spawn(function()
				local ok, res = pcall(function() return touch:InvokeServer(payload) end)
				if ok and res == true then
					confirmed = true
					if gameTouchMod and type(gameTouchMod.Confirm) == "function" then
						pcall(gameTouchMod.Confirm, true)
					end
				end
			end)
		end

		-- Ilk denemeyi beklemeden aninda (0ms) gonder, onay gelene kadar her karede tekrarla
		trySend()

		task.spawn(function()
			local start = os.clock()
			while alive and myTok == reachToken and not confirmed and (os.clock() - start) < dur do
				RunService.RenderStepped:Wait()
				if not alive or myTok ~= reachToken or confirmed then break end
				trySend()
			end
		end)
	end

	local boundsHookSeen = false
	local triggerManualReach = nil
	local lastPressDribAt = 0
	local function refreshHookCache()
		local t = getTouchRemote()
		cachedTouch = t
		cachedKick = t and t:FindFirstChild("Kick") or nil
		cachedVotekickRespond = getVotekickRespondRemote()
		if S.lmbAutoAim or S.smartPower or S.autoAim or S.autoShoot or S.manShoot then
			cachedAimPt = getAimPoint()
		end
	end

	local function hookNamecall()
		if namecallHooked then return true end
		if type(hookmetamethod) ~= "function" or type(getnamecallmethod) ~= "function" then return false end
		local ok = pcall(function()
			local wrap = type(newcclosure) == "function" and newcclosure or function(f) return f end
			local inHook = false
			local oldNC
			oldNC = hookmetamethod(game, "__namecall", wrap(function(self, ...)
				if alive and not inHook then
					local method = getnamecallmethod()
					if S.antiVotekick and cachedVotekickRespond and self == cachedVotekickRespond and method == "FireServer" then
						return nil
					elseif S.antiVotekick and self == StarterGuiSvc and method == "SetCore" then
						local coreName, info = ...
						if coreName == "SendNotification" and type(info) == "table" and info.Button1 == "Yes" and info.Button2 == "No" and type(info.Title) == "string" and info.Title:sub(1, 5) == "Kick " then
							if typeof(info.Callback) == "Instance" and info.Callback:IsA("BindableFunction") then
								task.spawn(function() pcall(function() info.Callback:Invoke("No") end) end)
							end
							return nil
						end
					elseif (S.reachOn or S.manShoot or S.manDribble or S.manTackle or S.manSave) and self == Workspace and method == "GetPartBoundsInBox" then
						local cf, sz, params = ...
						if typeof(sz) == "Vector3" and sz.X <= 8 and sz.Y <= 8 and sz.Z <= 8 then
							boundsHookSeen = true
							local r = 0
							if S.reachOn and S.reach > r then r = S.reach end
							if S.manShoot and S.manShootRange > r then r = S.manShootRange end
							if S.manDribble and S.manDribbleRange > r then r = S.manDribbleRange end
							if S.manTackle and S.manTackleRange > r then r = S.manTackleRange end
							if S.manSave and S.manSaveRange > r then r = S.manSaveRange end
							local d = clamp(r, 1, 30) + 2.5
							return oldNC(self, cf, Vector3.new(d, math.max(d, 30), d), params)
						end
					elseif not AIM_MOBILE and (S.reachOn or S.powerLock or S.lmbAutoAim or S.ground or S.curveR or S.curveL or (S.manShoot and S.manFullPower)) then
						local touch, kick = cachedTouch, cachedKick
						if touch and (self == touch or self == kick) and (method == "InvokeServer" or method == "FireServer") then
							local t2 = select(1, ...)
							if type(t2) == "table" and type(t2[2]) == "string" then
								inHook = true
								pcall(function()
									if S.manShoot and S.manFullPower and t2[2] == "Shoot" then
										t2[3] = 1
									elseif S.powerLock then
										local p = clamp(S.power or 1, 0.05, 1)
										if S.smartPower and t2[2] == "Shoot" and cachedAimPt and typeof(t2[1]) == "Instance" then
											local bp = t2[1].Position
											local gd = (Vector3.new(bp.X, 0, bp.Z) - Vector3.new(cachedAimPt.X, 0, cachedAimPt.Z)).Magnitude
											if gd <= 14 then p = math.min(p, 0.45)
											elseif gd <= 28 then p = math.min(p, 0.65)
											elseif gd <= 45 then p = math.min(p, 0.85) end
										end
										t2[3] = math.floor(p * 100 + 0.0001) / 100
									end
									if type(t2[4]) == "table" then
										if S.ground then t2[4].Ground = true end
										if S.curveR then t2[4].Right = true end
										if S.curveL then t2[4].Left = true end
									end
									if S.lmbAutoAim and t2[2] == "Shoot" and cachedAimPt and typeof(t2[1]) == "Instance" and typeof(t2[5]) == "CFrame" then
										local bp = t2[1].Position
										local hp = t2[5].Position
										local flat = Vector3.new(cachedAimPt.X - bp.X, 0, cachedAimPt.Z - bp.Z)
										if flat.Magnitude >= 0.05 then
											local dir = flat.Unit
											local aimedCF = CFrame.lookAt(hp, hp + dir)
											t2[5] = aimedCF
											t2[6] = aimedCF:VectorToObjectSpace(dir)
										end
									end
								end)
								inHook = false
								return oldNC(self, t2)
							end
						end
					end
				end
				return oldNC(self, ...)
			end))
			namecallHooked = true
		end)
		return ok and namecallHooked
	end

	local function hookGameModules()
		refreshHookCache()
		hookNamecall()
		-- Lobideyken karakter olmadigi icin Touch/Charge modulleri CharacterAdded:Wait() ile scripti dondurur!
		-- Bu yuzden karakter spawn olmadan require() cagirma.
		if not getChar() then return namecallHooked end
		local mods = ReplicatedStorage:FindFirstChild("Modules")
		local touchObj = mods and mods:FindFirstChild("Touch")
		if not (touchObj and touchObj:IsA("ModuleScript")) then return namecallHooked end

		if not gameTouchMod then
			local ok, mod = pcall(require, touchObj)
			if ok and type(mod) == "table" then gameTouchMod = mod end
		end
		local chargeObj = touchObj:FindFirstChild("Charge")
		if chargeObj and chargeObj:IsA("ModuleScript") and not origChargeGet then
			local ok2, cmod = pcall(require, chargeObj)
			if ok2 and type(cmod) == "table" and type(cmod.Get) == "function" then
				gameChargeMod = cmod
				origChargeGet = cmod.Get
				cmod.Get = function(...)
					if alive and S.powerLock then return getEffectivePower("Shoot") end
					return origChargeGet(...)
				end
				if type(cmod.Charge) == "function" and not origChargeCharge then
					origChargeCharge = cmod.Charge
					cmod.Charge = function(...)
						if alive and S.manDribble and not S.manShoot then
							return
						end
						return origChargeCharge(...)
					end
				end
			end
		end
		if gameTouchMod and type(gameTouchMod.Detect) == "function" and not origTouchDetect then
			origTouchDetect = gameTouchMod.Detect
			gameTouchMod.Detect = function(duration, action, ...)
				lastDetectAt = os.clock()
				if alive and (S.manShoot or S.manDribble or S.manTackle or S.manSave) and triggerManualReach then
					if not (S.manDribble and not S.manShoot and (os.clock() - lastPressDribAt) < 0.35) then
						triggerManualReach(action, math.max(getLiveChargePower(), peakChargePower or 0))
					end
				elseif alive and not boundsHookSeen and (S.reachOn or S.lmbAutoAim or S.powerLock) then
					local livePwr = S.powerLock and getEffectivePower(action) or math.max(getLiveChargePower(), peakChargePower or 0)
					runReachWindow(duration, action, livePwr)
				end
				return origTouchDetect(duration, action, ...)
			end
		end
		return origChargeGet ~= nil or namecallHooked
	end

	local function syncGameToggle(kind, value)
		if not gameTouchMod then hookGameModules() end
		if not gameTouchMod then return end
		pcall(function()
			if kind == "curveR" and type(gameTouchMod.CurveR) == "function" then gameTouchMod.CurveR(value and true or false)
			elseif kind == "curveL" and type(gameTouchMod.CurveL) == "function" then gameTouchMod.CurveL(value and true or false)
			elseif kind == "ground" and type(gameTouchMod.Ground) == "function" then gameTouchMod.Ground(value and true or false) end
		end)
	end

	local function kickBall(action, power, opts)
		opts = opts or {}
		local ball, hrp = opts.ball or getBall(), getHRP()
		if not ball or not hrp then return false end
		local now = os.clock()
		if not opts.ignoreCooldown and now - S.lastKick < 0.10 then return false end
		S.lastKick = now
		action = action or "Shoot"
		power = power or getEffectivePower(action, ball)

		local aimLocked, rawDir = false, opts.dir
		if rawDir and rawDir.Magnitude >= 0.05 then
			aimLocked = true
		elseif action == "Shoot" and (opts.autoAim ~= false) and S.autoAim then
			local aimPt = getAimPoint() or cachedAimPt
			if aimPt then rawDir = aimPt - ball.Position aimLocked = true end
		end
		local dir = flatUnit(rawDir, hrp.CFrame.LookVector)
		if aimLocked and not opts.noSnap then hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + dir) end
		local useCF = aimLocked and CFrame.lookAt(hrp.Position, hrp.Position + dir) or hrp.CFrame
		local moveVec = aimLocked and dir or nil
		return firePayload(buildPayload(ball, action, power, useCF, dir, moveVec), opts.onResult)
	end

	local function kickToGoal()
		local ok, reason = canAct()
		if not ok then Aurora:Notify("Cadde X", reason, 2, "warn") return end
		local ball, target = getBall(), getAimPoint()
		if not ball or not target then Aurora:Notify("Cadde X", "Ball or goal not found", 2, "error") return end
		kickBall("Shoot", getEffectivePower("Shoot", ball), { ball = ball, dir = target - ball.Position })
	end

	local function passToTeammate()
		local ok, reason = canAct()
		if not ok then Aurora:Notify("Cadde X", reason, 2, "warn") return end
		local ball, hrp = getBall(), getHRP()
		if not ball or not hrp then return end
		local myTeam = LP.Team and LP.Team.Name
		local bestPos, bestDist = nil, math.huge
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= LP and (myTeam == nil or myTeam == "Spectating" or (pl.Team and pl.Team.Name == myTeam)) then
				local c = getCharFor(pl)
				local oHrp = c and c:FindFirstChild("HumanoidRootPart")
				if oHrp then
					local d = (oHrp.Position - hrp.Position).Magnitude
					if d > 5 and d < bestDist then
						bestDist = d
						bestPos = oHrp.Position + oHrp.AssemblyLinearVelocity * 0.25
					end
				end
			end
		end
		if not bestPos then Aurora:Notify("Cadde X", "No teammate to pass to", 2, "warn") return end
		local prevGround = S.ground
		S.ground = true
		kickBall("Shoot", clamp(bestDist / 85, 0.35, 0.85), { ball = ball, dir = bestPos - ball.Position, autoAim = false })
		S.ground = prevGround
	end

	local function fireTouchChild(childName, msg)
		local touch = getTouchRemote()
		local ev = touch and touch:FindFirstChild(childName)
		if isRemoteEventLike(ev) then
			pcall(function() ev:FireServer() end)
			if msg then Aurora:Notify("Cadde X", msg, 2, "success") end
		end
	end

	-- Görsel Yardımcıları ---------------------------------------------------
	local netTransparencyCache, rangeRings, trajParts = {}, {}, {}
	local lightingOriginal, ballEspHL, ballEspBB, trajFolder, goalPart, goalBB, landingPart = nil, nil, nil, nil, nil, nil, nil

	local function applyFullbright(on)
		if on then
			if not lightingOriginal then
				lightingOriginal = {
					Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime, FogEnd = Lighting.FogEnd,
					GlobalShadows = Lighting.GlobalShadows, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
				}
			end
			Lighting.Brightness = 3 Lighting.ClockTime = 14 Lighting.FogEnd = 100000
			Lighting.GlobalShadows = false Lighting.Ambient = Color3.fromRGB(185, 185, 185) Lighting.OutdoorAmbient = Color3.fromRGB(185, 185, 185)
		elseif lightingOriginal then
			pcall(function() for k, v in pairs(lightingOriginal) do Lighting[k] = v end end)
			lightingOriginal = nil
		end
	end

	local function applyClearNets(on)
		if on then
			local stadium = Workspace:FindFirstChild("Stadium")
			local fields = stadium and stadium:FindFirstChild("Fields")
			if not fields then return end
			for _, field in ipairs(fields:GetChildren()) do
				local decor = field:FindFirstChild("Decor")
				local nets = decor and decor:FindFirstChild("Nets")
				if nets then
					for _, d in ipairs(nets:GetDescendants()) do
						if d:IsA("BasePart") then
							if netTransparencyCache[d] == nil then netTransparencyCache[d] = d.Transparency end
							if d.Transparency < 0.78 then d.Transparency = 0.78 end
						end
					end
				end
			end
		else
			for part, origTr in pairs(netTransparencyCache) do
				if part and part.Parent then part.Transparency = origTr end
			end
			netTransparencyCache = {}
		end
	end

	local function applyFpsBoost(on)
		pcall(function()
			local fn = require(ReplicatedStorage.Modules.Options.Function)
			if type(fn.DrawMaps) == "function" then fn.DrawMaps(not on) end
			if type(fn.Shadows) == "function" then fn.Shadows(not on) end
			if type(fn.Sunrays) == "function" then fn.Sunrays(not on) end
			if type(fn.DepthOfField) == "function" then fn.DepthOfField(false) end
		end)
		Lighting.GlobalShadows = not on
	end

	local buildConfig = nil
	local function checkAutoSkill()
		if not S.autoSkill or not canAct() then return end
		local vals = getValues()
		if not vals then return end
		local sv, cv, uv = vals:FindFirstChild("Skill"), vals:FindFirstChild("Count"), vals:FindFirstChild("Unlocked")
		if not (sv and cv and uv) or uv.Value == true then return end
		if not buildConfig then pcall(function() buildConfig = require(ReplicatedStorage.Modules.Interface.Config.Build) end) end
		local sk = buildConfig and buildConfig.Skills and buildConfig.Skills[sv.Value]
		if sk and cv.Value >= sk.Length then fireTouchChild("Skill", nil) end
	end

	-- Crosshair
	local playerGui = LP:WaitForChild("PlayerGui")
	if playerGui:FindFirstChild("CaddeX_Crosshair") then playerGui.CaddeX_Crosshair:Destroy() end
	local crosshairGui = Instance.new("ScreenGui")
	crosshairGui.Name = "CaddeX_Crosshair"
	crosshairGui.ResetOnSpawn = false
	crosshairGui.IgnoreGuiInset = true
	crosshairGui.DisplayOrder = 9998
	crosshairGui.Enabled = false
	crosshairGui.Parent = playerGui
	local function makeCross(sz, pos)
		local f = Instance.new("Frame")
		f.BackgroundColor3 = Color3.new(1, 1, 1) f.BorderSizePixel = 0 f.Size = sz f.Position = pos f.Parent = crosshairGui
		local st = Instance.new("UIStroke") st.Color = Color3.new(0, 0, 0) st.Transparency = 0.5 st.Parent = f
	end
	makeCross(UDim2.fromOffset(2, 9), UDim2.new(0.5, -1, 0.5, -14))
	makeCross(UDim2.fromOffset(2, 9), UDim2.new(0.5, -1, 0.5, 5))
	makeCross(UDim2.fromOffset(9, 2), UDim2.new(0.5, -14, 0.5, -1))
	makeCross(UDim2.fromOffset(9, 2), UDim2.new(0.5, 5, 0.5, -1))

	local function clearBallEsp()
		if ballEspHL then pcall(function() ballEspHL:Destroy() end) ballEspHL = nil end
		if ballEspBB then pcall(function() ballEspBB:Destroy() end) ballEspBB = nil end
	end

	local function updateBallEsp()
		if not S.ballEsp then clearBallEsp() return end
		local ball = getBall()
		if not ball then clearBallEsp() return end
		if not ballEspHL or ballEspHL.Parent ~= ball then
			clearBallEsp()
			ballEspHL = Instance.new("Highlight")
			ballEspHL.Name = "CaddeX_BallHL" ballEspHL.Adornee = ball ballEspHL.FillColor = COL.accent
			ballEspHL.OutlineColor = Color3.new(1, 1, 1) ballEspHL.FillTransparency = 0.6 ballEspHL.OutlineTransparency = 0.05
			pcall(function() ballEspHL.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop end)
			ballEspHL.Parent = ball
			ballEspBB = Instance.new("BillboardGui")
			ballEspBB.Name = "CaddeX_BallBB" ballEspBB.Adornee = ball ballEspBB.AlwaysOnTop = true
			ballEspBB.Size = UDim2.fromOffset(180, 34) ballEspBB.StudsOffset = Vector3.new(0, 2.5, 0) ballEspBB.Parent = ball
			local lbl = Instance.new("TextLabel")
			lbl.Name = "Info" lbl.BackgroundTransparency = 1 lbl.Size = UDim2.new(1, 0, 1, 0)
			lbl.Font = Enum.Font.GothamBold lbl.TextSize = 13 lbl.TextColor3 = COL.accent
			lbl.TextStrokeTransparency = 0.55 lbl.TextStrokeColor3 = Color3.new(0, 0, 0) lbl.Parent = ballEspBB
		end
		local hrp = getHRP()
		local dist = hrp and (ball.Position - hrp.Position).Magnitude or 0
		local info = ballEspBB and ballEspBB:FindFirstChild("Info")
		if info then info.Text = string.format("BALL • %s m • %s spd", fmt(dist), fmt(ball.AssemblyLinearVelocity.Magnitude)) end
	end

	local function updateTrajectory()
		if not S.trajectory then for _, p in ipairs(trajParts) do p.Transparency = 1 end return end
		local ball = getBall()
		if not ball then for _, p in ipairs(trajParts) do p.Transparency = 1 end return end
		if not trajFolder then
			trajFolder = Instance.new("Folder") trajFolder.Name = "CaddeX_Trajectory" trajFolder.Parent = Workspace
			for i = 1, 24 do
				local p = Instance.new("Part")
				p.Shape = Enum.PartType.Ball p.Size = Vector3.new(0.32, 0.32, 0.32) p.Material = Enum.Material.Neon
				p.Anchored = true p.CanCollide = false p.CanQuery = false p.CanTouch = false p.Parent = trajFolder
				trajParts[i] = p
			end
		end
		local pos, vel, g = ball.Position, ball.AssemblyLinearVelocity, Workspace.Gravity
		for i, p in ipairs(trajParts) do
			local t = i * 0.045
			p.Position = pos + vel * t + Vector3.new(0, -0.5 * g * t * t, 0)
			p.Transparency = clamp(0.15 + i * 0.025, 0.15, 0.8)
			p.Color = COL.accent:Lerp(COL.accent2, i / #trajParts)
		end
	end

	local function updateLandingMarker()
		if not S.landingMarker then if landingPart then landingPart.Transparency = 1 end return end
		local ball = getBall()
		if not ball or ball.Anchored then if landingPart then landingPart.Transparency = 1 end return end
		local gY = getGroundY(ball.Position.X, ball.Position.Z, 4) - 2.9
		if ball.Position.Y <= gY + 2.5 then if landingPart then landingPart.Transparency = 1 end return end
		local g, vy = Workspace.Gravity, ball.AssemblyLinearVelocity.Y
		local h = math.max(ball.Position.Y - gY, 0.1)
		local tLand = (vy + math.sqrt(math.max(vy * vy + 2 * g * h, 0))) / math.max(g, 1)
		if tLand <= 0 or tLand > 6 then if landingPart then landingPart.Transparency = 1 end return end
		if not landingPart then
			landingPart = Instance.new("Part")
			landingPart.Name = "CaddeX_Landing" landingPart.Shape = Enum.PartType.Cylinder landingPart.Material = Enum.Material.Neon
			landingPart.Color = COL.pink landingPart.Anchored = true landingPart.CanCollide = false
			landingPart.CanQuery = false landingPart.CanTouch = false landingPart.CastShadow = false landingPart.Parent = Workspace
		end
		landingPart.Size = Vector3.new(0.14, 3.6, 3.6)
		landingPart.CFrame = CFrame.new(ball.Position.X + ball.AssemblyLinearVelocity.X * tLand, gY + 0.12, ball.Position.Z + ball.AssemblyLinearVelocity.Z * tLand) * CFrame.Angles(0, 0, math.rad(90))
		landingPart.Transparency = 0.35
	end

	local function updateGoalMarker()
		if not S.goalMarker then
			if goalPart then goalPart.Transparency = 1 end
			if goalBB then goalBB.Enabled = false end
			return
		end
		local pt, side = getAimPoint()
		if not pt then return end
		if not goalPart then
			goalPart = Instance.new("Part")
			goalPart.Name = "CaddeX_GoalMarker" goalPart.Shape = Enum.PartType.Ball goalPart.Size = Vector3.new(1.8, 1.8, 1.8)
			goalPart.Material = Enum.Material.Neon goalPart.Color = COL.accent goalPart.Anchored = true
			goalPart.CanCollide = false goalPart.CanQuery = false goalPart.CanTouch = false goalPart.Parent = Workspace
			goalBB = Instance.new("BillboardGui") goalBB.Adornee = goalPart goalBB.AlwaysOnTop = true
			goalBB.Size = UDim2.fromOffset(120, 26) goalBB.StudsOffset = Vector3.new(0, 2, 0) goalBB.Parent = goalPart
			local lbl = Instance.new("TextLabel")
			lbl.Name = "Info" lbl.BackgroundTransparency = 1 lbl.Size = UDim2.new(1, 0, 1, 0)
			lbl.Font = Enum.Font.GothamBold lbl.TextSize = 12 lbl.TextColor3 = COL.accent lbl.TextStrokeTransparency = 0.55 lbl.Parent = goalBB
		end
		goalPart.Transparency = 0.3 goalPart.Position = pt goalBB.Enabled = true
		local info = goalBB:FindFirstChild("Info")
		if info then info.Text = "TARGET • " .. tostring(side) end
	end

	local function updateRangeRings()
		local ball = getBall()
		local basePos = ball and ball.Position or nil
		local tNow = os.clock()
		local function setSphere(key, vis, diam, col, idx)
			local p = rangeRings[key]
			if not vis or not basePos then
				if p then p.Transparency = 1 end
				return
			end
			if not p or not p.Parent then
				p = Instance.new("Part")
				p.Name = "CaddeX_Sphere_" .. key
				p.Shape = Enum.PartType.Ball
				p.Material = Enum.Material.SmoothPlastic
				p.Anchored = true p.CanCollide = false p.CanQuery = false p.CanTouch = false p.CastShadow = false
				p.Parent = Workspace
				rangeRings[key] = p
			end
			local d = math.min(clamp(diam, 1, 30), 29)
			local c = S.rainbowRings and Color3.fromHSV((tNow * 0.25 + idx * 0.14) % 1, 0.85, 1) or col
			p.Size = Vector3.new(d, d, d)
			p.CFrame = CFrame.new(basePos)
			p.Color = c
			p.Transparency = 0.55
		end
		setSphere("shoot", S.reachVisual and S.autoShoot, S.autoShootRange, S.ringColors.shoot, 0)
		setSphere("dribble", S.reachVisual and S.autoDribble, S.autoDribbleRange, S.ringColors.dribble, 1)
		setSphere("tackle", S.reachVisual and S.autoTackle, S.autoTackleRange, S.ringColors.tackle, 2)
		setSphere("save", S.reachVisual and S.autoSave, S.autoSaveRange, S.ringColors.save, 3)
		setSphere("mshoot", S.reachVisual and S.manShoot, S.manShootRange, S.ringColors.shoot, 4)
		setSphere("mdribble", S.reachVisual and S.manDribble, S.manDribbleRange, S.ringColors.dribble, 5)
		setSphere("mtackle", S.reachVisual and S.manTackle, S.manTackleRange, S.ringColors.tackle, 6)
		setSphere("msave", S.reachVisual and S.manSave, S.manSaveRange, S.ringColors.save, 7)
		if rangeRings.reach then rangeRings.reach.Transparency = 1 end
	end

	-- ============================================================
	-- AURORA X TABS (CADDE FEATURES — PC KEYBINDS + MOBILE FLOAT BUTTONS)
	-- ============================================================
	local toggleRefs = {}
	local keySkipUntil = 0
	local keyBinds = {
		shootGoal = { kind = "key", value = Enum.KeyCode.G },
		passTeam = { kind = "key", value = Enum.KeyCode.Q },
		autoShoot = { kind = "key", value = Enum.KeyCode.J },
		autoDribble = nil,
		autoTackle = nil,
		autoSave = { kind = "key", value = Enum.KeyCode.U },
		manShoot = nil,
		manDribble = nil,
		manTackle = nil,
		manSave = nil,
		autoChase = nil,
		resetChar = { kind = "key", value = Enum.KeyCode.R },
		ballEsp = { kind = "key", value = Enum.KeyCode.V },
	}

	-- Aurora X style draggable round floating mobile buttons
	local mobileFloatBtns = {}
	local mobileBtnSize = 48
	local function paintMobBtn(id)
		local rec = mobileFloatBtns[id]
		if rec and rec.paint then pcall(rec.paint) end
	end
	local function createMobileFloatBtn(id, shortText, slotIdx, isToggle, getter, onTap)
		local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(900, 420)
		local col = math.floor((slotIdx - 1) / 4)
		local row = (slotIdx - 1) % 4
		local defaultPos = UDim2.fromOffset(
			math.clamp(vp.X - 52 - col * 58, 30, math.max(30, vp.X - 30)),
			math.clamp(82 + row * 58, 40, math.max(80, vp.Y - 40))
		)
		local b = new("TextButton", {
			Name = "AuroraCadde_" .. id,
			Text = "",
			AutoButtonColor = false,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(mobileBtnSize, mobileBtnSize),
			Position = defaultPos,
			BackgroundColor3 = T.card,
			BackgroundTransparency = 0.12,
			BorderSizePixel = 0,
			Visible = false,
			ZIndex = 44,
		}, { corner(mobileBtnSize / 2) })
		local bs = stroke(T.line, 2, 0.15)
		bs.Parent = b
		local lbl = label({
			Text = shortText,
			Font = Enum.Font.GothamBlack,
			TextSize = 11,
			TextColor3 = T.text,
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 45,
		})
		lbl.Parent = b
		b.Parent = gui

		local function paintMob()
			local on = isToggle and getter and getter() == true
			bs.Color = on and accent or T.line
			lbl.TextColor3 = on and accent or T.text
		end
		onAccent(function() paintMob() end)
		onThemeChange(function(k, c)
			if k == "card" then b.BackgroundColor3 = c
			elseif k == "line" or k == "text" then paintMob() end
		end)

		local activeInput, dragged, startIn, startPos = nil, false, nil, Vector2.zero
		b.InputBegan:Connect(function(i)
			if activeInput then return end
			if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
			activeInput, dragged, startIn = i, false, i.Position
			startPos = Vector2.new(b.Position.X.Offset, b.Position.Y.Offset)
		end)
		track(UserInputService.InputChanged:Connect(function(i)
			if not activeInput or i ~= activeInput then return end
			if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end
			local d = i.Position - startIn
			if d.Magnitude > 10 then dragged = true end
			if dragged then
				local v = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(900, 420)
				local nx = math.clamp(startPos.X + d.X, 26, math.max(26, v.X - 26))
				local ny = math.clamp(startPos.Y + d.Y, 26, math.max(26, v.Y - 26))
				b.Position = UDim2.fromOffset(nx, ny)
			end
		end))
		track(UserInputService.InputEnded:Connect(function(i)
			if not activeInput or i ~= activeInput then return end
			activeInput = nil
			if not dragged then
				pcall(onTap)
				paintMob()
			end
		end))

		local rec = { btn = b, defaultPos = defaultPos, paint = paintMob }
		mobileFloatBtns[id] = rec
		return rec
	end

	local function addKeyOrMobile(sec, keyTitle, keyId, shortLabel, slotIdx, isToggle, getter, onTap)
		if not AIM_MOBILE then
			sec:AddKeybind(keyTitle, keyBinds[keyId], function(b)
				keyBinds[keyId] = b
				keySkipUntil = os.clock() + 0.5
			end)
		else
			local rec = createMobileFloatBtn(keyId, shortLabel, slotIdx, isToggle, getter, onTap)
			sec:AddToggle(keyTitle .. " (Button)", false, function(on)
				rec.btn.Visible = on
				rec.paint()
			end)
		end
	end

	-- 2. SHOOT TAB (aimbot icon — Power, Aim, Curve & Auto Timing/Skills)
	local ShootTab = Window:AddTab("Shoot", "o")

	local kPower = ShootTab:AddSection("Power & Aim")
	toggleRefs.powerLock = kPower:AddToggle("Power Lock", S.powerLock, function(on)
		S.powerLock = on
		applyInstantChargeOption(on)
		if on then hookGameModules() end
	end)
	toggleRefs.smartPower = kPower:AddToggle("Smart Power", S.smartPower, function(on)
		S.smartPower = on
	end)
	toggleRefs.lmbAutoAim = kPower:AddToggle("Touch Auto Aim", S.lmbAutoAim, function(on)
		S.lmbAutoAim = on
		if on then hookGameModules() end
	end)
	kPower:AddToggle("Hub Auto Aim", S.autoAim, function(on) S.autoAim = on end)
	kPower:AddSlider("Kick Power", 5, 100, 100, function(v)
		S.power = clamp(v / 100, 0.05, 1)
	end, 5)

	local kAim = ShootTab:AddSection("Quick Actions")
	kAim:AddButton("Shoot to Goal", kickToGoal)
	kAim:AddButton("Pass to Teammate", passToTeammate)
	addKeyOrMobile(kAim, "Shoot to Goal Key", "shootGoal", "SHOOT", 1, false, nil, kickToGoal)
	addKeyOrMobile(kAim, "Pass Key", "passTeam", "PASS", 2, false, nil, passToTeammate)
	kAim:AddDropdown("Target Goal", { "Auto", "Home", "Away" }, S.goalSide, function(v) S.goalSide = v end)
	kAim:AddDropdown("Aim Corner", { "Center", "Left", "Right", "Random" }, S.aim, function(v) S.aim = v end)

	local kCurve = ShootTab:AddSection("Curve & Ground")
	kCurve:AddToggle("Right Curve", S.curveR, function(on) S.curveR = on syncGameToggle("curveR", on) end)
	kCurve:AddToggle("Left Curve", S.curveL, function(on) S.curveL = on syncGameToggle("curveL", on) end)
	kCurve:AddToggle("Ground Shot", S.ground, function(on) S.ground = on syncGameToggle("ground", on) end)

	local kAutoSet = ShootTab:AddSection("Auto Settings & Skills")
	kAutoSet:AddToggle("No Tackle Slowdown & CD", S.noTackleSlow, function(on) S.noTackleSlow = on end)
	kAutoSet:AddToggle("Auto Skill", S.autoSkill, function(on) S.autoSkill = on end)
	kAutoSet:AddButton("Tackle", function() kickBall("Tackle", 0) end)
	kAutoSet:AddButton("Goalkeeper Save", function() kickBall("Save", 0.15) end)
	kAutoSet:AddButton("Dive", function() kickBall("Dive", 0) end)
	kAutoSet:AddButton("Trigger Skill", function() fireTouchChild("Skill", "Skill triggered") end)

	-- 3. REACH TAB (hitbox icon — Auto Reach + Ring Visuals & Colors)
	local ReachTab = Window:AddTab("Reach", "o")

	local rAuto = ReachTab:AddSection("Auto Reach")
	toggleRefs.autoShoot = rAuto:AddToggle("Auto Shoot", S.autoShoot, function(on) S.autoShoot = on paintMobBtn("autoShoot") end)
	toggleRefs.autoDribble = rAuto:AddToggle("Auto Dribble", S.autoDribble, function(on) S.autoDribble = on paintMobBtn("autoDribble") end)
	toggleRefs.autoTackle = rAuto:AddToggle("Auto Tackle", S.autoTackle, function(on) S.autoTackle = on paintMobBtn("autoTackle") end)
	toggleRefs.autoSave = rAuto:AddToggle("Auto Goalkeeper", S.autoSave, function(on) S.autoSave = on paintMobBtn("autoSave") end)
	addKeyOrMobile(rAuto, "Auto Shoot Key", "autoShoot", "A.SHT", 3, true, function() return S.autoShoot end, function()
		if toggleRefs.autoShoot then toggleRefs.autoShoot.Set(not S.autoShoot) end
	end)
	addKeyOrMobile(rAuto, "Auto Dribble Key", "autoDribble", "DRIB", 4, true, function() return S.autoDribble end, function()
		if toggleRefs.autoDribble then toggleRefs.autoDribble.Set(not S.autoDribble) end
	end)
	addKeyOrMobile(rAuto, "Auto Tackle Key", "autoTackle", "TCKL", 5, true, function() return S.autoTackle end, function()
		if toggleRefs.autoTackle then toggleRefs.autoTackle.Set(not S.autoTackle) end
	end)
	addKeyOrMobile(rAuto, "Auto Goalkeeper Key", "autoSave", "GK", 6, true, function() return S.autoSave end, function()
		if toggleRefs.autoSave then toggleRefs.autoSave.Set(not S.autoSave) end
	end)
	rAuto:AddSlider("Auto Shoot Range", 4, 30, S.autoShootRange, function(v) S.autoShootRange = v end, 1)
	rAuto:AddSlider("Dribble Range", 3, 30, S.autoDribbleRange, function(v) S.autoDribbleRange = v end, 1)
	rAuto:AddSlider("Tackle Range", 3, 30, S.autoTackleRange, function(v) S.autoTackleRange = v end, 1)
	rAuto:AddSlider("Goalkeeper Range", 6, 30, S.autoSaveRange, function(v) S.autoSaveRange = v end, 1)

	local rMan = ReachTab:AddSection("Manual Reach")
	toggleRefs.manShoot = rMan:AddToggle("Manual Shoot", S.manShoot, function(on) S.manShoot = on paintMobBtn("manShoot") if on then hookGameModules() end end)
	rMan:AddToggle("Manual Shoot 100% Power", S.manFullPower, function(on) S.manFullPower = on if on then hookGameModules() end end)
	toggleRefs.manDribble = rMan:AddToggle("Manual Dribble", S.manDribble, function(on) S.manDribble = on paintMobBtn("manDribble") if on then hookGameModules() end end)
	toggleRefs.manTackle = rMan:AddToggle("Manual Tackle", S.manTackle, function(on) S.manTackle = on paintMobBtn("manTackle") if on then hookGameModules() end end)
	toggleRefs.manSave = rMan:AddToggle("Manual Goalkeeper", S.manSave, function(on) S.manSave = on paintMobBtn("manSave") if on then hookGameModules() end end)
	addKeyOrMobile(rMan, "Manual Shoot Key", "manShoot", "M.SHT", 10, true, function() return S.manShoot end, function()
		if toggleRefs.manShoot then toggleRefs.manShoot.Set(not S.manShoot) end
	end)
	addKeyOrMobile(rMan, "Manual Dribble Key", "manDribble", "M.DRB", 11, true, function() return S.manDribble end, function()
		if toggleRefs.manDribble then toggleRefs.manDribble.Set(not S.manDribble) end
	end)
	addKeyOrMobile(rMan, "Manual Tackle Key", "manTackle", "M.TCK", 12, true, function() return S.manTackle end, function()
		if toggleRefs.manTackle then toggleRefs.manTackle.Set(not S.manTackle) end
	end)
	addKeyOrMobile(rMan, "Manual Goalkeeper Key", "manSave", "M.GK", 13, true, function() return S.manSave end, function()
		if toggleRefs.manSave then toggleRefs.manSave.Set(not S.manSave) end
	end)
	rMan:AddSlider("Manual Shoot Range", 4, 30, S.manShootRange, function(v) S.manShootRange = v end, 1)
	rMan:AddSlider("Manual Dribble Range", 3, 30, S.manDribbleRange, function(v) S.manDribbleRange = v end, 1)
	rMan:AddSlider("Manual Tackle Range", 3, 30, S.manTackleRange, function(v) S.manTackleRange = v end, 1)
	rMan:AddSlider("Manual Goalkeeper Range", 6, 30, S.manSaveRange, function(v) S.manSaveRange = v end, 1)

	local rVis = ReachTab:AddSection("Reach Sphere Visuals & Colors")
	rVis:AddToggle("Show Reach Spheres", S.reachVisual, function(on) S.reachVisual = on end)
	rVis:AddToggle("Rainbow Reach Spheres", S.rainbowRings, function(on) S.rainbowRings = on end)
	local function addRingColor(title, key)
		rVis:AddColorPicker(title, S.ringColors[key], function(c)
			if S.rainbowRings then return end
			S.ringColors[key] = c
		end)
	end
	addRingColor("Shoot Sphere Color", "shoot")
	addRingColor("Dribble Sphere Color", "dribble")
	addRingColor("Tackle Sphere Color", "tackle")
	addRingColor("Goalkeeper Sphere Color", "save")

	-- 4. MOVEMENT TAB (movement icon — Jump, Auto Chase & Utility)
	local MoveTab = Window:AddTab("Movement", "o")

	local mJump = MoveTab:AddSection("Jump")
	mJump:AddToggle("JumpHeight Boost", S.jumpOn, function(on)
		S.jumpOn = on
		if not on then local h = getHum() if h then h.UseJumpPower = S.defaultUseJumpPower h.JumpHeight = S.defaultJump end end
	end)
	mJump:AddToggle("Infinite Jump", S.infJump, function(on) S.infJump = on end)
	mJump:AddSlider("JumpHeight", 7, 80, S.jump, function(v) S.jump = v end, 1)

	local mChase = MoveTab:AddSection("Auto Chase")
	toggleRefs.autoChase = mChase:AddToggle("Auto Ball Chase", S.autoChase, function(on) S.autoChase = on paintMobBtn("autoChase") end)
	mChase:AddToggle("Face Ball", S.faceBall, function(on) S.faceBall = on end)
	addKeyOrMobile(mChase, "Auto Chase Key", "autoChase", "CHASE", 7, true, function() return S.autoChase end, function()
		if toggleRefs.autoChase then toggleRefs.autoChase.Set(not S.autoChase) end
	end)
	mChase:AddSlider("Chase Speed", 10, 45, S.chaseSpeed, function(v) S.chaseSpeed = v end, 1)

	local mUtil = MoveTab:AddSection("Utility")
	mUtil:AddToggle("Anti AFK", S.antiAfk, function(on) S.antiAfk = on end)
	mUtil:AddToggle("Anti-Ragdoll", S.antiRagdoll, function(on) S.antiRagdoll = on end)
	mUtil:AddToggle("Anti-Votekick", S.antiVotekick, function(on)
		S.antiVotekick = on
		if syncVotekickConns then syncVotekickConns(on) end
		if on then hookGameModules() end
	end)

	if AIM_MOBILE then
		local pMob = MoveTab:AddSection("Mobile Floating Buttons")
		pMob:AddButton("Reset Floating Button Positions", function()
			for _, rec in pairs(mobileFloatBtns) do
				if rec.btn and rec.btn.Parent then rec.btn.Position = rec.defaultPos end
			end
			Aurora:Notify("Mobile", "Floating button positions reset.", 2, "success")
		end)
		pMob:AddSlider("Floating Button Size", 36, 84, mobileBtnSize, function(v)
			mobileBtnSize = v
			for _, rec in pairs(mobileFloatBtns) do
				if rec.btn and rec.btn.Parent then
					rec.btn.Size = UDim2.fromOffset(v, v)
					local c = rec.btn:FindFirstChildOfClass("UICorner")
					if c then c.CornerRadius = UDim.new(0, v / 2) end
				end
			end
		end, 2)
		pMob:AddLabel("Tap any floating button to toggle/run. Drag to reposition anywhere on screen.")
	end

	-- 5. ESP TAB (esp icon — ESP & World)
	local EspTab = Window:AddTab("ESP", "o")

	local vEsp = EspTab:AddSection("Ball ESP")
	toggleRefs.ballEsp = vEsp:AddToggle("Ball ESP", S.ballEsp, function(on) S.ballEsp = on paintMobBtn("ballEsp") end)
	vEsp:AddToggle("Ball Trajectory Line", S.trajectory, function(on) S.trajectory = on end)
	vEsp:AddToggle("Ball Landing Marker", S.landingMarker, function(on) S.landingMarker = on end)
	vEsp:AddToggle("Goal Target Marker", S.goalMarker, function(on) S.goalMarker = on end)
	addKeyOrMobile(vEsp, "Ball ESP Key", "ballEsp", "B.ESP", 8, true, function() return S.ballEsp end, function()
		if toggleRefs.ballEsp then toggleRefs.ballEsp.Set(not S.ballEsp) end
	end)

	local vWorld = EspTab:AddSection("Camera & World")
	vWorld:AddToggle("Fullbright", S.fullbright, function(on) S.fullbright = on applyFullbright(on) end)
	vWorld:AddToggle("Transparent Goal Nets", S.clearNets, function(on) S.clearNets = on applyClearNets(on) end)
	vWorld:AddToggle("FPS Boost", S.fpsBoost, function(on) S.fpsBoost = on applyFpsBoost(on) end)
	vWorld:AddToggle("Crosshair", S.crosshair, function(on) S.crosshair = on crosshairGui.Enabled = on end)
	vWorld:AddSlider("Camera FOV", 70, 120, S.fov, function(v)
		S.fov = v
		local cam = Workspace.CurrentCamera
		if cam and cam.CameraType == Enum.CameraType.Custom then cam.FieldOfView = v end
	end, 1)

	-- 7. VISUALS TAB (ONLY Custom Sky — exact AuraX_main order!)
	local VisTab = Window:AddTab("Visuals", "o")
	local v3 = VisTab:AddSection("Custom Sky")
	v3:AddDropdown("Sky Preset", SkyAPI.Order, "Default", function(o)
		SkyAPI.Set(o)
		Aurora:Notify("Custom Sky", T_("Sky: ") .. tostring(o), 2.5)
	end)
	v3:AddToggle("Sky Details", true, function(on) SkyAPI.SetDetail(on) end)
	v3:AddToggle("Shooting Stars", true, function(on) SkyAPI.SetShooting(on) end)
	v3:AddToggle("Rain Screen Effects", true, function(on) SkyAPI.SetScreen(on) end)
	v3:AddToggle("Lightning", true, function(on) SkyAPI.SetLightning(on) end)
	v3:AddToggle("Rain Sound", true, function(on) SkyAPI.SetSound(on) end)
	v3:AddToggle("Thunder Sound", true, function(on) SkyAPI.SetThunder(on) end)
	v3:AddSlider("Rain Volume", 0, 100, 60, function(v) SkyAPI.SetVolume(v / 100) end, 5)
	v3:AddSlider("Cloud Cover", 0, 1, 0.5, function(v) SkyAPI.Over("cover", v) end, 0.05)
	v3:AddToggle("Particles", true, function(on) SkyAPI.SetParticles(on) end)
	v3:AddSlider("Particle Density", 0.2, 3, 1, function(v) SkyAPI.SetDensity(v) end, 0.1)
	v3:AddSlider("Star Count", 0, 5000, 3000, function(v) SkyAPI.Over("stars", math.floor(v)) end, 100)
	v3:AddSlider("Atmosphere Density", 0, 1, 0.3, function(v) SkyAPI.Over("dens", v) end, 0.05)
	v3:AddColorPicker("Atmosphere Color", Color3.fromRGB(200, 200, 255), function(c) SkyAPI.Over("acol", c) end)
	v3:AddColorPicker("Horizon Color", Color3.fromRGB(255, 150, 120), function(c) SkyAPI.Over("dec", c) end)
	v3:AddToggle("Apply Preset Time", true, function(on) SkyAPI.SetTime(on) end)
	v3:AddSlider("Sky Time", 0, 24, 12, function(v) SkyAPI.SetClock(v) end, 0.5)
	v3:AddButton("Reset Sky", function()
		SkyAPI.Reset()
		Aurora:Notify("Custom Sky", "Sky reset", 2.5)
	end)

	-- ============================================================
	-- DONGULER, KANCALAR & KISAYOLLAR
	-- ============================================================
	pcall(function() RunService:UnbindFromRenderStep("CaddeX_PowerBar") end)
	pcall(function() RunService:BindToRenderStep("CaddeX_PowerBar", Enum.RenderPriority.Last.Value, applyChargeBarPower) end)

	local function getAutoShootPower(ball)
		local live = math.max(getLiveChargePower(), peakChargePower or 0)
		if live > 0.3 then
			return applySmartPowerCap(live, ball)
		end
		return getEffectivePower("Shoot", ball)
	end

	local autoState = {
		shoot = { busy = 0, nextAt = 0 },
		dribble = { busy = 0, nextAt = 0 },
		tackle = { busy = 0, nextAt = 0 },
		save = { busy = 0, nextAt = 0 },
	}
	local function canSendAuto(st, now)
		return now >= st.nextAt and (st.busy == 0 or (now - st.busy) > 0.25)
	end
	local function markAutoDone(st, confirmed)
		st.busy = 0
		st.nextAt = os.clock() + (confirmed and 0.16 or 0.08)
	end

	local manDribHeld = false
	local function resetChargeBarFast()
		if gameChargeMod then
			if type(gameChargeMod.Cancel) == "function" then pcall(gameChargeMod.Cancel) end
			if type(gameChargeMod.Reset) == "function" then pcall(gameChargeMod.Reset) end
			if type(gameChargeMod.Hide) == "function" then pcall(gameChargeMod.Hide) end
		end
		local pg = LP:FindFirstChild("PlayerGui")
		local mainGui = pg and pg:FindFirstChild("Main")
		local gameGui = mainGui and mainGui:FindFirstChild("Game")
		local charge = gameGui and gameGui:FindFirstChild("Charge")
		if charge then
			local bar = charge:FindFirstChild("Bar")
			if bar and bar:IsA("GuiObject") then bar.Size = UDim2.new(0, 0, 1, 0) end
			charge.Visible = false
		end
	end

	local function stepAutoDribble(ball, hrp, now)
		local st = autoState.dribble
		local hum = getHum()
		local cf = hrp.CFrame
		local mv = (hum and hum.MoveDirection.Magnitude >= 0.05) and flatUnit(hum.MoveDirection, cf.LookVector) or flatUnit(cf.LookVector)

		-- Layer 1: Istemci topun ag sahibiyken ve ayaginin yanindayken yumusak hiz takibi
		if type(isnetworkowner) == "function" and (ball.Position - hrp.Position).Magnitude <= 10 then
			local okOwn, owned = pcall(isnetworkowner, ball)
			if okOwn and owned == true then
				local targetPos = hrp.Position + mv * 2.4
				local dx, dz = targetPos.X - ball.Position.X, targetPos.Z - ball.Position.Z
				local hv = hrp.AssemblyLinearVelocity
				local vx = clamp(dx * 5 + hv.X, -26, 26)
				local vz = clamp(dz * 5 + hv.Z, -26, 26)
				ball.AssemblyLinearVelocity = Vector3.new(vx, ball.AssemblyLinearVelocity.Y, vz)
			end
		end

		-- Layer 2: Saf Dribble paketi (rate-limit'e yakalanmadan)
		if not canSendAuto(st, now) then return end
		st.busy = now
		local payload = {
			ball,
			"Dribble",
			0.08,
			{ Ground = false, Right = false, Left = false },
			cf,
			cf:VectorToObjectSpace(mv),
		}
		firePayload(payload, function(ok)
			markAutoDone(st, ok)
		end)
	end

	local lastSkillCheck = 0
	local function stepAutoReach()
		if not alive or not canAct() then return end
		if not S.manDribble or S.manShoot then manDribHeld = false end
		local now = os.clock()
		if S.autoShoot or S.autoDribble or S.autoTackle or S.autoSave or manDribHeld then
			local ball, hrp = getBall(), getHRP()
			if ball and hrp and not ball.Anchored then
				local didShoot = false
				if S.autoShoot and inRange(hrp, ball, S.autoShootRange) then
					didShoot = true
					local st = autoState.shoot
					if canSendAuto(st, now) then
						st.busy = now
						local aimPt = getAimPoint() or cachedAimPt
						local shootDir = aimPt and (aimPt - ball.Position) or nil
						local pwr = getAutoShootPower(ball)
						kickBall("Shoot", pwr, {
							ball = ball,
							dir = shootDir,
							autoAim = true,
							ignoreCooldown = true,
							onResult = function(ok) markAutoDone(st, ok) end,
						})
					end
				end
				if not didShoot and S.autoDribble and inRange(hrp, ball, S.autoDribbleRange) then
					stepAutoDribble(ball, hrp, now)
				elseif not didShoot and manDribHeld and S.manDribble and not S.manShoot then
					resetChargeBarFast()
					if inRange(hrp, ball, S.manDribbleRange) then
						stepAutoDribble(ball, hrp, now)
					end
				end
				if S.autoTackle and inRange(hrp, ball, S.autoTackleRange) and isOpponentHoldingBall(ball) then
					local st = autoState.tackle
					if canSendAuto(st, now) then
						st.busy = now
						kickBall("Tackle", 0, {
							ball = ball,
							dir = flatUnit(ball.Position - hrp.Position, hrp.CFrame.LookVector),
							autoAim = false,
							noSnap = true,
							ignoreCooldown = true,
							onResult = function(ok) markAutoDone(st, ok) end,
						})
					end
				end
				if S.autoSave then
					local st = autoState.save
					if canSendAuto(st, now) then
						local ownSide = getAttackSide() == "Home" and "Away" or "Home"
						local netCF = getBox(getGoalTargetObj(ownSide))
						if netCF then
							local netDist = (ball.Position - netCF.Position).Magnitude
							local toward = netCF.Position - ball.Position
							local spd = ball.AssemblyLinearVelocity.Magnitude
							if inRange(hrp, ball, S.autoSaveRange) and netDist <= S.autoSaveRange and spd > 2 and toward.Magnitude > 0.1 and ball.AssemblyLinearVelocity.Unit:Dot(toward.Unit) > 0.3 then
								st.busy = now
								kickBall("Save", 0.15, {
									ball = ball,
									dir = -toward,
									autoAim = false,
									ignoreCooldown = true,
									onResult = function(ok) markAutoDone(st, ok) end,
								})
							end
						end
					end
				end
			end
		end
		if S.autoSkill and (now - lastSkillCheck) >= 0.12 then
			lastSkillCheck = now
			checkAutoSkill()
		end
	end

	track(RunService.RenderStepped:Connect(stepAutoReach))

	local manualTok = 0
	local lastManualTrig = 0
	triggerManualReach = function(actionHint, livePower)
		if not alive or not (S.manShoot or S.manDribble or S.manTackle or S.manSave) or not canAct() then return end
		local now = os.clock()
		if (now - lastManualTrig) < 0.06 then return end
		lastManualTrig = now
		manualTok = manualTok + 1
		local myTok = manualTok
		local pwrSnap = livePower
		if pwrSnap == nil then pwrSnap = getLiveChargePower() end

		task.spawn(function()
			local start = os.clock()
			local confirmed = false
			local busy = false
			local nextTry = 0
			while alive and myTok == manualTok and not confirmed and (os.clock() - start) < 0.55 do
				local tNow = os.clock()
				if not busy and tNow >= nextTry then
					local ball, hrp = getBall(), getHRP()
					if ball and hrp and not ball.Anchored then
						local chosen = nil
						if (actionHint == "Tackle" or actionHint == "Dive") and S.manTackle and inRange(hrp, ball, S.manTackleRange) then
							chosen = "Tackle"
						elseif S.manSave and inRange(hrp, ball, S.manSaveRange) then
							local vals = getValues()
							local goalie = vals and vals:FindFirstChild("Goalie")
							if not (S.manShoot or S.manDribble) or (goalie and goalie.Value == true) then
								chosen = "Save"
							end
						end
						if not chosen and S.manTackle and inRange(hrp, ball, S.manTackleRange) and (isOpponentHoldingBall(ball) or not (S.manShoot or S.manDribble)) then
							chosen = "Tackle"
						end
						if not chosen and S.manShoot and S.manDribble then
							if pwrSnap <= 0.3 and inRange(hrp, ball, S.manDribbleRange) then
								chosen = "Dribble"
							elseif inRange(hrp, ball, S.manShootRange) then
								chosen = "Shoot"
							end
						elseif not chosen and S.manShoot and inRange(hrp, ball, S.manShootRange) then
							chosen = "Shoot"
						elseif not chosen and S.manDribble and inRange(hrp, ball, S.manDribbleRange) then
							chosen = "Dribble"
						end

						if chosen then
							busy = true
							if chosen == "Dribble" then
								local hum = getHum()
								local cf = hrp.CFrame
								local mv = (hum and hum.MoveDirection.Magnitude >= 0.05) and hum.MoveDirection or cf.LookVector
								local payload = {
									ball,
									"Dribble",
									0.08,
									{ Ground = false, Right = false, Left = false },
									cf,
									cf:VectorToObjectSpace(mv),
								}
								firePayload(payload, function(ok)
									busy = false
									if ok then confirmed = true else nextTry = os.clock() + 0.06 end
								end)
							elseif chosen == "Tackle" then
								kickBall("Tackle", 0, {
									ball = ball,
									dir = flatUnit(ball.Position - hrp.Position, hrp.CFrame.LookVector),
									autoAim = false,
									noSnap = true,
									ignoreCooldown = true,
									onResult = function(ok)
										busy = false
										if ok then confirmed = true else nextTry = os.clock() + 0.06 end
									end,
								})
							elseif chosen == "Save" then
								local ownSide = getAttackSide() == "Home" and "Away" or "Home"
								local netCF = getBox(getGoalTargetObj(ownSide))
								local clearDir = netCF and (ball.Position - netCF.Position) or hrp.CFrame.LookVector
								kickBall("Save", 0.15, {
									ball = ball,
									dir = flatUnit(clearDir, hrp.CFrame.LookVector),
									autoAim = false,
									noSnap = true,
									ignoreCooldown = true,
									onResult = function(ok)
										busy = false
										if ok then confirmed = true else nextTry = os.clock() + 0.06 end
									end,
								})
							elseif chosen == "Shoot" then
								local recentRel = (os.clock() - lastReleasedAt) < 0.6 and lastReleasedPower or 0
								local realCharge = math.max(pwrSnap or 0, recentRel, getLiveChargePower())
								local pwr = nil
								if S.manShoot and S.manFullPower then
									pwr = 1
								elseif S.powerLock then
									pwr = getEffectivePower("Shoot", ball)
								elseif realCharge > 0.3 then
									pwr = applySmartPowerCap(realCharge, ball)
								end
								if pwr then
									local useAim = S.lmbAutoAim or S.autoAim
									local aimPt = useAim and (getAimPoint() or cachedAimPt) or nil
									local shootDir = aimPt and (aimPt - ball.Position) or nil
									kickBall("Shoot", pwr, {
										ball = ball,
										dir = shootDir,
										autoAim = useAim,
										noSnap = not useAim,
										ignoreCooldown = true,
										onResult = function(ok)
											busy = false
											if ok then confirmed = true else nextTry = os.clock() + 0.06 end
										end,
									})
								else
									local hum = getHum()
									local cf = hrp.CFrame
									local mv = (hum and hum.MoveDirection.Magnitude >= 0.05) and hum.MoveDirection or cf.LookVector
									local payload = {
										ball,
										"Dribble",
										0.08,
										{ Ground = false, Right = false, Left = false },
										cf,
										cf:VectorToObjectSpace(mv),
									}
									firePayload(payload, function(ok)
										busy = false
										if ok then confirmed = true else nextTry = os.clock() + 0.06 end
									end)
								end
							end
						end
					end
				end
				RunService.RenderStepped:Wait()
			end
		end)
	end

	local manTapTok = 0
	local lastKickPressAt = 0
	local lastKickReleaseAt = 0
	local touchAimTok = 0
	local lastTouchAimAt = 0

	local function triggerTouchAutoAim(pwrHint)
		if not (alive and (S.lmbAutoAim or S.autoAim) and canAct()) then return end
		local now = os.clock()
		if (now - lastTouchAimAt) < 0.12 then return end
		lastTouchAimAt = now
		touchAimTok = touchAimTok + 1
		local myTok = touchAimTok

		local pwr = tonumber(pwrHint) or 0
		if S.manShoot and S.manFullPower then
			pwr = 1
		elseif S.powerLock then
			pwr = getEffectivePower("Shoot")
		else
			if pwr <= 0.3 then
				local recentRel = (os.clock() - lastReleasedAt) < 0.6 and lastReleasedPower or 0
				pwr = math.max(getLiveChargePower(), peakChargePower, recentRel, 0.35)
			end
			pwr = applySmartPowerCap(pwr)
		end
		pwr = math.floor(clamp(pwr, 0.35, 1) * 100 + 0.0001) / 100

		local function getShootRange()
			local r = 12
			if S.reachOn and S.reach > r then r = S.reach end
			if S.manShoot and S.manShootRange > r then r = S.manShootRange end
			return r
		end

		local confirmed = false
		local busy = false
		local nextTry = 0

		local function tryAimKick()
			if confirmed or busy then return end
			local ball, hrp = getBall(), getHRP()
			if not (ball and hrp and not ball.Anchored) then return end
			if not inRange(hrp, ball, getShootRange()) then return end
			local aimPt = getAimPoint() or cachedAimPt
			if not aimPt then return end
			cachedAimPt = aimPt
			busy = true
			kickBall("Shoot", pwr, {
				ball = ball,
				dir = aimPt - ball.Position,
				autoAim = true,
				ignoreCooldown = true,
				onResult = function(ok)
					busy = false
					if ok then confirmed = true else nextTry = os.clock() + 0.06 end
				end,
			})
		end

		-- Ilk vurus aninda (0ms, oyunun Touch.Detect task.wait()'inden once!)
		tryAimKick()
		task.spawn(function()
			local t0 = os.clock()
			while alive and myTok == touchAimTok and not confirmed and (os.clock() - t0) < 0.45 do
				if not busy and os.clock() >= nextTry then
					tryAimKick()
				end
				RunService.RenderStepped:Wait()
			end
		end)
	end

	local function onManualKickPress()
		if not alive or not canAct() then return end
		local now = os.clock()
		if (now - lastKickPressAt) < 0.08 then return end
		lastKickPressAt = now
		kickCharging = true
		peakChargePower = 0
		lastReleasedPower = 0
		if not (S.manDribble and not S.manShoot) then return end
		manDribHeld = true
		lastPressDribAt = os.clock()
		resetChargeBarFast()
		manTapTok = manTapTok + 1
		local myTok = manTapTok
		local sentImmediate = false
		local ball0, hrp0 = getBall(), getHRP()
		if ball0 and hrp0 and not ball0.Anchored and inRange(hrp0, ball0, S.manDribbleRange) then
			autoState.dribble.nextAt = 0
			stepAutoDribble(ball0, hrp0, os.clock())
			sentImmediate = true
		end
		task.spawn(function()
			local t0 = os.clock()
			local confirmed = false
			local busy = false
			local nextTry = sentImmediate and (t0 + 0.10) or 0
			while alive and myTok == manTapTok and not confirmed and (os.clock() - t0) < 0.35 do
				if manDribHeld then
					RunService.RenderStepped:Wait()
				else
					local now = os.clock()
					if not busy and now >= nextTry then
						local b, h = getBall(), getHRP()
						if b and h and not b.Anchored and inRange(h, b, S.manDribbleRange) then
							local hum = getHum()
							local cf = h.CFrame
							local mv = (hum and hum.MoveDirection.Magnitude >= 0.05) and flatUnit(hum.MoveDirection, cf.LookVector) or flatUnit(cf.LookVector)
							local payload = {
								b,
								"Dribble",
								0.08,
								{ Ground = false, Right = false, Left = false },
								cf,
								cf:VectorToObjectSpace(mv),
							}
							busy = true
							firePayload(payload, function(ok)
								busy = false
								if ok then confirmed = true else nextTry = os.clock() + 0.10 end
							end)
						end
					end
					RunService.RenderStepped:Wait()
				end
			end
		end)
	end

	local function onManualKickRelease()
		local now = os.clock()
		if (now - lastKickReleaseAt) < 0.08 then return end
		lastKickReleaseAt = now
		manDribHeld = false
		local liveNow = getLiveChargePower()
		local peakNow = math.max(liveNow, peakChargePower)
		if peakNow > 0.05 then
			lastReleasedPower = peakNow
			lastReleasedAt = now
		end
		kickCharging = false
		peakChargePower = 0
		if S.manDribble and not S.manShoot and not S.manTackle and not S.manSave and (now - lastPressDribAt) < 0.25 then
			resetChargeBarFast()
			return
		end
		local hasManual = S.manShoot or S.manDribble or S.manTackle or S.manSave
		if not canAct() then return end
		local capturedPower = (not hasManual and S.powerLock) and getEffectivePower("Shoot") or peakNow
		if not hasManual and S.lmbAutoAim then
			if capturedPower > 0.3 or S.powerLock then
				triggerTouchAutoAim(capturedPower)
			elseif S.reachOn and not boundsHookSeen then
				runReachWindow(0.55, nil, capturedPower)
			end
			return
		end
		if hasManual then
			triggerManualReach(nil, capturedPower)
			return
		end
		if not hasManual and boundsHookSeen then return end
		if not hasManual and not (S.reachOn or S.lmbAutoAim or S.powerLock) then return end
		if not gameTouchMod then
			runReachWindow(0.55, nil, capturedPower)
			return
		end
		task.defer(function()
			if not alive then return end
			if (os.clock() - lastDetectAt) < 0.08 then return end
			runReachWindow(0.55, nil, capturedPower)
		end)
	end

	track(UserInputService.InputBegan:Connect(function(inp, gp)
		if gp or inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		onManualKickPress()
	end))

	track(UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		onManualKickRelease()
	end))

	-- Mobile Charge & Tackle buton dinleyicisi (mobilde LMB yerine Mobile.Charge/Tackle kullanilir)
	local boundMobCharge, boundMobTackle = nil, nil
	local function bindMobileTouchButtons()
		local pg = LP:WaitForChild("PlayerGui", 10)
		local mainG = pg and pg:WaitForChild("Main", 10)
		local gameG = mainG and mainG:WaitForChild("Game", 10)
		local mobG = gameG and gameG:WaitForChild("Mobile", 10)
		if not mobG or not alive then return end
		local chBtn = mobG:FindFirstChild("Charge")
		if chBtn and chBtn ~= boundMobCharge then
			boundMobCharge = chBtn
			pcall(function() track(chBtn.MouseEnter:Connect(onManualKickPress)) end)
			pcall(function() track(chBtn.MouseLeave:Connect(onManualKickRelease)) end)
			if chBtn:IsA("GuiButton") then
				pcall(function() track(chBtn.MouseButton1Down:Connect(onManualKickPress)) end)
				pcall(function() track(chBtn.MouseButton1Up:Connect(onManualKickRelease)) end)
			end
			pcall(function()
				track(chBtn.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.Touch then
						onManualKickPress()
					end
				end))
			end)
			pcall(function()
				track(chBtn.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.Touch then
						onManualKickRelease()
					end
				end))
			end)
		end
		local tkBtn = mobG:FindFirstChild("Tackle")
		if tkBtn and tkBtn ~= boundMobTackle then
			boundMobTackle = tkBtn
			local function onMobTackle()
				if S.manTackle and (os.clock() - lastDetectAt) >= 0.08 then
					triggerManualReach("Tackle", 0)
				end
			end
			pcall(function() track(tkBtn.MouseEnter:Connect(onMobTackle)) end)
			if tkBtn:IsA("GuiButton") then
				pcall(function() track(tkBtn.MouseButton1Down:Connect(onMobTackle)) end)
			end
			pcall(function()
				track(tkBtn.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.Touch then
						onMobTackle()
					end
				end))
			end)
		end
	end
	task.spawn(bindMobileTouchButtons)

	local vkOwnConn = nil
	local disabledVkConns = {}
	syncVotekickConns = function(disable)
		if type(getconnections) ~= "function" then return end
		local vkRem = cachedVotekickRespond or getVotekickRespondRemote()
		if not vkRem then return end
		if disable then
			pcall(function()
				for _, c in ipairs(getconnections(vkRem.OnClientEvent)) do
					if c ~= vkOwnConn then
						pcall(function() c:Disable() end)
						table.insert(disabledVkConns, c)
					end
				end
			end)
		else
			for _, c in ipairs(disabledVkConns) do
				pcall(function() c:Enable() end)
			end
			disabledVkConns = {}
		end
	end

	local function dismissVotekickPopup()
		task.spawn(function()
			local cg = game:GetService("CoreGui")
			local deadline = os.clock() + 1.5
			while alive and S.antiVotekick and os.clock() < deadline do
				local found = false
				pcall(function()
					local rg = cg:FindFirstChild("RobloxGui")
					local nf = rg and rg:FindFirstChild("NotificationFrame", true)
					if nf then
						for _, child in ipairs(nf:GetChildren()) do
							local isKick = false
							local noBtn = nil
							for _, d in ipairs(child:GetDescendants()) do
								if d:IsA("TextLabel") and type(d.Text) == "string" and d.Text:sub(1, 5) == "Kick " then
									isKick = true
								elseif d:IsA("TextButton") and d.Text == "No" then
									noBtn = d
								end
							end
							if isKick then
								found = true
								if noBtn then
									if type(firesignal) == "function" then
										pcall(firesignal, noBtn.MouseButton1Click)
										pcall(firesignal, noBtn.Activated)
									end
								end
								if child:IsA("GuiObject") then child.Visible = false end
							end
						end
					end
				end)
				if found then break end
				task.wait(0.05)
			end
		end)
	end

	task.spawn(function()
		local vkRem = getVotekickRespondRemote()
		if not vkRem then
			local rem = ReplicatedStorage:WaitForChild("Remotes", 10)
			local menu = rem and rem:WaitForChild("Menu", 10)
			local vk = menu and menu:WaitForChild("Votekick", 10)
			vkRem = vk and vk:WaitForChild("Respond", 10) or nil
		end
		if vkRem and vkRem:IsA("RemoteEvent") and alive then
			cachedVotekickRespond = vkRem
			vkOwnConn = track(vkRem.OnClientEvent:Connect(function(targetUid, reason)
				if not (alive and S.antiVotekick) then return end
				dismissVotekickPopup()
				local targetName = tostring(targetUid)
				local pl = (type(targetUid) == "number") and Players:GetPlayerByUserId(targetUid) or nil
				if pl then
					targetName = pl.Name
				elseif type(targetUid) == "number" then
					local okN, nm = pcall(function() return Players:GetNameFromUserIdAsync(targetUid) end)
					if okN and nm then targetName = nm end
				end
				if targetUid == LP.UserId then
					Aurora:Notify("Anti-Votekick", "Votekick started against YOU! Reason: " .. tostring(reason), 5, "warn")
				else
					Aurora:Notify("Anti-Votekick", "Auto-No: " .. targetName .. " (" .. tostring(reason) .. ")", 3, "info")
				end
			end))
			if S.antiVotekick then syncVotekickConns(true) end
		end
	end)

	local function onChargeAmountShown(amt)
		local num = tonumber(amt.Text)
		local pwr = num and (num / 100) or math.max(getLiveChargePower(), peakChargePower)
		if pwr > 0.05 then
			lastReleasedPower = pwr
			lastReleasedAt = os.clock()
		end
		if S.manShoot then
			triggerManualReach("Shoot", pwr)
		elseif S.lmbAutoAim or S.autoAim then
			triggerTouchAutoAim(pwr)
		end
	end

	local boundChargeAmt = nil
	local prevChargeAmtVis = false
	local function bindChargeAmountWatcher()
		local pg = LP:FindFirstChild("PlayerGui")
		local mainG = pg and pg:FindFirstChild("Main")
		local gameG = mainG and mainG:FindFirstChild("Game")
		local chG = gameG and gameG:FindFirstChild("Charge")
		local amt = chG and chG:FindFirstChild("Amount")
		if amt and amt:IsA("GuiObject") and amt ~= boundChargeAmt then
			boundChargeAmt = amt
			prevChargeAmtVis = amt.Visible
			track(amt:GetPropertyChangedSignal("Visible"):Connect(function()
				if not alive then return end
				local vis = amt.Visible
				if vis and not prevChargeAmtVis and (S.manShoot or S.lmbAutoAim or S.autoAim) then
					onChargeAmountShown(amt)
				end
				prevChargeAmtVis = vis
			end))
		end
	end

	track(RunService.RenderStepped:Connect(function()
		updateRangeRings()
		if kickCharging and (os.clock() - lastKickPressAt) >= 0.03 then
			local curP = getLiveChargePower()
			if curP > peakChargePower then peakChargePower = curP end
		end
		if S.manShoot or S.lmbAutoAim or S.autoAim then
			if not boundChargeAmt or not boundChargeAmt.Parent then
				bindChargeAmountWatcher()
			elseif boundChargeAmt.Visible and not prevChargeAmtVis then
				prevChargeAmtVis = true
				onChargeAmountShown(boundChargeAmt)
			elseif not boundChargeAmt.Visible and prevChargeAmtVis then
				prevChargeAmtVis = false
			end
		end
	end))

	local visAcc = 0
	local lastMobJump = 0
	track(RunService.Heartbeat:Connect(function(dt)
		local hum, hrp = getHum(), getHRP()
		if hum then
			if S.noTackleSlow and hum.WalkSpeed < (S.defaultWalk or 22) then hum.WalkSpeed = S.defaultWalk or 22 end
			if S.jumpOn then hum.UseJumpPower = false hum.JumpHeight = S.jump
			elseif S.noTackleSlow and hum.JumpHeight < (S.defaultJump or 7) then hum.JumpHeight = S.defaultJump or 7 end
			if AIM_MOBILE and S.infJump and hum.Jump and canAct() and (os.clock() - lastMobJump) >= 0.22 then
				lastMobJump = os.clock()
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
			if S.antiRagdoll then
				local st = hum:GetState()
				if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.Physics then
					hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				end
				local vals = getValues()
				local rg = vals and vals:FindFirstChild("Ragdoll")
				if rg and rg.Value == true then rg.Value = false end
			end
			if S.autoChase and hrp and canAct() then
				local ball = getBall()
				if ball and not ball.Anchored then
					local aimPt = getAimPoint()
					local faceDir = flatUnit(aimPt and (aimPt - ball.Position), ball.Position - hrp.Position)
					local goalPos = ball.Position - faceDir * 2.0
					local groundY = getGroundY(goalPos.X, goalPos.Z, hrp.Position.Y)
					local targetPos = Vector3.new(goalPos.X, groundY, goalPos.Z)
					hrp.CFrame = hrp.CFrame:Lerp(CFrame.lookAt(targetPos, targetPos + faceDir), clamp(dt * (S.chaseSpeed or 28), 0, 1))
					hrp.AssemblyLinearVelocity = Vector3.zero
				end
			elseif S.faceBall and hrp and canAct() then
				local ball = getBall()
				if ball then
					local dir = flatUnit(ball.Position - hrp.Position, hrp.CFrame.LookVector)
					hrp.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + dir)
				end
			end
		end

		local cam = Workspace.CurrentCamera
		if cam and cam.CameraType == Enum.CameraType.Custom and math.abs(cam.FieldOfView - S.fov) > 0.6 then
			cam.FieldOfView = S.fov
		end

		visAcc = visAcc + dt
		if visAcc >= 0.10 then
			visAcc = 0
			if not gameTouchMod and getChar() then
				task.spawn(hookGameModules)
			end
			if boundMobCharge == nil or not boundMobCharge.Parent then
				task.spawn(bindMobileTouchButtons)
			end
			refreshHookCache()
			updateBallEsp()
			updateTrajectory()
			updateLandingMarker()
			updateGoalMarker()
		end
	end))

	track(UserInputService.JumpRequest:Connect(function()
		if S.infJump and canAct() then
			local h = getHum()
			if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
		end
	end))

	track(LP.Idled:Connect(function()
		if not S.antiAfk then return end
		pcall(function()
			local vu = game:GetService("VirtualUser")
			vu:CaptureController()
			vu:ClickButton2(Vector2.new(0, 0))
		end)
	end))

	track(LP.CharacterAdded:Connect(function(char)
		task.wait(0.5)
		if not alive then return end
		local h = char:FindFirstChildOfClass("Humanoid") or char:FindFirstChild("Humanoid", true)
		if h then S.defaultWalk = h.WalkSpeed S.defaultJump = h.JumpHeight S.defaultUseJumpPower = h.UseJumpPower end
		task.spawn(function()
			hookGameModules()
			applyInstantChargeOption(S.powerLock)
			bindMobileTouchButtons()
		end)
		if S.fullbright then applyFullbright(true) end
		if S.crosshair then crosshairGui.Enabled = true end
	end))

	if not AIM_MOBILE then
		track(UserInputService.InputBegan:Connect(function(inp)
			if not alive or Aurora._keyListening or os.clock() < keySkipUntil or (Aurora._keySkipUntil and os.clock() < Aurora._keySkipUntil) or UserInputService:GetFocusedTextBox() then return end
			if matchesKey(inp, keyBinds.shootGoal) then kickToGoal()
			elseif matchesKey(inp, keyBinds.passTeam) then passToTeammate()
			elseif matchesKey(inp, keyBinds.autoShoot) and toggleRefs.autoShoot then toggleRefs.autoShoot.Set(not S.autoShoot)
			elseif matchesKey(inp, keyBinds.autoDribble) and toggleRefs.autoDribble then toggleRefs.autoDribble.Set(not S.autoDribble)
			elseif matchesKey(inp, keyBinds.autoTackle) and toggleRefs.autoTackle then toggleRefs.autoTackle.Set(not S.autoTackle)
			elseif matchesKey(inp, keyBinds.autoSave) and toggleRefs.autoSave then toggleRefs.autoSave.Set(not S.autoSave)
			elseif matchesKey(inp, keyBinds.manShoot) and toggleRefs.manShoot then toggleRefs.manShoot.Set(not S.manShoot)
			elseif matchesKey(inp, keyBinds.manDribble) and toggleRefs.manDribble then toggleRefs.manDribble.Set(not S.manDribble)
			elseif matchesKey(inp, keyBinds.manTackle) and toggleRefs.manTackle then toggleRefs.manTackle.Set(not S.manTackle)
			elseif matchesKey(inp, keyBinds.manSave) and toggleRefs.manSave then toggleRefs.manSave.Set(not S.manSave)
			elseif matchesKey(inp, keyBinds.autoChase) and toggleRefs.autoChase then toggleRefs.autoChase.Set(not S.autoChase)
			elseif matchesKey(inp, keyBinds.ballEsp) and toggleRefs.ballEsp then toggleRefs.ballEsp.Set(not S.ballEsp) end
		end))
	end

	-- Baslatma & Temizlik (Lobide donmamasi icin asenkron)
	task.spawn(function()
		refreshHookCache()
		hookNamecall()
		applyInstantChargeOption(S.powerLock)
		if getChar() then
			hookGameModules()
		end
		local h = getHum()
		if h then S.defaultWalk = h.WalkSpeed S.defaultJump = h.JumpHeight S.defaultUseJumpPower = h.UseJumpPower end
	end)

	if gui then
		gui.Destroying:Connect(function()
			alive = false
			pcall(function() RunService:UnbindFromRenderStep("CaddeX_PowerBar") end)
			if gameChargeMod then
				if origChargeGet then pcall(function() gameChargeMod.Get = origChargeGet end) origChargeGet = nil end
				if origChargeCharge then pcall(function() gameChargeMod.Charge = origChargeCharge end) origChargeCharge = nil end
				if origChargeReset then pcall(function() gameChargeMod.Reset = origChargeReset end) origChargeReset = nil end
			end
			if gameTouchMod and origTouchDetect then pcall(function() gameTouchMod.Detect = origTouchDetect end) origTouchDetect = nil end
			for _, c in ipairs(caddeConns) do pcall(function() c:Disconnect() end) end
			caddeConns = {}
			pcall(applyFullbright, false)
			pcall(applyFpsBoost, false)
			pcall(applyClearNets, false)
			pcall(applyInstantChargeOption, false)
			if syncVotekickConns then pcall(syncVotekickConns, false) end
			pcall(clearBallEsp)
			if trajFolder then pcall(function() trajFolder:Destroy() end) end
			if goalPart then pcall(function() goalPart:Destroy() end) end
			if landingPart then pcall(function() landingPart:Destroy() end) end
			for _, rp in pairs(rangeRings) do pcall(function() rp:Destroy() end) end
			rangeRings = {}
			if crosshairGui then pcall(function() crosshairGui:Destroy() end) end
		end)
	end
end)()

local Settings = Window:AddTab("Settings", "o")
local s1 = Settings:AddSection("Appearance & Scale")
s1:AddDropdown("Theme", { "Violet", "Ocean", "Mint", "Rose", "Amber", "Crimson", "Red", "Orange", "Gold", "Lime", "Emerald", "Teal", "Cyan", "Sky", "Blue", "Indigo", "Purple", "Magenta", "Pink", "Silver", "White" }, "Violet", function(o) Aurora:SetAccent(o, true) end)
s1:AddColorPicker("Custom accent", ACCENTS.Violet, function(c) Aurora:SetAccent(c, true) end)
s1:AddToggle("Rainbow Accent", false, function(on)
	isRainbowAccent = on
	if not on then
		Aurora:SetAccent(savedAccent, false)
	end
end)
s1:AddSlider("Menu Scale (Size)", 0.4, 1.5, ((UIS.TouchEnabled and not UIS.MouseEnabled) and 0.65 or 0.85), function(v)
	Aurora:SetMenuScale(v)
end, 0.05)
s1:AddButton("Reset Theme Colors", function()
	Aurora:ResetTheme()
	Aurora:Notify("Reset", "All theme colors and backgrounds were restored to defaults.", 3, "success")
end)

do
	local pnS = Settings:AddSection("Panic")
	local PN = { Key = { kind = "key", value = Enum.KeyCode.End }, Busy = false }
	local skipUntil = 0

	-- panic: tum ozellikleri kapatir, oyunun degerlerini geri yazar, arayuzu ve butun efektleri tamamen siler (sessiz, bildirim yok)
	local function panic()
		if PN.Busy then return end
		PN.Busy = true
		pcall(function()
			local hum = lp.Character and lp.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				if walkSpeedEnabled then hum.WalkSpeed = Aurora.Orig.WalkSpeed or 16 end
				if jumpPowerEnabled then hum.JumpPower = Aurora.Orig.JumpPower or 50 end
			end
		end)
		pcall(function()
			walkSpeedEnabled, jumpPowerEnabled = false, false
			enforcedClockTime, enforcedAmbient = nil, nil
			Aim.Enabled = false
			Hit.Enabled = false
			Aurora.FlyFlag.On = false
			if FovLock.Value then
				FovLock.On = false
				workspace.CurrentCamera.FieldOfView = Aurora.Orig.FOV
			end
			workspace.Gravity = Aurora.Orig.Gravity
		end)
		-- gui yok edilince tum Destroying dinleyicileri calisir: fly/noclip/radar/crosshair/yagmur/gokyuzu/ESP/hitbox temizlenir
		pcall(function() gui:Destroy() end)
		pcall(function()
			for _, o in ipairs(host:GetChildren()) do
				if string.sub(o.Name, 1, 6) == "Aurora" then o:Destroy() end
			end
		end)
		warn("[Aurora] panic: script unloaded")
	end

	pnS:AddButton("PANIC - Unload Script", panic)
	if not AIM_MOBILE then
		pnS:AddKeybind("Panic Key", PN.Key, function(b)
			PN.Key = b
			skipUntil = os.clock() + 0.5 -- tusu atarken basilan tus panic'i tetiklemesin
		end)
		table.insert(conns, UIS.InputBegan:Connect(function(i)
			if os.clock() < skipUntil or UIS:GetFocusedTextBox() then return end
			if matchesKey(i, PN.Key) then panic() end
		end))
	end

	-- istege bagli yuzen panic butonu (mobil icin): dokun = panic, surukle = tasi
	local pb = new("TextButton", {
		Name = "PanicButton", Text = "", AutoButtonColor = false, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(40, 40),
		BackgroundColor3 = T.card, BackgroundTransparency = 0.1, BorderSizePixel = 0, Visible = false, ZIndex = 45,
	}, { corner(20) })
	local pbs = stroke(T.err, 2, 0.1)
	pbs.Parent = pb
	label({ Text = "!", Font = Enum.Font.GothamBlack, TextSize = 22, TextColor3 = T.err, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 46 }).Parent = pb
	local vp0 = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
	pb.Position = UDim2.fromOffset(vp0.X - 40, vp0.Y * 0.3)
	pb.Parent = gui
	do
		local pressed, dragged, startIn, startPos, mv = false, false, nil, Vector2.new(0, 0), nil
		pb.InputBegan:Connect(function(i)
			if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
			pressed, dragged, startIn, mv = true, false, i.Position, i
			startPos = Vector2.new(pb.Position.X.Offset, pb.Position.Y.Offset)
			i.Changed:Connect(function()
				if i.UserInputState == Enum.UserInputState.End and pressed then
					pressed = false
					if not dragged and os.clock() >= (Aurora.NoClose or 0) then panic() end
				end
			end)
		end)
		table.insert(conns, UIS.InputChanged:Connect(function(i)
			if not pressed or i ~= mv then return end
			local d = i.Position - startIn
			if not dragged and d.Magnitude >= 10 then dragged = true end
			if dragged then
				local v = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
				pb.Position = UDim2.fromOffset(math.clamp(startPos.X + d.X, 20, v.X - 20), math.clamp(startPos.Y + d.Y, 20, v.Y - 20))
			end
		end))
	end
	pnS:AddToggle("Floating Panic Button", false, function(on) pb.Visible = on end)
	pnS:AddLabel("Panic removes the UI, turns every feature off and restores the game's values. Run the script again to bring it back.")
end

local sPack = Settings:AddSection("Theme Packs & Backgrounds")
do
	local function hsvBG(h, sat)
		local function hv(v, k) return Color3.fromHSV(h, math.clamp(sat * (k or 1), 0, 1), v) end
		return { bg0 = hv(0.17), bg1 = hv(0.07), side = hv(0.09), card = hv(0.17), row = hv(0.22), row2 = hv(0.28), line = hv(0.34, 0.8),
			text = Color3.fromRGB(238, 241, 249), sub = hv(0.76, 0.15), dim = hv(0.55, 0.2), scroll = hv(0.34, 0.8) }
	end
	local BGS = {
		Black = hsvBG(0, 0), Midnight = hsvBG(0.62, 0.55), Crimson = hsvBG(0.99, 0.7), Forest = hsvBG(0.38, 0.6),
		Ocean = hsvBG(0.55, 0.65), Purple = hsvBG(0.76, 0.6), Rose = hsvBG(0.93, 0.55), Slate = hsvBG(0.6, 0.15), Coffee = hsvBG(0.07, 0.5),
		Teal = hsvBG(0.48, 0.6), Sunset = hsvBG(0.04, 0.65), Olive = hsvBG(0.2, 0.5),
		Light = { bg0 = Color3.fromRGB(240, 243, 250), bg1 = Color3.fromRGB(222, 228, 240), side = Color3.fromRGB(230, 234, 245), card = Color3.fromRGB(250, 251, 255),
			row = Color3.fromRGB(236, 240, 250), row2 = Color3.fromRGB(224, 229, 243), line = Color3.fromRGB(200, 208, 228), text = Color3.fromRGB(28, 32, 48),
			sub = Color3.fromRGB(80, 90, 120), dim = Color3.fromRGB(120, 130, 160), scroll = Color3.fromRGB(190, 198, 220) },
	}
	local BGORDER = { "Black", "Midnight", "Crimson", "Forest", "Ocean", "Purple", "Rose", "Slate", "Coffee", "Teal", "Sunset", "Olive", "Light" }
	local function applyBG(name)
		local t = BGS[name]
		if not t then return end
		for k, v in pairs(t) do Aurora:UpdateThemeColor(k, v) end
	end
	local PACKS = {
		Blood = { "Crimson", "Crimson" }, Ocean = { "Cyan", "Ocean" }, Sakura = { "Pink", "Rose" }, Matrix = { "Lime", "Black" },
		GoldBlack = { "Gold", "Black" }, NeonPurple = { "Magenta", "Purple" }, Forest = { "Emerald", "Forest" }, Sunset = { "Orange", "Sunset" },
		Ice = { "Sky", "Slate" }, Royal = { "Indigo", "Midnight" }, Coffee = { "Amber", "Coffee" }, Snow = { "Blue", "Light" },
	}
	sPack:AddDropdown("Theme Pack (color + background)", { "Blood", "Ocean", "Sakura", "Matrix", "GoldBlack", "NeonPurple", "Forest", "Sunset", "Ice", "Royal", "Coffee", "Snow" }, "Sec", function(o)
		local p = PACKS[o]
		if not p then return end
		Aurora:SetAccent(p[1], true)
		applyBG(p[2])
	end)
	sPack:AddDropdown("Background Preset", BGORDER, "Sec", function(o) applyBG(o) end)
end

local sThemeBg = Settings:AddSection("Theme Backgrounds", false)
sThemeBg:AddColorPicker("Background 0 (Top)", T.bg0, function(c) Aurora:UpdateThemeColor("bg0", c) end)
sThemeBg:AddColorPicker("Background 1 (Bottom)", T.bg1, function(c) Aurora:UpdateThemeColor("bg1", c) end)
sThemeBg:AddColorPicker("Sidebar Color", T.side, function(c) Aurora:UpdateThemeColor("side", c) end)
sThemeBg:AddColorPicker("Card Color", T.card, function(c) Aurora:UpdateThemeColor("card", c) end)
sThemeBg:AddColorPicker("Row Color", T.row, function(c) Aurora:UpdateThemeColor("row", c) end)
sThemeBg:AddColorPicker("Row 2 Color", T.row2, function(c) Aurora:UpdateThemeColor("row2", c) end)
sThemeBg:AddColorPicker("Line / Border Color", T.line, function(c) Aurora:UpdateThemeColor("line", c) end)
sThemeBg:AddColorPicker("Text Color", T.text, function(c) Aurora:UpdateThemeColor("text", c) end)
sThemeBg:AddColorPicker("Sub Text Color", T.sub, function(c) Aurora:UpdateThemeColor("sub", c) end)
sThemeBg:AddColorPicker("Dim Text Color", T.dim, function(c) Aurora:UpdateThemeColor("dim", c) end)
sThemeBg:AddColorPicker("Scrollbar Color", T.scroll, function(c) Aurora:UpdateThemeColor("scroll", c) end)

local sCfg = Settings:AddSection("Config")
do
	local HttpService = game:GetService("HttpService")
	local FILE = "AuroraX_UIConfigs.json"
	local canFile = type(writefile) == "function" and type(readfile) == "function"
	local store = { profiles = {}, last = nil, ask = true }
	local THEME_KEYS = { "bg0", "bg1", "side", "card", "row", "row2", "line", "text", "sub", "dim", "scroll" }
	local WHITE = Color3.new(1, 1, 1)

	-- dil destekli etiket: sozlukte varsa cevirir ve dil degisince gunceller (liste/popup tekrar tekrar olusturulur)
	local function lbl(p)
		p.BackgroundTransparency = 1
		p.Font = p.Font or Enum.Font.GothamMedium
		p.TextSize = p.TextSize or 13
		p.TextColor3 = p.TextColor3 or T.text
		p.TextXAlignment = p.TextXAlignment or Enum.TextXAlignment.Left
		local srcText = p.Text
		p.Text = T_(srcText)
		local l = new("TextLabel", p)
		regT(l, srcText)
		return l
	end

	------------------------------------------------ dosya islemleri
	if canFile then
		pcall(function()
			if type(isfile) == "function" and isfile(FILE) then
				local d = HttpService:JSONDecode(readfile(FILE))
				if type(d) == "table" then
					if type(d.profiles) == "table" then store.profiles = d.profiles end
					if type(d.last) == "string" then store.last = d.last end
					if d.ask == false then store.ask = false end
				end
			end
		end)
	end
	local warnedNoFile = false
	local function writeStore()
		if not canFile then
			if not warnedNoFile then
				warnedNoFile = true
				Aurora:Notify("Config", "No file system: saves last only for this session.", 5, "warn")
			end
			return false
		end
		return pcall(function()
			writefile(FILE, HttpService:JSONEncode({ profiles = store.profiles, last = store.last, ask = store.ask }))
		end)
	end

	------------------------------------------------ serilestirme
	local function colSer(c) return { r = c.R, g = c.G, b = c.B } end
	local function colDeser(t)
		if type(t) == "table" and t.r and t.g and t.b then return Color3.new(t.r, t.g, t.b) end
		return nil
	end
	local function ser(kind, v)
		if kind == "color" then return colSer(v) end
		if kind == "keybind" then
			if typeof(v) == "EnumItem" then
				return { kind = (v.EnumType == Enum.UserInputType) and "mouse" or "key", name = v.Name }
			elseif type(v) == "table" and v.value then
				return { kind = v.kind, name = v.value.Name }
			end
			return nil
		end
		return v
	end
	local function deser(kind, v)
		if kind == "color" then return colDeser(v) end
		if kind == "keybind" then
			if type(v) == "table" and v.name then
				local ok, e = pcall(function()
					if v.kind == "mouse" then return Enum.UserInputType[v.name] end
					return Enum.KeyCode[v.name]
				end)
				if ok and e then return { kind = v.kind, value = e } end
			end
			return nil
		end
		return v
	end

	local function captureTheme()
		local th = { accent = colSer(savedAccent), keys = {} }
		for _, k in ipairs(THEME_KEYS) do th.keys[k] = colSer(T[k]) end
		return th
	end
	local function applyTheme(th)
		if type(th) ~= "table" then return end
		local a = colDeser(th.accent)
		if a then Aurora:SetAccent(a, true) end
		if type(th.keys) == "table" then
			for _, k in ipairs(THEME_KEYS) do
				local c = colDeser(th.keys[k])
				if c then Aurora:UpdateThemeColor(k, c) end
			end
		end
	end

	local function capture()
		local items, on = {}, 0
		for _, e in ipairs(CTL.list) do
			local ok, v = pcall(e.get)
			if ok and v ~= nil then
				local sv = ser(e.kind, v)
				if sv ~= nil then
					table.insert(items, { k = e.key, v = sv })
					if e.kind == "toggle" and v == true then on = on + 1 end
				end
			end
		end
		return items, on
	end

	-- ortak config dosyasi: bu surumde olmayan kontrollerin (main'deki ozellikler) eski kayitlari kaydederken silinmesin
	local function keepForeign(items, old)
		if type(old) ~= "table" or type(old.items) ~= "table" then return items end
		for _, it in ipairs(old.items) do
			if type(it) == "table" and it.k and not CTL.map[it.k] then table.insert(items, it) end
		end
		return items
	end

	local applying = false
	local function applyProfile(name)
		local prof = store.profiles[name]
		if not prof or applying then return end
		applying = true
		task.spawn(function()
			pcall(applyTheme, prof.theme)
			local n, miss = 0, 0
			for i, it in ipairs(prof.items or {}) do
				local e = CTL.map[it.k]
				if e then
					local v = deser(e.kind, it.v)
					if v ~= nil and pcall(e.set, v) then n = n + 1 end
				else
					miss = miss + 1
				end
				if i % 10 == 0 then task.wait() end
			end
			applying = false
			store.last = name
			writeStore()
			Aurora:Notify("Config loaded", name .. " - " .. n .. T_(" settings applied") .. (miss > 0 and (" (" .. miss .. T_(" not in this game") .. ")") or ""), 3.5, "success")
		end)
	end

	------------------------------------------------ liste arayuzu
	local refresh
	local pendingRefresh = false
	local rowFrames = {}

	local selCfg = nil
	local function paintCfg()
		for _, rf in ipairs(rowFrames) do
			local st = rf.Parent and rf:FindFirstChildOfClass("UIStroke")
			if st then
				local on = selCfg == rf:GetAttribute("cfg")
				local last = rf:GetAttribute("last")
				tween(st, 0.18, { Color = (on or last) and accent or T.line, Transparency = on and 0 or (last and 0.35 or 0.55), Thickness = on and 2 or 1 })
			end
		end
	end

	local function makeRow(i, name, prof)
		local isLast = name == store.last
		local r = new("Frame", { Size = UDim2.new(1, 0, 0, 64), BackgroundColor3 = T.row, BorderSizePixel = 0, LayoutOrder = i }, { corner(12), stroke(isLast and accent or T.line, 1, isLast and 0.35 or 0.55) })
		r:SetAttribute("cfg", name)
		r:SetAttribute("last", isLast)
		table.insert(rowFrames, r)
		local pick = new("TextButton", { Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, AutoButtonColor = false, ZIndex = 1 })
		pick.MouseButton1Click:Connect(function()
			if selCfg == name then selCfg = nil else selCfg = name end
			paintCfg()
		end)
		pick.Parent = r

		local ic = new("Frame", { Size = UDim2.fromOffset(40, 40), Position = UDim2.fromOffset(12, 12), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, { corner(12) })
		accentGrad(ic, 45)
		new("Frame", { Size = UDim2.fromOffset(20, 20), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, { corner(4) }).Parent = ic
		new("Frame", { Size = UDim2.fromOffset(11, 6), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -10), BackgroundColor3 = T.bg0, BorderSizePixel = 0, ZIndex = 2 }, { corner(2) }).Parent = ic
		new("Frame", { Size = UDim2.fromOffset(11, 6), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.5, 8), BackgroundColor3 = T.bg0, BorderSizePixel = 0, ZIndex = 2 }, { corner(2) }).Parent = ic
		ic.Parent = r

		lbl({ Text = name, Font = Enum.Font.GothamBold, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -190, 0, 20), Position = UDim2.fromOffset(62, 12) }).Parent = r
		lbl({
			Text = string.format("%d settings - %d on - %s", prof.n or 0, prof.on or 0, os.date("%d.%m %H:%M", prof.saved or os.time())),
			TextSize = 11, TextColor3 = T.dim, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -190, 0, 16), Position = UDim2.fromOffset(62, 34),
		}).Parent = r

		local load = new("TextButton", { Text = "", Size = UDim2.fromOffset(58, 28), Position = UDim2.new(1, -130, 0.5, -14), BackgroundTransparency = 1, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3 }, { corner(10) })
		local loadFill = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 1 }, { corner(10) })
		accentGrad(loadFill, 0)
		loadFill.Parent = load
		lbl({ Text = "LOAD", Font = Enum.Font.GothamBlack, TextSize = 11, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 3 }).Parent = load
		load.Parent = r
		load.MouseButton1Click:Connect(function() applyProfile(name) end)

		local del = new("TextButton", { Text = "DELETE", Size = UDim2.fromOffset(58, 28), Position = UDim2.new(1, -68, 0.5, -14), BackgroundColor3 = T.row2, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = T.err, AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 3 }, { corner(10), stroke(T.err, 1, 0.6) })
		del.Parent = r
		local armed = false
		del.MouseButton1Click:Connect(function()
			if not armed then
				armed = true
				del.Text = "SURE?"
				tween(del, 0.15, { BackgroundColor3 = T.err, TextColor3 = WHITE })
				task.delay(2, function()
					if armed and del.Parent then
						armed = false
						del.Text = "DELETE"
						tween(del, 0.15, { BackgroundColor3 = T.row2, TextColor3 = T.err })
					end
				end)
				return
			end
			armed = false
			store.profiles[name] = nil
			if store.last == name then
				local best, bt
				for n2, p2 in pairs(store.profiles) do
					if not bt or (p2.saved or 0) > bt then best, bt = n2, (p2.saved or 0) end
				end
				store.last = best
			end
			writeStore()
			Aurora:Notify("Config deleted", name, 3, "warn")
			refresh()
		end)
		return r
	end

	------------------------------------------------ bolum icerigi
	local nameText = ""
	sCfg:AddTextbox("Config name", "e.g. ESP on", function(txt) nameText = txt or "" end)
	sCfg:AddButton("Save Current UI", function()
		local nm = string.sub((nameText:gsub("^%s+", ""):gsub("%s+$", "")), 1, 24)
		if nm == "" then
			local c = 0
			for _ in pairs(store.profiles) do c = c + 1 end
			nm = "Config " .. (c + 1)
		end
		local items, on = capture()
		items = keepForeign(items, store.profiles[nm])
		store.profiles[nm] = { saved = os.time(), items = items, on = on, n = #items, theme = captureTheme() }
		store.last = nm
		writeStore()
		Aurora:Notify("Config saved", nm .. " - " .. #items .. T_(" settings, ") .. on .. T_(" features on"), 3.5, "success")
		refresh()
	end)
	local owArm, owTok = nil, 0
	sCfg:AddButton("Overwrite Selected Config", function()
		local nm = selCfg
		if not nm or not store.profiles[nm] then
			Aurora:Notify("Config", "Select a config from the list first", 3, "warn")
			return
		end
		-- yanlislikla ustune yazmamak icin: ilk basista uyar, 4 sn icinde tekrar basinca kaydet
		if owArm ~= nm then
			owArm = nm
			owTok = owTok + 1
			local my = owTok
			Aurora:Notify("Are you sure?", nm .. " - press again to confirm", 4, "warn")
			task.delay(4, function() if owTok == my then owArm = nil end end)
			return
		end
		owArm = nil
		owTok = owTok + 1
		local items, on = capture()
		items = keepForeign(items, store.profiles[nm])
		store.profiles[nm] = { saved = os.time(), items = items, on = on, n = #items, theme = captureTheme() }
		store.last = nm
		writeStore()
		Aurora:Notify("Config updated", nm .. " - " .. #items .. T_(" settings, ") .. on .. T_(" features on"), 3.5, "success")
		refresh()
	end)
	sCfg:AddButton("Load Last Config", function()
		if store.last and store.profiles[store.last] then
			applyProfile(store.last)
		else
			Aurora:Notify("Config", "No saved config.", 3, "warn")
		end
	end)
	local askToggle = sCfg:AddToggle("Ask to load on open", store.ask, function(on)
		store.ask = on
		writeStore()
	end)
	local cont = sCfg:AddContainer()
	local head = new("TextButton", { Text = "", Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = T.row, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = 0 }, { corner(10), stroke(T.line, 1, 0.5) })
	onThemeChange(function(k, c) if k == "row" then head.BackgroundColor3 = c end end)
	lbl({ Text = "Saved Configs", Font = Enum.Font.GothamBold, TextSize = 13, Size = UDim2.new(1, -110, 1, 0), Position = UDim2.fromOffset(14, 0) }).Parent = head
	local countPill = new("Frame", { Size = UDim2.fromOffset(34, 22), Position = UDim2.new(1, -76, 0.5, -11), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, { corner(11) })
	accentGrad(countPill, 0)
	local countL = lbl({ Text = "0", Font = Enum.Font.GothamBlack, TextSize = 12, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 2 })
	countL.Parent = countPill
	countPill.Parent = head
	local arrowL = lbl({ Text = "v", TextSize = 13, TextColor3 = T.dim, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromOffset(30, 42), Position = UDim2.new(1, -38, 0, 0) })
	arrowL.Parent = head
	head.Parent = cont
	local listBox = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1, Visible = false }, { list(6) })
	listBox.Parent = cont
	local listOpen = false
	head.MouseButton1Click:Connect(function()
		listOpen = not listOpen
		listBox.Visible = listOpen
		tween(arrowL, 0.2, { Rotation = listOpen and 180 or 0 })
	end)

	onThemeChange(function(k)
		if k == "row" or k == "text" or k == "sub" or k == "dim" or k == "bg0" or k == "err" then
			if pendingRefresh then return end
			pendingRefresh = true
			task.delay(0.2, function()
				pendingRefresh = false
				if refresh and listBox.Parent then refresh() end
			end)
		end
	end)

	refresh = function()
		for _, ch in ipairs(listBox:GetChildren()) do
			if ch:IsA("GuiObject") then ch:Destroy() end
		end
		rowFrames = {}
		local names = {}
		for n in pairs(store.profiles) do table.insert(names, n) end
		table.sort(names, function(a, b) return (store.profiles[a].saved or 0) > (store.profiles[b].saved or 0) end)
		countL.Text = tostring(#names)
		if #names == 0 then
			lbl({ Text = T_("No saved config yet. Turn on some features (e.g. ESP), type a name and press 'Save Current UI'."), TextSize = 11, TextColor3 = T.dim, TextWrapped = true, Size = UDim2.new(1, -20, 0, 36), Position = UDim2.fromOffset(10, 0) }).Parent = listBox
			return
		end
		for i, n in ipairs(names) do
			local rf = makeRow(i, n, store.profiles[n])
			rf.Parent = listBox
		end
		if selCfg and not store.profiles[selCfg] then selCfg = nil end
		paintCfg()
	end
	-- listBox bos satir boyu 0: otomatik boyut icin etiket yuksekligi
	refresh()

	------------------------------------------------ acilista sorulan popup
	local function showPrompt(name)
		local prof = store.profiles[name]
		if not prof or not gui.Parent then return end
		local cam = workspace.CurrentCamera
		local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
		local fit = math.clamp(math.min((vp.X - 24) / 350, (vp.Y - 24) / 290), 0.5, 1)

		local overlay = new("TextButton", { Text = "", AutoButtonColor = false, Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 200 })
		overlay.Parent = gui
		tween(overlay, 0.3, { BackgroundTransparency = 0.5 })

		local card = new("CanvasGroup", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(350, 272), BackgroundColor3 = T.bg0, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 201 }, { corner(20), stroke(accent, 1.6, 0.15) })
		local cs = new("UIScale", { Scale = fit * 0.85 })
		cs.Parent = card

		local band = new("Frame", { Size = UDim2.new(1, 0, 0, 92), BackgroundColor3 = WHITE, BorderSizePixel = 0 })
		accentGrad(band, 25)
		new("Frame", { Size = UDim2.fromOffset(130, 130), Position = UDim2.fromOffset(-34, -56), BackgroundColor3 = WHITE, BackgroundTransparency = 0.88, BorderSizePixel = 0 }, { corner(65) }).Parent = band
		new("Frame", { Size = UDim2.fromOffset(96, 96), Position = UDim2.new(1, -64, 0, 26), BackgroundColor3 = WHITE, BackgroundTransparency = 0.9, BorderSizePixel = 0 }, { corner(48) }).Parent = band
		local icw = new("Frame", { Size = UDim2.fromOffset(60, 60), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = WHITE, BackgroundTransparency = 0.8, BorderSizePixel = 0 }, { corner(19), stroke(WHITE, 1.5, 0.5) })
		new("Frame", { Size = UDim2.fromOffset(30, 30), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, { corner(6) }).Parent = icw
		new("Frame", { Size = UDim2.fromOffset(16, 9), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.5, -15), BackgroundColor3 = T.bg0, BorderSizePixel = 0, ZIndex = 2 }, { corner(3) }).Parent = icw
		new("Frame", { Size = UDim2.fromOffset(16, 9), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0.5, 12), BackgroundColor3 = T.bg0, BorderSizePixel = 0, ZIndex = 2 }, { corner(3) }).Parent = icw
		icw.Parent = band
		band.Parent = card

		lbl({ Text = "SAVED CONFIG FOUND", Font = Enum.Font.GothamBlack, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 20), Position = UDim2.fromOffset(0, 104) }).Parent = card
		lbl({ Text = "Do you want to load this config now?", TextSize = 12, TextColor3 = T.sub, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, -24, 0, 16), Position = UDim2.fromOffset(12, 127) }).Parent = card

		local chip = new("Frame", { Size = UDim2.new(1, -40, 0, 50), Position = UDim2.fromOffset(20, 152), BackgroundColor3 = T.row, BorderSizePixel = 0 }, { corner(12), stroke(T.line, 1, 0.4) })
		local dot = new("Frame", { Size = UDim2.fromOffset(8, 8), Position = UDim2.fromOffset(14, 21), BackgroundColor3 = accent, BorderSizePixel = 0 }, { corner(4) })
		dot.Parent = chip
		lbl({ Text = name, Font = Enum.Font.GothamBold, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -46, 0, 18), Position = UDim2.fromOffset(32, 8) }).Parent = chip
		lbl({ Text = string.format("%d settings - %d on - %s", prof.n or 0, prof.on or 0, os.date("%d.%m %H:%M", prof.saved or os.time())), TextSize = 11, TextColor3 = T.dim, TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.new(1, -46, 0, 16), Position = UDim2.fromOffset(32, 27) }).Parent = chip
		chip.Parent = card

		local closed = false
		local function close(after)
			if closed then return end
			closed = true
			tween(cs, 0.2, { Scale = fit * 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			tween(card, 0.2, { GroupTransparency = 1 })
			tween(overlay, 0.25, { BackgroundTransparency = 1 })
			task.delay(0.28, function()
				card:Destroy()
				overlay:Destroy()
				if after then after() end
			end)
		end

		local function mkBtn(text, x, primary, cb)
			local b = new("TextButton", {
				Text = "", Size = UDim2.fromOffset(150, 38), Position = UDim2.fromOffset(x, 214),
				AutoButtonColor = false, BorderSizePixel = 0, BackgroundTransparency = 1,
			}, { corner(12) })
			local bs = new("UIScale", { Scale = 1 })
			bs.Parent = b
			local txt = lbl({ Text = text, Font = Enum.Font.GothamBlack, TextSize = 13, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), ZIndex = 3 })
			-- EVET ve HAYIR ayni: tema renginde gradient dolgu (gradient yaziyi boyamasin diye ayri kutu)
			local fill = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 1 }, { corner(12) })
			accentGrad(fill, 0)
			fill.Parent = b
			txt.Parent = b
			b.MouseEnter:Connect(function() tween(bs, 0.12, { Scale = 1.05 }) end)
			b.MouseLeave:Connect(function() tween(bs, 0.12, { Scale = 1 }) end)
			b.MouseButton1Click:Connect(cb)
			b.Parent = card
		end
		mkBtn(T_("YES, LOAD"), 20, true, function() close(function() applyProfile(name) end) end)
		mkBtn(T_("NO"), 180, false, function() close() end)

		local never = new("TextButton", { Text = T_("Don't ask again"), Size = UDim2.new(1, 0, 0, 16), Position = UDim2.fromOffset(0, 254), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = T.dim, AutoButtonColor = false })
		never.MouseEnter:Connect(function() tween(never, 0.15, { TextColor3 = T.text }) end)
		never.MouseLeave:Connect(function() tween(never, 0.15, { TextColor3 = T.dim }) end)
		never.MouseButton1Click:Connect(function()
			askToggle.Set(false)
			Aurora:Notify("Config", "Ask-on-open is off. You can turn it on again in Settings > Config.", 4)
			close()
		end)
		never.Parent = card

		card.Parent = gui
		tween(cs, 0.45, { Scale = fit }, Enum.EasingStyle.Back)
		tween(card, 0.3, { GroupTransparency = 0 })
	end

	Window.AfterOpen = function()
		if not store.ask then return end
		local n = store.last
		if not n or not store.profiles[n] then return end
		task.wait(0.45)
		showPrompt(n)
	end
end

Window:Open()
return Aurora

end, function(e) return tostring(e) .. "\n" .. tostring(debug.traceback()) end)

if not __ok then
	-- Hata olursa: Output'a yaz, panoya kopyalamayi dene, ekranda kirmizi kutu goster
	warn("[Aurora] HATA: " .. tostring(__err))
	pcall(function()
		local clip = setclipboard or toclipboard
		clip("[Aurora error] " .. tostring(__err))
	end)
	pcall(function()
		local host
		local okH, h = pcall(function() return gethui() end)
		if okH and h then host = h else host = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui") end
		local g = Instance.new("ScreenGui")
		g.Name = "AuroraError"
		g.ResetOnSpawn = false
		g.IgnoreGuiInset = true
		g.DisplayOrder = 1000
		local f = Instance.new("Frame")
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.Position = UDim2.fromScale(0.5, 0.5)
		f.Size = UDim2.new(0.9, 0, 0, 260)
		f.BackgroundColor3 = Color3.fromRGB(30, 14, 18)
		f.BorderSizePixel = 0
		f.Parent = g
		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 10)
		c.Parent = f
		local st = Instance.new("UIStroke")
		st.Color = Color3.fromRGB(255, 90, 110)
		st.Thickness = 2
		st.Parent = f
		local t = Instance.new("TextLabel")
		t.BackgroundTransparency = 1
		t.Position = UDim2.fromOffset(14, 10)
		t.Size = UDim2.new(1, -28, 0, 22)
		t.Font = Enum.Font.GothamBold
		t.TextSize = 15
		t.TextColor3 = Color3.fromRGB(255, 130, 145)
		t.TextXAlignment = Enum.TextXAlignment.Left
		t.Text = "Aurora hata verdi (bu yaziyi gonder). Kapatmak icin dokun."
		t.Parent = f
		local m = Instance.new("TextLabel")
		m.BackgroundTransparency = 1
		m.Position = UDim2.fromOffset(14, 38)
		m.Size = UDim2.new(1, -28, 1, -48)
		m.Font = Enum.Font.Code
		m.TextSize = 13
		m.TextColor3 = Color3.fromRGB(255, 255, 255)
		m.TextWrapped = true
		m.TextXAlignment = Enum.TextXAlignment.Left
		m.TextYAlignment = Enum.TextYAlignment.Top
		m.TextSelectable = true
		m.Text = tostring(__err)
		m.Parent = f
		local b = Instance.new("TextButton")
		b.BackgroundTransparency = 1
		b.Size = UDim2.fromScale(1, 1)
		b.Text = ""
		b.ZIndex = 0
		b.Parent = f
		b.MouseButton1Click:Connect(function() g:Destroy() end)
		g.Parent = host
	end)
end
