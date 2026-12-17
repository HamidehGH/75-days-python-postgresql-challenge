# Write a dictionary comprehension that groups a list of words by their length.

words = ['sky', 'tree', 'apple', 'flower', 'joy']

def group_by_len(words: list) -> list:
    word_groups = {L: [i for i in words if len(i) == L] for L in set(map(len, words))}
    return word_groups

print(group_by_len(words))