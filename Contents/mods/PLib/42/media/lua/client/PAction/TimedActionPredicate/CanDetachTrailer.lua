function PTimedActionF.CanDetachTrailer(self, player)
    local vehicle = self.Args[2]
    local attachment = self.Args[3]

    if not vehicle:attachmentExist(attachment) then
        return true, getText("UI_PLib_ErrorVehicleAttachmentNotFound")
    end

    if not vehicle:getVehicleTowing() then
        return true, getText("UI_PLib_ErrorNoTrailerAttached")
    end

    local status, err = PTimedActionF.CanInteractVehicleAttachment(
        player, vehicle, attachment, PDefine.CanInteractMedium
    )

    if status then
        return true, err
    end
    return false
end
