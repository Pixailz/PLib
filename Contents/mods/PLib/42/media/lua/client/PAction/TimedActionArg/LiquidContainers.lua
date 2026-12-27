function PTimedActionF.newLiquidContainerArg(
	field,
	errorMessage
)
	return {
		serialize = function(self)
			local fluidObject
			if self.ActionObject[field].Type == "ISFluidContainer" then
				fluidObject = self.ActionObject[field]:getFluidObject()
			end
			if instanceof(fluidObject, "FluidContainer") then
				return {
					type = "FluidContainer",
					owner = PTimedActionF.serializeLiquidContainer(
						fluidObject:getOwner()
					),
				}
			elseif instanceof(fluidObject, "ResourceFluid") then
				return {
					type = "ResourceFluid",
					owner = PTimedActionF.serializeLiquidContainer(
						fluidObject:getGameEntity()
					),
					resourceId = fluidObject:getId(),
				}
			end
		end,
		deserialize = function(self, player, serialized)
			local err, owner = PTimedActionF.deserializeLiquidContainer(
				player, serialized.owner
			)
			if err then
				self.deserializeError = errorMessage
				return nil
			end
			if serialized.type == "FluidContainer" then
				local fluidContainer = owner:getFluidContainer()
				if not fluidContainer then
					self.deserializeError = errorMessage
					return nil
				end
				return fluidContainer
			elseif serialized.type == "ResourceFluid" then
				local resources = owner:getComponent(ComponentType.Resources)
					:getResource(serialized.resourceId)
				if not resource then
					self.deserializeError = errorMessage
					return nil
				end
				return resource
			end

			self.deserializeError = errorMessage
			return nil
		end,
	}
end

PTimedActionArg["LiquidContainer"] = PTimedActionF.newLiquidContainerArg(
	"container",
	"Cannot find liquid container"
)
PTimedActionArg["SourceFluidContainerObject"] = PTimedActionF.newLiquidContainerArg(
	"source",
	"Cannot find the source fluid container"
)
PTimedActionArg["TargetFluidContainerObject"] = PTimedActionF.newLiquidContainerArg(
	"target",
	"Cannot find the target fluid container"
)
