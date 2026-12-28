PActionDisplay = PActionDisplay or ISBaseObject:derive("PActionDisplay")

local function formatWait(action)
	return getText(
		"UI_PLib_SpecialActionWaitDisplay",
		action.ActionArgsSerialized.Minutes
	), nil
end

local function formatRepeat(action)
	return getText(
		"UI_PLib_SpecialActionRepeatDisplay",
		action.ActionArgsSerialized.Count
	), nil
end

local function formatSpecialPathFind(action)
	return string.format("%s %d,%d,%d",
		action.ActionName,
		math.floor(action.ActionArgsSerialized.Location.x),
		math.floor(action.ActionArgsSerialized.Location.y),
		action.ActionArgsSerialized.Location.z
	), nil
end

local function getContainerLabel(container)
	if container.containerType == "container" then
		return string.format("%s@%d,%d,%d,%d",
			container.container.name,
			container.container.x,
			container.container.y,
			container.container.z,
			container.container.index
		)
	end

	local containerType = container.containerType
	local key = "UI_PLib_" .. containerType:sub(1, 1):upper()
		.. containerType:sub(2)
	local label = getText(key)
	if label ~= key then
		return label
	end

	return getText("UI_PLib_Unknown")
end

local function formatInventoryTransfer(action, first)
	local isBatched = action.Kind == "Batched"
	local args = isBatched and action.CommonArgs or first.ActionArgsSerialized
	local count = isBatched and #action.PerItemArgs.ItemTransfer.ids or 1
	local source = getContainerLabel(args.SourceContainer)
	local destination = getContainerLabel(args.DestContainer)

	local name = getText(
		"UI_PLib_Transfer", first.ActionArgsSerialized.ItemTransfer.name
	)
	if isBatched then
		name = string.format("%s (%d)", name, count)
	end

	return name, getText("UI_PLib_TransferFromTo", source, destination)
end

local function formatWalkTo(action)
	return string.format("%s %d,%d,%d",
		action.ActionName,
		action.ActionArgsSerialized.Location.x,
		action.ActionArgsSerialized.Location.y,
		action.ActionArgsSerialized.Location.z
	), nil
end

local function formatItem(name, item)
	return string.format("%s %s", name, item.name), nil
end

local function formatItemArgument(argumentName)
	return function(action)
		return formatItem(
			action.ActionName,
			action.ActionArgsSerialized[argumentName]
		)
	end
end

local function getObjectName(moveObject)
	if moveObject == PTimedActionF.NoneRetv then
		return getText("UI_PLib_Unknown")
	end
	if not moveObject.name then
		return getText("UI_PLib_Unknown")
	end

	return Translator.getMoveableDisplayName(moveObject.name)
end

local function formatMove(action)
	local serialized = action.ActionArgsSerialized
	local title = ""
	local tooltip = ""
	local object_name = ""
	if serialized.MoveMode == "place" then
		title = getText("UI_PLib_ActionMovablePlace")
	elseif serialized.MoveMode == "pickup" then
		title = getText("UI_PLib_ActionMovablePickUp")
	elseif serialized.MoveMode == "rotate" then
		title = getText("UI_PLib_ActionMovableRotate")
	elseif serialized.MoveMode == "scrap" then
		title = getText("UI_PLib_ActionMovableScrap")
	elseif serialized.MoveMode == "repair" then
		title = getText("UI_PLib_ActionMovableRepair")
	end
	if serialized.MoveItem == PTimedActionF.NoneRetv then
		object_name = getObjectName(serialized.MoveObject)
	else
		object_name = serialized.MoveItem.name
	end
	title = string.format("%s %s", title, object_name)
	if serialized.MoveDirection ~= PTimedActionF.NoneRetv then
		local direction = ""
		if serialized.MoveDirection == "N" then
			direction = getText("UI_PLib_North")
		elseif serialized.MoveDirection == "E" then
			direction = getText("UI_PLib_East")
		elseif serialized.MoveDirection == "S" then
			direction = getText("UI_PLib_South")
		elseif serialized.MoveDirection == "W" then
			direction = getText("UI_PLib_West")
		end
		title = getText("UI_PLib_FromTo", title, direction)
	end
	tooltip = getText("UI_PLib_AtCoordinates",
		serialized.MoveLocation.x,
		serialized.MoveLocation.y,
		serialized.MoveLocation.z
	)
	return title, tooltip
