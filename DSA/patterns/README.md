# DSA Problem-Solving Patterns

Use these patterns to recognize a reusable approach before writing code.

| Pattern | Use when | Typical complexity |
|---|---|---|
| [Two Pointers](two_pointers.md) | Sorted arrays, pair searches, palindromes, partitions | O(n), O(1) extra space |
| [Sliding Window](sliding_window.md) | Contiguous subarrays or substrings | O(n), O(k) extra space |
| [Fast and Slow Pointers](fast_slow_pointers.md) | Linked-list cycles or midpoint detection | O(n), O(1) extra space |
| [Merge Intervals](merge_intervals.md) | Overlapping ranges or scheduling | O(n log n), O(n) extra space |
| [Cyclic Sort](cyclic_sort.md) | Arrays contain a known range such as `1..n` | O(n), O(1) extra space |
| [Linked-List In-Place Reversal](reverse_linked_list.md) | A linked list or a section of it must be reversed | O(n), O(1) extra space |
| [Monotonic Stack](monotonic_stack.md) | Next/previous greater or smaller element | O(n), O(n) extra space |
| [Modified Binary Search](binary_search.md) | Search space is sorted or can be divided monotonically | O(log n), O(1) extra space |
| [Breadth-First Search](breadth_first_search.md) | Find shortest paths or process a graph/level in waves | O(V + E), O(V) extra space |
| [Depth-First Search and Backtracking](backtracking.md) | Explore combinations, permutations, or branching decisions | Usually exponential, O(depth) stack |
| [Heap and Top-K](heap_top_k.md) | Need K largest/smallest or streaming extremes | O(n log k), O(k) extra space |
| [K-Way Merge](k_way_merge.md) | Merge several sorted lists or streams | O(n log k), O(k) extra space |
| [Dynamic Programming](dynamic_programming.md) | Optimal substructure and overlapping subproblems | O(states), O(states) or O(smaller) space |
| [Trie](trie.md) | Prefix, word, or dictionary operations | O(total characters), O(total nodes) |
| [Union-Find](union_find.md) | Track and merge connected components | Nearly O(1) per operation with optimizations |

## Recognition checklist

1. Are input elements sorted or can they be sorted safely?
2. Is the answer a contiguous range or substring?
3. Are two positions moving through an ordered structure?
4. Does the problem involve cycles, intervals, or repeated state?
5. Can a choice at each step produce branches that need evaluation?
6. Can the result be built from smaller subproblems?
7. Do we need the next/previous greater or smaller value?
8. Are K largest, smallest, or closest values requested?

For every solution, state the time complexity and the extra space complexity.
