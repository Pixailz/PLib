function PTimedActionF.newPlayerInventoryItemArg(
	field,
	errorMessage,
	can_be_missing
)
	return {
		serialize = function(self)
			if can_be_missing and self.ActionObject[field] == nil then
				return PTimedActionF.NoneRetv
			end
			return PTimedActionF.serializeItem(
				self.ActionObject[field]
			)
		end,
		deserialize = function(self, player, serialized)
			local item = PTimedActionF.deserializeItem(
				player:getInventory(),
				serialized
			)
			if not item then
				self.deserializeError = errorMessage
			end
			return item
		end,
	}
end


PTimedActionArg["Item"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find item"
)
PTimedActionArg["GunMagazine"] = PTimedActionF.newPlayerInventoryItemArg(
	"magazine",
	"Cannot find Gun Magazine"
)
PTimedActionArg["Gun"] = PTimedActionF.newPlayerInventoryItemArg(
	"gun",
	"Cannot find Gun"
)
PTimedActionArg["Equipable"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find Equipable"
)
PTimedActionArg["WrenchItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find wrench"
)
PTimedActionArg["LiquidTankItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find liquid tank"
)
PTimedActionArg["Wearable"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find Wearable"
)
PTimedActionArg["PetrolCan"] = PTimedActionF.newPlayerInventoryItemArg(
	"petrolCan",
	"Cannot find petrol can"
)
PTimedActionArg["TirePump"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find tire pump"
)
PTimedActionArg["VehiclePartItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find vehicle item"
)
PTimedActionArg["Washable"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find washable item"
)
PTimedActionArg["Attachable"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find attachable item"
)
PTimedActionArg["Wringable"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find wringable item"
)
PTimedActionArg["ResearchableItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find researchable item"
)
PTimedActionArg["DropItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find drop item"
)
PTimedActionArg["DrinkItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find drink item"
)
PTimedActionArg["BookItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find book item"
)
PTimedActionArg["GeneratorPetrolCan"] = PTimedActionF.newPlayerInventoryItemArg(
	"petrol",
	"Cannot find petrol can item"
)
PTimedActionArg["CampfireFuelItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find campfire fuel item"
)
PTimedActionArg["BBQFuelItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find BBQ fuel item"
)
PTimedActionArg["CleanItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"cleaner",
	"Cannot find clean item"
)



PTimedActionArg["WaterItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find water item",
	true
)
PTimedActionArg["LightItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find light item",
	true
)
PTimedActionArg["DeviceMediaItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"secondaryItem",
	"Cannot find media item",
	true
)
PTimedActionArg["DeviceBatterySecondaryItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"secondaryItem",
	"Cannot find battery item",
	true
)
PTimedActionArg["WaterDispenserBottle"] = PTimedActionF.newPlayerInventoryItemArg(
	"bottle",
	"Cannot find water bottle item",
	true
)
PTimedActionArg["MoveItem"] = PTimedActionF.newPlayerInventoryItemArg(
	"item",
	"Cannot find movable item",
	true
)


PTimedActionArg["ItemTransfer"] = {
	serialize = function(self)
		return PTimedActionF.serializeItem(self.ActionObject.item)
	end,
	post_deserialize = function(self, player, serialized)
		local item = PTimedActionF.deserializeItem(
			self.Args[3], serialized, self.excludeIds
		)
		if not item then
			self.deserializeError = "Cannot find item in the source container"
		end
		return item
	end,
}

PTimedActionArg["GrabItem"] = {
	serialize = function(self)
		return PTimedActionF.serializeItem(
			self.ActionObject.item:getItem()
		)
	end,

	deserialize = function(self, player, serialized, i)
		local loot = getPlayerLoot(player:getPlayerNum())
		if loot then
			loot:refreshBackpacks()
		end
		local floorContainer = ISInventoryPage.GetFloorContainer(
			player:getPlayerNum()
		)
		local item = PTimedActionF.deserializeItem(
			floorContainer, serialized
		)
		local worldObj = item and item:getWorldItem()
		if not worldObj then
			self.deserializeError = "Cannot find item on ground: " .. tostring(
				serialized.name
			)
			return nil
		end
		return worldObj
	end,
}

