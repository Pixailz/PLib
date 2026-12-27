PTimedActionArg["BuildSpriteName"] = {
    serialize = nil,
	deserialize = function(self, player, serialized, i)
		local buildObj = self.Args[1]
		if buildObj and buildObj.getSprite then
			return buildObj:getSprite():getName()
		end
		return nil
	end,
}
