function PTimedActionF.newContainerArg(field, errorMessage)
	return {
		serialize = function(self)
			return PTimedActionF.serializeContainer(
				self.ActionObject[field]
			)
		end,
		deserialize = function(self, player, serialized)
			local container = PTimedActionF.deserializeContainer(
				self, player, serialized
			)
			if not container then
				self.deserializeError = errorMessage
			end
			return container
		end,
	}
end

PTimedActionArg["SourceContainer"] = PTimedActionF.newContainerArg(
	"srcContainer",
	"Cannot find the source container"
)
PTimedActionArg["DestContainer"] = PTimedActionF.newContainerArg(
	"destContainer",
	"Cannot find the destination container"
)
