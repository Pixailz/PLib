PTimedActionId = PTimedActionId or ISBaseObject:derive("PTimedActionId")

-- Weapon related
PTimedActionId[ISUnloadBulletsFromFirearm.Type] = {
	Name = getText("UI_PLib_ActionUnloadBulletsFirearm"),
	BaseObject = ISUnloadBulletsFromFirearm,
	NewArg = {
		"Player",
		"Gun",
	},
	CanExecute = {
		PTimedActionF.CanUnloadBulletsFirearm,
	},
}
PTimedActionId[ISReloadWeaponAction.Type] = {
	Name = getText("UI_PLib_ActionReloadWeapon"),
	BaseObject = ISReloadWeaponAction,
	NewArg = {
		"Player",
		"Gun",
	},
	CanExecute = {
		PTimedActionF.CanUnloadBulletsFirearm
	},
}
PTimedActionId[ISUnloadBulletsFromMagazine.Type] = {
	Name = getText("UI_PLib_ActionUnloadBulletsMagazine"),
	BaseObject = ISUnloadBulletsFromMagazine,
	NewArg = {
		"Player",
		"GunMagazine",
	},
}
PTimedActionId[ISLoadBulletsInMagazine.Type] = {
	Name = getText("UI_PLib_ActionLoadBullets"),
	BaseObject = ISLoadBulletsInMagazine,
	NewArg = {
		"Player",
		"GunMagazine",
		"AmmoCount",
	},
}
PTimedActionId[ISInsertMagazine.Type] = {
	Name = getText("UI_PLib_ActionInsertMagazine"),
	BaseObject = ISInsertMagazine,
	NewArg = {
		"Player",
		"Gun",
		"GunMagazine",
	},
	CanExecute = {
		PTimedActionF.CanInsertMagazine,
	}
}
PTimedActionId[ISEjectMagazine.Type] = {
	Name = getText("UI_PLib_ActionEjectMagazine"),
	BaseObject = ISEjectMagazine,
	NewArg = {
		"Player",
		"Gun",
	},
	CanExecute = {
		PTimedActionF.CanInsertMagazine,
	}
}
PTimedActionId[ISRackFirearm.Type] = {
	Name = getText("UI_PLib_ActionRackFirearm"),
	BaseObject = ISRackFirearm,
	NewArg = {
		"Player",
		"Gun",
	},
	CanExecute = {
		PTimedActionF.CanUnloadBulletsFirearm
	},
}
PTimedActionId[ISEquipWeaponAction.Type] = {
	Name = getText("UI_PLib_ActionEquip"),
	BaseObject = ISEquipWeaponAction,
	NewArg = {
		"Player",
		"Equipable",
		"MaxTimeInit",
		"Primary",
		"TwoHands",
		"AlwaysTurnOn",
	},
}
PTimedActionId[ISUnequipAction.Type] = {
	Name = getText("UI_PLib_ActionUnequip"),
	BaseObject = ISUnequipAction,
	NewArg = {
		"Player",
		"Item",
		"MaxTimeInit",
		"UnequipReason",
	},
}