end

local function formatHandcraft(action)
	local serialized = action.ActionArgsSerialized
	local recipe = ScriptManager.instance:getCraftRecipe(
		serialized.CraftRecipe.recipe
	)
	local name = recipe and recipe:getTranslationName()
	local tooltip = nil

	if serialized.CraftBench ~= PTimedActionF.NoneRetv then
		local moveProps = ISMoveableSpriteProps.new(serialized.CraftObject.sprite)
		tooltip = getText("UI_PLib_ObjectAtCoordinates",
			serialized.CraftObject.name,
			serialized.CraftObject.x,
			serialized.CraftObject.y,
			serialized.CraftObject.z
		)
	end

	return name, tooltip
end

local function formatPathfind(action)
	local goal = action.ActionArgsSerialized.PathfindGoal
	if not goal.type then
		return action.ActionName, nil
	end

	local goalType = goal.type

	if goalType == "LocationF" then
		return string.format("%s %s,%s,%s",
			action.ActionName,
			goal.x,
			goal.y,
			goal.z
		), nil
	end

	if goalType == "Nearest" or goalType == "NearestPreferred" then
		if #goal.locations >= 3 then
			return string.format("%s %d,%d,%d",
				action.ActionName,
				goal.locations[1],
				goal.locations[2],
				goal.locations[3]
			), nil
		end
		return action.ActionName, nil
	end

	if goalType == "SitOnFurniture" then
		local furnitureName = goal.sprite
			and PUtils.getDisplayNameFromSprite(goal.sprite)
			or getText("UI_PLib_Furniture")
		return getText(
			"UI_PLib_ActionFurniture",
			action.ActionName,
			furnitureName
		), getText(
			"UI_PLib_AtCoordinates",
			goal.x, goal.y, goal.z
		)
	end

	if goalType == "GrabCorpse" then
		return getText("UI_PLib_GrabCorpse", action.ActionName),
			getText("UI_PLib_AtCoordinates",
				goal.corpse.x,
				goal.corpse.y,
				goal.corpse.z
			)
	end

	if goalType == "VehicleAdjacent"
		or goalType == "VehicleArea"
		or goalType == "VehicleSeat"
	then
		local tooltip = getText(
			"UI_PLib_VehicleAt",
			goal.vehicle.name,
			tostring(goal.vehicle.id),
			string.format("%d,%d,%d",
				goal.vehicle.x,
				goal.vehicle.y,
				goal.vehicle.z
			)
		)
		if goalType == "VehicleSeat" then
			return getText(
				"UI_PLib_VehicleSeat",
				action.ActionName,
				goal.vehicle.name,
				tostring(goal.extra)
			), tooltip
		end
		if goalType == "VehicleArea" then
			return getText(
				"UI_PLib_VehicleArea",
				action.ActionName,
				goal.vehicle.name,
				tostring(goal.extra)
			), tooltip
		end
		return string.format("%s %s", action.ActionName, goal.vehicle.name), tooltip
	end

	return action.ActionName, nil
end

local function strFormatVehicleWithPart(name, vehicle, part)
	return string.format("%s %s", name, part.name), getText(
		"UI_PLib_VehicleAt",
		vehicle.name, vehicle.id,
		string.format("%d,%d,%d", vehicle.x, vehicle.y, vehicle.z)
	)
end

local function formatVehicleWithPart(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.Vehicle,
		action.ActionArgsSerialized.VehiclePart
	)
end

local function formatVehiclePart(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.VehiclePart.vehicle,
		action.ActionArgsSerialized.VehiclePart
	)
end

local function formatVehicleFuelTank(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.VehicleFuelTank.vehicle,
		action.ActionArgsSerialized.VehicleFuelTank
	)
end

local function formatVehicleEngine(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.VehicleEngine.vehicle,
		action.ActionArgsSerialized.VehicleEngine
	)
end

local function formatDeflateInflateTire(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.VehicleTire.vehicle,
		action.ActionArgsSerialized.VehicleTire
	)
end

