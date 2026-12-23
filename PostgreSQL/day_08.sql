-- Extract the domain name from the email addresses of all users (e.g., 'acme.com' from 'alice@acme.com').

SELECT email, SUBSTRING(email FROM POSITION('@' IN email) + 1 ) as domain
FROM users;
