-- Find projects created in the last quarter of the year (October, November, December), regardless of the year.

SELECT *
FROM projects
WHERE EXTRACT(MONTH FROM created_at) IN (10,11,12);