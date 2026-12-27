function PTimedActionF.newLocationArg(field, errorMessage)
	return {
		serialize = function(self)
			return PTimedActionF.serializeLocation(
				self.ActionObject[field]
			)
		end,
		deserialize = function(self, player, serialized)
			local location = PTimedActionF.deserializeLocation(
				serialized
			)
			if not location then
				self.deserializeError = errorMessage
			end
			return location
		end,
	}
end

PTimedActionArg["Location"] = PTimedActionF.newLocationArg(
	"location",
	"Cannot retrieve location"
)
PTimedActionArg["MoveLocation"] = PTimedActionF.newLocationArg(
	"square",
	"Cannot retrieve square"
)
PTimedActionArg["DeviceMediaParameter"] = PTimedActionF.newLocationArg(
	"parameter",
	"Cannot retrieve media parameter"
)
PTimedActionArg["DeviceBatteryParameter"] = PTimedActionF.newLocationArg(
	"parameter",
	"Cannot retrieve battery parameter"
)
PTimedActionArg["DropLocation"] = PTimedActionF.newLocationArg(
	"sq",
	"Cannot retrieve drop location"
)
PTimedActionArg["CleanLocation"] = PTimedActionF.newLocationArg(
	"square",
	"Cannot retrieve clean location"
)
