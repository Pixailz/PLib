function PTimedActionF.newFieldArg(field, can_be_missing)
	return {
		serialize = function(self)
			if can_be_missing and self.ActionObject[field] == nil then
				return PTimedActionF.NoneRetv
			end
			return self.ActionObject[field]
		end,
		deserialize = function(self, player, serialized)
			return serialized
		end,
	}
end

PTimedActionArg["FixerNum"] = PTimedActionF.newFieldArg(
	"fixerNum"
)
PTimedActionArg["FixingNum"] = PTimedActionF.newFieldArg(
	"fixingNum"
)
PTimedActionArg["GrabTime"] = PTimedActionF.newFieldArg(
	"maxTime"
)
PTimedActionArg["MapCenterX"] = PTimedActionF.newFieldArg(
	"centerX"
)
PTimedActionArg["MapCenterY"] = PTimedActionF.newFieldArg(
	"centerY"
)
PTimedActionArg["MapZoom"] = PTimedActionF.newFieldArg(
	"zoom"
)
PTimedActionArg["MaxTimeInit"] = PTimedActionF.newFieldArg(
	"maxTimeInit"
)
PTimedActionArg["MoveMode"] = PTimedActionF.newFieldArg(
	"mode"
)
PTimedActionArg["Primary"] = PTimedActionF.newFieldArg(
	"primary"
)
PTimedActionArg["TwoHands"] = PTimedActionF.newFieldArg(
	"twoHands"
)
PTimedActionArg["Unequip"] = PTimedActionF.newFieldArg(
	"unequip"
)
PTimedActionArg["UnequipPrimary"] = PTimedActionF.newFieldArg(
	"unequipPrimary"
)
PTimedActionArg["UnequipSecondary"] = PTimedActionF.newFieldArg(
	"unequipSecondary"
)
PTimedActionArg["UseAnimations"] = PTimedActionF.newFieldArg(
	"useAnimations"
)
PTimedActionArg["VehicleDoorLocked"] = PTimedActionF.newFieldArg(
	"locked"
)
PTimedActionArg["VehiclePartArea"] = PTimedActionF.newFieldArg(
	"area"
)
PTimedActionArg["VehiclePartId"] = PTimedActionF.newFieldArg(
	"id"
)
PTimedActionArg["VehicleSeat"] = PTimedActionF.newFieldArg(
	"seat"
)
PTimedActionArg["VehicleSeatTo"] = PTimedActionF.newFieldArg(
	"seatTo"
)
PTimedActionArg["VehicleWindowOpen"] = PTimedActionF.newFieldArg(
	"open"
)
PTimedActionArg["WaterTainted"] = PTimedActionF.newFieldArg(
	"waterTaintedCL"
)
PTimedActionArg["Attachment"] = PTimedActionF.newFieldArg(
	"attachment"
)
PTimedActionArg["AttachmentA"] = PTimedActionF.newFieldArg(
	"attachmentA"
)
PTimedActionArg["AttachmentB"] = PTimedActionF.newFieldArg(
	"attachmentB"
)
PTimedActionArg["Exercise"] = PTimedActionF.newFieldArg(
	"exercise"
)
PTimedActionArg["ExerciseTime"] = PTimedActionF.newFieldArg(
	"timeToExe"
)
PTimedActionArg["ExerciseDataType"] = PTimedActionF.newFieldArg(
	"exeDataType"
)
PTimedActionArg["WashableNoSoap"] = PTimedActionF.newFieldArg(
	"noSoap"
)
PTimedActionArg["AttachableSlot"] = PTimedActionF.newFieldArg(
	"slot"
)
PTimedActionArg["AttachableSlotIndex"] = PTimedActionF.newFieldArg(
	"slotIndex"
)
PTimedActionArg["CornerCounter"] = PTimedActionF.newFieldArg(
	"cornerCounter"
)
PTimedActionArg["BuildX"] = PTimedActionF.newFieldArg(
	"x"
)
PTimedActionArg["BuildY"] = PTimedActionF.newFieldArg(
	"y"
)
PTimedActionArg["BuildZ"] = PTimedActionF.newFieldArg(
	"z"
)
PTimedActionArg["BuildNorth"] = PTimedActionF.newFieldArg(
	"north"
)
PTimedActionArg["BuildTime"] = PTimedActionF.newFieldArg(
	"maxTime"
)
PTimedActionArg["RadioMode"] = PTimedActionF.newFieldArg(
	"mode"
)
PTimedActionArg["LightMode"] = PTimedActionF.newFieldArg(
	"mode"
)
PTimedActionArg["DeviceMediaIsRemove"] = PTimedActionF.newFieldArg(
	"isRemove"
)
PTimedActionArg["DeviceBatteryIsRemove"] = PTimedActionF.newFieldArg(
	"isRemove"
)
PTimedActionArg["DropXOffset"] = PTimedActionF.newFieldArg(
	"xoffset"
)
PTimedActionArg["DropYOffset"] = PTimedActionF.newFieldArg(
	"yoffset"
)
PTimedActionArg["DropZOffset"] = PTimedActionF.newFieldArg(
	"zoffset"
)
PTimedActionArg["DropRotation"] = PTimedActionF.newFieldArg(
	"rotation"
)
PTimedActionArg["DropIsMultiple"] = PTimedActionF.newFieldArg(
	"isMultiple"
)
PTimedActionArg["DrinkPercentage"] = PTimedActionF.newFieldArg(
	"percentage"
)
PTimedActionArg["FluidTransferAmount"] = PTimedActionF.newFieldArg(
	"amount"
)
PTimedActionArg["BarricadeIsMetal"] = PTimedActionF.newFieldArg(
	"isMetal"
)
PTimedActionArg["BarricadeIsMetalBar"] = PTimedActionF.newFieldArg(
	"isMetalBar"
)
PTimedActionArg["GeneratorIsPlug"] = PTimedActionF.newFieldArg(
	"plug"
)
PTimedActionArg["GeneratorIsActivate"] = PTimedActionF.newFieldArg(
	"activate"
)
PTimedActionArg["DoorIsLock"] = PTimedActionF.newFieldArg(
	"lock"
)


PTimedActionArg["AlwaysTurnOn"] = PTimedActionF.newFieldArg(
	"alwaysTurnOn",
	true
)
PTimedActionArg["EatPercentage"] = PTimedActionF.newFieldArg(
	"eatPercentage",
	true
)
PTimedActionArg["VariableInputRatio"] = PTimedActionF.newFieldArg(
	"variableInputRatio",
	true
)
PTimedActionArg["MoveDirection"] = PTimedActionF.newFieldArg(
	"direction",
	true
)
PTimedActionArg["UnequipReason"] = PTimedActionF.newFieldArg(
	"reason",
	true
)

