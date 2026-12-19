  local paddlex = 300
local paddlespeed = 300

function love.load()
  x, y = 400, 400
end

function love.draw()
-- Circle
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.circle("fill", x, y, 24)
-- Ractangle
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", paddlex, 530, 200, 20)
-- Blocks
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", 300, 100, 60, 30)
end

function love.update(dt)
  if love.keyboard.isDown("d") then
    paddlex = paddlex + paddlespeed * dt
  end
  if love.keyboard.isDown("a") then
    paddlex = paddlex - paddlespeed * dt
  end
end
