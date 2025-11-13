# x = Proc.new{|x,y| "sisas #{x} #{y}"} 

# puts x.call("1", "2")
# puts x["no", "si"]


# y = Proc.new do |x|
# 	"jeje #{x}"
# end

# p  y["sisas"]

# ###lambda

# xx = lambda { |x,y| "testing #{x} #{y}"}
# yy = -> (x,y) { "testing #{x} #{y}" }

# p xx.call("kevin", "rojas")
# p yy["je", "ji"]

#testing arguments
##PROC
# p x.call #does not return an error 
##lambda
# p xx.call #retuns an error when does not pass the argument 


##RETURNING
puts "RETURN TESTING"
#returns from the proc without executing other code
def testproc
	x = Proc.new { return my_proc = lambda {|x| puts("The value of x is #{x}")}my_proc = lambda {|x| puts("The value of x is #{x}")}}
	x.call

	p "testproc"
end

testproc
#returns just from the lamba and execute the other code
def testlamba
	x = lambda { return }
	x.call

	p "testlamba"
end

testlamba

##What is an eigenclass? SINGLETON CLASS only one instace of the class is created.

=begin
dup: Creates a shallow copy. Does not copy frozen status, taint status, or singleton methods.
clone: Creates a shallow copy. Preserves frozen status, taint status, and copies singleton methods.


OOP
#ENCAPSULATION == A way to mantain code inside its context, for example with private methods.


Private methos are not inherance.


=end