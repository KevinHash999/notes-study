require 'byebug'
def closestColor(pixels)
    # Write your code here
    colors = { 
        "Black" => [0,0,0],
        "White" => [255,255,255],
        "Red" =>   [255,0,0],
        "Green" => [0,255,0],
        "Blue" =>  [0,0,255],
    }
    
    #converting 10 bit to 2 bit
   
    colors_found = []
    pixels.each do |pixel|
        rbg_pixels_array = [pixel[0..7],pixel[8..15],pixel[16..23]].map {|ten_bit| ten_bit.to_i(2)}
        closest_distance = nil
        color_found = nil

        colors.each do |name, val|
            euclidean_distance = Math.sqrt(
                (val[0] - rbg_pixels_array[0])**2 +
                (val[1] - rbg_pixels_array[1])**2 +
                (val[2] - rbg_pixels_array[2])**2
            )
            
            if closest_distance.nil? || euclidean_distance < closest_distance
                closest_distance = euclidean_distance
                color_found = name
            elsif euclidean_distance == closest_distance 
                color_found = "Ambiguous"
            end
        end
        colors_found << color_found
    end
    colors_found
end
p closestColor(['101111010110011011100100', '110000010101011111101111', '100110101100111111101101', '010111011010010110000011', '000000001111111111111111'])


