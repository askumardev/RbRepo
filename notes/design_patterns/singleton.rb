# Singleton Pattern
# =================
#
# Singleton restricts a class to one shared instance and provides a standard
# way to retrieve it. Ruby's standard library implements this pattern with
# the Singleton mixin.
#
# Use it cautiously when one process truly needs a single shared instance.
# Global shared state can make code harder to test and can hide dependencies.
# A dependency passed explicitly to an object is often easier to reason about.
#
# require "singleton"
#
# class AppConfiguration
#   include Singleton
#
#   attr_accessor :environment
# end
#
# config = AppConfiguration.instance
# config.environment = "development"
# AppConfiguration.instance.environment # => "development"
#
# Singleton is one instance per Ruby process, not one instance across multiple
# processes or machines. Prefer ordinary objects unless the shared-instance
# requirement is real.
