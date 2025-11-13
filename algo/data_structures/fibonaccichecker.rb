=begin

Have the function FibonacciChecker(num) return the string yes if the number given is part of the Fibonacci sequence. 

This sequence is defined by: Fn = Fn-1 + Fn-2, which means to find Fn you add the previous two numbers up. 

The first two numbers are 0 and 1, then comes 1, 2, 3, 5 etc. If num is not in the Fibonacci sequence, return the string no.
=end
require 'byebug'
def fibonacciChecker(num)


	fibo = [0,1]
		
	while fibo.last <= num
		byebug
		fibo << fibo[-1] + fibo[-2]
	end

	fibo.include?(num) ? 'yes' : 'no'
end


p fibonacciChecker(34)
p fibonacciChecker(54)

