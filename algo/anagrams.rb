require 'byebug'

def is_anagram(s, t)
  return false if s.size != t.size

  hash_map_t = Hash.new

  t.chars.each do |l| 
  	hash_map_t[l] =  hash_map_t[l] ? hash_map_t[l] + 1 : 1
  end

  is_present = true

  s.chars.map do |l|
  	if hash_map_t[l].nil? || hash_map_t[l] == 0
    	is_present = false
    	break
  	end
    hash_map_t[l] -= 1
  end


  return is_present
end

p is_anagram("aacc", "ccac")