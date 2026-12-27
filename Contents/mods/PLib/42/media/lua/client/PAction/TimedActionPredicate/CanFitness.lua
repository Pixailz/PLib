function PTimedActionF.CanFitness(self, player)
	if self.ActionArgsSerialized.ExerciseData.item ~= PTimedActionF.NoneRetv then
		local requiredItem = self.ActionArgsSerialized.ExerciseData.item
		if requiredItem then
			local primary = player:getPrimaryHandItem()
			local secondary = player:getSecondaryHandItem()

			local hasPrimary = primary ~= nil
				and primary:getFullType() == requiredItem
			local hasSecondary = secondary ~= nil
				and secondary:getFullType() == requiredItem

			if not hasPrimary and not hasSecondary then
				return true, getText("UI_PLib_ErrorNeedFitnessTool")
			end
		end
	else
		if player:getPrimaryHandItem() ~= nil
		or player:getSecondaryHandItem() ~= nil then
			return true, getText("UI_PLib_ErrorHandsOccupied")
		end
	end
	if player:getClothingItem_Back() ~= nil then
		return true, getText("UI_PLib_ErrorBackpackEquipped")
	end

	if player:getMoodles():getMoodleLevel(MoodleType.PAIN) > 2 then
		return true, getText("UI_PLib_ErrorPlayerInTooMuchPain")
	end
	if player:getMoodles():getMoodleLevel(MoodleType.ENDURANCE) > 2 then
		return true, getText("UI_PLib_ErrorPlayerTooTired")
	end

	return false
end
