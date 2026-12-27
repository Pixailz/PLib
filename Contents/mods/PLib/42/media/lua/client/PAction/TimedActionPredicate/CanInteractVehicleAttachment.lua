function PTimedActionF.CanInteractVehicleAttachment(
	player, vehicle, attachment, dist
)
	if not vehicle or not vehicle:attachmentExist(attachment) then
		return true, getText("UI_PLib_ErrorVehicleAttachmentNotFound")
	end

	local position = vehicle:getAttachmentWorldPos(
		attachment, Vector3f.new()
	)

	if not position then
		return true, getText("UI_PLib_ErrorVehicleAttachmentNotFound")
	end

	local distance = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		position:x(),
		position:y()
	)

	PLib.L:debug(string.format(
		"Vehicle attachment distance from player %.2f ( > %.2f)", distance, dist
	))

	if distance > dist then
		return true, getText("UI_PLib_ErrorVehicleAttachmentTooFar")
	end

	return false
end
