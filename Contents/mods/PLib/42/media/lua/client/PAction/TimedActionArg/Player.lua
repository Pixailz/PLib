PTimedActionArg["Player"] = {
	serialize = nil,
	deserialize = function(self, player)
		if not player then
			self.deserializeError = "Cannot find player"
		end
		return player
	end
}
