function Create(self) end

function Update(self)
	local Unit = MovableMan:GetMOFromID(self.RootID)
	if self:IsAttached() and MovableMan:IsActor(Unit) and Unit:IsInGroup("Actors - Flamer") == false then
		ToActor(Unit):GetController():SetState(Controller.WEAPON_DROP, true)
	end
	if self:IsActivated() and MovableMan:IsActor(Unit) and Unit:IsInGroup("GWTB Greens") then
		self.isJammed = math.ceil(math.random(0, 5000))
		if self.isJammed < 16 then
			self:Reload()
		end
	end
end
