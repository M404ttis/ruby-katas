# Level 1.6 – String interpolation, format, heredocs
# Run: rspec spec/level_1_fundamentals/06_string_interpolation_spec.rb
#
# "double quotes" interpolate #{expressions}, 'single quotes' do not.

# 1. introduce("Ada", 36) => "Hi, I'm Ada and I'm 36 years old."
# @param name [String]
# @param age [Integer]
# @return [String]
def introduce(name, age)
  "Hi, I'm #{name} and I'm #{age} years old."
end

# 2. Price tag from cents with two decimals (hint: format("%.2f", ...)):
#    price_tag("Coffee", 350) => "Coffee: $3.50"      price_tag("Gum", 5) => "Gum: $0.05"
# @param item [String]
# @param cents [Integer]
# @return [String]
def price_tag(item, cents)
  "#{item}: $#{format('%.2f', cents / 100.0)}"
end

# 3. Zero-padded id (hint: format("%04d", ...) or rjust): padded_id(42) => "ID-0042"
# @param number [Integer]
# @return [String]
def padded_id(number)
  "ID-#{format('%04d', number)}"
end

# 4. Summary with correct pluralisation:
#    ["apple", "pear", "fig"] => "3 items: apple, pear, fig"
#    ["apple"]                => "1 item: apple"
#    []                       => "no items"
# @param items [Array<String>]
# @return [String]
def list_summary(items)
  return 'no items' if items.empty?

  label = items.size == 1 ? 'item' : 'items'

  "#{items.size} #{label}: #{items.join(', ')}"
end

# 5. Return exactly the text   Hello, #{name}   – WITHOUT interpolating it.
#    (The characters #, {, n, a, m, e, } literally appear in the result.)
# @return [String]
def raw_template
  "Hello, \#{name}"
end

# 6. Use a squiggly heredoc (<<~TEXT) to build this two-line card:
#    "Name: Ada\nRole: Developer\n"
# @param name [String]
# @param role [String]
# @return [String]
def card(name, role)
  <<~TEXT
    Name: #{name}
    Role: #{role}
  TEXT
end
