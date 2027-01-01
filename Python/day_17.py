# Regex: Validate a password string (must contain upper, lower, number, special char, and be 8+ length).

import re

pattern = r"^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
is_valid = bool(re.match(pattern, "StrongPass1!"))

print(is_valid)
