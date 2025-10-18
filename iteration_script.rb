#!/usr/bin/env ruby

# Create an array of sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using a block:"
array.each do |element|
  puts element
end

puts "\nUsing block with index:"
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

# Another example with numbers
numbers = [1, 2, 3, 4, 5]
puts "\nIterating through numbers and printing their squares:"
numbers.each { |num| puts "#{num} squared is #{num ** 2}" }