-- Find the "Running Total" of project budgets for each tenant, ordered by project name.

SELECT t.name as tenant_name, p.name as project_name, p.budget,
SUM(p.budget) OVER (PARTITION BY t.tenant_id ORDER BY p.name) as running_total
FROM projects p
JOIN tenants t ON p.tenant_id = t.tenant_id;