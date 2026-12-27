# Write a function that returns a closure (e.g., a function that generates custom multipliers).

def make_multiplier(factor):
    def multiply(n):
        return n * factor
    return multiply
times_three = make_multiplier(3)

print(times_three(10))
