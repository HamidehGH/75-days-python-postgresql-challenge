-- Find users who have 'Manager' or 'Admin' in their role name (Case insensitive search).

SELECT full_name, role
FROM users
WHERE role ILIKE '%Manager%' OR role ILIKE '%Admin%';