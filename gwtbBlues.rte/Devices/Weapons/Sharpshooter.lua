function Create(self)
	self.origSharpLength = ToHDFirearm(self).SharpLength
end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if
		self:IsAttached()
		and MovableMan:IsActor(Unit)
		and ToActor(Unit):GetController():IsState(Controller.BODY_CROUCH)
		and Unit:IsInGroup("Actors - Sniper")
	then
		self.SharpLength = self.origSharpLength * 1.25
	else
		self.SharpLength = self.origSharpLength
	end
	if self:IsActivated() and MovableMan:IsActor(Unit) and Unit:IsInGroup("GWTB Greens") then
		self.isJammed = math.ceil(math.random(0, 5000))
		if self.isJammed < 16 then
			self:Reload()
		end
	end
end
