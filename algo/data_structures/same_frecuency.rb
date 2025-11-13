# // requency Counter - sameFrequency
# // Write a function called sameFrequency. Given two positive integers, find out if the two numbers have the same frequency of digits.

# // Your solution MUST have the following complexities:

# // Time: O(N)

# // Sample Input:

def sameFrequency(s1, s2)
	return false if s1.to_s.chars.size != s2.to_s.chars.size

	d1 = {}

	s1.to_s.chars.each do |number|
		counter = d1[number] ? d1[number] + 1 : 1

		d1[number] = counter
	end
	
	s2.to_s.chars.each do |number|
		
		if d1[number] == nil || d1[number] == 0
			return false
			break
		end

		if d1[number] 
			d1[number] -= 1
		end
	end

	return true
end

puts sameFrequency(182,281) # true
puts sameFrequency(34,14) # false
puts sameFrequency(3589578, 5879385) # true
puts sameFrequency(22,222) # false
puts sameFrequency(111, 1111) #false
puts sameFrequency(112233, 332211) #true
puts sameFrequency(1221, 2212) #false