-- Define a Person class using tables and metatables
local Person = {}
Person.__index = Person

-- Constructor
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get the person's name
function Person:get_name()
    return self.name
end

-- Method to get the person's age
function Person:get_age()
    return self.age
end

-- Method to set the person's age
function Person:set_age(new_age)
    self.age = new_age
end

-- Method to get a description of the person
function Person:describe()
    return "Person named " .. self.name .. " who is " .. self.age .. " years old."
end

-- Method called when the table is used in a string context
function Person:__tostring()
    return self:describe()
end

-- Method called when adding two Person objects (just for demonstration)
function Person:__add(other)
    return self.age + other.age
end

-- Method called when comparing two Person objects
function Person:__eq(other)
    return self.name == other.name and self.age == other.age
end

-- Create some example instances
local person1 = Person:new("Alice", 30)
local person2 = Person:new("Bob", 25)

print(person1:describe())  -- Output: Person named Alice who is 30 years old.
print(person2:get_name() .. " is " .. person2:get_age() .. " years old.")

-- Test the __tostring metamethod
print(person1)

-- Test the __add metamethod
print("Combined age: " .. (person1 + person2))

-- Test the __eq metamethod
local person3 = Person:new("Alice", 30)
print("person1 equals person3: " .. tostring(person1 == person3))

return Person