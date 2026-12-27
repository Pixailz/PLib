function PTimedActionF.CanTransferFluid(self, player)
	local source = self.ActionArgsSerialized.SourceFluidContainerObject.owner
	local dist
	if source.type == "Object" then
		dist = IsoUtils.DistanceTo(
			player:getX(),
			player:getY(),
			source.value.x,
			source.value.y
		)
		PLib.L:debug("Source fluid distance from player " .. tostring(dist))
		if dist > PDefine.CanInteractMedium then
			return true, getText("UI_PLib_ErrorCannotInteractSourceFluidContainer")
		end
	end
	local target = self.ActionArgsSerialized.TargetFluidContainerObject.owner
	if target.type == "Object" then
		dist = IsoUtils.DistanceTo(
			player:getX(),
			player:getY(),
			target.value.x,
			target.value.y
		)
		PLib.L:debug("Target fluid distance from player " .. tostring(dist))
		if dist > PDefine.CanInteractMedium then
			return true, getText("UI_PLib_ErrorCannotInteractTargetFluidContainer")
		end
	end
	return false
end
