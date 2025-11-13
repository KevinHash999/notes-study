require 'byebug'
def closedPaths(number)
    # Write your code here
    close_path_number = {
        '0': 1,
        '4': 1,
        '6': 1,
        '8': 2,
        '9': 1
    }

    number.to_s.chars.sum {|x|close_path_number[x] || 0}
    
 
end

p closedPaths(630)