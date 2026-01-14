dofile("Base.rte/Constants.lua")
require("AI/NativeHumanAI")

function Create(self)
	self.AI = NativeHumanAI:Create(self)
	--You can turn features on and off here
	self.armSway = true
	self.automaticEquip = true
	self.alternativeGib = true
	self.visibleInventory = false

	local sfx = CreateAEmitter("gwtbYellows.rte/Pilot Fall")
	sfx.Pos = self.Pos
	MovableMan:AddParticle(sfx)
end
function UpdateAI(self)
	self.AI:Update(self)
end
function Destroy(self)
	self.AI:Destroy(self)
end
