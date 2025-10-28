#!/usr/bin/env ruby

# Create an array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Original array: #{array}"

puts "\nUsing .each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each with a block in different syntax:"
array.each { |element| puts "Item: #{element}" }

puts "\nUsing .map to transform elements with a block:"
squared_numbers = array.select { |e| e.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers from array: #{squared_numbers}"

puts "\nUsing .select with a block to filter elements:"
strings_only = array.select { |element| element.is_a?(String) }
puts "Strings only: #{strings_only}"