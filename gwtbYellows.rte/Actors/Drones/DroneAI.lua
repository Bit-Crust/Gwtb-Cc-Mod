dofile("Base.rte/Constants.lua")
require("AI/NativeHumanAI")
dofile("gwtbYellows.rte/HumanFunctions.lua")

function Create(self)
	self.AI = NativeHumanAI:Create(self)
	--You can turn features on and off here
	self.armSway = true
	self.automaticEquip = true
	self.alternativeGib = true
	self.visibleInventory = false
end

function Update(self)
	self.controller = self:GetController()

	if self.alternativeGib then
		HumanFunctions.DoAlternativeGib(self)
	end
	if self.automaticEquip then
		HumanFunctions.DoAutomaticEquip(self)
	end
	if self.armSway then
		HumanFunctions.DoArmSway(self, (self.Health / self.MaxHealth)) --Argument: shove strength
	end
	if self.visibleInventory then
		HumanFunctions.DoVisibleInventory(self, false) --Argument: whether to show all items
	end

	if self:IsPlayerControlled() == true then
		self:GetController():SetState(Controller.BODY_CROUCH, false)
	end
	if self:IsPlayerControlled() == false then
		self:GetController():SetState(Controller.BODY_CROUCH, false)
	end
	if self:IsPlayerControlled() == false and self.AIMode == Actor.AIMODE_SENTRY then
		self:GetController():SetState(Controller.MOVE_RIGHT, false)
		self:GetController():SetState(Controller.MOVE_LEFT, false)
	end
end

function UpdateAI(self)
	self.AI:Update(self)
end
function Destroy(self)
	self.AI:Destroy(self)
end
