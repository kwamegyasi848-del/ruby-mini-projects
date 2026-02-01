puts "Enter a sentence:"
input = gets.strip

words = input.split(/\s+/)   # split on spaces
char_count = input.length

puts "Word count: #{words.length}"
puts "Character count: #{char_count}"

puts "\nWords:"
words.each_with_index do |word, index|
  puts "#{index + 1}. #{word}"
end
