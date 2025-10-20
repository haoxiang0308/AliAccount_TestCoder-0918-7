#!/usr/bin/env ruby

# 创建一个示例数组
fruits = ["苹果", "香蕉", "橙子", "葡萄", "草莓"]

puts "使用each块遍历数组并打印元素："
fruits.each do |fruit|
  puts fruit
end

puts "\n使用each_with_index块遍历数组并打印元素及索引："
fruits.each_with_index do |fruit, index|
  puts "#{index}: #{fruit}"
end

# 创建另一个数值数组进行演示
numbers = [1, 2, 3, 4, 5]

puts "\n遍历数字数组并打印平方值："
numbers.each do |num|
  puts "#{num}的平方是: #{num ** 2}"
end

# 使用select和map块进行更复杂的操作
even_numbers = numbers.select { |n| n.even? }
puts "\n偶数有: #{even_numbers}"

squared_numbers = numbers.map { |n| n ** 2 }
puts "所有数字的平方: #{squared_numbers}"