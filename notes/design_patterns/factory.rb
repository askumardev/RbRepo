# Factory Pattern
# ===============
#
# A factory centralizes object creation and returns an object that supports
# the behavior the caller needs. The caller does not need to know which
# concrete class to instantiate.
#
# Use it when creation depends on input or when callers should not depend on
# implementation classes. For a single, simple object, direct construction is
# often clearer.
#
# Example: choose a notification type without spreading class selection across
# the code that sends notifications.
#
# class EmailNotification
#   def deliver(message)
#     "Email: #{message}"
#   end
# end
#
# class SmsNotification
#   def deliver(message)
#     "SMS: #{message}"
#   end
# end
#
# class NotificationFactory
#   TYPES = {
#     email: EmailNotification,
#     sms: SmsNotification
#   }.freeze
#
#   def self.build(type)
#     notification_class = TYPES.fetch(type) do
#       raise ArgumentError, "Unsupported notification type: #{type}"
#     end
#
#     notification_class.new
#   end
# end
#
# notification = NotificationFactory.build(:email)
# notification.deliver("Your order has shipped")
#
# This example is often called a Simple Factory. GoF Factory Method and
# Abstract Factory are related patterns for more flexible creation workflows.
