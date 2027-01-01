-- Identify the most recent activity log for every user. Show User Name, Action, and Timestamp.

WITH LatestLog AS (
    SELECT user_id, action, timestamp,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY timestamp DESC) as rn
    FROM activity_logs
)
SELECT u.full_name, l.action, l.timestamp
FROM users u
JOIN LatestLog l ON u.user_id = l.user_id
WHERE l.rn = 1;