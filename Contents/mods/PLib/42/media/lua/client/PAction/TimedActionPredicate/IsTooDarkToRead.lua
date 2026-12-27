function PTimedActionF.IsTooDarkToRead(self, player)
    if player:tooDarkToRead() then
        return true, getText("ContextMenu_TooDark")
    end
	return false
end
