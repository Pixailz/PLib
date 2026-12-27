require "TimedActions/ISBaseTimedAction"

PDelayAction = ISBaseTimedAction:derive("PDelayAction")

function PDelayAction:new(character, frames, callback)
	local o = ISBaseTimedAction.new(self, character)
	o.maxTime = frames or 1
	o.stopOnWalk = false
	o.stopOnRun = false
	o.useProgressBar = false
	o.callback = callback
	return o
end

function PDelayAction:isValid()
	return true
end

function PDelayAction:perform()
	ISBaseTimedAction.perform(self)
	if self.callback then
		self.callback()
	end
end
