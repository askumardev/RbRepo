LeetCode Medium Problems
Problem Descriptions

Medium Difficulty | Curated Interview Practice Set

This document contains 56 selected Medium problems. Descriptions are concise original summaries, not verbatim copies of LeetCode statements. Each entry includes the problem number, title, description and a representative example. This is a curated practice set, not a verified exhaustive export of every problem currently listed at this difficulty.

No solutions, hints, code or problem links are included.

Problem Descriptions

2. Add Two Numbers

You are given two non-empty linked lists representing non-negative integers. The digits are stored in reverse order, and each node contains one digit. Add the numbers and return the sum as a linked list in the same reverse-digit format.

Example: l1 = [2,4,3], l2 = [5,6,4] → [7,0,8]


------------------------------------------------------------------------------

3. Longest Substring Without Repeating Characters

Given a string, find the length of the longest contiguous substring that contains no repeated characters.

Example: s = "abcabcbb" → 3


------------------------------------------------------------------------------

5. Longest Palindromic Substring

Given a string, return its longest contiguous substring that is a palindrome. If multiple answers have the same maximum length, any valid one may be returned.

Example: s = "babad" → "bab"


------------------------------------------------------------------------------

11. Container With Most Water

Given an array where each value represents the height of a vertical line at its position, choose two lines that, together with the x-axis, contain the greatest possible amount of water. Return the maximum area.

Example: height = [1,8,6,2,5,4,8,3,7] → 49


------------------------------------------------------------------------------

15. 3Sum

Given an integer array, find all unique triplets whose values sum to zero. The result must not contain duplicate triplets.

Example: nums = [-1,0,1,2,-1,-4] → [[-1,-1,2],[-1,0,1]]


------------------------------------------------------------------------------

17. Letter Combinations of a Phone Number

Given a string of digits from 2 to 9, return every possible letter combination represented by those digits using the standard telephone keypad mapping. The order of the combinations does not matter.

Example: digits = "23" → ["ad","ae","af","bd","be","bf","cd","ce","cf"]


------------------------------------------------------------------------------

19. Remove Nth Node From End of List

Given the head of a linked list and an integer n, remove the nth node counted from the end and return the updated head.

Example: head = [1,2,3,4,5], n = 2 → [1,2,3,5]


------------------------------------------------------------------------------

22. Generate Parentheses

Given n pairs of parentheses, generate every distinct string containing n opening and n closing parentheses that is correctly balanced.

Example: n = 3 → ["((()))","(()())","(())()","()(())","()()()"]


------------------------------------------------------------------------------

33. Search in Rotated Sorted Array

A sorted array of distinct integers has been rotated at an unknown pivot. Given the array and a target, return the target's index, or -1 if it is absent. The algorithm should run in logarithmic time.

Example: nums = [4,5,6,7,0,1,2], target = 0 → 4


------------------------------------------------------------------------------

34. Find First and Last Position of Element in Sorted Array

Given a sorted integer array and a target, return the starting and ending indices of the target's contiguous range. Return [-1,-1] if the target is absent. The solution should run in logarithmic time.

Example: nums = [5,7,7,8,8,10], target = 8 → [3,4]


------------------------------------------------------------------------------

39. Combination Sum

Given distinct candidate numbers and a target, return all unique combinations whose chosen values sum to the target. A candidate may be used unlimited times, and combinations are considered the same regardless of order.

Example: candidates = [2,3,6,7], target = 7 → [[2,2,3],[7]]


------------------------------------------------------------------------------

46. Permutations

Given an array of distinct integers, return all possible permutations of its elements.

Example: nums = [1,2,3] → six permutations


------------------------------------------------------------------------------

48. Rotate Image

Given an n by n matrix representing an image, rotate it 90 degrees clockwise in-place. You must modify the original matrix rather than create another full matrix.

Example: matrix = [[1,2,3],[4,5,6],[7,8,9]] → [[7,4,1],[8,5,2],[9,6,3]]


