class Test
end

# instance_eval runs with Test as self, so hello becomes a class (singleton) method.
Test.instance_eval do
  def hello
    "class method"
  end
end

# class_eval runs in the class body context, so hello becomes an instance method.
Test.class_eval do
  def hello
    "instance method"
  end
end

puts Test.hello
puts Test.new.hello

# ruby rb/adv/meta_prog/ins_cls_eval.rb
