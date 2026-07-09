require("utils")

textures = loadTextures("assets")
loadClasses("classes")

function love.load()
	love.window.setVSync(0)
	love.graphics.setLineWidth(2)

	math.randomseed(os.clock())

	tileSize = 64

	World = world.new()
	Player = player.new()

	Camera = camera.new()
	Camera.target = Player

	gameSpeed = 1
	deltaTime = 0

	debug = false
end

function love.update(dt)
	dt = dt * gameSpeed
	deltaTime = dt

	windowWidth, windowHeight = love.graphics.getDimensions()

	Player:update()
	Camera:update()

	updateEntities()
end

function love.mousepressed(x, y, button)
	Player:mouse(x, y, button, true)
end

function love.mousereleased(x, y, button)
	Player:mouse(x, y, button, false)
end

function love.keypressed( key )
	if key == "q" then
		love.event.quit()
	end
end

function love.draw()
	love.graphics.print(love.timer.getFPS())

	World:draw()
	Player:draw()
	drawEntities()
end