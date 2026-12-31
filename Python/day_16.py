# Regex: Write a pattern to extract all valid email addresses from a messy block of text.

import re
text = "Contact admin@mail.com or support@company.org."
emails = re.findall(r'[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-]+' , text)

print(emails)