PTimedActionArg["PathfindGoal"] = {
	serialize = function(self)
		if not self.ActionObject.goal then return nil end

		local mode, p1, p2, p3 = unpack(self.ActionObject.goal)
		local d = { type = mode }

		if mode == "LocationF" then
			d.x, d.y, d.z = p1, p2, p3
		elseif mode == "Nearest"
			or mode == "NearestPreferred"
		then
			d.locations, d.locationsAlt = p1, p2
		elseif mode == "SitOnFurniture" then
			d.furniture = PTimedActionF.serializeObjectInWorld(p1)
			d.extra = p2
		elseif mode == "GrabCorpse" then
			d.corpse = PTimedActionF.serializeCorpse(p1)
		elseif mode == "VehicleAdjacent"
			or mode == "VehicleArea"
			or mode == "VehicleSeat"
		then
			if p1 then
				d.vehicle = PTimedActionF.serializeVehicle(p1)
				d.extra = p2
			end
		end

		return d
	end,

	deserialize = function(self, player, serialized)
		local d = self.ActionArgsSerialized.PathfindGoal
		local mode = serialized.type
		if not mode then
			self.deserializeError = "Invalid PathFindAction data"
			return nil
		end

		if mode == "LocationF" then
			return {
				"LocationF",
				serialized.x,
				serialized.y,
				serialized.z
			}
		elseif mode == "Nearest" then
			return {
				"Nearest",
				serialized.locations
			}
		elseif mode == "NearestPreferred" then
			return {
				"NearestPreferred",
				serialized.locations,
				serialized.locationsAlt,
				false
			}
		elseif mode == "SitOnFurniture" then
			local err, furniture = PTimedActionF.deserializeObjectInWorld(
				serialized.furniture
			)
			if err then
				self.deserializeError = err
				return nil
			end
			return {
				"SitOnFurniture",
				furniture,
				serialized.extra
			}
		elseif mode == "GrabCorpse" then
			local err, body = PTimedActionF.deserializeCorpse(
				player, serialized.corpse
			)
			if not err then
				return {"GrabCorpse", body}
			end
			self.deserializeError = "Cannot find corpse"
		elseif mode == "VehicleAdjacent"
			or mode == "VehicleArea"
			or mode == "VehicleSeat"
		then
			local err, veh = PTimedActionF.deserializeVehicle(serialized.vehicle)
			if err then
				self.deserializeError = err
				return nil
			end
			if mode == "VehicleAdjacent" then
				return { mode, veh }
			else
				return { mode, veh, serialized.extra }
			end
		else
			self.deserializeError = "Unsupported PathfindGoal: " .. tostring(mode)
		end

		return nil
	end,
}
