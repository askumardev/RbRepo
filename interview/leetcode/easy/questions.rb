LeetCode Easy Problems
Problem Descriptions


--------------------------------------------------------------------

1. Two Sum
Given an integer array and a target, find the indices of two distinct elements whose values add up to the target. Exactly one valid answer exists, and the same element cannot be used twice.
Example: nums = [2,7,11,15], target = 9 → [0,1]

------------------------------------------------------------------------------

9. Palindrome Number
Determine whether an integer reads the same forwards and backwards. Negative values are not palindromes because of the minus sign.
Example: x = 121 → true

------------------------------------------------------------------------------

13. Roman to Integer
Convert a valid Roman numeral into an integer. Roman symbols represent fixed values, and certain smaller symbols placed before larger ones indicate subtraction.
Example: s = "MCMXCIV" → 1994

------------------------------------------------------------------------------

14. Longest Common Prefix
Given an array of strings, return the longest prefix that appears at the beginning of every string. Return an empty string if no shared prefix exists.
Example: ["flower","flow","flight"] → "fl"

------------------------------------------------------------------------------

20. Valid Parentheses
Given a string containing parentheses, square brackets and curly brackets, determine whether every opening bracket is closed by the matching type in the correct nested order.
Example: s = "([])" → true

------------------------------------------------------------------------------

21. Merge Two Sorted Lists
Given the heads of two sorted linked lists, merge their nodes into one sorted linked list and return its head. The resulting list must preserve all values from both lists.
Example: [1,2,4] and [1,3,4] → [1,1,2,3,4,4]

------------------------------------------------------------------------------

26. Remove Duplicates from Sorted Array
Given a sorted integer array, remove duplicate values in-place so that each distinct value occurs once at the beginning. Return the number of distinct values; the relative order of unique values must remain unchanged.
Example: [0,0,1,1,1,2,2,3,3,4] → length 5; prefix [0,1,2,3,4]

------------------------------------------------------------------------------

27. Remove Element
Given an integer array and a target value, remove every occurrence of the target in-place. Return the number of remaining elements and place the retained values in the beginning of the array.
Example: nums = [3,2,2,3], val = 3 → length 2; prefix [2,2]

------------------------------------------------------------------------------

28. Find the Index of the First Occurrence in a String
Given a text string and a pattern string, return the index of the first occurrence of the pattern in the text. Return -1 if the pattern does not occur.
Example: haystack = "sadbutsad", needle = "sad" → 0

------------------------------------------------------------------------------

35. Search Insert Position
Given a sorted array of distinct integers and a target, return its index if present. Otherwise return the position where it should be inserted to preserve sorted order. The required time complexity is logarithmic.
Example: [1,3,5,6], target = 2 → 1

------------------------------------------------------------------------------

58. Length of Last Word
Given a string containing words separated by spaces, return the number of characters in the final word. A word is a maximal sequence of non-space characters.
Example: s = "Hello World" → 5

------------------------------------------------------------------------------

66. Plus One
An integer is represented by an array of digits in most-significant-first order. Add one to the represented number and return the resulting digit array, handling carry propagation and possible growth in length.
Example: digits = [1,2,3] → [1,2,4]

------------------------------------------------------------------------------

67. Add Binary
Given two binary strings, return their sum as a binary string. The result must be represented without unnecessary leading zeroes.
Example: a = "11", b = "1" → "100"

------------------------------------------------------------------------------

69. Sqrt(x)
Given a non-negative integer, return the integer square root: the greatest integer whose square is less than or equal to the input. Do not use a built-in square-root function.
Example: x = 8 → 2

------------------------------------------------------------------------------

70. Climbing Stairs
You are climbing a staircase with n steps. Each move can climb either one or two steps. Count the distinct ways to reach the top.
Example: n = 3 → 3

------------------------------------------------------------------------------

83. Remove Duplicates from Sorted List
Given the head of a sorted linked list, remove duplicate nodes so that each value appears only once. Return the resulting list.
Example: [1,1,2,3,3] → [1,2,3]

------------------------------------------------------------------------------

