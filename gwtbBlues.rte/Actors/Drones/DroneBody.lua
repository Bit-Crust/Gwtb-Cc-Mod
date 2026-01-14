function Create(self)
	self.Frame = math.floor(math.random() * 2)
end

function Update(self)
	if self:IsAttached() == false then
		self:GibThis()
	end
end
