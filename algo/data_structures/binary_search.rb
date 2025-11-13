# only works for sorted arrays
# returning index of number
def binary_search(arr, number)
	l = 0
	r = arr.size - 1 
	middle = (l + r) / 2

	while(arr[middle] != number)
		if number < arr[middle]
			r = middle - 1 
		else 
			l = middle + 1
		end

		middle = (l + r) / 2
	end
	return 'jeje'
	return middle
end

# p binary_search([2,5,6,9,13,15,28,30], 28)
p binary_search([2,5,6,9,13,15,28,30], 28)

# [2,5,6,9,13,15,28,30]
#  l     M           r

# [2,5,6,9,13,15,28,30]
#           L       r

# p binary_search([1,2,3,4,5],2) # 1
# p binary_search([1,2,3,4,5],3) # 2
# p binary_search([1,2,3,4,5],5) # 4
# p binary_search([1,2,3,4,5],6) # -1
# p binary_search([
#   5, 6, 10, 13, 14, 18, 30, 34, 35, 37, 
#   40, 44, 64, 79, 84, 86, 95, 96, 98, 99
# ], 10) // 2
# p binary_search([
#   5, 6, 10, 13, 14, 18, 30, 34, 35, 37, 
#   40, 44, 64, 79, 84, 86, 95, 96, 98, 99
# ], 95) // 16
# p binary_search([
#   5, 6, 10, 13, 14, 18, 30, 34, 35, 37, 
#   40, 44, 64, 79, 84, 86, 95, 96, 98, 99
# ], 100) // -1