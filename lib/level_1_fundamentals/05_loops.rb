# Level 1.5 – Loops: while, until, times, each, step, downto, loop/break/next
# Run: rspec spec/level_1_fundamentals/05_loops_spec.rb

# 1. Sum of 1..n using a `while` loop (no formula, no `sum`). sum_to(4) => 10, sum_to(0) => 0
# @param n [Integer]
# @return [Integer]
def sum_to(n)
  sum = 0
  i = 1

  while i <= n
    sum += i
    i += 1
  end

  sum
end

# 2. Array counting down from n to 1: countdown(3) => [3, 2, 1], countdown(0) => []
#    (try `until` or `downto`)
# @param n [Integer]
# @return [Array<Integer>]
def countdown(n)
  i = n
  arr = []
  while i.positive?
    arr << i
    i -= 1
  end

  arr
end

# 3. Positive multiples of k up to and including limit: multiples_of(3, 10) => [3, 6, 9]
#    (try `step`)
# @param k [Integer]
# @param limit [Integer]
# @return [Array<Integer>]
def multiples_of(k, limit)
  # NOTE: this is valid, but verbose
  # factor = k
  # m = []
  # while factor <= limit
  #   m << factor
  #   factor += k
  # end
  # m

  k.step(limit, k).to_a
end

# 4. Smallest power of two strictly greater than n, using `loop do ... break ... end`.
#    0 => 1, 1 => 2, 8 => 16, 100 => 128
# @param n [Integer]
# @return [Integer]
def next_power_of_two(n)
  # ALTERNATIVE (double the power itself, no exponent):
  # power = 1
  # loop do
  #   break power if power > n
  #
  #   power *= 2
  # end

  exponent = 0
  loop do
    break 2**exponent if 2**exponent > n

    exponent += 1
  end
end

# 5. Sum of only the odd numbers in the array, using `each` and `next` to skip evens.
# @param array [Array<Integer>]
# @return [Integer]
def sum_of_odds(array)
  sum = 0
  array.each do |n|
    next if n.even?

    sum += n
  end
  sum
end

# 6. The first ten multiples of n: times_table(3) => [3, 6, 9, ..., 30]
# @param n [Integer]
# @return [Array<Integer>]
def times_table(n)
  (1..10).map { |e| e * n }
end

# 7. Collatz: while n != 1, if n is even halve it, otherwise do 3n + 1. Count the steps.
#    1 => 0, 6 => 8, 27 => 111
# @param n [Integer] positive
# @return [Integer] number of steps until n reaches 1
def collatz_steps(n)
  current_hop = n
  steps = 0
  until current_hop == 1
    current_hop = current_hop.even? ? current_hop / 2 : current_hop * 3 + 1
    steps += 1
  end
  steps
end
