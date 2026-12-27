function PTimedActionF.CanEnterVehicleSeatInstalled(self, player)
	local vehicle = self.Args[2]
	local seat = self.Args[3]
	if not vehicle:isSeatInstalled(seat) then
		return true, getText("UI_PLib_ErrorVehicleSeatNotInstalled")
	end
	return false
end

function PTimedActionF.CanEnterVehiclePlayerIsOutside(self, player)
	if PTimedActionF.isInVehicle(player) then
		return true, getText("UI_PLib_ErrorAlreadyInVehicle")
	end
	return false
end

function PTimedActionF.CanEnterVehicleSeatUnoccupied(self, player)
	local vehicle = self.Args[2]
	local seat = self.Args[3]
	if vehicle:isSeatOccupied(seat) then
		return true, getText("UI_PLib_ErrorVehicleSeatOccupied")
	end
	return false
end

function PTimedActionF.CanEnterVehicleSeatAccess(self, player)
	local vehicle = self.Args[2]
	local seat = self.Args[3]
	local parts = {}
	local door1 = vehicle:getPassengerDoor(seat)
	local door2 = vehicle:getPassengerDoor2(seat)

	if door1 then
		table.insert(parts, door1)
	end
	if door2 and door2 ~= door1 then
		table.insert(parts, door2)
	end

	local hasUsableDoor = false
	local hasOpenUnlockedDoor = false
	local isNear = false

	for _, part in ipairs(parts) do
		if not PTimedActionF.CanInteractVehiclePart(player, part) then
			isNear = true
		end

		local door = part:getDoor()
		if door and part:getInventoryItem() then
			hasUsableDoor = true
			if door:isOpen() and not door:isLocked() then
				hasOpenUnlockedDoor = true
			end
		end
	end

	if #parts == 0 then
		local outside = vehicle:getPassengerPosition(seat, "outside")
		if not outside then
			return true, getText("UI_PLib_ErrorPassengerPositionNotFound")
		end

		local pos = Vector3f.new()
		vehicle:getWorldPos(outside:getOffset(), pos)
		isNear = player:DistToSquared(pos:x(), pos:y()) <= 2 * 2
	end

	if not isNear then
		return true, getText("UI_PLib_ErrorTooFarFromVehicle")
	end
	if hasUsableDoor and not hasOpenUnlockedDoor then
		return true, getText("UI_PLib_ErrorPassengerDoorNotReady")
	end

	return false
end
