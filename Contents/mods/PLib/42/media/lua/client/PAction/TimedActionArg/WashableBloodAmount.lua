PTimedActionArg["WashableBloodAmount"] = {
    -- serialize = function(self)
	-- 	return self.ActionObject.bloodAmount
	-- end,
	serialize = nil,
    deserialize = function(self, player, serialized)
		local item = self.Args[3]
		return item:getBloodLevel()
    end,
}
