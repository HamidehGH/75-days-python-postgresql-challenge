# Use map and filter alongside lambda to extract all numbers greater than 50 from a mixed-type list.

mixed_list = [10, "hello", 60, 20.5, [1, 2], 100]
# Filter numbers, map to float (unifying type), filter > 50
result = list(filter(lambda x: x > 50, map(float, filter(lambda x: isinstance(x, (int, float)), mixed_list))))

print(result)