88. Merge Sorted Array
Two sorted integer arrays are provided; the first has enough trailing capacity to hold all values from the second. Merge the second array into the first so the final array is sorted, modifying the first array in-place.
Example: nums1 = [1,2,3,0,0,0], nums2 = [2,5,6] → [1,2,2,3,5,6]

------------------------------------------------------------------------------

100. Same Tree
Given the roots of two binary trees, determine whether they are structurally identical and contain the same value at every corresponding node.
Example: p = [1,2,3], q = [1,2,3] → true

------------------------------------------------------------------------------

101. Symmetric Tree
Given the root of a binary tree, determine whether the tree is symmetric around its centre. The left and right subtrees must mirror each other's structure and node values.
Example: root = [1,2,2,3,4,4,3] → true

------------------------------------------------------------------------------

104. Maximum Depth of Binary Tree
Given the root of a binary tree, return its maximum depth, defined as the number of nodes on the longest path from the root down to a leaf.
Example: root = [3,9,20,null,null,15,7] → 3

------------------------------------------------------------------------------

108. Convert Sorted Array to Binary Search Tree
Given an integer array sorted in strictly increasing order, construct a height-balanced binary search tree using all array elements.
Example: nums = [-10,-3,0,5,9] → a height-balanced BST

------------------------------------------------------------------------------

110. Balanced Binary Tree
Determine whether a binary tree is height-balanced. For every node, the heights of its left and right subtrees must differ by no more than one.
Example: root = [3,9,20,null,null,15,7] → true

------------------------------------------------------------------------------

111. Minimum Depth of Binary Tree
Given a binary tree, return the number of nodes along the shortest path from the root to any leaf. A leaf is a node with no children.
Example: root = [3,9,20,null,null,15,7] → 2

------------------------------------------------------------------------------

112. Path Sum
Given a binary tree and a target sum, determine whether there is a root-to-leaf path whose node values add up to the target.
Example: root = [5,4,8,11,null,13,4,7,2,null,null,null,1], target = 22 → true

------------------------------------------------------------------------------

118. Pascal's Triangle
Given a positive number of rows, generate the first rows of Pascal's Triangle. Each interior value is the sum of the two values directly above it; each row begins and ends with 1.
Example: numRows = 5 → [[1],[1,1],[1,2,1],[1,3,3,1],[1,4,6,4,1]]

------------------------------------------------------------------------------

121. Best Time to Buy and Sell Stock
Given an array where each element is a stock price on a particular day, choose one day to buy and a later day to sell. Return the maximum possible profit; return zero if no profitable transaction exists.
Example: prices = [7,1,5,3,6,4] → 5

------------------------------------------------------------------------------

125. Valid Palindrome
Determine whether a string is a palindrome after converting letters to lowercase and ignoring all characters that are not letters or digits.
Example: s = "A man, a plan, a canal: Panama" → true

------------------------------------------------------------------------------

136. Single Number
Every integer in an array appears exactly twice except for one value that appears once. Identify and return the value that occurs only once.
Example: nums = [4,1,2,1,2] → 4

------------------------------------------------------------------------------

141. Linked List Cycle
Given the head of a linked list, determine whether following the next pointers eventually revisits a node, indicating that the list contains a cycle.
Example: A linked list whose tail points back to an earlier node → true

------------------------------------------------------------------------------

144. Binary Tree Preorder Traversal
Given the root of a binary tree, return the values in preorder: visit the current node, then its left subtree, then its right subtree.
Example: root = [1,null,2,3] → [1,2,3]

------------------------------------------------------------------------------

145. Binary Tree Postorder Traversal
Given the root of a binary tree, return the values in postorder: visit the left subtree, then the right subtree, then the current node.
Example: root = [1,null,2,3] → [3,2,1]

------------------------------------------------------------------------------

160. Intersection of Two Linked Lists
Given the heads of two singly linked lists, return the node at which the lists first intersect by reference. If they do not intersect, return null. Equal values alone do not constitute an intersection.
Example: Two lists joining at the node with value 8 → that shared node

------------------------------------------------------------------------------

168. Excel Sheet Column Title
Convert a positive column number into its corresponding Excel-style column title, where the sequence continues A through Z, then AA, AB and so on.
Example: columnNumber = 28 → "AB"

