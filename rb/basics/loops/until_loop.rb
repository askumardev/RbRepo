# ruby rb/basics/loops/until_loop.rb

# until loop executes while condition is false

x,y = 1,15

until x > y # do keyword is optional
  puts x
  x += 1
end

#----------------------
puts '***until another format'
a = 0
a += 1 until a > 10
p a
