=begin
Strategy pattern
This the opposite of template pattern in the way of how the implementation
is being made since template pattern uses inheritance and here we use dependecy
injection, meaning, we use objects/classes where the variation of the code
exits. 

We define set of objects (strategies) which solve the same problem in 
different ways.


Class implementation:

class StandardShipping
  def calculate_cost(weight)
    weight * 1.0
  end
end

class ExpressShipping
  def calculate_cost(weight)
    weight * 2.0
  end
end

class Order
  attr_accessor :weight, :shipping_strategy

  def initialize(weight, shipping_strategy)
    @weight = weight
    @shipping_strategy = shipping_strategy
  end

  def shipping_cost
    shipping_strategy.calculate_cost(weight)
  end
end

order = Order.new(10, StandardShipping.new)
puts order.shipping_cost  # => 10.0

order.shipping_strategy = ExpressShipping.new
puts order.shipping_cost  # => 20.0


--- proc implementation ----

class Order
  attr_accessor :weight, :shipping_strategy

  def initialize(weight, shipping_strategy)
    @weight = weight
    @shipping_strategy = shipping_strategy
  end

  def shipping_cost
    shipping_strategy.call(weight)
  end
end

standard_shipping = Proc.new { |weight| weight * 1.0 }
express_shipping  = Proc.new { |weight| weight * 2.0 }

order = Order.new(10, standard_shipping)
puts order.shipping_cost  # => 10.0

order.shipping_strategy = express_shipping
puts order.shipping_cost  # => 20.0


=end