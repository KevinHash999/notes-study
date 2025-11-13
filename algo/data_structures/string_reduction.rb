require 'byebug'

def string_reduction(str)
	valid_chars = [ "a", "b", "c"]
	chars = str.chars
	i = 0

	while i < chars.size - 1
		if chars[i] != chars[i + 1]
			current_reduction = valid_chars - [chars[i], chars[i + 1]]
			chars.delete_at(i + 1)
			chars[i] = current_reduction[0]
			i = 0
		else
			i += 1
		end
	end

	chars.size

end

=begin
['a','a','b','b','c','a','a','a']

i = 4


=end


puts string_reduction("abcabc") # => 2
# puts string_reduction("cab")    # => 2
# puts string_reduction("bcab")   # => 1
# p string_reduction('bcab') # 1
# p string_reduction('ccccc') # 5
# p string_reduction("acbbabbaca") # 2

puts string_reduction('acbacaacbbbacabcbcbaaccaacbcbabccaaacbcacbabccbacabcabcaacbaaa')
=begin
acbbabbaca

bbbabbaca

bbcbbaca

bbabaca

bcbaca

abaca

caca

bca

aa


=end
=begin

	abcabc

	ccabc

	cbbc

	abc

	cc
=end

=begin


ab = c

bc = a

ca = b


abcabc

ccabc

cbbc

abc

cc => 2





=end