function Create(self)
	self.Frame = math.floor(math.random() * 3)
end

function Update(self)
	if self:IsAttached() == false then
		self:GibThis()
	end
end
