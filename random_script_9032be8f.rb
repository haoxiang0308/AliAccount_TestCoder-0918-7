#!/usr/bin/env ruby

# Define an array of elements
elements = ["apple", "banana", "cherry", "date", "elderberry"]

# Using each block to iterate through the array and print each element
puts "Iterating through array using a block:"
elements.each do |element|
  puts element
end

puts "\nUsing block with index:"
elements.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nSquaring numbers using a block:"
squared = numbers.map { |num| num ** 2 }
puts squared.join(", ")

# Using select to filter elements
puts "\nEven numbers using a block:"
even_numbers = numbers.select { |num| num.even? }
puts even_numbers.join(", ")