#!/usr/bin/env ruby

# Array of sample elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through array:"
elements.each do |item|
  puts item
end

puts "\nUsing each_with_index block:"
elements.each_with_index do |item, index|
  puts "#{index + 1}. #{item}"
end

# Numerical array example
numbers = [10, 20, 30, 40, 50]
puts "\nIterating through numbers with block:"
numbers.each { |num| puts "Value: #{num}" }