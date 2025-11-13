=begin

Builder pattern

Its needed when you need to build a complex object using other objects.


exapmle: 
Build a computer object. ( it has memoery, hard disk ( ssd / nrmalr hard ), memory type,
etc etc)

mailers in rails.


class Pizza
  attr_accessor :size, :cheese, :toppings

  def initialize
    @toppings = []
  end

  def describe
    puts "Pizza Size: #{@size}"
    puts "Cheese: #{@cheese}"
    puts "Toppings: #{@toppings.join(', ')}"
  end
end


class PizzaBuilder
  def initialize
    @pizza = Pizza.new
  end

  def set_size(size)
    @pizza.size = size
    self
  end

  def add_cheese(cheese)
    @pizza.cheese = cheese
    self
  end

  def add_topping(topping)
    @pizza.toppings << topping
    self
  end

  def build
    @pizza
  end
end

=end