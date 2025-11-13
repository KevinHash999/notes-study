=begin
Singleton

- There are some things that are unique and this pattern ensures the uniqueness
of things in a software. example: configurations.

- Only want to have one instance and you need global access to it.

- you can use global varaibles as singletons but you cant delay the creation of it
with lazy initialization as listed in the example 43.
- You can have multiple global variables so the idea of having one obecjt of a class
breaks.

There are two characteristics that make a singleton a singleton: A singleton class
has exactly one instance, and access to that one instance is available globally.

class SimpleLogger
	attr_accessor :level
	ERROR = 1
	WARNING = 2
	INFO = 3

	@@instance = nil
	puts "Instance created: #{@@instance.inspect}" # Debug: Verify instance exists
  puts "@log after init: #{@@instance.instance_variable_get(:@log).inspect}" # Debug: Check @log

	def initialize
		@log = File.open("log.txt", "w")
		@level = WARNING
	end

	def error(msg)
		@log.puts(msg)
		@log.flush
	end

	def warning(msg)
		@log.puts(msg) if @level >= WARNING
		@log.flush
	end

	def info(msg)
		@log.puts(msg) if @level >= INFO
		@log.flush
	end

	def self.instance
		@@instance ||= SimpleLogger.new
    return @@instance
  end

  private_class_method :new
end

logger = SimpleLogger.instance

logger.level = SimpleLogger::INFO
logger.info("Info message.")

logger.error("This should work now.")

The ruby way


require 'singleton'
class SimpleLogger
	include Singleton
	attr_accessor :level
	ERROR = 1
	WARNING = 2
	INFO = 3
	def initialize
		@log = File.open("log.txt", "w")
		@level = WARNING
	end

	def error(msg)
		@log.puts(msg)
		@log.flush
	end

	def warning(msg)
		@log.puts(msg) if @level >= WARNING
		@log.flush
	end

	def info(msg)
		@log.puts(msg) if @level >= INFO
		@log.flush
	end
end
=end