-- Others
PTimedActionId[ISInventoryTransferAction.Type] = {
	Name = getText("UI_PLib_ActionInventoryTransfer"),
	BaseObject = ISInventoryTransferAction,
	NewArg = {
		"Player",
		"ItemTransfer",
		"SourceContainer",
		"DestContainer",
	},
	Batch = {"ItemTransfer"},
	CanExecute = {
		PTimedActionF.CanTransferSourceContainer,
		PTimedActionF.CanTransferDestinationContainer,
	},
}
PTimedActionId[ISGrabItemAction.Type] = {
	Name = getText("UI_PLib_ActionGrab"),
	BaseObject = ISGrabItemAction,
	NewArg = {
		"Player",
		"GrabItem",
		"GrabTime",
	},
}
PTimedActionId[ISWaitWhileGettingUp.Type] = {
	Name = getText("UI_PLib_ActionWaitWhileGettingUp"),
	BaseObject = ISWaitWhileGettingUp,
	NewArg = {
		"Player",
	},
}
PTimedActionId[ISWalkToTimedAction.Type] = {
	Name = getText("UI_PLib_ActionWalkTo"),
	BaseObject = ISWalkToTimedAction,
	NewArg = {
		"Player",
		"Location",
	},
}
PTimedActionId[ISWearClothing.Type] = {
	Name = getText("UI_PLib_ActionWearClothing"),
	BaseObject = ISWearClothing,
	NewArg = {
		"Player",
		"Wearable",
	},
}
PTimedActionId[ISMoveablesAction.Type] = {
	Name = getText("UI_PLib_ActionMove"),
	BaseObject = ISMoveablesAction,
	NewArg = {
		"Player",
		"MoveLocation",
		"MoveMode",
		"MoveSpriteName",
		"MoveObject",
		"MoveDirection",
		"MoveItem",
	},
}
PTimedActionId[ISHandcraftAction.Type] = {
	Name = getText("UI_PLib_ActionHandCraft"),
	BaseObject = ISHandcraftAction,
	NewArg = {
		"Player",
		"CraftRecipe",
		"CraftContainers",
		"CraftObject",
		"CraftBench",
		"ManualInputs",
		"CraftItems",
		"RecipeItem",
		"VariableInputRatio",
		"EatPercentage",
	},
}
PTimedActionId[ISReadWorldMap.Type] = {
	Name = getText("UI_PLib_ActionReadWorldMap"),
	BaseObject = ISReadWorldMap,
	NewArg = {
		"Player",
		"MapCenterX",
		"MapCenterY",
		"MapZoom",
	},
	CanExecute = {
		PTimedActionF.IsPlayerIlliterate,
		PTimedActionF.IsTooDarkToRead,
	}
}
PTimedActionId[ISFluidEmptyAction.Type] = {
	Name = getText("UI_PLib_ActionFluidEmpty"),
	BaseObject = ISFluidEmptyAction,
	NewArg = {
		"Player",
		"LiquidContainer",
	},
	CanExecute = {
		PTimedActionF.CanFluidEmpty,
	}
}
PTimedActionId[ISRestAction.Type] = {
	Name = getText("UI_PLib_ActionRest"),
	BaseObject = ISRestAction,
	NewArg = {
		"Player",
		"BedObject",
		"UseAnimations",
	},
	CanExecute = {
		PTimedActionF.CanRestInBed,
	},
}
PTimedActionId[ISOpenCloseDoor.Type] = {
	Name = getText("UI_PLib_ActionOpenCloseDoor"),
	BaseObject = ISOpenCloseDoor,
	NewArg = {
		"Player",
		"DoorObject",
	},
	CanExecute = {
		PTimedActionF.CanOpenCloseDoor,
	},
}
PTimedActionId[ISLockDoor.Type] = {
	Name = getText("UI_PLib_ActionLockDoor"),
	BaseObject = ISLockDoor,
	NewArg = {
		"Player",
		"DoorLockObject",
		"DoorIsLock",
	},
	CanExecute = {
		PTimedActionF.CanInteractLockDoor,
	},
}
PTimedActionId[ISOpenCloseWindow.Type] = {
	Name = getText("UI_PLib_ActionOpenCloseWindow"),
	BaseObject = ISOpenCloseWindow,
	NewArg = {
		"Player",
		"WindowObject",
	},
	CanExecute = {
		PTimedActionF.CanOpenCloseWindow,
	},
}
PTimedActionId[ISTakeWaterAction.Type] = {
	Name = getText("UI_PLib_ActionTakeWater"),
	BaseObject = ISTakeWaterAction,
	NewArg = {
		"Player",
		"WaterItem",
		"WaterObject",
		"WaterTainted",
	},
	CanExecute = {
		PTimedActionF.CanTakeWater,
	},
}
PTimedActionId[ISGrabCorpseAction.Type] = {
	Name = getText("UI_PLib_ActionGrabCorpse"),
	BaseObject = ISGrabCorpseAction,
	NewArg = {
		"Player",
		"Corpse",
	},
}
PTimedActionId[ISFitnessAction.Type] = {
	Name = getText("UI_PLib_ActionFitness"),
	BaseObject = ISFitnessAction,
	NewArg = {
		"Player",
		"Exercise",
		"ExerciseTime",
		"ExerciseData",
		"ExerciseDataType",
	},
	CanExecute = {
		PTimedActionF.CanFitness
	},
}
PTimedActionId[ISWashYourself.Type] = {
	Name = getText("UI_PLib_ActionWashYourself"),
	BaseObject = ISWashYourself,
	NewArg = {
		"Player",
		"SinkObject"
	},
	CanExecute = {
		PTimedActionF.CanWashYourself,
	},
}
PTimedActionId[ISWashClothing.Type] = {
	Name = getText("UI_PLib_ActionWashClothing"),
	BaseObject = ISWashClothing,
	NewArg = {
		"Player",
		"SinkObject",
		"Washable",
		"WashableBloodAmount",
		"WashableDirtAmount",
		"WashableNoSoap",
	},
	CanExecute = {
		PTimedActionF.CanWashClothing,
	},
}
PTimedActionId[ISWringClothing.Type] = {
	Name = getText("UI_PLib_ActionWringClothing"),
	BaseObject = ISWringClothing,
	NewArg = {
		"Player",
		"Wringable",
	},
	CanExecute = {
		PTimedActionF.CanWringClothing,
	},
}
PTimedActionId[ISAttachItemHotbar.Type] = {
	Name = getText("UI_PLib_ActionAttachItemHotbar"),
	BaseObject = ISAttachItemHotbar,
	NewArg = {
		"Player",
		"Attachable",
		"AttachableSlot",
		"AttachableSlotIndex",
		"AttachableSlotDefinition",
	},
}
PTimedActionId[ISDetachItemHotbar.Type] = {
	Name = getText("UI_PLib_ActionDetachItemHotbar"),
	BaseObject = ISDetachItemHotbar,
	NewArg = {
		"Player",
		"Attachable",
	},
}
PTimedActionId[ISToggleLightAction.Type] = {
	Name = getText("UI_PLib_ActionToggleLight"),
	BaseObject = ISToggleLightAction,
	NewArg = {
		"Player",
		"LightSwitchObject",
	},
	CanExecute = {
		PTimedActionF.CanToggleLight,
	},
}
PTimedActionId[ISResearchRecipe.Type] = {
	Name = getText("UI_PLib_ActionResearchRecipe"),
	BaseObject = ISResearchRecipe,
	NewArg = {
		"Player",
		"ResearchableItem",
	},
}
PTimedActionId[ISDestroyStuffAction.Type] = {
	Name = getText("UI_PLib_ActionDestroyStuffAction"),
	BaseObject = ISDestroyStuffAction,
	NewArg = {
		"Player",
		"DestroyableObject",
		"CornerCounter",
	},
	CanExecute = {
		PTimedActionF.CanDestroyStuff,
	},
}
PTimedActionId[ISBuildAction.Type] = {
	Name = getText("UI_PLib_ActionBuild"),
	BaseObject = ISBuildAction,
	NewArg = {
		"Player",
		"BuildItem",
		"BuildX",
		"BuildY",
		"BuildZ",
		"BuildNorth",
		"BuildSpriteName",
		"BuildTime",
	},
	CanExecute = {
		PTimedActionF.CanBuild,
	},
}
PTimedActionId[ISRadioAction.Type] = {
	Name = getText("UI_PLib_ActionRadio"),
	BaseObject = ISRadioAction,
	NewArg = {
		"RadioMode",
		"Player",
		"RadioDevice",
		"RadioSecondaryItem",
	},
	CanExecute = {
		PTimedActionF.CanInteractRadio,
	},
}
PTimedActionId[ISLightActions.Type] = {
	Name = getText("UI_PLib_ActionLight"),
	BaseObject = ISLightActions,
	NewArg = {
		"LightMode",
		"Player",
		"LightObject",
		"LightItem",
	},
	CanExecute = {
		PTimedActionF.CanInteractLight,
	},
}
PTimedActionId[ISDeviceMediaAction.Type] = {
	Name = getText("UI_PLib_ActionDeviceMedia"),
	BaseObject = ISDeviceMediaAction,
	NewArg = {
		"Player",
		"DeviceMediaIsRemove",
		"DeviceMediaItem",
		"DeviceMediaParameter",
	},
	CanExecute = {
		PTimedActionF.CanDeviceMedia,
	},
}
PTimedActionId[ISDeviceBatteryAction.Type] = {
	Name = getText("UI_PLib_ActionDeviceBattery"),
	BaseObject = ISDeviceBatteryAction,
	NewArg = {
		"Player",
		"DeviceBatteryIsRemove",
		"DeviceBatterySecondaryItem",
		"DeviceBatteryParameter",
	},
	CanExecute = {
		PTimedActionF.CanDeviceBattery,
	},
}
PTimedActionId[ISAddTakeDispenserBottle.Type] = {
	Name = getText("UI_PLib_ActionDispenserBottle"),
	BaseObject = ISAddTakeDispenserBottle,
	NewArg = {
		"Player",
		"WaterDispenserObject",
		"WaterDispenserBottle",
	},
	CanExecute = {
		PTimedActionF.CanDispenserBottle,
	},
}
PTimedActionId[ISDropWorldItemAction.Type] = {
	Name = getText("UI_PLib_ActionDropWorldItem"),
	BaseObject = ISDropWorldItemAction,
	NewArg = {
		"Player",
		"DropItem",
		"DropLocation",
		"DropXOffset",
		"DropYOffset",
		"DropZOffset",
		"DropRotation",
		"DropIsMultiple",
	},
	CanExecute = {
		PTimedActionF.CanDropWorldItem,
	},
}
PTimedActionId[ISTakeGenerator.Type] = {
	Name = getText("UI_PLib_ActionTakeGenerator"),
	BaseObject = ISTakeGenerator,
	NewArg = {
		"Player",
		"GeneratorObject",
	},
	CanExecute = {
		PTimedActionF.CanInteractGenerator,
	},
}
PTimedActionId[ISPlugGenerator.Type] = {
	Name = getText("UI_PLib_ActionPlugGenerator"),
	BaseObject = ISPlugGenerator,
	NewArg = {
		"Player",
		"GeneratorObject",
		"GeneratorIsPlug",
	},
	CanExecute = {
		PTimedActionF.CanInteractGenerator,
	},
}
PTimedActionId[ISActivateGenerator.Type] = {
	Name = getText("UI_PLib_ActionActivateGenerator"),
	BaseObject = ISActivateGenerator,
	NewArg = {
		"Player",
		"GeneratorObject",
		"GeneratorIsActivate",
	},
	CanExecute = {
		PTimedActionF.CanInteractGenerator,
	},
}
PTimedActionId[ISAddFuel.Type] = {
	Name = getText("Fire"),
	BaseObject = ISAddFuel,
	NewArg = {
		"Player",
		"GeneratorObject",
		"GeneratorPetrolCan"
	},
	CanExecute = {
		PTimedActionF.CanInteractGenerator,
	},
}
PTimedActionId[ISDrinkFluidAction.Type] = {
	Name = getText("UI_PLib_ActionDrinkFluid"),
	BaseObject = ISDrinkFluidAction,
	NewArg = {
		"Player",
		"DrinkItem",
		"DrinkPercentage",
	},
}
PTimedActionId[ISFluidTransferAction.Type] = {
	Name = getText("UI_PLib_ActionFluidTransfer"),
	BaseObject = ISFluidTransferAction,
	NewArg = {
		"Player",
		"SourceFluidContainer",
		"SourceFluidContainerObject",
		"TargetFluidContainer",
		"TargetFluidContainerObject",
		"FluidTransferAmount",
	},
	CanExecute = {
		PTimedActionF.CanTransferFluid,
	},
}
PTimedActionId[ISReadABook.Type] = {
	Name = getText("UI_PLib_ActionReadABook"),
	BaseObject = ISReadABook,
	NewArg = {
		"Player",
		"BookItem",
	},
}
PTimedActionId[ISBarricadeAction.Type] = {
	Name = getText("UI_PLib_ActionBarricade"),
	BaseObject = ISBarricadeAction,
	NewArg = {
		"Player",
		"BarricadeObject",
	},
	CanExecute = {
		PTimedActionF.CanBarricade,
	},
}
PTimedActionId[ISUnbarricadeAction.Type] = {
	Name = getText("UI_PLib_ActionUnbarricade"),
	BaseObject = ISUnbarricadeAction,
	NewArg = {
		"Player",
		"UnbarricadeObject",
	},
	CanExecute = {
		PTimedActionF.CanUnbarricade,
	},
}
PTimedActionId[ISAddFuelAction.Type] = {
	Name = getText("UI_PLib_ActionAddFuelFire"),
	BaseObject = ISAddFuelAction,
	NewArg = {
		"Player",
		"Campfire",
		"CampfireFuelItem",
		"CampfireFuelAmount",
	},
	CanExecute = {
		PTimedActionF.CanInteractCampfire,
	},
}
PTimedActionId[ISBBQAddFuel.Type] = {
	Name = getText("UI_PLib_ActionAddFuelFire"),
	BaseObject = ISBBQAddFuel,
	NewArg = {
		"Player",
		"BBQ",
		"BBQFuelItem",
		"BBQFuelAmount",
	},
	CanExecute = {
		PTimedActionF.CanInteractFireplace,
	},
}
PTimedActionId[ISCleanBlood.Type] = {
	Name = getText("UI_PLib_ActionCleanBlood"),
	BaseObject = ISCleanBlood,
	NewArg = {
		"Player",
		"CleanLocation",
		"CleanItem",
	},
	CanExecute = {
		PTimedActionF.CanClean,
	},
}



