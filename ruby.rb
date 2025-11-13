=begin 

--- Difference && / and 
PREVALENCE
	a = true
	b = false
	c = false
	result1 = a or b and c   
	(a or (b and c))


--- 


HOW WILL YOU IMPLEMENT AN OBSERVER PATTERN?

Let’s review first what an observer pattern is all about.  

The observer pattern (sometimes known as publish/subscribe) is a software design pattern in which an object, called the subject, maintains a list of its dependents, 
called observers, and notifies them automatically of any state changes, usually by calling one of their methods. 
It is mainly used to implement distributed event handling systems.

#HERE
You might have used them in other programming languages as listener objects. 
You use them whenever a button is clicked on the screen and a method gets called automatically. 




=end

##Observer
require "observer" 
require "observer" 
class Ticker # Periodically fetch a stock price 
  include Observable 
  attr_accessor :price 
  def initialize(symbol, price)
    @symbol = symbol 
    @price = price 
  end
  def run
    lastPrice = nil 
    [1,2,3].each do |x|
      @price = @price+Random.rand(11) 
      # print "Current price: #{price}\n" 
      if @price != lastPrice 
        changed # notify observers 
        lastPrice = @price 
        puts "before #{@price}"
        notify_observers
        self.add_observer(self)
      end
    end
  end

  def update
    puts "hey #{price}"
    # print "--- #{time.to_s}: SMS Alert for price: #{price}\n"     
  end 
end

# class Warner
#   def initialize ticker
#    ticker.add_observer(self)  # all warners are observers     
#   end   
# end 

# class SMSAlert < Warner     
#   def update time, price       # callback for observer         
#     print "--- #{time.to_s}: SMS Alert for price: #{price}\n"     
#   end   
# end  

# class EmailAlert < Warner     
#   def update time, price       # callback for observer         
#     print "+++ #{time.to_s}: Email Alert Price changed to #{price}\n"    
#   end
# end


ticker = Ticker.new("MSFT", 307) 
# SMSAlert.new(ticker) 
# EmailAlert.new(ticker)
ticker.run 





