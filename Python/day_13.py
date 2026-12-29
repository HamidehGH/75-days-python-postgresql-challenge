# Use Set operations (|, &, -) to find unique users, common users, and disjoint users across 3 different lists.

set1, set2, set3 = {1, 2, 3}, {3, 4, 5}, {5, 6, 1, 3}
unique_all = set1 | set2 | set3  # Union
common_all = set1 & set2 & set3  # Intersection 
only_in_1 = set1 - set2 - set3   # Difference

print(unique_all)
print(common_all)
print(only_in_1)
