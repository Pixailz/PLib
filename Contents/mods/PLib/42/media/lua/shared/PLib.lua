PLib = PLib or ISBaseObject:derive("PLib")

require "PLogger"
require "PDefine"

PLib.L = PLogger:new("PixLib")
PLib.L:info("PixLib v" .. PDefine.Version)
