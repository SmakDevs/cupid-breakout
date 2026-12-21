local Menu = {}
local bigfont
local smallfont
local menuScreen = "menu"

function Menu.load()
  bigfont = love.graphics.newFont("PressStart2P-Regular.ttf", 56)
  smallfont = love.graphics.newFont("PressStart2P-Regular.ttf", 24)
  smallfont2 = love.graphics.newFont("PressStart2P-Regular.ttf", 10)
end

function Menu.draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.setFont(bigfont)
  love.graphics.printf("BREAKOUT", 0, 120, 800, "center")
  love.graphics.setFont(smallfont)
  love.graphics.printf("PLAY", 0, 300, 800, "center")
  love.graphics.printf("LEVELS", 0, 360, 800, "center")
  love.graphics.printf("THEMES", 0, 420, 800, "center")
  love.graphics.setFont(smallfont2)
  love.graphics.printf("  Version 1.3", 0, 580, 800, "left")
end

function Menu.mousepressed(x, y, button)
  if button == 1 then
    if menuScreen == "menu" then
      if x >= 300 and x <= 500 and y >= 290 and y <= 330 then
        return "playing"
      end
    end
  end
end
return Menu