local function formatEnterVehicle(action)
	return string.format("%s %s",
		action.ActionName,
		getText(
			"UI_PLib_Seat",
			action.ActionArgsSerialized.VehicleSeat
		)
	), getText(
		"UI_PLib_VehicleAt",
		action.ActionArgsSerialized.Vehicle.name,
		action.ActionArgsSerialized.Vehicle.id,
		string.format("%d,%d,%d",
			action.ActionArgsSerialized.Vehicle.x,
			action.ActionArgsSerialized.Vehicle.y,
			action.ActionArgsSerialized.Vehicle.z
		)
	)
end

local function formatOpenCloseVehicleWindow(action)
	local title = "UI_PLib_ActionVehicleCloseDoor"
	if action.ActionArgsSerialized.VehicleWindowOpen then
		title = "UI_PLib_ActionVehicleOpenDoor"
	end
	return strFormatVehicleWithPart(
		getText(title),
		action.ActionArgsSerialized.VehicleWindow.vehicle,
		action.ActionArgsSerialized.VehicleWindow
	)
end

local function formatLockUnlockVehicle(action)
	local title = "UI_PLib_ActionUnlockVehicleDoors"
	local vehicle = action.ActionArgsSerialized.Vehicle
	if action.ActionArgsSerialized.VehicleDoorLocked then
		title = "UI_PLib_ActionLockVehicleDoors"
	end
	return getText(title), getText(
		"UI_PLib_VehicleAt",
		vehicle.name, vehicle.id,
		string.format("%d,%d,%d", vehicle.x, vehicle.y, vehicle.z)
	)
end

local function formatRefuelFromGasPump(action)
	return action.ActionName, string.format(
		"%s\n%s",
		action.ActionArgsSerialized.VehicleFuelTank.name,
		getText("UI_PLib_ObjectAtCoordinates",
			getText("UI_PLib_GasPump"),
			action.ActionArgsSerialized.FuelStation.x,
			action.ActionArgsSerialized.FuelStation.y,
			action.ActionArgsSerialized.FuelStation.z
		)
	)
end

local function formatAddGasolineToVehicle(action)
	return string.format("%s", action.ActionName), nil
end

local function formatTakeFuel(action)
	return string.format("%s %s %s",
		action.ActionName,
		getText("UI_PLib_With"),
		action.ActionArgsSerialized.PetrolCan.name
	), getText("UI_PLib_ObjectAtCoordinates",
		getText("UI_PLib_GasPump"),
		action.ActionArgsSerialized.FuelStation.x,
		action.ActionArgsSerialized.FuelStation.y,
		action.ActionArgsSerialized.FuelStation.z
	)
end

local function formatSwitchVehicleSeat(action)
	return string.format("%s #%s",
		action.ActionName,
		action.ActionArgsSerialized.VehicleSeatTo
	), nil
end

local function formatWashVehicle(action)
	return string.format("%s %s",
		action.ActionName, action.ActionArgsSerialized.VehiclePartId
	), getText(
		"UI_PLib_VehicleAt",
		action.ActionArgsSerialized.Vehicle.name,
		action.ActionArgsSerialized.Vehicle.id,
		string.format("%d,%d,%d",
			action.ActionArgsSerialized.Vehicle.x,
			action.ActionArgsSerialized.Vehicle.y,
			action.ActionArgsSerialized.Vehicle.z
		)
	)
end

local function formatRemoveBurntVehicle(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.Vehicle.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.Vehicle.x,
		action.ActionArgsSerialized.Vehicle.y,
		action.ActionArgsSerialized.Vehicle.z
	)
end

local function formatSmashIsoWindow(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.Window.object.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.Window.object.x,
		action.ActionArgsSerialized.Window.object.y,
		action.ActionArgsSerialized.Window.object.z
	)
end

local function formatSmashVehicleWindow(action)
	return strFormatVehicleWithPart(
		action.ActionName,
		action.ActionArgsSerialized.Window.VehiclePart.vehicle,
		action.ActionArgsSerialized.Window.VehiclePart
	)
end

local function formatSmashWindow(action)
	local serialized = action.ActionArgsSerialized.Window
	if serialized.type == "IsoWindow" then
		return formatSmashIsoWindow(action)
	elseif serialized.type == "VehicleWindow" then
		return formatSmashVehicleWindow(action)
	end
end

