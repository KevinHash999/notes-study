require 'byebug'
def two_sum(nums, target)
  
  counter_hash = Hash.new

	nums.each_with_index do |num, index|
		total = target - num

		return [ counter_hash[num] , index] if counter_hash[num]
		
		counter_hash[total] = index
	end
end

# p two_sum([2,7,11,15], 9) # 0, 1
p two_sum([15, 11, 7 , 2], 9)
# p two_sum([3,2,4], 6) # 1, 2
# p two_sum([3,3], 6) # 0, 1
# p two_sum([3,2,3], 6) # 0,2
 
=begin
{
	index: 3
	index: 4
	index: 6
}


1) llenar hash map con los valors restantes y los index
2) tomar el index si lo encuntra y retornarlo, sino seguir

=== number --- total
=end