LeetCode Hard Problems
Problem Descriptions

Hard Difficulty | Curated Interview Practice Set

This document contains 106 selected Hard problems. Descriptions are concise original summaries, not verbatim copies of LeetCode statements. Each entry includes the problem number, title, description and a representative example. This is a curated practice set, not a verified exhaustive export of every problem currently listed at this difficulty.

No solutions, hints, code or problem links are included.

Problem Descriptions

4. Median of Two Sorted Arrays

Given two sorted arrays nums1 and nums2, find the median of the combined sorted data. The overall time complexity must be O(log(m+n)).

Example: nums1 = [1,3], nums2 = [2] → 2.0


------------------------------------------------------------------------------

10. Regular Expression Matching

Given an input string and a pattern containing '.' and '*', implement full-string matching. A dot matches any single character, and an asterisk allows the preceding element to occur zero or more times.

Example: s = "aab", p = "c*a*b" → true


------------------------------------------------------------------------------

23. Merge k Sorted Lists

You are given an array of k linked-list heads, with each list sorted in ascending order. Merge all lists into one sorted linked list and return its head.

Example: lists = [[1,4,5],[1,3,4],[2,6]] → [1,1,2,3,4,4,5,6]


------------------------------------------------------------------------------

25. Reverse Nodes in k-Group

Given the head of a linked list, reverse its nodes in groups of k and return the modified list. Nodes in a final group smaller than k must remain in their original order.

Example: head = [1,2,3,4,5], k = 2 → [2,1,4,3,5]


------------------------------------------------------------------------------

32. Longest Valid Parentheses

Given a string containing only opening and closing parentheses, return the length of the longest contiguous substring that forms a valid parentheses sequence.

Example: s = ")()())" → 4


------------------------------------------------------------------------------

37. Sudoku Solver

Complete a partially filled 9 by 9 Sudoku board by filling empty cells. Each row, column and 3 by 3 sub-box must contain digits 1 through 9 exactly once. The puzzle has one unique solution.

Example: A partially completed valid Sudoku board → the same board completed consistently


------------------------------------------------------------------------------

41. First Missing Positive

Given an unsorted integer array, find the smallest positive integer that does not appear in it. The algorithm must run in O(n) time and use constant extra space.

Example: nums = [3,4,-1,1] → 2


------------------------------------------------------------------------------

42. Trapping Rain Water

Given an array of non-negative heights representing an elevation map, calculate how much rainwater can be trapped between the bars after raining.

Example: height = [0,1,0,2,1,0,1,3,2,1,2,1] → 6


------------------------------------------------------------------------------

44. Wildcard Matching

Given a string and a pattern containing '?' and '*', determine whether the entire string matches the pattern. '?' matches one character, while '*' matches any sequence of characters, including an empty sequence.

Example: s = "adceb", p = "*a*b" → true


------------------------------------------------------------------------------

51. N-Queens

Place n queens on an n by n chessboard so that no two queens attack each other. Return all distinct board arrangements that satisfy the row, column and diagonal restrictions.

Example: n = 4 → two distinct board arrangements


------------------------------------------------------------------------------

65. Valid Number

Given a string, determine whether it represents a valid decimal number. The accepted syntax may include signs, decimal points and scientific notation with an exponent, subject to the problem's formatting rules.

Example: s = "-90E3" → true


------------------------------------------------------------------------------

68. Text Justification

Given an array of words and a maximum line width, format the text so each line has exactly that width. Distribute spaces as evenly as possible between words, placing extra spaces in the leftmost gaps; the final line is left-justified.

Example: words = ["This","is","an","example","of","text","justification."], maxWidth = 16 → fully justified lines


------------------------------------------------------------------------------

72. Edit Distance

Given two strings, find the minimum number of single-character operations needed to transform the first string into the second. The allowed operations are insertion, deletion and replacement.

Example: word1 = "horse", word2 = "ros" → 3


------------------------------------------------------------------------------

76. Minimum Window Substring

Given strings s and t, find the shortest substring of s that contains every character of t with the required multiplicity. Return an empty string if no such window exists.

Example: s = "ADOBECODEBANC", t = "ABC" → "BANC"


------------------------------------------------------------------------------

84. Largest Rectangle in Histogram

Given an array of non-negative bar heights, find the largest rectangular area that can be formed using consecutive bars in the histogram.

Example: heights = [2,1,5,6,2,3] → 10


------------------------------------------------------------------------------

