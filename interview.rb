require 'byebug'
# countries = {
#   maldovia: 4_0000_000,
#   china: 46_000_000,
#   panama: 190_000_000,
#   belice: 3_400_000,
#   nicaragua: "2_300_000",
#   guatemala: "ABDOEJ"
# }
# def sum(countries)
#   counter = 0
#   excluded_countries = 0

#   countries.each do |key, value|
#     if value.to_i > 0
#       counter += value.to_i
#     else
#       excluded_countries += 1
#     end
#   end

#   {
#     'total_pulation' => counter,
#     'excluded_countries' => excluded_countries
#   }
# end


# p sum(countries)

matrix = [
  [1,2,3],
  [5,0,1],
  [2,3,3]
]

def print_matrix(matrix)
  number_counts = Hash.new(0)

  matrix.each do |m|
    m.each do |v|
      number_counts[v] += 1
    end
  end
  number_counts.to_a
end

p print_matrix(matrix)