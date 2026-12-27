function PTimedActionF.IsPlayerIlliterate(self, player)
    if player:hasTrait(CharacterTrait.ILLITERATE) then
        return true, getText("UI_PLib_ErrorPlayerIsIlliterate")
    end
    return false
end
