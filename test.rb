require 'byebug'
def test(string)
	encoded = ''
	counter = 1
	(0..string.length).each do |index|
		if string[index + 1] === string[index]
			counter += 1
		else
			encoded << "#{counter}#{string[index]}"
			counter = 1
		end
	end
	puts encoded
end


# test('aaabbczzd')
test('aade')
## if next_string == current_string || last_string
#    counter += 1 
## else
##   string = #{counter}#{letter}
##   counter = 1
## end
##