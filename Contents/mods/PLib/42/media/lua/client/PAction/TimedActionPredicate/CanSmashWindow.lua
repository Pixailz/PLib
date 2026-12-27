local function CanSmashIsoWindow(player, window)
    if PTimedActionF.CanInteractWorldObject(player, window, PDefine.CanInteractShort)
	then
        return true, getText("UI_PLib_ErrorWindowTooFar")
    end
    return false
end

local function CanSmashVehicleWindow(player, part)
    if not part then
        return true, getText("UI_PLib_ErrorVehiclePartNotFound")
    end
    local status, err = PTimedActionF.CanInteractVehiclePart(player, part)
    if status then
        return true, err
    end
    return false
end

function PTimedActionF.CanSmashWindow(self, player)
    local window = self.Args[2]
    local windowVehicle = self.Args[3]
    if not window then
        return true, getText("UI_PLib_ErrorWindowNotFound")
    end
    if instanceof(window, "IsoWindow") then
        return CanSmashIsoWindow(player, window)
    end
    if instanceof(window, "VehicleWindow") then
        return CanSmashVehicleWindow(player, windowVehicle)
    end
    return true, getText("UI_PLib_ErrorInvalidWindow")
end
