-- List users who have never logged in (no entry in activity_logs).

SELECT u.full_name
FROM users u
LEFT JOIN activity_logs a ON u.user_id = a.user_id
WHERE a.log_id IS NULL;
