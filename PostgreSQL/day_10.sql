-- List tasks that were completed on a weekend (Saturday or Sunday).

SELECT title
FROM tasks 
WHERE EXTRACT(DOW FROM completed_at) IN (0,6);