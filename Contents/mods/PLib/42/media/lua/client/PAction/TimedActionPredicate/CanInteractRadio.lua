function PTimedActionF.CanInteractVehicleRadio(player, part)
	local vehicle = part:getVehicle()
	if not vehicle then
		return true, getText("UI_PLib_ErrorCannotFindVehicle")
	end

	if player:getVehicle() ~= vehicle then
		return true, getText("UI_PLib_ErrorRadioVehicleNotInside")
	end

	local seat = vehicle:getSeat(player)
	if not vehicle:canSwitchSeat(seat, 0) and seat ~= 0 then
		return true, getText("UI_PLib_ErrorRadioVehicleCannotReach")
	end

	return false
end

function PTimedActionF.CanInteractRadio(self, player)
	if self.ActionArgsSerialized.RadioDevice.type == "Item" then
		if not player:isEquipped(self.Args[3])
		and not player:isEquippedClothing(self.Args[3]) then
			return true, getText("UI_PLib_ErrorRadioItemNotEquipped")
		end
	elseif self.ActionArgsSerialized.RadioDevice.type == "Object" then
		if PTimedActionF.CanInteractWorldObject(
			player, self.Args[3], PDefine.CanInteractMedium
		)
		then
			return true, getText("UI_PLib_ErrorRadioObjectTooFar")
		end
	elseif self.ActionArgsSerialized.RadioDevice.type == "VehiclePart" then
		local err, status = PTimedActionF.CanInteractVehicleRadio(
			player, self.Args[3]
		)
		if err then
			return true, status
		end
	end
	return false
end