------------------------------------------------------------------------------

49. Group Anagrams

Given an array of strings, group together strings that are anagrams of one another. The order of the groups and strings within each group does not matter.

Example: strs = ["eat","tea","tan","ate","nat","bat"] → [["eat","tea","ate"],["tan","nat"],["bat"]]


------------------------------------------------------------------------------

53. Maximum Subarray

Given an integer array, find the contiguous subarray with the largest sum and return that sum. The subarray must contain at least one element.

Example: nums = [-2,1,-3,4,-1,2,1,-5,4] → 6


------------------------------------------------------------------------------

54. Spiral Matrix

Given an m by n matrix, return all its elements in clockwise spiral order, starting at the top-left corner and moving inward.

Example: matrix = [[1,2,3],[4,5,6],[7,8,9]] → [1,2,3,6,9,8,7,4,5]


------------------------------------------------------------------------------

55. Jump Game

Given an array where each value indicates the maximum jump length from that position, determine whether it is possible to reach the final index starting from the first index.

Example: nums = [2,3,1,1,4] → true


------------------------------------------------------------------------------

56. Merge Intervals

Given an array of intervals, merge every pair of overlapping intervals and return the resulting set of non-overlapping intervals covering the same ranges.

Example: intervals = [[1,3],[2,6],[8,10],[15,18]] → [[1,6],[8,10],[15,18]]


------------------------------------------------------------------------------

62. Unique Paths

A robot starts at the top-left corner of an m by n grid and can move only right or down. Return the number of distinct paths that reach the bottom-right corner.

Example: m = 3, n = 7 → 28


------------------------------------------------------------------------------

64. Minimum Path Sum

Given a grid of non-negative numbers, find a path from the top-left to the bottom-right that minimizes the sum of visited cells. You may move only right or down.

Example: grid = [[1,3,1],[1,5,1],[4,2,1]] → 7


------------------------------------------------------------------------------

73. Set Matrix Zeroes

Given a matrix, if any cell contains zero, set its entire row and column to zero. Perform the transformation in-place.

Example: matrix = [[1,1,1],[1,0,1],[1,1,1]] → [[1,1,1],[1,0,1],[1,1,1]] with affected row and column zeroed


------------------------------------------------------------------------------

75. Sort Colors

Given an array containing only 0, 1 and 2, sort it in-place so values of the same color are grouped together in the order 0, then 1, then 2. Do not use a built-in sorting function.

Example: nums = [2,0,2,1,1,0] → [0,0,1,1,2,2]


------------------------------------------------------------------------------

78. Subsets

Given an array of distinct integers, return all possible subsets, including the empty subset and the full array. The result must not contain duplicate subsets.

Example: nums = [1,2,3] → [[],[1],[2],[1,2],[3],[1,3],[2,3],[1,2,3]]


------------------------------------------------------------------------------

79. Word Search

Given a grid of characters and a word, determine whether the word can be formed by sequentially adjacent cells. Adjacent cells share an edge, and each cell may be used only once in a single word path.

Example: board = [[A,B,C,E],[S,F,C,S],[A,D,E,E]], word = "ABCCED" → true


------------------------------------------------------------------------------

90. Subsets II

Given an integer array that may contain duplicates, return every distinct subset. The output must not contain duplicate subsets, regardless of the order in which elements are selected.

Example: nums = [1,2,2] → [[],[1],[1,2],[1,2,2],[2],[2,2]]


------------------------------------------------------------------------------

98. Validate Binary Search Tree

Given the root of a binary tree, determine whether it is a valid binary search tree. Every node in the left subtree must be strictly smaller, and every node in the right subtree strictly greater, respecting these rules throughout the tree.

Example: root = [2,1,3] → true


------------------------------------------------------------------------------

102. Binary Tree Level Order Traversal

Given the root of a binary tree, return its node values grouped by depth, visiting each level from left to right and listing levels from top to bottom.

Example: root = [3,9,20,null,null,15,7] → [[3],[9,20],[15,7]]


