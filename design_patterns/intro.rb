=begin

Rules:
1) Program to an Interface, Not an Implementation: This means that program something 
that reduces coupling in my application. Meaning instead of having multiple classes that 
represent a type of car i can have a single class that does the job based on the received
object:
vh = get_vehicle
vh.drive!

instead: Car.new.drive!


2) Composition over inheritance
 - Avoid saying object is kind to object HAS.
 - Create objects to combine with other objects.
 - The idea is to loose coupling ( avoid dependency between classes) and create 
 clases/objects to add modularity in the application. This classes can introduce encapsulation
 to the app.

class Animal
  def initialize(sound_behavior)
    @sound_behavior = sound_behavior
  end

  def speak
    @sound_behavior.speak
  end
end

class Barking
  def speak
    puts "Bark!"
  end
end

class Meowing
  def speak
    puts "Meow!"
  end
end

dog = Animal.new(Barking.new)
dog.speak  # Output: "Bark!"

cat = Animal.new(Meowing.new)
cat.speak 



3) 
=end