-- Concatenate Project Name and Tenant Name into a single column called "Project Identifier" (e.g., "Acme Corp - Website Redesign").

SELECT t.name || ' - ' || p.name AS project_identifier
FROM tenants t 
JOIN projects p ON t.tenant_id = p.tenant_id;