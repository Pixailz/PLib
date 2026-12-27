function PTimedActionF.newDoorArg(field)
	return {
		serialize = function(self)
			return PTimedActionF.serializeObjectInWorld(
				self.ActionObject[field]
			)
		end,

		deserialize = function(self, player, serialized, i)
			local square = getCell():getGridSquare(
				serialized.x,
				serialized.y,
				serialized.z
			)
			if not square then
				self.deserializeError = "Cannot find square door"
				return nil
			end
			local door = square:getDoorOrWindow(serialized.north)
			if instanceof(door, "IsoDoor") or instanceof(door, "IsoThumpable") then
				return door
			end
			self.deserializeError = "Cannot find door"
			return nil
		end,
	}
end

PTimedActionArg["DoorObject"] = PTimedActionF.newDoorArg(
	"item"
)
PTimedActionArg["DoorLockObject"] = PTimedActionF.newDoorArg(
	"door"
)
