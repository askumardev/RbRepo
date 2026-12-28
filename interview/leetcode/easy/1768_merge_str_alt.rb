# ruby interview/leetcode/easy/1768_merge_str_alt.rb

# You are given two strings word1 and word2. Merge the strings by adding letters in alternating order, starting with word1. If a string is longer than the other, append the additional letters onto the end of the merged string.

# Return the merged string.



# Example 1:

# Input: word1 = "abc", word2 = "pqr"
# Output: "apbqcr"
# Explanation: The merged string will be merged as so:
# word1:  a   b   c
# word2:    p   q   r
# merged: a p b q c r
# Example 2:

# Input: word1 = "ab", word2 = "pqrs"
# Output: "apbqrs"
# Explanation: Notice that as word2 is longer, "rs" is appended to the end.
# word1:  a   b
# word2:    p   q   r   s
# merged: a p b q   r   s
# Example 3:

# Input: word1 = "abcd", word2 = "pq"
# Output: "apbqcd"
# Explanation: Notice that as word1 is longer, "cd" is appended to the end.
# word1:  a   b   c   d
# word2:    p   q
# merged: a p b q c   d

str1 = "satish"
str2 = "kumar"
# o/p: "skautmiasrh"

def merge_str(str1, str2)
  str1.chars.zip(str2.chars).flatten.compact.join
end

p merge_str(str1, str2)

# p "----------without default methods-----------------"
# def merge_str_alt(str1, str2)
#   result = ""
#   index = 0

#   while index < str1.length || index < str2.length
#     result << str1[index] if index < str1.length
#     result << str2[index] if index < str2.length
#     index += 1
#   end

#   result
# end
# p merge_str_alt(str1, str2)
