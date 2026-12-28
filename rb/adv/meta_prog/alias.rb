class Hello
  def greet
    "Hello.....!"
  end

  alias_method :original_greet, :greet

  def greet
    original_greet + " Satish"
  end
end

puts Hello.new.greet  # => Hello Satish

# ruby rb/adv/meta_prog/alias.rb
