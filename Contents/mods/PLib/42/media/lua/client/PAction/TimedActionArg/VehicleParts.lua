function PTimedActionF.newVehiclePartArg(field)
	return {
		serialize = function(self)
			if self.ActionObject[field] == nil then
				return PTimedActionF.NoneRetv
			end
			return PTimedActionF.serializeVehiclePart(
				self.ActionObject[field]
			)
		end,
		deserialize = function(self, player, serialized)
			local err, part = PTimedActionF.deserializeVehiclePart(
				serialized
			)
			if err then
				self.deserializeError = err
			end
			return part
		end,
	}
end

PTimedActionArg["VehiclePart"] = PTimedActionF.newVehiclePartArg(
	"part"
)
PTimedActionArg["VehicleEngine"] = PTimedActionF.newVehiclePartArg(
	"part"
)
PTimedActionArg["VehicleFuelTank"] = PTimedActionF.newVehiclePartArg(
	"part"
)
PTimedActionArg["VehicleHood"] = PTimedActionF.newVehiclePartArg(
	"usedHood"
)
PTimedActionArg["VehicleTire"] = PTimedActionF.newVehiclePartArg(
	"part"
)
PTimedActionArg["VehicleWindow"] = PTimedActionF.newVehiclePartArg(
	"part"
)
PTimedActionArg["VehicleWindowSmash"] = PTimedActionF.newVehiclePartArg(
	"vehiclePart"
)
PTimedActionArg["VehicleFixPart"] = PTimedActionF.newVehiclePartArg(
	"vehiclePart"
)
