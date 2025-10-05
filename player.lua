-- player.lua - Player entity module

local player = {}

function player.load()
	player.x = 100
	player.y = 100
	player.width = 40
	player.height = 40
	player.speed = 200
	player.dy = 0 -- vertical velocity
	player.jumpPower = -400
	player.gravity = 1200
	player.onGround = false
	player.onFirstJump = false
end

function player.update(dt, platforms)
	-- Horizontal movement
	if love.keyboard.isDown("right") then
		player.x = player.x + player.speed * dt
	end

	if love.keyboard.isDown("left") then
		player.x = player.x - player.speed * dt
	end

	-- Apply gravity
	player.dy = player.dy + player.gravity * dt
	player.y = player.y + player.dy * dt

	-- Check platform collisions
	player.onGround = false
	local collision = require("collision")

	for _, platform in ipairs(platforms) do
		if collision.checkAABB(player, platform) then
			if player.dy > 0 then -- falling down
				player.y = platform.y - player.height
				player.dy = 0
				player.onGround = true
			end
		end
	end

	-- Keep player in bounds
	if player.x < 0 then
		player.x = 0
	elseif player.x + player.width > love.graphics.getWidth() then
		player.x = love.graphics.getWidth() - player.width
	end
end

function player.jump()
	if player.onGround then
		player.dy = player.jumpPower
		player.onFirstJump = true
		return
	end
	if player.onFirstJump then
		player.dy = player.jumpPower + player.dy
		player.onFirstJump = false
	end
end

function player.draw()
	love.graphics.setColor(1, 1, 1)
	love.graphics.rectangle("fill", player.x, player.y, player.width, player.height)
end

return player
