-- Find the total budget of all projects for tenants who have an 'Active' subscription.
SELECT SUM(p.budget) as total_budget
FROM tenants t 
JOIN projects p ON t.tenant_id = p.tenant_id
JOIN subscriptions s ON t.tenant_id = s.tenant_id
WHERE s.status = 'Active';