puts "Simple Ruby Calculator"

print "Enter first number: "
a = gets.to_f

print "Enter operator (+, -, *, /): "
op = gets.strip

print "Enter second number: "
b = gets.to_f

result =
  case op
  when "+"
    a + b
  when "-"
    a - b
  when "*"
    a * b
  when "/"
    b == 0 ? "Error: division by zero" : a / b
  else
    "Error: invalid operator"
  end

puts "Result: #{result}"
