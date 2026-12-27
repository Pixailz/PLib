function PTimedActionF.CanDeflateTire(self, player)
	if PTimedActionF.CanInteractVehiclePart(player, self.Args[2]) then
		return true, getText("UI_PLib_ErrorTooFarFromVehicleTire")
	end
	return false
end
