PTimedActionArg["WashableDirtAmount"] = {
    -- serialize = function(self)
	-- 	return self.ActionObject.dirtAmount
	-- end,
	serialize = nil,
    deserialize = function(self, player, serialized)
		local item = self.Args[3]
        if item.getDirtiness then
            return item:getDirtiness()
        end
		-- bandage like get replaced, so no need to amount
        return 0
    end,
}
