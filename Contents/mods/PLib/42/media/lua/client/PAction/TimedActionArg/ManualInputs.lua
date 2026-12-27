PTimedActionArg["ManualInputs"] = {
    serialize = nil,
    post_deserialize = function(self, player, serialized)
        local recipe = self.Args[2]
        local containers = self.Args[3]
		local variableInputRatio = self.Args[9]
        local logic = HandcraftLogic.new(player, self.Args[5], self.Args[4])
        logic:setContainers(containers)
        logic:setRecipe(recipe)
        logic:setTargetVariableInputRatio(variableInputRatio or 1)
        logic:autoPopulateInputs()
        local data = logic:getRecipeData()
        local manualInputs = {}
        local inputs = recipe:getInputs()
		for i = 0, inputs:size() - 1 do
			local input = inputs:get(i)
			if input:getResourceType() == ResourceType.Item then
				local index = recipe:getIndexForIO(input)
				manualInputs[index] = data:getInputItems(index)
			end
		end
        return manualInputs
    end,
}
