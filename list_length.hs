-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0                    -- Base case: empty list has length 0
listLength (x:xs) = 1 + listLength xs -- Recursive case: add 1 and continue with the rest

-- Example usage:
-- listLength [1, 2, 3, 4, 5] returns 5
-- listLength [] returns 0
-- listLength "hello" returns 5