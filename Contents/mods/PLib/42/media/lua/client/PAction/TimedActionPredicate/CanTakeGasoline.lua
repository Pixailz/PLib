function PTimedActionF.CanTakeGasoline(self, player)
	local primary = player:getPrimaryHandItem()
	local secondary = player:getSecondaryHandItem()
	local hasSiphonHose =
		(primary and primary:hasTag(ItemTag.SIPHON_GAS))
		or (secondary and secondary:hasTag(ItemTag.SIPHON_GAS))

	if not hasSiphonHose then
		return true, getText("UI_PLib_ErrorSiphonHoseNotEquipped")
	end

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
