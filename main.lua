
function isoToScreen(x, y, tilewidth, tileheight)
    local screenX = (x - y) * (tilewidth / 2)
    local screenY = (x + y) * (tileheight  / 2)
    return screenX, screenY
end


function love.load()

    -- LIBRARIES --
    sti = require 'lib/sti'
    wf = require "lib/windfield"


    -- MAP --
    gameMap = sti('maps/testing.lua')
    world = wf.newWorld(0, 0, true)
    
    -- COLLIDER --
    

    if gameMap.layers['GroundCollider'] then
        for i, obj in pairs(gameMap.layers['GroundCollider'].objects) do
            local x, y = obj.x, obj.y
            local w, h = obj.width, obj.height
            print(w, h)

            local points = {
                {x, y},
                {x + w, y},
                {x + w, y + h},
                {x, y + h} 
            }

            local isoPoints = {}
            local offsetX, offsetY = 320, 16

            for _, p in ipairs(points) do
                local px, py = p[1] / gameMap.tilewidth * 2, p[2] / gameMap.tileheight
                local isoX, isoY = isoToScreen(px, py, gameMap.tilewidth, gameMap.tileheight)
                table.insert(isoPoints, isoX + offsetX)
                table.insert(isoPoints, isoY + offsetY)
            end

            local poly = world:newPolygonCollider(isoPoints)
            poly:setType('static')
        end
    end




    -- GRAPHICAL FILTERS --
    love.graphics.setDefaultFilter("nearest", "nearest")
end

function love.update(dt)

    world:update(dt)
end


function love.draw()
        gameMap:drawLayer(gameMap.layers['Ground'])
        world:draw()
end