PTimedActionArg["SourceFluidContainer"] = {
	serialize = nil,
	post_deserialize = function(self, player)
		return ISFluidContainer:new(self.Args[3])
	end,
}
