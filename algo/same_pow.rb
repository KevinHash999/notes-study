def same_pow(a,b)
	return false if a.size != b.size

	frecuency_counter_a = Hash.new(0)
	frecuency_counter_b = Hash.new(0)

	a.each do |number|
		frecuency_counter_a[number] += 1
	end

	b.each do |number|
		frecuency_counter_b[number] += 1
	end

	frecuency_counter_a.each do |key, value|
		if !frecuency_counter_b.key?(key ** 2)
			return false
		end
	end

	true
end

a = [1,2,3,2,5]
b = [9,1,4,4,25]
p same_pow(a,b)



a = []
b = []
p same_pow(a,b)

p same_pow([], [1])
p same_pow([-2, -1, 3], [1, 4, 9])
p same_pow([0, 0, 0], [0, 0])
p same_pow([0, 0, 0], [0, 0, 0])
# convertir el primer array A a pow
# iterar los valores.

#{1=>1, 2=>2, 3=>1, 5=>1}
#
#{9=>1, 1=>1, 4=>2, 25=>1}