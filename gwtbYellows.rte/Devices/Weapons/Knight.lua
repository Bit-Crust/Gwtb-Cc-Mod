function Create(self)
	self.origSharpLength = ToHDFirearm(self).SharpLength
	self.origRateOfFire = ToHDFirearm(self).RateOfFire
end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if
		self:IsAttached()
		and MovableMan:IsActor(Unit)
		and Unit:IsInGroup("GWTB Yellows")
		and Unit:IsInGroup("Actors - Warrior")
	then
		self.SharpLength = self.origSharpLength * 1.8
		self.RateOfFire = self.origRateOfFire * 1.3
		self.GetsHitByMOs = false
	elseif self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("Actors - Warrior") then
		self.SharpLength = self.origSharpLength * 1.3
		self.RateOfFire = self.origRateOfFire * 1.2
		self.GetsHitByMOs = true
	else
		self.SharpLength = self.origSharpLength
		self.RateOfFire = self.origRateOfFire
		self.GetsHitByMOs = true
	end
end
