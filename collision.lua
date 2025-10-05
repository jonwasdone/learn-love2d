-- collision.lua - Collision detection utilities

local collision = {}

-- AABB (Axis-Aligned Bounding Box) collision detection
-- Checks if two rectangular objects overlap
function collision.checkAABB(a, b)
    return a.x < b.x + b.width and
           b.x < a.x + a.width and
           a.y < b.y + b.height and
           b.y < a.y + a.height
end

-- Get distance between two points
function collision.distance(x1, y1, x2, y2)
    local dx = x2 - x1
    local dy = y2 - y1
    return math.sqrt(dx * dx + dy * dy)
end

-- Check if point is inside a rectangle
function collision.pointInRect(px, py, rect)
    return px >= rect.x and
           px <= rect.x + rect.width and
           py >= rect.y and
           py <= rect.y + rect.height
end

return collision