local function formatAttachTrailer(action)
	return string.format("%s %s",
		action.ActionName,
		getText("UI_PLib_FromTo",
			action.ActionArgsSerialized.VehicleA.name,
			action.ActionArgsSerialized.VehicleB.name
		)
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.VehicleA.x,
		action.ActionArgsSerialized.VehicleA.y,
		action.ActionArgsSerialized.VehicleA.z
	)
end

local function formatDetachTrailer(action)
	return string.format("%s %s %s",
		action.ActionName,
		getText("UI_PLib_Of"),
		action.ActionArgsSerialized.Vehicle.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.Vehicle.x,
		action.ActionArgsSerialized.Vehicle.y,
		action.ActionArgsSerialized.Vehicle.z
	)
end

local function formatRadioAction(action)
	local mode = action.ActionArgsSerialized.RadioMode
	local device = action.ActionArgsSerialized.RadioDevice
	local title = nil
	local tooltip = nil
	if device.type == "Item" then
		tooltip = device.value.name
	elseif device.type == "Object" then
		tooltip = getText("UI_PLib_ObjectAtCoordinates",
			device.value.name,
			device.value.x,
			device.value.y,
			device.value.z
		)
	elseif device.type == "VehiclePart" then
		tooltip = getText(
			"UI_PLib_VehicleAt",
			device.value.vehicle.name, device.value.vehicle.id,
			string.format("%d,%d,%d",
				device.value.vehicle.x,
				device.value.vehicle.y,
				device.value.vehicle.z
			)
		)
	end
	if mode == "SetChannel" then
		title = string.format("%s %s MHz",
			getText("UI_PLib_ActionRadioSetChannel"),
			action.ActionArgsSerialized.RadioSecondaryItem.value / 1000
		)
	elseif mode == "SetVolume" then
		title = string.format("%s %s",
			getText("UI_PLib_ActionRadioSetVolume"),
			action.ActionArgsSerialized.RadioSecondaryItem.value * 10
		)
	elseif mode == "MuteMicrophone" then
		if action.ActionArgsSerialized.RadioSecondaryItem.value then
			title = getText("UI_PLib_ActionRadioMuteMicrophone")
		else
			title = getText("UI_PLib_ActionRadioUnMuteMicrophone")
		end
	else
		title = getText("UI_PLib_ActionRadio" .. mode)
	end

	return title, tooltip
end

local function formatEquipWeapon(action)
	local title = formatItem(
		action.ActionName,
		action.ActionArgsSerialized.Equipable
	)

	return title, string.format(
		"%s: %s\n%s: %s",
		getText("UI_PLib_ActionEquipPrimary"),
		tostring(action.ActionArgsSerialized.Primary),
		getText("UI_PLib_ActionEquipTwoHands"),
		tostring(action.ActionArgsSerialized.TwoHands)
	)
end

local function formatGrab(action)
	local name = getText("UI_PLib_Grab",
		action.ActionArgsSerialized.GrabItem.name
	)
	local dest = getContainerLabel(PTimedActionF.serializeContainer(
		getPlayerInventory(getPlayer():getPlayerNum()).inventory
	))
	return name, getText(
		"UI_PLib_TransferFromTo",
		getText("UI_PLib_Floor"),
		dest
	)
end

local function formatRestInBed(action)
	return string.format("%s, %s",
		action.ActionName, action.ActionArgsSerialized.BedObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.BedObject.x,
		action.ActionArgsSerialized.BedObject.y,
		action.ActionArgsSerialized.BedObject.z
	)
end

local function formatOpenDoor(action)
	return string.format("%s %s",
		action.ActionName, action.ActionArgsSerialized.DoorObject.name
	),
	getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.DoorObject.x,
		action.ActionArgsSerialized.DoorObject.y,
		action.ActionArgsSerialized.DoorObject.z
	)
end
local function formatOpenWindow(action)
	return string.format("%s %s",
		action.ActionName, action.ActionArgsSerialized.WindowObject.name
	),
	getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.WindowObject.x,
		action.ActionArgsSerialized.WindowObject.y,
		action.ActionArgsSerialized.WindowObject.z
	)
end

local function formatGrabCorpse(action)
	return action.ActionName,
	getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.Corpse.x,
		action.ActionArgsSerialized.Corpse.y,
		action.ActionArgsSerialized.Corpse.z
	)
