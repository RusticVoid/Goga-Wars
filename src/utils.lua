function loadTextures(dir)
	OpSys = love.system.getOS()

	local textures = {}

	if (OpSys == "Windows") then
		files = io.popen([[dir /b ".\src\]]..dir..[["]]):lines()
	end
	if (OpSys == "Linux") then
		files = io.popen([[ls ./src/]]..dir):lines()
	end

	for file in files do
		textures[string.gsub(file, ".png", "")] = love.graphics.newImage(dir.."/"..file)
	end

	return textures
end

function loadClasses(dir)
	OpSys = love.system.getOS()

	if (OpSys == "Windows") then
		files = io.popen([[dir /b ".\src\"]]..dir):lines()
	end
	if (OpSys == "Linux") then
		files = io.popen([[ls ./src/]]..dir):lines()
	end

	for file in files do
		local classFile, count = string.gsub(file, ".lua", "")
		if (tonumber(count) > 0) then
			require (dir.."."..classFile)
		end
	end
end

function collision(x1, y1, x1Width, y1Height, x2, y2, x2Width, y2Height)
    if  (x1+x1Width >= x2)
	and (x1 <= x2+x2Width)
	and (y1+y1Height >= y2)
	and (y1 <= y2+y2Height) then
        return true
	else
        return false
    end
end

function getDistance(point1, point2)
	return math.sqrt((point2.x - point1.x)^2+(point2.y-point1.y)^2)
end