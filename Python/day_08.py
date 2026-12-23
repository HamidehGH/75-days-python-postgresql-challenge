# Use any() and all() to verify if a matrix (list of lists) contains any negative numbers and if all rows sum to > 0.

matrix = [[1,2],[3,4],[5,-6]]

print(any(item < 0 for row in matrix for item in row))

print(all(sum(row) > 0 for row in matrix))
