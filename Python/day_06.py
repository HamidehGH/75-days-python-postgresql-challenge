# Use itertools.groupby to group a sorted list of numbers into “Evens” and “Odds”.

from itertools import groupby

numbers = [1, 2, 3, 4, 5, 6]
sorted_numbers = sorted(numbers, key=lambda x : x % 2)
grouped = {k: list(v) for k, v in groupby(sorted_numbers, key=lambda x: "Even" if x % 2 == 0 else "Odd")}
print(grouped)