------------------------------------------------------------------------------

169. Majority Element
Given an array of length n, return the element that appears more than floor(n/2) times. The majority element is guaranteed to exist.
Example: nums = [2,2,1,1,1,2,2] → 2

------------------------------------------------------------------------------

171. Excel Sheet Column Number
Convert an Excel-style column title into its corresponding positive integer column number. Titles use uppercase letters A through Z.
Example: columnTitle = "AB" → 28

------------------------------------------------------------------------------

175. Combine Two Tables
Given person and address tables, write a database query that reports each person's first name, last name, city and state. Include people who do not have a matching address; their city and state should be null.

------------------------------------------------------------------------------
Example: The Customers table id 1, name Joe maps to id 1, name Joe in Person when the names match.
181. Employees Earning More Than Their Managers
Given an employee table containing each employee's salary and manager identifier, identify employees whose salary is greater than their manager's salary. Return the employee names.

------------------------------------------------------------------------------
Example: Salary table: [Joe=70000, Jim=90000] where Jim earns more than Joe; return Jim.
182. Duplicate Emails
Given a table of email addresses, identify every email address that appears more than once. Each duplicated email should appear only once in the result.

------------------------------------------------------------------------------
Example: emails = [john@example.com, john@example.com] → john@example.com
183. Customers Who Never Order
Given customer and order tables, find customers who have no corresponding order record. Return the names of those customers.

------------------------------------------------------------------------------
Example: A customer with no matching order is returned by the query.
191. Number of 1 Bits
Given an unsigned integer, return the number of set bits (bits equal to 1) in its binary representation.

------------------------------------------------------------------------------
Example: n = 00000000000000000000000000001011 → 3 set bits
196. Delete Duplicate Emails
Given a person table with unique identifiers and possibly repeated email addresses, remove duplicate rows while retaining the row with the smallest identifier for each email.

------------------------------------------------------------------------------
Example: Delete duplicate rows while keeping one row with the smallest id.
197. Rising Temperature
Given daily weather records with dates and temperatures, find the identifiers of dates whose temperature is higher than the temperature recorded on the immediately previous calendar day.

------------------------------------------------------------------------------
Example: Temperatures [10,25,20] → [2], because only id 2 has a warmer previous day.
202. Happy Number
Determine whether repeatedly replacing a positive integer with the sum of the squares of its digits eventually reaches 1. If the process enters a cycle that never reaches 1, the number is not happy.

------------------------------------------------------------------------------
Example: n = 19 → true; 19 reaches 1 through repeated digit-square sums.
203. Remove Linked List Elements
Given the head of a linked list and a target value, remove every node whose value equals the target and return the updated head.

------------------------------------------------------------------------------
Example: head = [1,2,6,3,4,5,6], val = 6 → [1,2,3,4,5]
205. Isomorphic Strings
Given two strings, determine whether characters in the first can be consistently replaced to obtain the second. Each character must map to exactly one character, and two different characters cannot map to the same character.

------------------------------------------------------------------------------
Example: Input: s = "egg", t = "add"
206. Reverse Linked List
Given the head of a singly linked list, reverse the direction of its links and return the new head.

------------------------------------------------------------------------------
Example: head = [1,2,3,4,5] → [5,4,3,2,1]
217. Contains Duplicate
Given an integer array, determine whether any value occurs at least twice. Return true if a duplicate exists and false if all values are distinct.

------------------------------------------------------------------------------
Example: Input: [1,2,3,1]
219. Contains Duplicate II
Given an integer array and an integer k, determine whether there are two distinct indices with equal values whose absolute index difference is at most k.

------------------------------------------------------------------------------
Example: Input: nums = [1,2,3,1], k = 3
225. Implement Stack using Queues
Design a last-in-first-out stack using only queue operations. The implementation must support pushing, popping, reading the top element and checking whether the stack is empty.

------------------------------------------------------------------------------
Example: push(1), push(2), pop() → 2
226. Invert Binary Tree
Given the root of a binary tree, invert it by swapping the left and right child of every node, then return the root.

