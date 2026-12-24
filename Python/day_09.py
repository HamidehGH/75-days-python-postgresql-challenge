# Write a custom sorting algorithm using key: Sort a list of dictionaries by a deeply nested key.

users = [{'user':{'age':25}}, {'user':{'age':20}}, {'user':{'age':30}}]

sorted_users = sorted(users, key = lambda x: x['user']['age'])

print(sorted_users)