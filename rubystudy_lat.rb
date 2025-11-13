=begin

splat(*) = meaning all parameters are handled by the method as an array, making the params flexible in cases where i need form 1-x amount of parameters. 
This also works for when its nil.  def a(*params) a(a:1, b:2) - converts to an array

splat(**) = for key arguments parameters ( hash ) def a(**params) a(a:1, b:2)


- WHY IS RUBY FLEXIBLE
1) Dynamic typing since variable type is determined as compile time, meaning we dont have to specific a variable type.
2) duck typing: if an object is behaving like somehting we treat it like it, meaning we treat object by what they can do than from the class they come from. 
3) Open classes: Ruby allows to reopen classes and add custom method to it.
4) Blocks, procs, lambdas: 
 	blocks: Anonymous functions that can be passed to methods. 
5) metaprograming: ability to write programs that have the ability to create methods, classes and module at run time.
 

- What is kernel: Is included in object class in ruby which is the parent class of all ruby classes. This provides methods such as print, puts, object convertion,
raise ( to handle exceptions), lamba (blocks).


- Is ruby strong type? Is strong type because it will raise an error if you try to call a method not asocciated to the object class. NoMethodError, TypeError
"Hello" + 5 typeerror
[1, 2, 3].split(",")
undefined method `split' for [1, 2, 3]:Array (NoMethodError)

- 
== – Checks if the value of two operands are equal (often overridden to provide a class-specific definition of equality).
=== – when clause of a case statement
eql? – Checks if the value and type of two operands are the same 
equal? – Compares the identity of two objects; i.e., returns true iff both operands have the same object id


- what is coerce? 
	ability to change object type (ex string to float)

- how does class variable get inhirated?
THey get shared among classes but if you change the value it changes in all classes.


- DSL
the point of dsl is to create custom friendly language/ inteface to build reusable code using metaprograming and also make it code readable, example rspec tests.

- How to call a method
.dot / method(:) / send(:)


-metaclass
its a hidden class to hold methods from a singleton object.

-alias
Ability to rename method or variable.

-Block , Proc , Lambda
blocks: Are junk of code encapsulated into do end or brackets.
Proc: Objects that contains a block or code and are flexible.
Lamba: Same as procs by are less flexible since they throw error when params dont match.

Returns:
	Proc: Returns from the proc meaning of there is more code after that it wont be executed.
	Lambda: Returns from the last return in the method it just dont execute what is inside the lambda.
Block: For simple, one-off tasks (e.g., iterators).
Proc: For reusable code chunks with flexible argument handling.
Lambda: For stricter, method-like behavior.



=end