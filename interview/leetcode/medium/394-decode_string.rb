# # ruby interview/leetcode/medium/394-decode_string.rb

def decode_string(s)
  stack = []
  current_string = ""
  current_number = 0

  s.each_char do |char|
    if char.match?(/[0-9]/)
      current_number = current_number * 10 + char.to_i

    elsif char == '['
      stack << [current_string, current_number]

      current_string = ""
      current_number = 0

    elsif char == ']'
      previous_string, repeat_count = stack.pop

      current_string = previous_string +
                       (current_string * repeat_count)

    else
      current_string += char
    end
  end

  current_string
end

puts decode_string("3[a]2[bc]")
puts decode_string("3[a2[c]]")
puts decode_string("2[abc]3[cd]ef")
