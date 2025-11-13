def unique(st)
	string_hash = Hash.new(0)
	max = 0
	max_letter = nil

	(0..st.length).each do |x|
		string_hash[x] += 1

		if string_hash[x] < 2
			max_letter = st[x]
		else
			max_letter = nil
		end
	end
	p max_letter
end

unique('aab')