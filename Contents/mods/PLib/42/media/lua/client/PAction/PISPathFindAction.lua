PISPathFindAction = ISPathFindAction:derive("PISPathFindAction")

function PISPathFindAction:new(character, goal)
    local o = ISBaseTimedAction.new(self, character)
    o.stopOnAim = false
    o.stopOnWalk = false
    o.stopOnRun = false
    o.maxTime = -1
    o.goal = goal
    o.onCompleteArgs = {}
    o.onFailArgs = {}
    return o
end
