PTimedActionArg["VehicleWorkTime"] = {
	serialize = nil,
    deserialize = function(self, player, serialized)
        local part = self.Args[2]
        local install = part:getTable("install")
        local workTime = tonumber(install.time) or 50

        if self.ActionSubType == ISInstallVehiclePart.Type then
            return workTime
                - player:getPerkLevel(Perks.Mechanics) * (workTime / 15)
        end

        return workTime
    end,
}