------------------------------------------------------------------------------
Example: [4,2,7,1,3,6,9] → [4,7,2,9,6,3,1]
228. Summary Ranges
Given a sorted array of unique integers, summarize consecutive runs as ranges. A run containing one value is represented by that value alone; longer runs are represented by their start and end.

------------------------------------------------------------------------------
Example: nums = [0,1,2,4,5,7] → ["0->2","4->5","7"]
231. Power of Two
Given an integer, determine whether it is a power of two. A power of two is a positive integer that can be expressed as 2 raised to an integer exponent.

------------------------------------------------------------------------------
Example: n = 16 → true
232. Implement Queue using Stacks
Design a first-in-first-out queue using only stack operations. Support adding an element, removing the front element, reading the front element and checking whether the queue is empty.

------------------------------------------------------------------------------
Example: push(1), push(2), peek() → 2
234. Palindrome Linked List
Given the head of a singly linked list, determine whether the sequence of node values is the same when read from the beginning and from the end.

------------------------------------------------------------------------------
Example: Input: 1->2
242. Valid Anagram
Given two strings, determine whether the second is an anagram of the first. An anagram uses exactly the same characters with the same frequencies, in any order.

------------------------------------------------------------------------------
Example: Input: s = "anagram", t = "nagaram"
257. Binary Tree Paths
Given the root of a binary tree, return every path from the root to a leaf. Represent each path as node values joined by arrows.

------------------------------------------------------------------------------
Example: root = [1,2,3,null,5] → ["1->2->5","1->3"]
258. Add Digits
Given a non-negative integer, repeatedly add its decimal digits until the result contains only one digit, and return that digit.

------------------------------------------------------------------------------
Example: num = 38 → 2
263. Ugly Number
Determine whether a positive integer is an ugly number. An ugly number has no prime factors other than 2, 3 and 5.

------------------------------------------------------------------------------
Example: n = 6 → true
268. Missing Number
Given an array containing n distinct values selected from the range 0 through n, find the one value from that range that is missing.

------------------------------------------------------------------------------
Example: nums = [3,0,1] → 2
278. First Bad Version
Versions are numbered in order, and once a version is bad all later versions are bad. Given an API that checks whether a version is bad, find the first bad version while minimizing API calls.

------------------------------------------------------------------------------
Example: n = 5, bad = 4 → 4
283. Move Zeroes
Given an integer array, move every zero to the end while keeping the relative order of all non-zero elements. Modify the array in-place.

------------------------------------------------------------------------------
Example: nums = [0,1,0,3,12] → [1,3,12,0,0]
290. Word Pattern
Given a pattern and a string of space-separated words, determine whether the words follow the same one-to-one character-to-word mapping as the pattern.

------------------------------------------------------------------------------
Example: Input: pattern = "abba", str = "dog cat cat dog"
326. Power of Three
Given an integer, determine whether it is a power of three: whether it can be expressed as 3 raised to a non-negative integer exponent.

------------------------------------------------------------------------------
Example: Input: 27
338. Counting Bits
Given a non-negative integer n, return an array where each position i contains the number of set bits in the binary representation of i, for every i from 0 through n.

------------------------------------------------------------------------------
Example: n = 5 → [0,1,1,2,1]
342. Power of Four
Given an integer, determine whether it is a power of four: whether it can be expressed as 4 raised to a non-negative integer exponent.

------------------------------------------------------------------------------
Example: n = 16 → true
344. Reverse String
Given an array of characters, reverse the order of its elements in-place. Use constant extra space.

------------------------------------------------------------------------------
Example: Input: ["h","e","l","l","o"]
345. Reverse Vowels of a String
Given a string, reverse only its vowels while leaving all consonants and their positions unchanged. Vowels are a, e, i, o and u in either case.

------------------------------------------------------------------------------
Example: s = "IceCreAm" → "AceCreIm"
349. Intersection of Two Arrays
Given two integer arrays, return an array containing the distinct values that appear in both arrays. The order of the result does not matter.

------------------------------------------------------------------------------
Example: nums1 = [1,2,2,1], nums2 = [2,2] → [2]
350. Intersection of Two Arrays II
Given two integer arrays, return their intersection including repeated values as many times as they occur in both arrays. The result order does not matter.

