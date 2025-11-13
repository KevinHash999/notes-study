#LIFO
#Last In First Out
# INSERTION O(1)
# REMOVAL O(1)
# SEARCHING O(N)
# ACCESS O(N)
class Node
	def initialize(value)
		@value = value
		@next = nil
	end
end
#insertion O(1)
#removal O(1)
#because we are removing from the beggining
# LIFO ( last in , first out )
class Stack
	attr_reader :first, :last, :size
	def initialize
		@first = nil
		@last = nil
		@size = 0
	end

	def pop
	end

	def push(val)
		new_now = Node.new(val)
		if(size == 0)
			@first = new_node
			@last = new_node
		else
			temp = @first

			@first = new_node
			@first.next = temp
		end

		@size += 1
	end

	def pop
		return nil if @first.nil?
		temp = @first

		if(@size == 1)
			@first = nil
			@last = nil
		else
			@first = @first.next
		end

		@size -= 1

		return temp.value
	end
end


# stack as array
class StackArray
	def initialize
		@stack = []
	end

	def push(value)
		@stack.push(value)
	end

	def pop
		return nil if @stack.empty? 
		@stack.pop
	end
end