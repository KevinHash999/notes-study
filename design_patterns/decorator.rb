=begin

Decorator.

Enhaces an object to do something extra.

Decorator Pattern dynamically adds features to an object by wrapping it in a class
that shares the a similar interface.


class SimpleCoffee
  def cost
    2.0
  end

  def description
    "Simple Coffee"
  end
end

class MilkDecorator
  def initialize(beverage)
    @beverage = beverage
  end

  def cost
    @beverage.cost + 0.5
  end

  def description
    @beverage.description + ", Milk"
  end
end

class SugarDecorator
  def initialize(beverage)
    @beverage = beverage
  end

  def cost
    @beverage.cost + 0.2
  end

  def description
    @beverage.description + ", Sugar"
  end
end

coffee = SimpleCoffee.new
puts coffee.cost         # => 2.0
puts coffee.description  # => "Simple Coffee"

coffee_with_milk = Milk.new(coffee)
puts coffee_with_milk.cost         # => 2.5
puts coffee_with_milk.description  # => "Simple Coffee, Milk"
=end