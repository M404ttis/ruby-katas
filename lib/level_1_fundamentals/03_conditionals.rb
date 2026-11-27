# Level 1.3 – Conditionals: if / elsif / else, unless, ternary, && || !
# Run: rspec spec/level_1_fundamentals/03_conditionals_spec.rb

# 1. :positive, :negative or :zero
# @param number [Numeric]
# @return [Symbol] :positive, :negative or :zero
def sign_of(number)
  if number.positive?
    :positive
  elsif number.negative?
    :negative
  else
    :zero
  end
end

# 2. Leap year: divisible by 4, except centuries – unless divisible by 400.
#    2024 => true, 1900 => false, 2000 => true
# @param year [Integer]
# @return [Boolean]
def leap_year?(year)
  # year % 400 == 0 || (year % 4 == 0 && year % 100 != 0) ? true : false
  (year % 4).zero? && (!(year % 100).zero? || (year % 400).zero?)
end

# 3. Classic FizzBuzz for a single number:
#    multiple of 3 and 5 => "FizzBuzz", of 3 => "Fizz", of 5 => "Buzz", otherwise the number itself.
# @param number [Integer]
# @return [String, Integer] "Fizz", "Buzz", "FizzBuzz", or number itself
def fizzbuzz(number)
  # case
  # when (number % 15).zero? then 'FizzBuzz'
  # when (number % 3).zero? then 'Fizz'
  # when (number % 5).zero? then 'Buzz'
  # else number
  # end
  if (number % 15).zero?
    'FizzBuzz'
  elsif (number % 3).zero?
    'Fizz'
  elsif (number % 5).zero?
    'Buzz'
  else
    number
  end
end

# 4. Use `unless` (or a modifier): "Hello, Ada!" – but "Hello, stranger!" if the
#    name is nil or only whitespace.
# @param name [String, nil]
# @return [String]
def greeting(name)
  return "Hello, #{name}!" unless name.to_s.strip.empty?

  'Hello, stranger!'
end

# 5. Ticket price in euros:
#    under 6 => 0, under 18 => 5, 65 or older => 6, students (18-64) => 8, everyone else => 12
# @param age [Integer]
# @param student [Boolean]
# @return [Integer] price in euros
def ticket_price(age, student)
  if age < 6
    0
  elsif age < 18
    5
  elsif age >= 65
    6
  elsif student
    8
  else
    12
  end
end

# 6. Use the ternary operator (condition ? a : b): "even" or "odd"
# @param number [Integer]
# @return [String] "even" or "odd"
def even_or_odd(number)
  number.even? ? 'even' : 'odd'
end
