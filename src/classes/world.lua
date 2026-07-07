world = {}
world.__index = world

function world.new()
	local self = setmetatable({}, world)

    map = {}
	for x = 0, 10 do
		map[x] = {}
		for y = 0, 10 do
			map[x][y] = 1
		end
	end

	return self
end

function world:update(dt)
end

function world:draw()
    for x = 0, 10 do
		for y = 0, 10 do
			love.graphics.draw(textures["dirt"], (x * tileSize)-Camera.offX, (y * tileSize)-Camera.offY)
		end
	end
end
