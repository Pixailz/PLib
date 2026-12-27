PNotify = ISBaseObject:derive("PNotify")
PNotify.active = {}

PNotify.Config = {
	speed = 0.4,
	duration = 120,
	spacing = 26,
	font = UIFont.Dialogue,
	iconSize = 32,
	iconWidth = 34,
	headOffset = 130,
	bgAlpha = 0.75,
	bgTrimLeft = 19,
	bgTrimRight = 19,
}

PNotify.Types = {
	info = {
		icon = "media/ui/Moodles/128/Mood_Info.png",
		color = { 255, 255, 255 },
	},
	good = {
		icon = "media/ui/Moodles/128/Mood_Happy.png",
		color = { 100, 255, 100 },
	},
	bad = {
		icon = "media/ui/Moodles/128/Mood_Zombified.png",
		color = { 255, 80, 80 },
	},
	warn = {
		icon = "media/ui/Moodles/128/Mood_Panicked.png",
		color = { 255, 165, 0 },
	},
}

local texCache = {}

local function getCachedTexture(path)
	if not texCache[path] then
		texCache[path] = getTexture(path)
	end
	return texCache[path]
end

local function parseMessage(str)
	local cfg = PNotify.Config
	local parts, totalW = {}, 0

	for txt, path in (str .. "[img=]"):gmatch("(.-)%[img=(.-)%]") do
		if #txt > 0 then
			local w = TextManager.instance:MeasureStringX(cfg.font, txt)
			parts[#parts + 1] = { text = txt, w = w }
			totalW = totalW + w
		end

		if #path > 0 then
			local tex = getCachedTexture(path)
			if tex then
				parts[#parts + 1] = { tex = tex, w = cfg.iconWidth }
				totalW = totalW + cfg.iconWidth
			end
		end
	end

	return parts, totalW
end

local function getAnchorPos(player, visualW, floatY)
	local cfg = PNotify.Config
	local pNum = player:getPlayerNum()
	local zoom = getCore():getZoom(pNum)

	local px, py, pz = player:getX(), player:getY(), player:getZ()
	local x = isoToScreenX(pNum, px, py, pz) - (visualW / 2)
	local y = isoToScreenY(pNum, px, py, pz) - (cfg.headOffset / zoom) + floatY

	return x, y
end

local PNotifyLayer = ISUIElement:derive("PNotifyLayer")

function PNotifyLayer:drawNotification(n, player, fontH, alpha)
	local cfg = PNotify.Config

	local trimL = n.hasStartIcon and cfg.bgTrimLeft or 0
	local trimR = n.hasEndIcon and cfg.bgTrimRight or 0
	local bgW = n.totalW - trimL - trimR + 2

	local x, y = getAnchorPos(player, bgW, n.floatY)
	local bgA = alpha * cfg.bgAlpha

	self:drawRect(x - 1, y + 1, bgW, fontH - 2, bgA, 0, 0, 0)

	local drawX = x - trimL

	for _, part in ipairs(n.parts) do
		if part.tex then
			local sz = cfg.iconSize
			local ix = drawX + (part.w - sz) / 2
			local iy = y + (fontH - sz) / 2

			self:drawTextureScaled(part.tex, ix, iy, sz, sz, alpha, 1, 1, 1)
		else
			self:drawText(part.text, drawX, y, n.r, n.g, n.b, alpha, cfg.font)
		end

		drawX = drawX + part.w
	end
end

function PNotifyLayer:render()
	if #PNotify.active == 0 then return end

	local player = getPlayer()
	if not player then return end

	local cfg = PNotify.Config
	local fontH = TextManager.instance:getFontHeight(cfg.font)
	local fadeTime = cfg.duration * 0.3

	for i = #PNotify.active, 1, -1 do
		local n = PNotify.active[i]
		n.life = n.life - 1

		if n.life <= 0 then
			table.remove(PNotify.active, i)
		else
			local alpha = math.min(1, n.life / fadeTime)

			self:drawNotification(n, player, fontH, alpha)
			n.floatY = n.floatY - cfg.speed
		end
	end
end

Events.OnGameStart.Add(function()
	local layer = PNotifyLayer:new(0, 0, 0, 0)
	layer:initialise()
	layer:setCapture(false)
	layer:addToUIManager()
end)

function PNotify:new()
	local o = {}
	setmetatable(o, self)
	return o
end

function PNotify:raw(str, r, g, b)
	if not getPlayer() or not str then return end

	local cfg = PNotify.Config

	for i = 1, #PNotify.active do
		PNotify.active[i].floatY = PNotify.active[i].floatY - cfg.spacing
	end

	local parts, totalW = parseMessage(str)
	local first = parts[1]
	local last = parts[#parts]

	PNotify.active[#PNotify.active + 1] = {
		parts = parts,
		totalW = totalW,
		hasStartIcon = first and first.tex ~= nil or false,
		hasEndIcon = last and last.tex ~= nil or false,
		r = (r or 255) / 255,
		g = (g or 255) / 255,
		b = (b or 255) / 255,
		floatY = 0,
		life = cfg.duration,
	}
end

function PNotify:send(typeKey, str)
	local preset = PNotify.Types[typeKey]
	if not preset then return end

	self:raw("[img=" .. preset.icon .. "]" .. str, unpack(preset.color))
end

function PNotify:info(str)
	self:send("info", str)
end

function PNotify:good(str)
	self:send("good", str)
end

function PNotify:bad(str)
	self:send("bad", str)
end

function PNotify:warn(str)
	self:send("warn", str)
end
