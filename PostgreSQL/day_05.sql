-- Calculate the average difference between completed_at and due_date to determine how early or late tasks are completed.

SELECT AVG(completed_at::date - due_date) as avg_days_diff
FROM tasks
WHERE status = 'Completed';