-- Game Over Screen
local gameover = false

-- Lives
local lives = 3

-- Score
local score = 0

-- Paddle
local paddlex = 250
local paddlespeed = 300
local ballspeedx = 200
local ballspeedy = -200

-- Ball Destruction
local brickwidth = 60
local brickheight = 30

function love.load()
  paddle = love.audio.newSource("sfx/paddle.wav", "static")
  GameOv = love.audio.newSource("sfx/Gameov.wav", "static")
  backmusic = love.audio.newSource("music/song.wav", "stream")
  backmusic:setLooping(true)
  backmusic:setVolume(0.4)
  backmusic:play()
  x, y = 400, 400

  --New Brick
  bricks = {}

  for row = 1, 4 do
    for column = 1, 10 do

      local newBrick = {
        x = 70 + (column - 1) * 70,
        y = 70 + (row -1) * 40,
        visible = true
      }
      table.insert(bricks, newBrick)
    end
  end
end

function love.draw()
-- Lives and Score
  love.graphics.push()
  love.graphics.origin()
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Score: " .. score, 20, 20, 0)
  love.graphics.print("Lives: " .. lives, 20, 50, 0)
  love.graphics.pop()

-- Circle
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.circle("fill", x, y, 24)

-- Paddle Bouncer
  love.graphics.setColor(0.91, 0.29, 0.6)
  love.graphics.rectangle("fill", paddlex, 520, 200, 20)

-- Bricks
  for i, brick in ipairs(bricks) do
    if brick.visible then
      love.graphics.rectangle("fill", brick.x, brick.y, brickwidth, brickheight)
    end
  end

  -- Gameover Screen
  if gameover then
    love.audio.play(GameOv)
    love.graphics.setColor(0, 0, 0, 0.8)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf("GAME OVER", 0, 230, 800, "center")
    love.graphics.printf("Final Score: " .. score, 0, 350, 80, "center")
    love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
  end
end

function love.update(dt)
  -- Game Over Handling
  if gameover then
    return
  end

  -- Paddle Movements
  if love.keyboard.isDown("right") then
    paddlex = paddlex + paddlespeed * dt
  end
  if love.keyboard.isDown("left") then
    paddlex = paddlex - paddlespeed * dt
  end
  if love.keyboard.isDown("d") then
    paddlex = paddlex + paddlespeed * dt
  end
  if love.keyboard.isDown("a") then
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
  if x + 24 > 800 then
    x = 776
    ballspeedx = -math.abs(ballspeedx)
  end
  if x - 24 < 0 then
    x = 24
    ballspeedx = math.abs(ballspeedx)
  end
  if y - 24 < 0 then
    y = 24
    ballspeedy = math.abs(ballspeedy)
  end
  -- Bounce Off Paddle
  if (x + 24 > paddlex) and
   (x - 24 < paddlex + 200) and
   (y + 24 > 520) and
   (y - 24 < 540) then
    love.audio.play(paddle)
    ballspeedy = -math.abs(ballspeedy)
  end
    --- Brick and Ball
  for i, brick in ipairs(bricks) do
    if brick.visible then
        if (x + 24 > brick.x) and
           (x - 24 < brick.x + brickwidth) and
           (y + 24 > brick.y) and
           (y - 24 < brick.y + brickheight) then

            brick.visible = false
        score = score + 1
            ballspeedy = -ballspeedy
        end
    end
end
  -- Game Over
  if y -24 > 600 then
    lives = lives - 1
    if lives <= 0 then
      gameover = true
    else
      x = 400
      y = 400
      ballspeedx = 200
      ballspeedy = -200
    end
  end
end

function resetGame()
  lives = 3
  score = 0
  x = 400
  y = 400
  paddlex = 250
  ballspeedx = 200
  ballspeedy = -200
  gameover = false
end

function love.keypressed(key)
  if key == "r" and gameover then
      resetGame()
    end
end
