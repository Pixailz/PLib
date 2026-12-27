function PTimedActionF.CanDeviceBattery(self, player)
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.DeviceBatteryParameter.x,
		self.ActionArgsSerialized.DeviceBatteryParameter.y
	)
	PLib.L:debug("Device battery distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractMedium then
		return true, getText("UI_PLib_ErrorCannotInteractWithObject")
	end
	return false
end
