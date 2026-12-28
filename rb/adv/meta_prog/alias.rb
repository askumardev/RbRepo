class Hello
  def greet
    "Hello.....!"
  end

  # Creates a second method name for the current implementation of :greet.
  alias_method :original_greet, :greet

  # Re-defining :greet does not change :original_greet.
  def greet
    original_greet + " Satish"
  end
end

puts Hello.new.greet  # Hello.....! Satish

# ruby rb/adv/meta_prog/alias.rb
