require "byebug"
def merge_alternately(word1, word2)
  start_point = word1.size > word2.size ? word1 : word2
  new_word = ''

  start_point.chars.each_with_index do |letter, index|
    new_word << word1[index] if word1[index]
    new_word << word2[index] if word2[index]
  end

  new_word
end

p merge_alternately("ab", "pqrs")