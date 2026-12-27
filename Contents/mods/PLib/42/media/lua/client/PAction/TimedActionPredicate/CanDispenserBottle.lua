function PTimedActionF.CanDispenserBottle(self, player)
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.WaterDispenserObject.x,
		self.ActionArgsSerialized.WaterDispenserObject.y
	)
	PLib.L:debug("Water dispenser distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractMedium then
		return true, getText("UI_PLib_ErrorCannotInteractWithObject")
	end
	return false
end