end

local function formatFitnessAction(action)
	return string.format("%s %s",
		action.ActionName,
		getText(
			"UI_PLib_ActionFitness_" ..
			action.ActionArgsSerialized.ExerciseDataType
		)
	), nil
end

local function formatWashYourself(action)
	return action.ActionName, getText("UI_PLib_ObjectAtCoordinates",
		action.ActionArgsSerialized.SinkObject.name,
		action.ActionArgsSerialized.SinkObject.x,
		action.ActionArgsSerialized.SinkObject.y,
		action.ActionArgsSerialized.SinkObject.z
	)
end

local function formatWashClothing(action)
	return string.format("%s %s",
		action.ActionName, action.ActionArgsSerialized.Washable.name
	), getText("UI_PLib_ObjectAtCoordinates",
		action.ActionArgsSerialized.SinkObject.name,
		action.ActionArgsSerialized.SinkObject.x,
		action.ActionArgsSerialized.SinkObject.y,
		action.ActionArgsSerialized.SinkObject.z
	)
end

local function formatWringClothing(action)
	return string.format("%s %s",
		action.ActionName, action.ActionArgsSerialized.Wringable.name
	), nil
end

local function formatAttachItemHotbar(action)
	return string.format("%s %s",
		action.ActionName,
		getText("UI_PLib_FromTo",
			action.ActionArgsSerialized.Attachable.name,
			getText("UI_PLib_ActionFurniture",
				getText(
					"IGUI_HotbarAttachment_" ..
					action.ActionArgsSerialized.AttachableSlotDefinition.type
				),
				action.ActionArgsSerialized.AttachableSlotIndex
			)
		)
	), nil
end

local function formatDetachItemHotbar(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.Attachable.name
	), nil
end

local function formatToggleLight(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.LightSwitchObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.LightSwitchObject.x,
		action.ActionArgsSerialized.LightSwitchObject.y,
		action.ActionArgsSerialized.LightSwitchObject.z
	)
end

local function formatResearchRecipe(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.ResearchableItem.name
	), nil
end

local function formatDestroyStuff(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.DestroyableObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.DestroyableObject.x,
		action.ActionArgsSerialized.DestroyableObject.y,
		action.ActionArgsSerialized.DestroyableObject.z
	)
end

local function formatBuild(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.BuildItem.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.BuildX,
		action.ActionArgsSerialized.BuildY,
		action.ActionArgsSerialized.BuildZ
	)
end

local function formatOpenMechanicsUI(action)
	return action.ActionName, getText("UI_PLib_ObjectAtCoordinates",
		action.ActionArgsSerialized.Vehicle.name,
		action.ActionArgsSerialized.Vehicle.x,
		action.ActionArgsSerialized.Vehicle.y,
		action.ActionArgsSerialized.Vehicle.z
	)
end

local function formatLight(action)
	local title = getText(
		"UI_PLib_ActionLight" .. action.ActionArgsSerialized.LightMode
	)
	return string.format("%s %s",
		title,
		action.ActionArgsSerialized.LightObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.LightObject.x,
		action.ActionArgsSerialized.LightObject.y,
		action.ActionArgsSerialized.LightObject.z
	)
end

local function formatDeviceMedia(action)
	local title
	if action.ActionArgsSerialized.DeviceMediaIsRemove then
		title = getText("UI_PLib_ActionDeviceMediaRemove")
	else
		title = getText("UI_PLib_ActionDeviceMediaAdd")
	end
	return title, getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.DeviceMediaParameter.x,
		action.ActionArgsSerialized.DeviceMediaParameter.y,
		action.ActionArgsSerialized.DeviceMediaParameter.z
	)
end

local function formatDeviceBattery(action)
	local title
	if action.ActionArgsSerialized.DeviceBatteryIsRemove then
		title = getText("UI_PLib_ActionDeviceBatteryRemove")
	else
		title = getText("UI_PLib_ActionDeviceBatteryAdd")
	end
	return title, getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.DeviceBatteryParameter.x,
		action.ActionArgsSerialized.DeviceBatteryParameter.y,
		action.ActionArgsSerialized.DeviceBatteryParameter.z
	)
end