85. Maximal Rectangle

Given a binary matrix of '0' and '1' characters, find the largest rectangle containing only '1' cells and return its area.

Example: matrix = [[1,0,1,0,0],[1,0,1,1,1],[1,1,1,1,1],[1,0,0,1,0]] → 6


------------------------------------------------------------------------------

124. Binary Tree Maximum Path Sum

Given the root of a binary tree, find the maximum sum of values along any non-empty path. A path may start and end at any nodes, but it must follow parent-child connections without revisiting nodes.

Example: root = [1,2,3] → 6


------------------------------------------------------------------------------

126. Word Ladder II

Given a begin word, an end word and a dictionary, return every shortest transformation sequence from the begin word to the end word. Each step changes exactly one character, and every intermediate word must exist in the dictionary.

Example: beginWord = "hit", endWord = "cog" → all shortest valid sequences


------------------------------------------------------------------------------

127. Word Ladder

Given a begin word, an end word and a dictionary, find the length of the shortest transformation sequence. Each step changes exactly one letter, and every intermediate word must be in the dictionary. Return zero if no sequence exists.

Example: beginWord = "hit", endWord = "cog" → 5


------------------------------------------------------------------------------

140. Word Break II

Given a string and a dictionary of words, insert spaces to form every possible sentence in which each segment is a dictionary word. Return all valid sentences.

Example: s = "catsanddog", wordDict = ["cat","cats","and","sand","dog"] → ["cats and dog","cat sand dog"]


------------------------------------------------------------------------------

149. Max Points on a Line

Given an array of points on a two-dimensional plane, return the maximum number of points that lie on the same straight line.

Example: points = [[1,1],[2,2],[3,3]] → 3


------------------------------------------------------------------------------

174. Dungeon Game

A knight must travel from the top-left to the bottom-right of a dungeon grid, moving only right or down. Each cell changes the knight's health by its value. Find the minimum initial health required to ensure health never falls to zero or below.

Example: dungeon = [[-2,-3,3],[-5,-10,1],[10,30,-5]] → 7


------------------------------------------------------------------------------

188. Best Time to Buy and Sell Stock IV

Given an array of stock prices and an integer k, find the maximum profit achievable with at most k buy-and-sell transactions. You must sell before buying again.

Example: k = 2, prices = [3,2,6,5,0,3] → 7


------------------------------------------------------------------------------

212. Word Search II

Given a character grid and a list of words, find every word that can be formed by sequentially adjacent cells. A cell may be used only once in a word, and adjacency is horizontal or vertical.

Example: board containing letters and words ["oath","pea","eat","rain"] → ["eat","oath"]


------------------------------------------------------------------------------

218. The Skyline Problem

Given buildings represented by left position, right position and height, return the critical points that describe the outline of their combined skyline when viewed from a distance.

Example: buildings = [[2,9,10],[3,7,15],[5,12,12]] → critical skyline points


------------------------------------------------------------------------------

239. Sliding Window Maximum

Given an integer array and a window size k, return the maximum value in every contiguous window of length k as the window moves from left to right.

Example: nums = [1,3,-1,-3,5,3,6,7], k = 3 → [3,3,5,5,6,7]


------------------------------------------------------------------------------

273. Integer to English Words

Given a non-negative integer, convert it into its English words representation. The output should use standard grouping by thousands and the required number words.

Example: num = 123 → "One Hundred Twenty Three"


------------------------------------------------------------------------------

295. Find Median from Data Stream

Design a data structure that receives integers one at a time and can return the median of all values received so far. It must support adding a number and retrieving the median efficiently.

Example: addNum(1), addNum(2), findMedian() → 1.5


------------------------------------------------------------------------------

301. Remove Invalid Parentheses

Given a string containing parentheses and other characters, remove the minimum number of parentheses to make the string valid. Return all distinct valid results obtainable with that minimum number of removals.

Example: s = "()())()" → ["(())()","()()()"]


------------------------------------------------------------------------------

312. Burst Balloons

Given balloons with numeric values, burst them in an order that maximizes the coins collected. Bursting a balloon earns the product of its value and the values of its current adjacent balloons; missing neighbors count as 1.

Example: nums = [3,1,5,8] → 167


------------------------------------------------------------------------------

315. Count of Smaller Numbers After Self

Given an integer array, return an array where each position contains the number of elements to its right that are strictly smaller than the value at that position.

Example: nums = [5,2,6,1] → [2,1,1,0]


