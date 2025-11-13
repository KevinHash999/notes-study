require 'byebug'
def last_unique_integer(array)
	array.reverse.uniq
end

p last_unique_integer([1, 2, 1, 2])  # Output: nil
p last_unique_integer([1, 2, 0, 1, 2])  # Output: 0
p last_unique_integer([2, 1, 0, 2, 1])  # Output: 0
p last_unique_integer([2, 1, 5, 2, 3, 2, 1])  # Output: 5

# p last_unique_integer([1, 2, 0, 1, 2])  # Output: 0


# hash = {
# 	1: 2,
# 	2: 2,
# 	0: 1
# }


# hash = {
# 	1: 2,
# 	2: 2,
# 	0: 1
# }