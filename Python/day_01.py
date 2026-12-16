# Write a list comprehension that completely flattens a deeply nested 2D list.

numbers = [[1,2],[3,4],[5,6,7]]

def flatten_list(numbers:list) -> list:
    flattened = [item for sublist in numbers for item in sublist]
    return flattened

print(flatten_list(numbers))
