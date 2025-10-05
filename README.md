# 2D Platformer - LÖVE2D Learning Project

A simple 2D platformer game built with LÖVE2D and Lua to learn game development fundamentals.

## What You'll Learn

- **Game loop**: `love.load()`, `love.update()`, and `love.draw()`
- **Player movement**: Keyboard input and frame-rate independent movement
- **Physics simulation**: Gravity and velocity
- **Collision detection**: AABB (Axis-Aligned Bounding Box)
- **Modular code**: Organizing game code into separate modules

## Installation

### Install LÖVE2D

**macOS:**
```bash
brew install --cask love
```

**Windows:**
- Download from [love2d.org](https://love2d.org/)
- Install the executable

**Linux:**
```bash
sudo apt-get install love  # Ubuntu/Debian
# or
sudo pacman -S love        # Arch
```

## How to Run

```bash
cd /Users/vasjondone/learn-love2d
love .
```

Or drag the project folder onto the LÖVE application icon.

## Controls

- **Arrow Keys**: Move left/right
- **Spacebar**: Jump (only when on ground)
- **ESC**: Quit

## Project Structure

```
learn-love2d/
├── main.lua       # Entry point - handles game loop
├── conf.lua       # Game configuration (window size, title, etc.)
├── player.lua     # Player entity (movement, jumping, physics)
├── platform.lua   # Platform management (level data, rendering)
└── collision.lua  # Collision detection utilities
```

### Module Breakdown

#### `main.lua` - Entry Point
The main file that LÖVE2D runs. It:
- Requires (imports) other modules
- Implements the game loop callbacks
- Keeps the code clean and minimal

#### `conf.lua` - Configuration
LÖVE2D automatically loads this file before `main.lua`. Sets:
- Window dimensions (800x600)
- Window title
- Enabled/disabled modules
- VSync and other settings

#### `player.lua` - Player Entity
Handles everything related to the player:
- Movement (left/right with arrow keys)
- Jumping (space bar)
- Gravity and physics
- Collision with platforms
- Drawing the player square

**Key functions:**
- `player.load()` - Initialize player properties
- `player.update(dt, platforms)` - Update position and physics
- `player.jump()` - Handle jump input
- `player.draw()` - Render the player

#### `platform.lua` - Platform Management
Manages all platforms in the level:
- Stores platform data in `platform.list`
- Provides functions to draw platforms
- Helper to add new platforms

**Key functions:**
- `platform.load()` - Create initial platforms
- `platform.draw()` - Render all platforms
- `platform.add(x, y, w, h)` - Add new platform at runtime

#### `collision.lua` - Collision Utilities
Pure functions for collision detection:
- `checkAABB(a, b)` - Rectangle collision detection
- `distance(x1, y1, x2, y2)` - Distance between points
- `pointInRect(x, y, rect)` - Point-in-rectangle test

## How LÖVE2D Works

### The Game Loop

LÖVE2D runs these functions automatically:

1. **`love.load()`** - Runs once at startup
   - Initialize variables
   - Load assets (images, sounds)
   - Set up game state

2. **`love.update(dt)`** - Runs every frame (~60 FPS)
   - `dt` = time since last frame (in seconds)
   - Update positions, velocities
   - Check collisions
   - Update game logic

3. **`love.draw()`** - Runs every frame after update
   - Clear the screen
   - Draw sprites, shapes, text
   - Order matters (last drawn = on top)

4. **`love.keypressed(key)`** - Runs when key is pressed
   - Handles discrete input (jump, menu actions)
   - Fires once per press, not continuously

### Delta Time (`dt`)

Always multiply movement by `dt` for frame-rate independence:

```lua
player.x = player.x + player.speed * dt
```

Why? At 60 FPS, `dt ≈ 0.0167`. If the game lags to 30 FPS, `dt ≈ 0.033`, so the player moves the same distance per second.

### Modules in Lua

**Exporting a module:**
```lua
-- player.lua
local player = {}

function player.load()
    -- initialize
end

return player  -- export the module
```

**Importing a module:**
```lua
-- main.lua
local player = require("player")  -- no .lua extension needed
player.load()  -- call module function
```

### Collision Detection (AABB)

The game uses Axis-Aligned Bounding Box collision:

```lua
function checkAABB(a, b)
    return a.x < b.x + b.width and
           b.x < a.x + a.width and
           a.y < b.y + b.height and
           b.y < a.y + a.height
end
```

This checks if two rectangles overlap. Simple and fast for box-shaped objects.

## Key Lua Concepts

### Tables
Tables are Lua's primary data structure (arrays and dictionaries):

```lua
-- Array-like table
platforms = {
    {x = 0, y = 550, width = 800, height = 50},
    {x = 200, y = 450, width = 150, height = 20}
}

-- Dictionary-like table
player = {
    x = 100,
    y = 100,
    speed = 200
}
```

### Functions
```lua
-- Global function
function myFunction()
end

-- Module function (using table)
player = {}
function player.load()
end

-- Local function
local function helper()
end
```

### Iteration
```lua
-- Iterate over array
for index, value in ipairs(platforms) do
    print(index, value.x)
end

-- Iterate over dictionary
for key, value in pairs(player) do
    print(key, value)
end
```

## Expanding the Game

### Add Enemies
Create `enemy.lua` following the same pattern as `player.lua`:
```lua
local enemy = {}
function enemy.load()
    enemy.x = 400
    enemy.y = 300
    -- ...
end
return enemy
```

### Add Multiple Levels
Create a `levels/` folder:
```
levels/
├── level1.lua
├── level2.lua
└── level3.lua
```

Each level file returns a platform list.

### Add Game States
Create a state manager for menu, playing, paused, game over:
```lua
-- states/menu.lua, states/playing.lua, etc.
currentState = "menu"
```

### Add Sprites
Replace rectangles with images:
```lua
function love.load()
    playerImage = love.graphics.newImage("assets/player.png")
end

function player.draw()
    love.graphics.draw(playerImage, player.x, player.y)
end
```

### Add Sound Effects
```lua
function love.load()
    jumpSound = love.audio.newSource("assets/jump.wav", "static")
end

function player.jump()
    if player.onGround then
        jumpSound:play()
        player.dy = player.jumpPower
    end
end
```

## Common LÖVE2D Functions

### Graphics
```lua
love.graphics.rectangle("fill", x, y, width, height)
love.graphics.circle("line", x, y, radius)
love.graphics.setColor(r, g, b, a)  -- values 0-1
love.graphics.print(text, x, y)
love.graphics.draw(image, x, y)
```

### Input
```lua
love.keyboard.isDown("space")  -- check if key is held
love.mouse.getPosition()       -- get mouse x, y
```

### Window
```lua
love.graphics.getWidth()
love.graphics.getHeight()
```

## Tips for Learning

1. **Experiment!** Change values like `player.speed`, `player.gravity`, `player.jumpPower` to see effects
2. **Add debug info** - Print player position: `love.graphics.print("x: "..player.x, 10, 30)`
3. **Comment your code** - Future you will thank you
4. **Start small** - Get one feature working before adding more
5. **Read error messages** - They tell you exactly what's wrong and where

## Resources

- [LÖVE2D Wiki](https://love2d.org/wiki/Main_Page) - Official documentation
- [Simple Game Tutorials](https://simplegametutorials.github.io/love/) - Step-by-step guides
- [Lua 5.1 Reference](https://www.lua.org/manual/5.1/) - Lua language manual
- [r/love2d](https://reddit.com/r/love2d) - Community support

## Next Steps

1. Add a collectible item (coin, star)
2. Add a win condition (reach certain x position)
3. Add a moving enemy
4. Add sound effects
5. Add a simple menu screen
6. Create multiple levels
7. Add particle effects
8. Add player animation

Happy learning! Start by tweaking values in `player.lua` and `platform.lua` to get a feel for how everything works.
