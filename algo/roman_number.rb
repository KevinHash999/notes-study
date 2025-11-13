require 'byebug'
def convert_to_roman(input)
	roman_map = {
    1000 => "M", 
    900 => "CM", 
    500 => "D", 
    400 => "CD",
    100 => "C", 
    90 => "XC", 
    50 => "L", 
    40 => "XL",
    10 => "X", 
    9 => "IX", 
    5 => "V", 
    4 => "IV",
    1 => "I"
  }	

  roman_number = ''

  roman_map.each do |number, letter|
  	byebug
  end

  roman_number
end

convert_to_roman(1982)