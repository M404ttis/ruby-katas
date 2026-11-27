# Level 1.4 – case / when
# Run: rspec spec/level_1_fundamentals/04_case_spec.rb
#
# `case` compares with === : ranges match numbers inside them, classes match their
# instances, and several values can share one `when` ("y", "yes").

# 1. Letter grade for a score 0-100:
#    90+ "A", 80-89 "B", 70-79 "C", 60-69 "D", below 60 "F"
# @param score [Integer] 0-100
# @return [String] "A", "B", "C", "D" or "F"
def letter_grade(score)
  case score
  when 90..100 then 'A'
  when 80...90 then 'B'
  when 70...80 then 'C'
  when 60...70 then 'D'
  else 'F'
  end
end

# 2. Describe the kind of value (use `when Integer, Float` etc.):
#    Integer/Float => "number", String => "text", Symbol => "label",
#    Array => "list", Hash => "map", nil => "nothing", anything else => "unknown"
# @param value [Object, nil]
# @return [String] "number", "text", "label", "list", "map", "nothing" or "unknown"
def describe_type(value)
  case value
  when Integer, Float then 'number'
  when String then 'text'
  when Symbol then 'label'
  when Array then 'list'
  when Hash then 'map'
  when NilClass then 'nothing'
  else 'unknown'
  end
end

# 3. Parse a yes/no answer, case-insensitive:
#    "y"/"yes" => true, "n"/"no" => false, anything else => nil
# @param input [String]
# @return [Boolean, nil] nil when the answer is not recognised
def parse_answer(input)
  case input.downcase
  when 'y', 'yes' then true
  when 'n', 'no' then false
  end
end

# 4. Season by month number (1-12), northern hemisphere:
#    12,1,2 => :winter  3-5 => :spring  6-8 => :summer  9-11 => :autumn
#    anything else => raise ArgumentError
# @param month [Integer] 1-12
# @return [Symbol] :winter, :spring, :summer or :autumn
# @raise [ArgumentError] if month is outside 1-12
def season(month)
  case month
  when 12, 1, 2 then :winter
  when 3..5 then :spring
  when 6..8 then :summer
  when 9..11 then :autumn
  else raise ArgumentError, "month must be 1-12, got #{month.inspect}"
  end
end
