#!/usr/bin/env ruby

# Define an array of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Using each block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different approach:"
array.each { |item| puts "Item: #{item}" }

puts "\nUsing map block to transform elements:"
capitalized = array.map { |item| item.capitalize }
puts capitalized

puts "\nUsing select block to filter elements:"
long_names = array.select { |item| item.length > 5 }
puts "Elements with length > 5: #{long_names}"