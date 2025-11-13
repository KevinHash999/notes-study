# find the minimun value every iteration and put it in the start off the array.
# worst complexity: o(n2)
# better than bubble sort

def selection_sort(arr)
	i = 0
	length = arr.size

	while(i < length)
		j = i + 1
		current_min_val = i

		while(j < length)
			current_min_val = j if arr[j] < arr[i]
			j += 1
		end

		if(i != current_min_val)
			temp = arr[i]
			arr[i] = arr[current_min_val]
			arr[current_min_val] = temp
		end

		i += 1
	end

	return arr
end

arr = [3,2,5,1]

p selection_sort(arr)
# p selection_sort([34,22,10,19,17])