m = {}

m.snakepart = {
	x = 0, y = 0
}
function m.snakepart:new(pos)
	local obj = {}
	setmetatable(obj, self)
	self.__index = self
	local pos = pos or nil
	local dir = dir or nil
	if pos ~= nil then
		obj.x = pos.x
		obj.y = pos.y
	end
	return obj
end

function m:newSnake(size, x, y)
	local size = size or 3
	local x = x or 4
	local y = y or 3
	local snake = {}
	
	for i = 0, size do
		table.insert(snake, i, self.snakepart:new{x=x-i, y=y})
	end
	
	return snake
	
end

return m