player = {}
player.__index = player

function player.new()
	local self = setmetatable({}, player)

	self.x = 0
	self.y = 0

	self.selectionbox = {
		point1 = {x = 0, y = 0}, 
		point2 = {x = 0, y = 0},
	}

	self.selecting = false

    self.speed = 10

	return self
end

function player:update()
    if love.keyboard.isDown("w") then
		self.y = self.y - self.speed * deltaTime/gameSpeed
	end
	if love.keyboard.isDown("s") then
		self.y = self.y + self.speed * deltaTime/gameSpeed
	end
	if love.keyboard.isDown("a") then
		self.x = self.x - self.speed * deltaTime/gameSpeed
	end
	if love.keyboard.isDown("d") then
		self.x = self.x + self.speed * deltaTime/gameSpeed
	end

	if self.selecting == true then
		self.selectionbox.point2.x, self.selectionbox.point2.y = love.mouse.getPosition()

		self.selectionbox.point2.x = self.selectionbox.point2.x - self.selectionbox.point1.x
		self.selectionbox.point2.y = self.selectionbox.point2.y - self.selectionbox.point1.y
	end
end

function player:mouse(x, y, button, pressed)
	if ((button == 1) and (pressed == true)) then
		self.selecting = true
		self.selectionbox.point1.x = x
		self.selectionbox.point1.y = y
	end

	if ((button == 2) and (pressed == true)) then
		if love.keyboard.isDown("1") then
			createGoga(x+Camera.offX, y+Camera.offY)
		end
		if love.keyboard.isDown("2") then
			createPlant(x+Camera.offX, y+Camera.offY)
		end

	end

	if ((button == 1) and (pressed == false)) then
		self.selecting = false
	end
end

function player:draw()
	if self.selecting == true then
		love.graphics.rectangle("line", self.selectionbox.point1.x, self.selectionbox.point1.y, self.selectionbox.point2.x, self.selectionbox.point2.y)
	end
end
