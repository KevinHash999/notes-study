require 'byebug'
def test(plain_text)
	encoded_text = ''
  count = 1

	(0...plain_text.length).each do |i|
    if i == plain_text.length - 1 || plain_text[i] != plain_text[i + 1]
      encoded_text << "#{count}#{plain_text[i]}"
      count = 1
    else
      count += 1
    end
  end

	encoded_text
end


string = "aabbcca"

puts test(string)