------------------------------------------------------------------------------
Example: nums1 = [1,2,2,1], nums2 = [2,2] → [2,2]
367. Valid Perfect Square
Given a positive integer, determine whether it is a perfect square without using a built-in square-root function.

------------------------------------------------------------------------------
Example: Input: num = 16
383. Ransom Note
Given a ransom-note string and a magazine string, determine whether the note can be constructed using letters from the magazine. Each magazine letter can be used only once.

------------------------------------------------------------------------------
Example: Input: ransomNote = "a", magazine = "b"
387. First Unique Character in a String
Given a string, return the index of its first character that appears exactly once. Return -1 if every character repeats.

------------------------------------------------------------------------------
Example: s = "leetcode" → 0
392. Is Subsequence
Given strings s and t, determine whether s is a subsequence of t. Characters of s must appear in t in the same order, but not necessarily consecutively.

------------------------------------------------------------------------------
Example: s = "abc", t = "ahbgdc" → true
404. Sum of Left Leaves
Given the root of a binary tree, return the sum of all left leaf nodes. A left leaf is a leaf that is the left child of its parent.

------------------------------------------------------------------------------
Example: root = [3,9,20,null,null,15,7] → 24
409. Longest Palindrome
Given a string of letters, determine the maximum length of a palindrome that can be built using those letters. Letter case is significant.

------------------------------------------------------------------------------
Example: s = "abccccdd" → 7
412. Fizz Buzz
Given an integer n, produce the numbers from 1 through n as strings, replacing multiples of three with Fizz, multiples of five with Buzz, and multiples of both with FizzBuzz.

------------------------------------------------------------------------------
Example: n = 5 → ["1","2","Fizz","4","Buzz"]
434. Number of Segments in a String
Given a string, count the number of segments. A segment is a contiguous sequence of non-space characters, and multiple spaces may separate segments.

------------------------------------------------------------------------------
Example: s = "Hello, my name is John" → 5
448. Find All Numbers Disappeared in an Array
Given an array of length n containing values from 1 through n, where some values may occur twice and others may be missing, return all values in the range that do not appear.

------------------------------------------------------------------------------
Example: nums = [4,3,2,7,8,2,3,1] → [5,6]
461. Hamming Distance
Given two integers, return the number of bit positions at which their binary representations differ.

------------------------------------------------------------------------------
Example: x = 1, y = 4 → 2
485. Max Consecutive Ones
Given a binary array, return the maximum number of consecutive elements equal to 1.

------------------------------------------------------------------------------
Example: Input: [1,1,0,1,1,1]
496. Next Greater Element I
Given two arrays where the first is a subset of the second, find for each value in the first array the first greater value appearing to its right in the second array. Return -1 if no such value exists.

------------------------------------------------------------------------------
Example: nums1 = [4,1,2], nums2 = [1,3,4,2] → [-1,3,-1]
504. Base 7
Given an integer, return its representation in base 7 as a string. The representation must preserve the sign for negative values.

------------------------------------------------------------------------------
Example: num = 100 → "202"
507. Perfect Number
Given a positive integer, determine whether it equals the sum of its positive divisors excluding itself.

------------------------------------------------------------------------------
Example: num = 28 → true
509. Fibonacci Number
Given n, return the nth Fibonacci number. The sequence starts with F(0) = 0 and F(1) = 1, and each later term is the sum of the previous two.

------------------------------------------------------------------------------
Example: Input: 2
520. Detect Capital
Given a word, determine whether its capitalization is valid: all letters uppercase, all letters lowercase, or only the first letter uppercase.

------------------------------------------------------------------------------
Example: Input: "USA"
541. Reverse String II
Given a string and an integer k, reverse the first k characters in every block of 2k characters from the beginning. If fewer than k characters remain, reverse all of them; if between k and 2k remain, reverse only the first k.

------------------------------------------------------------------------------
Example: s = "abcdefg", k = 2 → "bacdfeg"
543. Diameter of Binary Tree
Given the root of a binary tree, return the length of its diameter. The diameter is the number of edges on the longest path between any two nodes and may or may not pass through the root.

