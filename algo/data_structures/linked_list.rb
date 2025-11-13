require 'byebug'
class Node
	attr_accessor :next
	def initialize(val)
		@val = val
		@next = nil
	end
end
# Perfect for insertion
# Perfect delete
# Worst at reindexing
class LinkedList
	def initialize
		@head = nil
		@tail = nil
		@length = 0
	end

	#pushing a new value to tail of linked list
	def push(val)
		new_node = Node.new(val)

		if(!@head)
			@head = new_node
			@tail = @head
		else
			@tail.next = new_node
			@tail = new_node
		end

		@length += 1
		
		self
	end
	# set tail as length - 1 element
	# removes the last element
	# returns the element removed
	def pop
		return nil if !@head

		current = @head
		new_tail = nil

		while(current.next)
			new_tail = current
			current = current.next
		end

		@tail = new_tail
		@tail.next = nil if @tail
		@length -= 1

		if(@length == 0)
			@head, @tail = nil
		end

		return current
	end

	#remove from the beginning of the list
	# delete the head
	# move the head to the next
	def shift
		return nil if !@head
		current_head = @head
		new_head = @head.next
		
		@head = new_head
		@length -= 1
		@tail = nil if(@length == 0)


		return current_head
	end

	#adding a node to the beggining of the list
	def unshift(val)
		new_node = Node.new(val) 
		if !@head
			@head = new_node
			@tail = new_node
		else
			current_head = @head
			@head = new_node
			@head.next = current_head
		end
		@length += 1
	end

	# given a value return the node in that position.
	def get(index)
		return nil if !@head
		return nil if index > @length || index < 0
		return @head if index == 0

		current_node = @head
		counter = 0

		while(counter < index )
			current_node = current_node.next
			counter += 1
		end

		return current_node
	end
	#Changes teh value of a given node.
	def set(value, index)
		found_node = get(index)

		if found_node
			found_node.val = value
			return true
		end

		false
	end
	# inserts a new node to a given position
	def insert(value, index)
		return false if index < 0 || index > @length
		if index === @length
			push(value)
			return true
		end
		if index === 0
			unshift(value) 
			return true
		end

		prev = get(index - 1)
		new_node = Node.new(value)
		new_node.next = prev.next

		prev.next = new_node


		@length += 1

		return true
	end

	#remove given value from index
	def remove(index)
		return false if index < 0 || index > @length

		if index === 0
			shift
			return true
		end

		if index === @length - 1
			pop
			return true
		end

		prev = get(index - 1)
		removed = prev.next

		prev.next = removed.next

		

		return removed
	end

	def reverse
		current = @head
		prev = nil

		while current
			nxt = current.next
			current.next = prev
			prev = current
			current = nxt
		end

		# @head = @tail
		# @tail = prev

		# sf = @head

		@tail = @head
		@head = prev
	end
end
# 1 -> 2 -> 3 -> 4
# 1 <- 2 <- 3 <- 4
# prev = nil
# curren = head


list = LinkedList.new
list.push("1")
list.push("2")
list.push("3")
list.reverse
p list
# list.pop
# list.unshift("10")
# list.unshift("11")

# p list.get(4)
# p list.shift
# p list.shift
# p list.shift
# p list.unshift(1)

# p list.insert(10, 1)
# p list.insert(100, 0)
# p list.insert(1000, 5)
# p list.insert(10000, -1)
# p list.insert(10000, 8)
