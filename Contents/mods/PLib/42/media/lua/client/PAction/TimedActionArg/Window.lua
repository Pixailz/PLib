PTimedActionArg["Window"] = {
    serialize = function(self)
        local window = self.ActionObject.window
		if not window then
			return NoneRetv
		end
        if instanceof(window, "IsoWindow") then
            return PTimedActionF.serializeIsoWindow(window)
        elseif instanceof(window, "VehicleWindow") then
            return PTimedActionF.serializeVehicleWindow(window)
        end
        return nil
    end,

    deserialize = function(self, player, serialized)
        if serialized.type == "IsoWindow" then
            return PTimedActionF.deserializeIsoWindow(
				self, serialized
			)
        elseif serialized.type == "VehicleWindow" then
            return PTimedActionF.deserializeVehicleWindow(
                self, serialized
            )
        end
        self.deserializeError = "Window type not implemented"
        return nil
    end,
}
