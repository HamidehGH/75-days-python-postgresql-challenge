-- Format the created_at timestamp of users to look like "Mon, Jan 2nd, 2023"

SELECT TO_CHAR(created_at, 'Dy, Mon DDth, YYYY') as formatted_date
FROM users;