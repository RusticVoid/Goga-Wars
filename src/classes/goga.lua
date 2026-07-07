goga = {}
goga.__index = goga
setmetatable(goga, entity)

function goga:init()
    self:setTexuture("goga", 0.2)

    self.doingAction = false

    self.idling = false

    self.searchRange = 100
    self.searching = false

    self.food = 10

    self.speed = 50
end

function goga:update(dt)
    self.food = self.food - 1 * dt
    if self.food < 0 then
        self.alive = false
    end

    if self.doingAction == false then
        self.action = math.random(0, 1)
        self.doingAction = true
    end

    if self.action == 0 then
        self.doingAction = self:idle(dt)
    end

    if self.action == 1 then
        self.doingAction = self:randomMove(dt)
    end
end

function goga:idle(dt)
    if (self.idling == false) then
        self.idleTime = math.random(5, 10)

        self.idling = true
    end
    
    if (self.idling == true) then
        self.idleTime = self.idleTime - 1 * dt

        if self.idleTime < 0 then
            self.idling = false
            return false
        end
    end

    return true
end

function goga:randomMove(dt)
    if (self.searching == false) then
        self.nearPoint = {
            x = self.x+math.random(-self.searchRange, self.searchRange),
            y = self.y+math.random(-self.searchRange, self.searchRange)
        }

        self.searching = true
    end
    
    if (self.searching == true) then
        local dx = self.nearPoint.x - self.x
        local dy = self.nearPoint.y - self.y

        local distance = math.sqrt(dx * dx + dy * dy)

        if distance > 1 then
            local dirX = dx / distance
            local dirY = dy / distance
            
            local moveStep = self.speed * dt
            
            if moveStep > distance then
                self.x = self.nearPoint.x
                self.y = self.nearPoint.y
            else
                self.x = self.x + dirX * moveStep
                self.y = self.y + dirY * moveStep
            end
        else
            self.searching = false
            return false
        end
    end

    return true
end

function createGoga(x, y)
    Entities[#Entities+1] = goga:new(x, y)
end