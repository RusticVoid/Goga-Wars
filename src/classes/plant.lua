plant = {}
plant.__index = plant
setmetatable(plant, entity)

function plant:init()
    self.type = "plant"

    self:setTexuture("plant_stage0")

    self.growth = 0
    self.timeTillGrown = math.random(5, 10)
    self.grown = false

    self.seedGrowth = 0
    self.timeTillSeedGrown = math.random(1, 10)
end

function plant:update()
    if self.grown then
    
        self.seedGrowth = self.seedGrowth + 1 * deltaTime
        
        if (self.seedGrowth > self.timeTillSeedGrown) then
            self.seedGrowth = 0
            self.timeTillSeedGrown = math.random(1, 10)

            local spreadChance = math.random(1, 100)

            if spreadChance > 75 then
                local randDir = {x = math.random(-128, 128), y = math.random(-128, 128)}

                if (math.abs(randDir.x) < 64) and (math.abs(randDir.y) < 64) then
                    return
                end

                createPlant(self.x+randDir.x, self.y+randDir.y)
            end
        end
    else
        self.growth = self.growth + 1 * deltaTime

        if self.growth > self.timeTillGrown then
            self:setTexuture("plant_stage1")
            self.grown = true
        end
    end
end

function createPlant(x, y)
    Entities[#Entities+1] = plant:new(x, y)
end