dofile("Base.rte/Constants.lua")
require("AI/NativeHumanAI")
dofile("gwtbYellows.rte/HumanFunctions.lua")

function Create(self)
	self.AI = NativeHumanAI:Create(self)
	--You can turn features on and off here
	self.armSway = true
	self.automaticEquip = true
	self.alternativeGib = true
	self.visibleInventory = true

	self.soundTimer = Timer()
	self.delay = 1000 -- cooldown before another sound can play, in MS
	self.dmgLimit = 2 -- how much damage has to be dealt at once for sound to play
	self.lastHealth = self.Health
	self.justSpawned = true
	self.enableselect = true
end
function Update(self)
	self.controller = self:GetController()
	self.justSpawned = false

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

	if self.soundTimer:IsPastSimMS(self.delay) then
		if self.Health <= 0 and self:IsDead() == false then
			local sfx = CreateAEmitter("gwtbYellows.rte/Soldier Death 2")
			sfx.Pos = self.Pos
			MovableMan:AddParticle(sfx)
			self.soundTimer:Reset()
		elseif self.Health < self.lastHealth - self.dmgLimit and self:IsDead() == false then
			local sfx = CreateAEmitter("gwtbYellows.rte/Soldier Pain 2")
			sfx.Pos = self.Pos
			MovableMan:AddParticle(sfx)
			self.soundTimer:Reset()
		end
	end
	self.lastHealth = self.Health
end
function UpdateAI(self)
	self.AI:Update(self)
end
function Destroy(self)
	self.AI:Destroy(self)
end
