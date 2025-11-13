# Frequency Counter / Multiple Pointers - areThereDuplicates
# Implement a function called, areThereDuplicates which accepts a variable number of arguments, and checks whether there are any duplicates among the arguments passed in.  You can solve this using the frequency counter pattern OR the multiple pointers pattern.

# Examples:



def areThereDuplicates(*array)
	
	d = Hash.new(0)

	duplicate = false

	array.each do |n|
		d[n] += 1

		duplicate = true if d[n] > 1 
	end


	puts duplicate
	
end

areThereDuplicates(1, 2, 3) # false
areThereDuplicates(1, 2, 2) # true 
areThereDuplicates('a', 'b', 'c', 'a') # true 

