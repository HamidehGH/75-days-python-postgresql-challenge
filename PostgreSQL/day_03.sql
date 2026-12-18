-- List the top 3 highest-paid subscriptions (Plan Name & Price) along with the Tenant Name.

SELECT t.name, s.plan_name, s.price
FROM subscriptions s  
JOIN tenants t ON s.tenant_id = t.tenant_id
ORDER BY s.price DESC
LIMIT 3;