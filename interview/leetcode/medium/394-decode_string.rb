# ruby interview/leetcode/medium/394-decode_string.rb

# # ruby interview/leetcode/medium/394-decode_string.rb

def decode_string(s)
  stack = []
  current_string = ""
  current_number = 0

  # Process the encoded string one character at a time.
  s.each_char do |char|
    # Build multi-digit numbers one digit at a time.
    if char.match?(/[0-9]/)
      current_number = current_number * 10 + char.to_i

    # Opening brackets save the outer text and repeat count before decoding
    # the nested text that follows.
    elsif char == '['
      stack << [current_string, current_number]

      current_string = ""
      current_number = 0

    # Closing brackets restore the outer text and repeat the decoded section.
    elsif char == ']'
      previous_string, repeat_count = stack.pop

      current_string = previous_string +
                       (current_string * repeat_count)

    # Ordinary characters belong to the current decoded section.
    else
      current_string += char
    end
  end

  current_string
end

puts decode_string("3[a]2[bc]")
puts decode_string("3[a2[c]]")
puts decode_string("2[abc]3[cd]ef")
