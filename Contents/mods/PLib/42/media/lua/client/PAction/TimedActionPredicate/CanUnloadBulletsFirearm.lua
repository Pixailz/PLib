function PTimedActionF.CanUnloadBulletsFirearm(self, player)
    local gun = self.Args[2]
    if player:getPrimaryHandItem() == gun
        or player:getSecondaryHandItem() == gun
    then
        return false
    end
    return true, getText("UI_PLib_ErrorFirearmNotEquipped")
end
