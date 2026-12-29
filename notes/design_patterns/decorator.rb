# Decorator Pattern
# =================
#
# A decorator wraps an object and adds behavior while keeping the same public
# interface. Decorators can be composed, so callers can combine optional
# behavior without creating a subclass for every combination.
#
# Use it when behavior should be added to selected objects at runtime.
#
# class Message
#   def render
#     "Hello"
#   end
# end
#
# class TimestampDecorator
#   def initialize(message)
#     @message = message
#   end
#
#   def render
#     "#{@message.render} (sent at #{Time.now})"
#   end
# end
#
# message = TimestampDecorator.new(Message.new)
# puts message.render
#
# The wrapper should preserve the interface expected by its callers. Ruby
# modules and method wrappers can also add behavior, but use them when their
# object-wide or class-wide effect is intentional.
