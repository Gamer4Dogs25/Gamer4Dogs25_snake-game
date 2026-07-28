function love.load()
	snake = require "snake"
	font = love.graphics.newFont("HiburMono-Regular.ttf", 30)
	
	grid = {
		width = 18, height = 18,
		top = 0,
		left = 0,
		bottom = love.graphics.getHeight(),
		right = love.graphics.getWidth(),
	}
	function grid:getPos(xPos, yPos)
		local x = (self.right / self.width) * (xPos - 1)
		local y = (self.bottom / self.height) * (yPos - 1)
		return {x, y}
	end
	function grid:isValid(x, y)
		if x > self.width or x < 1 then return false end
		if y > self.height or y < 1 then return false end
		return true
	end
	function grid:draw(x, y)
		local origin = self:getPos(x, y)
		local width = self.right / self.width
		local height = self.bottom / self.height
		love.graphics.rectangle("fill", origin[1], origin[2], width - 1, height - 1)
	end
	
	snek = snake:newSnake(3, 6, 5)
	
	apple = {x = 9,  y = 5}
	
	score = 0
	input = ""
	tick = 0
end

function love.keypressed(key)
	if string.find("wasdupdownleftright", key) and score == "game over!" then
		score = #snek - 3
	end
	if key == "w" or key == "up" and input ~= "s" then input = "w"
	elseif key == "s" or key == "down" and input ~= "w" then input = "s"
	elseif key == "a" or key == "left" and input ~= "d" then input = "a"
	elseif key == "d" or key == "right" and input ~= "a" then input = "d" end
end

function gameOver()
	snek = snake:newSnake(3, 6, 5)
	apple.x = 9
	apple.y = 5
	input = ""
	score = "game over!"
end

function love.update(dt)
	if tick >= 0.5 then
		tick = 0
		local movX = 0
		local movY = 0
		if input == "" then return
		elseif input == "w" then movY = -1
		elseif input == "s" then movY = 1
		elseif input == "a" then movX = -1
		elseif input == "d" then movX = 1 end
		local headX = snek[1].x + movX
		local headY = snek[1].y + movY
		if grid:isValid(headX, headY) then
			for _, part in ipairs(snek) do
				if part.x == headX and part.y == headY then
					gameOver()
					return
				end
			end
			if headX == apple.x and headY == apple.y then
				apple.x = math.random(grid.width)
				apple.y = math.random(grid.height)
				score = #snek - 2 -- it would be -3, but that caused inacurate scores.
			else
				table.remove(snek, #snek)
			end
			table.insert(snek, 1, snake.snakepart:new{x = headX, y = headY})
		else
			gameOver()
			return
		end
		
	elseif score ~= "game over!" then
		tick = tick + (dt * (score * 0.0	+ 1))
	end
end

function love.draw()
	love.graphics.setFont(font)
	love.graphics.setColor(191/255, 94/255, 19/255)
	love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
	if true then
		love.graphics.setColor(1, 1, 1)
		local txt = "Score: " .. score
		local posX = love.graphics.getHeight() / 2 - font:getWidth(txt) / 2
		love.graphics.print(txt, posX, 15, 0)
	end
	
	love.graphics.setColor(0, 1, 0)
	for _, s in ipairs(snek) do
		grid:draw(s.x, s.y)
	end
	
	love.graphics.setColor(1, 0, 0)
	grid:draw(apple.x, apple.y)
end