-- platform.lua - Platform management module

local platform = {}

platform.list = {}

function platform.load()
	platform.list = {
		{ x = 0, y = 550, width = 800, height = 50 }, -- ground
		{ x = 200, y = 450, width = 150, height = 20 }, -- mid platform
		{ x = 450, y = 350, width = 150, height = 20 }, -- higher platform
		{ x = 100, y = 250, width = 120, height = 20 }, -- highest platform
		{ x = 600, y = 450, width = 180, height = 20 }, -- right platform
	}
end

function platform.draw()
	love.graphics.setColor(0.4, 0.25, 0.1) -- brown
	for _, plat in ipairs(platform.list) do
		love.graphics.rectangle("fill", plat.x, plat.y, plat.width, plat.height)
	end
end

-- Helper to add new platforms at runtime
function platform.add(x, y, width, height)
	table.insert(platform.list, {
		x = x,
		y = y,
		width = width,
		height = height,
	})
end

return platform
