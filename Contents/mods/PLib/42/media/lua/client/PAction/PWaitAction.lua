PWaitAction = PWaitAction or ISBaseTimedAction:derive("PWaitAction")

function PWaitAction:isValid()
	return self.minutes > 0
end

function PWaitAction:start()
	self.startWorldAgeMinutes = getGameTime():getWorldAgeHours() * 60
end

function PWaitAction:update()
	local elapsedMinutes =
		getGameTime():getWorldAgeHours() * 60 - self.startWorldAgeMinutes
	if elapsedMinutes >= self.minutes then
		self:forceComplete()
	end
end

function PWaitAction:new(character, minutes)
	local o = ISBaseTimedAction.new(self, character)
	o.minutes = minutes
	o.maxTime = -1
	o.stopOnWalk = false
	o.stopOnRun = false
	o.stopOnAim = false
	return o
end