local function formatWaterDispenserBottle(action)
	local title
	if action.ActionArgsSerialized.WaterDispenserBottle
		== PTimedActionF.NoneRetv
	then
		title = getText("UI_PLib_ActionDispenserBottleTake")
	else
		title = getText("UI_PLib_ActionDispenserBottleAdd")
	end
	return title, getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.WaterDispenserObject.x,
		action.ActionArgsSerialized.WaterDispenserObject.y,
		action.ActionArgsSerialized.WaterDispenserObject.z
	)
end

local function formatDropItem(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.DropItem.name
	), getText("UI_PLib_AtCoordinates",
		string.format("%.2f",
			action.ActionArgsSerialized.DropLocation.x +
			action.ActionArgsSerialized.DropXOffset
		),
		string.format("%.2f",
			action.ActionArgsSerialized.DropLocation.y +
			action.ActionArgsSerialized.DropYOffset
		),
		string.format("%.2f",
			action.ActionArgsSerialized.DropLocation.z +
			action.ActionArgsSerialized.DropZOffset
		)
	)
end

local function formatGenerator(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.GeneratorObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.GeneratorObject.x,
		action.ActionArgsSerialized.GeneratorObject.y,
		action.ActionArgsSerialized.GeneratorObject.z
	)
end

local function formatFluid(title, owner)
	if owner.type == "Item" then
		return formatItem(title, owner.value)
	elseif owner.type == "Object" then
		return string.format("%s %s",
			title,
			owner.value.name
		), getText("UI_PLib_AtCoordinates",
			owner.value.x,
			owner.value.y,
			owner.value.z
		)
	end
end

local function formatFluidEmpty(action)
	return formatFluid(
		action.ActionName, action.ActionArgsSerialized.LiquidContainer.owner
	)
end

local function formatFluidTranfer(action)
	return string.format("%s (%s ml)",
		action.ActionName,
		math.ceil(action.ActionArgsSerialized.FluidTransferAmount) * 10
	), getText("UI_PLib_TransferFromTo",
		action.ActionArgsSerialized.SourceFluidContainerObject.owner.value.name,
		action.ActionArgsSerialized.TargetFluidContainerObject.owner.value.name
	)
end

local function formatReadABook(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.BookItem.name
	), nil
end

local function formatBarricade(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.UnbarricadeObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.UnbarricadeObject.x,
		action.ActionArgsSerialized.UnbarricadeObject.y,
		action.ActionArgsSerialized.UnbarricadeObject.z
	)
end

local function formatPlugGenerator(action)
	local title = getText("UI_PLib_ActionUnPlugGenerator")
	if action.ActionArgsSerialized.GeneratorIsPlug then
		title = getText("UI_PLib_ActionPlugGenerator")
	end
	return string.format("%s %s",
		title,
		action.ActionArgsSerialized.GeneratorObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.GeneratorObject.x,
		action.ActionArgsSerialized.GeneratorObject.y,
		action.ActionArgsSerialized.GeneratorObject.z
	)
end

local function formatActivateGenerator(action)
	local title = getText("UI_PLib_ActionDeactivateGenerator")
	if action.ActionArgsSerialized.GeneratorIsActivate then
		title = getText("UI_PLib_ActionActivateGenerator")
	end
	return string.format("%s %s",
		title,
		action.ActionArgsSerialized.GeneratorObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.GeneratorObject.x,
		action.ActionArgsSerialized.GeneratorObject.y,
		action.ActionArgsSerialized.GeneratorObject.z
	)
end

local function formatAddFireFuel(title, item, fireplace)
	return string.format("%s %s, %s (%s)",
		title,
		fireplace.name,
		item.name,
		ISCampingMenu.timeString(
			ISCampingMenu.getFuelDurationForItem(
				instanceItem(
					item.full_type
				)
			)
		)
	), getText("UI_PLib_AtCoordinates",
		fireplace.x,
		fireplace.y,
		fireplace.z
	)
end

local function formatAddCampfireFuel(action)
	return formatAddFireFuel(
		action.ActionName,
		action.ActionArgsSerialized.CampfireFuelItem,
		action.ActionArgsSerialized.Campfire
	)
end

