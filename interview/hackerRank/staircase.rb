# ruby interview/hackerRank/staircase.rb

def staircase(n)
  (1..n).each do |i|
    puts (" " * (n - i)) + ("#" * i)
  end
end

staircase(5)

