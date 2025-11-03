-- Create a table with methods using metatables
local Person = {}
Person.__index = Person  -- This allows us to access methods in the Person table

-- Constructor function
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

-- Method to set the person's name
function Person:set_name(new_name)
    self.name = new_name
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
    return "Person named " .. self.name .. " who is " .. self.age .. " years old"
end

-- Metamethod to customize string representation
function Person:__tostring()
    return self:describe()
end

-- Metamethod to handle addition of two Person objects (for demonstration)
function Person:__add(other_person)
    return Person:new(self.name .. " & " .. other_person.name, math.floor((self.age + other_person.age) / 2))
end

-- Create some example instances
local john = Person:new("John", 25)
local jane = Person:new("Jane", 30)

-- Test the methods
print(john:describe())  -- Output: Person named John who is 25 years old
print(jane:get_name())  -- Output: Jane
print(john)             -- Output: Person named John who is 25 years old (using __tostring)

-- Test the addition metamethod
local couple = john + jane
print(couple)           -- Output: Person named John & Jane who is 27 years old

return Person