local function formatAddBBQFuel(action)
	return formatAddFireFuel(
		action.ActionName,
		action.ActionArgsSerialized.BBQFuelItem,
		action.ActionArgsSerialized.BBQ
	)
end

local function formatLockDoor(action)
	local title = getText("UI_PLib_ActionUnlockDoor")
	if action.ActionArgsSerialized.DoorIsLock then
		title = getText("UI_PLib_ActionLockDoor")
	end
	return string.format("%s %s",
		title,
		action.ActionArgsSerialized.DoorLockObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.DoorLockObject.x,
		action.ActionArgsSerialized.DoorLockObject.y,
		action.ActionArgsSerialized.DoorLockObject.z
	)
end

local function formatClean(action)
	return getText("UI_PLib_ObjectAtCoordinates",
		action.ActionName,
		action.ActionArgsSerialized.CleanLocation.x,
		action.ActionArgsSerialized.CleanLocation.y,
		action.ActionArgsSerialized.CleanLocation.z
	), nil
end

local function formatToggleStove(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.StoveObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.StoveObject.x,
		action.ActionArgsSerialized.StoveObject.y,
		action.ActionArgsSerialized.StoveObject.z
	)
end

local function formatPlugUnplug(action)
	return string.format("%s %s",
		action.ActionName,
		action.ActionArgsSerialized.PlugableObject.name
	), getText("UI_PLib_AtCoordinates",
		action.ActionArgsSerialized.PlugableObject.x,
		action.ActionArgsSerialized.PlugableObject.y,
		action.ActionArgsSerialized.PlugableObject.z
	)
end