------------------------------------------------------------------------------

329. Longest Increasing Path in a Matrix

Given an integer matrix, find the length of the longest path consisting of strictly increasing values. From a cell, you may move up, down, left or right, but not diagonally or outside the matrix.

Example: matrix = [[9,9,4],[6,6,8],[2,1,1]] → 4


------------------------------------------------------------------------------

332. Reconstruct Itinerary

Given airline tickets represented by departure and arrival airport codes, reconstruct an itinerary that uses every ticket exactly once and starts at the specified airport. If multiple valid itineraries exist, return the lexicographically smallest one.

Example: tickets = [[JFK,SFO],[JFK,ATL],[SFO,ATL],[ATL,JFK],[ATL,SFO]] → lexicographically smallest valid itinerary


------------------------------------------------------------------------------

336. Palindrome Pairs

Given a list of unique words, find all pairs of distinct indices whose concatenation forms a palindrome. Return every valid ordered pair.

Example: words = ["abcd","dcba","lls","s","sssll"] → [[0,1],[1,0],[3,2],[2,4]]


------------------------------------------------------------------------------

354. Russian Doll Envelopes

Each envelope has a width and height. Determine the maximum number of envelopes that can be nested, where both dimensions of an inner envelope must be strictly smaller than those of the outer envelope.

Example: envelopes = [[5,4],[6,4],[6,7],[2,3]] → 3


------------------------------------------------------------------------------

403. Frog Jump

A frog starts on the first stone in a river and must reach the final stone. Its first jump is one unit, and each later jump must be one unit longer, equal, or one unit shorter than its previous jump. Determine whether it can reach the last stone.

Example: stones = [0,1,3,5,6,8,12,17] → true


------------------------------------------------------------------------------

410. Split Array Largest Sum

Given an array of non-negative integers and an integer k, split the array into k non-empty contiguous subarrays. Minimize the largest sum among the resulting subarrays.

Example: nums = [7,2,5,10,8], k = 2 → 18


------------------------------------------------------------------------------

420. Strong Password Checker

Given a password string, calculate the minimum number of edits required to make it strong. A strong password must satisfy the required length range, include lowercase, uppercase and digit characters, and avoid three identical consecutive characters.

Example: A password missing required character types or containing long repeated runs → minimum edits needed


------------------------------------------------------------------------------

