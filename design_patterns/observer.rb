=begin
Its a design pattern that help to notify objecst when a state has changed/

- Used in active record since this always want to keep updated when
records are created, updated, dekleted in the database.

example:

class Employee

	def initialize( name, title, salary )
		@name = name
		@title = title
		@salary = salary
		@observers = []
	end

	def salary=(new_salary)
		@salary = new_salary
		notify_observers
	end
	
	def notify_observers
		@observers.each do |observer|
		observer.update(self)
	end

	def add_observer(observer)
		@observers << observer
	end
	
	def delete_observer(observer)
		@observers.delete(observer)
	end
end


class TaxMan
	def update( employee )
		puts("Send #{employee.name} a new tax bill!")
	end
end

class Payroll
	def update( changed_employee )
		puts("Cut a new check for #{changed_employee.name}!")
		puts("His salary is now #{changed_employee.salary}!")
	end
end

fred = Employee.new('Fred', 'Crane Operator', 30000.0)
tax_man = TaxMan.new
payroll = Payroll.new
fred.add_observer(tax_man)
fred.add_observer(payroll)



with modules

module Subject
	def initialize
		@observers=[]
	end
	def add_observer(&observer)
		@observers << observer
	end
	def delete_observer(observer)
		@observers.delete(observer)
	end
	def notify_observers
		@observers.each do |observer|
		observer.call(self)
	end
end


class Employee
	include Subject
	attr_accessor :name, :title, :salary
	def initialize( name, title, salary )
		super()
		@name = name
		@title = title
		@salary = salary
	end
	def salary=(new_salary)
		@salary = new_salary
		notify_observers
	end
end

	fred = Employee.new('Fred', 'Crane Operator', 30000)
	fred.add_observer do |changed_employee|
		puts(“Cut a new check for #{changed_employee.name}!”)
		puts(“His salary is now #{changed_employee.salary}!”)
	end
=end