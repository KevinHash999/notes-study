=begin

- Template pattern

The idea of this pattern is to define a base skeleton of a structure that can
be redifined by its subclasses. This means that the steps that the skeleton has
can be overrired by the subclass.

When to use: When the secuence of steps are the same but part of the process
is different. The idea is to avoid using the same steps in multiple intefaces.

- Implements inheritance
example:

```
class MorningRoutine
  def perform
    wake_up
    have_breakfast
    go_to_work
  end

  def wake_up
    puts "Waking up at 7:00 AM."
  end

  # Abstract: each person may have a different breakfast.
  def have_breakfast
    raise NotImplementedError, "Subclasses must implement have_breakfast"
  end

  def go_to_work
    puts "Leaving for work at 8"
  end
end


# Concrete subclass with a specific breakfast routine.
class EngineerRoutine < MorningRoutine
  def have_breakfast
    puts "Having a quick coffee and toast."
  end
end

# Concrete subclass with a different breakfast routine.
class ManagerRoutine < MorningRoutine
  def have_breakfast
    puts "Having a full breakfast with eggs, bacon, and orange juice."
  end
end

# Usage:
puts "Engineer:"
EngineerRoutine.new.perform

puts "\Manager:"
ManagerRoutine.new.perform


=end