------------------------------------------------------------------------------
Example: root = [1,2,3,4,5] → 3
557. Reverse Words in a String III
Given a string of words separated by spaces, reverse the characters in each word while preserving the original word order and spacing.

------------------------------------------------------------------------------
Example: s = "Let's take LeetCode contest" → "s'teL ekat edoCteeL tsetnoc"
572. Subtree of Another Tree
Given the roots of two binary trees, determine whether the second tree appears as a subtree of the first, with matching structure and node values.

------------------------------------------------------------------------------
Example: root = [3,4,5,1,2], subRoot = [4,1,2] → true
595. Big Countries
Given a table of countries with area, population and other attributes, return the name, population and area of countries meeting the stated large-country threshold: area of at least three million or population of at least twenty-five million.

------------------------------------------------------------------------------
Example: The countries with area >= 3000000 or population >= 25000000 are returned.
596. Classes More Than 5 Students
Given student enrollment records by class, return the classes that have at least five students. Duplicate student-class records should not inflate the count.

------------------------------------------------------------------------------
Example: Only a class with at least 5 students is returned.
605. Can Place Flowers
Given a flowerbed represented by 0s and 1s, determine whether n new flowers can be planted without placing flowers in adjacent plots. Existing flowers cannot be moved.

------------------------------------------------------------------------------
Example: flowerbed = [1,0,0,0,1], n = 1 → true
617. Merge Two Binary Trees
Given the roots of two binary trees, merge them by adding values where both trees have a node. If only one tree has a node at a position, use that node in the merged result.

------------------------------------------------------------------------------
Example: root1 = [1,3,2,5], root2 = [2,1,3,null,4,null,7] → [3,4,5,5,4,null,7]
620. Not Boring Movies
Given movie records with identifiers, descriptions and ratings, return movies with odd-numbered identifiers whose descriptions are not boring, ordered by rating from highest to lowest.

------------------------------------------------------------------------------
Example: Only movies whose id is odd and description is not boring are returned.
637. Average of Levels in Binary Tree
Given the root of a binary tree, calculate the average value of the nodes at each depth and return the averages from the root level downward.

------------------------------------------------------------------------------
Example: root = [3,9,20,15,7] → [3.00000,14.50000,11.00000]
657. Robot Return to Origin
A robot starts at the origin on a two-dimensional grid. Given a sequence of moves U, D, L and R, determine whether the robot returns to its starting position after all moves.

------------------------------------------------------------------------------
Example: moves = "UD" → true
682. Baseball Game
Given a list of baseball scoring operations, calculate the total score. Operations may add a score, double the previous score, add the sum of the previous two scores, or invalidate the previous score.

------------------------------------------------------------------------------
Example: ops = ["5","2","C","D","+"] → 30
700. Search in a Binary Search Tree
Given the root of a binary search tree and a target value, find the node containing that value and return the subtree rooted at that node. Return null if it is absent.

------------------------------------------------------------------------------
Example: root = [4,2,7,1,3], val = 2 → subtree rooted at 2
701. Insert into a Binary Search Tree
Given the root of a binary search tree and a value not already present, insert a new node while preserving the binary search tree property. Return the updated root.

------------------------------------------------------------------------------
Example: Insert val = 5 into [4,2,7,1,3] → [4,2,7,1,3,5]
704. Binary Search
Given a sorted array of distinct integers and a target, return the target's index if it exists, or -1 otherwise. The search should run in logarithmic time.

------------------------------------------------------------------------------
Example: nums = [-1,0,3,5,9,12], target = 9 → 4
709. To Lower Case
Given a string containing English letters and other characters, return a new string in which every uppercase English letter has been converted to lowercase.

------------------------------------------------------------------------------
Example: s = "Hello" → "hello"
724. Find Pivot Index
Given an integer array, find the leftmost index where the sum of all elements strictly to the left equals the sum of all elements strictly to the right. Return -1 if no such index exists.

