function PTimedActionF.CanRemoveBurntVehicle(self, player)
	local wornItems = player:getWornItems()
	local wornWeldingMask = false
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem()

        if item and item:hasTag(ItemTag.WELDING_MASK) then
            wornWeldingMask = true
			break
        end
    end
	if not wornWeldingMask then
	    return true, getText("UI_PLib_ErrorNeedWeldingMaskEquipped")
	end
	local primary = player:getPrimaryHandItem()
	local secondary = player:getSecondaryHandItem()
	local hasWeldingTorch = (primary and primary:hasTag(ItemTag.BLOW_TORCH))
		or (secondary and secondary:hasTag(ItemTag.BLOW_TORCH))

	if not hasWeldingTorch then
		return true, getText("UI_PLib_ErrorNeedWeldingTorchEquipped")
	end
	local err, status = PTimedActionF.CanInteractVehicle(
		player, self.Args[2]
	)
	if err then
		return true, status
	end
	return false
end
