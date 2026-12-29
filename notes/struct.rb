# Struct in Ruby
# ===============
#
# Struct is a core Ruby class for creating small classes that hold a fixed set
# of named attributes. It generates an initializer and attribute readers and
# writers, so you do not have to write those methods by hand.
#
# Defining and using a Struct
# ---------------------------
#
# Point = Struct.new(:x, :y)
# point = Point.new(3, 4)
#
# point.x       # => 3
# point.y = 5
# point[:y]     # => 5
# point[0]      # => 3
# point.members # => [:x, :y]
# point.to_a    # => [3, 5]
# point.to_h    # => { x: 3, y: 5 }
#
# Assigning the generated Struct subclass to a constant (as in Point above) is
# the usual way to give it a convenient name. By default, attributes are
# positional, and omitted values are nil:
#
# Person = Struct.new(:name, :age)
# Person.new("Rae") # => #<struct Person name="Rae", age=nil>
#
# Keyword initialization
# ----------------------
#
# Pass keyword_init: true when you want callers to specify attributes by name.
# This helps avoid accidentally swapping positional values.
#
# Person = Struct.new(:name, :age, keyword_init: true)
# person = Person.new(age: 30, name: "Rae")
# person.name # => "Rae"
#
# Struct members are mutable by default. Readers and writers are generated for
# every member, and assigning to an unknown member raises an error.
#
# Adding behavior
# ---------------
#
# A block can add methods to the generated Struct subclass. This is useful for
# small helpers that operate on its attributes:
#
# Point = Struct.new(:x, :y) do
#   def distance_from_origin
#     Math.sqrt(x**2 + y**2)
#   end
# end
#
# Point.new(3, 4).distance_from_origin # => 5.0
#
# Struct provides useful value-oriented methods, including equality,
# deconstruction, and iteration over members:
#
# first = Point.new(3, 4)
# second = Point.new(3, 4)
# first == second # => true (same Struct class and equal member values)
# first.each      # yields 3, then 4
#
# Named Struct alternative
# ------------------------
#
# Struct.new("Address", :street, :city) creates the named class
# Struct::Address. Most code instead assigns an anonymous Struct subclass to
# its own constant, such as Address = Struct.new(:street, :city).
#
# When to use Struct
# ------------------
#
# Use Struct for a lightweight object with a small, fixed set of attributes.
# Use a regular class when the object needs substantial business logic,
# validation, or more control over how it is initialized and changed.
#
# Struct instances are mutable. On Ruby 3.2 and newer, Data.define can be used
# for similar lightweight value objects when immutable attributes are desired.