function PTimedActionF.newVehicleArg(field)
	return {
		serialize = function(self)
			return PTimedActionF.serializeVehicle(
				self.ActionObject[field]
			)
		end,
		deserialize = function(self, player, serialized)
			local err, part = PTimedActionF.deserializeVehicle(
				serialized
			)
			if err then
				self.deserializeError = err
			end
			return part
		end,
	}
end

PTimedActionArg["Vehicle"] = PTimedActionF.newVehicleArg(
	"vehicle"
)
PTimedActionArg["VehicleA"] = PTimedActionF.newVehicleArg(
	"vehicleA"
)
PTimedActionArg["VehicleB"] = PTimedActionF.newVehicleArg(
	"vehicleB"
)
