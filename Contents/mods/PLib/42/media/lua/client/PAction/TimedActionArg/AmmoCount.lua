PTimedActionArg["AmmoCount"] = {
    serialize = nil,
    deserialize = function(self, player, serialized, i)
        local gunMagazine = self.Args[2]
        return gunMagazine:getMaxAmmo() - gunMagazine:getCurrentAmmoCount()
    end,
}
