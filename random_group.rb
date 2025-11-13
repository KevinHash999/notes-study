=begin
[20,1,5,6,7,8]
k = 3


{
	"0..2" => 2,
	"3..5" => 1,
	"6..8" => 3
}


histrogram

def histrogram(arr, k)

	max_val = arr.max
	i = 0
	hash_map = {}
	
	max_current_range = k

	while(i < arr.size)
		if(i == max_current_range)
			hash_map["#{max_current_range - k}..#{i}"]

			max_current_range = max_current_range + k
		end

		i += 1	
	end
end


3 
6
8 


=end