------------------------------------------------------------------------------
Example: nums = [1,7,3,6,5,6] → 3
728. Self Dividing Numbers
Given a range from left to right, return all numbers in that range that are divisible by every non-zero digit they contain and do not contain the digit zero.

------------------------------------------------------------------------------
Example: left = 1, right = 22 → [1,2,3,4,5,6,7,8,9,11,12,15,22]
744. Find Smallest Letter Greater Than Target
Given a sorted array of lowercase letters and a target letter, return the smallest letter strictly greater than the target. The array is treated as circular, so wrap to its first letter if needed.

------------------------------------------------------------------------------
Example: letters = ["c","f","j"], target = "a" → "c"
746. Min Cost Climbing Stairs
Each step in a staircase has an associated cost. You may start at step 0 or step 1 and move one or two steps at a time. Return the minimum cost required to reach the top beyond the final step.

------------------------------------------------------------------------------
Example: cost = [10,15,20] → 15
747. Largest Number At Least Twice of Others
Given an array of distinct non-negative integers, return the index of the largest value if it is at least twice every other value. Otherwise return -1.

------------------------------------------------------------------------------
Example: nums = [3,6,1,0] → 1
771. Jewels and Stones
You are given a string representing jewel types and another representing stones you own. Count how many stones are jewels; character case matters.

------------------------------------------------------------------------------
Example: jewels = "aA", stones = "aAAbbbb" → 3
804. Unique Morse Code Words
Given a list of lowercase words, convert each letter to its Morse code representation and count how many distinct encoded strings result.

------------------------------------------------------------------------------
Example: words = ["gin","zen","gig","msg"] → 2
844. Backspace String Compare
Given two strings where # represents a backspace, compare the strings after applying all backspaces. A backspace removes the previous character when one exists.

------------------------------------------------------------------------------
Example: s = "ab#c", t = "ad#c" → true
876. Middle of the Linked List
Given the head of a singly linked list, return its middle node. If the list has an even number of nodes, return the second of the two middle nodes.

------------------------------------------------------------------------------
Example: head = [1,2,3,4,5] → node with value 3
905. Sort Array By Parity
Given an integer array, rearrange it so that all even values appear before all odd values. The relative order within each group does not matter.

------------------------------------------------------------------------------
Example: nums = [3,1,2,4] → [2,4,3,1]
938. Range Sum of BST
Given the root of a binary search tree and two values low and high, return the sum of all node values within the inclusive range [low, high].

------------------------------------------------------------------------------
Example: root = [10,5,15,3,7,null,18], low = 7, high = 15 → 32
977. Squares of a Sorted Array
Given an integer array sorted in non-decreasing order, return a new array containing the square of every value, also sorted in non-decreasing order.

------------------------------------------------------------------------------
Example: nums = [-4,-1,0,3,10] → [0,1,9,16,100]
1021. Remove Outermost Parentheses
Given a valid parentheses string made from one or more primitive balanced groups, remove the outermost pair of parentheses from each primitive group and return the remaining string.

------------------------------------------------------------------------------
Example: s = "(()())(())" → "()()()"
1047. Remove All Adjacent Duplicates In String
Given a string, repeatedly remove pairs of adjacent equal characters until no such pair remains. Return the resulting string.

------------------------------------------------------------------------------
Example: s = "abbaca" → "ca"
1108. Defanging an IP Address
Given a valid IPv4 address, return its defanged form by replacing each period with the string [.] .

------------------------------------------------------------------------------
Example: address = "1.1.1.1" → "1[.]1[.]1[.]1"
1137. N-th Tribonacci Number
Given n, return the nth Tribonacci number. The sequence begins with 0, 1 and 1, and each later term is the sum of the preceding three terms.

------------------------------------------------------------------------------
Example: Input: n = 4
1337. The K Weakest Rows in a Matrix
Given a binary matrix in which each row has soldiers followed by civilians, rank rows by soldier count and then by row index. Return the indices of the k weakest rows.

------------------------------------------------------------------------------
Example: mat = [[1,1,0,0],[1,1,1,1]], k = 1 → [0]
1342. Number of Steps to Reduce a Number to Zero
Given a non-negative integer, repeatedly divide it by two when it is even or subtract one when it is odd. Return the number of operations required to reach zero.

