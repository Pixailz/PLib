PTimedActionArg["WashableBloodAmount"] = {
	serialize = nil,
    deserialize = function(self, player, serialized)
		local item = self.Args[3]
		return item:getBloodLevel()
    end,
}
