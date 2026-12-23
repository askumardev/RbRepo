# ruby interview/leetcode/easy/1768_merge_str_alt.rb


str1 = "satish"
str2 = "kumar"
# o/p: "skautmiasrh"

def merge_str(str1, str2)
  str1.chars.zip(str2.chars).flatten.compact.join
end

p merge_str(str1, str2)

p "----------without default methods-----------------"
def merge_str_alt(str1, str2)
  result = ""
  index = 0

  while index < str1.length || index < str2.length
    result << str1[index] if index < str1.length
    result << str2[index] if index < str2.length
    index += 1
  end

  result
end
p merge_str_alt(str1, str2)
