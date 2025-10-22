#!/usr/bin/env ruby

# Define an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate and print elements
puts "Using each block:"
elements.each do |element|
  puts element
end

puts "\nUsing each block with index:"
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block to transform and print:"
capitalized = elements.map do |element|
  element.capitalize
end
puts capitalized

puts "\nUsing select block to filter and print:"
long_names = elements.select do |element|
  element.length > 5
end
puts long_names