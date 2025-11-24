---@diagnostic disable: undefined-field, redundant-parameter, duplicate-set-field
love.graphics.setDefaultFilter("nearest", "nearest")

require("Engine.game")
StartUpGame()

local player = Player(96, 96)
PlayerRef = player
local sAb = SockAndBuskin(96, 0)
local camera = Camera(0, 0, 1)
for i=0, 4 do
    local p = Points(8 + 16*i, 8)
    AddObject(Objects, p)
end
AddObject(Objects, player)
AddObject(Objects, sAb)
local s = Spawner(8, 32, SockAndBuskin, false, 6.5, Vector(0, 10))
AddObject(Objects, s)
local chest = Chest(90, 20, SockAndBuskin, 250)
AddObject(Objects, chest)

-- CODE FROM THE BALATRO SOURCE CODE. I DON'T UNDERSTAND IT A LOT, BUT IT HELPED ME FIX MY FPS PROBLEM AND STUFF
--IT DOES SOME RECALCULATIONS TO CAP THE FPS AND IT HAS SOMETHING CALLED "delta_smooth" WHICH I DON'T REALLY GET
function love.run()
	if love.load then love.load(love.arg.parseGameArguments(arg), arg) end

	-- We don't want the first frame's dt to include time taken by love.load.
	if love.timer then love.timer.step() end

	local dt = 0
	local dt_smooth = 1/100
	local run_time = 0

	-- Main loop time.
	return function()
		run_time = love.timer.getTime()
		-- Process events.
		if love.event then
			love.event.pump()
			for name, a,b,c,d,e,f in love.event.poll() do
				if name == "quit" then
					if not love.quit or not love.quit() then
						return a or 0
					end
				end
				love.handlers[name](a,b,c,d,e,f)
			end
		end

		-- Update dt, as we'll be passing it to update
		if love.timer then dt = love.timer.step() end
		dt_smooth = math.min(0.8*dt_smooth + 0.2*dt, 0.1)
		-- Call update and draw
		if love.update then love.update(dt_smooth) end -- will pass 0 if love.timer is disabled

		if love.graphics and love.graphics.isActive() then
            love.graphics.origin()
			love.graphics.clear(love.graphics.getBackgroundColor())
			if love.draw then love.draw() end
			love.graphics.present()
		end

		run_time = math.min(love.timer.getTime() - run_time, 0.1)
		FPSCap = FPSCap or 500
		if run_time < 1./FPSCap then love.timer.sleep(1./FPSCap - run_time) end
	end
end

function love.load()
    
end
function love.update(dt)
    CurrentStage:update(dt)

    if Input.justPressed("INTERACT") then
        ShowCollisions()
    end

    Input.resetKeyStates()
end
function love.draw()
    Push:start()
        CurrentStage:draw()

        if not WindowFocused then
            love.graphics.setColor(0, 0, 0, 0.75)
            love.graphics.rectangle("fill", 0, 0, 192, 192)
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.printf('CLICK TO FOCUS', 96, 90, 192, "center", 0, 1, 1, 96)
        end
    Push:finish()
end

function love.resize(w, h)
    Push:resize(w, h)
end

function love.focus(f)
    WindowFocused = f
end