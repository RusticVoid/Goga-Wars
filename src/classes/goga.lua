goga = {}
goga.__index = goga
setmetatable(goga, entity)

function goga:init()
    self.type = "goga"

    self:setTexuture("goga", 0.2)

    self.doingAction = false

    self.idling = false

    self.moving = false
    
    self.goingToPoint = false

    self.food = 10
    self.lookingForFood = false
    self.nearestFood = 0

    self.searchRange = 200

    self.speed = 50
end

function goga:update()
    self.food = self.food - 1 * deltaTime

    if self.food < 0 then
        self.alive = false
    end

    if self.food < 5 then
        self.doingAction = self:findFood()
        if self.doingAction == true then
            return
        end
    end

    if self.doingAction == false then
        self.action = math.random(0, 1)
        self.doingAction = true
    else
        if self.action == 0 then
            self.doingAction = self:idle()
        end

        if self.action == 1 then
            self.doingAction = self:randomMove()
        end
    end
end

function goga:findFood()
    if self.lookingForFood == false then
        self.nearestFood = 0

        for i = 1, #Entities do
            if Entities[i].type == "plant" then
                if getDistance(Entities[i], self) < self.searchRange then
                    if Entities[i].grown == true then
                        self.nearestFood = Entities[i]
                        break
                    end
                end
            end
        end

        if self.nearestFood == 0 then
            self.lookingForFood = false
            return false
        else
            self.lookingForFood = true
        end
    end
    
    
    if (self.lookingForFood == true) then
        if self.nearestFood.alive == false then
            self.lookingForFood = false
            self.nearestFood = 0
            return true
        end

        if getDistance(self.nearestFood, self) < 10 then
            self.lookingForFood = false
            
            self.food = self.food + 5

            self.nearestFood.alive = false
            self.nearestFood = 0

            return false
        end

        return self:move(self.nearestFood.x, self.nearestFood.y)
    end

    return true
end

function goga:idle()
    if (self.idling == false) then
        self.idleTime = math.random(5, 10)

        self.idling = true
    end
    
    if (self.idling == true) then
        self.idleTime = self.idleTime - 1 * deltaTime

        if self.idleTime < 0 then
            self.idling = false
            return false
        end
    end

    return true
end

function goga:randomMove()
    if (self.goingToPoint == false) then
        self.nearPoint = {
            x = self.x+math.random(-100, 100),
            y = self.y+math.random(-100, 100)
        }

        self.goingToPoint = true
    end
    
    if (self.goingToPoint == true) then
        self.goingToPoint = self:move(self.nearPoint.x, self.nearPoint.y)
        return self.goingToPoint
    end

    return true
end

function goga:move(x, y)
    local dx = x - self.x
    local dy = y - self.y

    local distance = math.sqrt(dx * dx + dy * dy)

    if distance > 1 then
        local dirX = dx / distance
        local dirY = dy / distance
        
        local moveStep = self.speed * deltaTime
        
        if moveStep > distance then
            self.x = x
            self.y = y
        else
            self.x = self.x + dirX * moveStep
            self.y = self.y + dirY * moveStep
        end
    else
        self.moving = false
        return false
    end

    self.moving = true
    return true
end

function goga:draw()

    love.graphics.draw(self.texture, (self.x-self.width/2)-Camera.offX, (self.y-self.height/2)-Camera.offY, 0, self.scale)

    if debug == true then
        love.graphics.print("food:"..math.floor(self.food), (self.x)-Camera.offX, (self.y)-Camera.offY)
        love.graphics.circle("line", (self.x)-Camera.offX, (self.y)-Camera.offY, self.searchRange)

        if not (self.nearestFood == 0) then
            love.graphics.rectangle("line", (self.nearestFood.x-(self.nearestFood.width/2))-Camera.offX, (self.nearestFood.y-(self.nearestFood.height/2))-Camera.offY, 64, 64)
        end
    end
end

function createGoga(x, y)
    Entities[#Entities+1] = goga:new(x, y)
end