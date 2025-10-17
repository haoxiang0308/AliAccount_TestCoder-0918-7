#!/usr/bin/env ruby

# Define an array
my_array = [1, 2, 3, 4, 5, "hello", "world"]

# Using each block to iterate through the array and print elements
puts "Iterating through the array using a block:"
my_array.each do |element|
  puts element
end

puts "\nUsing block with index:"
my_array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

# Alternative syntax using curly braces
puts "\nUsing alternative block syntax:"
my_array.each { |element| puts "Element: #{element}" }