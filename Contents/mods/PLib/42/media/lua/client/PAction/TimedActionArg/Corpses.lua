PTimedActionArg["Corpse"] = {
	serialize = function(self)
		return PTimedActionF.serializeCorpse(
			self.ActionObject.corpseBody
		)
	end,
    deserialize = function(self, player, serialized)
		local err, corpse = PTimedActionF.deserializeCorpse(
			player, serialized
		)
		if err then
			self.deserializeError = "Cannot retrieve body object"
		end
		return corpse
	end,
}
