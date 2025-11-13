=begin
-- Ways to invoke a method

We are looking for the dot operator (or period operator), the Object#send method, or method(:foo).call

object = Object.new
puts object.object_id
 #=> 282660

puts object.send(:object_id)
 #=> 282660

puts object.method(:object_id).call # (Kudos to Ezra)
 #=> 282660



 ### explain a ||= b

if a.nil? || a == false
  a = b
end
