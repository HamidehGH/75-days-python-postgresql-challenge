# Use collections.Counter to find the top 3 most frequent words in a multi-line string.
from collections import Counter

text = 'Today is a very good day and I am going to the park. \n Then I will come back home aand make dinner.'

top_three = Counter(text.split()).most_common(3)

print(top_three)