# Strategy Pattern
# ================
#
# Strategy puts interchangeable algorithms behind a common interface. A
# context delegates work to the selected strategy instead of choosing an
# algorithm with a growing set of conditionals.
#
# Use it when the same task has multiple policies or algorithms that can vary
# independently from the code using them.
#
# class StandardShipping
#   def cost(weight)
#     weight * 1.0
#   end
# end
#
# class ExpressShipping
#   def cost(weight)
#     weight * 2.5
#   end
# end
#
# class ShippingQuote
#   def initialize(shipping_strategy)
#     @shipping_strategy = shipping_strategy
#   end
#
#   def cost_for(weight)
#     @shipping_strategy.cost(weight)
#   end
# end
#
# quote = ShippingQuote.new(ExpressShipping.new)
# quote.cost_for(4) # => 10.0
#
# Ruby objects that respond to the expected method can serve as strategies;
# they do not have to inherit from a shared base class.
