function PTimedActionF.newFireplaceArg(field, error_message)
	return {
		serialize = function(self)
			return {
				name = getText("IGUI_Campfire_Campfire"),
				x = self.ActionObject[field].x,
				y = self.ActionObject[field].y,
				z = self.ActionObject[field].z,
			}
		end,
		deserialize = function(self, player, serialized)
			local fireplace = CCampfireSystem.instance:getLuaObjectAt(
				serialized.x,
				serialized.y,
				serialized.z
			)
			if not fireplace then
				self.deserializeError = error_message
			end
			return fireplace
		end
	}
end

PTimedActionArg["Campfire"] = PTimedActionF.newFireplaceArg(
	"campfire",
	"Cannot find campfire global object"
)
