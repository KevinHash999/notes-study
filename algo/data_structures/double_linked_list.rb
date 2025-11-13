require 'byebug'
class Node
	attr_accessor :next, :prev
	def initialize(val)
		@val = val
		@next = nil
		@prev = nil
	end
end
# Perfect for insertion
# Perfect delete
# Worst at reindexing
class DoubleLinkedList
	def initialize
		@head = nil
		@tail = nil
		@length = 0
	end
	#add new node to the end
	# creates a new tail
	def push(val)
		new_node = Node.new(val)

		if @length == 0
			@head = new_node 
			@tail = new_node
		else
			@tail.next = new_node
			new_node.prev = @tail
			@tail = new_node
		end

		@length += 1
	end

	#removes one element at the end / tail
	def pop
		return nil if !@head

		removed_node = @tail

		if @length == 1
			@head = nil
			@tail = nil
		else
			@tail = @tail.prev
			@tail.next = nil

			@tail = removed_node 
		end

		@length -= 1

		return removed_node
	end

	#remove a node from the beginning
	def shift
		return nil if @length == 0

		if @length == 1
			@head = nil
			@tail = nil
		else
			@head = @head.next 
			@head.prev = nil
		end

		@length -=1 
	end

	#adding a node to the begining of the list
	def unshift(val)
		new_node = Node.new(val)

		if @head == 0
			@head = new_node
			@tail = new_node
		else
			@head.prev = new_node
			new_node.next = @head
			@head = new_node
		end

		@length += 1
	end

	#accesing a node by the position.
	# if the node is half than quater start from tail.
	# if not start from head.
	def get(index)
		return nil if index >= @length || index < 0  

		if(index < @length / 2)
			count = 0

			current = @head

			while(count != index)
				current = current.next
				count += 1
			end
		else
			count = @length - 1
			current = @tail

			while(count != index)
				current = current.prev
				count -= 1
			end
		end

		current
	end
	#replace value of index with a value
	def set(index, value)
		node = get(index)

		if(node)
			node.val = value
			return true
		else
			return false
		end
	end

	def insert(index, value)
		return false if index < 0 || index > @length
		if index === 0
			unshift(value)
			return true  
		end
		if index === @length
			push(value)

			return true 
		end
		new_node =  Node.new(value)
		prev = get(index - 1)
		temp = prev.next
		prev.next = new_node
		new_node.next = temp
		temp.prev = new_node

		@length += 1
		return true
	end

	#remove from a certain position
	def remove(index, value)
	end
end

doublelist = DoubleLinkedList.new
doublelist.push(1)
doublelist.push(2)
doublelist.push(3)

p doublelist.insert(2, 22)
p doublelist