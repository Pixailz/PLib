function PTimedActionF.CanAddGasoline(self, player)
	local primary = player:getPrimaryHandItem()
	local secondary = player:getSecondaryHandItem()

	local fuelContainer = self.Args[3]
	if (primary ~= fuelContainer and secondary ~= fuelContainer)
	then
		return true, getText("UI_PLib_ErrorFuelContainerNotEquipped")
	end

	local part = self.Args[2]
	local status, err = PTimedActionF.CanInteractVehiclePartDist(
		player, part, PDefine.CanInteractLong
	)
	if status then
		return true, err
	end
	return false
end