PTimedActionId[ISPathFindAction.Type] = {
	Name = getText("UI_PLib_ActionPathFind"),
	BaseObject = PISPathFindAction,
	NewArg = {
		"Player",
		"PathfindGoal",
	},
}

-- Vehicle
PTimedActionId[ISOpenVehicleDoor.Type] = {
	Name = getText("UI_PLib_ActionVehicleOpenDoor"),
	BaseObject = ISOpenVehicleDoor,
	NewArg = {
		"Player",
		"Vehicle",
		"VehiclePart",
	},
	CanExecute = {
		PTimedActionF.CanOpenVehicleDoor,
	},
}
PTimedActionId[ISCloseVehicleDoor.Type] = {
	Name = getText("UI_PLib_ActionVehicleCloseDoor"),
	BaseObject = ISCloseVehicleDoor,
	NewArg = {
		"Player",
		"Vehicle",
		"VehiclePart",
	},
	CanExecute = {
		PTimedActionF.CanOpenVehicleDoor,
	}
}
PTimedActionId[ISUnlockVehicleDoor.Type] = {
	Name = getText("UI_PLib_ActionUnlockVehicleDoor"),
	BaseObject = ISUnlockVehicleDoor,
	NewArg = {
		"Player",
		"VehiclePart",
	},
	CanExecute = {
		PTimedActionF.CanUnlockVehicleDoorHasKey,
		PTimedActionF.CanUnlockVehicleDoorBeReached,
	},
}
PTimedActionId[ISLockVehicleDoor.Type] = {
	Name = getText("UI_PLib_ActionLockVehicleDoor"),
	BaseObject = ISLockVehicleDoor,
	NewArg = {
		"Player",
		"VehiclePart",
	},
	CanExecute = {
		PTimedActionF.CanUnlockVehicleDoorHasKey,
		PTimedActionF.CanUnlockVehicleDoorBeReached,
	},
}
PTimedActionId[ISExitVehicle.Type] = {
	Name = getText("UI_PLib_ActionExitVehicle"),
	BaseObject = ISExitVehicle,
	NewArg = {
		"Player",
	},
}
PTimedActionId[ISEnterVehicle.Type] = {
	Name = getText("UI_PLib_ActionEnterVehicle"),
	BaseObject = ISEnterVehicle,
	NewArg = {
		"Player",
		"Vehicle",
		"VehicleSeat",
	},
	CanExecute = {
		PTimedActionF.CanEnterVehicleSeatInstalled,
		PTimedActionF.CanEnterVehiclePlayerIsOutside,
		PTimedActionF.CanEnterVehicleSeatUnoccupied,
		PTimedActionF.CanEnterVehicleSeatAccess,
	},
}
PTimedActionId[ISHorn.Type] = {
	Name = getText("UI_PLib_ActionHorn"),
	BaseObject = ISHorn,
	NewArg = {
		"Player",
	},
	CanExecute = {
		PTimedActionF.CanHornPlayerInVehicle,
		PTimedActionF.CanHornPlayerIsDriver,
	},
}
PTimedActionId[ISOpenMechanicsUIAction.Type] = {
	Name = getText("UI_PLib_ActionOpenMechanicsUI"),
	BaseObject = ISOpenMechanicsUIAction,
	NewArg = {
		"Player",
		"Vehicle",
		"VehicleHood",
	},
	CanExecute = {
		PTimedActionF.CanOpenMechanicsUIHoodOpen
	},
}
PTimedActionId[ISUninstallVehiclePart.Type] = {
	Name = getText("UI_PLib_ActionUninstallVehiclePart"),
	BaseObject = ISUninstallVehiclePart,
	NewArg = {
		"Player",
		"VehiclePart",
		"VehicleWorkTime",
	},
	CanExecute = {
		PTimedActionF.CanInstallVehiclePart,
	},
}
PTimedActionId[ISInstallVehiclePart.Type] = {
	Name = getText("UI_PLib_ActionInstallVehiclePart"),
	BaseObject = ISInstallVehiclePart,
	NewArg = {
		"Player",
		"VehiclePart",
		"VehiclePartItem",
		"VehicleWorkTime"
	},
	CanExecute = {
		PTimedActionF.CanInstallVehiclePart,
	},
}
PTimedActionId[ISTakeEngineParts.Type] = {
	Name = getText("UI_PLib_ActionTakeEngineParts"),
	BaseObject = ISTakeEngineParts,
	NewArg = {
		"Player",
		"VehicleEngine",
		"WrenchItem",
		"MaxTimeInit",
	},
	CanExecute = {
		PTimedActionF.CanReachVehicleEnginePart,
		PTimedActionF.CanVehicleHoodBeOpen,
	},
}
PTimedActionId[ISRepairEngine.Type] = {
	Name = getText("UI_PLib_ActionRepairEngine"),
	BaseObject = ISRepairEngine,
	NewArg = {
		"Player",
		"VehicleEngine",
		"WrenchItem",
		"MaxTimeInit",
	},
	CanExecute = {
		PTimedActionF.CanReachVehicleEnginePart,
		PTimedActionF.CanVehicleHoodBeOpen,
	},
}
PTimedActionId[ISOpenCloseVehicleWindow.Type] = {
	Name = getText("UI_PLib_ActionOpenCloseVehicleWindow"),
	BaseObject = ISOpenCloseVehicleWindow,
	NewArg = {
		"Player",
		"VehicleWindow",
		"VehicleWindowOpen",
	},
	CanExecute = {
		PTimedActionF.CanPlayerBeInTargetVehicleWindow,
		PTimedActionF.CanVehicleWindowSeatExist,
		PTimedActionF.CanPlayerBeInVehicleWindowSeat,
	},
}
PTimedActionId[ISLockDoors.Type] = {
	Name = getText("UI_PLib_ActionLockDoorsWindow"),
	BaseObject = ISLockDoors,
	NewArg = {
		"Player",
		"Vehicle",
		"VehicleDoorLocked",
	},
	CanExecute = {
		PTimedActionF.CanLockVehicleDoors
	},
}
PTimedActionId[ISStartVehicleEngine.Type] = {
	Name = getText("UI_PLib_ActionStartVehicleEngine"),
	BaseObject = ISStartVehicleEngine,
	NewArg = {
		"Player",
	},
	CanExecute = {
		PTimedActionF.CanStartEnginePlayerInVehicle,
		PTimedActionF.CanStartEnginePlayerIsDriver,
		PTimedActionF.CanStartEngineHasKey,
	},
}
PTimedActionId[ISShutOffVehicleEngine.Type] = {
	Name = getText("UI_PLib_ActionStopVehicleEngine"),
	BaseObject = ISShutOffVehicleEngine,
	NewArg = {
		"Player",
	},
	CanExecute = {
		PTimedActionF.CanStartEnginePlayerInVehicle,
		PTimedActionF.CanStartEnginePlayerIsDriver,
		PTimedActionF.CanStartEngineHasKey,
	},
}
PTimedActionId[ISRefuelFromGasPump.Type] = {
	Name = getText("UI_PLib_ActionRefuelFromGasPump"),
	BaseObject = ISRefuelFromGasPump,
	NewArg = {
		"Player",
		"VehicleFuelTank",
		"FuelStation",
	},
}
PTimedActionId[ISAddGasolineToVehicle.Type] = {
	Name = getText("UI_PLib_ActionAddGasolineToVehicle"),
	BaseObject = ISAddGasolineToVehicle,
	NewArg = {
		"Player",
		"VehicleFuelTank",
		"LiquidTankItem",
		"OtherItems",
	},
	CanExecute = {
		PTimedActionF.CanAddGasoline,
	},
}
PTimedActionId[ISTakeGasolineFromVehicle.Type] = {
	Name = getText("UI_PLib_ActionTakeGasolineFromVehicle"),
	BaseObject = ISTakeGasolineFromVehicle,
	NewArg = {
		"Player",
		"VehicleFuelTank",
		"LiquidTankItem",
		"OtherItems",
		"UnequipSecondary",
		"UnequipPrimary",
	},
	CanExecute = {
		PTimedActionF.CanTakeGasoline,
	},
}
PTimedActionId[ISTakeFuel.Type] = {
	Name = getText("UI_PLib_ActionTakeFuel"),
	BaseObject = ISTakeFuel,
	NewArg = {
		"Player",
		"FuelStation",
		"PetrolCan",
		"Unequip",
	},
	CanExecute = {
		PTimedActionF.CanTakeFuel,
	},
}
PTimedActionId[ISDeflateTire.Type] = {
	Name = getText("UI_PLib_ActionDeflateTire"),
	BaseObject = ISDeflateTire,
	NewArg = {
		"Player",
		"VehicleTire",
	},
	CanExecute = {
		PTimedActionF.CanDeflateTire,
	},
}
PTimedActionId[ISInflateTire.Type] = {
	Name = getText("UI_PLib_ActionInflateTire"),
	BaseObject = ISInflateTire,
	NewArg = {
		"Player",
		"VehicleTire",
		"TirePump",
		"PsiTarget",
	},
	CanExecute = {
		PTimedActionF.CanInflateTire,
	},
}
PTimedActionId[ISHotwireVehicle.Type] = {
	Name = getText("UI_PLib_ActionHotwire"),
	BaseObject = ISHotwireVehicle,
	NewArg = {
		"Player",
	},
	CanExecute = {
		PTimedActionF.CanHotwire,
	},
}
PTimedActionId[ISSwitchVehicleSeat.Type] = {
	Name = getText("UI_PLib_ActionSwitchVehicleSeat"),
	BaseObject = ISSwitchVehicleSeat,
	NewArg = {
		"Player",
		"VehicleSeatTo",
	},
}
PTimedActionId[ISWashVehicle.Type] = {
	Name = getText("UI_PLib_ActionWashVehicle"),
	BaseObject = ISWashVehicle,
	NewArg = {
		"Player",
		"Vehicle",
		"VehiclePartId",
		"VehiclePartArea",
	},
}
PTimedActionId[ISRemoveBurntVehicle.Type] = {
	Name = getText("UI_PLib_ActionRemoveBurntVehicle"),
	BaseObject = ISRemoveBurntVehicle,
	NewArg = {
		"Player",
		"Vehicle",
	},
	CanExecute = {
		PTimedActionF.CanRemoveBurntVehicle,
	},
}
PTimedActionId[ISSmashWindow.Type] = {
	Name = getText("UI_PLib_ActionSmashWindow"),
	BaseObject = ISSmashWindow,
	NewArg = {
		"Player",
		"Window",
		"VehicleWindowSmash",
	},
	CanExecute = {
		PTimedActionF.CanSmashWindow,
	},
}
PTimedActionId[ISFixVehiclePartAction.Type] = {
	Name = getText("UI_PLib_ActionFixVehiclePart"),
	BaseObject = ISFixVehiclePartAction,
	NewArg = {
		"Player",
		"VehicleFixPart",
		"FixingNum",
		"FixerNum",
	},
	CanExecute = {
		PTimedActionF.CanFixVehiclePart,
	},
}
PTimedActionId[ISAttachTrailerToVehicle.Type] = {
	Name = getText("UI_PLib_ActionAttachTrailerToVehicle"),
	BaseObject = ISAttachTrailerToVehicle,
	NewArg = {
		"Player",
		"VehicleA",
		"VehicleB",
		"AttachmentA",
		"AttachmentB",
	},
	CanExecute = {
		PTimedActionF.CanAttachTrailer,
	},
}
PTimedActionId[ISDetachTrailerFromVehicle.Type] = {
	Name = getText("UI_PLib_ActionDetachTrailerToVehicle"),
	BaseObject = ISDetachTrailerFromVehicle,
	NewArg = {
		"Player",
		"Vehicle",
		"Attachment",
	},
	CanExecute = {
		PTimedActionF.CanDetachTrailer,
	},
}


PTimedActionId[ISToggleStoveAction.Type] = {
	Name = getText("UI_PLib_ActionToggleStove"),
	BaseObject = ISToggleStoveAction,
	NewArg = {
		"Player",
		"StoveObject",
	},
	CanExecute = {
		PTimedActionF.CanInteractStove,
	},
}
PTimedActionId[ISPlugUnplugAction.Type] = {
	Name = getText("UI_PLib_ActionPlugUnplug"),
	BaseObject = ISPlugUnplugAction,
	NewArg = {
		"Player",
		"PlugableObject",
	},
	CanExecute = {
		PTimedActionF.CanInteractPlugable,
	},
}
