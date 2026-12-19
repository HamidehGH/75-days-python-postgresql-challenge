-- Find all users who have assigned tasks that are past their due date and not yet completed.

SELECT u.full_name , t.title, t.due_date
FROM users u
JOIN tasks t ON u.user_id = t.assigned_to
WHERE t.status != 'Completed' AND t.due_date < CURRENT_DATE;