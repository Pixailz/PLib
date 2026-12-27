function PTimedActionF.newFireplaceFuelAmount(field, item_index)
	return {
		serialize = function(self)
			return self.ActionObject[field]
		end,
		deserialize = function(self, player)
			return ISCampingMenu.getFuelDurationForItem(self.Args[item_index])
		end
	}
end

PTimedActionArg["CampfireFuelAmount"] = PTimedActionF.newFireplaceFuelAmount(
	"fuelAmt", 3
)
PTimedActionArg["BBQFuelAmount"] = PTimedActionF.newFireplaceFuelAmount(
	"fuelAmt", 3
)
