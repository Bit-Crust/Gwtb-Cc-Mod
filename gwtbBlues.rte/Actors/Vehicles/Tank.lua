dofile("Base.rte/Constants.lua")
require("AI/NativeCrabAI") --dofile("Base.rte/AI/NativeCrabAI.lua")

function Create(self)
	self.AI = NativeCrabAI:Create(self)
	self.soundTimer = Timer()
	self.delay = 180
end

function Update(self)
	if self.soundTimer:IsPastSimMS(self.delay) then
		if
			self:GetController():IsState(Controller.MOVE_LEFT) or self:GetController():IsState(Controller.MOVE_RIGHT)
		then
			local sfx = CreateAEmitter("Null Emitter")
			sfx.Pos = self.Pos
			MovableMan:AddParticle(sfx)
			self.soundTimer:Reset()
		end
	end
end
