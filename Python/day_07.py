# Use zip and enumerate to merge two arrays into a dict, but only for elements at even indices.

keys = ['a', 'b', 'c', 'd']
vals = [1, 2, 3, 4]
merged = {k: v for i, (k, v) in enumerate(zip(keys, vals)) if i % 2 == 0}
print(merged)
