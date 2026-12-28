# ruby rb/adv/meta_prog/ducktyping.rb

# Duck typing is a concept in programming languages like Ruby that relies on the
# principle that the suitability of an object is
# determined by the presence of certain methods and properties,
# rather than the object's class itself.

class Car
  def drive
    p "Driving Car..."
  end
end

class MotorCycle
  def drive
    p "Driving MotorCycle..."
  end
end

def test_drive(item)
  # No class check is needed; any object that responds to drive can be used.
  item.drive
end

test_drive(Car.new) #=> "Driving Car..."
test_drive(MotorCycle.new)  # "Driving MotorCycle..."


class DTest
  def test(a, b)
    # << appends to both strings and arrays, so either receiver can be used.
    a << b
  end
end

d = DTest.new
# p d.methods
# p d.methods.sort

str = "sample "
p d.test(str,"test")
p d.test(str,1)

arr = [1, 2, 3, 4]
p d.test(arr, 5)
p d.test(arr, str)

# The << operator in Ruby is polymorphic: it works with strings and arrays, demonstrating duck typing.
# The method test works as long as the first argument responds to the << method, regardless of its specific class.
