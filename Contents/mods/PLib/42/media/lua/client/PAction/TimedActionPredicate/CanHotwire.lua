function PTimedActionF.CanHotwire(self, player)
	local vehicle = player:getVehicle()
	if not vehicle or not vehicle:isDriver(player) then
		return true, getText("UI_PLib_ErrorNotDriver")
	end
    if player:getDescriptor():getCharacterProfession() ~= "burglar" then
        if player:getPerkLevel(Perks.Electricity) < 1 then
            return true, getText("UI_PLib_ErrorPerkNeeded",
				Perks.Electricity:getName(), 1
			)
        end

        if player:getPerkLevel(Perks.Mechanics) < 2 then
            return true, getText("UI_PLib_ErrorPerkNeeded",
				Perks.Mechanics:getName(), 2
			)
        end
    end

    return false
end