local formatters = {
	[ISAddGasolineToVehicle.Type] = formatVehicleFuelTank,
	[ISAttachTrailerToVehicle.Type] = formatAttachTrailer,
	[ISCloseVehicleDoor.Type] = formatVehicleWithPart,
	[ISDeflateTire.Type] = formatDeflateInflateTire,
	[ISDetachTrailerFromVehicle.Type] = formatDetachTrailer,
	[ISEjectMagazine.Type] = formatItemArgument("Gun"),
	[ISEnterVehicle.Type] = formatEnterVehicle,
	[ISEquipWeaponAction.Type] = formatEquipWeapon,
	[ISFitnessAction.Type] = formatFitnessAction,
	[ISFixVehiclePartAction.Type] = formatItemArgument("VehicleFixPart"),
	[ISFluidEmptyAction.Type] = formatFluidEmpty,
	[ISGrabCorpseAction.Type] = formatGrabCorpse,
	[ISGrabItemAction.Type] = formatGrab,
	[ISHandcraftAction.Type] = formatHandcraft,
	[ISInflateTire.Type] = formatDeflateInflateTire,
	[ISInsertMagazine.Type] = formatItemArgument("GunMagazine"),
	[ISInstallVehiclePart.Type] = formatVehiclePart,
	[ISInventoryTransferAction.Type] = formatInventoryTransfer,
	[ISLoadBulletsInMagazine.Type] = formatItemArgument("GunMagazine"),
	[ISLockDoors.Type] = formatLockUnlockVehicle,
	[ISLockVehicleDoor.Type] = formatVehiclePart,
	[ISMoveablesAction.Type] = formatMove,
	[ISOpenCloseDoor.Type] = formatOpenDoor,
	[ISOpenCloseVehicleWindow.Type] = formatOpenCloseVehicleWindow,
	[ISOpenCloseWindow.Type] = formatOpenWindow,
	[ISOpenVehicleDoor.Type] = formatVehicleWithPart,
	[ISPathFindAction.Type] = formatPathfind,
	[ISRackFirearm.Type] = formatItemArgument("Gun"),
	[ISRadioAction.Type] = formatRadioAction,
	[ISRefuelFromGasPump.Type] = formatRefuelFromGasPump,
	[ISReloadWeaponAction.Type] = formatItemArgument("Gun"),
	[ISRemoveBurntVehicle.Type] = formatRemoveBurntVehicle,
	[ISRestAction.Type] = formatRestInBed,
	[ISSmashWindow.Type] = formatSmashWindow,
	[ISSwitchVehicleSeat.Type] = formatSwitchVehicleSeat,
	[ISTakeEngineParts.Type] = formatVehicleEngine,
	[ISRepairEngine.Type] = formatVehicleEngine,
	[ISTakeFuel.Type] = formatTakeFuel,
	[ISTakeGasolineFromVehicle.Type] = formatVehicleFuelTank,
	[ISUnequipAction.Type] = formatItemArgument("Item"),
	[ISUninstallVehiclePart.Type] = formatVehiclePart,
	[ISUnloadBulletsFromFirearm.Type] = formatItemArgument("Gun"),
	[ISUnloadBulletsFromMagazine.Type] = formatItemArgument("GunMagazine"),
	[ISUnlockVehicleDoor.Type] = formatVehiclePart,
	[ISWalkToTimedAction.Type] = formatWalkTo,
	[ISWashVehicle.Type] = formatWashVehicle,
	[ISWearClothing.Type] = formatItemArgument("Wearable"),
	[ISWashYourself.Type] = formatWashYourself,
	[ISWashClothing.Type] = formatWashClothing,
	[ISWringClothing.Type] = formatWringClothing,
	[ISAttachItemHotbar.Type] = formatAttachItemHotbar,
	[ISDetachItemHotbar.Type] = formatDetachItemHotbar,
	[ISToggleLightAction.Type] = formatToggleLight,
	[ISResearchRecipe.Type] = formatResearchRecipe,
	[ISDestroyStuffAction.Type] = formatDestroyStuff,
	[ISBuildAction.Type] = formatBuild,
	[ISOpenMechanicsUIAction.Type] = formatOpenMechanicsUI,
	[ISLightActions.Type] = formatLight,
	[ISDeviceMediaAction.Type] = formatDeviceMedia,
	[ISDeviceBatteryAction.Type] = formatDeviceBattery,
	[ISAddTakeDispenserBottle.Type] = formatWaterDispenserBottle,
	[ISDropWorldItemAction.Type] = formatDropItem,
	[ISTakeGenerator.Type] = formatGenerator,
	[ISAddFuel.Type] = formatGenerator,
	[ISPlugGenerator.Type] = formatPlugGenerator,
	[ISActivateGenerator.Type] = formatActivateGenerator,
	[ISDrinkFluidAction.Type] = formatItemArgument("DrinkItem"),
	[ISFluidTransferAction.Type] = formatFluidTranfer,
	[ISReadABook.Type] = formatReadABook,
	[ISBarricadeAction.Type] = formatBarricade,
	[ISUnbarricadeAction.Type] = formatBarricade,
	[ISAddFuelAction.Type] = formatAddCampfireFuel,
	[ISBBQAddFuel.Type] = formatAddBBQFuel,
	[ISLockDoor.Type] = formatLockDoor,
	[ISCleanBlood.Type] = formatClean,
	[ISToggleStoveAction.Type] = formatToggleStove,
	[ISPlugUnplugAction.Type] = formatPlugUnplug,

	-- Macro special actions
	Wait = formatWait,
	Repeat = formatRepeat,
	PathFind = formatSpecialPathFind,
}

function PActionDisplay.get(action)
	local first = action.Kind == "Batched" and action.First or action
	local formatter = formatters[first.ActionSubType]
	local header_tooltip = string.format(
		"%s:%s",
		first.ActionType or getText("UI_PLib_Unknown"),
		first.ActionSubType or getText("UI_PLib_Unknown")
	)

	if formatter then
		local name, tooltip = formatter(action, first)
		if tooltip then
			tooltip = string.format("%s\n%s",
				tooltip,
				header_tooltip
			)
		else
			tooltip = header_tooltip
		end
		return name, tooltip
	end

	local name = first.ActionName
		or (first.ActionObject and first.ActionObject.Type)
		or getText("UI_PLib_Unknown")

	return name, header_tooltip
end

function PActionDisplay.addToList(list, action)
	local name, tooltip = PActionDisplay.get(action)

	local item = list:addItem(name, action, tooltip)
	if not action:isSupported() then
		item.textColor = PColor.Red:toTable()
	end
	return item
end

function PActionDisplay.replaceLastInList(list, action)
	list:removeItemByIndex(#list.items)
	return PActionDisplay.addToList(list, action)
end

function PActionDisplay.updateLastInList(list, action)
	local item = list.items[#list.items]
	item.text, item.tooltip = PActionDisplay.get(action)
	return item
end
