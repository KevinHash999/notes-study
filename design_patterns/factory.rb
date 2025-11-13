=begin

factory
A factory is an object or method responsible for creating other objects

consist into having a parent class that contiants the structure of the object i want to 
build and subclass of the sepcific object i want to create.

creators (  base class that contain factory methods)
class Pond
	def initialize(number_animals)
		@animals = []
		number_animals.times do |i|
			animal = new_animal("Animal#{i}")
			@animals << animal
		end
	end

	def simulate_one_day
		@animals.each {|animal| animal.speak}
		@animals.each {|animal| animal.eat}
		@animals.each {|animal| animal.sleep}
	end
end

products ( objects that are being created)
class DuckPond < Pond
	def new_animal(name)
		Duck.new(name)
	end
end
class FrogPond < Pond
	def new_animal(name)
		Frog.new(name)
	end
end

DuckPond.new(2).simulate_one_day


example:


# shape_factory.rb

# 1. Common Interface
module Shape
  def draw
    raise NotImplementedError
  end
end

# 2. Concrete Implementations
class Circle
  include Shape

  def draw
    puts "Drawing a circle"
  end
end

class Rectangle
  include Shape

  def draw
    puts "Drawing a rectangle"
  end
end

# 3. Factory Class
class ShapeFactory
  def self.create_shape(type)
    case type
    when :circle
      Circle.new
    when :rectangle
      Rectangle.new
    else
      raise "Unknown shape type: #{type}"
    end
  end
end


shape = ShapeFactory.create_shape(:circle)
shape.draw

another_shape = ShapeFactory.create_shape(:rectangle)
another_shape.draw

=end