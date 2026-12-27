PTimedActionArg["AttachableSlotDefinition"] = {
	serialize = function(self)
		return {
			type = self.ActionObject.slotDef.type,
		}
	end,
	deserialize = function(self, player, serialized)
		local hotbar = getPlayerHotbar(player:getPlayerNum())
		if not hotbar then
            self.deserializeError = "Cannot find player hotbar"
            return nil
        end
		local slotDef = hotbar:getSlotDef(serialized.type)
		if not slotDef then
            self.deserializeError = "Cannot find hotbar slot definition"
            return nil
        end

		-- fix broken animation
		hotbar:setAttachAnim(self.Args[2], slotDef)

        return slotDef
	end
}
