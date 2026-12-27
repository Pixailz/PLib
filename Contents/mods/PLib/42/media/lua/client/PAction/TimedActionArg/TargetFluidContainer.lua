PTimedActionArg["TargetFluidContainer"] = {
	serialize = nil,
	post_deserialize = function(self, player)
		return ISFluidContainer:new(self.Args[5])
	end,
}
