
entity = {}
entity.__index = entity

function entity:new(x, y)
	local self = setmetatable({}, self)

    self.x = x
    self.y = y

    self:setTexuture("no_texture", 0.2)

    self.alive = true
    self.type = "no_type"

    self:init()

	return self
end

function entity:setTexuture(texture, scale)
    self.texture = textures[texture]
    self.scale = scale or 1
    
    self.width, self.height = self.texture:getDimensions()

    self.width = self.width*self.scale
    self.height = self.height*self.scale
end

function entity:init()
end

function entity:update(dt)
end

function entity:draw()
    love.graphics.draw(self.texture, (self.x-self.width/2)-Camera.offX, (self.y-self.height/2)-Camera.offY, 0, self.scale)
end

Entities = {}

function updateEntities()
    deadList = {}

    for i = 1, #Entities do
        if (Entities[i].alive == true) then
            Entities[i]:update()
        else
            deadList[#deadList+1] = i
        end
    end

    for i = 1, #deadList do
        table.remove(Entities, deadList[i])
    end
end

function drawEntities()
    table.sort(Entities, function(a, b)
        return a.y < b.y
    end)

    for i = 1, #Entities do
        Entities[i]:draw()
    end
end