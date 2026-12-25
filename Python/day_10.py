# Write a custom sort: Sort a list of strings based on the number of vowels they contain.

words = ["Air", "Hello", "World", "Beautiful", "Day"]

sorted_words = sorted(words, key=lambda w: sum(1 for c in w.lower() if c in 'aeuio'))

print(sorted_words)