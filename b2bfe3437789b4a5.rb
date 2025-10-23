# Ruby script using blocks to iterate through an array
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using each block:'
my_array.each do |element|
  puts element
end

puts '
Using map to transform elements:'
uppercase_elements = my_array.map { |element| element.upcase }
uppercase_elements.each { |element| puts element }

puts '
Using select to filter elements:'
elements_with_a = my_array.select { |element| element.include?('a') }
elements_with_a.each { |element| puts element }