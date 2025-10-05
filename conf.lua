-- conf.lua - Game configuration (like package.json or config files in React)
-- LÖVE2D automatically loads this file before main.lua

function love.conf(t)
    t.title = "My First Platformer"        -- Window title
    t.version = "11.5"                      -- LÖVE version
    t.window.width = 800                    -- Window width
    t.window.height = 600                   -- Window height
    t.window.resizable = false              -- Allow window resizing
    t.window.vsync = 1                      -- Enable vsync (0 = off, 1 = on)
    t.window.msaa = 0                       -- Anti-aliasing samples

    -- Console window (useful for debugging on Windows)
    t.console = false

    -- Modules to enable (disable unused ones for better performance)
    t.modules.audio = true                  -- Enable audio
    t.modules.event = true                  -- Enable event handling
    t.modules.graphics = true               -- Enable graphics
    t.modules.image = true                  -- Enable image loading
    t.modules.joystick = false              -- Disable joystick (not needed)
    t.modules.keyboard = true               -- Enable keyboard
    t.modules.math = true                   -- Enable math
    t.modules.mouse = true                  -- Enable mouse
    t.modules.physics = false               -- Disable box2d physics (using custom)
    t.modules.sound = true                  -- Enable sound
    t.modules.system = true                 -- Enable system
    t.modules.timer = true                  -- Enable timer
    t.modules.touch = false                 -- Disable touch (desktop game)
    t.modules.video = false                 -- Disable video
    t.modules.window = true                 -- Enable window
end
