# Observer Pattern
# ================
#
# Observer defines a one-to-many relationship: a subject notifies its
# subscribers when something happens. The subject does not need to know the
# subscribers' concrete classes.
#
# Use it for event notifications where several independent parts of an
# application may react to the same change.
#
# class PriceFeed
#   def initialize
#     @subscribers = []
#   end
#
#   def subscribe(&subscriber)
#     @subscribers << subscriber
#   end
#
#   def publish(price)
#     @subscribers.each { |subscriber| subscriber.call(price) }
#   end
# end
#
# feed = PriceFeed.new
# feed.subscribe { |price| puts "New price: #{price}" }
# feed.publish(12.50)
#
# In a real implementation, consider how subscribers unsubscribe and how
# exceptions from one subscriber affect notifications to the others.
# Ruby's standard library also provides Observable (require "observer").
