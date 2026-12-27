function PTimedActionF.CanPlayerBeInTargetVehicleWindow(self, player)
	if player:getVehicle() ~= self.Args[2]:getVehicle() then
		return true, getText("UI_PLib_ErrorNotInTargetVehicle")
	end
	return false
end

function PTimedActionF.CanVehicleWindowSeatExist(self, player)
	local windowPart = self.Args[2]
	local vehicle = windowPart:getVehicle()
	local area = windowPart:getArea()
	local seatPart = area and vehicle and vehicle:getPartById(area)
	if not seatPart then
		return true, getText("UI_PLib_ErrorWindowSeatNotFound")
	end
	return false
end

function PTimedActionF.CanPlayerBeInVehicleWindowSeat(self, player)
	local windowPart = self.Args[2]
	local vehicle = windowPart:getVehicle()
	local area = windowPart:getArea()
	local seatPart = area and vehicle and vehicle:getPartById(area)
	if not seatPart then
		return true, getText("UI_PLib_ErrorWindowSeatNotFound")
	end

	local playerSeat = vehicle:getSeat(player)
	local windowSeat = seatPart:getContainerSeatNumber()
	if playerSeat ~= windowSeat then
		return true, getText("UI_PLib_ErrorNotInWindowSeat")
	end
	return false
end
