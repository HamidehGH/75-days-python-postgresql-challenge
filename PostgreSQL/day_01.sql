-- List all tenants and the count of their active users. If a tenant has no users, show 0.
SELECT t.name, COUNT(u.user_id) AS user_count
FROM tenants t 
LEFT JOIN users u ON t.tenant_id=u.tenant_id
GROUP BY t.tenant_id , t.name;

-- Note: 
-- If you use JOIN, it won't show the 0 for tenants that does not have any user.
-- Using COUNT(*) counts the NULL row and returns 1 instead of 0.

