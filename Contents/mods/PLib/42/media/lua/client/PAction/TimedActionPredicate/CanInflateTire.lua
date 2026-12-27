function PTimedActionF.CanInflateTire(self, player)
	if PTimedActionF.CanInteractVehiclePart(player, self.Args[2]) then
		return true, getText("UI_PLib_ErrorTooFarFromVehicleTire")
	end
	if item:getFullType() ~= "Base.TirePump"
		or not player:isEquipped(self.Args[3])
	then
		return true, getText("UI_PLib_ErrorTirePumpNotEquipped")
	end
	return false
end
