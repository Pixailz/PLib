function PTimedActionF.newObjectInWorldArg(
	field,
	errorMessage
)
	return {
		serialize = function(self)
			local serialized = PTimedActionF.serializeObjectInWorld(
				self.ActionObject[field]
			)
			if serialized == PTimedActionF.NoneRetv then
				return PTimedActionF.NoneRetv
			end
			return serialized
		end,
		deserialize = function(self, player, serialized)
			local _, obj = PTimedActionF.deserializeObjectInWorld(
				serialized
			)
			if not obj then
				self.deserializeError = errorMessage
			end
			return obj
		end,
	}
end

PTimedActionArg["BedObject"] = PTimedActionF.newObjectInWorldArg(
	"bed",
	"Cannot retrieve bed"
)
PTimedActionArg["FuelStation"] = PTimedActionF.newObjectInWorldArg(
	"fuelStation",
	"Cannot retrieve fuel station"
)
PTimedActionArg["WaterObject"] = PTimedActionF.newObjectInWorldArg(
	"waterObject",
	"Cannot retrieve water object"
)
PTimedActionArg["MoveObject"] = PTimedActionF.newObjectInWorldArg(
	"object",
	"Cannot retrieve move object"
)
PTimedActionArg["SinkObject"] = PTimedActionF.newObjectInWorldArg(
	"sink",
	"Cannot retrieve sink object"
)
PTimedActionArg["LightSwitchObject"] = PTimedActionF.newObjectInWorldArg(
	"object",
	"Cannot retrieve light switch object"
)
PTimedActionArg["DestroyableObject"] = PTimedActionF.newObjectInWorldArg(
	"item",
	"Cannot retrieve destroyable object"
)
PTimedActionArg["WindowObject"] = PTimedActionF.newObjectInWorldArg(
	"object",
	"Cannot retrieve window object"
)
PTimedActionArg["LightObject"] = PTimedActionF.newObjectInWorldArg(
	"lightswitch",
	"Cannot retrieve light object"
)
PTimedActionArg["WaterDispenserObject"] = PTimedActionF.newObjectInWorldArg(
	"waterdispenser",
	"Cannot retrieve water dispenser object"
)
PTimedActionArg["GeneratorObject"] = PTimedActionF.newObjectInWorldArg(
	"generator",
	"Cannot retrieve generator object"
)
PTimedActionArg["BarricadeObject"] = PTimedActionF.newObjectInWorldArg(
	"item",
	"Cannot retrieve barricade object"
)
PTimedActionArg["UnbarricadeObject"] = PTimedActionF.newObjectInWorldArg(
	"item",
	"Cannot retrieve unbarricade object"
)
PTimedActionArg["BBQ"] = PTimedActionF.newObjectInWorldArg(
	"fireplace",
	"Cannot retrieve fireplace object"
)
PTimedActionArg["StoveObject"] = PTimedActionF.newObjectInWorldArg(
	"object",
	"Cannot retrieve stove object"
)
PTimedActionArg["PlugableObject"] = PTimedActionF.newObjectInWorldArg(
	"object",
	"Cannot retrieve plugable object"
)
