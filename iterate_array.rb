#!/usr/bin/env ruby

# Create an array of elements
elements = ['apple', 'banana', 'cherry', 'date', 'elderberry']

# Using each block to iterate through the array and print elements
puts "Using each block:"
elements.each do |element|
  puts element
end

puts "\nUsing each_with_index block:"
# Using each_with_index to also get the index
elements.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts "\nUsing map block (transforms each element):"
# Using map to transform each element
transformed = elements.map { |element| element.upcase }
transformed.each { |element| puts element }

puts "\nUsing select block (filters elements):"
# Using select to filter elements
long_names = elements.select { |element| element.length > 5 }
long_names.each { |element| puts element }