function Create(self)
	function lengthdir_x(dist, ang)
		return dist * math.cos(-ang)
	end

	function lengthdir_y(dist, ang)
		return dist * math.sin(-ang)
	end
	self.throttle = 25
	self.shottimer = Timer()
	self.droptimer = Timer()
	hasbomb = 0
end

function Update(self)
	if self:GetController():IsState(Controller.MOVE_UP) then
		if self.throttle <= 45 then
			self.throttle = self.throttle + 1
		end
	end
	if self:GetController():IsState(Controller.MOVE_DOWN) then
		if self.throttle >= -1 then
			self.throttle = self.throttle - 1
		end
	end
	if self:GetController():IsState(Controller.MOVE_LEFT) then
		self.RotAngle = self.RotAngle + 0.08
	end
	if self:GetController():IsState(Controller.MOVE_RIGHT) then
		self.RotAngle = self.RotAngle - 0.08
	end

	--[[
	bomb = CreateMOSRotating("Plane Bomb","Plane.rte");
	bomb.HitsMOs = false;
	bomb.Pos.X = self.Pos.X - lengthdir_x(25,self.RotAngle + math.pi / 2);
	bomb.Pos.Y = self.Pos.Y - lengthdir_y(25,self.RotAngle + math.pi / 2);
	bomb.RotAngle = self.RotAngle;

	if hasbomb == 0 then
		MovableMan:AddParticle(bomb);
		hasbomb = 1;
	end
	
	]]
	--
	if self:GetController():IsMouseControlled() == true then
		if self:GetController():IsState(Controller.PRIMARY_ACTION) then
			if self.droptimer:IsPastRealMS(500) == true then
				bomb = CreateMOSRotating("Plane Bomb", "gwtbBlues.rte")
				bomb2 = CreateMOSRotating("Plane Bomb 2", "gwtbBlues.rte")
				if self.HFlipped == false then
					bomb.HitsMOs = false
					bomb.Vel.X = lengthdir_x(self.throttle / 1.1, self.RotAngle)
					bomb.Vel.Y = lengthdir_y(self.throttle / 1.1, self.RotAngle)
					bomb.Pos.X = self.Pos.X - lengthdir_x(25, self.RotAngle + math.pi / 2)
					bomb.Pos.Y = self.Pos.Y - lengthdir_y(25, self.RotAngle + math.pi / 2)
					bomb.RotAngle = self.RotAngle
					MovableMan:AddParticle(bomb)
				else
					bomb2.HitsMOs = false
					bomb2.Vel.X = lengthdir_x(-self.throttle / 1.1, self.RotAngle)
					bomb2.Vel.Y = lengthdir_y(-self.throttle / 1.1, self.RotAngle)
					bomb2.Pos.X = self.Pos.X + lengthdir_x(25, self.RotAngle - math.pi / 2)
					bomb2.Pos.Y = self.Pos.Y - lengthdir_y(25, self.RotAngle + math.pi / 2)
					bomb2.RotAngle = self.RotAngle + math.pi
					MovableMan:AddParticle(bomb2)
				end
				self.droptimer:Reset()
			end
		end
	else
		if self:GetController():IsState(Controller.AIM_SHARP) then
			if self.droptimer:IsPastRealMS(500) == true then
				bomb = CreateMOSRotating("Plane Bomb", "gwtbBlues.rte")
				bomb2 = CreateMOSRotating("Plane Bomb 2", "gwtbBlues.rte")
				if self.HFlipped == false then
					bomb.HitsMOs = false
					bomb.Vel.X = lengthdir_x(self.throttle / 1.1, self.RotAngle)
					bomb.Vel.Y = lengthdir_y(self.throttle / 1.1, self.RotAngle)
					bomb.Pos.X = self.Pos.X - lengthdir_x(25, self.RotAngle + math.pi / 2)
					bomb.Pos.Y = self.Pos.Y - lengthdir_y(25, self.RotAngle + math.pi / 2)
					bomb.RotAngle = self.RotAngle
					MovableMan:AddParticle(bomb)
				else
					bomb2.HitsMOs = false
					bomb2.Vel.X = lengthdir_x(-self.throttle / 1.1, self.RotAngle)
					bomb2.Vel.Y = lengthdir_y(-self.throttle / 1.1, self.RotAngle)
					bomb2.Pos.X = self.Pos.X + lengthdir_x(25, self.RotAngle - math.pi / 2)
					bomb2.Pos.Y = self.Pos.Y - lengthdir_y(25, self.RotAngle + math.pi / 2)
					bomb2.RotAngle = self.RotAngle + math.pi
					MovableMan:AddParticle(bomb2)
				end
				self.droptimer:Reset()
			end
		end
	end

	if self.RotAngle > 3.14 or self.RotAngle < -3.14 then
		self.RotAngle = 0
		if self.HFlipped == false then
			self.HFlipped = true
		else
			self.HFlipped = false
		end
	end

	if self.Health < 0 and math.abs(self.Vel.Y) < 25 then
		self:GibThis()
	end

	if self.HFlipped == false then
		self.Vel.X = lengthdir_x(self.throttle, self.RotAngle)
		self.Vel.Y = lengthdir_y(self.throttle, self.RotAngle)
	else
		self.Vel.X = lengthdir_x(-self.throttle, self.RotAngle)
		self.Vel.Y = lengthdir_y(-self.throttle, self.RotAngle)
	end
end