------------------------------------------------------------------------------
Example: num = 14 → 6
1480. Running Sum of 1d Array
Given an array, return its running-sum array, where each position contains the sum of all original elements from the beginning through that position.

------------------------------------------------------------------------------
Example: nums = [1,2,3,4] → [1,3,6,10]
1523. Count Odd Numbers in an Interval Range
Given two integers low and high, count how many odd integers lie in the inclusive interval between them.

------------------------------------------------------------------------------
Example: low = 3, high = 7 → 3
1662. Check If Two String Arrays are Equivalent
Given two arrays of strings, determine whether concatenating all strings in the first array produces the same string as concatenating all strings in the second.

------------------------------------------------------------------------------
Example: word1 = ["ab","c"], word2 = ["a","bc"] → true
1688. Count of Matches in Tournament
A tournament has n teams and follows a rule where one team advances from each match. Return the total number of matches required to determine the winner.

------------------------------------------------------------------------------
Example: n = 7 → 6
1720. Decode XORed Array
An original array is encoded so each encoded element is the XOR of two consecutive original elements. Given the encoded array and the first original value, reconstruct the original array.

------------------------------------------------------------------------------
Example: encoded = [1,2,3], first = 1 → [1,0,2,1]
1732. Find the Highest Altitude
A cyclist's altitude changes by the values in a gain array. Starting at altitude zero, return the highest altitude reached along the route.

------------------------------------------------------------------------------
Example: gain = [-5,1,5,0,-7] → 1
1768. Merge Strings Alternately
Given two strings, merge them by taking characters alternately from each, starting with the first string. Append any remaining characters from the longer string.

------------------------------------------------------------------------------
Example: word1 = "abc", word2 = "pqr" → "apbqcr"
1822. Sign of the Product of an Array
Given an integer array, determine the sign of the product of all its elements. Return 1 for a positive product, -1 for a negative product, and 0 if any element is zero.

------------------------------------------------------------------------------
Example: nums = [-1,-2,-3,-4,-5] → -1
1920. Build Array from Permutation
Given a zero-indexed permutation array, construct a new array where each position i contains the value at the index specified by the original value at i.

------------------------------------------------------------------------------
Example: nums = [0,2,1,5,3,4] → [0,1,2,5,3,4]
1929. Concatenation of Array
Given an integer array nums, create an array of length twice as large by appending a second copy of nums after the first.

------------------------------------------------------------------------------
Example: nums = [1,2,1] → [1,2,1,1,2,1]
2000. Reverse Prefix of Word
Given a word and a character ch, reverse the segment from the beginning of the word through the first occurrence of ch. If ch does not occur, return the original word.

------------------------------------------------------------------------------
Example: word = "abcdefd", ch = "d" → "dcbaefd"
2011. Final Value of Variable After Performing Operations
A variable starts at zero. Given operations that increment or decrement it by one, return its final value after applying every operation.

------------------------------------------------------------------------------
Example: operations = ["--X","X++","X++"] → 1
2108. Find First Palindromic String in the Array
Given an array of strings, return the first string that is a palindrome. If no string is palindromic, return an empty string.

------------------------------------------------------------------------------
Example: words = ["abc","car","ada","racecar","cool"] → "ada"
2215. Find the Difference of Two Arrays
Given two integer arrays, return two lists: values that appear only in the first array and values that appear only in the second. Each returned list should contain distinct values.

------------------------------------------------------------------------------
Example: nums1 = [1,2,3], nums2 = [2,4,6] → [[1,3],[4,6]]
2235. Add Two Integers
Given two integers num1 and num2, return their sum.

------------------------------------------------------------------------------
Example: num1 = 12, num2 = 5 → 17
2413. Smallest Even Multiple
Given a positive integer n, return the smallest positive integer that is divisible by both n and 2.

------------------------------------------------------------------------------
Example: n = 5 → 10
2469. Convert the Temperature
Given a temperature in Celsius, return its equivalent in Kelvin and Fahrenheit using the standard conversion formulas.
Example: Use a small valid input for "Convert the Temperature" and verify that the result follows the stated rule.
