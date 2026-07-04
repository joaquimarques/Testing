---@class Sprite: Object
Sprite = Object:extend()
-- animation = {NAME: "walk", FRAMES:{0, 1, 2}, FPS:24, LOOP:true}
-- animation = {  }

function Sprite:new(x, y, spritePath)
    Object.new(self)
    self.index = 0

    self.sprite = nil
    if spritePath ~= nil then self:setSprite(spritePath) end
    self.pivotX, Sprite.pivotY = 0, 0
    self.width, Sprite.height = 0, 0
    self.scaleX, Sprite.scaleY = 1, 1
    self.rotation = 0
    self.modulate = {r = 1, g = 1, b = 1, a = 1}
    self.offset = Vector(0, 0)
    self.z = 0
    self.startOffset = Vector(0, 0)
    self.shakeStrength = 0.0
    self.shakeDecayRate = 0.0
    self.shakeOffset = Vector(0, 0)
    self.animation = {
        spriteSheet = nil,
        isAnim = false,
        playing = false,
        currentAnim = "",
        quads = {}, -- frames position
        animations = {}, -- {["WALK"] = {frames = {1, 2, 3}, ms = 333, duration = 999, loop = true}}
        imageWidth = 1,
        imageHeight = 1,
        frameWidth = 1,
        frameHeight = 1,
        currentTime = 0.0,
        fullDuration = 0.0,
        play = function (self, animName)
            self.currentTime = 0.0
            self.currentAnim = animName
            self.playing = true
        end,
        stop = function (self)
            self.playing = false
        end,
        resume = function (self)
            self.playing = true
        end
    }

    self.x, self.y = x, y
end

function Sprite:setSprite(sprite)
    self.sprite = sprite
    self.width, self.height = self.sprite:getDimensions()
end
--function Sprite:setSpriteFromQuad(spritePath, quad)
--    self.sprite = love.graphics.newImage(spritePath)
--    self.width, self.height = self.sprite:getDimensions()
--end

-- Isso não tá funcionando direito
local function fpsToMs(frames, fps)
    return (frames / fps) * 1000
end

function Sprite:update(dt)
    -- draw animation frames
    if self.animation.playing then
        self.animation.currentTime = self.animation.currentTime + dt
        --self.animation.animations[self.animation.currentAnim].duration = (self.animation.animations[self.animation.currentAnim].ms * #self.animation.animations[self.animation.currentAnim].frames) / 1000

        if self.animation.currentTime >= self.animation.animations[self.animation.currentAnim].duration then
            if self.animation.animations[self.animation.currentAnim].loop == false then
                self.animation.currentTime = self.animation.animations[self.animation.currentAnim].duration
                self.animation.playing = false
                return
            end
            self.animation.currentTime = self.animation.currentTime - self.animation.animations[self.animation.currentAnim].duration
        end
    end

    -- sprite shake
    if self.shakeStrength > 0.0001 then
        self.shakeOffset = Vector( math.random(-self.shakeStrength, self.shakeStrength), math.random(-self.shakeStrength, self.shakeStrength) )
        self.offset = self.startOffset + self.shakeOffset
        self.shakeStrength = Utils.lerp(self.shakeStrength, 0.0, self.shakeDecayRate*dt)
        --print(self.shakeStrength)
    end
end

function Sprite.draw(self)
    love.graphics.setColor(self.modulate.r, self.modulate.g, self.modulate.b, self.modulate.a)
    if self.animation.isAnim then
        local frameNum = math.floor(self.animation.currentTime / self.animation.animations[self.animation.currentAnim].duration * #self.animation.animations[self.animation.currentAnim].frames) + 1
        frameNum = Utils.clamp(frameNum, 0, #self.animation.animations[self.animation.currentAnim].frames)
        love.graphics.draw(self.animation.spriteSheet, self.animation.quads[self.animation.animations[self.animation.currentAnim].frames[frameNum]], self.x+self.offset.x, self.y+self.offset.y, self.rotation, self.scaleX, self.scaleY, self.pivotX, self.pivotY)
    elseif not self.animation.isAnim and self.sprite ~= nil then
        love.graphics.draw(self.sprite, self.x+self.offset.x, self.y+self.offset.y, self.rotation, self.scaleX, self.scaleY, self.pivotX, self.pivotY)
    end
    love.graphics.setColor(1,1,1,1)
end

function Sprite:setPosition(x, y)
    self.x, self.y = x, y
end

function Sprite:setScale(x, y)
    self.scaleX, self.scaleY = x, y
end

function Sprite:setPivot(x, y)
    self.pivotX, self.pivotY = x, y
end

function Sprite:setOffset(x, y)
    self.offset = Vector(x, y)
    self.startOffset = self.offset
end

function Sprite:setupAnimation(spriteSheet, columns, rows)
    self.animation.spriteSheet = spriteSheet
    self.animation.isAnim = true
    self.animation.quads = {}
    self.animation.imageWidth, self.animation.imageHeight = self.animation.spriteSheet:getDimensions()
    self.animation.frameWidth, self.animation.frameHeight = self.animation.spriteSheet:getWidth()/columns, self.animation.spriteSheet:getHeight()/rows
    --print(self.animation.frameWidth.." x "..self.animation.frameHeight)
    for y = 0, self.animation.imageHeight-self.animation.frameHeight, self.animation.frameHeight do
        for x = 0, self.animation.imageWidth-self.animation.frameWidth, self.animation.frameWidth do
            table.insert(self.animation.quads, love.graphics.newQuad(x, y, self.animation.frameWidth, self.animation.frameHeight, self.animation.imageWidth, self.animation.imageHeight))
        end
    end
end

function Sprite:addAnimation(name, frames, fps, loop)
    --print(name, "("..table.concat(frames, ", ")..")", fps, loop)
    self.animation.animations[name] = {frames = frames, fps = 0, loop = loop}
    self.animation.animations[name].ms = fpsToMs(#frames, fps) / #frames
    self.animation.animations[name].duration = (self.animation.animations[name].ms * #self.animation.animations[name].frames) / 1000
    --print(#frames, fps, self.animation.animations[name].ms, loop)
end

function Sprite:setZ(z)
    self.z = z
    UpdateObjectsIndexes()
end

function Sprite:shake(strength, decay)
    self.shakeStrength = strength
    self.shakeDecayRate = decay
end