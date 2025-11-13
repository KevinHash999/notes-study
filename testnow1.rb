def validate?(username)
  return false if username.length < 4
  return false unless ('A'..'Z').include?(username[0].upcase)
  return false if username[-1] == "_"
  
  valid_chars = ('A'..'Z').to_a + ('a'..'z').to_a + ('0'..'9').to_a + ['_']
  
  username.each_char do |char|
    return false unless valid_chars.include?(char)
  end
  
  true
end

puts validate?('Mike_Standish') #Valid username
puts validate?('Mike Standish') #Invalid username