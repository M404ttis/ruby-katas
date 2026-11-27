# Level 1.2 – Symbols
# Run: rspec spec/level_1_fundamentals/02_symbols_spec.rb
#
# A Symbol (:open) is an immutable, unique name. Every :open in your program is the
# very same object, whereas every "open" string literal is a new object.

# 1. Turn a String into a Symbol: "active" => :active
# @param string [String]
# @return [Symbol]
def to_status(string)
  string.to_sym
end

# 2. Turn a snake_case Symbol into a readable String: :in_progress => "In progress"
# @param symbol [Symbol]
# @return [String]
def humanize(symbol)
  symbol.to_s.tr_s('_', ' ').capitalize
end

# 3. Convert String keys to Symbol keys: { "a" => 1 } => { a: 1 }
# @param hash [Hash{String => Object}]
# @return [Hash{Symbol => Object}]
def symbolize_keys(hash)
  hash.transform_keys(&:to_sym)
end

# 4. True only if a and b are the very same object in memory (hint: equal?).
#    :a and :a are. "a" and "a" (two separate strings) are not.
# @param a [Object]
# @param b [Object]
# @return [Boolean]
def same_object?(a, b)
  a.equal?(b)
end

# 5. Count how often each status occurs: [:open, :done, :open] => { open: 2, done: 1 }
# @param statuses [Array<Symbol>]
# @return [Hash{Symbol => Integer}]
def tally_statuses(statuses)
  # NOTE: version 1
  # hash = {}
  # statuses.each { |s| hash[s] = hash.include?(s) ? (hash[s] += 1) : (hash[s] = 1) }
  # hash
  #
  # NOTE: version 2
  # hash = hash(0)
  # statuses.tally
  # hash
  #
  statuses.each_with_object(Hash.new(0)) { |status, hash| hash[status] += 1 }
end

# 6. Keep only the Symbols of a mixed array: [1, :a, "b", :c] => [:a, :c]
# @param array [Array<Object>]
# @return [Array<Symbol>]
def symbols_only(array)
  # array.filter { |e| e.is_a?(Symbol) }
  # array.filter { |e| e.instance_of?(Symbol) }
  array.grep(Symbol)
end
