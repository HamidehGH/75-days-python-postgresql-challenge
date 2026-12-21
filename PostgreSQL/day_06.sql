-- Find the tenant with the highest number of completed tasks.

SELECT t.name, COUNT(tsk.task_id) as completed_count
FROM tenants t
JOIN projects p ON t.tenant_id = p.tenant_id
JOIN tasks tsk ON p.project_id = tsk.project_id
WHERE tsk.status = 'Completed'
GROUP BY t.name
ORDER BY completed_count DESC
LIMIT 1;