------------------------------------------------------------------------------

105. Construct Binary Tree from Preorder and Inorder Traversal

Given the preorder and inorder traversals of a binary tree with unique values, reconstruct the original binary tree and return its root.

Example: preorder = [3,9,20,15,7], inorder = [9,3,15,20,7] → reconstructed tree


------------------------------------------------------------------------------

114. Flatten Binary Tree to Linked List

Given the root of a binary tree, flatten it in-place into a linked-list-shaped structure following preorder traversal. Every node's left pointer must become null, and the right pointer must lead to the next node.

Example: root = [1,2,5,3,4,null,6] → right chain 1→2→3→4→5→6


------------------------------------------------------------------------------

128. Longest Consecutive Sequence

Given an unsorted integer array, return the length of the longest sequence of consecutive integer values. The sequence's values need not be adjacent in the input array. The algorithm should run in O(n) time.

Example: nums = [100,4,200,1,3,2] → 4


------------------------------------------------------------------------------

139. Word Break

Given a string and a dictionary of words, determine whether the string can be segmented into a space-separated sequence of one or more dictionary words. Dictionary words may be reused.

Example: s = "leetcode", wordDict = ["leet","code"] → true


------------------------------------------------------------------------------

146. LRU Cache

Design a least-recently-used cache with a fixed capacity. It must support retrieving a key and inserting or updating a key in O(1) average time. When capacity is exceeded, evict the least recently used entry.

Example: capacity = 2; put(1,1), put(2,2), get(1), put(3,3) → key 2 is evicted


------------------------------------------------------------------------------

150. Evaluate Reverse Polish Notation

Given an array of tokens representing an arithmetic expression in Reverse Polish Notation, evaluate the expression and return its integer result. Supported operators are addition, subtraction, multiplication and division.

Example: tokens = ["2","1","+","3","*"] → 9


------------------------------------------------------------------------------

152. Maximum Product Subarray

Given an integer array, find the contiguous non-empty subarray with the largest product and return that product. Negative values and zeroes may affect which product is optimal.

Example: nums = [2,3,-2,4] → 6


------------------------------------------------------------------------------

167. Two Sum II - Input Array Is Sorted

Given a one-indexed array sorted in non-decreasing order and a target, find two numbers that add up to the target. Return their one-based indices, and use each element at most once.

Example: numbers = [2,7,11,15], target = 9 → [1,2]


------------------------------------------------------------------------------

189. Rotate Array

Given an integer array, rotate it to the right by k positions. The operation must modify the array in-place.

Example: nums = [1,2,3,4,5,6,7], k = 3 → [5,6,7,1,2,3,4]


------------------------------------------------------------------------------

199. Binary Tree Right Side View

Given the root of a binary tree, return the values visible when looking at the tree from its right side, ordered from the top level to the bottom.

Example: root = [1,2,3,null,5,null,4] → [1,3,4]


------------------------------------------------------------------------------

200. Number of Islands

Given a grid of '1' land cells and '0' water cells, count the number of islands. An island is formed by horizontally or vertically connected land cells.

Example: grid = [[1,1,0],[0,1,0],[1,0,1]] → 3


------------------------------------------------------------------------------

207. Course Schedule

There are a number of courses and prerequisite pairs. Determine whether it is possible to finish all courses, given that each prerequisite course must be completed before its dependent course. Cyclic dependencies make completion impossible.

Example: numCourses = 2, prerequisites = [[1,0]] → true


------------------------------------------------------------------------------

208. Implement Trie (Prefix Tree)

Design a trie for lowercase English words. Support inserting words, checking whether a complete word exists, and checking whether any stored word begins with a given prefix.

Example: insert("apple"), search("apple") → true; startsWith("app") → true


------------------------------------------------------------------------------

215. Kth Largest Element in an Array

Given an unsorted integer array and k, return the kth largest value in sorted order. This is the kth position by value, not the kth distinct value.

