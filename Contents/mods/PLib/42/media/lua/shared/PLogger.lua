PLogger = PLogger or ISBaseObject:derive("PLogger")
PLogger.Debug = PLogger.Debug or getDebug()

function PLogger:_raw(txt) print("[" .. self.header .. "]" .. txt) end

function PLogger:info(txt)	self:_raw("[INFO ] " .. txt) end
function PLogger:warn(txt)	self:_raw("[WARN ] " .. txt) end
function PLogger:error(txt)	self:_raw("[ERROR] " .. txt) end
function PLogger:debug(txt)
	if not self.Debug then return end
	self:_raw("[DEBUG] " .. txt)
end

function PLogger:new(mod_header)
	local o = {}
	setmetatable(o, self)
	o.header = mod_header
	return o
end