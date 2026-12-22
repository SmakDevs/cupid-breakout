-- Levels
local level = 1
local ballspeed2x = 1
local levelmessgaetime = 0
local currentbackground = {0.025, 0.03, 0.055}
-- Bricks Colors
local brickColor = {
  {0.25, 0.2, 0.8}, --Deep Indigo
  {0, 0.35, 0.8}, --Deep Blue
  {0, 0.65, 0.75}, --Dark Cyan
  {0.45, 0.15, 0.75}, --Dark Purple
  {0.8, 0.15, 0.35}, -- Dark Pink
  {0.7, 0.1, 0.65}, --Megenta
  {0.75, 0.15, 0.1}, --Dark Red
  {0.8, 0.35, 0.05}, --Dark Orange
  {0.75, 0.6, 0.05}, --Dark Yellow
  {0.25, 0.65, 0.15}, --Dark Green
  {0, 0.55, 0.45}, --Dark Teal
  {0.35, 0.5, 0.64} --Steal Blue
}
-- Ball Lauch Mechanic
local balllaunched = false
-- Main menu
local gameState = "menu"
local Menu = require("menu")

-- Game Over/Win Screen
local gameover = false
local gameOverSoundPlayed = false
local winscreen = false

-- Lives
local lives = 3

-- Score
local score = 0
local winscore = 40
local winscore2 = 50

-- Paddle & Ball
local paddlex = 250
local paddlespeed = 300
local ballspeedx = 200
local ballspeedy = -200

-- Ball Destruction
local brickwidth = 60
local brickheight = 30

