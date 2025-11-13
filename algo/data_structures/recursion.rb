def recursion(arr)
	return [] if arr.size == 0

	new_arr = []

	new_arr << arr[0] if arr[0] % 2 === 0

	return new_arr + recursion(arr.slice!(1,arr.size))
end

p recursion([1,2,3,4,5])


