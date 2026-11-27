# Level 1.7 – Classes: initialize, instance variables, attr_*, class methods, errors
# Run: rspec spec/level_1_fundamentals/07_classes_spec.rb

# Person
#   Person.new("Ada", 36)
#   #name, #age          – readers (attr_reader)
#   #adult?              – true if age >= 18
#   #birthday!           – increases age by 1 and returns the new age
#   #to_s                – "Ada (36)"
#   Person.species       – class method returning "Homo sapiens"
#   Person.count         – how many Persons have been created so far (class-level state)
class Person
  attr_reader :name, :age

  # NOTE: @@instances_created is ONE variable shared by Person and ALL its subclasses.
  # That is fine here, because nothing inherits from Person yet. Once a
  # `class Student < Person` exists, Student.new increments this same counter, and
  # Student.count returns the total for Persons and Students together.
  # RuboCop flags it for this reason (Style/ClassVars). When inheritance comes,
  # use a class-level instance variable (@count) with an `inherited` hook instead,
  # so each class counts separately. The commented ALTERNATIVE lines below show that
  # version, each one right where it would replace the class-variable code.
  @@instances_created = 0

  # ALTERNATIVE 1: the counter lives on the CLASS object Person (not on a single
  # person). A plain `@x` in the class body belongs to the class itself.
  # @count = 0
  #
  # class << self
  #   # ALTERNATIVE 2: creates Person.count (read) and Person.count = n (write).
  #   attr_accessor :count
  #
  #   # ALTERNATIVE 3: class-level instance variables are NOT inherited, so a subclass
  #   # would start with @count == nil, and `nil + 1` would crash. Ruby calls
  #   # `inherited` automatically on `class Student < Person`; we give it its own 0.
  #   def inherited(subclass)
  #     super
  #     subclass.count = 0
  #   end
  # end

  def initialize(name, age)
    @@instances_created += 1
    # ALTERNATIVE 4 (replaces the line above): self.class is Person, or Student when
    # a Student is created, so each class increments its own counter.
    # self.class.count += 1
    @name = name
    @age = age
  end

  def adult?
    age >= 18
  end

  def birthday!
    @age += 1
    @age
  end

  def to_s
    "#{name} (#{age})"
  end

  def self.species
    'Homo sapiens'
  end

  # ALTERNATIVE 5: delete this whole method, since `attr_accessor :count` in
  # ALTERNATIVE 2 already provides Person.count.
  def self.count
    @@instances_created
  end
end

# BankAccount
#   BankAccount.new("Ada")          balance starts at 0
#   BankAccount.new("Ada", 100)     ...or at a given amount
#   #owner, #balance                readers
#   #deposit(amount)                adds to the balance and returns the new balance;
#                                   raises ArgumentError unless amount is positive
#   #withdraw(amount)               subtracts and returns the new balance;
#                                   raises InsufficientFundsError if balance is too low
class InsufficientFundsError < StandardError; end

class BankAccount
  attr_reader :owner, :balance

  def initialize(owner, balance = 0)
    @owner = owner
    @balance = balance
  end

  def deposit(amount)
    raise ArgumentError, 'only positive amounts, man' unless amount.positive?

    @balance += amount
  end

  def withdraw(amount)
    raise InsufficientFundsError, 'too poor to withdraw that amount' if amount > @balance

    @balance -= amount
  end
end
