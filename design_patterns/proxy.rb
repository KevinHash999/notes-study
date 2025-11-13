=begin
proxy pattern ( 1 objects stands for another object by controlling access)

Subject in the proxy pattern is the object that is trying to be
hidden / protected.

Serves as a middleware to connect an object to a custom class
where we can protect the object to be read.

- Separation of concern ( One object to serapirty logic and another
to hanlde the bussiness logic )
- Delay creation of an object


Uses:
- Protect an object from unauthorized acces
- Delaying the creation of an expensive object until its needed.

- proxy simply forwards the request to the real object.

class AccountProtectionProxy
	def initialize(real_account, owner_name)
		@subject = real_account
		@owner_name = owner_name
	end
	def deposit(amount)
		check_access
		return @subject.deposit(amount)
	end
	def withdraw(amount)
		check_access
		return @subject.withdraw(amount)
	end
	def balance
		check_access
		return @subject.balance
	end
	def check_access
		if Etc.getlogin != @owner_name
		raise "Illegal access: #{Etc.getlogin} cannot access account."
	end
end

=end