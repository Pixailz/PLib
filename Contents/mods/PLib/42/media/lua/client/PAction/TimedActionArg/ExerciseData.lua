PTimedActionArg["ExerciseData"] = {
	serialize = function(self)
		local exeData = self.ActionObject.exeData
		local item = exeData.item
		if item == nil then
			item = PTimedActionF.NoneRetv
		end
		return {
			metabolics = exeData.metabolics:name(),
			item = item,
			prop = exeData.prop,
		}
	end,
	deserialize = function(self, player, serialized)
		local item = serialized.item
		if item == PTimedActionF.NoneRetv then
			item = nil
		end
		-- initialize fitness so no error
		player:getFitness():init()
		return {
			metabolics = Metabolics.valueOf(serialized.metabolics),
			item = item,
			prop = serialized.prop
		}
	end,
}
