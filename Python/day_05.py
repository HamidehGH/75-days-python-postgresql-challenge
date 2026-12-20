# Use itertools.combinations to find every pair of numbers in a list that sums to a specific target number.

from itertools import combinations

numbers, target = [1,2,3,4,5], 6

pairs = [pair for pair in combinations(numbers,2) if sum(pair) == target]

print(pairs)