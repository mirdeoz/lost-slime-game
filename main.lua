
--init
local slime = {}
slime.image = nil
slime.x = 550
slime.y = 400
slime.imgHeight = 0
slime.imgWidth = 0
slime.speed = 4
local lstbadguy1 = {}
local timerbadguy1 = 0




function createbadguy(line)
    local badguy1 = {}
    badguy1.img = love.graphics.newImage('sprit/badguy1.png')
    badguy1.imgHeight = badguy1.img:getHeight()
    badguy1.width = badguy1.img:getWidth()
    badguy1.x = line
    badguy1.y = love.graphics.getHeight() - love.graphics.getHeight()
    badguy1.speed = -2

    return badguy1
   

end

function love.load( ... )
    love.graphics.setDefaultFilter("nearest", "nearest")
   slime.image = love.graphics.newImage('sprit/slime1.png')
    slime.imgHeight = slime.image:getHeight()
    slime.imgwidth = slime.image:getWidth()
    
    
    
    slime.x = love.graphics.getWidth() / 2
end

function love.update(dt)
    --mouvement
    if love.keyboard.isDown('left') then
        slime.x = slime.x -slime.speed * dt * 60
    end

    if love.keyboard.isDown('right') then
        slime.x = slime.x +slime.speed * dt * 60
    end
    for i=1,#lstbadguy1 do
    local a = lstbadguy1[i]
    a.y = a.y - a.speed * dt * 60

    end
    --create badguy1
    timerbadguy1 = timerbadguy1 + dt
    if timerbadguy1 >= 2 then 
    table.insert(lstbadguy1,createbadguy(love.math.random(0,love.graphics.getHeight())))
    timerbadguy1 = 0
    
    end


end

function love.draw()
    --player
    love.graphics.draw(slime.image,slime.x,slime.y,0,3,3,slime.imgwidth/2,slime.imgHeight/2)
    --badguy
    for i=1,#lstbadguy1 do
    local b = lstbadguy1[i]
    love.graphics.draw(b.img, b.x, b.y,0,2,2)


    end
    


end