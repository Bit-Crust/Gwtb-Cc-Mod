function Create(self)
	self.timer1 = Timer()
end

function Update(self)
	if self.timer1:IsPastRealMS(100) then
		self.HitsMOs = true
	end
end
