function PTimedActionF.CanDeviceMedia(self, player)
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.DeviceMediaParameter.x,
		self.ActionArgsSerialized.DeviceMediaParameter.y
	)
	PLib.L:debug("Device media distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractMedium then
		return true, getText("UI_PLib_ErrorCannotInteractWithObject")
	end
	return false
end
