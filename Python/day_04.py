# Use collections.defaultdict to create an adjacency list for a basic graph.

from collections import defaultdict

edges = [('A', 'B'), ('A', 'C'), ('B', 'D')]
graph = defaultdict(list)

for u , v in edges:
    graph[u].append(v)

print(graph)
    