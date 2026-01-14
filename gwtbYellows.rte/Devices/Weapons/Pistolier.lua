function Create(self)
	self.origSharpLength = ToHDFirearm(self).SharpLength
	self.origShakeRange = ToHDFirearm(self).ShakeRange
	self.origSharpShakeRange = ToHDFirearm(self).SharpShakeRange
	self.origReloadTime = ToHDFirearm(self).ReloadTime
	self.origNoSupportFactor = ToHDFirearm(self).NoSupportFactor
end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if self:IsAttached() and MovableMan:IsActor(Unit) and Unit.PresetName == "Yellows Commander" then
		self.SharpLength = self.origSharpLength * 1.2
		self.ShakeRange = self.origShakeRange * 0.5
		self.SharpShakeRange = self.origSharpShakeRange * 0.5
		self.BaseReloadTime = self.origReloadTime * 0.8
		self.NoSupportFactor = self.origNoSupportFactor * 0.0
		self.GetsHitByMOs = false
	elseif self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("Actors - Gunslinger") then
		self.SharpLength = self.origSharpLength * 1.1
		self.ShakeRange = self.origShakeRange * 0.75
		self.SharpShakeRange = self.origSharpShakeRange * 0.75
		self.BaseReloadTime = self.origReloadTime * 0.9
		self.NoSupportFactor = self.origNoSupportFactor * 0.2
		self.GetsHitByMOs = false
	else
		self.SharpLength = self.origSharpLength
		self.ShakeRange = self.origShakeRange
		self.SharpShakeRange = self.origSharpShakeRange
		self.BaseReloadTime = self.origReloadTime
		self.NoSupportFactor = self.origNoSupportFactor
		self.GetsHitByMOs = true
	end
	if self:IsActivated() and MovableMan:IsActor(Unit) and Unit:IsInGroup("GWTB Greens") then
		self.isJammed = math.ceil(math.random(0, 5000))
		if self.isJammed < 16 then
			self:Reload()
		end
	end
end
