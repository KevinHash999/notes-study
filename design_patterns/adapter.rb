=begin

ADAPTER  ( 1 objects stands for another object )


When i have mismatch interfaces i create adapters to have a common 
way of comunnication to interact with.

wraps one object with another to transform the interface of the first object.


ACtiverecord is an adapter.

The AbstractAdapter class defines the interface to a database that is used 
throughout ActiveRecord.


An adapter is an adapter only if you are stuck with objects that have the wrong
interface


class LegacyLogger
  # Logs messages with a numeric severity
  # 1 = INFO, 2 = WARN, 3 = ERROR
  def legacy_log(severity, message)
    puts "[LEGACY] Severity(#{severity}): #{message}"
  end
end

module ModernLogger
  def info(message); end
  def warn(message); end
  def error(message); end
end

class LegacyLoggerAdapter
  include ModernLogger

  def initialize(legacy_logger)
    @legacy_logger = legacy_logger
  end

  def info(message)
    @legacy_logger.legacy_log(1, message)
  end

  def warn(message)
    @legacy_logger.legacy_log(2, message)
  end

  def error(message)
    @legacy_logger.legacy_log(3, message)
  end
end

adapter.info("System started") 
# => [LEGACY] Severity(1): System started

adapter.warn("Disk space low")
# => [LEGACY] Severity(2): Disk space low

adapter.error("System crash!")
=end