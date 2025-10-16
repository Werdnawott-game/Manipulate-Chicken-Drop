--game where animals fall from top player clicks
--before hit the bottom
--game ends when animal hits bottom

function love.load()
  raindrop = love.graphics.newImage("Raindrop.png")
  rainbowdrop = love.graphics.newImage("Rainbowdrop.png")
  backgroundImage = love.graphics.newImage("bgSky.png")

  score = 0;
  power = false
  powerx = -100
  powery = -100
  pcr = 1
  pcg = 0.5
  pcb = 0.5
  phase = 1
  pSize = 0;

  math.randomseed(os.time())
  math.random(); math.random(); math.random()
  startx = {math.random(0, love.graphics.getWidth() - raindrop:getWidth()), 
            math.random(0, love.graphics.getWidth() - raindrop:getWidth()),  
            math.random(0, love.graphics.getWidth() - raindrop:getWidth()),  
            math.random(0, love.graphics.getWidth() - raindrop:getWidth()), 
            math.random(0, love.graphics.getWidth() - raindrop:getWidth())}
  starty = {0 - math.random(raindrop:getHeight(), raindrop:getHeight() * 2),
            0 - math.random(raindrop:getHeight(), raindrop:getHeight() * 2),
            0 - math.random(raindrop:getHeight(), raindrop:getHeight() * 2),
            0 - math.random(raindrop:getHeight(), raindrop:getHeight() * 2),
            0 - math.random(raindrop:getHeight(), raindrop:getHeight() * 2)}

    math.random(); math.random(); math.random()
    pStartx = math.random(0, love.graphics.getWidth() - rainbowdrop:getWidth())
    pStarty = 0 - math.random(rainbowdrop:getHeight() * 2, rainbowdrop:getHeight() * 8)
end

-------------------------------------------------
--MOUSE PRESS
--1 = left, 2 = right, 3 = middle wheel
-------------------------------------------------
function love.mousepressed(x, y, button, istouch)
  if button == 1 then
    --print("left mouse clicked")
    for i, v in ipairs(startx) do
      if x >= startx[i] and x <= startx[i] + raindrop:getWidth() and y >= starty[i] and y <= starty[i] + raindrop:getHeight() then
        --print("in bounds")
        score = score + 1
        math.random(); math.random(); math.random()
        starty[i] = math.random(raindrop:getHeight(), raindrop:getHeight() * 2) * -1
        math.random(); math.random(); math.random()
        startx[i] = math.random(0, love.graphics.getWidth() - raindrop:getWidth())
      end
    end
    if x >= pStartx and x <= pStartx + rainbowdrop:getWidth() and y >= pStarty and y <= pStarty + rainbowdrop:getHeight() then
      --if (not power) then
        powerx = x
        powery = y
        power = true
      --end

      math.random(); math.random(); math.random()
      pStartx = math.random(0, love.graphics.getWidth() - rainbowdrop:getWidth())
      pStarty = 0 - math.random(rainbowdrop:getHeight() * 2, rainbowdrop:getHeight() * 8)
    end

  end
end

-------------------------------------------------
--UPDATE
-------------------------------------------------
function love.update(dt)
  for i, v in ipairs(starty) do
    if starty[i] + raindrop:getHeight() >= love.graphics.getHeight() then
      --print("over the edge")
      love.event.quit()
    end
    starty[i] = starty[i] + 200 * dt
  end
  if pStarty + rainbowdrop:getHeight() >= love.graphics.getHeight() then
      --send back to the top
      math.random(); math.random(); math.random()
      pStartx = math.random(0, love.graphics.getWidth() - rainbowdrop:getWidth())
      pStarty = 0 - math.random(rainbowdrop:getHeight() * 2, rainbowdrop:getHeight() * 8)
    end
    pStarty = pStarty + 400 * dt

    if(power) then
        if(pSize < 200) then
          pSize = pSize + 200 * dt;

          if phase == 1 then
              pcg = pcg+dt * 3
              if pcg >= 1 then
                  phase = phase+1
              end
          elseif phase == 2 then
              pcr = pcr-dt * 3
              if pcr <= 0.5 then
                  phase = phase+1
              end
          elseif phase == 3 then
              pcb = pcb+dt * 3
              if pcb >= 1 then
                  phase = phase+1
              end
          elseif phase == 4 then
              pcg = pcg-dt * 3
              if pcg <= 0.5 then
                  phase = phase+1
              end
          elseif phase == 5 then
              pcr = pcr+dt  * 3
              if pcr >= 1 then
                  phase = phase+1
              end
          elseif phase == 6 then
              pcb = pcb-dt * 3
              if pcb <= 0.5 then
                  phase = 1
              end
          end

        for i, v in ipairs(startx) do
          if powerx + pSize - 20 >= startx[i] and powerx - pSize + 20 <= startx[i] + raindrop:getWidth() and powery + pSize - 20 >= starty[i] and powery - pSize + 20 <= starty[i] + raindrop:getHeight() then
            --print("in bounds")
            score = score + 1
            math.random(); math.random(); math.random()
            starty[i] = math.random(raindrop:getHeight(), raindrop:getHeight() * 2) * -1
            math.random(); math.random(); math.random()
            startx[i] = math.random(0, love.graphics.getWidth() - raindrop:getWidth())
          end
        end

        else
          power = false
          powerx = -100
          powery = -100
          pcr = 1
          pcg = 0.5
          pcb = 0.5
          phase = 1
          pSize = 0;
        end
    end
end

-------------------------------------------------
--DRAW
-------------------------------------------------
function love.draw()
  love.graphics.draw(backgroundImage, 0, 0)
  love.graphics.draw(rainbowdrop, pStartx, pStarty)

  for i, v in ipairs(startx) do
    love.graphics.draw(raindrop, startx[i], starty[i])
  end

  love.graphics.setFont(love.graphics.newFont(32))
  love.graphics.print("Score: " .. score, 20, 20)

  love.graphics.setColor(pcr, pcg, pcb)
  love.graphics.circle("fill", powerx, powery, pSize)

  love.graphics.setColor(1, 1, 1, 1)

end