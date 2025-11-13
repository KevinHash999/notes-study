#First in first out
#FIFO
#BIG O 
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
class Queue
	def initialize
		@first = nil
		@last = nil
		@size = 0
	end

	#add do the end
	def enqueue(val)
		new_node = Node.new(val)

		if @size == 0
			@first = new_node
			@last = new_node
		else
			@last.next = new_node
			@last = new_node
		end

		@size += 1
	end

	#remove from the start/first/head
	def dequeue
		return nil if size == 0
		temp = @first
		if @size == 1
			@first = nil
			@last = nil
		else
			@first = @first.next
		end

		@size -= 1

		return temp.value
	end
end