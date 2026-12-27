local function delayMs(ms, callback)
	local startTime = getTimestampMs()
	local function onTick()
		if getTimestampMs() - startTime >= ms then
			Events.OnTick.Remove(onTick)
			callback()
		end
	end
	Events.OnTick.Add(onTick)
end

function PTimedActionF.CanAttachTrailer(self, player)
	local vehicleA = self.Args[2]
	local vehicleB = self.Args[3]
	local attachmentA = self.Args[4]
	local attachmentB = self.Args[5]

	if not vehicleA:attachmentExist(attachmentA)
		or not vehicleB:attachmentExist(attachmentB) then
		return true, getText("UI_PLib_ErrorVehicleAttachmentNotFound")
	end

	if vehicleA:getVehicleTowing() then
		return true, getText("UI_PLib_ErrorVehicleAlreadyTowing")
	end

	if not vehicleA:canAttachTrailer(vehicleB, attachmentA, attachmentB) then
		return true, getText("UI_PLib_ErrorCannotAttachTrailer")
	end
	local status, err = PTimedActionF.CanInteractVehicleAttachment(
		player, vehicleB, attachmentB, PDefine.CanInteractMedium
	)

	if status then
		return true, err
	end

	return false
end
