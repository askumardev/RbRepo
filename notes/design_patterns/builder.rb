# Builder Pattern
# ===============
#
# A builder assembles a complex object step by step and separates construction
# from the final object's representation.
#
# Use it when an object has many optional parts or when construction has
# multiple meaningful steps. Avoid a builder for objects with only a few
# straightforward attributes.
#
# Report = Struct.new(:title, :sections)
#
# class ReportBuilder
#   def initialize(title)
#     @title = title
#     @sections = []
#   end
#
#   def add_section(heading, body)
#     @sections << { heading: heading, body: body }
#     self
#   end
#
#   def build
#     Report.new(@title, @sections.dup)
#   end
# end
#
# report = ReportBuilder.new("Monthly summary")
#   .add_section("Sales", "Sales increased.")
#   .add_section("Risks", "Delivery is delayed.")
#   .build
#
# Returning self from add_section allows method chaining. The builder keeps
# construction details out of the code that uses the completed report.
