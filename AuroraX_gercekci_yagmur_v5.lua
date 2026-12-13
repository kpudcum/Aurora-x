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
	local rain = { thT = 25, folder = nil, layers = {}, splash = nil, gui = nil, root = nil, flash = nil, streaks = {}, drops = {}, cfg = nil, covered = false, chk = 0, spawn = 0, boltT = 6, rb = 0, lean = 0, gy = nil, exp0 = nil, gust = 0.5, sndT = 0, sndHold = 0, cellT = 55, lull = 20, sinceNear = 30, mist = nil }
	local rainRP = RaycastParams.new()
	rainRP.FilterType = Enum.RaycastFilterType.Exclude
	rainRP.IgnoreWater = true

	-- yagmur/gok gurultusu sesleri ve yagmur/sicrama dokulari dosya olarak yazilip executor'un getcustomasset'i ile yuklenir
	local AUDIO = {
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
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAEOAAABBgIRQasiIAiBMA",
			"MDgONA2aBs8DOJYFz4PnQRQBjmXB8+B5EEUAAAAAAAAAAAAANM+DqkJV4aoAzfNgqlBVqC4AAAAAAAAAAAAAludBVaGqcF2A5XkwVZgqVBUAAAAAAAAAAAAATxShulBduCrAM0W4KlwVqgsAAAAAAAAAAAAAAAAAAAAAAAAAAAAACAAAGHAAAAgwoQwUGrIiAIgTAHA4imUBAIDjOJYFAACO41gWAABYliWKAABgWZooAgAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIAAAYcAAACDChDBQashIAiAIAMCiKZQHLsixgWZYFNM2yAJYG0DyA5wFEEQAIAAAocAAACLBBU2JxgEJDVgIAUQAABkWxLE0TRZqmaZomijRN0zRNFHmepnmeaULTPM80IYqeZ5oQRc8zTZimKKoqEEVVFQAA",
			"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",
		}),
		thM = table.concat({
			"T2dnUwACAAAAAAAAAABFCh+pAAAAAIBZ7LUBHgF2b3JiaXMAAAAAAgB9AAAAAAAAgDgBAAAAAAC4AU9nZ1MAAAAAAAAAAAAARQofqQEAAACJIgoID0D/////////////////qQN2b3JiaXMNAAAATGF2ZjYwLjE2LjEwMAEAAAAfAAAAZW5jb2Rlcj1MYXZjNjAuMzEuMTAyIGxpYnZvcmJpcwEFdm9yYmlzIUJDVgEAAAEA",
			"GGNUKUaZUtJKiRlzlDFGmWKSSomlhBZCSJ1zFFOpOdeca6y5tSCEEBpTUCkFmVKOUmkZY5ApBZlSEEtJJXQSOiedYxBbScHWmGuLQbYchA2aUkwpxJRSikIIGVOMKcWUUkpCByV0DjrmHFOOSihBuJxzq7WWlmOLqXSSSuckZExCSCmFkkoHpVNOQkg1ltZSKR1zUlJqQegghBBCtiCEDYLQkFUAAAEAwEAQGrIKAFAAABCK",
			"oRiKAoSGrAIAMgAABKAojuIojiM5kmNJFhAasgoAAAIAEAAAwHAUSZEUybEkS9IsS9NEUVV91TZVVfZ1Xdd1Xdd1IDRkFQAAAQBASKeZpRogwgxkGAgNWQUAIAAAAEYowhADQkNWAQAAAQAAYig5iCa05nxzjoNmOWgqxeZ0cCLV5kluKubmnHPOOSebc8Y455xzinJmMWgmtOaccxKDZiloJrTmnHOexOZBa6q05pxzxjmn",
			"g3FGGOecc5q05kFqNtbmnHMWtKY5ai7F5pxzIuXmSW0u1eacc84555xzzjnnnHOqF6dzcE4455xzovbmWm5CF+eccz4Zp3tzQjjnnHPOOeecc84555xzgtCQVQAAEAAAQRg2hnGnIEifo4EYRYhpyKQH3aPDJGgMcgqpR6OjkVLqIJRUxkkpnSA0ZBUAAAgAACGEFFJIIYUUUkghhRRSiCGGGGLIKaecggoqqaSiijLKLLPM",
			"Mssss8wy67CzzjrsMMQQQwyttBJLTbXVWGOtueecaw7SWmmttdZKKaWUUkopCA1ZBQCAAAAQCBlkkEFGIYUUUoghppxyyimooAJCQ1YBAIAAAAIAAAA8yXNER3RER3RER3RER3REx3M8R5RESZRESbRMy9RMTxVV1ZVdW9Zl3fZtYRd23fd13/d149eFYVmWZVmWZVmWZVmWZVmWZVmC0JBVAAAIAACAEEIIIYUUUkghpRhj",
			"zDHnoJNQQiA0ZBUAAAgAIAAAAMBRHMVxJEdyJMmSLEmTNEuzPM3TPE30RFEUTdNURVd0Rd20RdmUTdd0Tdl0VVm1XVm2bdnWbV+Wbd/3fd/3fd/3fd/3fd/3dR0IDVkFAEgAAOhIjqRIiqRIjuM4kiQBoSGrAAAZAAABACiKoziO40iSJEmWpEme5VmiZmqmZ3qqqAKhIasAAEAAAAEAAAAAACia4imm4imi4jmiI0qiZVqi",
			"pmquKJuy67qu67qu67qu67qu67qu67qu67qu67qu67qu67qu67qu67ouEBqyCgCQAADQkRzJkRxJkRRJkRzJAUJDVgEAMgAAAgBwDMeQFMmxLEvTPM3TPE30RE/0TE8VXdEFQkNWAQCAAAACAAAAAAAwJMNSLEdzNEmUVEu1VE21VEsVVU9VVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVVU1TdM0TSA0ZCUAEAUA",
			"QDlssebeG2GYchRzaYxTjmpQkULKWQ0qQgoxib1VzDEnMcfOMeak5ZwxhBi0mjunFHOSAqEhKwSA0AwAh+MAkmYBkqUBAAAAAAAAgKRpgOZ5gOZ5AAAAAAAAACBpGqB5HqB5HgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjqYBmucBmucBAAAA",
			"AAAAgOZ5gCeagCeKAAAAAAAAAGB5HuCJHuCJIgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjqYBmucBmicCAAAAAAAAgOV5gGeKgOeJAAAAAAAAAKB5HuCJIuCJIgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAgAAHAIAAC6HQkBUBQJwAgENxLAkAABzHsSwAAHAcybIAAMCyLM8DAADLsjwPAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAMCAAwBAgAlloNCQlQBAFACAQTE0DciyZQGXZQE0DaBpAE8E",
			"eB5ANQGAAACAAgcAgAAbNCUWByg0ZCUAEAUAYFAUS7Isz4OmaZooQtM0TRShaZ5nmtA0zzNNiKLnmSY8z/NME6YpiqoKRFFVBQAAFDgAAATYoCmxOEChISsBgJAAAIOjWJameZ7niaJpqio0zfNEURRN0zRVFZrmeaIoiqZpmqoKTfM8URRF01RVVYWmeZ4oiqJpqqqrwvNEUTRN0zRV1XXheaJoiqZpmqrquhBFUTRN01RV",
			"13VdIIqmaZqq6rquC0TRNE1VVV1XloEomqZpqqrryjIwTdNUVdd1XVkGmKaquq7ryjJAVV3XdWVZlgGqqqquK8uyDHBd13VdWbZtAK7rurJs2wIAAA4cAAACjKCTjCqLsNGECw9AoSErAoAoAADAGKYUU8owJiGkEBrGJIQUQiUlpZRKqSCkUlIpFYRUUiolo5JSaillEFIpKZUKQimllVQAANiBAwDYgYVQaMhKACAPAIAg",
			"RCnGGHNOSqkUY845J6VUijHnnJNSMsaYc85JKRljzDnnpJSMOeecc1JKxpxzzjkppXPOOeeclFJK55xzTkopJYTOOSellNI555wTAABU4AAAEGCjyOYEI0GFhqwEAFIBAAyOY1mapmmeZ4qaZGma53meKJqmJkma5nmeJ4qmyfM8TxRF0TRVk+d5niiKommqKtcVRdE0TVVVVbIsiqJomqqqqjBN01RVV3VdmKYpqqqryi5k",
			"2TRV1XVlGbZtmqrqurIMVFdVXdeWgauqqmzasgAA8AQHAKACG1ZHOCkaCyw0ZCUAkAEAQBCCkFIKIaUUQkophJRSCAkAABhwAAAIMKEMFBqyEgBIBQAADJFSSimllNI4JaWUUkoppXFMSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRS",
			"SimllFJKKaWUUkopBQAuVTgA6D7YsDrCSdFYYKEhKwGAVAAAwBiFGINQSmsVQow5J6Wl1iqEGHNOSkqt5Yw5ByGl1mLLnXMMQimtxdhT6ZyUlFqLsacUOioptRZb772kklprLcbeewop1NZajL33VlNrLcYae+85thJLrDH23nuPtcXYYuy99x5bS7XlWAAAZoMDAESCDasjnBSNBRYashIACAkAIIxRSinGnHPOOeeklIwx",
			"5hyEEEIIoZSSMcecgxBCCCGUUjLmnIMQQgglhFJKxpyDDkIIJYRSUuqccxBCCKGEUEopnXMOQgghhFBKSqlzEEIIIYQQSiklpdQ5CCGUEEIIKaWUQgghhBBCCCGVklIIIYQQQiillFRSCiGEEEIIpYRSUkophRBKCCGEUFJKKaVSSgkhhBBKSimlFEoIIZQQQkoppZRKCSGEEEpIqaSUUkkhhBBCCAUAABw4AAAEGEEnGVUW",
			"YaMJFx6AQkNWAgBRAAAQghJCSS0CSCkmrYZIOSet1hI5pBzFGiKmlJOWQgaZUkxKCS10jElLKbYSOkip5hxTCCkAAACCAIAAE0BggKDgCyEgxgAABCEyQyQUVsECgzJocJgHAA8QERIBQGKCIu3iAroMcEEXdx0IIQhBCGJxAAUk4OCEG554wxNucIJOUakDAQAAAABwAIAHAACEAoiIaOYqLC4wMjQ2ODo8PkAEAAAAAIAN",
			"AD4AAJAQICKimauwuMDI0Njg6PD4AAkAAAQQAAAAAAABBCAgIAAAAAAAEAAAACAgT2dnUwAAwH4AAAAAAABFCh+pAgAAAD2ZDcpCRD//Qv8l/xr/I/8j/x7/MP8j/yX/Mf8u/y7/If8y/xj/K/8f/xr/Kv9F/yD/Lf8g/yv/NP8h/y7/Jv8m/yj/LP8vNCPSAI+PgjmPV8eODr3djmFko8crPNdaje79+ovj8TMdvj+DVOXr",
			"NHFz/dOTLSGj93zYJfNHjf5/6VEa671JEs3Y9uxEJZRiS4gqM46n9fuj+x6xLGzw3p7jmNrP0hAXcdOb9fkvD1+o+/xRkXaXggsW7sPrzdBo/7fqqtp+xxxhLge6CuIMphAWJBDMnx4VY0BYABOTn8+yKOPuo//8Yz9+k1/evr1fZeZ380N1eDxU92XMfc+e33378928Z3i79ssk/vM4HCkNKaQoyfr/+ZWm/9xZmco58/TS",
			"O6Snvvtq4mv3dljiKSe213qWdo/GsWFrc8Ea3P8+dWvbsx9dFz0/3MYX22aZrc7eOWxtxVZc17YimUyO+1MOVdq/X8B9SP6UVNMZLN4huRcIV02cvp/IybMcK/H9YLn0K6EcByI5NUtLq/TRLzDrJDmrHyRu9Mtw2tlr77WrY+zQazfv+CSdcun/7Z1fLiRe4yptRreMVjyGWlK1Lysi9F1apqha/GbpFG+7dezfvJLTpUQs",
			"601t91hjQ5G8tdWV4z4QKjXrk5Eoe4yA+Rt8g/rLESLGAr9Lsgv52ftZ56+p5dJIdh0C7gAeGyIABrAAML96EIWATAAwedxXKnTFsU0hpZTLn2X/mdfWuS/MrpjpPST4fP/e9Hp/Tf889im2fe1hT9v9f9kXP7r++fPXb3vFvydfiPXjzfN9G+/u2rozP+9hvKsuHm2mLwX9tNnE16vXlcttSSj/VB597cGTEk7xKv+Ucs5z",
			"SHrrz+djevQpJ5MSgpMPjsN9yXQ6JE8vkoHPr3SR5Io4FfdcoiRJOJ+ectqMfBKzjrZTilBtJWXWUDpRlghLSlJOIp740erjq5Zao/J/vYSIpZL1jWRjH98otT8zu5JoeRoaTnFmsTJfs3mV0nPWiXXMvB9+1S/up8+gpOPGjO1czJeppFyBGlwla4nOPkxJneR6A4NosZGyf2W5l/PFPstaX7MknkuCFAIYAJhyQ1hjAAsA",
			"s5e7C+JXcSYvDyjvzypLKVGBZuz/D2bzy6bX/4MDplikdxTzGPPP1fx+qfLS5j3vF15T63kuHnJQu5zatMWXXm388srT65tfbbsTNx8cdXSxvtOHK6sPb+Z/UqKXO/30V2EG3UbT/ZB8hPFrfGRrKkesp1cmmWaXDIHOfv0C5c8GeZIadJNrE/d/FV6Hw3Dp53RZHHRiJ5ST0ohy7qyWcmX3vkzY247s0iazFRR1dFOWf+za",
			"hiub2erZjN9U/V/ufef+L3wGxxK3XJFtF6Ec5w//NVLp0rKPexlxVf9q/ItyczWzmfObdbybldsSE8aa+j9nVpZaUieTpeBFrHywjBCWNfS+/GKl6gLeW4ISAxgAWG9BkEKABACDq6qaAjiGlFKiKCpR8v83lLXDq9H/mXJ358mj+/2zA97G5o2vx6Nmj/dXpcePlnx75/VXxz7HB3/U/XMf/r/Zo+Evn6//8fXonV/tX8yv",
			"b/4Nvwb57hGv+PpeCZOPKvplcRoY4XvnJKX0SO5NLOkkch8lkp6R0hNJcmnlVOmEuHeSvjinU/IsYCX7o7xT3O2Esg7CftGf4eO+7IijiK0KtAkQdjdx5NBpsEwi8rzETJJzGiLzvpi1Dyg68Wo1GKx3o169UL9d1daLa4vZS768Ww+KOz7L71VY3sX3xp871dm8Vd7raOas75H81cWWZ0OFaWkTn1Sd3TbxBPeYxR33MfHT",
			"Gbw9t1/wp4qxZucWPxZrNT47IgEEsAAw5YKQxmDJUAAGz/vzw54KUXSsUkopUIn+7H/v472o/7D/iaWv3/Xta2H2N3/j8k23feiPr/dPssff/9HSHv5j0XP/uYePu/jX2Uvj7227cj09muJ6r796e/jqjtXQdS/iyc3fDJ+eb63oXeyF2Djn7P6SIKrknnFLjj+8JM+hy7LBvU4OR3Tu5g/5O1GHOOkL5IQkaTK4K9X/p7W3",
			"l5lWf78GZHusfhASwb0A+nmIdJw+kY7PXsk2dul+f4Znb1bKS/+s6zjf7Nyv7/pa3cvA+v/V1ujPxqTdQMTeaLFkJq8tWvaHuJyL6F9aVVaL2yXKu1isnP4ddXO/jC8iY0YtJjtFFCReXAQJWeOqpssOrPsa5cjcm51W9rcBfitCAAA2AxGg+MQiBQAAZu+9ex+iWCYOJ3mr0zaOFiofK7AlKkWUTsj//+UFCQwUHlwsX87/",
			"/9//peCFKfjh49Zrf279g7/R0VJr4fvb0vrB994fa/P30WNr2boY7qyl4cJDf7ud3/lYEBeP0/Ty7xFt5dIqh+m4Nwlz1d+T8M3oNhVBOAlJELf0jzuTSKoIJj10uFJlfnqqpOKvc6/+/AMrGdyElVVjexRHgnO0OM7oLe1jFqYgkahz+olm5SVCJVWmFt/p3l5byuQsX8tra/1i9j3Nt/9yQ3HFxo087Jj5fGczXxvLCFHH",
			"xoNK/L9sXP6akkVcUUifT7ym9nlVt7654WBxZAYddWGZvGKH4h/JmJV7IcvrXSllspsfPnwSDoDFIIJMxDxcAoaBUIsAMLuqoMBRr995v63hODCtUkppyOL/3xp9ernYsf/kzf/Tr/Wjd5WKLqdfP+vt5EXt/PZE7Pbunyb3dpjK8+5/nTxn7Ojhj1/+8P3nX74/6382l+9Nv17nb4dDm1vXpGuIz0eEaKl9P4Ma641WJ8vh",
			"/ruLJT33s67PIx0hes5kWdfpJZItvT+lyXFXtuj1JVtSWqWXdZK8RlmXrjRfkfKKviMdwsHp4gmJE0uVfrZl/P5lX9zFO77Ezs8xNm5cktezMZWlsep/bYnsNjIC475H9/vOFUk2ZAt5y9/vsV/5ZS1kRovlkfddLrqPP2T+L6xFK1/DxK5kuaoxi4tYs8ktze7c9mMZE7vSizGNkAnfp5XiK9Lw6XUFHpOyJcsa3ouCAANY",
			"AJh7V4RkAAIN4Hor/w/cyIljNgxZGlIm/7+lv7vV/de7k6fu+cXSGfWra94bZpR/qC//tyZETvr4jdML6TOv/31b/NH0jw7D66Ne8e7q0fe/H72b8GU3W+vX46tBf+l1SBx9rW+vka9Xn8dUEWVuvsVVu2leSCVfgna4uyTn+IgmSf4uz4fLrnekis1bycgv/elLfqZbmTHkBhcQkATNwz2d41wXJF7SEEkDeP5sIZREfCR3",
			"Cako7f3scgw4qXjEsurB/iftLYl7mWLrWlUKH4uY/chUVfwKkvW7dCFSZ3xxo+Ls8DFDqf7PzfSPXZ0/v2O9MjXJ+qxU/R7fCQrOlWTsEx26vpwoXnGQHR6YKCHP92D1+70U+bbx7VYefAKGAkgAmHpRCEAACwCz916P8Qnw5nGVAKs0pDSWcvL/CRdP+9lXriju30RvNscLdzxtv/Y9fDuIeNpNifOf5b3t5EW1vFnqXKy+",
			"Mn/DK390yH49euKv60e/PtWjO7O9h+r627hp058SJvnYpYs+BNLroav8sckH2v4hwrHKLg1Gj5tEuSxyZVkWe9S2xdfp9ty/SLeTJG68yuN+fWkeKl/5koKEXIntXg8tDCa3Vgq1Vfa/Ln5IJ4JyuvKxfrriMJClnsWM+zurddo9ebswv/A2ttTy8+q1wrjQzLZacpl6xkVDWFmtnxLUBq7+XnljmSCZvnVxwe1XSqWJYMec",
			"F7L1wfWgqzYJ6iyf4kBYpDfO4jZF8fFFS8sRC4FFXqhef0YAnqsiAAYQABbW4hRmABoAAJ66K1ovHKuQipRSCDTJfvLL6zP3B0fJKwPfo7fbwbr/8NTF7D/lrq5/2N/Olp7/RLr9j+efPfvu337955+/vXr1j1750VOv/PGP4vz2XTM/PH0RX5wfXRqOIuL823DRg6pQMp0/fdRJUj/FJp5kuxI1mo7eL0tMVloyUv8RpOKl",
			"XNWfxp+nYB2HngiXlQxJhJST8+flffR7I+XK93InicWJXjKvyZvgkDnGWkuEGvS0GUiw1iPf/8xQkoz8z6W0yffnPF9tNnq1RvQo+3UkfEeiertErXZtnvV+4W23t+Tjm59/mfeR8fvvC59Xo/Gp2b7Nx27nlSI7ZPDkv66v0k1e7iO830EPgq+3aK0ilh7LRratLUUyPrYXkPKVvcReA16sYhKCG4AG1uATEhAgAcDkLXoD",
			"laspnG9vLu69VDvSgm2gUpqoFJL9/x/n5dlS0d7+Wm4lWWp1x03788vRUX/k92nze3ve2vbV1PB9eX10ubSB3teu71+Mf2ba79maxGKy8ujl21/++sXN2Dzd72+iXT/9zsO6kc+kju9Pv+gX9QgWMTr/c9b1RMhOSpQZJX4WPcLpyUu3yehcxviQRUKd0Or/eiK4TxqvaFtvc3mhM1l3+wM87sMnHVTMu0z6TpK+OJa+FhYg",
			"lOoknAA0NlLp5OCLcnkznsZKuGxkdtwSrN6v9bz6q1Wq5kWWh2zYr73vyktNoW7JvsruCWSz/timqc1Y95bVSSoEwky4T6bXIyOE3OhdUyJJlj5biVVc1/tKvETvVrUS85cX9AUefIICAxgAmItXmGIII0HAgNWD+T3jKSh+BgVbSiFRVKLo/3/X0fx0Kvbycd7u7G7Yu3546xVdRevXK8t98YKHr+8vfjH71R/F7q23OcMJ",
			"XXLmkvU2Xz75433c7q/84eyPbb1duOiLn/DuZnjb1etbj+vDh+8RRaSKSLoJSElJevUkibhblrbvGMdybrzoudakK1L6eUpX8Al2DZ0mFWWl0bhNZWDJp+ut29Lqwa+T6OLp0k7CoStLbGqbzuL+ygdc9paS+P79dDxE5PP3b38VYb1bGIzIrCV/49Mf62rWjpKxTCFlpsXRctvTvJC3fK9rUZvv/LhsjFHR533FbxZGKmf5",
			"/i4yr+NCke4PaekPKE5eWqUpXqsHJQyPyeSXM58xt8tYxOnMzrIsfh4cPmzCkgIkAJiPWVhDAAkAqwfvsqsCD+XhXthSKtIqBZpl/++p+lX6t3T9+cP/xe+qXe/bPR0t6t/3QdGHlr6vh29fJn/56oP/+4dn0v3Gg3//6Yd//9N/f/ZT/P4pm+i9+ZOHw8P5i7gdxdlHwnv08L4WdREXi+X1dJL+Jct2OAcPNJImWEp2gHBO",
			"IweNHvOg/yTEmtFJcNOXoI+2b3yqOdE1FeduHE7PoF/JD95RFkyCNbSic03I4l+tGVGWiUCCzs8Qb/BE9TQKY16h6+uLN2Y9mDmtqtuw7XxOetzAFJu4vHKu+G4zeql1qxQRoj4VlwtDA6u8UpdmTHKW9TiuXmJuk7wYESefL+dTH8s17k7aO8J6tD/xydz3xfZxG2kD/msCAgNYAJiHXQhQAABg9RaOdGZVpf9FA8/rHh6w",
			"GoqkU4SQ8v//e/B/0HD0t5jtafru/TtdaRieD+SnvvZa1TD4H7ZfXl5/vf90etNfM/e5FRJH5/dvbf1gddh37/+ybi+efC965M51sX+UkL709UnVKS3ntDwlm1Rv0mj2HTXiCEtObzeleRdeJZ8ua1X0ipLTXo46fdk6Y4eN+MYiNCfZOEdNPwnrEY2vi2jeQtZBRPxs20UpZxCSkh7MclQuzT7GaecysQRdzbGsNPTEefA3",
			"+tw8Xtbreos2/+dkz/zevUT+D8rlkTcTkj1aWGXi7KJ+i6648rxva/U4Wy5nXe1q4crlSvL9DNbZqdqN3+LfWdvz3IRdyZpiKW8Sr6uWWTSef5vRV28rbUJ73mphfAg+fMISAxgggXW4RQAKYABg9pS30eBQLhoFGFKRAjUkip5kk/9fM7e99uDL2+v7+RRf95A/U5f2/97QW406t5e/G/3X2ysfxgcvWb040WnjA0ZGv55F",
			"LP7XrYt4e+3nl7xENteDXq+vv7Tuz/qx/jtyLgV0uHTOQprkl0tCI6zF8+IPVQnlkzsI6SbC4emzM7/eRyhXxfKXnERUSNSj4jtNf5pEGcdk8Z5RirWxRW+UwrdSqtcT+di350SkK+LgerOJqtuuHxouLV3LyFgcZmEaV3D4NxXfTQRoxlhEnG0IjU5T+J9KFrXMdV1Xf5J0JuORrVNXskEOZmuRXAF2K84qa+MyQa3046wt",
			"YmoDE+v4c24xml21sknea+KYAIlFsYG5mAUwBJAAMLsKl9OR8NjnL3JkW1GklFEhktn/9xwdLI9ufw5zP831+e2EGn//CT/v10vViN+1ux9lc+LKw4T1TuO//ofhk68vuuvhF+ffnv989mLs3i9/j0tv33/Yi6G+d3zHQ9XcV65Jm6+kD5Dc0Z8TKQ2NdwkO9OT7s3yswkG/WMeKp186jnwSp2Qc5QaUfU6I7+Y9QL9fok4T",
			"UfmJUinR2i3N/t+UfB8LOMtISQdZX6/Ug3v7VFhZhCVHtpxZ7Pj6n3/bu3J4/P2VYHfMRUKZ7NdgniuZXH5ZMZEtsTcoudyY0VhhKE0jQ+zcxqQr7L6qdfe+Gtu59LvNzmXnS6k8m/8DdSWJslhWc5F6Y2cGuJyfLkj0ZS3E/wvK2h8AXqwSDgNWAMA+ZkEAAAAAPF4O9SyOVUopUZ6owdhs9nfj0trDwf/9+Lj9d3P3t3Wy",
			"cz37cvfvTvgy9/8bv3fnv5OXo77yxZ9fcee/9ovkh+zbL46ePR+uxm/+en6s39Vrq7MlHvd6I2YLo3Q1OcV3395K8oAtvJRM/S0YUfKAn1sR+X9ComT0pCMpGVLOh8i0JxxTQjpI/KOmbFcC+JCX3M+Zr1EwE5nNT0bEklmr5IT6YGLgP6LUECXJSawzfnuOFt6bCGPecLlSLe9Zjliyy/d36ULV7Fx1r6CbXSjN34vbC7vm",
			"9V9NZ7xw5jAt9HDb/0zUYEnFqzK5cRFjKKp8Fsu72cjylL/zGl+hywm2s3/ue/Oss4POi5ih1whhBR58ggJAAwDgmQUdBQAA8CY6qKCh6Pe+al4ai9erZJWKlBItrvr/n852c+qxs3pwvX2Zi05tv9uXJKy2np6urA3/x7Hx2evqUCUavW5XEpa+3Pe4wtn//uX89fV1Rubl419HchzX372XHG4Mb6hJevrk7umWZhKTXQZV",
			"f6Is/QbLKxUk5coLSR2gPx+R9LDoOYbohgiC7wKhZ+TFKI9DTxrwJ6HPQARr11sXo6ZjQEqFzbqVjbNWqY+3z6BHttMUYoOSPuqvdxWtCJTTbXws51vZbdgMFwoRF8ibIvtF1uJYSlGL3HIkrUcyXsysptX8t54t/lq92cMubmbp+qNLly9mvHL2f5UZq1hrsTTVQoSd2b7y4GIBac8KvltCFIDAAsCc/AKGAQAAs6tIfSO8",
			"Ku44zGfwwiqllKUhJTsj/69fz5ZfBNfqf2q+OrztDH/CCJrT/bisVh9/z1b1+dv1Mi+WFHJZX5zp6cuvfG3r+sVzXuT/qT/9t5/48yev/0l2bHMxi8h9dLGudfRibTpJCRHHou3ZSf99kSHvQ7ue4EiGpPe+S+npE0lZEqmgJD5b6Utsun+qEGchdiH7XCYskcoCJ+X7TxgO2vY7l3IAy376YYdPKGmI8ngEfUsduplQHZCN",
			"+Qp2sfZ7bPEtjbttq2U1OyjUW/7npt1ua7NdM5gV3ceyoxy/JONtNMEoFhmqt6jreM/Zo1l4285UV1X/66saZlOKDV0oZKmXXVqFuSror/hyjPGx0kkqO2Whlx+lehgBHnzCEoNiUEEy8zELQwAABQBeCkJVKIuyVDWe9+mN32pKaUgppJzV/9+no9v70//m626R5vo/e+p8vOD/76TxwEFs+Wqrj+rg7euy9/hSuuX75MWP",
			"Xv7zas5oeNejRtzEU2ePbr47PJxdP470MIv12ptopZKzlmaTd31VfU3+4Jd/cW2fyd93StNc1t/pLKttdfmU3NKHJMe9RK+/SiaX98BXZ/nNJjVJfFOqLFyu3rm8qETvJfsjSkUEQSQrlXNHiMVSeV2v49IRHyelIL84SWm0QE2zIdYeFg8NbcY9/teFulnZ8218hbWZMftiRZuh9/u4VbGVhtbgpkj//m1//Yv831lf1/Xr",
			"SEUq2YiOVD3FsadcmNuUKqbLFYYKsS2pG/tVsnPeqPgxYy0ajttLs+38epHYxrorWfb9aRdfew9FzJUAfksiAQBIADAcrwiKwbEAgKt8HaoBl4IiJVNKaUghJfrs/9/9i9ffr2SXbl+Na7f2z39Z/vaf+OLiJ6mCnn/pzdZH/qHPrvbv/9+kzaWxJY/OtD//w9ZC+t+v9KkfX2/dOejHD/U+xJ9rL4/m1VPT1lztR+6d/cmn",
			"TS+uZdPm9DjyjHU6cS4bnL6t/ND9cl/WImn6upAkI52euwnAl4k36NevlMyOuKS0YfEnDEBXp3QgSiES2Y4+fJk8Qkjn2fsk7oFkXrUvhO0qS8b8vOdVP8XBJ7urD+bNTSObYrSza7Sbqu1PpTJFBasEE5tXHx+lc9sxsd2f/RN8EnGYJlaqs/5M4vdXUprChlSO7SwbkaUUDEzl5RwDcxSiV7i02QBejGIMQiBRQYk5uMUB",
			"CmABYPYW1Q8tqN11vhyrNBRD8khUkLOTf22Yy68PueE8iz9cD4Tzkb73Ji7ahe3C5IcHXf/p8evnX5696xvTd/vLX8bt8E939/6KSRWb9e1s+r3eNXx2fSsOs8yni8eboNe0KyuZlxmjXMKYPt27q3dKPEBc1c8Xv3ahbxKZ9H4DnQNAHz9NGtXLD7lopI786UrDH1yqyhG5/3DC032p+CPB2OoMLr9DQGmsO0nnkNjmt3R9",
			"6dfnAQnRzSTJu/ol/+LfRyLTmVeWfWPsjSV96mKvrNURDfPD59ZxRN+P2ahelq2ZJUPF00xW7Fgtb6cm/9wtpNv89UehysBn9gv+wl+RCxI25sibNbml8Rpzx6tYFyl1P6neX4kxHDxcQQz+20KUgUsFBdjLK4JRUJUgYQFvjcO84I5Q8HigPq1aCokKIQRHuP9/GYxmllfeqsGH8cU4U/y21Ysbr062tdvH+If+Uu4yftgM",
			"KqVhfHT2sB49md085/xU3P3i07x3zj4bT73s0+L2heOouAgXjkNHP5+5XJtfNX1pry2b2vecczyHxOlLCJ1zwqNf2Wiv7fwdBJYPH6OKEq82XiLfBnrK2ZH5svApk4kRu7LPQOosLL1V8D4wvP6s5SybC9aq48ZGn4XbrcEyqX8Vn+MRTig62g1l54zlEwZ19stT/p3bZTz/cnzeyKB6PuFe8p/kLxuf37dvZZo1jBb39dtO",
			"2UGeqSun/LHb1epqY9nvn+20HPoZ2pX3ZucStkHwngGmBJ68EhICVgKg7uUWEBAAAMBr8FbCfryb9/eZwnloRadisYAtpaGllFL8/7/3Hldfv64Wu8eVol55UM+JE3Wb+7Tf1Dh9cb+nwrneEg/CxUz9z/TXBk85nN4fuLgaf92XfI36kYi+XNeR9zZxs3757ND2Wk+v+i2il6s6Oo4cYPlG9CQRMmTpnI6FJOrzEx7tf2nj",
			"LKtzpHlNU31zifxZk1mUJUqSiABJpiSJaC0/cU8E0OPNNl33QcwTXYEtwCGvh3WQhB6SzWp9baalUDQ67Ru+RTSz4MKSndGM9yvOv0hVrvxTGJ6pjRZ587TwqQxl44t2mRQb2YtlFnG1b2OdCbu/BaOx3/4/tmafJ2/1tdxWmbZ3X5FqS/iftxtX5Zvb7c42aTKk16qOlQLeuyIABYQEGQtrM4wKCg4AsD28P/euGtdoCl7Y",
			"EpVWFJVCztiz/3Fx9v+xR+LfsoseR1ffK6sV/b8P652L9kV2le2df7Xt+nfr866/+Kmt//nj87tOLD7/IblztF5m9cn1jevZS+dt55+v39yGefRd/zzb9SOv+qdgtx3noBPSQbqqNpaLpM2dKuna5/NJVHlVcPBhPUmiRLjx9lCi+Xt/FmS78jVI4uQG+KUyWSMhK7Wz806k83r5vvDfs+RSMEPmO9n6wxJHoi9ImMNeXu3r",
			"X63u9XT+qrR6veQO9VBtpD6X+5ylBg1nwsZ+f521ZL/D3+xeV9dLj7P6p8rScaa6eIpMW7dUPcLF7M86ti3l/SuPJtUukqaQmx9ZjaoeWyFmYOk3GetkoW7Ds2cW3auqIL8UnozCEgIAADS3sKEAFgAmx6uoUikLXGBIKaWUqBT//5qua1+Tzcbq4H6Z5cSGaf7DzP6XfP4Di8Oj1xY9z13P6ed7d/7+84k4f/RrHwyXrt/s",
			"q4eXnhufH57Y/XJoffjVm54HuUanSsnsWGp9iOSEmtK8+8Y7lB6hH5Sdv7tkPYn+rrPJCSf6/dHLmuRJrFza3ZN8EH34LxWR/ETi9PVguR8SE3FnUk6O9kd+7P44HSC1MALH2DVUjnQWk2DNlmJjcyMLYdq3Z07yoiqz7qsuA/N/s/8yGTt6Hb1k73dxXNmyZJ0Jr/LHVO/tX2Zpdi67CdH3O7a4GYuubglua89mRipa8i7M",
			"Ur/1qVjlBvXjb39nTS/uUsFsUsb5Q6QzTZYGnqyiEgIYAJiCUwAgwFoAwJuHPlThflKZxRKVR1eoFG2pSCkVVMq5z/6L6uBp+uex/ZOYXH+deP939fD6Y14w/X9NVNXfYvNk+u/HS9oLku96r6+NrtrE9fdvZNNDRJ/E6pkdvVv5xMG5/aWbO3m7putfP6Sf8ugWQpLcEcNJlKyCdHq9xAntOqDFS8kh4CQls5L68xg9ynH6",
			"BZKfy0TSxRI4UeeeGywLd7GNrArILcLolsV08gl0GOT+Mg+SQyRbB0m0W18Q6MvIfmasy5FnNnqI+XFpJFu9soq0M6JvBt5fvOXFIvaluO/10rynKtp5FbOfOhUNL+tyKc/qLr80b2b0NVl6VHUhUrPN8G7pZEG9FIzk+aQUxiLOLWbx/atZZWvLnUbXfzYM2UnSGr78opICSABYk1uYYgADANfxsF4qtpSGlBKV6OT/n1b+",
			"Xu4+43I7cN5XOD21dlbywT/57+kvk+ccPl79M9v2kb/w9M36xb+sPsx7xrRXj9bXf/Mgjru7Z64vxe3NXw420fOu015ExPehVz1KEmZNf3eUWr6rOmeqS2g6++khSdjuJCLq6K1QSXNf5JKc8qKWoJfDifVfEnwgncsv8ScpVRp3Okm8BZE6/YMQdJFyvH+DlDR6ix1UWWInQdpmOWJbYnPGXfJ5+5+x7enX7G5U8awrD+9p",
			"rEfMz0i9W97+DfLsn7qrlaaxiD/FvbJYg+3zpu342eGv2BLvdiPVGvw/sdXD90Weq6omZ6H839Zr+lKd+oK2p8RjS2Bg8cXi58pevZ0X/fkNvuyiGgNIANjJLKgxIA0AzI6XknJ+lGBLKaUUUqLP/k/e9RR6N700Kir1dF5Y6jcfeUo8hUql3N15+H/3nT88un7VmT9929cuPZrii/d/83//Ou8VL+/85ddXHi08+vyvfe8o",
			"GXV0IzYRrq//vXK85PKrahI9knzybkJywEkvOfJ5ZCS6L6Hu689ON8lQOyPOvZhem0nkYDpLacnLkW4G4Jg5dElpHETopLHlrWYk2fH6oq/ZIt3g2dhyH2Z3mZRkecxwVFs+ThTe1+6G3dhvs18e52NTKJ6egUv/UFd5q6p9+mbXYRaHxYz5I4VS9wulzLgO60UWCxKz5Nx7SZeuCpNlk8OCRK1Cm1TOpc7L265XBURWqbZh",
			"5GftBhvf25+XGS0NbXZerEIUgsAAwBy8AhCAYwFg9sDlP734vQIPsJrCllIKKcj/XxX6xWTYzvanyvvhbcMPL/TzEQ7b58Pha1Hn5V7/pH1yN53cCU+XV1+Dl/qJn9/+8qo7OZmnfpW+/hPzt5LPf+7OeBu9se4+01hX5Ij7tG7j+lq5fmqIpN4cS8YSliQG0Uk68rnaEKUcbjl60mvTzwFqWcT2JXuznaScR5S2SIDjkne3",
			"IHdGJGiUgzr68tN78ziz40gvSeyc1z0D00s47MN2/b3N1f2pqmXWdPyu8PVT9L9miiJ/Wz4TnebPxUb3qFoio1ti4rOMXqoUueczFjM9v3Kl6JWd8f4XZBPJ27ZHzv4lafWTIbjlvWTV/yurK42Ocmlfk211XqZjBhf0GbZ8r4UGHrwiAAYwADD9skiAASQArF4KhcP2CgU6DKdjlYpioFKigk3+P3Xb9oz2l9Z/mq/2l2cY",
			"uHjPBhqGyb1Ot+xk8++L3/j2zUbZu3/q3XYvV2dn//gvfWq4tX/qhcaJ84OYXY+PeOj7JptD47AZ5Z5TVyXbbkR7IY6/l5E6liQf+7YbX0tuGvrT1OundtFuZZkg/l0CCjf6VdqNpCvfS0QPDGbnWfQSPZFPJEQpSYMEFvdZSHr4pJ8QozxpJaVauAOfhhzu8mQS239V6FCORVWrOr8M/d8eWeAfce/LlXzx70uyLFmepL9B",
			"lHU9flP9byZ5Ya73crbRLV/vfW9Flg7Kbv/cvH9qomNtnn9fFnzTSMbiJy7+6lIvJzdbVp0scZVaWPXapWSW+n67/g7evKIOAgIAIDkFJQaJQQGYXF7qv3D/o45pCCGllFL+hP0n0J/lE6tR8k/k4/rod9Nh3m+/SzLJx+P9qMen7u6nqxf/f6P3Pz/bn2fJM7/6EB+6Ptsvfnv5dvOUF1/8+oP++v85tP8vnj09ml/+/PI3",
			"JJ42CaXSGN6pXV4vBMbyiZLJ+3U6RF9ST0k5Z2nOyurTw26T+JNi6B36IjdeLDV3g1iSHHqfyHwAbSdHGejsWhL72zMWsdMbciQc/7Y2QRzUCaQiHPB69vffxb2kmfz9f+qzat3728xs9Ke89HfdzFchb9yrb5kKj1m6i/tYo2VhSN+ysf2UQja0RYxtvNVIUclayzhldrR8V5jd/b2MPhqjhSpL0U8kXvp4bWqrz/63CzVf",
			"cHFEWwfWogL6AE9nZ1MAAMD+AAAAAAAARQofqQMAAACIKC66QP8n/zb/I/8r/yP/I/8s/zL/Jv8u/yP/IP8e/y3/Kv8p/yX/Hf8t/yT/K/81/yf/MP8s/yb/Hv8m/yL/Lv8r/ynevGIGAgAADK8QxKBYCoDVcxY4vXhFof5f4kj4UDhZpSINiUoU/f9f/84o4aleK7+GGZepTz3T+nve06iYn6te+sv3Qa932zv8uu58E359",
			"+fij7Y6n3Lk9M73z7N9md/2UoxfJhbnNuzjEJgK90nTjbK1Dls46J73R5U8ZcaInUtovqOJeSY/OqXc5UM4dcu5b6b01F7TyI7I+TdINak6Vzqxrno5QctYzfwUfvS8mm1BeADGMOZJSLF9yF4gtBbl5SjpIQGY9iRus3t06jAy2rrb4eEXT5mddN+x/yeJ2e+WFzFspz7fq8ph7dp83t4qPM6P3T/Xo82VkOV+t8YvZiO0z",
			"vTz9VaorGf/K5GJe3jqSM6ZolcckPVHbcV4uMYiYgmXbJgb+uyIABgAAKGZhAAAAADzf8X4XkgdVczi2NKREpUQFyf5/+LSjfbZLVPVP/4kOfr6y0jTN+18M7GeUevLKetwEMf/mf31D3Pzq7cQn+0WP9eLdcB9PdfxwadhPzM7fHjaHJo1PT5VH8/WmjyYnX+5PPcm5r6ScpO6Lng8u0VwUUunvKimnZNZLCCXLSRX6LPpC",
			"yXWUrzta3eQyIUmphIX+VTV9eTmyI3FSjnsh+yTrKanXpR4fvV9vlM3bKadHlkSiCL/Uycm5nyUkUI6P5Kxlo71nu3I75n/ld1bdCM6K6e3iuLG3WNTw2qTS3O7vk+9c8f7b2o1W9/O63iOyvPQnepyrvZZnZtsykm9nYo+/OJtZlyyx/eivt5keHrVvHQt78SXrPIqyT4DdOsoj+Xlyy/7BtAq+3MKOAkgAWJNXUGAACQCz",
			"V5WK3EGhMp7G83Lf6t5goxKVihDo/z/V39ThPN75+L2r2/1NSqeHf3sL5/87S0Wxle/FwKZ1nZD2r9V0cXGvf/3bwvmf39R5xNd22Nx5dX7289bj+zbJSJ27nm/razSSJ/21GtFESE9hl3uBJH+ZMoSUmKOfUrnAy5lTUu6hDzmrcisrF9s0fZuqWwuRcLHSzbyHNDSbql4CgjReS3DL9LAs03mu2IJFG5Lz2nlEt2Djslul",
			"/7Fcz01P5a+u7nvc18XyHj+51YCRTRpbW4pjQ5X500LPxAr+jvZpXKX259vwVfdva0Cuy98Btu0ZS9a+QfSV88YHQ1oabX8Cn1oo0pftup9HQt6MK+emr1iq2LchBZ7MwhKDRGIAzMcrRCkUEgBWx6dvW8PQz1eKvbs0pCxRVEh59n+mPz17KqcN7a/z2Hvnm8Xvza9/k+txcfnSB13xzJt4+MWH9q56dzK3MZtNvPPwtfce",
			"Hd15dNi87exz5o3N8+NXP6/W67funm0v/Qedbrl/J+Re+hdX3S75ts09wdH/yQHfhiF6syrJtPn5XlyUxIngvnADr6RvHX5yPut6OqaZMb/oWXKcOCkpUpck3qCRuQc9cm8m9Oguw8o8FkQTJ5m8/E0pOlZ6lbGr6zR+9bvIOhxWPzOfjTS+Nd1b8jK8223SJ5lR/uGZr9Im7/HVvHkv765w1UtN5v+r6E11MhkNjvxBxE82",
			"O7rF+XQsff9bnZ7R8F56/bn3rMyPiJuoDkODZMd8owMevEIAAgAA/LIQgIA0ALB9R8NImPuWIdkczulyHIlKIVEhCZv8k/soYXmH5YT2oaK+Tff9ajvfPhyptrf74OapO7d9efneOl65+feLswtP3dXN9OhO8oc/NTzIeGX1zP1t5+8fHvdjZk/HKP7a2agiVCiT+vDk01qPvu/LeWDbmeykyQef6F+MzpeuL31Jw8mljuOQ",
			"6C+JzrbdH0+MyMRNTeLafEnS0YX1i1feBLHBXIKslo1kDujYYmGtYXwMIWxbVJa59fYVvt3vqvj9yaXn3yipLMmNdldCYfM/+VqJ5e1nL2qurb7cz7OX96vwWVxbB0+l/vGPfVmmdLmqqepnKCSl9DqXJIRxf/UpWK957NjehY1hVP/fuVmf4H6biMUnAJ7MwpoCGADYyytoGAgkgCJm13meTfHl8dZPiaRYoIgtUYlKiQrq",
			"/396pPur3+5iPWu/j/4HH+M6mz5qovpqOD9/Ue5Wd911ZhTWRrr21eZZVDYnrnr+8fOHwz4+1fQvC6PVx18chp3N2pcRXNI3z+clJ69fqSWSPqdMjKTrIBmbmd1kaD471ohujt/oWnRFHHrZO987+0mPUpZEnDzpW4DapIvjcSTNxJfklCOd9ZdwsFNeMomTt61kCC2hPzzSQF+71UP2a9782mhm3C5Y/uVHl/PzR+qqd9+r",
			"zOZjsvsRlgyKnryQG+tS366gLwujLX02hno10d/Lubo6RXheebFayURJdWkQZGtZvkIufVJ2+MmIsrpd6QoRWcfudY9Ws3oAnrzChgJYANjDLwwwIAEZI56HUg5elL/iy6+oiC0lKqUUUv7/Hyr9HJuvEtZeauDvrBp3Xtb+AxLH4/eD+lUnvcy9UPqwdFkVzd87b5tkN798ejG/ecPoObvjx99e+9WP/+3i4sjs0B566Gr3",
			"60jfrtd4S45HgG6XS0ah78ux7XT/0ZNuqz+FLMndWkAyjJpNpsNa1nMynRbJ4b5OGjktPiSp53Ug34kPup1MLr0P2cQE0zHxoaZf/IO47CQ79ympN4+cs3vI4pQRkXQX5LggL39VzHiRkZ8i66b/WcLom0H/FdZDha/3HiIT609czbf7+he/vUjI+tbJlTGjzFh5BunHZY1/bddKr3tTUJd8m97yzEmV6U9NuZzuJHe7hSUZ",
			"y1stYcr/UjkM7StenMIUQUhAwBgMpxCGUAAAeAnFSi3uwedq1wlvTCmlkEJKlE3Y5Ox7vxe937/5/euLJLT828ONl9xfNt2376+ul78H3s9+G0/PDrL8XpDG77dv55nD0qsPn/+yv9lsn3Tqh/3CnvbjnnLM408ft9/vV/f9+9U68TpSkaiiam1/TyTxyQ7RfREvichdLRGvoTuf0HeWOJL1W3TNE4vvk76DELKIXo4kpRHO",
			"CXfHms06jzzpkOw7CyTmg6spA4Pev0u5EZCkLCzRN/XN9stgYC9+/mO/29F1vtr2qH7p57+Wggw82fctu+bqBtHPwtxqtEHUksXvmVD1XRUZm79ftbu8Zn1/LvI6snStgzez92q+t92/jcm3hkEXq+jXuGgl3dDATuNNtnghU8hf6hcpG/M/Af6rQgADWCCCuTiFHAYAAPBQ8uO9xefgRtfCkdKQUkgUJSz12R/UXzjV//rW",
			"zo/Ts8c7vddOLpQ/Wx/2WOnM0595WvjrwfDu6v2W5c5CNz96t//D/oNPZ5/d6Qwn/+Hrf+5SO/b+0Qt9cqFxHNF5P8e+56VzO3vrmyRJVDh87UUvVYQz1TDKUn40lAagKomcSEoTOT0uUDLIL3+0fVo5iEgksVwSzT0CnNZO9z+JcO8YyBDfkN4vnC9peTIMJ/mwHmNrvxchczKmtepHFbMwXXVe/damlyLbllej0XovaRPm",
			"rjwXM7GzfGZzmzWP5LzakyyZYH3zhur4pKhkyS5mvk0Wcai/5UbLzhm7UnaW5VrMPPo4wszq1KosHUqrnJT90UtjmBQ5vpxiGgBIAOA4BQSDIAHA6j3PopIC6SE8NL71ZpVSSklJ9Ln/z78WM++D5J5yfw+q//28wI/vi23zdjqY7y9d+qjg7vEqebydvAfRg8WHr/fMX5351+vPPmfr26HN+3cePv4h3Z2+PNz0TiNSCn2n",
			"EpxLntMR31UyQpKUNmXdaCClSPXZ+rWTPpJdcvqUHlsrTn8i1tBFafyQc/n0U0mrs0l6oaOFc9nSQ2ITs1tT4qfIJag58sHTR9z1eHhVPr6Psoi2b7i8/eJlrcyf9cVReR399m+oNJt1Gsl9MoPxn1fhWqBMYRX1qjC7+Dfa4m1tP5nimSd6a9ss2L4enolzBdyf8cd/p6r7ZMT7/ASfL+eqQ64CWHWT/NN7+idRbSSX3Mo6",
			"Ff2LHbFICqySDd6cEgYCEgATDK8AxQASALbr4VdweX4n7s8wUCklKsr/f9U6OuGiu7boPS4FHSbzi+TzyH32hOfpRW+Gx2eH5zmr/++Psy/m/frt+cXo7/Hgpx0+XWhsbrN/Obgj0s+v66WPz7zHbfRHoyydPsfygUJbzyfrtaJ4wiAWVYieCXcXboRIHLkSWfQgnNu8xSzJNukPSp5lkjqXka1jZ0A0Okcl8SKRfigZ8pR9",
			"cS5vVWVjF4uRj7XuWLZyMvWvLM9Cft7nt1aLNapub+l8XY3/cqt/2bkqHdv6rNZxS62jb42MZu+PLt6+fnX2bi9z+SNV2RBHbulibbRPObk5DemrtFlbnS/yT/zeyOAvulgLYz553TdVyDdV2a9CKi+OtpV1lykB3swSBgMAAPOwCgAISAsUMLugAzhWKaQ0pBRi8v8rJ1dVGei7+Xt+//613dv2kbc/fOTaS6Zfn+Bvj39i",
			"5VNH4fLtLGaH4Q9L7y2c/ctC45X0iaf+NvNVcu+uJ7/Rw/W4uFMvz7f0tsqX3UfJzknui6Et1xlPMCXjyPKiPN2jfrk367/bkk7I93HcZ2RDpCvflYj5lCfq8jrtv6ekBNH9N4KjdCHJWDqS9EXI+aGcASbNuHZLPEmyxDwJ7smcYxZXiiwyN5yfecEfNbOp/zUMqz87YunwEhbe0lI+HTdis9Tqm2VTdMfiz2YkW1nYoZG3",
			"/R+MbVtqpjJu8he9Xjbnrfvbejkr2Wp/+Et36eVjsZhMWpDKUv/gI6kUwtZXgwC+nBICQEgAgOQVlBgEEgVg9rAKKo5VShmVEk3+fz/EFL6/zP3sFe6efTnP4sx1/2XlidtvGP7prbdH6+vD99ZvEl99/dMV4zsMw9Bdf/zovffudLVvP13+jXubF86/Wh9E7IcZVzgztVS6sc6wvJJqen3KgQt/6IYEnqzX68vuGd/o6ndP",
			"kDi7zRBVE+KKlwuWidc7v+cmFt0gpZ2YJYkyupayIA7H7n6CpBmktD/itbjByoQHwiKdv7b66953uW69E/d8lfKjUjYjYhnqxZ23PP67zOYn9m9s/fdfx/DXzeb30JP+hxcvVWLLaWhezph5M3yz87mxTCS/JltBXjOP2OrZlYzE1q5/TOzzZ6ZcbSlFf+e5wKW4yvc6Wwx+W1IAAMgBgGIWBBhAAsDsdcVn1bz4ywfHkFIa",
			"Uggp2f/P0/TD9eVmf3r2Seets1ruPsLhpg4Squ2L2NRocbLo2J+f31x674sJffvL6HB2vnVn/N7ux73+6KlHr37+xWbZ3qXvNv8J6XWlZNPvJnBTo+6eibRuU0bSSUm10lOuO5o7O67EKpXSjjiUl5B+/h6W0iM3q5Bq4i3FydtJJyVDXpXIgMggNdE5ayOdDlupAiI5UfaWsqF5kx3wo/Rk8cGnZEjQa5I4WAQVmmvuVWVx",
			"f+nX5vymevTh3b9S9V6Z9e/Yelri/CMvnb/KbhZ3z7/FQXo987posCnHSD+2JWKm1e/N8uQGrcaf/eV5JqdzxZmC5XF2len8mQ+VjRAnSFos9HKPLHFFmpG8EAA+nCI0BTAAMBy3AKagagBg9rq8bjwdgTw5PQoN59dvbIOSUqIUKpL/7xflL/hqm3/6y9dep7dHmZZP/y7q05u1B009RRruJyszPghfrhzcJ/8G4oc/f2x/",
			"/O9/ePrSw6fX3++7sJ+dx3rTJ7dfNPRF5d9/V3VN5ZH2+kZKs7sOzoi53GiN2+SSvuIaQvpqUktOmVwBZrqxSpKlE187NeX04unZ2v1ySX7HXmWKfsNN+SXi1bT937VtIH3XhjC+16vlJZxf/cdnuvEH/eNZLVG2b6+4VJ0ENXMsLRSr2959DebPl+pXttn8S+bNOh7N7SyVAq7+16c0GrGBu6dQ7D0sh8iojLHlldUfO4sJ",
			"ZhA9ZlI91W8hO51MsdB5mc5R71HSD/RgXfWq0it+vIIGAgAA83ALAQxgAWD2nq9D2XdZveCNS/0+OdmKRKWUEpVs9v/tX//74//atb+yxL3+wZKPpalgnGpqab1ADJMbs+tFsNq9n9ttTa/50T/f/YfDbf/o9cxrfz98ce8Vn/eP1jqfz/erfRzy03iuZ3ss0b0mkqfs6y15JQ2l93BbMpQ8lBPq0QrxVyyrLAFpVWmvEk9U",
			"vpPjbOjpRKQrR5L0iyRBWQ7RhASQhDhJpENS7h1LONG5K0F6oqItuMmEksO5Y8oC2EdKdhOuesSU8gqP1fxqX2EoUh6LmynUSLpGYvx/n+h4qd62fDZmt3JjW5s5Pudt2fHZamjfwF6Js/SidammRXywJD1xlsn/wyM/+kwVE7EaqUsatXE+raSsnLkMT9BgHL68og4DAApAcIsAAAAAwHPbCc9tdOBYJYpKFJXiyf+nx9nv",
			"W/yl8vOfzR5H1+/51+n/PX75t3GL4y/v/+/rkXuF+eunHfzy/+2TzX/Pr7g+2vpqbP3wtYv33l5nf/a1m0svLezj0MyPXFyPztBtOrdZRz+hyr3/LjeSlNb0bUvFPrn/I/3/x+ZVJSVPep0sSXPihJ7LwPLWpZd+g1J7P6RcyslYeZlyyDph3ciIEaz/KKOEZPHO6RFBA4Pr0vywXmXyjUY+6ePPxhOf2yr6qcTvV77T0DNe",
			"Z64Z2mV4S9YSTyYuFszO9td+XsuoWiY72nItjGMww7jP8sLWqlcZUz363niLG6m2o2tFWuvIrFWmyP5TbJ5ybJCKhnIPSVeDjCu5yx6+vMIOA0gAmJthVDIAAGB7NcotUmi8ufeCt0Wp6F29nDhNKaUUUpb/fwXvNcvf9Yv38Vu2v/3jqu06l7dT24+17v7g/3/rL60HtH9e19cfawWtbV9M721+aaGrvjt/3V8u2OXx1/V/",
			"EH3o/2yiB5+VnlJJypOXQIocJXfp6OvUiGNvEqsGy0a3JEnppY7KPGySDqLrzOsAK52Aw5MTJz0RglznnCAzJeXETCoeuerPl9+O+kzEZZTJpt92Geyeof+R5e9Xc9mZ+M+gfpxYx/7Lev8rlHavvRUbXbTk8qOkrqK5yKcqPpuxS5nRrZvB/Fe2SeOrxG92hoBkdtnKOA/SMXrINf7A+iYXnNu91M0p4cfclI3xdFnfbyDB",
			"AR7MQgADSACYjluIUQAJALPnKwrX83JMQ9JJiaJCEnbu/1+S7c2Zj18dsfLfve1cjz8zvZm/4bXz2/dc/qP5+cW/Pn7q6/HLp8+7e3b4r0+9++XRH45+/vlms1lYn40v9NF68Pbyuq71fOvhl/+/5pmgU/CG9pBXkeMz6SkZcSYdx6XevUlc0iJpZXnwo11kIV9a/74O0Wj4VSnTC76/775d/nFzNwdYOkGVk3LayNnRP74p",
			"K/cwSYJkPqw9//ktK/n7Jo+kbCkjOE/d4lDFapGPbljx+a2rqrAdvfrOFIjfry9P1jhG+SRqXlU1Tmpyu7pR0MRgy7pf/+ZbTb9CxhpVFZtdja+3PqWCRpWyxDYpzO9VObQ3cEv1zSoj+FOYsm9xlQPcEzUt3ce1cf7bIgAGDCBhHJJXQGMQWACYvX/z/3AW0QHey14l3ienkrsakFJKRRRC/8lvH/d+97432Pv3W6FfKGx6",
			"ezHU9V1dvx9+0Di5WLH6GEz9/2jPw93iry//swhfvrG//uLAYy27j///JS+oaz6Xnr+mKjcXKhfkVEmJepH0/96PweO+sHsIcVhDdCb4BiRlm5jslROSKcsnVZxzXJJmiNCQVP8ET52Pn8FoFP9TCYPe7SUOeUuHPFHDUwHp5PZkwkgqquLUtNWxsf/h1evP7PJ+Lv3IFJ1NxV/2ZqEqT/3e1v9RYuaHxWydneJje9PMq13U",
			"yxbjqapK+enFuczUZ9KJpThinCUvfq74a27iXmxJH2oxz3NpFXn9BmrXrFtmE2JWZ8hMAv7L4gAEJACIOF4hRkGRADB4Dwv379M4K3M5ppRSkRIt9f//8de4db/8PVyf7Se2OZz7anT6pP+/8Hw+9XGf+NR7n3r5vz8v/iXdj8/e5N6jn4rhe/Hwj2/78ybmbh8fz/9e5+3Xr8fn5/AXD7ff+XmVRyKR5/UG0dl6spp93Lo7",
			"yT0HjH0acPLvKJ1EupD+fhK9kDjqCZGs39KkpSFhohKww1c44GpJwwEk6R4c8rffgpyykVXJRjcVWehKQKcbfvXHANKbtKGVcDFrYX95u3gk++5q0Wk7rxyfIvFszYiONrb/96+uDv75f7+ODqrqH21JMZvMkFd5Ixuxvn61bPVuU7xeYolsF2sPrqp+n00hG0/MvXKZn8Lg284RtZh1o5Z6Zc+a+2sjrAH+DBMCg0QwAazF",
			"KwghBAAALj94PIVv4Wc1DVNKQ0jxZ/+VrPEka+eUH38va2Vzg4ff/1eCpaw2Ge5ftU6Wn/rOv/9bPPlHJ/7593H58/CKo7+/+qEvxuPy8JsvVl98sRXrVz+wfvi0h2fPWcdtkhR3/Toddk3lGd8HaaSf9dg8OGTdn1hLfgJJU/99ySkpudtPv1Lfqi78+tNK8CTJVAmO6NPt9YWA8UH0jHSAmSHEIfKlfc/pbEbIsfIk+hxl",
			"IiuBe15I+gBEOJ8jPfR78KW8HiQzthD3tnTg9nU1KI6LzHwsWspWDUV7dUOT9+pR+YxaDT7jXjCLr/5/z3bElRBVr+3zZUb7tV/y/Y+w6/xl/077J1bs6vdi1bm/x+rddo76Hl29F+fzpqdeVqG2VmoMjdbZB/7sog4DGAGAOVkFBQYXFkQQzJ4C7zsUiqV3FbzxRgWrIaWQUkqR/f/9SN7ZPDh/n37S23imc9TP7fT5yuNw",
			"dZPeYdjQ3ttcdtYuD/3yOtfkXDxetHDol0Yff2A95be/M8S79SjiqYueeXu+aaXvzuVPyfibRx+9pP8PrnFQemOXeJIuLk2ERkYs+pYesZRnJVyOJU/Jd97BkORUR6ZimETXd44rOwTho2SmFz1JSoXtPrG7OfBDdo8tv1KHSeCX+3yoEXxyrpqozi9/Df94Y7FoI7upu3/fKfb3s05/uaKcq/S4lnJmPRj1F3bcdmljyT3j",
			"DOWZ0YirZn+ZwVHLDH8e4+UgW3imaTH+lry4YCBF+ymrWeH8ttYpS7PyJbfJVK88imMbAP6r4gAESADAMQtjCi4NCCDe3iz8pf88X4UbvTq/ODYqDSmlnCX/f9iZWf67mKmqzf2V1f2TR6/9szSV27x/v+7bvFx98eL2ldg98fLqp4lbO148vvn6W/qwcfPtn779188RW4ceXhn99YpRZzEfjoRNLr3ovkOban5vimP4kHuR",
			"zotA+pderJfeJa3SB/HWvkqSNLkLpXpydb9eXMYs95yygQU3p6+nDlbuyCfRy7SA7hwRgd37HKR8llj0ny9v+UTi0+1eUa3z9TnWU1iPSde2i5ZEWzLjb6v43/e/r7q6MQ8phblaz5+ZKqPNrCOz2xIyLlv2x0HxWJVz8TyfVfzK76ZC8OVfh4iZyXXWOiNDq8xiuuxAneYq9V/rQnGkr4Rjr0pm2DZ1M4uFp1f4AZ7cAgYC",
			"GACYll2MYSiUAmD2Urnvw8tLreRYpZQSlVJK8rOf2dGnpser4cra42N5Z0Uv5/u6Wvqeqp+MjqYmD4tnv5vuOuHEIt8ep6//Q/8jfv/OnQ99/2T/6ZqPe8mjzRePH9351af9sBFG4YiSTTn6smiQNRgnXXC6nZBMK1Ou7kY5nM0j+kpOScLHSfr6bnekP4hLUwWNCJ2kjl/S9mAD5+WkL3dl1pbBt+aT1Ff9kXRuwlblsJ9O",
			"zUEnQOsAVDmQ6ZMgyJCJKM/XNHnzSmzaqLm2Z2f3lm4v0fxpNJlNdWNDuxBbqF/H5m/VPrMyFtcjhU6xab0ePVMkOkXADlZlWzKf4VIt2jEuV9iw+ypEGYnEUHTwfC7NzKK3cemWSVLLzTl5MRvpz/8AHt2iHgIAFEz0skiAASQArN6qPMuAwqn2/tzzOjyq/8eqoKiUEpXy2f9lcr3gaqYvTNy7vHihi+7Y9yvL9/ZqrPra",
			"HLgaGF/nDxM3m+i0/JTMZP389Zf3Rmc+feZhvRUxH+ujtNs+H148+efbzhrXf5a+cmU9UilNYonXuygLUpK2t36injCnz0tvKf8i9tGf0izvkU+OfKxOmzJ9kLNJV5JSJPNJ3yTxEoKtq9sRLMrvBLRqxnSyGERyDx8VJuDBtcNDWwRg9HVl+tmMm1bVucxW1IvfMlVNbSpPffO2Xg2/+IqV7dq5j6vt0m+qNV/qi6O3rNy8",
			"J7KyP8mtd8q87/2RzC0xtTO/LBY7V95Ml/2jbN21hNy/8vnZ1wKxba79v40pkBJ+7AIAAkgAmIZTJMWgGACYvc/7nbr+Fb1crwJPxRhMqUiJSikl+/9Mf499fPwFZ3cDT/nkjj9SSC+I/k7p9YCHzXK3DVt98Xvt3np3N7V919HsUhLXw0TjZ9tXl8/DTS5DJ6V3SL5zIbxKH3Gfzd2SbNblXkmRJHPbicgkx1TT/GiantNv",
			"Cyyih7ss+pJuCOXAdz75HWGZTFwy2hBJd42cIGQkkkaayBLjeCuD1s5DJ4bvMpX3epJSSLqSYJGIQHt3ibzU0/g42Tch/k/fuZH4uODM/7lPkN/hPoXSXFGRbFmXC0vipBCf0qswMJ/0qFst1bTJOVOKFWK5qd92f3tvCKw3j7UNhYy0L3smizdchcrvbHZz4huSfIcwUQC+3AIMAEgAIJkFNAWEAYDrZXQdx6srrzc8R4KX",
			"05SoNnikFJI8q/97q17cz9irD9//kT28uj4dZfvzetk3b3V866PJ6zgdjRcnU369Z3J06vpqb8Pm5uZSjzazOFxf5ZT81UEvv3xdH5f/1XatX/IreFPl96CKu+S62xX2+0yv13V8BB5xf2jLF9bWZ9fJv/5akXX86+srxYhz/O5JhIOGYZmRLKVI8lnpKsLRM0mWzxFIKrrjcyzDVqyJkLxyvpYM0xeMskN+GJj1f7FYX/t+",
			"uY2bze22NV+io6bpb7TR5ePK/Fn3Q8bGNSZvIEv/dJ0xY/mnSar6rVjqs8RFZqrWed/ZzBehMBR+djetnUTk1liiuPJX9felLnEXF0JXAj9b6NpHAH4sQ4ACAADr74nHGIQmkAA857s+zwePx22LyspqSEUKKeUn/y++t0mth18P+rm44S3MfbOaa8qi+/tvbb0e7E3vNt8w++nNuhg7fNr6/eh48ZmXVi/2Y+vOvrJ+fBuv",
			"xPcarIe9s+nswt3SzpFPKSQtP5JrKDsnTrq9XNqBdHQJvWkQccKl13VMRx+y5BmH5leQXxWRfikHc1nLGfn+WDaiZoJ5lt13WMkgeSO5NB8AV6TjSMlDLOwrSH9eIvFxT8+a6CczyH7m5M+qf9705P3ffLbMd87Uvx4avCyNt5K6KCwdvzJGZ3iw7/xUJEWPrMJYRcJ8dSV/vSZLxjq5aS6V/oQiV34P9iebPsmsiMmPb2Z4",
			"hAZtXKqFP94LS+tTQAFezCIoBJAAwHEKMwANAwCT62zemn3xcGoGU5FSoqgs51L/yf5X4QsNvH1dLXP2dpGbvM0UHnp6G1Yv7+8U48zKnNHqzcsnX9rZ0+9/+fuH8f7kMyc8tfL1s4fNup/Ob7auz7z9+tl3r9rrV/uSZ32cuj7aRqmSdx7nI32lXuNNJT0VZRH36MgNnXVKdiM5d9q/J4nQ2XvQ/aZzjxSDcCkZHG0NE+mX",
			"GhJk/qxW45Qyg/nO5bd8S07EHsp98drWnF5OYnMZKQMHz8b9fb2MKqSit++xQuPvwRWWnQmp7RvvhfGxl9hsAU4r1aZ9L/GLVvOqElcYX/5Sn3XT80aClxkZzp7JvK28wvQMwuL0z1bia8U7e3z1TCEztCHLj+w+97+zMTkfU0olF1cCBTcC3uzCDIADAJCsghIDGACYPbgeZ3gccPmILaUiJSoN+dnJj13s8dtZL/o6rHey",
			"gyOV+42PkXL7xNLhhtl4qefF6x++NP6R+U889dqjP3+5Nf7yqekv7rt4/d6+K39++OTw6fKm33yoj7ztwQH02scNyZefR6u+hqSfNnfTQaIr7MuR6Z6cytRC8umepBc+zVleQppLDsk/0ZHFvaATKUgWCdLPCeUQjYSz73N0YIdd5oReL0tKN8nvgRzfHRPQur1o4KzNYggyrAMgoHKbzWLIG+1vXMhUpNCRly3vYyS60zp0",
			"zV9frnq2/yxTLFZNBL2HZCuQ5rZrlp+nqKNM8Wp6W1xjZmeMl4u+vdMUEBs/9DoqlnyLlsWphZDixq4WqVWmeAyD8gD8kWQhBh4tY4xBoQCwJrOgZICUABZWx/VilqIhUakIiaKCm7Bz/1e/jpaX/L939Wb7Yu/z2fl/edRt4/9v+3we++/m/fl307F//sm3o69P/xeXnbjdvzr8M+v/+drm3mjJzezp0S+nPN/ofYZXr9vX",
			"iV5Km6DTjdLLKaf3VKB3MkhVTn41VU7HnESWfYtbp+0yLuXUuqUieodKIxxfuYmWkDDM3SS2tt23p0Hz/gSZ3ZVz/lE1UCr1kPxPDRiJqJRBTjzHFH+Upr6snUhnts8b2k7TvNdpe/zPuL9e5Zm4zSD9DTAxvpSdNFLse9stWt5rsqtszfFlS9pka/m2bd3vX+T2JCbUmCYXMZ9fxXWfyHJwaXWuX208KEzeaOEecbG1/zuT",
			"AlHebqZzkVcAT2dnUwAAwH4BAAAAAABFCh+pBAAAAJRsxwRA/y//L/8o/yj/Kv8t/yn/Kf8t/zT/M/8l/yn/Kf8t/y7/J/8j/zH/Iv8v/yn/LP8w/yT/Hf8q/yv/Mv8j/zD/KX78ggACSACYi1cAAAAAAMfhV6Q0Sinl/8/eXnHV/nA8yD98997XRkse/9H1046+n3R+70cLF9t6Nol7f4nevMlH/qXx4ibSX873Hzj+fPbh",
			"wtarT+IiDnH28TGu+pMv/SXH/i3eNqo9H14gItGvpvz3opeWX734TNvmWEpSalEyd0JPkpKR2l1HVHfTuVd6wrmxTideRVx5f5LEyYlTH91YRr7nsf7a2EH5TET+CuWT6Ifoe2Lp4J14Z1Iq7wSNIzlMbyGE0+GIkto5+2v2ldjF6nPzLAPN/N37ZN3ya67Iv13505nt+hFXmf1l/f2p/10o+szUMVyzF6iNxI8fWNljL62D",
			"J3PZksm3VE57PVc0OotResWZgrMOdx21fd+N5fsOE6nkdU0wuVuDL8M8vrwCAgJqAIBlFtQYFAmggNnxUFF52VJKKaVE//9vN+f3+9Wvr9NATB5fh4c7Z7+c3ulfPmrZlX74+P8+frNHD8SXP//Paf3j8dVO7K+Gl24vvlh5/OKDO3dYfXz288WTbKzjL7NeuHlxrus0kf/N81mXe8c6RFmiT4JtxyJdSl56OCTOOrqiRL2p",
			"7VT648RBm0V7AyJBPjtJSMf//styF4lch4GSO8T00uvr/Uqe95SJ8i+/o7TJXRAy/3W2l7jRXeyHljVXqeTPr9tURmXVP5Jue2HItzATF+YrOSlX7DCoRD1FUWt2n1F/kbc4Sy0+a6bddy07k9KvIu+15pX8vuHiv2dVeF2Ez9vr9VbwrTLZqFXcVp5VRuRttrBy/tHMzLw787DEqt+7G/oMCxve2+JIAAAAsOyiAgMAAKvX",
			"y41+Q3Wi9IxBOYZiSCmlECj7/187P2sXndYH0sXJIZPf38GFEho2Z6qf4d0BT+vl/1mH//vXvdsPNZr/L189jtXZyhd/5Dx96vpdZ9PPTZ6P/331ymXTz9HJSucJeiInp6S2Hg29yIJ8k+aa8JSjvPOUMJFzRIVd7hd/HK83knYedJM0v1NSwvEvO71k9ylJavBH4jRDQtr7cxIoZeEqZ5v/pmTkBHA50tZeYsnVlJwFde8j",
			"ymI5I8msV1MmvjAy7N71d7k8e09kef7w6GNhO/fmUmE4FxUZE/W5vTc3Z4dCbROnlvwrNu0e/Vv4XV9diArNJhPvi9rp5lO+r3Klc6XF0Zd+/fj+uc8nrSyb5Y8Jt3+uwkIWHrwiAQQwAMCxClAMhQUJGLz39tB8fqiGRhYengLPU6y5q5wgpTSkRKNn5P/XSx7r6cXa8PdqffrrKpm9vBJ+s+Dq5GFLU8T3afWS4Ta5s3+d",
			"XdN6u91OW+Lbno987rw7q/EjjxbFpo/W1+Pp9J2fR4/ZNEHKrpO7OSG9cfxJKCdJarnl5CBq7ZT0aPacXnYGu3mNg/4XG2lYSnbwJL20koeXDxn3RCJ0yKBNrIL0OWf3lvoxdKwHoSOfrTz/et8TTnTLWg7ZuggdL8PT838aZ3VelX9pjujgla1Oq9gb/Xu0rdG/Zv+JtNhwX2X2VtHsPqHIypXmvCtNZvlfdWTJX8rRo2/n",
			"ZrfsciUu7QdCJbLLWLMhj9ggdy+hImEMmfGRrmadnbpTDd78opICAABrMQtJCmAAYHtOmrnHw6O0h0dhbCkNQ4pCkv8/fOR8QfLmePW73w1n7c3b1evh3q4wycMHHQwv/y01qfFo4sV7SXz8KfJufl667em+eOW9xIkjF/uxePTu8vGTxvrtRfXhn2qTbA6XS6NLz87Zie+GcGmrT5OhOh8lc+Zlf08a8tXXh8rPp09E0BNc",
			"27pN+rmRZF2njdD9/k5Ks8YSIUSb7t+L3nrCZWflYdmUvqjehMwmUoqcZOnrxcT/qSshH9nz8wcdm/VsZGKUfPlv2XwkV5UdbqfjrLHt2fH3XaotFIa90X1WWN38X5M1JdqxqV+se0ku7gn2mbnSFP4sWD1/dhDLi6Bt9KthRmolHcqK394UB/W5F/Pd+ZY/8Vd5S23SA778woJCIABgXW5hQwEAgNmrOFQGp/osesyhlY27",
			"rRKVUsoKevL/6ur9Pz7w36GMZavafQR7jFYLZh7zjt/+Hl6GMfEQ/X+x3JycZHrBylWf+v72/Pru6pPH3z88vJ9G+sbV9734bvaVTcSrjUbvfSRl+Rd3epneofZ1yb6dzirSS5TUSEksVTnzEunKC6HO0RDv3MvuKBjd0W2TfpapDzUsSzj6GO+Ml67O5AP4ZKje3KrsA5RcyEaejacvuY9yvGUlZFJ2eN5Q/tK8Uvnj/fY+",
			"/ujt0tD3S2FBll3cuvzpsW8ZszxTCuvp3dRIWq6Li3xFRopX1rTc5anwxSe3q//kOha3vQ6PK+TN+le5VHm1cpa02unOWrn8cngZ2dQq60iezFp0OVIaKd9XPh69YgYCAAAUq0iGAQEoCWK8aJWHQSfWi6fhBKsiDSmFFPI/+9n9KHp3e3nUvJ/76t/kdfe+f7xXPJy+WrBYG1xcHNXuvuVpeylbbZ/6a79/1LtuPrgz2p96",
			"lL54dP36p0efzkcVojW/LVnCnb7oXe5I9I4O686Jg75xWYfX6ZFN3MKWpQ9ZmteveXsnyUXCxJWThVFeyAkHlr5lPJiSdj9C+ghiyhEnjSlIApplJACn3JpEeN9TeCG4BgYSyaIrFVd2I/nxVTNxsd9bETtQGCmPbPIHlvXoX7E/6/Yz+mIl5C/ZWFc5je8vE16tllpH/hV7G9lfKExDt7y56OVo6yJj1ZshsL58xqLG28ta",
			"yrzk2f7a7ods6szfZj1YDCaCNW7fuOyvh0IAvtzCBgNGAsDc60IAAhYA2N7j5VW89fz+F/Dc0Vm0fhuVUpZCotn/yeLyfX2vw5P/q/7D6ReHvBM96N9b31Zayy2ffUjxgSuFh5cFS7swQay1J7xxs/mt0QO3l5Kv3x7Hf3//yPVHIj2/8eLR5XV/fKSbP1+vNoerJgqkPZM4oeo+yXOylei8zgtCRdKvyXYOS/+ZlEWbOUuE",
			"foGucGJM+6aURQ4RqEgi5FPGxzKyqi6NC5RLk5xwEi9n3RDzuTd3xEuXrbhW//OJIlS3dLLiVebHv7xyweTNG/Ve379r6zZePPkmvixv35Vy8duvMO+X+2x9ZaPc+tdbfNFIz9v51//X7iltKtGfxTzagkfJFLysk3DfKSgs/9xQbjU7HDIHLCv5FR3xDQfe3KIag8AAwDrsQoIBAADbkwiF9Z5XoTwAjSJFppTSlKWkpv//",
			"F6knw5Oi7IC3pebBYUPrnx+eTp+mBu77e6v+Po28zd+nrq46VOq8rS0p3V/zXg+7Y/XE/PuPZ99d8f822W4ajQP9+fz1ckDkRY6JsNFJN3dPr2MRk0M3EuS7GSF1V87d0FISvdgxnnT6aMl9d32VilZfPQ/Xh3e8vkqkn2mlKyJ/TKnFQq2y+O2WEZPwzYRH3OGJ+CgpY60DSczNVXbNJk2oYFB0w7/s5znNrYzf/27mZnSW",
			"aqNu0Zbn9SZut131Lf99jPkZyVZ8O3slc/XW4v9VZ922d29rl9xUKvpbeXM37r+rD2d03iq3q02Tm9uUrWQntkP6bbl0Q8uFqEJktVipj4ozFQ7e7MKeAUgAWINXAGAAAwCzl6biRE3HF8eQUkppSIlOkv+zvVg6eLrB3fXk/uvi8ONk131ZXo6vfkerU+szVztef2bk5tKTV19uLn7qUfLqF0tePIzNF7G+deLt8N1F+n32",
			"y/Mnv+rj/NE1zxLL4sYdL0pGJG2GtouURpIQ6ITPRGS9gZSDKpmuuoqiOtEnvXKcWCklwX1yyTxLq66I9KVW7nNOSkpf9Nwn3b+LJtKW5l2YmrJPpD/h6pxnyTi1s8hdY/hQlnLgHDVfpAzB1WjzsmRuXfSpedV/Oir5/Ju/4nhLnF21aEv2YvjC1846mlVBDac9S2OxXf6SXfU8KXd1dS/We/xVavPreiNxzjIb2YvtOXmZ",
			"hmYec/4YVs/XwfS6esP+Tu/L9oq+3Do8dcMnmxUOfrwCAgLSAsDcnBIOABagAbw096wpHeq3uqTnvhypcuSCLaVGpZSozP6/jhbL7++Nr9fdyW3hfCZrbf36Y0Wvv1fj22cftlq7WtqrtR8ONg47d6//B+0vHr96afiyv390feIPj64/0tte3BzO97MevT/cn599vG49xCN/NN+9U+XpXn+OBJ/o56Khz7mNpCEkyrdRTu9b",
			"pXJt45+ZLT8diCVS0nb0OrgHWQzR95mIEF9uxiTlspR0DMqXdAuTMpFMyLoIsy6IN2HrJwelbQYn9vM62mhhPx/iRmtzhc/ul4SXIVP0lj9nPs1eUdqrfVb+Ai5/XX75Khoryv26ugJvw3kjV56zLFlrkXOFmOtvL1LkDZg3a8nk1weTKY9l8oPNcqj4Zwdlnp1Wc1XJMv674lYCnpyClEKQIQMMwyhEMYABgMFxDMmjCKlI",
			"IZL/H8ezJxfP+Y2X29/w7gfpcKvfnfj9H74/cTxb4cv1l304vC9+uLn988Z3Dz/+35z5s3dN+vGjefL20fj0q5e2xXW+fpI2P8NzdLyPsmTykP4o8faa6aJU606G/s8rYU4ykrNb8EMSsXAXrbxGuf6HJNLNTie93o9lrKBXPl7fnZwTyv3mlFiO5PMSoRtN81nBbSsbjugnXcFEb2f+o+9T79VhlS2wuzaJd3/U721/rDR6",
			"ZdZaVeNEn+T/UqXsk7ReDD72Kkt9WZ/jfZ23r7vRoofw20PzihVxhSVPGi0/sryYKejxMKTtYJcrj/qMNltYSTJW8qZL02Jte0ckZxd8U8dgvjd9GN1bA57MAgICAADT8AlKAGABYPAW3ri8fukMvN4cXzkuXs+Lk9WQqFVIgcr//1fv8jr4npq672imYHp/vd29nb8Gyni83pxm/2550ftYetfvtvFvRj5qfHvJ2lqyPhbZ",
			"i9zl9/jle/ub8/vmbs+uStfv0nTp38slJLz6rX1AkiT34yOsZuGSibOyoKTl4f7sfFbaCyWXU5IQ4lNBJXWf0vJEJ8EP6Mla9YkvW7RDVObcSVS5DOT8l9YG+p1mS5H+IFUe4k7OkHlAIqGVP/plLVfRefF+ayww91cov1qFz1ekeJ4XfbHaqLjH/E6rvzCufjBCCurXqfL1im3xP3kmZo0wUzY/w2Y92n48YsrGsiU+lcv8",
			"O5//L+V/1cIqpdIyXxT7anVvn01UxZIcnszCDIJKgISBZBT2GMAAwOxlP/CGt0rluKMIUkgpBVqss8l/rvfO4fvMR77RPwyE8cvh3R57sc/bX4Pbh87fxQOdzZPOgDuTDh5NGP/jheH+qY+HH3zz6eLy9L8cZn+yvn75/6L11Ruil3a6/Usc9RPHWhc+Ccclk7As1h+IHNKLL+93VdLXR7wFn473iaxnsxC5K1Gvlx5XOvLp",
			"Z97I4vK8RfrvClbMPo8s/wvr0fC7lq0s7XXwQxJ3+PJale3ovVzV9j+Kfn376t7KBS+tJPWvEjr79/n18myGqk89o6zt7+TPFK+Ho4bk3fvbzdXF+8aivt34LTIi+PNvzDr4trdXPbNce1nZVb7qTPWcyRBVUzsNfGqy1aO+VgMT0UgeNWLux9IZHW4+zEIAAwYgwJXjFJQYwALA7MVnzzgdGQ7Bc2ouMKSUUipSouzZ7P86",
			"P1/W4YvCy4fzot5feHhd7wT1pX2f6vG351C5r9Vh8pSfOE+eq77U+s+jR3+6H2wdHkXGz3ERf/P7/XWTBz+8mlLyRIlJybLy+L5eyZJx8uWKICmzbhjhjka3HOn2pRwJup8cnjJp7liXchYHO1Pe0evm2HcFnc4CllBJHCFdEfAhuxf8o41PgawmsyQh7iJu9InNOIkbSSI7ESG5vBMmZ82sMXgVZO+lEm/GjfL/2tvtYvI9",
			"afxmf6uwWYWvDf2VYa8x1iyhLlsf819YOhC7sKoVveylzYSFuWlBcr5/Q2b9vT3IjDb2tzyImVtfDl2eYimTpL5Lg1q9qZX9meL5ldWZvyyenEIGg8SiAVCMghoDJACYvUweGRCXI3muzxZcsKUhpZRSSPJ/8osgoOAp4XLg/28yKad2flrvORtkZshsnd5DUvudtfcH/178P11v5nlJOr/vrrHH+98x/VrX09819neGkfzo",
			"ELE/v3S9muqLdm68ulx+aZloSw6jREsg4SlEb+J1WlbSRkboS1yO4mDHrOMckyhftrT+SBMSW6lYXvoai62bWEc6ZMnQDbdpLceiNORQl4Z0AKnRW5Rzfti8jEWdqcQPYaX9IbJNmp1Z+9cmproQl71RHrPnzU7l915SqU9rZt7mT9nqSm3paP+ndXSM+tz+M5w+9X47Nry3HCI+mbdVcOvq+Gj3NmKpLvsjpGy5Vzv1R6aM",
			"F0yy+p9wamKA8SabHDITFdq6CjkFXtwiMIYmJEgYsQajCIahCQMSMHsLKg3+oupTD+/r5OVIBQVoGgeVEpUSFWLy7N+ku4dHJ2zmDoKxuvm+w9ilIyvTw/H1/5ceC9he73/tzx3G39h915tEcFBOtW9XHhcF6Xu79c3DT4fG7FEczj55OtvRsy90Y7i5zmzjNkr9Or/s+0RBOCc9eUKOpF4bdwhZRIY+EoRkclu6aKlkkn5O",
			"h0kni/tCV5YfK2WPjI9WlLMzX2rh3D8vhB4zlwkJJqhK8wWU7G1L3g0+Rd9e/dLBW/wwljRVqt8qkouukWs7u2ANwzBHVXV/7llKLJYZSv664r9pyIyBdBS+VxkuY3/JK+ZQijMulIoojLTsBPVFXmK4HHbuG51cvy19rZ/i0QeWSDlkJSoLXszCAAEGELGG3xQCGEACwOQ5P303ddfJcaSUhpTo5P+fuv9pjK2v9HoNzc3v",
			"9qBvffz0a4sf/u6/XJyn4d//9psfctqm4/8w9of4r73od/Pr/cs62sPLXjcxkk1j9XpFhM7fhdiaf6uHl318uDBrnYSoPXEgaZzYffi4q0nEkJQsS/J56MNdGtGcdUT40uRBEt6SCE8nkQzueHv/IQfpD7BYlJUpg67YgxmqRv/5RAiDkufzV846ioJNXbxn3vfNztTE2KOeotGYfkJn/n1y/0ZVL4HZ3z5v9Jl0bjMzF/cS",
			"q8z9mJd13OiZK7+7fs9f1zzLsLjflcKXs5TtTOSf5SdV3qrT3nbqwuJon5LlO67GaJPk6WQ1f5KL7JlKVLAGTz8ezCIBBDAAwC8KYggGgwYwuF5RvOGtyIMSrLz8UkGFQNFP/ufe47psnz8d5F9+vI0eljXTGFsafr7SCScXo3Md9IGHs7te/edf/ZfzV99/cfHNX+a+fLf53cd3fTJ/8d0++jC21r34Nqbjwq23cZNzAutu",
			"SpNyVgin3H5uZwK6Js07xR8ur7vpXiOsCue8RZKkVmLchOtML6JDrOvc1UU+49VTXXokfo/661qxeykNch/MZbmCpLyZDZ0ss7JTGthcD6I70XL2EbviWOX0lPGdLszOjo0++3Txy99nWzN72ZhtWd5L6f5fJEi+JeNqy5EQy+TMUonQHfpYjytvV/eXwR/5L2J/jWxW+i9jUjmtivxzScZW3rUXgkkEc3XOmEKYt1SSFDZz",
			"mkPCx/ypBcsEPuwiAAakBIAdjEIUg5IAYPaNmR1riNZ+13K2B5Q4Pe/iU7xgS0UKKSQqdUb+H49S15K9v3Y37TsZa/N7pdEX41v2gur7pPce3h2+dkczk+VQ79v14v66M/vNxc3fn6wbcejWj4l03esxz+ijj//Xpr2++qbMy0kbqLlnS/bc3R+f9ncjFRR5SSd9hOBDKUT4+Gh3cpZdIe4kHEQXWY8OXSwkCUoS05+NsicC",
			"2+l+hJ1P3UL3YTgQCGXhJyYitZMk2n43JFX5TOUq27dXminkLa6FPONEttNmYV6cYkx2dbW3ZIbKfzH953Q9L99915WrpkJbmEzU9nfGeY9FK9+nZijXzdhYVH9itKXkqgwu5Eo763vhy15krhJR3PsFZmYrFb7cApqCwADAvHviAYUSFjRg9hyKqe+F15NnsRFqBS/4pVRQKaXgOSOE/T8dVZPFD9fRlb/XbNd6e/vA3197",
			"v/mi83qh14fDsaOnw4ujq74lXl++uPQVV+a+e/CfuL0ZvcE/effB+fmv/Wn6YfrX/P2XZli/Mwzz4eZJRNDe9k9kPSdLLu0QY4mIr9SRnY5alPUlaPSS7pCXRvhMBGLZhNOzzOF9zkQJI1Smc5mRni4hxJIaASXrsNM75MiBoBPPZqVwvpcxcjYunwMDp9WMyfzPVeqsy4u/3sqe+ArU71b1LqJuEW7P1/f96qcoMpHyGdGj",
			"FuLmrTU5DEsNW3672pSonufQul30D0jBe94q1rhyPBWMzfJ/XGiX0351/tp2dhAHsbXcKhnjWSYX7/8P3szCBgMAAPymIICANQAwuaAxPE4X2IqUhpTyP8vY77R8d/TbGz8/KhdH/34xs7h7HG83Z67io6DucvD7//LT/bNXb//efPvF37z67w/3n79MRufvfx9PjX9/XRxtHW362MMYz6Tx+Xbz/QqOOPRQLYdPdxjPpk2a",
			"/EnFV5dlOaHO5UQnceIckkl6I+gqc/74acKD0i/oQSL3pqwbluiuI4ekX56gO1HGkVSdPXMEow1QNokgUtL3vVmP5aOTf0AkVtjbe7VZPcPjqfq7uUj0qJ5XW1flZT618lZ8+rLuU3q3Y/PT+8yVC7nX0zO9+rzXrQv+yFhDBpNGZXKDJevfmdnU3ZlNi/Ey/q2Z32RTIwyFUNrVSezcwmy1Z1024b6jNcNE8C7XOwX+yyIB",
			"BbAAMPemEACABSgAjylvg7djNaSUqJSoYM9O/sr3z0NnpvmGXs+Kji7e7nz9g+zv475vSD609Y9+M+L46JvfjTjv4Lmbox8/3h8Gfzl7+v1n53/NSS8WktHZhf153IxWXZ71LXF+zlXdCX3dYxVPX5Xne9b0LV5PIo/E5DRyjZK64VLs5LZNrU9Hi66o+7v6Ru4b+oAhy6Svt+OX5spld0R4o1Faj5c40n8GO0CkkzrT6WSB",
			"+JFGPMdHvonYybCuHnW1XKyrtJE5PkvyfjKWdbS5v6KvKadf0bus/Kp86iXOjkVq1iKF1UR3RvNLiL3Ol6ta3KuKyu653fbyIILf5WVG1uiytWHdFOWPPSX/6tDon0/4iy7+XWzhYi7rdtsxfsIUV1HSDp68ghRDQwLAUJzCEEIYw0ADs5eXwp8wb8FVFRWuuBhSKgoq6aT8k38vcGTpdZwwvX19fc32Pcm1GWd3H93o5fL6",
			"3lT+0esrk6Wf/17zAF9H88718+/v/tHP8er/HD3++OXfLq8/6l9y+0v7s1l+8WhcTlO4d7k0uSnZYd2c8jkjkZK2wJI/uqThBCt5vn958C79w7pv10ob2iyYbl//rYUbHmmepGacV46FLjkhQVnW6f2m0wNGSRwRIqA7gZxE9jdDhrJA98jLQVAScUwpovAdpXP9yZbf1r6x8idWlP23Pru4MJXtsW9f/d5r7SXrTs7N7ixO",
			"jd9qfP6h4TBF0oCq8Lsw+lmVwk1p1Hyuy5ld1k/RgnPRWtgqFWRu9IpvcJVYkuK12Qpayfi0eCW+CR6sQgABAAD0ojhMQYUFBUSTp2PTkE6XiwJMQ0ohDSnE5P+bjy7ChPn3ZE0/Os09Tf8vlkanycv60Z5uh+ejeLm65a6Hl1d3+uDJj5//pzph9h/vn/r8xZ1nn2R5+iZupev1ZbF9Om7zaATNuWsNm0PTP1FJwpel3ieX",
			"/cmy9GU/egLomAL6S54FrKNmTl8v3ajkTL802nr/1uE9az3Ki09SvyNSQ9OKhB03ASd8pQzlHwI0OPEfGR/bMraSQEQQjZ7y6v0fMxarG/sz+UvzZDXOPwjOwFCUdKnz0r7FoqMypNmZBa+0PZJ3sfr569ucX2r6q5CxyK83L6/6U/LqU3GUiQv1M0spkOweTedcLMnS1F+x9lvsUSNlDeXim8eS74RlAz7MQhSAAgCwzKKe",
			"gkWiAKwud4D65Sm+8yp2jVVKaRVSov//3L79bfaP3SpVRe3rt9etooUvv2684OnhxaTX7X2v/tcdT/lpO7X+MPGHN/v48hd/77fH2V7Z27NnLxrTZhf3xf7G7duxhT687C90cnB35JKpZFbliJ3c9ydB5NE/JxIlJyKXS+n9sbJnyuu6Y9O+rWrYiPiM9Ccpx4TLYRa/PSiUI36BOYDQkbSBP9h4KRvJXjnaeSJD2UqQUdN6",
			"ypAqg9/xM9bNOs1ueojFX3ltf34VfY2PSmOWT/3t7zHO0ldkp13e9k1umEkpxb7Fh9uPbWnBv3pluWKTtSNF4XxVFY3ebGP2lp7EtMNPfL/6xKtbp4GVlC6fxCcLPrwCgAIYAJiTVVhjAAMAk1czhUVQANf1Kt4DbEVKKSUq0eT//6YnU53f70mnNb/HsPb/NOg3a/r8973qlHqR1y731r89eNNulyc4cww4fvbqy/HK7sc3",
			"5z986EWnk+9vZ0+6P+/FYVP45Pv6dAmJ8jmJbgK38US+45WLy4uAMdIFiVAnObkkNf6l9L7efVaOCKLpT+JDGNomx51Kdg5Opk/50KM0R1aW+yB5fYHvGxqN1/rPn4hImDaIUbZzIxKzsL006fAizNzq5dfidmS76HtmMzHTQ+747P6I5oq2ZpYL7usKuSjg/7e/Q3HFjDb6X128j2e8+ZJi3z8X8b3nl6WWVwj65f+OjDnf",
			"zNoZozWsrgOjS1cKQaM3gnEy42J+izUvI5/qtzZFfryCAoNbAxQwJaewBgCgAOApnJqzOfR4vALF+5pSohKVKIqe/P/PPz9ZcFX2P7Yu9X5bf9cWfuvz2/vt98Df60nh2zLvVhd++edL6cu/ePW/x29v/+v6ixd/0uvh/fTsq3e9jOem3l73/WWmj9c3lzavs/nnNcdn+PLJoY5Yh+jFuIuIRmk3BCk4dy4fRKjPTJkm5YV+",
			"/hzRod2xhI58Xy9S/e+N/vKlIuckHc7eEvQfW0yoxDQlBCWVaoAQa7AGm0K0S0i3s65JjJ7b3sQ/FJZz1iHdi8/F9uL1RvP5l7dm52b64GfKactfV7cw6O/l1v7LZKLLWP51l57F/NjfiVaIT3JpunJhNfI1+Vte65vD3tpNZZL7zLPOWW4XqiyFiEfntGrI8odGA368AgIDwoAAzMEogmIACwCTR+nXFHgpi50oegO2lFJK",
			"1EDlP/u9O4p0rpSu+qrvYfn1srzvLX+vD3T/PjrqeC32opXihsMq+qKNRuvtyfvZd+/eOPa7p540+c3FU5zhR505/cnD4WF/59Dk4dBtr+i1P81N+slx3uiFiFXP/X3ODk7WuZdWWfPiiM7HDvKO5vvzXZnvm3xkkZJU87874r6TntM54jL6ZH2x+jP+u6znD7o8/zjQZl3kTpIQcEnN/rgpOfgEySRyJ5Rczj05l4xiftHu",
			"1YK/UBWxiwtP4Z/F6rc+v+yijHVTfPOo/++bW/wVSbXe9raty+Wh25nRZsbmuenXap02P5eEgPKQ/1GdyY83kVWtkOz/8CTF533MJX/4r+1dLPdxvd4uysnuwiAfHrwiAYVQAyIW1uAURxkoFgxgclE9+B1D8khUQaUQ7P8/eumfyFmZsP9q7/a2r1f//pGnn3/2D9kPvfj5jf1QeH/FO3548jzX7KLDkqf/UJkY/+76hOP+",
			"xu0rs2E8fVduDuMjt4+472uf/b2G5I9ejtJkkqS3xClM4q7tNqFektpgLSa6oP+yP08MJVvJ/6z/5K7jG3n4cumRyP+3R5BI1hg9vpxxECXlyJDHPSuNHMu5bJ6S54DwKY8sOgBiEsWaofeobzdudu4nE79VZMn83+wtLd4FTetM1fzhF/+mF9+WdflrMWUoW6kEy1iXRgt/PwuEzUycqeQyXVVO8uQvdQM3bc0zcbPfzvXf",
			"Rsx+xdVSCTdavuKkbmsqVdxmOK19mAjezGKeAkgAWIdVEEBwDIjA5Pjuwzs59HW7rb0iNUhsKaUhDSn+/6d+hR7uRAXCm8Kgi989hSoHvi7udsub/6NHD1994LXxh9ltj9/87N4XX/Dq9I8nvHtgeh93/fPJE79+xqXNxYeirF3v8GvtXdC0n5qX05PpL5d2ol5sjwTSk8ib7ss1nPTc527EfVlycjpIyt+VEoWWXHbZWZI1",
			"515EJH7ooa8DNTTeIo3Ll/LkPiWnM53jJC8BKlSipEj5kK44rxyXvVxhdi73Xfh8Ff0aLYyr+7qxMe/P8pRy+5Xl+qE9V1cYZak2aabeWivcXuGm8aW9+iuS+qWWJZs405ZM+Ip9DVeVM0uFWqkQbP1XutqZxVJhca6svbVKBaVusKpoIQ36Lzj5hFNelp0LFQB+vAKCAlgAmIdXEAAAAADPw/9fRR588CqyGoqUUsp/xv7/",
			"L6dUv+tc+Ep7V4Hn+vjSbedh4ELhx6sGlUnmX51KX7x/6e6FP78dW/2J/vpDs4XvPr84f9TZPebn6w+/5NENcc66OU3SX4WVVlCCkLemi0S33LlT/s69j7ITx1Cef4Sk0nK1nRG7Q74W/dVfUp7T7nRLu7lLSWdO3DrCyUqW3NKnpxvkUycfc/Q9LiMZGiTJ4CpY6I2Q+5m/qVjukXrfmyj/6hP1i+XNkhnrjEb7hqNHG1Uk",
			"lVWlKuarkyovROXZEfuhvPy9dKhULlabr6YUG6cdbuwKW/KvHCv5JIyZ8VYpruzprC+N/U+Tq/5VqqT4a2PNHxViZWIXcbNjyU7ZsFVQ/cySD09nZ1MAAMD+AQAAAAAARQofqQUAAAAyamr4QP8n/yX/Kf8q/zD/LP8j/yj/N/8v/yn/IP8u/yv/Gf8y/yf/KP8f/yv/N/80/z7/Hf83/yT/I/8i/yr/J/8n/y2+vMIOA0IA",
			"wNTcopJCIGkAVo/i+0LtvfzFEp45AzaqSC2lFPL/r07/TusnifWfdzPYqV4Wz//J+8DejH8KHob7Q9j+dQvKh+fa0ctL0fv2PJPzoQ99uV6/2v/9+7C/NM7+fGl4vupX815sRjeHV9XUL06eF+v9rXXH9rgX+0seMpymaV+7+k4fOagcXl9Q0s2ylJh77eNVcnkdTfL2vanW4IgO7NJskMh2h7gnqoEZyssAQTm9BwErDV6A",
			"ySySuUsSAiSLKGfBXzwUTZTVZ3xz/v/bebsibyd77dsf+t/GOr/i/1v5lhaNVSLTi3P9reN79FSuy2X35l6Nz3X2Sb9YzLyVeN/u+X3D82qWv9Hw4XyhZgwuk+esTWv2bXVBChEvL7olUwIenAIAABgAmI5bQDIACQCz98WxeuQL5Mtj71nx4kihpZQoqvyTf3L1d0v3sV404WFt+D5ZfpP3e/6Kt+lcrQ8HlpYaClu62txu",
			"T9qH5+uMIu31+Onni668/v30vPFQnyxsMxejn3UT0U+HQ1fP41w3gjbprltULu30tYEbIVF3yMKx3deL6dZAE/o6RL3v51hIK8SLE+Fe9nqXSqm8sp6ZCLO+Pn17ENeEfoPDHnir2cccSkZWqbqMoDvlg96XBeuF1ruQJKqF5Wdrq84SRkZNZtqbxD9quFR+69yv6ulf/N63ix/H6qb7DGrimzK/xf/fRC3dZaIls37lPKSw",
			"PCmoujxRH/f7/85C5J9rYwnr7Cs+ZSj9OWabIG/LX4cL4Ry62ZQEXrzCGgMAAHNxCwIIYABg9ajykMJ5j/AANVtIKaUUUvz/WR4utd4N/4963emfi6f0v2TpP7rpc1/+JX3+pr9+4MmfXHJn9vbvcXL5RjdPH//vP/z5w79fPOoXhydxZ77/e9yJ2OLQ2WbWgahft8lncw0nqqjv39OvOXLnVSekuyo9KR7KnVJT2Tk+9q9G",
			"k5IRXPIvXzKRNpo++fSWdDIHUSoirXvh6UtKElLl82aglwTi0vxxw9mUzgydUJKQE0TJM7mUGPflktKlop5ZWX6bTWT3/W4PvyT8ZX77zfMyamvMN8qa77reKxgT28TNH9Mo2f8b7KyxwUseN1d3/WuLnexwca0lJ6/80WqfnW9Xl2t9Fs1OkOVFL64wmMqjpb6Zma8fn/DeRwH+qwIAAkgAWI9ZQFLAGNCA2VvXoVj8HV7i",
			"/Hk67AFWRUpFSilFlvwne7xtX4Zltna/fqe1Ay//e4LPrWH7a+99V133B9Vrd2X5i9/JGj8fV11c+Y+Msvv58DCczZ6edehRUh61h7/cER0XS4aLl1TysLfO256Rzx/aeCj+cizp8yhFN/FS4soZ++6ntE2ZxEgQs35A+UxeQiSRnNIs+2vIgktDurJPKQMkxzqccj75P0O6tgmlq6BiEZoIkR0gyZQ/3+CTq46foqTI/jO+",
			"6kb8czNbQ1G+EVN5qV/OLcrX0UxERIfHppclo6Ky8+KmiIwVDbyNFv33FurM28xb3N9q8sJSX4p8r+t3wnpjZtGzt+tuRL1c4tyg4pPPTLUli4bTMaT9cjhd2VnenJIaAAAAJMOwpIBQAFg9nfBXeJjX/ThNxVBMKYRAn/w/ONBbu9KeIu0m9nUy5Kq+nm9uv90X1L786q/c0Yf/5Jf/sr9auczx8L7N8Z3ZcPbd/k96eOqu",
			"l+5y+819tfmlzau+/vrLNQftr2muv0ueSbTOMmKypnmSeKERn9f0n1yUI5FMyv3RNbofdTvSvhbryA+fjfvPkMijKuFeJfGVKk3yL2LqGPcs+fRDJt6r0GUB0QUJ8XWlytKb3MXx4O05caBbEiqIL1rMZKO++dt//HORmYwXqVl/zRuNornSjbro0avmvYoeOtPfbl1nh9JIfmXp0u+K6a4aM1K8fiL5I+v7F2X9ZulntEIh",
			"I3Z+9d+yj81kia3PXbSs6mOFInzLi7Gu+NziL0vZdKqOigI+nAIQQAcA4FgFGAa3FpSCIJ4dl6Zw2CziWKVsSFSK7OTrT0gynPHrd8PZ2t1H0H7/lPzliw9evr61lfx8e3n26n/5+/767/H6hF3dDr3Xq3/36KvtuRfqy5h08R+d/cbo/fO4HTU3HYvY02p0w7rxcRwk7dxF0X483whLv1wT7S5rMpbuZ5k0fV8OnP1rlTuw",
			"MSRl1Hn4p7KkJfqmTWX1n24G+ixJgoDJnWzGQuikk5Ih54GFlIQhQWMv5E/ypeVzZJdqxcuhLo/s9rw9TOTrKJMesyRjLURmRzMub0yLrrq8sGAs+fG+yCd2lgaG7/q8VZVWxRbjRvLeCsK40VdiktWs63PG9OfP55vzRxdfgVBV/yLC4w2fpczbh0FYza/a+Iz5eZm3zr2zB76cYg4AAAD8qggAASwATF50+m/WRee9h7w4",
			"VklJRQsh5Sz7f7wHzQNf/34v2n50rtIDVU0Xr+tdl4ebfmhtN3459fLT7djfH07r8CezL14M38/27vmjuN1IHh7evu1f5unRi8d4cSDSdPpO7k+S7//kJDfZZZHacuRUMtlC08eh3hvWFVvfThLffeF0jJtSn7yoQ/lOhWwC+M4jDZSpWTeQQPRsHPeM9Cj105dffkkuyTssjFI+LELA6JTEL+Nol6VOvqOis764UZFfVtNx",
			"yGpk62r5yQuDeXtjrwSyO8TcrmR9r4xWHtTvbm9mbdQSs4w3u50XefnIbvTyjLfzfZ5Pfw0gohWlPN4ka37lUxaJ29kzz0vYe4tLBBl0nCSbMS8HfqyCDINjSEAQ025KARjAgoCZ2Xu+ntJQgKbIMaSUUpQS/f9nP+9X0da7djlefiu/iurTX9/b/D1F62ut1fpP/fXocb/+L6MvPv743nN2pH0x9vD7px///9/ZPbv9j3j6",
			"Yv/o8/brMzk/hzQ/xn6dEoHympQISVch0SfHQv7yPLTIJSeHpcRgZuckVj6Ro8S7pJPusm4SPUtSixEpS/RF5FFyNm//q6LXq+GllTdZCPDpWsadI7/jpHtccnJedtwDhRSRdOng1ez5u2eqd7XB+nvG/7P5m8LQL9+YX9WyJFQyRUvSWNk/Kkfml/2svadeLFXV2zE/ddEVCdbNdl5+yw1/JBJnJ5Nma+u4iFAvg8TKkuel",
			"sMifWgdrV9KQ6+F6sfdLLlLhAR6cAgAAAAAErwDAABYAVq+/kcVSh1Ao8Ra41Kg4FVgNRUoppZD//8uqvGh93epn9dLf4TXrRWZvpMWRi9rbk77Nr7Gz0J753S7v7JO93v7g4VYl8y+d/Rr2w/Xu+zRuH0Z7PaK06s9Hq19Zr/0qqeZfhoeY8t2PMj6ljXcWqU5vNUkOObx+7aurV9JNabnSFm+SEkrSXlKQflba9ylEMLVa",
			"78dZX3j32X/IPfPLcl+OmkzXvJ8XsgDKc5zNutgfUcaMrt44SUeHk2tK43TmBEsmbyhbGPqdP5L+/y5lYj9x9r+/otrS+TvPFaLncktfW+qtZ95q/UnfY5bxedurWCVXskSHJYtjOZeN71mV0Ra16vc4b++fZbAVoxSGwmg+JVv4K0ojFOUbMm70lAtJyaz+FiOpygh+vMICA0YCwDqsAhQAAAB4x/MiuYK6rrxq8OIFTCml",
			"QIVE5eT/OSjvfft+dXqEgpNQdPieaSxQFfs4L1oeHPRSYjn2dnnvdnl31txZP+R+/jBQW3j08LCp0tfT3kOx/vJ4vIpnq+uX13hdTYIcff3ppvSlIkZKfwlNx11KnkS8RKdc3t06j/qbS6b3pTnh61py6nf52VLqTGQ7b1KqL8Sljokvd4Kkfu4zeOsDIc/6uik5Z7+sdsU6ASspvRF9y7E7ET7ypaFuSXxU9iN7lpp18FnX",
			"z0x79eM6n8y6zc39G+6NNzva4mDJeBPdZmmsrlQbGshq/JSzxlaj23Nx08ptDbaDi6Jq9SzJvW9VTUtGwtfGzg7+BiwX/au5tu7tN4u79F/i5vqvmCqm9KFkAD6sQgADGAAYkllYYkAAAJMHNxzZvXheTs6TrQhpKFJK+U/+F3u1i7vg4+BiI4Lp18ZhuebX4c9rOr98aGI/HP1t9IZ/36/05Kfec/G13z08ubjr7vQpr/99",
			"Fmbn8aPG2J3Yiui8n0Qcerzm9fNP0qQ8gHPkbrvmVI5EQj5IOstkN51N37AceiS9pPv0uBGHRuV30zuYnBiW5dvp3Wf6FkjqNZ+u5Cff4yWPBAmI5X6bI9YtGTHq0J3R6ViQhfDTKzVmKSfo8G8mrmpplS82O397sjqv5z+m2LKJuJfR3L4lm4n97py1jtrn39Y4Ta5c9FJVfSFy5dIVUmbMrMy3s01h41JL0uyX7c+nOCzd",
			"TyFla9NMU5c+/4qDS/nmfiQ8vH1lvRgtq4wHHvxCAANGAAXsYheEFDoAwPWEy3Y+7+HYUkopSvTs2f86Plqs/Ub+6rfn/0czf2vfvLVp3//r7umjz8+JTT9+cmZfPby+eHb3XZ750sN6t/DjK9bTf+a78/d19L6Yv82JO7H2aGGd7ofO3p43/64NkW4WSX8c50nHn1Nm7uRkrZTOjFMlgbtow8IkJnKTEz+4N5heVP3R797k",
			"bphJ4TtUzCcZhr1X6fUol3xwZFkkXZJ4GyPSF8kvMRsy62xvcPEj7lf9aPf/n5XCrK6EXk3EtLR/PXYYbXx10uFnvve58n7afNYDE9xQem47evSYme8LWEP2z6LpTUL1YDK7zZZlKqRxo6eIs/J2eJVQdvevYs7tx+W+1i4XyPudhMXMtwN+7AKYQWFAwojbvBIeA0gAWL0KCnUUoXGW4W0hS29NgQK2NCVqCCnQbPb/bfg0",
			"56LZH93ju+/s7vZ8T7aSMLWZ7z3M5C5/l4+0evsSDl+MfPa7X9R817q3L7b93cfNSXC6aMdc0a3DF5dGcS/iyefh59XzvvhSspQlGSRpeyuZYtf9iUioJknStzcpQvvQyynRk5WMT8lZCFVKkr5+pc/8vUpGmss/TZsEkUieMq4jsEUYFf8XpG9PYmUAxKaE+8Rk+27+knHhN5TLd3NHLO7fTE7Hext9mqH3/cKrKlmqq5J7",
			"2QxXOw2XF13WR06NLq1yZhLNK05l655FUq3idxEz51uSGF/IJu2pPy8+OdkKfnchtq7R/NhlPtRSvQu28dXvZR6xJIlk48v+j+8A3vxihgIAAHPxCgsMAABMnkpR6JpjSimllEJKkv3/9OXrbl1+/D+/f48fFvRe/saHr3j28Z8v6kb6P69+cOLixX/y5a8c/erwMH7+l5vRP376/SeX7vxoPtbz6z373/f+O7zqIfNxn+Mv",
			"r/Rfj8OlcUGzcZJJ0pDLcS3pyGSJ3Je75dd7J5eTI+5vWCXaiNeXjCHJYby5Ekvyfb0rvUWOqAxCHJ1I1338Xv1YYo+lp5QzeD6GLXMnhKElSTgvOZEpXX9MX5zIhHerpRz0VzEVt8uLL+zHM27GzpA/+uDiI2pvfhU945Y8m1KBm+9PDFsjuj+0UHk0d28v5ifarmWHXyq1JY5ntHEyWmSwpBRVFJmprS+xPbwWN1PYqOqs",
			"v1L/CR8Q0tDkymfVaJ7cAoKCxKCAMmtxCjAMCANgYfZC3U3pjcLPU162K0diSxSVkpIy9/8nazdMd6Jxm/g+HDeOOnz37fwiWPC1WjWYqfHl99elL6Yff0+/HtK7mL75382d6cc7PTw62hy+Oo7GZT5Qh81tPblJ/1cbbbxq7UN4o+5USKQnuL/szndG0klEXFZAxPEok/jdZn6kFz2ZXvBk+3pC6UnyZYHN1kMFFO8tC5yw",
			"chKBLqjgNfLOWaIvBEQvTj8uEKLEm/8wY5Ql4390rOTe9+YNzUgkuL0g1urV7qjze7WOPHWVl4VPBC+L5SebJ9mZyKiaT01VYUb6mZLlwd/Insnc9mwm0gVMWP/FItmfXJxfe3bhOmNk55W96IuZegOezKICABgAmIpRQFKABACzy2GlxHWEGhhSKryGlFL+/4O9j5lIrbW3jRWe3O9FOe7X59fqLm8v29HcZGU4v/jrDx/f",
			"xv+d/Gl/8xtfLjnz1JV3v35mj7+q4fCHP/lHZ16T5/rXV4/+z03EJU8Kd4LV6UwTkSQS9RSTuO/isWzWzX2Ee1M0p7+VfmtPSkZ/pXzmUdf8E39vbeTEGvES3Yj4bP5I/S8JIcvzyolXiLKSgsROiG7y97pR0n0OB5yjinEsPk8TC6yE+olucPr7REQkl4JesvLul3z2hoh9Z7alKmbGFY/biL8K1cVXmfbXsEbqS0kHO5Mz",
			"kblQK5W8G7HM76ecrmhrU7LIXnZc7sJmSqNMJhKpivaF+4aYYcj2ASFqkDVCIvMWiz5LbZNOMrWYAn7MwhSDGgMAa3GKCgBgAGD2UpbC4Krh8vpf76KiIqUhTRkVhPz/+x3j7998W4X/8wttV1e+PAz+/8OF+WC8drZUf3qv1pYu1HkbM3pL//vs1ti2SxcTL189Ol76xw99Srw/vV6/FMUzkib/mq9rE8vhUmXfveP1JVZ1",
			"oiHplr0PiaP6LeIPjhGvpI1Jad9A6FMy2LFIdOm0J6SSIuLCmyjNbwKHxO6kA/ExmZQopFSqP9VNuNzIh9sAaDarUEVOz6IXib3fZoxsF4dnHlVNu2mypL6+7P+JvVr6Sjz7k31dW4pY5/Y2FF7ipu/yzO8ZoaS9a//fXMf5OvOXVt+VVCA7+2OJTCuLM4bcQslYdzqEHcn/Gaxz5UxpYJZfxna1wfzad1EgAt7cwpoBUgLA",
			"+gyTTgIoCMD2ernifRbvRlUUXu8i4XwAtpTSkEKikmX//yW9f7H8NPC0Olvy9xuPV7/v1s9ZzOt/Xl6nc7kYeK30fn37fz+83f5tB9k7YT88OeqkpZYX37fHs8TRJs7caPnK/3iV18dGG93s1B1KIgSYdElKBbfwPEt5n4itr5QhkFyHPmue9WsgXnlhmV5/BBeq4ZGPDolQR6QrM6fT29riFu2jZJT87mUWWB2JWUzbcQhJ",
			"lzmzqEaWBJFekAR/xHqrlPe1ez1XLn+5P6uym1k6Y72Kq/K+vJG40f79iJKxs0Wzy8RVTPFy/MuU+Yr6DMZl/rYqcan0TGoRq/tcfQ7EPCuo31iJis7V8AUz+0nZO2YLluidjCubudXacn5evEKYQpAAYF5uUUMBBABsx1OkUJCXLVAppURROfn/twHeuvM/PQzscvd1TT3ovfiTXW9u3utodObYG/zR30b/vP4mn59+JT7y",
			"l0cf/sMX34+NDnH8yq/eW5m+/Hwc6yef7vy836/77drF9ZiHQ36Hr3rly7pt0pJU7peD2q+UimYqhyR/1nl/XxPRifNZHOkKw+/1BUky5U+8159lz2wZcMmfnETTy4kcZZCnSAyvLCBHivQzZ0m+X/CSvHsxHQRJkN0rZcfZM5mMvRD1vC+1FLn5JmvkzMyWb+nnLcoxY31JPhPpMNrs+Au4zKhp2qSni+asNX/RNJrlHl8/",
			"ZH87230UGMiLU6fl87sOFcrau3sSmaUi6an55z4rIuwdvrwCmgIAABSjsIYABgAmr1Mn8jcv5+ApgcqQUpZCSpTNPpuxq/ua+at9FYTum/cvuTu5qAYKBuT+6eYPYot40e3d0ov25ourgx9N/nJaevzDY4tuRk9fiuH6xIk7lx3f375/v2rbbblb7ou+Xie5vhxRmjKrMXNXxHz0l4oyRlgvpcmS+DvRW5LohDx9ynXZmbCk",
			"rSDay4bYX/2llOwhSTAbUu5GO+NTiQiblMoiJNMeJzpnhIHOIv3BmZccXjpCzh7p9N1uts122rzc3/OV3Z8Wh/PVslJv6LOeJv9qv+hJY1XDf9a6sUhh8m02s9vve5miEFlemPX+5YVoImH0wZEzionibCiOmn4KTlbD75Uta2T1tTdOTGXvGq2feaPoonBilsdcpITtAB6sQgACxgLAEJyCDAMYAJhdWBXeonOuq+x+Aaym",
			"YUgpUYlOMvZ/0XtdrMrT99+DpfYqXcez+vDh6aN71Hn6/UtYu5h53Co35CyqaHvO1L8d/1bOf9zcu+vd127++93Hf/jI9/X5/ML80dGjb9PRcYt9SES/pEO5qddJUnqsiH7xniTRi/em1pfLp3Lcy/H/pz+9RpJUL4k6jZLE2CcdaPWlQzK5Lz3QIXkJnXupkcQ2SXn9JmnyKZnon94iUft1Bff/yAeW+/SosAQRSgb2LsX+",
			"1E7WcwzPrJ7RSmPMf1XJmBctu3v1Ym8uO5a/eVWXC4IyjZXrq3eMmLesVl9fc7VdZrOdtyvyL2p4C7XM+M2PfD5hL62Nyr3Ztw5DqyUm4eWi+kyIixDciVr/Lw46Y9LicFwxKgA+vCIYBbAAMCevhMYAEgBWr/ehQNcKNxThftsfkUVDGlIRElVk8uQ/nH/k/74frdyhzufB5P/hY3jUW58MPLBj79ufPP5H3nV2zuv6sPBs",
			"fbv7fu/Vqz9/2Tz+vsnm1b+v06eDV/fJ7uP+sqFkIjrn6KcccatWQvsU0tJlAaoljbxfrChf/tqRTF060efz0elgr6vf3dJIvm76EfjO0fxq65TeIQkYjeDrnPxflVciBlzOPRKRdLqikpOyRDpeXsTSt1qjIRAkDcjmv9/2qLyFQtzSkcGi6Vj1Ht3V1m/y35dm95/iUm7Mrebt/6p9Py+Vyp2dW7i/WCGvyOpTNMnAZuZL",
			"/aVUK4+LjLYq2Zm6Utmtrlp8oeyq6dhn9JpvP/H79jyNmSQjy6UQhrrT+DDKXawGHtwCAAAAAHPwCTAISAMAszc8r+8VzpdD8cmhHodfMQwppZRyxv7/rXGU+73XsH239H+Xbwo/Sh7+7srJuP7xe8TgNcPA1cdbZ//aAfHmtwtvt3I/uPPAeuWT4Y8vvbzYtv33l+Wfz+yO7H3kJTns+30PMVSiQZL0bpd1272r5y8qKq9b",
			"eaafqfQeuQ2Rti+oerwcyVVbfZYebdt509UG56bXXZNGJjoEfdm3alql6Uo0Sy8SIJf1aNAEYkgnL3zSJnnERmXJjmDR7z65/w9fuSzGOyTnyz1AYyFqXFXdrnDPfq1eK/Ejn5VytcRFr6bCd6OPGVPXxlK8KviXdvxmpHjPtu7+mTLUxm2V9vKWvty+N37/J7+Elge7+bvyZzUSPT+Ck86UIhu7kjPlDa1iiDbj8PW5vMrr",
			"0k9UoQF+rAIMAhgAmH5RCGAAAwCTR07hgmNKQxpSCIn+Z7+m7qj6eBiYz0zmp+XP/K+/8/GT/uXpmC+OZy7eMFz9j9w0Tl0y/d634y88+/3sjvmbxstvG6tv41HmkL4YXsvpeeeha6/f8rPhEo+4Sl+3pMMr2yiN5LMskVbTJPhT23fTEx85zme51XdEICShIvFPmq+7ObbccEouC2BCh3BOmZQkEB1tZCokxs/KJwYlR0oj",
			"OR060Q1dXbbsRjYkuM4rL+9V5v2bL1vvPkvajVbTVfmrOOKrSoOh0qzJzSzc8S8wF95+/oWrevOWBmdel3XSzfJCxNYBH/8W1Tfkp8vGrQh/blASDagXCwWJ1U7WdfGVXEyh5NuY0xZXFAUVBt6b4gAGAAwMYPgEGAawALB6on5/sTrsmMKQQggpUTaZPftvpG9+8TJxrX+32f+bfUzvs6/90bZnvvu84+ySB//iVx9aeUje",
			"9r7403/4mjuHF7fPPHWUefHVjyacGR9f8lI8fvFhjl33beZwOH6+svHBfXIvUutfLux0Sd27t3zHl9Z6iMizz89+Y2RVzHzvviSd+b7ETtLOTC+S/pyA+vrVvCylSWqm2pLpTNuBTg5xFt/6pdSBdELmlyi5ELmvFxM6B2wHSzurqEVgTHelzcrL2vY8ptn8nDVv9HqrN9ha1ca+LszY8Gb/X5dZXey/pcd+b7z/rys2lbeS",
			"EfvPRL3atpwbGiy+nh1kQhgp2l+eCHWF7P7/5dJgt3K3IkMUssulpb8XrmzZfpYs6WWRmpexfjIrTQ9evCIZg+mABLCrIgEGkAAwe1+3eNXGq+hIcGwppRQClUL1k//a1dUx21rb46sP69pH/vL11Z8vZw58G1xrfzxn/3W/3f99+ZMNr2/6T9+P+aM//PzUzS/vPh1HnLzr8+febE3vRX85v53G47PP3lyJqHayVsqHyQLp",
			"+qo0JMjxUpWEvgnoTx85ZKlKTNfZB4kyssPUYf0mE9K1ZJHXWK9fjk5SRtmeT6X6coK4M4Mz7rE+kcikTASE9EJ6hAqrP0qrNKgeVfaO92Z+/7jqMPrbIITo3/6qUXMz1Mp27PPLG63KlzF5n6ki3hKyz/z4FmtV1Wo/hnt2mCnZIRIpFEVvu1Ej91xpsFvcsngm5bHCnTebywyGzdW+30zKGHvC8sldjAyerIKCAm4AYD5W",
			"QY0BJACsXsWCLmdwNVdpT4//TeJIIYWBSikn/3/X17/0o6vI68fq91PrC50wv1tz8FTfb8gv3r/3v4ZK/rqsIp3237z7sfPs8CM7Dr10u9mvZ9tevfDeeY1Gl720Dp3HbSP03Yj55kBkKdnpsnTK4nSJZMTpueoF9Ee+3Z8YvbIQz6f7kYTFOrKTSK/yfYfAPSTihDVyWtvXkWXpytEL3bDOyMeBtR8LfLXDWICSoXcbHRKW",
			"QGpBENx7rFy9Cf9LrrY4bCxx2RG7ZFWfwcrIn/fnZpfNIFS96HfAX9qN5nvoxVGl4eJ68JWb4bkYlrDUqT02s7/LN6N7Smdi+hKL8OycmyYjIb+zQyap8Vsym9ibhTBsS32qHR68AgACSABYl1VUUggABcBT48yG1wtPjSIltpRSSiFR+av+7cXwN3JZm3/f3Nh9i0xpNf+6tLdycuv2fcEwgsrTx4HdJuP/u93ppuWVjXfx",
			"zKvG/+R/njz3f+LtW96/OH/8cnPx8r3hw01/qffr0cPrTnzX+vP6jO4ISpTl5PvCyvGfnFhXD7HVwBLLRFUnCdRulYzojnd8NygzeSOIhZWMcDkmefd02bfp60WcsVlZJEojh6RvUZ0RMZKyYZDopvH4/dkVF6P2vTdukL+925nBl9zMLj7jZf6W/JUyXbgRX5x1yB+CpYhUiE+gCe+pmC7CZmvrX0BmaaZ6l0vyRijvghqK",
			"ijcxQ1XlrN98xnXZYEi7wu7qdsO19y10ldxffwF+rAKSAcKCAkzFKaQZqDQAMHudv+J5IU6/7p7yTafXsqWUhpColP//1qt05uXrweLKv9PLM5sZXiz/nxweDa/aL6hqP//zduLg9YW7/52PyNrm2qP7+y5Z2E+/jY8/Pv/zs2nM672IG3cawubllUpy+ernryQQiOgOZ+E+3T779bZgyinhRMSG0BGWoPScRMkl+a1tqBD5",
			"4KR3etGenCslJl+adW/QZWUjv3tB90QiFR+fmIyu18XvCDmJMhsN71PZ0QOnZMyn+mX7vbRglo5b/7LDwryie4muFW1+/R9varYbfbRhM/k+v152U/H/XFX9SNzAVantb18kaioUJ+tXVur5Cr0b9bM0dfotcev48zjX/uv77vJLOWOe2jYUYttRIRBZl86kIAI+vIIUAxgAWI9TWEIAAwCTd7nqIzddL7gtxyqllAoqpfz/",
			"6+dkaaXdeZjdl0/vlwe/7S/ns50VpWh5+9PQ+zg+fXn7b28Xejj716evv114w58Zfop388nrp19eGsaTuFMHs28fRRxuNo3230lKVHdIckt/yXPo9eXP08/0ADkXtPRyyuLYduIqn6jZZfMn5c71D6AHnLJeCQXxnJNc8nBCfoJIg72sWFFClplF8rHLuJdzR9I5AoTXO8nEKhb4GuVjRyhFNeP1W6TIb9fqi/9VltI/OXFv",
			"y1u6LsWto0Om/L9oMX1ZL7ZG17uv0qCHo8bWsfW398zuLMUzV7ddTcZRNXO5tbU62z7P211v/7/U+DgTe+3FLkIlrZzVqMvaufzZTdq2igJejMICAtaAAOLplwUABhAAsL1Vqa7iL3K6DRxTSsOQQssn/799vXGRD65PmsrmxIv3/nsRvhwdqGx6/B3mr3XUuDP8dvvN5dfmRy9+P/7+Iflq8Yt5xdaLv9x195nJ+dHl7pXn",
			"sdpcMezyyi/VZ0Xik6dnJ6ckj4/ERNbrcXLu2HVeTVz1UVfd5P81dX6l85w/oWhKetGcUCZnFglITWeBUn1jRmdOxwheNSG9iaYuPbJf3xURA/nvypccp+WMibLTu5RfjR55XVp+j/oUou3XLyORzZ68zWzN+5qtxKw31WmmNLRU6pdmXo1PuarKitF28dngPRXnM6u5ktXUrjcbS3R87FO9xTqyrlBeHi6FKPt1YMHeo/wl",
			"aK9ki9GJ6mWzF3NLLQqerGISQ2FABuZilmAQsAAYY/Vizr/8jAa8vCXg9fxl0X3YqJRSSoHKRP9/yYtMo5Nn7vZ/1v61+8iiMS9vS6mok7583VufqT1259zfo1G1K3xxmr32/4XJU8uvlH0fb7eL7j9PiPrQfY2L/iVuDzefl+2vdycuiheDv9e5Og0IiVn6nBLpjCQhknS7u5yOvNzPgu5Jeemgd/I4RD6J2oEomZAnjpMX",
			"OoQIfQIiiVP/+KWf38sU5bfxLLI9QbIyLoeQMPlRJ8nSbeTyt4fmTcU63a+vw4qoThttS6LerbWX+7cnZibue20y1qIQFjJm6WRNgYvNqxV/jW3FbLfy5RcxRtHYd/TQel1POZXyN67qrDPJFqlflOQz7Gb94yTjWkJmZ8umlt3kZkOMXQxPZ2dTAADAfgIAAAAAAEUKH6kGAAAA07keQED/Iv8o/yX/Kv8h/yz/Jf8p/yj/",
			"MP8s/yf/Lf8q/zP/JP8y/yb/K/8q/yf/Mv8o/yr/IP8k/yr/I/8g/yD/LP8iPpwCDAMYAJiTWdAIEAJQEIDt4QzXi2NLVBqolDL7s3+T6KCP7ih3p7Q/tPj/4uJ3s192+Po+/vmpy/HgW/duP9j+q/v+5Yp3X//i/iVvX053/2j34ad/ZO/jYZ3faa+89PIiklbjqUch78dXeQX1qp/QfvQp9kFklohKGt22EmgTXl6UY2gO",
			"91evbKNJK+23SnoAp9rp0vUjSZRM/CnZ+hE6XnoJJCxODTnCBr48SQTQpSa8ZoG8y9YpcS/q2ecaYkXPzU4Dr+gt87akPHqICrXYEv8v65S9yDejPqX+iY3y+UWrVnlaFntEvFxp/Ws7xGU7A+Lt/Hip+tPvcfkwRcZyxo0fHllOvdncIiZ/efNvbnHxVW33xPmlC8lvnk98Az5sQhoCGACYhldYY0BIEED4eg/tgBMFv3hf",
			"d3vaF6WrYEtUSkNKKf7/D01lb+Bq5ffyu2G7p06taTX/l17M26u9/cX8f+OBi8uT3xNdXe559XC8/Hu/gC8+zxa2xaOe9kif/Xh+fNn7T+na+uX68Dza5as3n9eK59WqhR3iydl9hyrr7/3uMep+IFZSLOEdpP13AC5J/uOXPD3KV8nvBvIZSjt0kwSeL+swCaudM6LqAh3GBmEn/YiQkJP7RjLTAEIEXN8uW9sf9VZcEy2t",
			"LW9FY4X0vLm/sUKVneo6dXRR8TazCzr82r1EMmnpSEWp1JE+8bOWt8daIf7bupF1JHpJRMrfbLmSz7dk6Xe4g+GfjDCWAvtSSC+lfMnEmZ28h1S3+zxhwQIeXEISg5IAYAhGAQAAAAC8Lnp+qNwfx5BSGlIq4v9f5eHR07gdWV1bEzH5wFvGo7/8Y+eyoDPpO/n8+csrX7xI4/xrf/Rb3xj7zdgP/zLeR4Y3jm+9i+m7js/j",
			"6w/b9uHw2mf3VyTpL7WzDiXN6a7zOWalEnLpuQ9CZzSfw9kpMfa639Om1z0il0e76afQdF2/cy/TLsvOYVJrSWdAueSCRs0nIuTTW5Ae5uSb0xmKS8n1DcC99xhf5v5KO98f5dpoo71oSUu6b7FrLy81q//f58VlqkdSZhA37932D/st6+QqC7Ul739bMxrZjSz9l0J80U/IfYJt/INXZTVmSLW8Gfs1a42lKTv8D6Jn3a0C",
			"aP28ciiueTsf/k98ufwSJe+Wc1MAPlyiGgHGAgEMvScAIIABgNnjMGdVvfFy/twfULNKqQgppJDP/k+zpoP2b0Lss1y17ovp+ncaXdb0yVU3+Dl7fyOV1sq4j1ZvFw/z+FhacuHpD716HjW2kP+/uXf1l5f3XnTmYjTv1vltqnsuTVKyP/GXZS4mNarveJLey0rSdZSM0twYYausP/qgw3+n6aNJevWuvcT7zhIOOohauH9n",
			"TMo5Ro7QzSnP4Q3fTqwTkVVEUgqQxGeLngnZlDIwpSIRQpa4M9Tvudmtx+XtZ8qLpd58uakQHT38Kv/FLEz5y6tu1sO6E1sO8/793t85Y3f1uCJvMVZx20Hn/KPl++c2uU8u4/OPqD96fFKmsZlsEjOta65stbeze+Hfej/gMjkqm+1fXfaS61Ru3msiKQSEBQGYflkAUAAAYHtwlLPyNABbSlTKUor//1tne1S/bH6+fccK",
			"+3+Trgcr1quyOnRZtX/2r3px89rs4z//lzf8Zf1Nzuyoj4d9eja+/+td8fqrCcnR+uHhXdRNjDYa8vX+N7x6XcmjCi/HpP4t+uKyxKV0y5RFH0COrCSRt6R06x3pv6zE3N/d6BTs9C/5iCbyQXQhn+HVcczvac7VRO27HfTFdqqThFjoL1EwStKZA05Eeh8gxCWT25nbt85m7dG+xtxebHm56v9uytelkV2Rvrd21CArcSvN",
			"+F/5/+tfUWVsNItvbcr/9l0hW6p6yqvTmKHO/H7H0VVWS9lPlT1/cOmS3Z/H73dJFiNiWRPZWpg/FhGTy3fj8JwenntCAAIYAJiGUUBSAAMAs+eIR1GWPEdeJ1gNKaWUUqLP/m/pm8Ppw9dfNfwc9DyOvE95ZTSPHHqRzngtSP/8r+6L716duN/600//tJ8ai3b1fN6PZz+ILyIejd57qunsPEr9EG7aL2Eh7/TXpbc9Fl9f",
			"91/WkqjcR6w/yiLyIaTcHSvhn6TbObEYTXPoNGXi0E1yK9HcIO+Tquwqk2T8UTLx4SRwQju4tJMQ4fT5XmCdkIMl0RN3gcTSSxbnzDZ5yjwwJZUJaCR+4ptskbxeLmzrYir8zL6yxw/mciO33MWj16bee8FmdbTy3LgnrvZKQyHOe/sbjjf9xJK3FrMcb0rlre8/HSxGfL6wCftxw9nYZtkMO6a6N/C7Soxx+ZX4zEzAueog",
			"shpMshT+e0IUQ2EBYD5GMYMBJADMLoVio4DrXtd5DKxSSgOVUoiT/+c7D1fr0YRkD//P7lcjewnrDv09/fA4sqt2Xi/nF5nvnj4D7+dO/sj63cP/y/R373vbzz81fdPMXY8OyVMHv/nIi1dHPn77eh+31ev1Qfgjuu6y7GROpFTOb/fV+SX7LKIc5YzTTa3kIqJKOsK0vzzF76MmzzqcTLJZ95ZjEf363iWljsSdKwnAcaMn",
			"iUBixEK3a95BORNbfykP/yyF6MY7hLVlNfc6ybcl+z9GaRAdeT72aGeblK17Wx6TJUwRt6+8M49VGDe27C2++MN+7b9xVFeK//YkTguMVFXjL9mYYS3XIj8pf8/nVg7cSA2sVY53EdJrjL4ZeSxp3kbnX8IK/ltCDIJiAGDYLREUAiQAmFz2FftpchwppZSo0PL//3Y6/+P6v/Hl41ff6yjVfPu/jtK/xMNv/9Gv37sy7dmV",
			"T+KVb/bBpOHV80ez/3l2ffbnt7v/+2+j1yIWDqfecfPqenP47JPo/tL128bBTb3DfhT2a/qU1wY5IUuiHn7xdER0/Jd6JSzNKffto7QcfUMa7EsGxKVi51JPp106MpSclweOxJd96WdpadBTnW5KyxE3MMNVFIY/qS6hrTReENPEnEtjarE45cGbt0+u+pOr7Nct57y4ud0vX5SlxGuzWrLoX6xZKpOlEBVz52Wrx0LPsBfv",
			"XtaF6OKwWZUhCvk4z7i9WMIyLEO1zCZRLlvTfoGXb5PHwLxm8GwGjsW6rVXF7CrjJkofMhaeqyIABgAA1tsSCSBAAoDJtzX4MehnMbiNnr3oOF5vjimlFFJK+f/fL09Bcd/PTdT+V8OllYco18NCX7yov5/eOX910g/PdGx+M3p28xu3T/153//99rj02lP6JB5tW/fm65L8a/vnlf5cZpHr6FX1Ffv8d43b9oOQI1FuJEZc",
			"zeXdMWUkR0rGGkdfliTE5U/dVzIp31fyhJe0KzVniBMpUVcCc9aPpOf/TFjoPr/MpAO/E5uykiXsDyITuGMikfLH1fQfVqv3i/VefY8r1A3/5d6eFYV/q/pCM5eN5O+S2Q2HLkhhfvTPqzn/6x/ZVV/2Spvxn0hEczMrb+syefZXTt+2jamzxL7vFv2WePtRnp3tQn/2MrO7bAob4rOU/qW6Kw+7egfDnmsiAAawoAHz8AkK",
			"CoEBgMnrhtUc6UhwNi9cr7MsFGBLaUgphRQn/19UHw+jn2udTe8/PdTrP9Ob37XBr+/7wrfsolpu0su3zZ+qvn/79zuc26Op40srnz3OrPz16It7SRxeTsw6G09vVnv+RfuEenomb+qZQ1J02nTP+X3X7yeC6VsqOsQbvX7lX3+atlUqHeVkfssVNSUZOJU+0uvRM/SJrgiLOP3pe2VdpjR8txLqqJPkJP77NstJs07lLJJE",
			"/lBxSqdz+GhPWCbZCeXVkrjZ1WrJz+Qf1nELQ7cqRalqjrjtVKj4SVC0Ze/P8u3GFY9ZZkfp708YW6tWwusib6m3ivHJ31WStWQrsTCNhHdjzXbt+4JdVFuuYY5UeXJFMbRoVrL2ziwu2Hlf8nF+PqxiEgNIANi/JUgBKAYAZsfDRw/3tEopFUlJdPb/72uery0vxnvpnbg8uOpr3//yyg+bX17ufPOLOzcf/fj1TxOzC6Ph",
			"wh9eu538O1/768lHl+b94KkXD9w5Me3nEMnbWPslQmzma0rLidJVtUTKd9PpQ2hFWT4pbZTlOOMonObdv53qrS+Ujl0gkbpHyUQdXR16mX6SLpf3aA9J+z9VgPO+TMX6ogqid6peRUnA8/5+ZYIecZx1HC8s2UNGEtGNYAdj5/uLNoXFYFt7P7MtlipUFOvcqPxfqzFiZm5eGj1Ylo5Fl+NeWb99fzO/8yre4H91eb9w9vJs",
			"19bxYaiW8TbLy7tIilmk+FO0tKOkYA2K1PotV0muLbOVUGuTN5P3GUh+tlfx3y8rSRM+nAKSAipBAaF12IQFhAAAwBtwRB2+KTqLVekqL9e9wZQSFVJKKdjJs9/3olY/H1huHZaFj+dB0ZbOffI6+ZOTx7VuU3xmePxWB8PO1cP7+yYrlW/fvn57x8vwtf89c7U5t9+9/un9yucG9+us1ZXNKV5Fkk9VpJPQnJOO775ACU/S",
			"E7Dyb4mXXnt/SpbKNK3uo09JynclQoMgdH1VRYV834nYgn6PI1BKSYQ9ZqPqeCBdOyYEiZJ0U4aEECwiztEeWsHjaDPgLNuZbj/RH0uUVMbiN/q3zRzD9ftz5VVEOr7qLTo5poWaiiF79MX5Mndfcb6zVQrOTGXbc1o0tq70D4VIwox3myKCdUmZD+vpk7PV4tc4qRV45Ul78/2y5eN6lrGXTQA+bIKaAlgkgGkXBQEEkAAw",
			"e3jueKfk/XlRfHP6LwypSCmllDL7/30aL962l68FG9iPB9oNvl/0Zdv2x3De4Pc03he2t7nLr12bVj9NllW94crw6np306f+1tnD7xbtzb4Mj2ndV/oe3XJK7++XrqRKqCSd77xd1w6B3C+RLxuQlpyT0KceO5reLulT6pPQJRGkX98n+Xznk6xkIjkS+KROk4WSJYX7F4K4DKfk0A0JYevTLkQpOqVKB+Rl6UvMLzLpGKJD",
			"lHTCKsgTjBW/2+OXxFxWdT9YbpeRl1Wq6a9iN28a/X+oe1vr7G9r+i69mE9V5Vuq52YKFhMbjC1vRqzj75IUXlfltXtuoe2lOzPMWCaSbz8s13tTr6HZttr4C2ZdyFRkQGmYZCSM9wM+fAKSgcACwJw7IgEGJ0MARUyuBqi9LwpN4VTwcsE0pESllFIy7v/f+uesOmflm9fketqyP/q1snL+xev9b9x/YfKBGke8HXje4lBv",
			"V9a7ZPb4h+Sunu5Pvn33/Uf97Y35fs5Hv6/tJZ/pY/NLDpG8el+v2Qj/pY9wvBDpxxlIEsltBFKVOPglvD9SU858vsd3u2wvp4pujkhyaUAg7k/QjXBs6Q9m7ccnSapI6A405DC2T/iqMw6RrDPxTrzL7AWm5IBuYJucHufW6KP2K5HhVg+KZNwS0a9LmfCjX76xsaL43M2OxLRkrfutXbU/F/9/iN4VW5cOLVp+Z/xZTxc/",
			"HefN5PvCWK4cG7PwWPw+dKFNhL0bMhkju2BX/MsFd2dSSSgarKO6jQJejJKUABIaAsYhd4QABEgAMHivYhFd3OFSoPmsC/Vli7Y0pJRSCnHyfyZru/768NS/M+o2B74e5P/Ov+ly8mWv9be/P3e7r+HH9d3MqTr8XZSPG+e556mFr518/Sk/am/TrzbRh/uHce/Ii9Gn3h9dSdpr6aWklZDEZelWPbKNXytaj5cm0cOdoGTi",
			"ZEn55Zte6ClzyqwJEXw9+5ovTycieaw6Ol7fxI9Od0CitF8/c18EJcUYg9R0fB7a9Xnd0o0qbzb8EWQSNNsppYX/Pjv7bH+iRturTS/DtbicN5IhMhRRTycrKsfNiyrkf0/r8G5/hjOM/d63VldG/yxbp2kz+aJMZmyozrKxxo+vi9bttHGfMJIRe6YW32n0ui9fQfzW2p8jxujucZXNFfun4rSftQY+jAICAhjQgPkXhTUF",
			"MABwvVxqvvEGPEpab2wppZSoEJJ88n9/xep+eEsB+Uh3tP/Z6cpt0TIvesr65wc1Cjr//1MfSy9fBz5OBpb1Ovzz97Z96M7Z61af+YyhS7f2068M365HM/E4Zs/ra3XVf8dDBkIW6ejfeuo0jsqLtyTOVTQ9JfwSpm+NbguIjuSXQCt3ACn5csez1A5JrBeRqKCK46OXBEbNuu1bAFBHAk5CpWhEG7LIScoxlpSvgn2QSyMA",
			"JL8X/dsWdoiYJUxrr5IklZeMtn7iy/7CM8Vtc4vDvvrbq5uNl4hPpkj/RWL8CjHF0McbcZZWM6rsrTD5+nki7nySfUvr4F+nolxUYRDy+zrYn0hcbnQ1W7e4q9RKM9lnGQc+nIKCAhgA2MMlISAUFgvA7PGj0nju8VaIxTAUKQ1DSvH/H/y6SL5/fT1sD/+2r/HXvf/+s7f74dHJevn910n29/C94aF39r/e/cvZbTl/9Jzn",
			"vf5e/+1wQq999oPh+3+Ivpi/vN/m8fP8o8dH1zvuFu30QjK8dhuph8ahbDm5l/yrer6ndOLSrFM3Uu6OdVPuJgl9Osr03YkyGU3KieS+JIm9c77D6zbQhA9IvT+N9yrPII76mf4X1repTPJRagKbTtjm3OdNXhnMR//yJdm4T5g/E/1sj+xRHZ9zP7Z7y0n/7Kyjzf/vaj6se6My44qqHBZX+/kfV3+rzbfF56u4uHsyvtLK",
			"xBXqJwrjcm5mZvMMIi4yrNuWyBEbJx20edG/x2xut13If/vwYZ4ldRxhDb5r4iCFcgMAU64JMAhgAGB1HFuiElWElOif/OMP99bf4DlfxaVl/7L6PD968z+d84eN237j6P3svTeMJf/1b1eO9bux/ZN10kvvfmrJz4+PXkuW/vMXN7/b69NPf74wdnNqHWYuGrHvXetf/8pbo2n0WTwosZtESaQkn3LWPxmLSNU58rIEa3QQ",
			"OmaadL+j+b/4mhfatEF/FuktJ91zIslVvpPSpNGldGV90RE3lUM4qNPriygHvCBJN10CDxHMbvrX7L70HfKESP3fY/3aRP8N+XzCv3xv8zfm/Wz3ZztbsKPcx5Ifv1uXgqi4msy+9kfyrfu1SPS58p7rI3KDCV9PJhb+Yd37bcua4AJ7xPw7jGSVv08OZ/7HgrzmVaYGbfV5W84K/msiIQMloQFMvyJgMCASCJgYXD4pAK9C",
			"HA9FrhesUgoppJQyYcn/t2+Tl3/D7QsdpKMOX9tCfsOC9uPUUhn9in0peJemXj1MvFqbdMrO0mifmy6N+775zK+G/xtnX/mf/dijz6NuxOzs51H7avvLfUnnoweFzinNXCdONpZMKj6zy9KrEunc4ZhEoFMaBOl+nCQp7ZIadL52Lu0T5QkJjpJ43CcvrjK/bRJd8Z/oAWIngQ5wRJw7WCqT7rjPiTthMCG6STKUUbc4/S5Y",
			"snFzb3mRMpyKmSbImZylHemq6JVVvbT8eulXpCti48X+n7HuPlv1XXQljV7F3qwRu/h0XS31rK2zkaALme/Psm+5+tV5ooanHLZkTbYqBLZWSXP+FPqtXcl8wictAn58YgaABBSQDLskAlLoWFCwMLsuigJPLI2/YEupSCFRkbBn/1Tf3Yfwemnv4PpnP74SnYoMm1wtOpGg9bc7/1Kfef9Rzq/n6xeP/uHhX2J2/fBHmfl/",
			"MTsWL/YvvvnzPGJ2OR1v+nI9/+VSxLnvv22u6fXQ101LlDl5mVO2l5xsQq27bJ17f/+L5pSM3NHvBSSv0qjmGv/1ctjEcUhJJweRIVO+P0z0qqprgkTOh6WKLEmKih/rMiLjTLA2O8uEZHMvL7Z7C0u+B8VRg5BfJUdqFra9sone+jeSzbf8xd2bq4tPI+X6jsq4QnncmD1qsBRmmMay5OYC43bDzn0GeV3Jeebb/2JN31um",
			"lOn4yw9plEVyloXNm9WkKlP9FwVb+9zaey7ztlJsYn5LIgEAyABg2iVBAQAhAWDwFuuumtN6eXR14fBLRUgppZT//7dc3/9Pwoup7f/r2WS620kvdT9M9vz+j1EnXm8/FdOfbp5nEy8nzhad//7kiy9+Q2byTzyc0LefexHWrzfft7/+2mvbz0vTzxcdfmYUGyK00gdHSq6zu5FOqUS6HyycLx3XpuHZ9v0hUo4l3vmOx2ul",
			"x+sYjg09+A9SmhGyQxQTKQ1sJ32ff0aSS0ElzLD+RXxazKqeJxaISHcirEo2SO/kK2Tif+cve5V/2PFpWGIz3ujT0raD+mX99imFYM99flHUpWc9fuYpdYifU6fvmH6GcmvHOv2u06G3SuHdFY1aDuS+w9bXjMPC1oqnImGjV5dYr4tfjSOl0ZcOlmxSJkrTGH7M0gaDRQAozB0+CQMBJABsr2/gccHZcEwpDR5DSgX9z/5w",
			"/etsIHR/jLvFyfTDtv1wtudx7+VfOzp98zzN7v3PG26mY/2TH48eDZx/urvpC9OP3+/Kw5kT/vjMo16XN2/58fOqx89ncrnZ/NJLqtqkCUl/FSU71N3cON3o9bqnOds5fV1Jzk4fp8TM22eiLsKPXpOT26Bdkliv6o+sZYoxd0ijbby0iYiOU1L8KTlx9/6Pl7/w1gj9IgyXbdAFL8khWE+k30QgmtHTfV02vPN5X8VHZnz/",
			"Y58XyzRuXl2yjFr42bFdHg5ueou52hLG9qYigrELXV/CDVtjhbvY6N9FtkfEdfrkDWJCJdzR7Mr6c7Zt3Vj+rlKeX2AjOUJUu22Tn2FTltWrnw+/y/dX27AG/puCjAJCAsD9NUHDAAwAbMexSiGllEKK///PH0x896sHutrhr371E9v3z/zrmX/oF86nF//DK9//F1+dfr5fiEdPPXzt0aK3r/zL0m2Pf7T1MH50eHV+vau7",
			"n9lcHG+7Xa9ffWub/Xm7/nJV/8kNTn8kSfAdm5RMZD0LPist7eQko/wz+JUu4vKfw7BPJzG+R45jocdiySSsZFqJkuXgCRIkap9IkiWn1CH27lujz0hp55Z75HuspeTZQU9sUGIif/SY1dZm9/zyfpZ9X5vZSJkbH9b/hpZs9lKovcrECpudHcv72/0esrjvVZ1dhOQb32zc8L4L/rmtTH02mU1laXH+qHbWwqewRVCff/vT",
			"wCcmtgM3vjxL7lNZV1Msidldply2PF+/Dv57AgIDQgLA1EvCGgIYEDAxe6Cru3BsaSioFDI6+//X7WT3n57lDqcHx8tMug/3f/nJx19Omhsu+199+e5s7t1/fe7wzb5xevp2fi/n23jDH7ldPWxeGesvsx+9XJSdx7t4pZ3PD7Hazl4+eaXZvs7xWHkdsT+OdI7u4RyByOunpE3XfWsj3JcsgZI5IHl5deHTa/4IGjx8p6To",
			"pz2L6FGGbtyZnIhk9A1Jutkc0f++Z6BkLDvpNJdRklovzd3H/7/4wYRWevZ5e4vW3OCxf5Yr5fXyhp/KtyoqipY6F9/Ltm+pRd7yCrPzjkHe82u9VSAs6qvsTOwjfyPrso5fy5dGtsQNuajtUvqFr5aVdyl/Ct6XbiN5YHIpfG3/pCrjplyHYc3JbPD5Yv5LIiQGRAKA6VZEMAhgAGDwepra78KhO72lR4UtMqUipZBSiiR5",
			"Fv/SSXB/9f92d3WychH8jup8Nd5ZB9OH/5fR8vwrn/J4ofOTJzZP1wb0WH71+DYeiUe+mq9sP13u5fvXvOrjxv/vSf3Si3p6T/r5zMv3OpcljnZMR5AP3ElkISX945NiaZKkP7ERHCI9IV7sDp+QVQk+s++lJdqPfkJ/HOUhkJSBhDIbnZLrW5IgQviOTE7JTQ85GQTRGzvemfR7kkil6Gt73P/Sq2ghg172tkOKDG1XeT+l",
			"HiZXS84yGmtVSfZsKDKF2V2/NvvJd98FnVd3z+UgzmIdVvlD1SbPN874e6Rk8GbG+VwRTzCL1LH2zRQnf6ZkvmLVj2kfvmsCAAMYAJhrSYBScGkBLMzeUChQV4q4XhxDSilFKVD2/zdGXnf77DfqzHSWhy/+Dl6zZd2/XIyCqnsdXF8cXJ1+EbOtpx7unvDe9evp+Vfvp7F+6t4bllm73EuXzr9kGY7+314SOV1PyGmjhFUn",
			"ssVxBnVffOeTrjJzJP0oEZ06SYboco+U/NDHl/ByGX/sU7q2B5NuoqCcVP3dOM73p5+M1F/t1kbMvLLAoWwfOyasTqb0D5/NJ9WeuE0FTbAgdo+M2vfX+KndqOJp7qtgxubHv4yWq6zmW12qNi/j6mqz9Qub5Bt+VmKX12Y2ZQsSm9uF/M+4374b/k1m4yJ4UmRLzFJx/fGPn0b3X/o63Ukumz5VlFwIQxR3TFpi8eUM+/oG",
			"/luCDIOSAGDKFUGJAWFBwBCD1yF4XiU0cJXFArCllKghpZT/f/P49/aQnWZBtPZ/Pfu6zxvc6uxtmPiic+p8ru63oOms1zfMHbZHo0ttMvHrOz/+Ps68d7Tw9dtoOvvlYcXR8bwfvOciXtf6v2fXXedCf/f6g7Q+kbKUPMRIIji5ZPCXZ12UzHrT01v0yd1Yj/RzVja4vM5JUrKm4qFR0fc+RZ9rkSUC51hn8GKRWiGlgP5I",
			"VcrEncBM7Lx0wDkx0aImdMSgX3TjxCLN/tWGx/72DGE5l9sttczNeIyq+az1f7o93/pd97Jwz1Zu0ZL28jIzf5/coo9N1OpsrZdli6uL/AQqaZWid4UOTlIpJrZzi8aXhZBiVHykVGDTcfK9m4uFuY+44N4AfnsiAAUwALDGgggAABIA4C02hTfPbU68qT0NFR6rIhUhhUBl9j+5/+vm2v0o33j6sGD39394d793wjlvHmj/",
			"fv0PXK2MKp1Vj7Hama+yjz7FvRfXf/OH2D/62acY6uG76FOUEAeH/tqnhLm5lJKUOnopkbuqkq/c9yK9ikpF8zv35v3lWNT7VCSdY0GV+KWy+cdxCcuyjLeNViU5ulb/Osm1/EbKKrn0VTz75NX2n+mUbeu/oY3Vxg06bGI2cRchM+XPxJc//ymNB4ceq+k0vqowXLdcLBrIntmLf7Ns6nf36mVpD5WiWO/e0+d5wQif8jyN",
			"Hl5VjN/vm5df5UK03Ztou5SkHJGd2XgdlTPtyqEysOw+W2DwMt9V4jOS/UyRpAieO0IAAyQAGGpTBGTQUADY3krjzQm2GpemvCjDlkKRUpFC/H92lv+tYle7Mlx3tc7m0YKa/UM+3dTa4Gt6Wfn9xVSw8q/lfO8/fPr/Zb35r7emJ73+RFd3vPLoKY/68KmLkT40/Daa9i2lTer3YT14JCb9pLc7evqesv9Ja7WyJqErpKQm",
			"glaUhz+JEkWt223RQ94hL3ccC2npDDnfGO5iMafHd4FXsJaZ9tism7HM2X3/0ZOvmc/cNGLhsij95fvHz+/nfQmr7Sdr7bzKf7ZWWbcdosKPLg2u1nldX6iuM2n0pX86uubibBMRfpYGOxuHxuJn57JbnSpqJNpLT8dtvPIoR4LaulSagg5V72y/7Yuo5Y8xU2bAdvavdvbSDZ5bQgwD0oAEzL8j6ClIwAHA9WAKfu9wqNsp",
			"XN7y3nBkiZYiytj/j05vm293f5ODg7+ioqXL/trU/7A/+WtmJuH2xHdP1W20cfNn4I93f1xNjHzDz6c2T1/xKHr/5/WXSVw+qvXjRC/6uL9EG8PY9NN5Z5vzOjTVgnwvM899pSCR4eGeeZgJLLLp4Sz6mUvOWr0PdH28K6oMI1XBHSQech+ZHFsckOnY5Da1TJCkdv1OvuqMNWUWgrgqo/pE8iORtoheY9+Rt009s5n82FLv",
			"bfm/mbLW2fzI+MXS4//LLFny+emQxkZVVtWzUfxjvGNTlZt3n/39v+Xlf2Zhmo3tHfWv3rLJ+L6sm8pL7Sn/TbruMaVcpS5nD0XvxuLPF2IAfhsiAABIAMAuiRoMSAMA2ysLzy9eDvMUCyceRUqFt5VHSimFlCj3/2vzr+lx4g0WrxF/3Da8Hw33mw//1kePVzwMxyd9k48Plvx0MdPe2/yj+xHvbo5mb1/93KRPjbpwdh7x",
			"aWs6Lj86zHtWxajLqrYr5fvv1mE4W00c3cgnJO9L797hbq+B9KgbQKfkRGdyTy9bdHvxy0OwJEdyVzdxLdMVHcsB/I6+ft38ZbupbudkWBlIFR/3uvj0hEj8sR3uxfn4aiZEX4TPerVBbFa3nZPZs749i6VSiMV+Zpe3jZutW07lsLOUf710+JHyZm0sX4vZ7DeFJdV/I/EhDjtSGVfym5CV2pKsya7wU0jn82mPZSd9cp1+",
			"r5cOmdhOg/2r1OPW7+L4/MMjdwfeS8IYQxkLEjD/kpihABIAVi+HVXpR4TAuT34jlRVbSoFKicr//5Ms23x/IpgqY11/DDL04Ux+fJmp6e9hcPm3sSl9CjY333v3g/+jNppbuP63Cdt/1TER8754mMbieUS8jTujfTuP42fffj/uv7VJEpH+nPxBEomv31smibY0mrC+0CtJ/dzNSEtD7F4/O2vUqwAc+u+Pkkv4y0HfHMLI",
			"k4qELDNH58cUf62i35I/I8gDJSe6mzNJfQf6Iuftf62HRquK+c4ezB/1Ve0mly2el1vMzI/bG3f7r9fzwn3c1vK4US2FsZ+2uqCDXeQlyvIzE9YybypEDZUzVskf7aO5qlxsvnXqYV8PdmM+sL02sYxs1bAOe58hnY1+RbkSh1QaT2dnUwAAwP4CAAAAAABFCh+pBwAAAIEfXzZA/yH/JP8q/yP/L/80/y3/Kv8n/yn/Hf8x",
			"/yv/Iv8v/xz/K/8p/yn/KP8s/yL/If8r/yT/Kv8s/yv/J/8s/zL/KB5coh4DGACYe0vUMAADANvruhtLULjz1Xgbx4GCQgFsVEoppShJMvlv388UXp28Tsfl4XteF2f/bJ7x+vD6lvTwYskbV/nb1f9RsJ039mlx+PCfsnTAzJBTDWc8z45vHsbNnc+z1fX+xW3Uv2qP5Y9k3dT9m7qc8sF9dOJxRBM5Hr9L9PbTvkjIkcpJ",
			"0b4/HUkDk9zB0TlZCd2/GutE+SWjA3pu6RhE3Pcs77izuBr8R5I3FYa4F3FXFp8ly5tTDvDlXHF1SuNtZ+TH+7HdOvwfK+13H3pNKpq3t/R3dbjCKHuli6NVl046r5QNVpgZ5SOZuk8sY7Fz/xMPImNFlXGxc7bwuldlK5RyLXML6BibZCmXro1eyFm/6bRUxWc+AN47wgyAYgFgXg3xAAIC0AbA66S8XyEvtynw81wXXthS",
			"oFKi8v//dr5rbh2tLpqDg4/766/4+f/txd/g0eJW6ebkavuaJfJEu79c8uKqkOpF3Ha+8PYfTX8R246PfjnE+93vboQ+GT4+Houu9XHLo5emB00Jj/Ql+npnH6VmGZKupFWm0Ut6i1sPMqOt57zv3Oz7sOao8qOT+5a/GyGdRM31fZ3KPHHf6SujXhDduAchZ/oi5exUUQs+2Q0PlwL4159oooJlk1syVp+bjY/7x1SytFvU",
			"UT7jRn7t1LWG+UsLlZylfGbjK+/CsI7P5OtjbvSK292P+/t1GTKL5vecgZnFmSiXw6ouVeUtwycNpefN4qI1reoH2dwfBC/JrGa+25mdAR5ckgyCGwMqML16EICAyQBg8DgL7jqfw3jO2zxItiGlkJREk//fkcX90/JQK9PX02/TTf/536/H4XSON+1qh8uT2tMRX5t1fPX24vqPrd77xv7ry8Nrfxl1U/vObt3bvRVff3Th",
			"4uhoP347Wl995r/mcPGvbUIS0vxWuezokpOSKxUlRqmSLn++H+o/2eGkQ8Z9tyqakiL0Jy93AsnZ6srYrF6CziSiItlSc7VqXnCti6dyPUT4SGrjMSN2pNwJ2D6NAkctMqtDzuJJ1bvumQuvx+3249az9x5G3mq117+GXqr2jiWDzM0OD2pRI3Gb7BL7r65tBpHyy6/d187UspGSvfYhowq13C11u9LzLrahnWL8MmXD5wbR",
			"pYshM2Fp+YsvN1qHtgtpGf4aIgACgQWAYVdEDYaExQZYPZzU0lVPBazSkFIRsvj/n8ybL7dN4mTbN9iZNO0VrPg/Sb8NPqVtn8u7a+/w9x9P6KfY8aG47/+NDL/5xV2Xp9/4kY+86H+vD7FZ6MbZO5f2j96dN7SLTied1JH191J9N6X+CXX+IyV+0KrAd6GLknYSLanOaZbI98V9YuP7q8ix2LkXubHcyN3sc39YR/Lpd1RS",
			"X5teJ3XCPBwFI5ZyWhPDwSlPSnvCvLJfThIRvjeW+uv2dkSNDOkvy++xuc/0U/leXu3SMBHLwEXM6P4uuu9I7Y1pIkPc538mDH5m58jVcqPvxkXXi69OzmrJnmvz7+OXevOSxhtsH4OiJ9dGkrPUt3FGy17RtJ5hKBrL4ygBnjuCFAAYAJhqRZhhhEsLMrB66ejNo1RwNukqFApz/AsHlVJKIVGZ/P+9YXX3sNreH9XbH/9u",
			"3JrEqHI/i7u94VGr98fTp78+Gs0/Hr8vLvff77aTYtPRenrRr7fW0bE/XHzz7yfHOoYf9xUxW3cU74JIopci1qH7Wk/vr5d/MY5aIkka3W6PqtO9Jr2D7+iEM2ZOCcVZTU+scMiWuKHvs979enlRRYVLQ0rfDU5ftolKOhPBr9zCsk4YeUYUnap0cCIkcD8x/d1FtRlmVJVbF3fpZXv0VLvE0tavV6MXLOYJlaJ8Sxir/Y52",
			"7v6KR5V9f2pdfuWrL+ay0VU9+tdLdqmv0i7iWzIy55iwRM0Zeaz1njXCYLN5GWGMwkAL3/rft9Pdd5Mzfgt1ca4kJQC+S4IaQ0JiAsy5IhwxipASAKu34ClC+aJou/ZcspryUJUjUSmllBJ99v9BZ7r2P/j29IKPM5YdT9T/+2JxttmvoViZ+n7re7tc+0qavqLJpHn/tjPxihNPnrtwzZtXTvz96a1Hl7Ju7qyHPe9GP928",
			"uDjLSD831hvr6KjjW7mcVpJuIjnidEsLZrdrtREbHbqfRufS5Iy9r5QmvRwk6OrrgyP4oLXQA7vbdSI5hL4SvlIZSCa0JFDjhETcANHjRZJgf/V8BEcJl5XNjk1M9t36mGUjS5/PnIuKvdr6+uz2Zkv1ldGFkdG/8pZHq/UhQtOeJWrr9solN7Rwhdc1e3uJ+nPzHinl8rPPqqsvvLa/dP6iZD3Rxc0zMtnFia8Q50mwxhf+",
			"6wBLhdmLXlDrkNVlYCoD3ltiAgIYAFhzRVhSAAMAq0fhTfEcx5BSkVIKiTLy/wf1tPna6w7XfXFfHXWax0a/efaRHV/dv9CP9rW462bhX+8+6i890XfXr7o+8eFdcWWy9bTXem/sJh0fLsTFq/zli+vP4+e5PT6bw2W5XtYLS0rqhR73p6MbXJpayzj6RfZxUS+I5PV60H72P1+iX6/0mW6ybupw7vr09V8OffSfjc9AN9nr",
			"VbKNZJXEbZJy2ynubp/jhEE5L7BOcRvc7Fpmypm9HNRa/mMB0YsYETkvg19fo2WX6rjZM3pVL8jWvIF1E95+R3mVXNHtV3y/pw++Zx2fiyrcos9dnb0QxjLFKT5/s1UpL0ORbnryW6tqpUSaTew+RZfaynJ6Ur7LcHW9dGfWmSyVsLiPleEsfksCGgMYAJhjRRBAAAkA21spXpQCNI1jGlJKRUqJ1v8/Zs8vY+yF27+CTN47",
			"6DqjvezF28Xvq4L57d1L/vqH/f/9Kk47+vSHr24+/2jsv388e/fFPjMc/bLyOOn/3JX8XH6p9ZXH89cW/1+nffzf0KCvtAePvOnQF0hpyVO6cj8hoRdIQg+zcveGc/+E8gLllEG+4qT/gCR6H+1YNlMfWfN4LX0nFSRStHIibEqxrkU3+Yh1k0M67EMPma3kCxFQKhbhln5Xxob/vCzZ7BV+JflOqmmUzGe0/3x9V43Y//6z",
			"8+cSYUlMx3/Ps+s2yfpiY02jRZncTKFdJOguP5bJ51+oUktPTyz/F6qmMquZTcZ9diagMrvJfrQa91gyM5vzOM1tPYWL2LEY3juiEQIYAJhqQUgwcCwATJ5Tg2Y9X3nKz37OKqUUhpQlmfxfR64aHq7qwyWRG+i9/yW0B9tzN02NBleuimpv51v9y2oHzL7cml+6p79xdOKfr/9+c33RnW2HHh0O/n72pcfnT29GTTbH6/ND",
			"2+10iyoSHbrO5K35SE5qTLylE2LydtI9jv2cXvcfpy1NmfpuDln6xMJkIuWMCO0/bemJJK9JOhLLuYxu5HVF0vPByiCY0BcJOVHf8i7sSlv1zOKFTuSyn24v7OVGueyn0ZkreK1zI0PrzKC8U5Mtv/xMhZ3Kzv9fG8cmlbN5C0neo/NeZdKbVepGf+2f+QpV1dGzvfl6SgyRSmnD/qihjehghLVENn5O8/tmwlKHWaeqC4xl",
			"KJ6z/ENyPitCAAMYAJhqQVhDAAsAq7eocd5+KMQFjlWiihQCFTL7/+s6U+zvZCr6eHS4/2u2o5nfj+/RhnDXOfXfWY/60/76h/NtlzKvzZ/uq8/9+EPr9Ob633930aRnrK6uK924uO0sNt857EUtl6xLlq42fTtW6yEkl6y+3PH9ueRLfK60w2269Zfwbvrsm/e+DkHlmk3yg6OyPiL7JHq/+056fVF67otymURqHwmkD8fg",
			"T4+1KlO6S3wcolt6Dxx888ce99+flySIUzLVMX5t/bVxhY9Nr676udJmoSrXc8NT+B91o88xYvf7ZvstrP7KTzbK6rOzmTmc68FYXniqT+t3lo99FwZua9R/EzowKM5ze2tw0WanT5GLEayEZ7Ssb1cRu2oai5RU1QFeSyIoA8VSAKyxIMQoAmlAA1Zvqmh4obwK93VsKaSUAkXF3P9Pn4rx9g7lTl7fNb1Ue528fJsoeWp+",
			"+fD04uzq+9nfZn20ObrirvO4NNOv4k2/Fs4fXfTt03Fv8/Loy4p4HLfnNtFX/NEkbZO4RXHJsVA2JUZq6eqQcatM+YXb7tKLinSWQ3p0Dk/5J4+1XBpHglMjJh3AgUwV3nnxdFyaooTaM3u5bpLJwRZvXKc8CUe0WNwvIyU3/n91WXIL67HHkntVGz+a1OdOXaJYhajp71xs16NWn1pefVxarT+77dlcJd+foe4zr7AVXam+",
			"h9GdTdifYtEj3sqStzjpZpI5r1g32tkz2VwBlNkNgbDz5auqdeDlKrlXpp9PAj4LgpgASACKMbx+kMQACRRgdp31vZ8Fw3Mdcxb0WBVDSillefL/y8civa6dPXzl0rPdkfYfH95/t/1L+016Wa6vpdWd6+krt+kPO9tf43frHzIf+u0Tv3z3ryd/97JN7B/5y19FEr677lNjc5HstR3tyn+ueB1yn05HnCT8f5Ro8+zP87aR",
			"iq+13l/Cx70Q0ug7uR7v9KxP5JS7/T7lEz3fz3FI1+1ytST55EhM167zkqgEwrv/973QFWJqlsO6kMFnjLeaX8wOOaCvn8skA+RsxvLyP30VhSd3f/WLarX8Ln6ilym/bVKfPrpzXpdzizL8J/cTSvPdzFj6Lm5kmtaL1lFG17nfpZUWbZJqxbr5aGE45YZ0p5rPRzzzl1HbulJJhWwmLp+/lGO7ANZd8gD+G2IOA1gAmGtD",
			"WGBQJBjA6uUeTsX3dSgFRUVPlpciRUOiUki0FE/+7wsP5kfXryt6fP25rtfqo//7o9bqS5cXH/24P//3+/vyK7obXYjy3teLE+//a4z/ffTPW2P/0U9f/Nkn1r/Oyh3PXl+df3l1vXOZjj6jE70cen04ku/Iuh377KZYrF9074wv6+/Hzjk9S9B5NxGX24DTX8Ig53T03lFx+nefEg6rqfjy/bqXoD9CRCLzBnt1i7Y13x9x",
			"ZIkT7sX+AKWwQ7H/zRWnvJH+Pd8zq0J0Uf8tFO3saX+ev7AxKXmjonJL9HP2NarXlkYs0x4W8a/nz1qjzfCrv/OfL+SCi57bcONndc9RXpwsGx/GdlNKWSukYSy3Zdkw8HvlbMmgo3vOXwgNfiuCEgIYAJhbOwSFIMlQAGYPpXManqx+ypNVSEPKDfH/Z/PVMx/XBwf7PBTPXXb18zPcjDW2rqV5+D8rJ+afffXD773bLP3y",
			"5VPPDh/uXv389K8+HZcrzr+K2z6cXjwa3RxuPs+F+ryttCnsy33LTrprjBFW61z3zESdKq+krFvSwgqknxev6j5E2nKTyMiiVOn8lMKEcUkS0R95vCpxFkxSezfrff6GlgweidTcRlKtRglsSKpE7pI0E4WfiMSiCr5FNqONy8s+rhL92cXijfmZ/byOv9nZIv/McmXMVx42q8G3UPb9z3lx+9mMvEgtP+MVZ8eMf+OSZIpj",
			"wdTFhbg1A95+xFL6bMaEWEHCPXEPg9GwWDxTSrNeLi4YNzxmAN4KIgAAAACY9WANAWNAAibPF+6pPk/vOv1HepR/QQGmVKQihURPZv+f3oeLgflT/93FqpMPmp9OlqrI9+/SYOf14fMXSY86n9+nsZ9vFR0MOM1l7qSvPD41ef9ut68fLvLTb//ll9euA96mdiBp3j4fkmOv7bo/DtEo1efomrgXzl2X7JyPfIpAIpf/5dDx",
			"B/Kvx+QOnCRMSZGgP22eNA+SOiGiBgeSzEa6JUq6XCpML9AVy4joRHQSLQTFkqxfD7N4pZnHDApaWf+WyFblJW929o9yuVTCdK2ZyLznZdOu2LLphdXI6D950VhEsZnBkvQrP5arW7pg/1ryqzzvmU2/362P2YpZs23ZL3pb9yZ6/Dq3J5pb8t5hCI2kp6rl87v43c4mTy4zt7OYfLUA/hoiAASQADC9fhDFEBgAmDxlA3ko",
			"xyrppJBSRif/f3T67Pjjp8Pl6Oz/cPD35zcuefWPuonubNLj/snxD/Heu0vf/Lc/tT+674c+ez3S53m3Xt98d/tl3Dkz3rp+I868pDcipt/ai4vJ3aZ3kj7jSpkl8jnoZSXsx1ZHQY++xLXZSS90GLxMV6Ivc7KX70rXsrOy1gNJHHvxVlnI3kohim/p7bJkC0RnTkAoH+Or8v8rZZNs5JOfcynKyJS3lo75Lh5LxGdduU32",
			"VUlaw8zaq64Ucvm5Hrrfiz++lRm/TgsW66YSKah1/8vS9ro8wNWV1tay/i84gv8hZg8GP6Xq17N76eMbjIpMRnQtVRSGyvkl4itQaSy1maa2Az4LQgICGACYTj0EhQAWAGbXWZ2nE4+SyrAa0hB0Qgr53P/6rnngvvz/v9J++ZAbLr3+J7wzdfKZx923g/Dw5un9fU//5Ue//fbhA+vbO/8b77aNeTi+5d1q+jk+v7flHy5s",
			"zg/D8+HmIL5TslOyK1dfVk6O78ubp+uzIFy+D43fOaI2gpTG8vqOznu/NEkv2YQGl5TnJNQ5I5LPjeVGAotfuSPWFyOYo+eMm8lWaCeCRKk7EgXs/pFzZ0+iXra2+KSk1wSLbpyYVfyzqr1Y49diil6XPflu6/f86PMXXkV2ne8PHKJm1+kRYX02UVdbGm735+Wqfv9aXH+V9mrOi/LV7NiaBf+p9ZjLReylZYmJs8j0286G",
			"tYlVlmvGF5qZcuFCT/jOmhdiXwK+CiIAACQAwGsHCAxICxowe+vCaZQ8/PDg0DUvW0opoyLKSDZjyY8+fPnF99r5wD/L2eVUumiHZUz3qtem9K7uXPeL/rvs6Tvxfs7iten6+FMc9dHap1/O/tsvD2efvvvrpc1vDuPp84vhnTnlpq+Sr4ZGSvYg6a7yQ3Qt+Zzv0L/jv6PS5ySll/t/Qb9UIj0rLaNUV3pKymo6M3Ig+iaB",
			"OKna2/MZhxo7KROEF1Hqt6tGv+RPWyvik116LEw6vTiO3HOI8tO15Vhk82LVRJrMXbYuua8p4zJqZA6Vl1imfuuTk/K5WmxElzyjfUFjjOViZaRqLcJ6Q+6U0pJ8U5wvL5HvED01obkjslg85IqHTfknsPgS4sNny2oPkf352myaNmFewQp/0T77QQIDJACYaj3MAAADALOrouqqwnM/Rc6HVUpFSiEk+s/+H8f1+JbM/9/X",
			"5GeQ3tf1n97ibd5eZj9nK19DT/3v2V+9/3D8r/tHwynv45d4O/63t/8zPHp0a/3kxzePbz/piWSztnZo0Osv7ZN7VznRdpNenWVUvEmjW5LY99bXEdZR+qdV1omU4fOcfsZT64r4Vu5ofcpRUvoTup8+60ckqUp09CYWFRLoCSdSUhzZ+Xywp5vkVvIYF+JEN84JZ+G74g9jG6Mj5XIikWzU0Hsu3njybnvUNn+LobAXia6Y",
			"8vTbDS+uq0yUL1n3IuEWjI5uyhtrtLptfz27vGDNxE4cWLZm2cm6F5uXKho5ChJTH5OmW8XHQoYQaSMmmaje5GeFTmE2HFcGXgtCEgPCgoARc2uHpBTCDQiYmT0UXx5Fbyi8NbgU1JhSllIKKf//tfmmLkcv+3d9t7f0re/WT+/U1NZU27EiNXb2tOPf2c9Z8Fpw27Ze3Dn/rW839z3z8pfp95763V+fvXy9f/x/Ho6vvb3q",
			"5+wx+n299Cf/pBpXZfJGitkZPlQSa0sKK/fSvB7cOJucP/X8v12EDkdojg8h9xLpJWN0mk4Tso/X5XqJ3IdW/h3riw46ESHZMjJfv/vmnCnHwpl0RiSf1XKC4J11g/x+tV8Yl83sm1Hq3WCdiT2D9DMne7tI+5fr7PFb29bbzdex+ZWPpv1MubTO+C1z/3dh+tpxkSlV41JazJOfczsng9SbU5u4VcHnHidqUV/agSXMTpFY",
			"X38i/sjNA177gQxDYAFgbu0ACqEBAOBxsRfe8/daqlIF3Ll3IKQpUImikuhn7L8+z3YHTz/V4rD8r2dOkx/zwT7JH8P39orT2P3UqEHTqn+dpJznF5kn0slVd2lpsrQ8Jjvn7NZ4/LLizYv/5+I//5vZB9fm59fzr0k+04iSERIVkfVY0nZQMqSKcFbFkjz0RRUaSCWv8riPYkz1gr1dNCU7OpalZD8Slhz0jYSDcrohfKVN",
			"XH9CJhDVF7tEQp7vI0HQlTJZuZfdxC1bVZvZDrNn511F22oqLuaP/qr7yvOnMC1rVBGLlXtl9u29vE1p9etvUFnqs3BB1dquw7yYmeF1zRTljy59Z8YVDz7bmf82ZpRltTiYy3Mmu9Si4nPUpopaUvjyWwrFLar6j++zxEwNHvtBggIkAJhTRwBgAAEAq7eTs1ITfi8ujxe4jW1IKaUUqOD+/3L9XAdPf/OZF8v9rb2w4cN7",
			"d9vI6XD52vJk98Du8aLW7j6tTFrPHJvu9mxvFiKT/kPE7Ob2cPbzReJ6iHa/EQdH+do0z4S+vyqaV5dXrsl70N5D/yUdXXE/JHlxKTRgOv2lzZB/LAmliXjB0ZbLhiOxvyS2XlLCJLzjSF9P3t1FUsYcVxPYJaRryRApiyOoP6Qs6ciOPTlhbWYFqR+fDJlHMVGT87Zve3Yob14alOKrh+bc8mvvDR2e8b7LRW4dG9r4KoMb",
			"vCFbRZtcufyj5fGWjSW3m3EzS7WJXJXJJlXTftVjWJxfh3A1HINS2lVGrTZm913Bh1jE7fL9Dv7aIQQA1IAGTKkfACCABIDZeyTv1yrQoIBjS0UqQkjx/98ULl0evK2stS9en75v1V7l6nJ1/n0y9dr8kAWdw3/8MvPp84Pi93H9l/NvHr/439hHT83236eXe3Si14/j5lcvhp+tdtiNCMd3922PIt7LFiPKnHR6pTqd/yQS",
			"EY77RX9CKmmSjJ3509dVX/LDn/A6Jk6dcvt6oxCf6Z/hFnMS8bbeISRlTNxnrx3jUJr0BByr2dlLTpdzsXi2ht7i25VS+X/0XNytNTP6MzBTqo+FkS9v7C0S6f2ZUYNVDKJyVZHqDKPp0vmLm/fs3qj6//6hvxiebBSvv7P9vVVbXEfn6DKLI/v2cW556crIAJMXq5aW2SstrguxDOEyggaMBX4LogYAAAC0doDEAAAA3hfl",
			"twrOiyAcU0rJIyWKPjljbPbr2n9U2yPl18S/ph68r4ch543/7eAud/p560V/jvT1f48PffWG1x4/2MX74vbFhQ/S3nV2I85u9Ze/J491n2YfL77or5qWvL/K4/flEgZJSalFX0RUpXrS5+RjsZR7OfskweWS3yb2pOfeHdZFadIJbZDT/8aOgjndfMYZesefvfzS69aiLhUc6MGi1baTEyUJH/1mpkZ8krgzbTH+/O+1vT/l",
			"5bt67mfmKxNJ2BUiITuw1p+WRopdv7WludGefJbmMtW7h28TtanOhIVdGr+MvRlmyY9/CcPKztCy9y+z9xknfKW/lGqV6PhS5t/A7zF/plSy/Dah9l3mmRv6rHa3tJBi47+shANe+4ESAxgAmF47UFCQGBqAyfWumnv9XjyFU+PBKqU0pBRSzv7/MP/XW3r6++DMH3pblAdc/o+UpkuTzW2udhBcvNe//u2b/3sUb359+uvr",
			"h74bzUcfujviYn5+eNi369gvDI/6Ij28lzpE91kPLs3dUsGJKknIxh2C4x5RmojltHHe+t7Y0nE0Tku65Qnu5Jp/bSuFKEuvMyKHRrgcpHEkZ0vKugYv6YR52EJ5hNbSDX7ghFAOENvZUcPOGoLck5I5CzP6V8oMjeVv9v+//7lYy7BQ4zO2DBXKmbdCslbiomc9mf7FGc+S26yXvcLO+rYZM67oy7buUpr39fexzt+StNqU",
			"pjxCd92y1GRUxGR4Vmjqai24kMhJISfjxDJ+VDxEOwD+CsIQgkoDIgZMsR8mIYAEgNlLIZqmgE8KD1zgjY0q9IpEpRD////25ur/4pqrj0API58+8FOfFP1P2oeTpZO9xvclzf/G9J987ZbimV/8tv975tGZPxq/Xf81E394fGr4cB1Rjx7duX4z+jSPXzeSJA/xEvyWTOquhDTLcQLbPRGatzTSVDXYaX2wvnr1Snq1eQuk",
			"e1+SjszndUl9tq+/bp74zmIiT15alwne6Ima+yIJwaVDZrF9Tjpzz0dOSO/gTJAJHRHiZV8IZjRl/PveQmeW34tr5ch21UrD4sY/U5jv9y+YsMu3vbBjfGbyV2Jf/7Ju2y2p5XLuQnwtMizOXySF+jwJGUtSPI2aI2WTFVZLTRcu44umUl0iG2qzEhVG/751JmLptQk++8ESA9aCAaypHCQwOBYAZo9a4TaOFrz+k6PNR4/3",
			"y8mQUggpS/ks+5/3Vi/by19TBw3ZytPdw35n8bDG/e3g3vnby/e7/o/WPTWQ3X98Xy5fdp6+as/+6/HTLt9/9m2/+t3Pl088tPt+/Za//H6Jrr3Sl0uW3dKJT+7vflIyOWTK0KfvriuyiTJN5JLkrG6iP9LLmT39+0XYqNmd1PcqKatV/fJ4r/wZkRBlT/W4I1EaqJJhfhe9tLNT/9G5Z/Ox9QAviRDNTsn15UQS46U456/F",
			"oUvHyfaS5HP/8qaZAflb1gVvOzm73K+xGEHqxYorqP9lMprUsVJpp9N2/gPqT89vVyXLFwajF0wh/c88w96zRijUFfrjGcR0jeIg0/f/yGC95SdeTA/vGR4LAgyDIhkA5lcPdRjAAMDqpfClVBfq4qlYcJf3tjq414CGK4uGlFJSUkiRpP7/1SH7vf+4aFwa2PtI/m2va+1bX5tX735cOh98TT7cr76nB5LXrvs8vNTD1ItA",
			"dxEv7ZZZHBy+uNC2e/s6+nlovF/SlA11Q3p3JtlAfyTtCeefeO71eikL2Xq+xaVxL0J5NgEhVYf0dIj15Vq69FfPbWx/feWo9l8LlDulEfo9Gbw7p0s2fb4c2e/USpwpGbIcSS9l4m7sgLkbivLyeu3z/j+bxagQZdfwKnIWQ/5wOWXyh3e+6tYfWmkSSvrtDaj5cymnq5lhxnILJTZefi4WrtwuPZfLHxR097dYqgX+nMVZ",
			"vHefhTzSKg0CpfRQsev2rGPRpDdcJKZ4rqwe28EMAFgAmE43SECQWGQBRaLZ6+VdiGDwLZ7zAt9YtZRSolIIlvz/efV6sSYuHx46e0VCDas+H30N1RkWPJv/TvtGD8v/0cny8CxfXe9f/fTvPxTx3N74YvOi/f7mzF8Osf9ONZ6O0cW5dy/6m/ydbu916kufvUdj3C2/ieckpC7Zd5a+cnZutM7fcJ8g5VgT3V0kTtkRn7t0",
			"PvpLvhJPbiXHMtmlJJGdtTyz3+iEZUway7CcDkTurAcpXQ9CIpapOI/ekNj6tMug0xK3GNe/7eil/sXFr8py0d+JkmFm8kfPlFfbYXKl/CVmLlVyZyoS0uKW5uaXxf29mWYoj01y+PxJzEjeWgsd97Hwg6s6Yxusu06uzeoyg7RlT7Vt91TmhNhkKTl+ykEAACaBCkyjIAQwAAAwe45Xfkux4EF1Fk42ryJRxZACZVOTfxdl",
			"6T93r6odBP1/MyvhYbj3dvrH38/Bi68Z81/nH/7H543537YmviHz7YlRf3XmHx0Ph9cnxpnTo7NbceZvzJI/1JPZoQ8fNXrs6/5SOTVYtwyBFFL68ami9rcaUQGyeDfSIrkAP9XiU+ZJZJInaZNfV9IoYwhoOqSHuLSUvEYrxFv/JKSXVmlt1OyAdPQY5GBlQhz9T145tnQyv7ZGDxkvtwlyfygijgjKw/7ZlHyb+PqUK7qX",
			"wfjo2HdUGk7TNm20fhJ+j+aP+L1d2VoiqPjqibIoNMfMmNXcXjaqRvEmr7ucnOX3cskw6U6qPtZxYM6RD5EelBxu2NvJohskq6NQ2FLuAJ7aAQACNoGKkTyncqDEAAYAZu9fOOtLh5e6cCoUPKcSL1bFkLKUKEr+/8uVpuHjU9/BydS+L9amCofRdqcoPIy/fg++/l381qO/v/mCRy9vfb+//J58+NUHm9e+O9ffferdH15N",
			"HhrNLiAd9lOtQ7qN9kLT7abVy18piwhOqv1um2qbtkFa/SOVcq3kJSW6As4uy/0W6UWf1y/l9bK+SKxf7EhU3ySruJ/ymaWOpFmSGmM6QXNiJUJyUErSS4uDZC5vZi9oFuFsXqWz8OXTSYxe85XCG6ax//9Gr83sLIPRh4JWRvwDU87XQfHwjup1pX601UeLRpOCDkzx+Nz4tTqJUuv0K3a1zFxuJEVdzfyTHk/73504H4KF",
			"Atv5nQkfh5+SKarX0shvGVQVVxvvT7YAntohAAQwADCVdgDAAAYAVo8bq1d12OLbsRUppZRS/v/ve23ymIXvTSfvh69nzfG37vXz/12e3dvJi8wH+4XNG4ft+o82bZz869+3OX781NNboz8XW48fj8KCz9VHEZ/SO9FuHiU+j03iLy7y9SG9a3Udd4R1JbwfkmJKK0qmZALpiPwnS65CCQMnXYvjZJ10JRkppZMhlzQ5i65o",
			"EXc6BxmO9Fs1pH9LgFrmq/tWjncQ8j2MsgpWkkgeMbkj+Tbq2YvOtLFkhj8vXvF6JIzsVfK+R9/+FJZr0zravJ+EffHXKGc3oZq8vfHzLnbmk9nfj33HSpqNy1o7mU9yu6JNZcQfn2J1sXGM9lWZa62HrTTDmdhAajax88X867mZ8LnqpbVYZjtiAE9nZ1MAAMB+AwAAAAAARQofqQgAAABVDKeuQP8p/x7/Hv8l/yr/I/8o",
			"/xf/IP8k/yP/F/8j/xT/Hv8i/yn/Hf8h/yf/J/8v/x3/HP8Y/yX/If8c/yP/Gv8n/yQeC4KCggtJA7COcgCAABIAZu/jJasA3Od3rIpUJGpIKZP/T+qlyWVf0TicHn0MVnuPcbSbE/zHV73eP7r65fbHJq18+tUXbTy6csHnv/1f5jf3cbNo93oWTx7dXPpq/L9f2aexufTt+aKXlCxtO90kdlzntHR2bzJeNUkq0tv6K8nN",
			"QPiUu46WqMG9ky+7jbUmtM+8Vloz0P+uWeTsxUWPbpV+3gDIa9Ubel1blpRiIaakU5ZQDTiSrCySoZUlPuf0WA3JYA5KCT1k+5Fx/nH+l+/XG7UrZGFbs0xDXOSzEusnZsy8fbutbeeSf1cuj4SM3BwvpXX4Nsby+9WC5Uc28wMF0idtNZlC7/vq1GrMW3R2UCwD7edvdGfmhctOrYURy3KyPJ6ZcL4KAoACGACYRzkIYAAD",
			"AKsnKn91XRyDV9IZQkaNz/5/fB2O+h8mkcMhU0HzRexv6z+e8NTHTy3+cusP6fm9J/3uJ0azw5tkftEnP98+etB3w+jN6IM33oTh+sykt78kXm5cr7o5XFN1D1VfG6XJnZTSEjJ93tIQeoiIi1DdIyCE/jpW6490QIbbY01aYTlxbY8HHmmj7/cujg//5XVk3scnW3+9pG+LKR86ixfv8fKJFN3w9Nkvuxp2lB0qcTjwhrZ4",
			"6R8QFfXb7onIVu2/ME7rs4vV5VmXLGKZv4zkfHHrqKjisWUi7AOLt5mJvfLOVwhjuUsZo+5hyxWKJATmxHMGNn8G64xcxMu6XOkqpIqTc1QKjF/fCFQiZC9aDv7aAYKCwALA3LqBhoLAggJMHuT/48EbpSGllFKW8v8faZ/unS1ec4ety2nhVGtjLbi4klY3LLuOHZ7dTb77/F8f/OyvPMqrv/p+/vZ3v/buxav+4cJNn3x6",
			"G9c91r80b2/HXn0pl0ybEurnYni7X9jpfD/lzydxJC2Ozbk6UzJcw1nnDif9IJJJ3/FJtqx+IV1T7ibxqeEcCSMjJXNZE52FOB7nLOty3r9VQOwry4uQ6MmhWzI/x7n8B8D3gozor/zkNmWKzG//wN4eCj5rJmlvNqul9qpq6t3zgistzliT/fptsKSfv8FwfFv2Asmfiyq7Fl8kozzWznnlXC5y9l/J4st+Rp7VN5aSSH9S",
			"tLNknJmCWlTnXSmtk+SHB/7KgQIDGACYUjlQYxBIRIDVS+F3Kz1vHNbvqQpgTUNKRaKiIP//edWe/qk3Fv5cX9X2l17MzAfnAznr9vDn8vel/6/uD75jqz3vzV/ml3ebtyd/6XePh5fj5e27iz68aOQj+cv1/tL8mni797uopqFd93VFvf4f8iZHJqKveyAUErecOmH9/yGcnRVSqiILU7I/Z+W+BHSUtXyl8S9FaW1DIkhJ",
			"MSyvDDo8kxy4kwFU+HvXabdkOJLeRLf0aUR828FStZLR1zKLV6+Smt2v4THrr72yS9n6L5O89Th/vG2pG/rjqf2vnp0vOktMpqr7zGXv4wbv84nvuN/WOWp5pXTGq1+i1lr/rzMmkvK6M+ZWvtrSMxS+xkVrkXmomo1LddlROQD+CvKUBJGB1YIVplIOYhhKAAJGTF5ngQM4hPMeGk/xuLMD3MOWUgopJSr+J//GYuarL4z0",
			"Po59VLlULu+t/LWWQXVy9PNuEhrevft/OPp7cE4vJ/P/j/n5w4cPRzvujR5ftxqj66MPddKliJ6PHv7P2Veyw/p6aW+rXVfMEX073ZAXZTmVs+QMkXQ7ZK8byURf80eUFEsIjBqEdt6rczUn2uhZlt8aOZcqUFvzvHVIsI5YkplT0vJVzMrDJQtTQxvPT7oSEQmJNhGxX40KFte1nSsPoqoj2Tfz6hPx6t9HZd4jhRwMZJAz",
			"kZ9yxi1VeTruZRVd+O18/paMjlUy2JGPS8Gq8XWLe67Q2CsdOpNeQHr7VBnffdURcelyFn8hVCfcIGoTt6pOpgD+2sEOAhgAmEc5iFEACwDb9RSE+SxvAd48Hq8CdsOUUqJSsv//7O9BP7fNi7fG7+WVcSNH8/HLXshUVV5Ut95uIwk/qw6Wq9rVV5nKP4+es8x7XzvcZfuPHn8affvVZrNoPv3Ku3Hnzr8rl3KfVyF+yeNT",
			"WZf/5b8uz9S5QbXqEXJ/Tp+TXow/JW1J21ZoE/HT6lFRqWocIKOk3b2DiJ1CJFN2RWN9uOgkYGNCOb4gmUQX4iHoRBCGhQ7KSRcuw+seEA+9Ddg92/Orpv/Z4XuJjCojJmfy0rihMd9oVUU5/2Cqzx91WBfffkoW2xqp38oWD3/E7o3/RlXP2i7mf2/zBH6F68lgXjJZJQ0qkAuHn8q+L7KKNbrUtmqmIEPi5Nd61x67oQ4C",
			"AArAKYfQEhAGDGD1chXe6nRSOSzv13zzHCg65AemlFKUsiDcs/8+rZI2zuzpPPracu/d3ZEeDub1tMEX24uf3W6wf6VkNXX3cTF8+Xc1vG3fcP/f2niWe907eas09y/uj/7SHtonv/x/OLYiNmnb1DJHVzo7Ph29/m6YJIsvn/2zTl1/J5NXMrHoT6JkJEHpDpeqT5LsQKb3FnBLHkvp+KnC6RnmlA553QiQ/wF00E5UiiT7",
			"1PmAiNat0kCcWRP6tqeZK0MO9Lj7FL1X+WLe6PX+3MxuNP+wdfVWtSkaDi/zInlLfjMo7GfsqvKeqHrRr7zYqGS/ng27oUy59MlgzdihMJL3t7ra1bmz6Ca86P6XfGm968ho/kGmpqlixVqnNQBe2iEABJAAMH9qEAAAAABeFA+quclhuK9jSqmlEFE0Sf7vF6PmEdcng4+HWcFbFSsIXv74RVrb/6+dDMfd9Tjva2rsyn78",
			"/lcdteJ9nzbfzl5MCDdvb1//Pe3DK1339q2c0zSXp/BaTo+8sjdI59T8PZEUb5P0LaGKTPjeJfnzmSNIrmXZjaNdFGoLHpLhyzBSIqSkzLnYW3wBJ9nlwK68XxTqXMOCCff/TBccqK0DWeLVkJvq/YWp47p+gz0h/4ptBvurcp3F1tWYO8xi3DvVz6ozyf8urzNdHBuX/2Z37OvzbC0J9fOKUixmec9lgnWznId5m/mWKW1t",
			"+6wje5mBqL3atvztvD3eM7E9XzJ/71Fs6kMhAf7qwQKDIwFgHe1AhkEAAKweBTV4Fb0omIfHWTCklFIIIdFn/x+czkTOdF14ex981LQfWxm9BssfD1cj9t9mDi4P+h5+BvvlgEHNl34e9Gd8VPzDFavD/45HD098PU775eaye71OXl2+nPL1UBV5kWLK0km33y4QKhxJB9ip8AFJOdGJgcR1N6Qc51OR8nSds8n3RyAnt8CX",
			"YwFi2k5ETBoyyaSEvR/29ZU+ZcgMKmaw0gQAMlEmSZJSxPLqILrbeJv9XymE5cTw/PG7qtGjhiPP6w+dyguZopwt1mx79th2pvwUTNfNGBduyqY0jVQiNVc0KA3s8GurV2+6sr3Z0vlzXZtKcqoBs69YchKL7cLe0l0Kpc2Xbsrxud0tVzxwvrmxAAYwIGDNkKnhAAYkAID3OAr/NRRrhcSroCg5MhwJW0oppRBobpIj//nP",
			"L8h+npbTz1xUPZxVncPXMhvON/fP9qv1n4Kw6fav07nvX9P3RXP68mC7VnR626BdZ3n8/3Dqk/svbh7Xo+Fq+uSl0Zrn/S+/uJ+RftKnTI44vb8rh+sgHb0cC49mfVDSspGyXhginxNtEhYhKGlAnuR7kbQ4LksiTif95JJztIiJzOUq6tpAcA6U1eeNswaWE3dss79OWW/GplXsOn3y1aL7X6iV6dGK/+6plpWUhhUy+zJk",
			"jpnvB09Z14RNcsdg9N/3JvpLGvOmFUZzHb/abIQdY5LZVEaGrOvR/sJFvie9lW1m6FSLFQQpeVZ3NxVbhOTCOuIcvurBAgMSkLBmTu1QQ1EJaACrl0PvKPzehz4p8g6nqwgOBauQUkophZiw/wvv6l8Fj9GZP741uVi7XVv/3+/7v5+7sL879MPRBXXa+9evYWP/q/7oXZxo5fx7+nseCV84i8+R7NvzePji4UPnXZW60/vv",
			"ykuekL7wbmf5lPusZzhJp5ofhF9K5dOXyxv0OfySjiijir5+PnTwuYyvfC754ZKU8kTZ5ZcRyXxQS7BTbyARPgK55DZWZkRJ3iFLaCQkctm1jIy4/Tq/V9b4usGrKN2LD4zllegdLE0UD14Ke/OIS7FMXP7QvSqb6LCZ80lkdavhrCmM2+14oi2VQqI+LFZsX2fiFs6gY3QweWt/Z111nWVNCrlOllXQ8D3ILVcMdgJeykEU",
			"AxiggelUgwUABVRQBN5CyffAr1jy+FUS0xBCCiGE+P/fnxR1Vpk6LRrbLz9OG3vNU6gxzGXt/vnBS/vkoeCdh+nxnt4LX/MXm//hZvauvXvzoZP63PP0H5v3+3bdlq/8BG+vI8m1CUlTpflBmeQlfEKHT39Jgou/+EqSO2zO692YHEqWDNqVdp2ke1IdVZ3LIDmvn4qdxpVF91gW/419i/uGNVeckbhclxu2wa+th0x6j2xm",
			"CG/e7GT8c76xqCV189506ee7sBn/s4vc0vGY3d/OjYwFtdd1bp6f8p4bxA3+hHBS9OK3Tz8/kaL9uOISQetdfLtIJ6lnv/Cedq7+MncU77vkcn/MdTDXh0TsjOUsDn7KgRBDGUMBMIduAMAAEgAmx3GklFIIKWTyZz+Zfvc5+d2vX/pQHE/+aUt+/+Toa566/f/6y5OL1//w+//pt4w/eerl+sXjf/J98o/tOn58MdZRMhYr",
			"X3z405m/nL2T89V83Hk5se/Y3tzHqtXQTenRyU7OfDI5/l6TDu5OKPe0dEp9J5Tq5b4Inf7EnFC64ZE/HVMjWQ5i0THcSvoT1cV7KuWlK70J7ytLKicLJqLkwOllSWxJnKSbWY+ZEVyG0hFI76DP839q+8NUCktqudUynGfaLcyUZ+575JW0X4vcjYT6wfqZt7hxO5vghj6hyBlZvfn+Zd3/UlS5+EFqoelB+MnbXkXYFaI2",
			"SQtxOxEntQHxg9kM5cGQmHFeAvkRXEgOnroBDANYAJhTNdhjAAAAF1SJY5VCSinK//8+sr2tIuMtj2a69STi9k9ccdU3PLXinVff8F9nD+OLrz/91ZJ3z2zFvYWjp56b3Iv4sxc/fiqs+KvH5/Pk+9V/vt51L/XRvJ9vAiu9u5Kk/nsTgagS0pMwEUhItEzRpjP2DUkU9b9NujhZp5ZXxBZ1YnbzcMkTNnrd25EJWicx0svH",
			"V4Z/J6f5bK4UGpgfbyyZJmU2UUk+peHasG+pnV/roUgklh0s+WUteUMsvwxeFpeOlormrpYNljiTqdXt/FXDs+SPpVnxNO1iZtV/o/dizDriXirLQ3FZFrt4Km1SBanxK/O4YafBG0vhfmOJqVGLFPzjfWipTQO+yoEag2JQQTXzaAczCo5EBnius6AsqT2N+yhGgdWQUqJSCEH+/83DB507nj4tnWX/GmB+xuDHwKnWFkWj",
			"h7GbxtOIfnf3f2T+pac7j7Nn/xLz/3S0+w//uvCo8dXtytu3o83N8NVHl7rRhtYpoXfz6UqU/ElUSCKcKJNOSDrkqYG+yyiN7lK+a/7kpyTreGiSKanK1gaepBtCN3tPUJVn8PmRDJ2U9CPf9TmW74hkPvAiUpJZPWkT9pNYHHeQZcfIlh01WXuV9aG8f+oRKcUZXXLW+sntTflzT2T4tS+qepWsfC1Xw42XvyWZaJ/bEebG",
			"P/uYz5rqdFUmpuffjWT+BrGBmlHGFORUK+6lb+u1bQ5TyVSFinHMfqXlgDh+ysECAxgAWE8z1AAAAAAvT0nBCwzPf7oUTlZDolJqFJU/++ebJe0XHf3Of33QadMZGBjXR4ODy/fTm/Pr06VJsS/v/0u+T6/2/+M/d/PH7bvZ8f4P+uvvNvFqf956uT7qSyPdd39ztle4HALp9HcesuZbGmITaXNZt5d0PquXjsRrIw4pr9+y",
			"V1iKu1ERUu6aA3fTeYG5hswndGtXop/1eUGI/NeqPiu+2RXG1r5oNEpPNzK7SGS36SSfkKQOcMkggDf01XyTb3jZk4X8uuLKJ+Jqm7Fc1EWL3xUH2Qm/t42bsjm9fzqr217VBEF+6p97GWOWzHo7O6ZDMc9UlvNKAS/azcXeRrcMJFA2VcgvlgxN+ia33kRrEgYlVsa/3ZgJvqqhEgAAAHx6oGAAAgC2t8AbUfNchbObYwsp",
			"hJRSCkIyNkf+JzVct04pf/pLR7WZaJ/YdYb+Gqgehw/ficPh9/H3h0s+9RpnL78LX8WPjXV29i+Hl+dPDu9Wj2Pr0vrJ53jYiH18chSHtA7DZ8hbGpqyOFlV8rdfB3+H17eXskJ7hPWnL1rQKScR6PVi/vpTRfqTMnX2rewtM0mUjVmQaCvoIGCcy10lnU6UE5mSFojxlTiUTr9E6ErACSYl43GgnDtPMPYUoS14CYjVh/Tt",
			"MLPae6oJs3NDwhlUE6WlpLDYqLd/XplF8+m/nXVZRp/791Kq2hqyHOimiEWOmYnbYROa+mMv78tuy0TSyMs2S73dLgv5xZvh0hgM318yuTq/9C0m/ZYzWAE+ykGCAkgEUMB02hFCQBgAYDuOjUoppZBS/P8P879/O/z46y+f+7yjJF7tw/jT/uHm0Zut/E19+v6XJ5y975//9qePM390/uKuy1/s3x2+He9vHYbP/v6uL44i",
			"Xmwd4nzru897Gw83Z4N45P8x3f6SPPuZtarVZnGyIPU8glQzs6ZZvsvlTpfrXuSO/5gQHYwEGgmJWnpwjug/QsgrzeI/+TzBNuoul9YTvFhKWU4HTiTO29JDCOqUCSPAPfFq8kWWTsVjX0NudXuRmfrFYur8rxaojev6m1cifj34OZeNbe/rIJafNjt9X/vdkiLMY7FLm/yUqFrQoHrr1aiVdlyNFO401YfcKkvRJD71/dra",
			"7MH7z9rMtUubXQKxAX7awZoBSABYMzsEYAAKANsFp1d6dSz+BQV+FdhSSCmllJKQ//9VND5BLweDr12H/h/f6ui6f75fHrqth+3LYN/L72eT6ZFCfYvG7YubsZ8v5V7a/hM7/ulr2duxRy7i57UXZ196ud8jTW5CQn9cVEsKlqTtntg6Tw+diDkZGb3qVa4tp7y8ZKc3SUgNnpBANdF/NwTy6cL6I3I45dsOyv1+8SerWFrJ",
			"ccoiAJPqh6PBsgHuQGbh70t4PlkX6fOSRC9Pinte/7nagfy/WMaxJMLss/DMi6uNxEL1v+ESLrY3qrgc0cm9ypq5bav3v7Cy52ISH0qxdXew1ML0JaXIxaoKUa5GoeNrYRBnJa3sBBx+d75kxBK2+dCV4DdXtxTLHh7KgQIDSABYQz1USgAFgO0tvk4KZRYKCpWvXPAZWKWUUqJCJnXy/1V/9+3296Dgev/7tBMeln9M77Wr",
			"++FhLt96f9U9nNz6om13Bq61d9Jt889x50HTY9mtP/yTw/kP71Z+u9/yt/3ol3UcaZy/iC/Zl8QyI3p93US3E1Gy+aSkkkoS3mURTihZTjKip0/+SVDWCEny5ec5oS8L3YyRJKgx71wyOXEnS33HM2t1U5KyRAQM3eOYxGhx4B49O17n7FrIDa4MW4zEW2PN9iwRy7/2DOqa7rQVmtRiyPg8i+4NXG6oMLwlFJZvFF7ywjRf",
			"td3o33+hLpIx6++U+115JHpff8WMX5fLjg7lbHgxYQjRWM6yAGFlvdQZ8TT3kbiCfopnh4LcAX6awQ4CAABEYjiAAQGABbxV6ZP0UKJQ4LmPPU93ZEoppSKkQD85Y6/Vp9v/7mT1xf6/N7c6ur2YKXj0/+G499V9uG3Niq61p/fx9+5vxO/bo84ebbs49xvfP0nGbq67+bR79X3sr8u1+aWbJrf9k5D/bTxlUtJfi64y0RfE",
			"n7biezJujo1ASe4vJ7J1pA3l1kkgdCF+ek9PqeVIDDEde83tDSTo66CchQVAEvo4lzwmRgilEYlq3UPwFLydVXumtI8cGVTRP3VSSLke2pfYkt1w+jUVyvPDJN9TzNiEwTRuduR7+/zr2alC+aRjn1e/ZZP7Lkd9b4cUvkff/wxVp+HookivzdBmwA5bNi7GhML3Nuu0/3ORcXbvyEkmddoODtcjPmcGAJ7qkZoCKADsywsG",
			"AAAAwHPe4EjVbXEMQ1GklCiKEsbO/tv/1/GXV1/R6aWEv/lpeLs63enXPz771dnfuMi7dOS7Nywcj/rL6uG97/7478P7Tn38Zc/+/eWY8xhOOF9/irXPfN+m+XrmdS/Wen1fUtotnVwuId99Nr/bspLxv7D7uKaTxPUWoBI8rO9M55bMx/GP8HmhuzrZ9IcrdPtTcunkfX88dg9Jv9Iz6Xmo0V+WnX6BQ/Sk3pQmC/XxKjMR",
			"O3oSL/4jmS23Ax2SIy5TsHQLwg5ntvZXMOM+z1xDYDvT7l9u8bO34Eubqmc5Wiq5xfyfJa//TFWQsN8Upf/ZUvIvFg/WL+b+/yoN1ei3dW51EZzvJU4961RXy+CCq5IIGvHjVZaUylg8x09NgJoAvplBgAIAAGx+oBQABQImrscHPNJ1Hs7Jy5FSSikEmv3Z79v/1cTypHz8Wo7UJiuK/gx8qzvU6z7vUe8+9r7hX5+a/DBW",
			"9qmt1V/ecX3Fh+PGvni8Hv54wtkP3VzExpO316Oxfzl7Em5HD+uD0WYd4ob699KVcrRvUQ7OYn1+x1G9kvTRl5DI6SdRHmiUsyJnzZdfLumw/8GqxF74aGRLkSTukFgO3DtY8O+tI5ZzX35dB4yIlUnLalNLXJ9EZtzUmFfrvf8vPrburW6usDe3es5ejf+Rm6ujvNqUc29llfEfU2X1xn/V1W1n52FZf09/9pAZZzrNzKjH",
			"F2tStClIV211HX50puQG8caHP97ulDP2dmmannyt2R9yagDeiQGOAgIAIPODJQMIAHieglPzv05P8bZjdF6rlFIKFBVo8v+bstd2+MVekhdfCZtru6/39n6CBnRw/0R+dTH++2Jc/D3N/dOSe9nMF5Z5dtLxVTcXkVo96E288j+j2S8zl1ZeCufX+1hKrEqvplfCkiXLknOsIcG23EUCDzElPTpLX5IxKo53PxFEOXymvyvh",
			"jtJKI8AZ2UynZPLkOxN+avGx9Tqcko5hN4MMT+iKk3g6scWpu5cKej7C4dj3Z9ajVdxoL5JBI8z86ThrecqIRfL0XuRnJ4Ort9eeZVzG5+ufem+okl75LBaTb9WBf2Wv/UWZwvplFRu3NhjPvddEBkTmilK2bN2hma/ft8Y2aTNScKfffTXB3kUA/umhkgIyAGBvfqCWgCiQsOV5FV8ncUThzLIAz2Fx3xPTQNESrdE/+Q/5",
			"iL+/6bdxvlT9Pzz/dMDk78ct+Btx8bOUu5h512hRcNL/cfp/oN+Ev76Yv7Y5+uT2+0uz6zf3Kj/ZHL+vdf/1+V/zuyR9hqbN7esr0YNjyPG5Lpc+Mc2+LslCr/07PaJyU52z0mVVaEMuxKKifmpCCQVnPoQrRw8xD1baXXRjWYBdof0pSOi3K8AtpWtEO6y20eyQkrVjvdTqy7poHZqzXi54Z49s/dMPJmZim73Bbldb3feu",
			"etkXnY29//JVxc1m1h4FX4/YZQtTdiGzK//lPEw0eFNQN++ME7f9SSG/bmpnVrBdos65oEP+n67R/unBWgDCQcIQdxNEnQRoAPC89yjianitrE4eQeMoWypaSCml/P8/vn30Iup/TTvt5ov2dv8r0NvmtC4Svn6Gwcwb87eH9bZP3mof7q4+LJa+6bt3cf3KD7+bG/vhyfbYyrw3TzusE7NRH8Z6tP25SeJ5/exnU5Dyd+uT",
			"5d0ViVFyQfN94/x7kDbVeoV811qeSYQOtf++vxzR0zz52Z81izZ+48i+cZDoOQdINpgouUuSA0DJDLEl/g55hEmWciTsl+aVJmTWa3DEUjcuY/Wtq7cL5XVcpDCYjBs3amneqi5nxM3znSRZZwdR++WcflLUT8aYWNhOMpOdiZSHzNQhoa/3TTzWjILfb1KWZ3hIvB+XMitBzaBox1bKzbkukGYiZ/HPAp75AUxAyAIR5DsJ",
			"gkwCogHA5zWFIt283FQrdMixSkNKRaCo1OT/Jw+Tp454a7dbD35mHvtWIh9fnaexChIHO+nfw+v6H6Ljhx1vI+7l/LM/c9F/8i+/evqpjk/44mTOOupo9eb1m2hfmHf910Yo8dxIgdJzLJZHi36Tufyg5Hmpt1493naZbXQtXuS7wae1KInyMganA4RKX6ZKkuhBElSQ/n6FfOwrcjO8lz4xlLIQnP0F/z42lweXvofF9wnR",
			"F1jSJE3yIw3f999nf27eyGDYZBNvMmvXZ15vZwf+gpm3u1okVtymHK+p3daQqb1VYq2fWtZZSiGv6InDuZ/A2lvRM7GU3JsvnNl/inKo0F7MymYTp8N+sbbd7CIlqF4sA/75EVIAFAC8xRACEqADwOd5OO/VNZ54K53ClFJKVApUzLH/X0yrFU6nly4aH8M3af12rXf+f1Ad+e6oOz8624y9f3ji5X7ZyXv3TX/af76dzVzq",
			"FzX0Sz/J75r5nY3fcjmmj+S58dVL/0nI7iSnSEy3G3bAOSUzCerSWEl83wcOSWT9R3RrUgrqvTKz0hJ9fyiZmqT7x2t5vtJDfM4ANaRE4vw9IsIwSVg5izPeu6xESYyFpZsgoZME6816I5ulMTNU8rxYOT/m6tdRlmG0CkVYxZ2arbN4VeVJyhE7LE3zVgZ99m76u5C0aNsyKupmfJVU9IlvFbcrrN0rf46KVYi5IoeJ8+oK",
			"XctkvFnfmSnn1TbqSajO/5viMAJ+CaJaAKYA4K8EUaohdIICXG+Bv8kCBaf6/h3yvh8nHqgL2NKQUkpR/v//Ag/eqei9v+z/+qv/l923wx/nr/dH+wP1677rqa+PbfL7H0eLoxf9ew8f41FTe1viYGD+/b239fjxxux/R3EvvKP4pdc/z01a1zq2C5eCPx3uOINu/Au5lgQPgtATko6W1zdwoiH7ICJXEjJGMB2x7jwqhwlQ",
			"1hlSdggnc1JZxr1wxAtsZ13znRnZZ+Od7gc7IZCMS0qm/ahx1RlKOdW3vXl/+SN5c1WD33lzDPv6481fr0c+SfZj86fP6xBzs6u/xUhKhEHR0KpuP1Yzpbgl9/qF0f2R8w9nElmf1fIAtcrrikUhZbhS6aukpbr1ZhPKfwXzW4rJAJ4JYk4DpkABoa8yxIQEwUIABXxeReVPMShxWE/t3dQcypRSogItRfb/dyeXZcWu7/9i",
			"9YD2FasBfb9uLnfyyenu7f+j0LVsNVYlcd4+Xx7f3/9wOHr904oRw2++oHH28/D/Nv6pVD1eDukmNxsl+vZ3T18X0kP0evrQ4yZ2OQwO5B7BgsB5XXRHJr2X+KWR6aBTI3A3XZ3TIT5c2pTdpRzy5Qks6TsnWiDSUtKzyEZJLAkTelvSs7Mhsri1V+nRfvFKNj0su7yrELW8NDPuL99s28XRxvCYT5fGtWVmbFRkqhg3s2S0",
			"tDQzOb724zLrSnkVJT60+XodTf1byR+WUH/+OoapaCliTGWVTcEaS9V/FK0a6o5dLjIAngmiRhOICRpwJ0NCaoAJAM/xwLsqnLbUihQSLcn/z2M2un/4OdNq8tv3bevMt+l/3R9uxv+Lr62c/een4viu88PHOfOFm8NO///d//sNTz9n7c6lrUPMhvvx3X3xbj2P/f7zWl9GGuE2Hm02iSav19+b11HK4VLlLVuSc0+s93Bt",
			"5VVviary/r3ugiOzuER4+/LltTSxS+brzhJLUF6Y/HLku9KDqSLYav5PIOXEXX/XjVSFE6+Xl3pXRK6ze8oscW9EMIaujD2rNpWnLLKjwqx1b8Hs2+2vzd/7V3Qbu7IukIueokZFkq/IM/lRWcsQ/76WDOasn1Bx5ipq3d5QlzZVZo6qCHNpqPwT1qlC56XYp7YJDH77JLMu5R5raEpbTvRk3+sEPhliQgOmgwR8iSJINQgO",
			"EsDnLR7aPV5Q4B534eVwzoOCN1ilRKWUQsif/b//1w/M09v/a1e/Wko8a/1ePTlb/P5fFybotKOvzmK3OnN3+2oe3tcKz9a3LyfT+YKBSRY8jPXVfv1Tr9+3utmyEA+duX5bd0vvdnulHX8jyRoRMVHqTlyyR0S974Re3H9UW7rWXyW7qWNoeSM5S8lhp+qQQEPIhywlXCaT6YEGd85+9+kbI4GUKZufJNsIzkJ5G1KV6wQ5",
			"WHr7pQsSXMH8z6W9/bp5I37CuMGorfRk8Obx6ahfUsRPVtdENnPRL168f2On2NE60+N0nhdbd8w6DYdNmAbV10ObrF8pahianWdaVFhpf6BwbtBUKBfU7oLlYmNiWD8fT2dnUwAEgKkDAAAAAABFCh+pCQAAAH1Qb3kV/xf/Ev8W/x7/IP8y/x7/Fv8O/wmm/hgC1ECxQMAsepMh6Q3AAYDrpeCvqIDfU33+bl4PtpRSSlTI",
			"k9n/BZGlo6O0OltJWKpdSZETr3jmJffh9vSWguTDw/6Bx4+rTG8vmuq87K5u6o7710eH+UK/dfvVxeXNbPeddUdcF/uPPfvav6T6ujGZlA/89EXvBEEceqSMCgD6RflEIpGRyd86Gy829Nv+fGlfXTo3JDoZiK6Vwi75DWR0YUvN4S1Jla53QmoOxwF6ejATCdXrP8s0uzecCjNp9N28UvhV1FrbfyxrTh8U85PkWF7759tD",
			"38MPD9u9uuQzldjtPXM6NzrV07OdvrkZN0iVnbdTq6S5l7q8gtaZDkhb59wqiI1kazUtCpIuSbIGZM0ZyQHeGMJMA0wA+ApFEHiAAwDP9cMReLxqYBsSlahEo///637dnmy3HWntcbCvnAd3XOZzA/u7l+f7bQ1/39i48vL/XN5c3/l4NjZb/esVRrOv4njzN+u+jcNzpRGt2wgvo+v8+r99ruWqPJLy7H304oEoiZ/EV4nv",
			"RfmdIIewVF5GGGuTF5lgIelyVj87CRHdlvFtvLItu186xchKk7sCel2J/fi+x9IVTZrcIye5LMbYPYdlmRcfStjj/6iqSvzuJKp6yVCdjE7Wt6vkKmPpa9hdrFhXy3o+N71VMjtdqKr+i2WS1u1EXdgVtFyKWShg5VZ8ZTau08CFAuL54c3l2YEYo1zwp81ZcpWcGVyBYXpNcADeKILSAxwA+AI9EBiAAwC43gIvjiGlIqQQ",
			"Ek1Osn81NT/9H7G9uyxrvmr3vdta/5PDpscfvX/c+OOLH2I1fvvJ072wzDPq5R2H6Zv3D9fj8cx36e1Zf3/v16Z5imP+XT6LsZT87yu9p0ND2GnLnffIuvIfEZVsl+Y7qnLOIcJKCSqT9Ea90sQrIt3SVA6SfFV7I4BWSoX0C3IbTkBIPTlrXQKmk/E7zXZkSCcBK5Mj1uUVBiNBT+8Z78r/vgtj5rsoVpRb7aUVs7+Ho/fr",
			"BvKzP64Oq6tEh60dVswOWSNbHLPK4rj037cYs4ptR7m2cM8c2tvV+TtfyFQKmWyuXFpHeCuqY72+Qsu3D1NJgltBBDcZFIwDniii1ADsAPD6PAA4gB0A8J6FVwnWNyI5hlSklFKikvz/Sw/TDtfaL5+27TAyqTTy3vvr91FC7LR55arze3t74ufhabOvH9z4z992fxEvHmduD+Fx9tvDk+u3n199ThzO6+cByR06yX36pyTZ",
			"J6eM70qnhCYZVbtIW+LhiB75vh4vuRDDv60UaV1Wx//rwjomU/pZVobRLe182YtATvnhpIs0ySCOkz4gDDpi44i7ZwbxJAVUQSIckHWG476ZIc/EF9z+dI0R598bqq3jnL1dVK3DVb9zgyp7Xb2Fv2gqLJ0i9bNVsaGNG5u3wve3HNu7Win6s4frL2ObwkJpJGvZ+8usB8vDyy8rbxCkOD0XnzG7pVl/FspAalD44KwAHuiB",
			"wAAcAOAORAAH8AIA3qTYfP9CqQDHUaQipRSoIJ+wfxJaCecFr2rttnARffvuaRJcT40Lmh4fxvXqsj18+q9uRx+6ePni8PDdT3586Nl4fPvy/YUPvl+7fXJ+59H5XYZxexMHdPSuxLDehRIRbYyIe9X529OzsLGWXotD/3MvWsy9kztBTpJuRkPwXU8k6f8+iBPK0PRKBpLznwClkQ2X9mIJ/WHGkKyLfNzLNnn/BO9TCis7",
			"v5z09frScYxVSHo02ta0+dRh8LF75Wdk8FPKf7k0KPZ/cp3Zdn8vpqjefaKvtLyz5xU+ITakcVvRsel6ZTZqbLXsi1rGRipSCCtZafntn/X1xv/bVDenSzd26WRxEWs6PwFphENwwAFe+BFGArwAQN+HUg/BAwB4OdSbqwCieO/e+xZRb1lwqNc3hi0VqchSCkL+H57tBnl8GBX9LhqXlv+P5k+jF53kF2c+GTeuvy0uPrt6",
			"v36rfbV+sbnMyd/nBzPWatPTx/p/YfeCD5Xxh2af9nn46NbReTd2zWXzKslX5FlZys2de51jdvOSOH+StEo6C3ndJFI8cg9yN3easixzm/6LutzTvqg77sKr/PISacEXH50ZFlZrLSeXvqsKJe9nsJPgKOc4CITeEJHDKcdg6T66sXM3Jg6smXLxILPPWDXxf9YZU5kf2S9vWQm1coqrLdoXK9R0GsuVRvcP5uoKRVqw+pfa",
			"MliPT0uMf7KWdvtmY6LaXx0Jzjp/e+nyTLUbSiOjeeOqMGYurKOnXSrxshHDORw4HP73EcAB3ABAH0hqD/ACAJ4Xnx5jPKfxwJDSkFJIIf7sY6yL4eg0Wnh99T1auuP0g6/t+Xx9b/nF4O9ytrgo1/v/85837/1L+/TK7r96d/fZ9/7U8C/0YpOx31z/m/56uh76y6demutKHsm6bVJiWUooMpKcdfoLp//wiCwlu6nb9JLs",
			"rkWoJS8kERKaNTny9CtL3q9PmUvYuZz0zOG2N++cyzEy6aU8+vSSe86tS7tVkttXUssToO+Axz8izN1VRl6NO3A4PaORwav88q/i/PBb6+1xr6LCvmehYvv3sN/dWV/91k3dJW9kVL5dHl6INuJm5plUn6mjRp8kV8k5lme4+5VzmVuuDruF0lVD6XnKkz9bcG69hrwAiSNhAF4HwsADvABAHIiCCPAAAJ7qfOoHHtQFJ6th",
			"SEMKKeX/x5sO7r+6u3i4+fj1apzW9lI9nNZ1f9ne8ph5c/t6G0/f3hke9+l47fbn2/j08KnG+49/vre2e+Uhunl5s/Yu4k5UP5HyVWlM9/HlzaOuiHV7TX9foNr8L02fFFQgLXFinYl09RKHRpHqpDywdkk9rmneKtfBs26iv5PTN93wrGScZEmSL9n/QaY+KS+RVhhhaQFAciDf9dFk0T0I5Q5wJFodc0BGK398v6J+NvOK",
			"w8ufr7I1fix/8pyF0vxYLBN2vOx8UWxCKd5cCoW5sIoe5OyYTKp+3sZyISMzR6pFehJA5kwBzaSQ6fIktaYkjj7jGiRgABBeBxIuArwAwB3IuAIqd9AAPCg41KEL3ndTn14eRxzqKp4YUkophYj+/3jO4d1476jVPnz6/W2yJoPV5frFU3vUuaquGw43g5Onx4dh82s9f3RUTpbi6T/EK19+tA/d/rnwZOzE5fOXx+bvn89D",
			"1599vCuXzM3l9LuEnTuROplTMh42rs+ZLFmfgfaeJC552TF6G/eZE/WMbrQi0EP0Poc4LZa/G/VEQA5KGJDBpNcxNkGnFOQQ8ipeW+n1xn+3Z+9tJ6CZsEp1rmR5nLhVeWXKqZz9+1D7bao0xfzLluRb+cXqh7a/7KfIMtA5NYqE5MMMoHfJTK3KJIefvG0oa84CSNlkGXAOEhgwAMkkAL4H6mPh5CxkUAj2QGPvvNABAC8+",
			"vxIv3zyRl8fxijphG1JKVEgpP/wwxGDdTy6uz5pf/+a+Paj1xtfD9Klwclik6eFi5vy38Oj88nLw3cHH6tre9rd33fH4xW20o1529Pndw4u3wZ248PDoUj19E41GXrWS1OPoX0SuSM5JtssveulwDpY26XV7zZR2BJm0sf4+lqPTn45ychtZodgseldXnbg6zhnTIBfrLqZTJnJPxE5MC9S69+2MOdoccjYBIOUPWU63X5y0",
			"ByfnSR2s7urF2b1Jjtdxiyfjp6JBdiFmQbcZ+HGSnJM3svmSEJJxu0tNQEKDONgAyZFIhyAAB9AJOQckcAhwAL63eV80OwEIICVv87EVHAJgAhTHKiUl5BBgiDEGAAAAAAAAyOl1e91zGlKpx//PFI/e/vipjXWdc/vxr7+8s9eI8UXHMcxOz6PDS0+9//ji/OLspfObQ3OkvztuinFIXS7Z3z0OGadtzpy7h3Oc45zlbn/3",
			"nIW1uKbQV68v7eF430vOATnzRp/LywFnSKdcB5gr58dBfmwuP3/SKZ9HoAEOoAEDkAA=",
		}),
		thF = table.concat({
			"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",
		}),
		zapN = table.concat({
			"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",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAEOAAABBgIRQasiIAiBMA",
			"MDgONA2aBs8DOJYFz4PnQRQBjmXB8+B5EEUAAAAAAAAAAAAANM+DqkJV4aoAzfNgqlBVqC4AAAAAAAAAAAAAludBVaGqcF2A5XkwVZgqVBUAAAAAAAAAAAAATxShulBduCrAM0W4KlwVqgsAAAAAAAAAAAAAAAAAAAAAAAAAAAAACAAAGHAAAAgwoQwUGrIiAIgTAHA4imUBAIDjOJYFAACO41gWAABYliWKAABgWZooAgAA",
			"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIAAAYcAAACDChDBQashIAiAIAMCiKZQHLsixgWZYFNM2yAJYG0DyA5wFEEQAIAAAocAAACLBBU2JxgEJDVgIAUQAABkWxLE0TRZqmaZomijRN0zRNFHmepnmeaULTPM80IYqeZ5oQRc8zTZimKKoqEEVVFQAA",
			"UOAAABBgg6bE4gCFhqwEAEICAAyOYlmeJ4qiKIqmqao0TdM8TxRF0TRV1VVpmqZ5niiKommqquryPE0TRdMURdNUVdeFpomiaZqiaaqq68LzRNE0TVNVVdV14XmiaJqmqaqu67oQRVE0TdNUVdd1XSCKpmmaquq6sgxE0TRVVVVdV5aBKJqmqqqq68oyME3TVFXXlV1ZBpimqrquLMsyQFVd13VlWbYBquq6rivLsg1wXdeV",
			"ZVm2bQCuK8uybNsCAAAOHAAAAoygk4wqi7DRhAsPQKEhKwKAKAAAwBimFFPKMCYhpBAaxiSEEkImJZWUSqogpFJSKRWEVFIqJaOSUmopVRBSKSmVCkIqpZVUAADYgQMA2IGFUGjISgAgDwCAIEYpxhhjDDKmFGPOOQeVUoox55yTjDHGmHPOSSkZY8w556SUjDnnnHNSSuacc845KaVzzjnnnJRSSuecc05KKSWEzjknpZTS",
			"OeecEwAAVOAAABBgo8jmBCNBhYasBABSAQAMjmNZmqZpnieKliRpmud5niiapmZJmuZ5nieKpsnzPE8URdE0VZXneZ4oiqJpqirXFUXTNE1VVVWyLIqmaZqq6rowTdNUVdd1ZZimaaqq67oubNtUVdV1ZRm2rZqqKruyDFxXdWXXtoHruq7s2rYAAPAEBwCgAhtWRzgpGgssNGQlAJABAEAYg4xCCCGFEEIKIYSUUggJAAAY",
			"cAAACDChDBQashIASAUAAJCx1lprrbXWQEcppZRSSqlwjFJKKaWUUkoppZRSSimllEpKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSimllFJKKaWUUkoppZRSSgUALlU4AOg+2LA6wknRWGChISsBgFQAAMAYpZhyTkIpFUKMOSYhpRYrhBhzTkpKMRbPOQehlNZaLJ5z",
			"DkIprcVYVOqclJRaiq2oFDIpKaXWYhDClJRaa6W1IIQqqcSWWmtBCF1TaimW2IIQtraSUowxBuGDj7GVWGoMPvggWysx1VoAAGaDAwBEgg2rI5wUjQUWGrISAAgJACCMUYoxxhhzzjnnJGOMMeaccxBCCKFkjDHnnHMOQgghlM4555xzEEIIIYRSSseccw5CCCGEUFLqnHMQQgihhBBKKp1zDkIIIYRSSkmlcxBCCKGEUEJJ",
			"JaXUOQghhBBCKSmllEIIIYQSQiglpZRSCCGEEEIooaSUUgohhFJCCKWUlFJKKYUQSgillJJSSSmlEkoJIYRSUkkppRRCCCWUUkoqKaWUSgmhhFJKKaWklFJKIZRQQikFAAAcOAAABBhBJxlVFmGjCRcegEJDVgIAZAAAlLJSSiitVUAipRik2kJHmYMUc4kscwxazaViDikGrYbKMaUYtBYyCJlSTEoJJXVMKSctxZhK55yk",
			"mHONpXMQAAAAQQCAgJAAAAMEBTMAwOAA4XMQdAIERxsAgCBEZohEw0JweFAJEBFTAUBigkIuAFRYXKRdXECXAS7o4q4DIQQhCEEsDqCABByccMMTb3jCDU7QKSp1IAAAAAAADgDwAACQXAAREdHMYWRobHB0eHyAhIiMkAgAAAAAABwAfAAAJCVAREQ0cxgZGhscHR4fICEiIyQBAIAAAgAAAAAggAAEBAQAAAAAAAIAAAAE",
			"BE9nZ1MAAIB8AAAAAAAAFPCp9AIAAAD4HmSq1lNRPj5ATFZPPD5FQlNYU1FUVDxBVFFTP0BWU/+DQkFNUFD/bjlEPjxBU1RRRVpNVP9v/4L/hP+BUlVLU1ZSUFhUVlZUUFhPUlRUXFZQUlpYTlhUVVNTVlhSUFdRV1dUU1BaWE5TWlBQZlZTWFRTS1RUUlFGU1dTUUpPTk9VUFVbVlZUTlRLUFBOUVNTSVZQU1JcTlRLVEdM",
			"U0xTVFFTS1JWTklaU1pTUFNMWFpQUE9HU1NQT0pSSUtTVU5US1VQUEtTS01PTk5TTU5KVVBVU05TTFBTVlZ0Z0KEAcx2Z2YM7dzzDsWky71Mzqy18v36yC/vuU3/ft17/X57uxnb3Xj79+vb28VFv1zXy3kcXjs/79t/GarjH3Vra2y+X4bce0rZXLRQ2v/PAHxltgRpGCYRAc6zeow9QjMzxV6MX3L1HztoxuHN3Zvk9fG+",
			"uk2O8ZC+/fL92uHu/fVxftHt+duk+UhKhz9p2hi/x4w/kWZsmp/BEJf0q9jNFHRpShTIb019RHCe1zwTRUAas9rvtIexlfTxj/cP7+T9/rr1GS2NRD9HzusLn7/zEfI+dWSvdOdyalBZ8rEAbGvwAsjSwhioHyBOULkUPRH19XVt/vvaZz19L3o95+K3p1ve5+L6yf8dWHYR27wWc/WpSsZ2xacff7zeeAFUZz4KcirzScj9",
			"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",
		}),
		zapF = table.concat({
			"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",
			"AD4AAJAQICKimauwuMDI0Njg6PD4AAkAAAQQAAAAAAABBCAgIAAAAAAAEAAAACAgT2dnUwAAgHwAAAAAAACETgyqAgAAAB9G1UH0SEU5NzlGRv9ONDg0Njo3N0ZHSUlFSkpHSklKTkRCRUZCSkhKQEhKREdJSkZIRk5HRVBHR0dMS0lKSUdIRUFETEVDR0RGQUhFSkZKR0lJRkRNRlNDSEFJRURGREk/R0hCRklJRERGRUdJ",
			"QklHQ0pET0lPRkVGR0JPRkVHQkRARkhDQUFIR0NEPz5HREI/RkNCSEtQRDUyM0tISEFERUVJRjw+QkY9N0NHQ0NCQkFCPT4/NDUuLUJDR0Q9MDM7SUJKTT4vKy8zSUpIR0BIQThEQzBVSERKPzMsPE1DQz9ARE5HOS8+QDYmKistT0A3MTtJSzZIOkxD8jtaDbFZ+yq//3J+dpdm4SDzNL2Iz+Mdr57rfR95fr1a37y9XeLz",
			"+9vm2tdUVdPXWdz7uvLa8f/+flyafox+x9Vr/vKoBjxF7Bkf/bB30PHVL//7+aI1Z2eyRl2qHr//ly9m7z0R+V335/XlvM5rn5VXr/vdUv/yStqFJo1Nq9zm9dt86z6l4ipLbPRGsPQbGDzB8qT4a3j3wu2zz6JSNV3Xt/8+v5+71+vL52ulHNqXL2HJai35RV++TXShKpu3tfFDAkRF8ARsWjJ+Bo9jV795e3u/FbDqdb+n",
			"dvP4vcf/4yKa0s8qlxNnPgcrFw05ZqJe/xpY3nPLdwAsO/mqgCYJnhQ/AwxZdVw2uCHjmvjTSAO3v/yj0PNorjzzw+lLrj6dJKltcs+c/cpXu7n9uPzNjAHMOlb88xV2n5wfAx5fK84erp7tLIUoeE/32sOaX08eWafXfympKpnUUZe/ovSkjfsjrvwaemxyq4erZ/P4Z9W39zylvX8DBDMwpfLIuRfR3a+/GI2NlUMu4cNw",
			"bdpcyW9KVt1u+RQ+xaxrwsXmz2aj1yZKytbG/tP16zeE+1U8V95MbHiz3Lahil6sGXKpG15ITgIGCBwc5jYRIiYAAPjRh+fn3370uBg1l9Mff9/33j8uyvbo4vLl5cWofVgHz/fX8Z1SzSqFNKUipfj/Q9JZovuf6prUEZrf7yR3ljU41VUVrv+3uPf1nyZffl8fWId/2Tr71L3d38dr/9Dk90e3hnd+dW/mvBefr29d6Hde",
			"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",
		}),
		streak = table.concat({
			"iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAC6klEQVR42u3d7UocURCE4XJm16ziBwkh939ngUAgaxRUErPR1cmfM+Qguzcw/RQI2v903lNdp3txTn4+TqG6GvwJAEAAIAAQAAgABAACAAGAAEAAIAAQABask/YFAAIABwBAuYd/6HsAEAC0AAAQAGqc/tIusNICOAAV1koLqO0EWoAW4PpXOQhyABkAAADQ",
			"BuwCiANwAADIAFpAzT2AayAH0AJkAAAAAABaAACKhUC7AA7AAao+/EEGEAIBIAPIADIAB9ACACAEAkAGiG1gkb5/cgQEDuAAAEALAIAQCADXQABoAQDQAgCwWAcYOIAMwAG0AAAIgVpAyVHwcKA2AUAIBIAQCAAOAIAsfRM4VN8KcgAOIAPIAByAA5gD+EhYxTFwHwI5gF0AAGQAAJgDAIADAKDIKng4sh4GgBYAAC0AAOYA",
			"ADAHAIAQCAAtAACLvAWMbgFuAW4BhR/++xYgAxT79zDDkU8HTQCoEQJHIdAoWAg0BzAH0AK0AIMgAJgDAKDYwx/NAbQALcAuwDXQKFgLKAnBKASaA8gAhU//DMCoBdTaBg4HHGCwDaznACsOUPsKuO4AGGSAWgFwneS01dZVg2BVAObTv+kAGAFQC4BNkotW2wCgnv2fJ7lq9fOqbaCqA5y20/+p1S5ajQMUcYDTdvo/t/pV",
			"q3GAAhqTfEhyneRLq1232sgBajjADMDHdwCUc4CKw48ZgMuudtkB4N25BX7nVZKzrnbWagAotAdYd/V11X1A+bdnx+vTS2pK8tL9/FLtZVGVAZiS7JPsutqu1SYALP/hzwA8dfWnDgCvjVu49kl+J9km+d5q21bbxyBo8Q7w2k78TZKvrX7Taq8coA4A2w6ALQDqaAbgNsm3VrvtANACCjjAnyR3XQa4azUOUEBvSf4muU/y",
			"o9XuW+2NA9RwgF2Sh/xf/z60Ggco4gDPSR67E/+r1ThAAQeYW8BjNw187loAByjiAM8h20AAEAAIAAQAqqh/aedlA11s45gAAAAASUVORK5CYII=",
		}),
		splash = table.concat({
			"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",
		}),
		drop1 = table.concat({
			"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",
			"LoN/GZMEgYoAAAAASUVORK5CYII=",
		}),
		drop2 = table.concat({
			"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",
		}),
		drop3 = table.concat({
			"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",
		}),
		drop4 = table.concat({
			"iVBORw0KGgoAAAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAEJ0lEQVR42r2WPW9dRRCG35nZ3fOxe++5vh++dixjnCiJZTcRSEgUFIGOAir/DXp+A/+AmgLFXQrKSJYi0iAFyQQkiIicKDG2E38k2Il9zu5QODd2pAQngHirI+1Kz8zsOzMHOF2E/0kCzDsA7uj7zXRadK43Pd3POAzJcIfgMqKUwGafTNyqG9lYmww7WF5u",
			"3hbAvemLE6WhBTLZrNjMW3Eg4UjMkZQjoIdKtA0c3rU1fl9Zub4DQN8AsCgTMz9fyHL3ocvKYV76p85mT1jMMxZqAAFUKaUoKapJehgBXkPiX25+f/UPAOnvADxzfuGidcXlMnTaodV5aMtiV0ANEml8fklVCQCYEseYjKbEQNp0Na9cu/btxslMXgK8M/f+pHf2U1+NjY9PTG3MXTxPg27H31vb2Lp3/8HewbPmxX0i0hFs",
			"BDRW1oLqT0tLX++ecMaR5ufnnclaH7Sr7oVub2J7ODn+5NLC3OTs7Mw5jenP7d3He0TMIkzGGDJG2BhhYy2stcizjLz3oazazefl5a3l1eUEAOZ5Fpplnb4J7XNVp1v7qr2XEuvt1Xvr64+2d7d3dvcAYeccpRhf7QoRlEXpQhVm8Fl1H8vYGgEUALLQmvBVp9Ue6+2XRYhEzJsPnzxb33j8lJlIxIqIBfg1vktAnmXSbnf6",
			"nao9AI4BwOKi+H3q+lYlIbTqzOVMRKqsxzVPpKc1VZYV5IuyDKHqq+pvRJQMACwCctAKWQghee/VOnsiTj4O8RTlRcahHbKxbi/cunXLADg0o8OiaKXCe/jgSQzLP5klZVGYTlW5waBvsDCD4xIBsR3a+977lGfOWJslQI48FgGi9MqOV+UTZYtotyrX6/Zct9uvF4D4ArC0tBS/+PKrR3lRHJZlsNZlCgZYlSEMJkNEiSgR",
			"AYCyqipr0kYRgUSaDBENhsMwNTXkyb7fIaJ4MgOMdf1GnrW2irI8UxYFsREmiDFG2IgwEbEy8dGDa1LV1MSYgBTrpol5Vph3Z6a6ZwbVZq/Eg1ETvgCcact28t07eV4Mi6IsjLNijbEixlojVoxhoiOAqqbYNCmmWNd1U6tqGo73/Oz0wHda9gaAzVG3v1Tbq1d/6Dc5Pi5DmGNmy8JijLVGxFprBMxHlkopxbqJTYy1KlJV",
			"hWxq4MeqMvvVCr4hotVXziJVpesrd2eNyT6xwmdjAmtKqpSYIMzCBAApJiWoOmeoCnnZr4q2d3yfGVcA3CSi9NpxfUVV3ts8OCtMHxFwPsaY102KTZMSkDQBZJmlLJ1r5eILxyY3fBs1voPFj0TUnLpwVJX3gHE0uMSEhRjThCoKBQwDwgy2wo1lPAKwAuAGgLsnI3+jlamqDsA4gGkAEwBazyfwPoB1AKsAHhDRwb/e+Kpq",
			"VDW/c0dzVTX/2a/EaJm87dlIfwHQaYvAh5AR8AAAAABJRU5ErkJggg==",
		}),
		spray1 = table.concat({
			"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",
			"h+DfPIkZeqi8gosAAAAASUVORK5CYII=",
		}),
		spray2 = table.concat({
			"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",
			"AAAgg/0H5Ed5dFHndC0AAAAASUVORK5CYII=",
		}),
		glow = table.concat({
			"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",
		}),
		bolt = table.concat({
			"iVBORw0KGgoAAAANSUhEUgAAABAAAACACAYAAAAClekiAAAAu0lEQVR42u3XOw7CMBBFUTuEr2ioqNn/fmipqWgQ4ZuhYAk30guT595Hc0cukhoRTQEHXR4H0JZSqhMmn5BgAid4BwYGBBrvYAQ7SDCBPmEmT9BP0MoT5vKEhTxhKQdWcmBNgQ0FthTYUWBPgQMBakR0FIiJ/zsb+L3EOwWOFDhR4EyBCwWuFLhRoJO/Aww8",
			"5MCLAk8KvOUJH3lCL0/QTxDyhP7/ExJMEN6BATkwyIemd+CEBBM4IUUCBr5Dcj176a8xwwAAAABJRU5ErkJggg==",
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
			local names = { rainA = "AuroraX_rainA5.ogg", rainB = "AuroraX_rainB5.ogg", wind = "AuroraX_wind5.ogg", thC = "AuroraX_thC5.ogg", thM = "AuroraX_thM5.ogg", thF = "AuroraX_thF5.ogg", zapN = "AuroraX_zapN5.ogg", zapF = "AuroraX_zapF5.ogg", streak = "AuroraX_streak5.png", splash = "AuroraX_splash5.png", drop1 = "AuroraX_drop1_5.png", drop2 = "AuroraX_drop2_5.png", drop3 = "AuroraX_drop3_5.png", drop4 = "AuroraX_drop4_5.png", spray1 = "AuroraX_spray1_5.png", spray2 = "AuroraX_spray2_5.png", glow = "AuroraX_glow5.png", bolt = "AuroraX_bolt5.png" }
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
	-- ===== AYARLAR: sesi ve efekti buradan kendi zevkine gore ayarla =====
	local AX = {
		rainVol = 1.0,          -- yagmur sesi seviyesi
		windVol = 1.0,          -- ruzgar sesi seviyesi
		thunderVol = 1.0,       -- gok gurultusu seviyesi
		zapVol = 1.0,           -- simsek cakma (elektrik catirtisi) seviyesi
		lightningEvery = 1.0,   -- simsek araligi carpani (2 = iki kat seyrek, 0.5 = iki kat sik)
		flashPower = 1.0,       -- simsegin sahneyi aydinlatma gucu
		rainSoundId = nil,      -- kendi yagmur sesin: "rbxassetid://123456" (doluysa uretilen yagmur yerine bu calar)
		thunderSoundIds = nil,  -- kendi gok gurultulerin: { "rbxassetid://111", "rbxassetid://222" }
	}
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
		return volTarget() * l.base * gv * (l.kind == "wind" and AX.windVol or AX.rainVol)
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
		if AX.rainSoundId then
			addLayer("C", AX.rainSoundId, 1.0, 1.0, "rain")
		else
			if snd.ids.rainA then addLayer("A", snd.ids.rainA, 1.0, 1.0, "rain") end
			if snd.ids.rainB then addLayer("B", snd.ids.rainB, 0.8, 1.02, "rain") end
		end
		if snd.ids.wind then addLayer("W", snd.ids.wind, 0.5, 1.0, "wind") end
		if not snd.ids.rainA and not AX.rainSoundId and snd.ids.rain then addLayer("O", snd.ids.rain, 1.0, 1.0, "rain") end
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
	-- simsek cakma sesi: isikla ayni anda gelen keskin elektrik catirtisi (yakinda gur ve keskin, uzakta soluk)
	local function playZap(dist, kind)
		if not SKY.Sound or not SKY.Thunder or not loadSnd() then return end
		local near = dist < 520
		local id = near and snd.ids.zapN or snd.ids.zapF
		if not id then return end
		local vol = math.clamp(1.9 - dist / 600, 0.22, 2.8) * (kind == "sheet" and 0.4 or 1)
		local s = Instance.new("Sound")
		s.SoundId = id
		s.Volume = math.clamp(SKY.Vol * vol * AX.zapVol, 0, 6) * (rain.covered and 0.5 or 1)
		s.PlaybackSpeed = 0.94 + math.random() * 0.14
		local eq = Instance.new("EqualizerSoundEffect")
		eq.HighGain = near and 0 or -7
		eq.MidGain = 0
		eq.LowGain = 0
		eq.Parent = s
		local rv = Instance.new("ReverbSoundEffect")
		rv.DecayTime = 1.4
		rv.Wetness = -9
		rv.Parent = s
		s.Parent = game:GetService("SoundService")
		s:Play()
		task.delay(5, function() s:Destroy() end)
	end
	local function playThunder(distant, dist, kind)
		if not SKY.Sound or not SKY.Thunder or not loadSnd() then return end
		dist = dist or (distant and 1500 or 700)
		local near = dist < 300
		local far = dist > 1000
		local pool = {}
		if AX.thunderSoundIds and #AX.thunderSoundIds > 0 then
			pool = AX.thunderSoundIds
		else
			local keys
			if near then keys = { "thM", "thM", "thF" } elseif far then keys = { "thF" } else keys = { "thM", "thF" } end
			for _, k in ipairs(keys) do if snd.ids[k] then table.insert(pool, snd.ids[k]) end end
			if #pool == 0 then
				for _, k in ipairs({ "th1", "th3", "th2" }) do if snd.ids[k] then table.insert(pool, snd.ids[k]) end end
			end
		end
		if #pool == 0 then return end
		local function fire(id, vol, speed, delay)
			local s = Instance.new("Sound")
			s.SoundId = id
			s.Volume = math.clamp(SKY.Vol * vol * AX.thunderVol, 0, 8) * (rain.covered and 0.55 or 1)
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
		local k = math.clamp(L * power * AX.flashPower, 0, 1.4)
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
		rain.folder, rain.splash, rain.gui, rain.root, rain.flash, rain.mist = nil, nil, nil, nil, nil, nil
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
		layer("Near", 46, 32, 560, 0.6, 70, 3.4, 0.9, 0.42)
		layer("Mid", 110, 44, 760, 0.95, 94, 6.8, 1.6, 0.55)
		layer("Far", 230, 58, 720, 1.4, 108, 11, 2.6, 0.68)
		layer("Sheet", 330, 70, 520, 1.9, 122, 17, 3.5, 0.82)

		-- yere carpan damlalarin halka seklindeki sicramalari (zemine yatay yatar)
		local sp = mkPart("Splash", 90, 0.2)
		local se = Instance.new("ParticleEmitter")
		se.Texture = texP
		se.Color = ColorSequence.new(c.tint)
		se.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 3.8) })
		se.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.5, 0.45), NumberSequenceKeypoint.new(1, 1) })
		se.Lifetime = NumberRange.new(0.3, 0.5)
		se.Speed = NumberRange.new(0.05, 0.05)
		se.EmissionDirection = Enum.NormalId.Top
		se.SpreadAngle = Vector2.new(0, 0)
		se.Rate = 240 * k
		se.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
		se.LightEmission = 0.2
		se.LightInfluence = 0.5
		se.LockedToPart = false
		se.Enabled = false
		se.Parent = sp
		-- havaya siçrayan minik damlacıklar (tac / crown)
		local ce = Instance.new("ParticleEmitter")
		ce.Texture = snd.ids.glow or "rbxasset://textures/particles/sparkles_main.dds"
		ce.Color = ColorSequence.new(c.tint)
		ce.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.32, 0.12), NumberSequenceKeypoint.new(1, 0.06) })
		ce.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(1, 1) })
		ce.Lifetime = NumberRange.new(0.22, 0.45)
		ce.Speed = NumberRange.new(3.5, 8.5)
		ce.SpreadAngle = Vector2.new(40, 40)
		ce.EmissionDirection = Enum.NormalId.Top
		ce.Acceleration = Vector3.new(0, -48, 0)
		ce.Rate = 170 * k
		ce.LightEmission = 0.4
		ce.LightInfluence = 0.6
		ce.LockedToPart = false
		ce.Enabled = false
		ce.Parent = sp
		rain.splash = { part = sp, em = se, crown = ce }

		-- yer sisi: yagmurun zemine yakin olusturdugu yumusak perde
		local mp = mkPart("Mist", 150, 1)
		local me = Instance.new("ParticleEmitter")
		me.Texture = "rbxasset://textures/particles/smoke_main.dds"
		me.Color = ColorSequence.new(c.tint:Lerp(Color3.fromRGB(150, 160, 180), 0.5))
		me.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 30), NumberSequenceKeypoint.new(1, 70) })
		me.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.93), NumberSequenceKeypoint.new(0.8, 0.95), NumberSequenceKeypoint.new(1, 1) })
		me.Lifetime = NumberRange.new(9, 14)
		me.Speed = NumberRange.new(1, 4)
		me.SpreadAngle = Vector2.new(20, 20)
		me.EmissionDirection = Enum.NormalId.Top
		me.Rotation = NumberRange.new(0, 360)
		me.RotSpeed = NumberRange.new(-3, 3)
		me.Rate = 5 * k
		me.LightEmission = 0.05
		me.LightInfluence = 0.75
		me.LockedToPart = false
		me.Enabled = false
		me.Parent = mp
		rain.mist = { part = mp, em = me, baseRate = 5 * k }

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
		local n = 0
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

	-- ekran damlasi: cama yapisan gercek su damlasi dokulari (lens gibi ters goruntu), carpinca kucuk damlacik kumesi birakir, kayarken iz birakir
	local function rainDrop(vp, small, x0, y0, spray)
		local f = Instance.new("ImageLabel")
		f.BackgroundTransparency = 1
		f.BorderSizePixel = 0
		f.Active = false
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		local x = x0 or math.random() * vp.X
		local y = y0 or math.random() * vp.Y
		local w, h, id, life, slide
		if spray then
			w = math.random(70, 130)
			h = w
			id = snd.ids["spray" .. math.random(1, 2)]
			life = 2.2 + math.random() * 2.5
			slide = false
		else
			local r = math.random()
			local kind
			if small then
				w = math.random(4, 9)
				kind = 4
			elseif r < 0.62 then
				w = math.random(7, 15)
				kind = (math.random() < 0.55) and 4 or 1
			elseif r < 0.92 then
				w = math.random(15, 30)
				kind = math.random(1, 3)
			else
				w = math.random(30, 52)
				kind = math.random(1, 3)
			end
			h = w * ((kind == 2 or kind == 3) and 1.38 or 1)
			id = snd.ids["drop" .. kind]
			life = small and (1.0 + math.random() * 1.2) or (6 + math.random() * 9)
			slide = (not small) and w > 15 and math.random() < 0.55
		end
		if id then
			f.Image = id
			f.ImageTransparency = 1
		else
			f.BackgroundColor3 = Color3.fromRGB(235, 242, 255)
			local cr = Instance.new("UICorner")
			cr.CornerRadius = UDim.new(0.5, 0)
			cr.Parent = f
		end
		f.Size = UDim2.fromOffset(w * 1.15, h * 1.15)
		f.Position = UDim2.fromOffset(x, y)
		f.Rotation = spray and math.random(0, 359) or math.random(-8, 8)
		f.Parent = rain.root
		table.insert(rain.drops, {
			f = f, x = x, y = y, w = w, h = h, age = 0, vy = 0, img = id ~= nil, next = 0.3, life = life, slide = slide, spray = spray, hold = 0.35 + math.random() * 0.4,
		})
		-- buyuk damla carpinca etrafina sicrama kumesi
		if not small and not spray and w > 22 and math.random() < 0.5 then
			rainDrop(vp, false, x + (math.random() - 0.5) * 20, y + (math.random() - 0.5) * 20, true)
		end
	end

	-- ===== SIMSEK: titresen isik dizisi calar; Beam seritleri (yumusak isimali kanal), bulut parlamasi, zemin vurusu ayni dizi ile oynar =====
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
			for i = 1, 8 do
				if not rain.cfg then break end
				local L = last * (1 - i / 8) ^ 1.7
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

	-- gokyuzunde yumusak isik lekesi (bulutlarin icten aydinlanmasi): BillboardGui + radyal isik dokusu, sert kenarli parca yok
	local function stormGlow(parent, pos, w, h, col)
		local p = Instance.new("Part")
		p.Name = "AuroraStormBlob"
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.CastShadow = false
		p.Transparency = 1
		p.Size = Vector3.new(1, 1, 1)
		p.CFrame = CFrame.new(pos)
		local bb = Instance.new("BillboardGui")
		bb.Size = UDim2.fromScale(w, h)
		bb.LightInfluence = 0
		bb.AlwaysOnTop = false
		bb.ResetOnSpawn = false
		bb.Adornee = p
		local im = Instance.new("ImageLabel")
		im.BackgroundTransparency = 1
		im.Size = UDim2.fromScale(1, 1)
		im.Image = snd.ids.glow or ""
		im.ImageColor3 = col or Color3.fromRGB(170, 190, 255)
		im.ImageTransparency = 1
		im.Parent = bb
		bb.Parent = p
		p.Parent = parent or workspace.CurrentCamera
		return p, im
	end

	-- bulut ici / bulutlar arasi simsek: kanal gorunmez, birkac bulut cebi farkli zamanlarda titreyerek parlar
	local function sheetLightning(power, dist)
		local cam = workspace.CurrentCamera
		if not cam then return end
		local cp = cam.CFrame.Position
		local ang = math.random() * math.pi * 2
		dist = dist or (550 + math.random() * 450)
		local gy = rain.gy or (cp.Y - 4)
		local glows, parts = {}, {}
		for i = 1, math.random(2, 4) do
			local a2 = ang + (math.random() - 0.5) * 0.9
			local d2 = dist * (0.8 + math.random() * 0.5)
			local pos = Vector3.new(cp.X + math.cos(a2) * d2, gy + 380 + math.random() * 260, cp.Z + math.sin(a2) * d2)
			local p, im = stormGlow(cam, pos, 650 + math.random() * 700, 380 + math.random() * 380, Color3.fromRGB(160 + math.random(0, 25), 180 + math.random(0, 25), 255))
			parts[#parts + 1] = p
			glows[#glows + 1] = { im = im, k = 0.45 + math.random() * 0.55, ph = math.random() * 6.28, sp = 18 + math.random() * 22 }
		end
		local seq = {}
		local n = math.random(7, 14)
		for i = 1, n do
			local e = math.sin(i / (n + 1) * math.pi)
			seq[i] = { math.clamp(e * (0.3 + math.random() * 0.7), 0.05, 1), 0.035 + math.random() * 0.1 }
		end
		local tt = 0
		stormSeq(seq, power, false, function(L)
			tt = tt + 1
			for _, g in ipairs(glows) do
				-- her cep kendi ritminde titrer
				local f = 0.55 + 0.45 * math.sin(tt * g.sp * 0.05 + g.ph)
				g.im.ImageTransparency = 1 - math.clamp(L * power * g.k * f * 0.85, 0, 0.8)
			end
		end, function()
			for _, p in ipairs(parts) do p:Destroy() end
		end)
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
		-- kanal kalinligi mesafeyle olceklenir; cekirdek ince, parlama bloom ve doku halesinden gelir
		local w = math.max(1.1, dist * 0.0032)
		if kind == "near" then w = math.max(w, 1.7) end
		local folder = Instance.new("Folder")
		folder.Name = "AuroraBolt"
		local holder = Instance.new("Part")
		holder.Anchored = true
		holder.CanCollide = false
		holder.CanQuery = false
		holder.CanTouch = false
		holder.CastShadow = false
		holder.Transparency = 1
		holder.Size = Vector3.new(1, 1, 1)
		holder.CFrame = CFrame.new(0, 0, 0)
		holder.Parent = folder
		local segs = {}
		local function att(pos)
			local a = Instance.new("Attachment")
			a.Parent = holder
			a.WorldPosition = pos
			return a
		end
		local function mkseg(a0, a1, wd, t, k)
			local b = Instance.new("Beam")
			b.Attachment0, b.Attachment1 = a0, a1
			b.Width0, b.Width1 = wd * 7.5, wd * 7.5
			b.FaceCamera = true
			b.LightEmission = 1
			b.LightInfluence = 0
			b.Segments = 1
			b.Texture = snd.ids.bolt or ""
			b.TextureMode = Enum.TextureMode.Stretch
			b.TextureSpeed = 0
			b.Color = ColorSequence.new(Color3.fromRGB(235, 242, 255), Color3.fromRGB(200, 215, 255))
			b.Transparency = NumberSequence.new(1)
			b.Enabled = false
			b.Parent = holder
			segs[#segs + 1] = { b = b, t = t, k = k or 1, shown = false }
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
		local function branch(fromA, fromPos, dir, un, wd, steps, t0)
			local curA, cur = fromA, fromPos
			for k = 1, steps do
				dir = (dir + Vector3.new((math.random() - 0.5) * 0.9, (math.random() - 0.5) * 0.35, (math.random() - 0.5) * 0.9)).Unit
				local nx = cur + dir * un * (0.7 + math.random() * 0.7)
				local na = att(nx)
				mkseg(curA, na, math.max(wd * (1 - k / (steps + 1)), w * 0.2), t0 + k * 0.012, 0.8)
				curA, cur = na, nx
				if k > 2 and steps > 3 and math.random() < 0.15 then
					local d2 = (dir + Vector3.new((math.random() - 0.5) * 1.4, -0.15, (math.random() - 0.5) * 1.4)).Unit
					branch(curA, cur, d2, un * 0.8, wd * 0.6, math.floor(steps / 2), t0 + k * 0.012)
				end
			end
		end
		local pts
		if kind == "crawler" then
			local hd = Vector3.new(math.cos(ang + 1.57 + (math.random() - 0.5)), 0, math.sin(ang + 1.57 + (math.random() - 0.5))).Unit
			local len = 300 + math.random() * 260
			local a = Vector3.new(top.X, gy + H + 40, top.Z) - hd * len * 0.5
			pts = { a }
			channel(a, a + hd * len, len * 0.22, 5, false, pts)
		else
			pts = { top }
			channel(top, base, (top - base).Magnitude * 0.2, 5, true, pts)
		end
		local atts = {}
		for i, p in ipairs(pts) do atts[i] = att(p) end
		local n = #pts - 1
		for i = 1, n do
			local t = (i - 1) / n
			mkseg(atts[i], atts[i + 1], w * (kind == "crawler" and 1.05 or (1.15 - t * 0.45)), t * 0.9, 1)
		end
		if kind == "crawler" then
			for i = 3, n - 2 do
				if math.random() < 0.2 then
					branch(atts[i], pts[i], Vector3.new((math.random() - 0.5), -0.8, (math.random() - 0.5)).Unit, unit * 0.7, w * 0.7, math.random(3, 6), (i - 1) / n * 0.9)
				end
			end
		else
			for i = 3, n - 4 do
				if math.random() < 0.17 then
					local d = Vector3.new((math.random() - 0.5) * 1.3, -0.7 - math.random() * 0.4, (math.random() - 0.5) * 1.3).Unit
					branch(atts[i], pts[i], d, unit, w * 0.75, math.random(4, 9), (i - 1) / n * 0.9)
				end
			end
			-- bulut tabaninda surunen yatay dallar
			if math.random() < 0.7 then
				for _ = 1, math.random(1, 3) do
					branch(atts[1], pts[1], Vector3.new(math.random() - 0.5, 0, math.random() - 0.5).Unit, unit * 1.2, w * 0.7, math.random(7, 12), 0)
				end
			end
		end
		folder.Parent = cam
		-- bulut parlamasi (yukarida) + zemin parlamasi (carpma noktasinda) + yakin cevreyi aydinlatan isik
		local gTop, imTop = stormGlow(folder, Vector3.new(top.X, gy + H + 40, top.Z), 900 + math.random() * 500, 520 + math.random() * 300)
		local gBot, imBot, glight
		if kind ~= "crawler" then
			local gs = math.max(90, dist * 0.35)
			gBot, imBot = stormGlow(folder, base + Vector3.new(0, 14, 0), gs, gs * 0.6, Color3.fromRGB(200, 215, 255))
			glight = Instance.new("PointLight")
			glight.Color = Color3.fromRGB(190, 205, 255)
			glight.Range = 60
			glight.Brightness = 0
			glight.Parent = gBot
		end
		-- carpma noktasi: kivilcim patlamasi + yayilan sok dalgasi (yagmur sicramasi dokusuyla)
		local function impact(near)
			if not gBot or not gBot.Parent then return end
			local sp = Instance.new("Part")
			sp.Anchored = true
			sp.CanCollide = false
			sp.CanQuery = false
			sp.CanTouch = false
			sp.CastShadow = false
			sp.Transparency = 1
			sp.Size = Vector3.new(1, 1, 1)
			sp.CFrame = CFrame.new(base + Vector3.new(0, 0.8, 0))
			sp.Parent = folder
			local em = Instance.new("ParticleEmitter")
			em.Texture = "rbxasset://textures/particles/sparkles_main.dds"
			em.Color = ColorSequence.new(Color3.fromRGB(220, 230, 255))
			em.LightEmission = 1
			em.Lifetime = NumberRange.new(0.3, 0.8)
			em.Speed = NumberRange.new(near and 30 or 18, near and 90 or 55)
			em.SpreadAngle = Vector2.new(70, 70)
			em.Acceleration = Vector3.new(0, -70, 0)
			em.EmissionDirection = Enum.NormalId.Top
			em.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, math.max(1.2, dist * 0.004)), NumberSequenceKeypoint.new(1, 0) })
			em.Rate = 0
			em.Parent = sp
			em:Emit(near and 60 or 28)
			local ring = Instance.new("ParticleEmitter")
			ring.Texture = snd.ids.splash or "rbxasset://textures/particles/sparkles_main.dds"
			ring.Color = ColorSequence.new(Color3.fromRGB(205, 220, 255))
			ring.LightEmission = 1
			ring.Lifetime = NumberRange.new(0.5, 0.6)
			ring.Speed = NumberRange.new(0.05, 0.05)
			ring.EmissionDirection = Enum.NormalId.Top
			ring.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
			ring.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 6), NumberSequenceKeypoint.new(1, math.max(50, dist * 0.2)) })
			ring.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) })
			ring.Rate = 0
			ring.Parent = sp
			ring:Emit(1)
		end
		local function setB(L)
			for _, sg in ipairs(segs) do
				if sg.shown then sg.b.Transparency = NumberSequence.new(1 - math.clamp(L, 0, 1) * sg.k) end
			end
		end
		task.spawn(function()
			-- 1) kademeli oncu (stepped leader): kanal yukaridan asagi sonuk sekilde uzar
			local S = 7
			for s = 1, S do
				if not rain.cfg then break end
				for _, sg in ipairs(segs) do
					if not sg.shown and sg.t <= s / S then
						sg.shown = true
						sg.b.Enabled = true
					end
				end
				setB(0.28)
				task.wait(0.018)
			end
			for _, sg in ipairs(segs) do
				if not sg.shown then sg.shown = true sg.b.Enabled = true end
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
			task.spawn(function() task.wait(0.02) pcall(impact, near) end)
			stormSeq(seq, power, near, function(L)
				setB(math.max(L, 0.1))
				if imTop and imTop.Parent then imTop.ImageTransparency = 1 - math.clamp(L * power * 0.8, 0, 0.8) end
				if imBot and imBot.Parent then
					imBot.ImageTransparency = 1 - math.clamp(L * 0.9, 0, 0.9)
					glight.Brightness = L * (near and 14 or 7)
				end
			end, function()
				task.spawn(function()
					-- kanal sonerken yavasca kararir (iyonize kanalin kalan isigi)
					for i = 1, 8 do
						for _, sg in ipairs(segs) do
							if sg.b.Parent then sg.b.Transparency = NumberSequence.new(1 - 0.1 * (1 - i / 8) * sg.k) end
						end
						task.wait(0.045)
					end
					folder:Destroy()
				end)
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
			if rain.splash.crown then
				if not rain.splash.crownBase then rain.splash.crownBase = rain.splash.crown.Rate end
				rain.splash.crown.Rate = rain.splash.crownBase * amt
			end
		end
		if rain.mist then
			if rain.gy then rain.mist.part.CFrame = CFrame.new(cp.X, rain.gy + 3, cp.Z) end
			rain.mist.em.Rate = rain.mist.baseRate * (0.55 + rain.gust * 0.9)
			rain.mist.em.Acceleration = Vector3.new(windNow * 0.25, 0, windNow * 0.08)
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
			-- zemin bulunamazsa karakterin ayaginin altini kullan (sicramalar hep gorunsun)
			if not rain.gy and lp.Character then
				local hrp = lp.Character:FindFirstChild("HumanoidRootPart")
				if hrp then rain.gy = hrp.Position.Y - 3 end
			end
			local was = rain.covered
			rain.covered = up ~= nil and up.Instance.Transparency < 0.9
			for _, l in ipairs(rain.layers) do l.em.Enabled = not rain.covered end
			if rain.splash then
				rain.splash.em.Enabled = (not rain.covered) and rain.gy ~= nil
				if rain.splash.crown then rain.splash.crown.Enabled = rain.splash.em.Enabled end
			end
			if rain.mist then rain.mist.em.Enabled = (not rain.covered) and rain.gy ~= nil end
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
				rain.boltT = rain.boltT * AX.lightningEvery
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
				-- simsek cakma sesi: isikla neredeyse ayni anda (kanalin inmesi ~0.1 sn)
				local zd = dist
				task.delay(kind == "sheet" and 0.05 or 0.12, function()
					if rain.cfg and (kind ~= "sheet" or math.random() < 0.55) then pcall(playZap, kind == "sheet" and zd * 1.5 or zd, kind) end
				end)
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
		-- lens damlalari: carpinca belirir, tutunur, agirlasinca kayar, arkasinda kucuk damlacik birakir
		rain.spawn = rain.spawn - dt
		local cap = math.floor(80 * cfg.amount)
		if rain.spawn <= 0 then
			rain.spawn = (0.22 / math.max(0.2, cfg.amount * SKY.Density * amt)) * (0.6 + math.random() * 0.8)
			if #rain.drops < cap then rainDrop(vp) end
		end
		for i = #rain.drops, 1, -1 do
			local d = rain.drops[i]
			d.age = d.age + dt
			if d.age >= d.life or d.y > vp.Y + 80 then
				d.f:Destroy()
				table.remove(rain.drops, i)
			else
				-- carpma: hafif buyuk baslar, hizla yerine oturur
				local sc = d.age < 0.1 and (1.15 - 0.15 * d.age / 0.1) or 1
				if d.slide and d.age > d.hold + d.life * 0.3 then
					d.vy = math.min(d.vy + (45 + math.random() * 85) * dt, 340)
					d.next = d.next - dt
					if d.next <= 0 and #rain.drops < cap + 30 then
						d.next = 0.09 + math.random() * 0.2
						rainDrop(vp, true, d.x + (math.random() - 0.5) * d.w * 0.2, d.y - d.h * 0.42)
						d.w, d.h = d.w * 0.985, d.h * 0.985
					end
					d.x = d.x + math.sin(d.age * 4 + d.y * 0.03) * 5 * dt
				else
					d.vy = d.vy * (1 - math.min(1, dt * 6))
				end
				d.y = d.y + d.vy * dt
				d.f.Position = UDim2.fromOffset(d.x, d.y)
				d.f.Size = UDim2.fromOffset(d.w * sc, d.h * sc)
				local left = d.life - d.age
				local alpha = math.clamp(d.age / 0.04, 0, 1) * (left < 1.2 and (left / 1.2) or 1) * (d.spray and 0.85 or 1)
				if d.img then
					d.f.ImageTransparency = 1 - alpha * 0.97
				else
					d.f.BackgroundTransparency = 1 - alpha * 0.18
				end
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
