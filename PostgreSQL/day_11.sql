-- Calculate the number of days remaining for every 'Active' subscription until it expires.

SELECT end_date - CURRENT_DATE as remaining_days
FROM subscriptions
WHERE status = 'Active';