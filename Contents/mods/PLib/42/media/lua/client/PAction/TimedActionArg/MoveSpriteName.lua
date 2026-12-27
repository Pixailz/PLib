PTimedActionArg["MoveSpriteName"] = {
    serialize = function(self)
		if self.ActionObject.origSpriteName == nil then
			return PTimedActionF.NoneRetv
		end
		return self.ActionObject.origSpriteName
	end,
    post_deserialize = function(self, player, serialized)
		local actualSpriteName = nil
		if self.Args[5] then
			actualSpriteName = self.Args[5]:getSprite():getName()
		end
		if not actualSpriteName and self.Args[7] then
			actualSpriteName = self.Args[7]:getWorldSprite()
		end
		if not actualSpriteName then
			self.deserializeError = "Cannot get Sprite name"
		end
		return actualSpriteName
	end,
}
