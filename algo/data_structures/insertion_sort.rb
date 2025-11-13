# end
# we create an sorted array with position 1 
# and then we compare until the array gets sorted.
require 'byebug'
def insertion_sort(arr)
	i = 1

	while(i < arr.length) do
		current_val = arr[i]
		j = i - 1 

		while( j >= 0 && arr[j] > current_val) do
			arr[j + 1] = arr[j]
			j -= 1

		end

		# after iterion j will be 0
		# meaning it will be the current value of i - 1

		arr[j + 1] = current_val
		
		i += 1
	end

	arr
end

# p insertion_sort([1,2,76,9,4])
p insertion_sort([4,3,2,1])
# p insertion_sort([1,2,3,4,5])
 								

=begin

[2, 3, 4, 1]
i = 3
j = 2


arr[j + 1] = arr[j]

2,3,4,4

--------------
j = 1

2,




[2, 2, 3, 4]
[1, 2, 3, 4]
[1, 2, 3, 4]




=end