Example: nums = [3,2,1,5,6,4], k = 2 → 5


------------------------------------------------------------------------------

238. Product of Array Except Self

Given an integer array, return an output array where each position contains the product of all input values except the value at that position. Do not use division, and aim for O(n) time.

Example: nums = [1,2,3,4] → [24,12,8,6]


------------------------------------------------------------------------------

240. Search a 2D Matrix II

Given a matrix where every row and every column is sorted in ascending order, determine whether a target value appears in the matrix.

Example: matrix = [[1,4,7],[2,5,8],[3,6,9]], target = 5 → true


------------------------------------------------------------------------------

287. Find the Duplicate Number

An array contains n+1 integers, each between 1 and n, so at least one value is repeated. Find a duplicate without modifying the array and using only constant extra space.

Example: nums = [1,3,4,2,2] → 2


------------------------------------------------------------------------------

300. Longest Increasing Subsequence

Given an integer array, return the length of its longest strictly increasing subsequence. The selected values must retain their original relative order but need not be contiguous.

Example: nums = [10,9,2,5,3,7,101,18] → 4


------------------------------------------------------------------------------

322. Coin Change

Given coin denominations and an amount, return the minimum number of coins needed to make that amount. Each denomination may be used unlimited times. Return -1 if the amount cannot be formed.

Example: coins = [1,2,5], amount = 11 → 3


------------------------------------------------------------------------------

347. Top K Frequent Elements

Given an integer array and k, return the k values that occur most frequently. The answer may be returned in any order.

Example: nums = [1,1,1,2,2,3], k = 2 → [1,2]


------------------------------------------------------------------------------

394. Decode String

Decode an encoded string where a number followed by square brackets means the enclosed substring is repeated that many times. Encodings may be nested.

Example: s = "3[a2[c]]" → "accaccacc"


------------------------------------------------------------------------------

416. Partition Equal Subset Sum

Given a positive-integer array, determine whether it can be divided into two subsets whose sums are equal. Every element must belong to exactly one subset.

Example: nums = [1,5,11,5] → true


------------------------------------------------------------------------------

438. Find All Anagrams in a String

Given strings s and p, return all starting indices in s where a substring is an anagram of p. The matching substring must have the same character frequencies as p.

Example: s = "cbaebabacd", p = "abc" → [0,6]


------------------------------------------------------------------------------

494. Target Sum

Given an integer array and a target, assign either a plus or minus sign to every element and count the number of assignments whose resulting sum equals the target.

Example: nums = [1,1,1,1,1], target = 3 → 5


------------------------------------------------------------------------------

560. Subarray Sum Equals K

Given an integer array and an integer k, count the number of contiguous subarrays whose elements sum to k. Values may be positive, negative or zero.

Example: nums = [1,1,1], k = 2 → 2


------------------------------------------------------------------------------

567. Permutation in String

Given two strings s1 and s2, determine whether s2 contains a contiguous substring that is a permutation of s1.

Example: s1 = "ab", s2 = "eidbaooo" → true


------------------------------------------------------------------------------

621. Task Scheduler

Given tasks represented by capital letters and a non-negative cooldown n, schedule all tasks so identical tasks are separated by at least n intervals. Return the minimum total number of intervals, including idle intervals.

Example: tasks = [A,A,A,B,B,B], n = 2 → 8


------------------------------------------------------------------------------

739. Daily Temperatures

Given daily temperatures, return an array where each position tells how many days must pass until a warmer temperature. If no warmer future day exists, use zero.

Example: temperatures = [73,74,75,71,69,72,76,73] → [1,1,4,2,1,1,0,0]


------------------------------------------------------------------------------

994. Rotting Oranges

A grid contains fresh oranges, rotten oranges and empty cells. Every minute, a rotten orange causes adjacent fresh oranges to become rotten. Return the minimum minutes until no fresh orange remains, or -1 if some fresh orange can never rot.

Example: grid = [[2,1,1],[1,1,0],[0,1,1]] → 4