function love.load()
  -- Menu
  Menu.load()

  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 56)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
  smallfont2 = love.graphics.newFont("PressStart2P-Regular.ttf", 10)
  paddle = love.audio.newSource("sfx/paddle.wav", "static")
  GameOv = love.audio.newSource("sfx/Gameov.wav", "static")
  backmusic = love.audio.newSource("music/song.wav", "stream")
  backmusic:setLooping(true)
  backmusic:setVolume(0.4)
  backmusic:play()
  love.graphics.setBackgroundColor(0.03, 0.05, 0.11)
  x, y = 400, 400

  --New Brick
  bricks = {}
  local row = 4
  if level == 2 then
    row = 5
  end
  for row = 1, row do
    for column = 1, 10 do
      local newBrick = {
        brickcolor = brickColor[math.random(1, #brickColor)],
        x = 70 + (column - 1) * 70,
        y = 70 + (row - 1) * 40,
        visible = true
      }
      table.insert(bricks, newBrick)
    end
  end
end

function love.draw()
-- Menu Load
  if gameState == "menu" then
    Menu.draw()
  elseif gameState == "playing" then
-- Transcation
    love.graphics.clear(currentbackground)
-- Lives and Score
  love.graphics.push()
  love.graphics.origin()
  love.graphics.setColor(0.75, 0.85, 1)
  love.graphics.setFont(smallfont2)
  love.graphics.print("Score: " .. score, 20, 20, 0)
  love.graphics.print("Lives: " .. lives, 20, 50, 0)
  love.graphics.pop()

-- Circle
  love.graphics.setColor(0.9, 0.95, 1)
  love.graphics.circle("fill", x, y, 20)

-- Paddle Bouncer
  love.graphics.setColor(0, 0.8, 0.95)
  love.graphics.rectangle("fill", paddlex, 520, 200, 20, 10, 10)

-- Bricks
  for i, brick in ipairs(bricks) do
    if brick.visible then
      love.graphics.setColor(unpack(brick.brickcolor))
      love.graphics.rectangle("fill", brick.x, brick.y, brickwidth, brickheight)
    end
  end
  -- Win Screen
  if winscreen then
    love.graphics.setColor(0, 0, 0, 0.8)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(0.75, 0.85, 1)
    love.graphics.setFont(smallfont)
    love.graphics.printf("You Win!", 0, 230, 800, "center")
    love.graphics.printf("Your Score: " .. score, 0, 300, 800, "center")
    love.graphics.printf("Press R to Replay", 0, 350, 800, "center")
  end
  -- Gameover Screen
  if gameover then
    love.graphics.setColor(0, 0, 0, 0.8)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(0.75, 0.85, 1)
    love.graphics.setFont(smallfont)
    love.graphics.printf("GAME OVER", 0, 230, 800, "center")
    love.graphics.printf("Final Score: " .. score, 0, 300, 800, "center")
    love.graphics.printf("Press R to Retry", 0, 350, 800, "center")
  end
  end
  -- Message Transcation Text
  if gameState == "playing" and levelmessgaetime > 0 then
    love.graphics.setColor(0, 0, 0, 0.85)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(0.75, 0.85, 1)
    love.graphics.setFont(bigfont)
    love.graphics.printf("LEVEL 2", 0, 200, 800, "center")
    love.graphics.setFont(smallfont)
    love.graphics.printf("Speed Increased 2X!", 0, 300, 800, "center")
    love.graphics.printf("50 Bricks to destroy", 0, 350, 800, "center")
  end
end

function love.update(dt)
  -- Game Over Handling
  if gameover or winscreen then
    if not gameOverSoundPlayed then
      love.audio.play(GameOv)
      gameOverSoundPlayed = true
    end
    return
  end

  if levelmessgaetime > 0 then
    levelmessgaetime = levelmessgaetime - dt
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
  if balllaunched then
    x = x + ballspeedx * dt
    y = y + ballspeedy * dt
  else
    x = paddlex + 120
    y = 496
  end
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
   (y - 24 < 540) and
   ballspeedy > 0 then
    love.audio.play(paddle)
    y = 496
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
            break
        end
    end
end
  -- Game Over/Win
  if score == winscore and level == 1 then
    level = 2
    levelmessgaetime = 3.5
    currentbackground = {0.1, 0.02, 0.2}
    ballspeed2x = 2
    ballspeedx = ballspeedx * ballspeed2x
    ballspeedy = ballspeedy * ballspeed2x
    balllaunched = false
    x = 400
    y = 400
    bricks = {}
    for row = 1, 5 do
      for column = 1, 10 do
        local newBrick = {
          brickcolor = brickColor[math.random(1, #brickColor)],
          x = 70 + (column - 1) * 70,
          y = 70 + (row - 1) * 40,
          visible = true
        }
        table.insert(bricks, newBrick)
      end
    end
  elseif score == winscore + winscore2 then
    winscreen = true
  end
-- Lives
  if y -24 > 600 then
    lives = lives - 1
    balllaunched = false
    if lives <= 0 then
      gameover = true
    else
      x = 400
      y = 400
      ballspeedx = 200 * ballspeed2x
      ballspeedy = -200 * ballspeed2x
    end
  end
end

function resetGame()
  level = 1
  ballspeed2x = 1
  levelmessgaetime = 0
  currentbackground = {0.05, 0.05, 0.05}
  winscore = 40
  lives = 3
  score = 0
  x = 400
  y = 400
  paddlex = 250
  ballspeedx = 200
  ballspeedy = -200
  balllaunched = false
  gameover = false
  winscreen = false
  gameOverSoundPlayed = false

  bricks = {}
  for row = 1, 4 do
    for column = 1, 10 do
      local newBrick = {
        brickcolor = brickColor[math.random(1, #brickColor)],
        x = 70 + (column - 1) * 70,
        y = 70 + (row -1) * 40,
        visible = true
      }
      table.insert(bricks, newBrick)
    end
  end
  backmusic:stop()
  backmusic:play()
end

function love.keypressed(key)
  if key == "space" and not balllaunched and gameState == "playing" then
    balllaunched = true
  end
  if key == "r" and (gameover or winscreen) then
      resetGame()
    end
end

function love.mousepressed(x, y, button)
  if gameState == "menu" then
    local result = Menu.mousepressed(x, y, button)
    if result == "playing" then
      gameState = "playing"
    end
  end
end
