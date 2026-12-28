# ruby rb/adv/selftest.rb

class Dog
  def self.bark
    puts 'hello'
    puts self.class
    puts self
  end
end

Dog.bark
