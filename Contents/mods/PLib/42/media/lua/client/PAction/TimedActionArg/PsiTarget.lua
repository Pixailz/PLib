PTimedActionArg["PsiTarget"] = {
    serialize = nil,
	deserialize = function(self, player, serialized, i)
		return self.Args[2]:getContainerCapacity()
    end,
}
