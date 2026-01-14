function Create(self)
	self.origRateOfFire = ToHDFirearm(self).RateOfFire
end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("GWTB Yellows") then
		self.RateOfFire = self.origRateOfFire * 1.2
		self.GetsHitByMOs = false
	elseif self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("Actors - Warrior") then
		self.RateOfFire = self.origRateOfFire * 1.1
		self.GetsHitByMOs = true
	else
		self.RateOfFire = self.origRateOfFire
		self.GetsHitByMOs = true
	end
end
