-- main.lua - Entry point for the game
-- LÖVE2D automatically runs this file

local player = require("player")
local platform = require("platform")

function love.load()
    -- Initialize game modules
    player.load()
    platform.load()
end

function love.update(dt)
    -- Update game logic
    player.update(dt, platform.list)
end

function love.draw()
    -- Clear screen with sky blue background
    love.graphics.clear(0.4, 0.6, 1)

    -- Draw game entities
    platform.draw()
    player.draw()

    -- Draw UI
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Arrow Keys: Move  |  Space: Jump  |  ESC: Quit", 10, 10)
end

function love.keypressed(key)
    if key == "space" then
        player.jump()
    elseif key == "escape" then
        love.event.quit()
    elseif key == "r" then
        -- Reload the game (Ctrl+R or R key)
        love.event.quit("restart")
    end
end