432. All O`one Data Structure

Design a data structure that stores string keys with integer counts. Support incrementing and decrementing a key and retrieving a key with the current maximum or minimum count, with each operation in constant time.

Example: inc("hello"), inc("hello"), getMaxKey() → "hello"


------------------------------------------------------------------------------

440. K-th Smallest in Lexicographical Order

Given positive integers n and k, consider all integers from 1 through n ordered lexicographically by their decimal representations. Return the kth number in that ordering.

Example: n = 13, k = 2 → 10


------------------------------------------------------------------------------

460. LFU Cache

Design a cache with a fixed capacity that evicts the least frequently used key when full. If multiple keys have the same frequency, evict the least recently used among them. Support retrieval and insertion in O(1) average time.

Example: capacity = 2; access and insert keys so the least-frequently-used entry is evicted


------------------------------------------------------------------------------

480. Sliding Window Median

Given an integer array and a window size k, move a window across the array and return the median of the values inside each window.

Example: nums = [1,3,-1,-3,5,3,6,7], k = 3 → [1,-1,-1,3,5,6]


------------------------------------------------------------------------------

514. Freedom Trail

A circular ring contains letters and a key string must be spelled by rotating the ring and pressing the selected letter. Each rotation may move clockwise or counterclockwise. Return the minimum total rotation steps plus button presses needed to spell the key.

Example: ring = "godding", key = "gd" → 4


------------------------------------------------------------------------------

546. Remove Boxes

Given a row of colored boxes, remove contiguous groups of the same color to earn points equal to the square of the number of boxes removed in that move. Find the maximum score obtainable by removing all boxes.

Example: boxes = [1,3,2,2,2,3,4,3,1] → 23


------------------------------------------------------------------------------

552. Student Attendance Record II

A student is eligible for an attendance award if the record contains fewer than two absences and never has three or more consecutive late days. Given n, count the eligible attendance records of length n.

Example: n = 2 → 8


------------------------------------------------------------------------------

632. Smallest Range Covering Elements from K Lists

Given k sorted integer lists, choose the smallest inclusive range that contains at least one number from every list. If multiple ranges have the same width, use the problem's tie-breaking rule.

Example: nums = [[4,10,15,24,26],[0,9,12,20],[5,18,22,30]] → [20,24]


------------------------------------------------------------------------------

664. Strange Printer

A printer prints a string using turns, and in each turn it can print a sequence of identical characters over a chosen interval, overwriting existing characters. Find the minimum number of turns needed to print the target string.

Example: s = "aaabbb" → 2


------------------------------------------------------------------------------

679. 24 Game

Given four numbers, determine whether arithmetic operations +, -, *, and /, with parentheses and each number used exactly once, can produce the value 24.

Example: cards = [4,1,8,7] → true


------------------------------------------------------------------------------

689. Maximum Sum of 3 Non-Overlapping Subarrays

Given an integer array and a positive window length k, find three non-overlapping subarrays of length k whose total sum is maximum. Return their starting indices in lexicographically smallest order when tied.

Example: nums = [1,2,1,2,6,7,5,1], k = 2 → [0,3,5]


------------------------------------------------------------------------------

715. Range Module

Design a data structure that tracks a set of real-number intervals. Support adding a range, removing a range and querying whether every point in a requested range is currently tracked.

Example: addRange(10,20), queryRange(10,14) → true


------------------------------------------------------------------------------

726. Number of Atoms

Given a chemical formula containing element symbols, parentheses and numeric multipliers, return a canonical count of every atom, sorted by element name and formatted with counts greater than one.

Example: formula = "K4(ON(SO3)2)2" → "K4N2O14S4"


------------------------------------------------------------------------------

727. Minimum Window Subsequence

Given strings s1 and s2, find the shortest substring of s1 in which s2 appears as a subsequence. If multiple windows have the same length, return the leftmost one.

Example: S = "abcdebdde", T = "bde" → "bcde"


------------------------------------------------------------------------------

730. Count Different Palindromic Subsequences

Given a string, count the distinct non-empty palindromic subsequences it contains. Return the count modulo 1,000,000,007.

Example: s = "bccb" → 6


------------------------------------------------------------------------------

753. Cracking the Safe

Given n and k, construct a shortest string that contains every possible length-n sequence over an alphabet of k digits as a substring. Return any valid sequence.

Example: n = 2, k = 2 → a sequence containing 00, 01, 10 and 11


------------------------------------------------------------------------------

778. Swim in Rising Water

Given an n by n grid of elevations, find the minimum water level at which a path exists from the top-left to the bottom-right. Movement is allowed between adjacent cells when the water level is at least both elevations.

Example: grid = [[0,2],[1,3]] → 3


------------------------------------------------------------------------------

793. Preimage Size of Factorial Zeroes Function

For a non-negative integer k, count how many non-negative integers x produce exactly k trailing zeroes in x factorial.

Example: k = 0 → 5


------------------------------------------------------------------------------

827. Making A Large Island

Given a binary grid representing water and land, you may change at most one water cell into land. Return the largest island area possible after the change. Islands connect horizontally and vertically.

Example: grid = [[1,0],[0,1]] → 3


------------------------------------------------------------------------------

834. Sum of Distances in Tree

Given a connected undirected tree with n nodes, return an array where each position contains the sum of distances from that node to every other node.

Example: n = 6 with edges forming a tree → distance-sum for each node


------------------------------------------------------------------------------

871. Minimum Number of Refueling Stops

A car starts with a given amount of fuel and must reach a target distance. Gas stations along the route provide specified amounts of fuel. Return the minimum number of stops required, or -1 if the target cannot be reached.

Example: target = 100, startFuel = 10, stations = [[10,60],[20,30],[30,30],[60,40]] → 2


------------------------------------------------------------------------------

887. Super Egg Drop

Given k identical eggs and a building with n floors, determine the minimum number of moves needed in the worst case to identify the highest floor from which an egg can be dropped without breaking.

Example: k = 2, n = 100 → 14


------------------------------------------------------------------------------

895. Maximum Frequency Stack

Design a stack-like data structure that supports pushing values and popping the value with the highest frequency. If several values share the highest frequency, pop the one most recently pushed among them.

Example: push(5), push(7), push(5), push(7), push(4), push(5), pop() → 5


------------------------------------------------------------------------------

902. Numbers At Most N Given Digit Set

Given a set of allowed decimal digits and a positive integer n, count how many positive integers less than or equal to n can be formed using only those digits. Digits may be reused.

Example: digits = ["1","3","5","7"], n = 100 → 20


------------------------------------------------------------------------------

913. Cat and Mouse

Two players move a mouse and a cat on an undirected graph, taking alternating turns. The mouse wins by reaching the hole, the cat wins by catching the mouse, and the game may draw. Determine the outcome assuming optimal play.

Example: graph = [[2,5],[3],[0,4,5],[1,4,5],[2,3],[0,2,3]] → game outcome


------------------------------------------------------------------------------

968. Binary Tree Cameras

Place cameras on nodes of a binary tree. A camera monitors its node, its parent and its immediate children. Return the minimum number of cameras needed to monitor every node.

Example: root = [0,0,null,0,0] → 1


------------------------------------------------------------------------------

980. Unique Paths III

Given a grid with a start cell, an end cell, empty cells and obstacles, count all paths from start to end that visit every non-obstacle cell exactly once.

Example: grid = [[1,0,0,0],[0,0,0,0],[0,0,2,-1]] → 2


------------------------------------------------------------------------------

992. Subarrays with K Different Integers

Given an integer array and k, count the contiguous subarrays that contain exactly k distinct values.

Example: nums = [1,2,1,2,3], k = 2 → 7


------------------------------------------------------------------------------

995. Minimum Number of K Consecutive Bit Flips

Given a binary array and an integer k, you may flip every bit in any contiguous subarray of length k. Return the minimum number of flips needed to make every bit 1, or -1 if impossible.

Example: nums = [0,1,0], k = 1 → 2


------------------------------------------------------------------------------

1000. Minimum Cost to Merge Stones

Given piles of stones in a row and an integer k, merge exactly k consecutive piles into one pile at a time. The cost of a merge is the total number of stones in those piles. Return the minimum total cost to merge all piles into one, or -1 if impossible.

Example: stones = [3,2,4,1], k = 2 → 20


------------------------------------------------------------------------------

1028. Recover a Tree From Preorder Traversal

A binary tree is encoded by a preorder traversal string. Each node value is preceded by dashes indicating its depth. Reconstruct the tree from this traversal and return its root.

Example: traversal = "1-2--3--4-5--6--7" → reconstructed tree


------------------------------------------------------------------------------

1044. Longest Duplicate Substring

Given a string, find any longest substring that appears at least twice. The repeated occurrences may overlap. Return an empty string if no duplicate substring exists.

Example: s = "banana" → "ana"


------------------------------------------------------------------------------

1095. Find in Mountain Array

A mountain array strictly increases to one peak and then strictly decreases. Given a target and an interface that retrieves array values, find the target's smallest index while minimizing value access calls.

Example: mountainArr = [1,2,3,4,5,3,1], target = 3 → 2


------------------------------------------------------------------------------

1125. Smallest Sufficient Team

Given required skills and a list of people, each with a subset of those skills, select the smallest group of people whose combined skills cover every required skill. Return their indices.

Example: req_skills = ["java","nodejs","reactjs"] → indices of a minimum sufficient team


------------------------------------------------------------------------------

1153. String Transforms Into Another String

Given two strings of equal length, determine whether one can be transformed into the other by repeatedly replacing every occurrence of one character with another character. A replacement changes all occurrences of the selected character at once.

Example: str1 = "aabcc", str2 = "ccdee" → true


------------------------------------------------------------------------------

1192. Critical Connections in a Network

Given an undirected connected network, find all critical connections. A critical connection is an edge whose removal would make the network disconnected.

Example: n = 4, connections = [[0,1],[1,2],[2,0],[1,3]] → [[1,3]]


------------------------------------------------------------------------------

1210. Minimum Moves to Reach Target with Rotations

A two-cell snake moves through an n by n grid. It may move right, down or rotate when the required cells are empty. Return the minimum number of moves needed to reach the target position, or -1 if impossible.

Example: A grid with open cells along a valid route → minimum moves to target


------------------------------------------------------------------------------

1235. Maximum Profit in Job Scheduling

Given jobs with start times, end times and profits, choose a subset of non-overlapping jobs to maximize total profit. A job may begin when another job ends.

Example: startTime = [1,2,3,3], endTime = [3,4,5,6], profit = [50,10,40,70] → 120


------------------------------------------------------------------------------

1240. Tiling a Rectangle with the Fewest Squares

Given a rectangle's height and width, cover it completely using squares whose sides are integer lengths. Return the minimum number of squares required.

Example: n = 2, m = 3 → 3


------------------------------------------------------------------------------

1278. Palindrome Partitioning III

Given a string and an integer k, divide the string into exactly k non-empty contiguous substrings. Change as few characters as possible so every resulting substring is a palindrome.

Example: s = "abc", k = 2 → 1


------------------------------------------------------------------------------

1293. Shortest Path in a Grid with Obstacles Elimination

Given a grid with empty cells and obstacles, find the shortest path from the top-left to the bottom-right. You may eliminate up to k obstacles along the path and may move in four directions.

Example: grid = [[0,0,0],[1,1,0],[0,0,0]], k = 1 → shortest valid path length


------------------------------------------------------------------------------

1340. Jump Game V

Given an array of heights and a maximum distance d, start at any index and jump left or right at most d positions. A jump is allowed only to a strictly lower height, and no intervening position may be as high as the starting position. Return the maximum number of indices that can be visited.

Example: arr = [6,4,14,6,8,13,9,7,10,6,12], d = 2 → 4


------------------------------------------------------------------------------

1359. Count All Valid Pickup and Delivery Options

There are n orders, each with a pickup and a delivery event. Count the valid sequences in which every pickup occurs before its corresponding delivery.

Example: n = 2 → 6


------------------------------------------------------------------------------

1368. Minimum Cost to Make at Least One Valid Path in a Grid

Each cell in a grid contains an arrow pointing in one of four directions. Moving in the indicated direction costs nothing; changing a cell's arrow costs one. Find the minimum changes needed to create a valid path from the top-left to the bottom-right.

Example: grid = [[1,1,3],[3,2,2],[1,1,4]] → 0


------------------------------------------------------------------------------

1406. Stone Game III

Two players take turns removing one, two or three stones from the beginning of an array of values. Each player aims to maximize their total score. Determine the winner assuming optimal play, or report a tie.

Example: stoneValue = [1,2,3,7] → "Bob"


------------------------------------------------------------------------------

1444. Number of Ways of Cutting a Pizza

A rectangular pizza contains apples. Cut it into k pieces using horizontal or vertical cuts, and every piece must contain at least one apple. Return the number of valid ways modulo 1,000,000,007.

Example: pizza = ["A..","AAA","..."], k = 3 → number of valid cuts


------------------------------------------------------------------------------

1494. Parallel Courses II

Given course prerequisite relationships and a maximum number of courses that can be taken in one semester, find the minimum semesters needed to complete all courses. A course can be taken only after its prerequisites are completed.

Example: n = 4, relations = [[2,1],[3,1],[1,4]], k = 2 → 3


------------------------------------------------------------------------------

1547. Minimum Cost to Cut a Stick

Given a stick of a specified length and required cut positions, determine the minimum total cost to make all cuts. Each cut costs the length of the current stick segment being cut.

Example: n = 7, cuts = [1,3,4,5] → 16


------------------------------------------------------------------------------

1579. Remove Max Number of Edges to Keep Graph Fully Traversable

An undirected graph has edges usable by Alice, Bob or both. Remove as many edges as possible while ensuring both users can still traverse the entire graph using their allowed edges. Return the maximum removable count, or -1 if full traversal is impossible.

Example: n = 4 with shared and user-specific edges → maximum removable edges


------------------------------------------------------------------------------

1585. Check If String Is Transformable With Substring Sort Operations

Given two digit strings, determine whether one can be transformed into the other by repeatedly sorting selected substrings in ascending order. Each operation sorts the chosen substring without changing its length.

Example: s = "84532", t = "34852" → true


------------------------------------------------------------------------------

1632. Rank Transform of a Matrix

Given a matrix of integers, replace each value with its rank while preserving ordering relationships in every row and column. Equal values in the same connected row-column group must receive equal ranks.

Example: matrix = [[1,2],[3,4]] → [[1,2],[2,3]]


------------------------------------------------------------------------------

1671. Minimum Number of Removals to Make Mountain Array

Given an integer array, remove the fewest elements so the remaining sequence first strictly increases and then strictly decreases, with a non-empty increasing and decreasing portion.

Example: nums = [1,3,1] → 0


------------------------------------------------------------------------------

1697. Checking Existence of Edge Length Limited Paths

Given a weighted undirected graph and queries asking whether two nodes can be connected using only edges shorter than a specified limit, answer every query efficiently.

Example: n = 3, edges and threshold queries → boolean result for each query


------------------------------------------------------------------------------

1723. Find Minimum Time to Finish All Jobs

Given job durations and k workers, assign every job to exactly one worker so that the maximum total workload assigned to any worker is minimized.

Example: jobs = [3,2,3], k = 3 → 3


------------------------------------------------------------------------------

1751. Maximum Number of Events That Can Be Attended II

Given events with start day, end day and value, attend at most k events. Events cannot overlap. Return the maximum total value obtainable.

Example: events = [[1,2,4],[3,4,3],[2,3,1]], k = 2 → 7


------------------------------------------------------------------------------

1857. Largest Color Value in a Directed Graph

A directed graph has a lowercase letter assigned to each node. Find the maximum number of occurrences of one color along any directed path. If the graph contains a cycle, return -1.

Example: colors = "abaca" with directed edges → 3


------------------------------------------------------------------------------

1883. Minimum Skips to Arrive at Meeting On Time

You travel through road segments with distances and a fixed speed. After each segment you normally rest until the next integer hour, but you may skip some rests. Find the minimum rests to skip to arrive by the deadline, or return -1.

Example: dist = [1,3,2], speed = 4, hoursBefore = 2 → 1


------------------------------------------------------------------------------

1931. Painting a Grid With Three Different Colors

Color every cell of an m by n grid using three colors so adjacent cells in the same row or column have different colors. Return the number of valid colorings modulo 1,000,000,007.

Example: m = 1, n = 1 → 3


------------------------------------------------------------------------------

1977. Number of Ways to Separate Numbers

Given a string of digits, count ways to split it into a sequence of positive integers that have no leading zero and are in non-decreasing order. Return the count modulo 1,000,000,007.

Example: num = "327" → 2


------------------------------------------------------------------------------

2050. Parallel Courses III

Given course durations and prerequisite relationships, determine the minimum time required to complete all courses when any number of courses can be taken simultaneously once prerequisites are complete.

Example: n = 3, relations = [[1,3],[2,3]], time = [3,2,5] → 8


------------------------------------------------------------------------------

2127. Maximum Employees to Be Invited to a Meeting

Each employee has one favourite colleague. Employees sit around a circular table, and each invited employee must sit next to their favourite. Return the maximum number of employees that can be invited.

Example: favorite = [2,2,1,2] → 3


------------------------------------------------------------------------------

2141. Maximum Running Time of N Computers

Given n computers and batteries with specified capacities, determine the maximum time all n computers can run simultaneously. Batteries may be swapped between computers at any time but cannot be recharged.

Example: n = 2, batteries = [3,3,3] → 4


------------------------------------------------------------------------------

2246. Longest Path With Different Adjacent Characters

Given a rooted tree and a string assigning a character to each node, find the longest path in which every pair of adjacent nodes has different characters. The path may start and end at any nodes.

Example: parent = [-1,0,0,1,1,2], s = "abacbe" → 3


------------------------------------------------------------------------------

2322. Minimum Score After Removals on a Tree

Given a tree whose nodes have integer values, remove two edges to create three connected components. Compute the XOR of each component's values and minimize the difference between the maximum and minimum of the three XOR values.

Example: nums and tree edges → minimum possible XOR score difference


------------------------------------------------------------------------------

2392. Build a Matrix With Conditions

Given integers 1 through k and separate row and column ordering constraints, construct a k by k matrix placing each number once so all constraints are satisfied. Return an empty matrix if the constraints are contradictory.

Example: k = 3 with compatible ordering constraints → a valid 3×3 matrix


------------------------------------------------------------------------------

2407. Longest Increasing Subsequence II

Given an integer array and a positive bound k, find the length of the longest strictly increasing subsequence where the difference between every pair of consecutive selected values is at most k.

Example: nums = [4,2,1,4,3,4,5,8,15], k = 3 → 5


------------------------------------------------------------------------------

2444. Count Subarrays With Fixed Bounds

Given an integer array and two boundary values minK and maxK, count contiguous subarrays whose minimum equals minK and maximum equals maxK.

Example: nums = [1,3,5,2,7,5], minK = 1, maxK = 5 → 2


------------------------------------------------------------------------------

2463. Minimum Total Distance Traveled

Given robot positions and factory positions with repair capacities, assign every robot to a factory so all robots are repaired and the sum of travel distances is minimized.

Example: robot = [0,4,6], factories = [[2,2],[6,2]] → minimum total distance
