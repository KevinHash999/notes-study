require 'byebug'

def group_anagrams(strs)
  anagram_hash = Hash.new

  strs.each do |str|
    current_count = 0
 
    str.chars.each do |char|
      current_count += char.ord
    end
    if anagram_hash[current_count]
      anagram_hash[current_count] << str
    else
      anagram_hash[current_count] = [str]
    end
  end
  byebug
  anagram_hash.values
end


group_anagrams(["duh","ill"])

