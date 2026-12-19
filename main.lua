local paddlex = 250
local paddlespeed = 300
local ballspeedx = 200
local ballspeedy = -200

-- Ball Destruction
local brickx = 300
local bricky = 100
local brickwidth = 60
local brickheight = 30
local brickvisible = true

function love.load()
  x, y = 400, 400
end

function love.draw()
-- Circle
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.circle("fill", x, y, 24)
-- Paddle Bouncer
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", paddlex, 530, 200, 20)
-- Blocks
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", 300, 100, 60, 30)

  if brickvisible then
    love.graphics.rectangle("fill", brickx, bricky, brickwidth, brickheight)
  end
end

function love.update(dt)
  -- Paddle Movements
  if love.keyboard.isDown("right") then
    paddlex = paddlex + paddlespeed * dt
  end
  if love.keyboard.isDown("left") then
    paddlex = paddlex - paddlespeed * dt
  end
  -- Paddle Limits
  if paddlex < 0 then
    paddlex = 0
  end
  if paddlex + 200 > 800 then
    paddlex = 800 - 200
  end
  -- Ball Movement
  x = x + ballspeedx * dt
  y = y + ballspeedy * dt
  -- Ball Bounce Effect
  if x + 24 > 800 or x - 24 < 0 then
    ballspeedx = -ballspeedx
  end
  if y - 24 < 0 then
    ballspeedy = -ballspeedy
  end
  -- Bounce Off Paddle
  if (x + 24 > paddlex) and
   (x - 24 < paddlex + 200) and
   (y + 24 > 500) and
   (y - 24 < 520) then
    ballspeedy = -math.abs(ballspeedy)
  end
  -- Brick and Ball
    if brickvisible then
      if (x + 24 > brickx) and
      (x - 24 < brickx + 200) and
      (y + 24 > bricky) and
      (y - 24 < bricky + brickheight) then
      ballspeedy = -ballspeedy
      brickvisible = false
    end
  end
end
