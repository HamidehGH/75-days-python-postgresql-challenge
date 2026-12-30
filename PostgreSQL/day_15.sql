-- Rank users within each tenant based on when they were created (earliest user gets rank 1).

SELECT full_name, tenant_id, created_at,
RANK() OVER (PARTITION BY tenant_id ORDER BY created_at ASC) as rank
FROM users;
