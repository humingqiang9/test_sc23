-- Define a Vector class using tables and metatables
local Vector = {}
Vector.__index = Vector

-- Constructor
function Vector:new(x, y, z)
    local obj = {
        x = x or 0,
        y = y or 0,
        z = z or 0
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get the magnitude of the vector
function Vector:magnitude()
    return math.sqrt(self.x^2 + self.y^2 + self.z^2)
end

-- Method to normalize the vector
function Vector:normalize()
    local mag = self:magnitude()
    if mag == 0 then
        return Vector:new(0, 0, 0)
    end
    return Vector:new(self.x/mag, self.y/mag, self.z/mag)
end

-- Method to calculate dot product with another vector
function Vector:dot(other)
    return self.x * other.x + self.y * other.y + self.z * other.z
end

-- Method to calculate cross product with another vector
function Vector:cross(other)
    return Vector:new(
        self.y * other.z - self.z * other.y,
        self.z * other.x - self.x * other.z,
        self.x * other.y - self.y * other.x
    )
end

-- String representation of the vector
function Vector:__tostring()
    return string.format("Vector(%.2f, %.2f, %.2f)", self.x, self.y, self.z)
end

-- Addition metamethod
function Vector:__add(other)
    return Vector:new(self.x + other.x, self.y + other.y, self.z + other.z)
end

-- Subtraction metamethod
function Vector:__sub(other)
    return Vector:new(self.x - other.x, self.y - other.y, self.z - other.z)
end

-- Multiplication metamethod (scalar multiplication)
function Vector:__mul(scalar)
    if type(scalar) == "number" then
        return Vector:new(self.x * scalar, self.y * scalar, self.z * scalar)
    elseif type(scalar) == "table" then
        -- If scalar is another vector, perform dot product
        return self:dot(scalar)
    end
end

-- Division metamethod (scalar division)
function Vector:__div(scalar)
    return Vector:new(self.x / scalar, self.y / scalar, self.z / scalar)
end

-- Equality metamethod
function Vector:__eq(other)
    return self.x == other.x and self.y == other.y and self.z == other.z
end

-- Create some example vectors
local v1 = Vector:new(1, 2, 3)
local v2 = Vector:new(4, 5, 6)

print("v1: " .. tostring(v1))
print("v2: " .. tostring(v2))

-- Test operations
local v3 = v1 + v2
print("v1 + v2: " .. tostring(v3))

local v4 = v2 - v1
print("v2 - v1: " .. tostring(v4))

local v5 = v1 * 2
print("v1 * 2: " .. tostring(v5))

print("Magnitude of v1: " .. string.format("%.2f", v1:magnitude()))

local normalized_v1 = v1:normalize()
print("Normalized v1: " .. tostring(normalized_v1))

print("Dot product of v1 and v2: " .. v1:dot(v2))

local cross_product = v1:cross(v2)
print("Cross product of v1 and v2: " .. tostring(cross_product))

return Vector