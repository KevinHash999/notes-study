#parent / chield
# root = top node in the tree
# child = a node connected to another node when moving away from root
# parent = what is one level from a node 
# siblings = have the same parent ( are in the same level )
# leaf = a node with no children
# edge = connection between one node and another ( the arrow )

#binary search tree
# a tree of two a maximun of two nodes per level.
# items on the left are lower than the parent.
# items on the right are greater than the parent.


class Node
	def initialize(value)
		@value = value
		@left = nil
		@right = nil
	end
end