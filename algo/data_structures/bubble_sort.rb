
=begin
takes the high value to the top/last index of array
by comparing j with j+1 and swaping if its greater
the comparation window needs to be decresing like this:
k = window
1: [4,2,3,1] = 2,3,1,4 = k 4 
2: [2,3,1,4] = 2,1,3 = k 3
3: [2,1,3,4] = 1,2 = k 2
4: [1,2,3,4] = 1 = k 1
 
example:
[5,3,4,1,2]
 
[3,4,1,2,5] 1 loop
[3,1,2,4,5] 2 loop 
[1,2,3,4,5] 3 loop
=end

# when its nearly sorted, use it.

def bubble_sort(arr)
	length = arr.size
	i = arr.size
  while(i > 0)
  	j = 0
    # if there is no swaps that means thaat the array is sorted
    # then stop looping.
    # best scenario o(n)
    # worst o(n2)
    no_swap = true

  	while(j < i - 1)
  		if arr[j] > arr[j + 1]
  			temp = arr[j + 1]
  			arr[j + 1] = arr[j]
  			arr[j] = temp
        no_swap = false
  		end
  		j += 1
  	end
    # p "#{i}"
  	i -= 1
    break if no_swap 
  end

  return arr
end
# p bubble_sort([37,45,29,8])
# p bubble_sort([8,2,1,3,4,5,6,7])
p bubble_sort([1,2,3,4,5,6,8,7,9])