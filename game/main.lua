https = nil
local overlayStats = require("lib.overlayStats")
local runtimeLoader = require("runtime.loader")

function love.load()
  https = runtimeLoader.loadHTTPS()
  birdSize = 30
    birdX = 100
    birdY = 100
    birdFallSpeed = 0
    gravity = 1000

    pipe = {
        width = 60,
        gapHeight = 125,
        x = love.graphics.getWidth(),
        topHeight = math.random(50, love.graphics.getHeight() - 200),
        speed = 350,
    }
  overlayStats.load() -- Should always be called last
end

function love.draw()
  love.graphics.rectangle("fill", birdX, birdY, birdSize, birdSize)
    love.graphics.rectangle("fill", pipe.x, 0, pipe.width, pipe.topHeight)
    love.graphics.rectangle("fill", pipe.x, pipe.topHeight + pipe.gapHeight, pipe.width, love.graphics.getHeight() - (pipe.topHeight + pipe.gapHeight))
  overlayStats.draw() -- Should always be called last
end

function love.update(dt)
  birdFallSpeed = birdFallSpeed + gravity * dt
    birdY = birdY + birdFallSpeed * dt

    if birdY + birdSize > love.graphics.getHeight() then
        birdY = love.graphics.getHeight() - birdSize
        birdFallSpeed = 0
    end

    pipe.x = pipe.x - pipe.speed * dt
    if pipe.x + pipe.width < 0 then
        pipe.x = love.graphics.getWidth()
        pipe.topHeight = math.random(50, love.graphics.getHeight() - 200)
    end

    -- AB collision detection
    if birdX + birdSize > pipe.x and birdX < pipe.x + pipe.width then
        if birdY < pipe.topHeight or birdY + birdSize > pipe.topHeight + pipe.gapHeight then
            --- If bird hits pipe game over appears on screen and waits for space to be pressed to restart
            love.load()
        end
    end

    if love.keyboard.isDown("space") then
        birdFallSpeed = -300
    end
  overlayStats.update(dt) -- Should always be called last
end

function love.keypressed(key)
  if key == "escape" and love.system.getOS() ~= "Web" then
    love.event.quit()
  else
    overlayStats.handleKeyboard(key) -- Should always be called last
  end
end

function love.touchpressed(id, x, y, dx, dy, pressure)
  overlayStats.handleTouch(id, x, y, dx, dy, pressure) -- Should always be called last
end
