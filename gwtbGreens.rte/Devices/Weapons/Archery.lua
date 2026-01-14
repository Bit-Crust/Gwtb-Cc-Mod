function Create(self)
	self.origSharpLength = ToHDFirearm(self).SharpLength
	self.origShakeRange = ToHDFirearm(self).ShakeRange
	self.origSharpShakeRange = ToHDFirearm(self).SharpShakeRange
	self.origRateOfFire = ToHDFirearm(self).RateOfFire
end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if
		self:IsAttached()
		and MovableMan:IsActor(Unit)
		and Unit:IsInGroup("GWTB Greens")
		and Unit:IsInGroup("Actors - Archer")
	then
		self.SharpLength = self.origSharpLength * 1.4
		self.ShakeRange = self.origShakeRange * 0.85
		self.SharpShakeRange = self.origSharpShakeRange * 0.75
		self.RateOfFire = self.origRateOfFire * 1.1
		self.GetsHitByMOs = false
	elseif self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("Actors - Archer") then
		self.SharpLength = self.origSharpLength * 1.5
		self.ShakeRange = self.origShakeRange * 0.75
		self.SharpShakeRange = self.origSharpShakeRange * 0.5
		self.RateOfFire = self.origRateOfFire * 1.2
		self.GetsHitByMOs = true
	else
		self.SharpLength = self.origSharpLength
		self.ShakeRange = self.origShakeRange
		self.SharpShakeRange = self.origSharpShakeRange
		self.RateOfFire = self.origRateOfFire
		self.GetsHitByMOs = true
	end
end
