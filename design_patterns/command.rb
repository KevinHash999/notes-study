=begin
Command pattern
commands = are the actions for the pattern.

Encapsulates an actions as an objects.

Wrapper around some code that knows how to do one specific thing.

keeping a running list of things that your program needs to do


A command object simply knows how to do something, but is not particularly 
interested in the state of the thing that executed it.
Conversely, an observer is intensely interested in the state of the subject, 
the thing that called it.


Servers as a wrapper to call objects that contains specific actions.

class SlickButton
	attr_accessor :command
	def initialize(command)
		@command = command
	end

	def on_button_push
		@command.execute if @command
	end
end

class SaveCommand
	def execute
	end
end

save_button = SlickButton.new(SaveCommand.new)

as procs:

class SlickButton
	attr_accessor :command
	def initialize(&block)
		@command = block
	end

	def on_button_push
		@command.call if @command
	end
end

new_button = SlickButton.new do
 ## code
end

# Command Interface
module Job
  def perform
    raise NotImplementedError
  end
end

# Concrete Command to send email
class SendEmailJob
  include Job

  def initialize(to, subject, body)
    @to = to
    @subject = subject
    @body = body
  end

  def perform
    puts "Sending email to #{@to} with subject '#{@subject}'"
  end
end

class JobQueue
  def initialize
    @jobs = []
  end

  def enqueue(job)
    @jobs << job
  end

  def process_all
    @jobs.each(&:perform)
    @jobs.clear
  end
end

# Usage
queue = JobQueue.new
queue.enqueue(SendEmailJob.new("user@example.com", "Welcome!", "Hello!"))
queue.enqueue(SendEmailJob.new("admin@example.com", "Report", "Daily stats..."))

queue.process_all
# Output:
# Sending email to user@example.com with subject 'Welcome!'
# Sending email to admin@example.com with subject 'Report'


=end