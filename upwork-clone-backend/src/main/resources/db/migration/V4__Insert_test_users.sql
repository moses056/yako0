-- V4__Insert_test_users.sql

-- Insert test users into the users table
INSERT INTO users (email, password, first_name, last_name, account_enabled, account_locked, created_at, last_modified_at, last_login, verification_token)
VALUES
    ('john.doe@example.com', '$2b$12$wYRUVFvCBgb6eC9LVxsSwOXXl99NZHfeViO7njRUf0Yj0gPX1B7Dq', 'John', 'Doe', TRUE, FALSE, DEFAULT, NULL, NULL, NULL),
    ('jane.smith@example.com', '$2b$12$wYRUVFvCBgb6eC9LVxsSwOXXl99NZHfeViO7njRUf0Yj0gPX1B7Dq', 'Jane', 'Smith', TRUE, FALSE, DEFAULT, NULL, NULL, NULL),
    ('alice.jones@example.com', '$2b$12$wYRUVFvCBgb6eC9LVxsSwOXXl99NZHfeViO7njRUf0Yj0gPX1B7Dq', 'Alice', 'Jones', TRUE, FALSE, DEFAULT, NULL, NULL, NULL),
    ('bob.brown@example.com', '$2b$12$wYRUVFvCBgb6eC9LVxsSwOXXl99NZHfeViO7njRUf0Yj0gPX1B7Dq', 'Bob', 'Brown', TRUE, FALSE, DEFAULT, NULL, NULL, NULL),
    ('charlie.davis@example.com', '$2b$12$wYRUVFvCBgb6eC9LVxsSwOXXl99NZHfeViO7njRUf0Yj0gPX1B7Dq', 'Charlie', 'Davis', TRUE, FALSE, DEFAULT, NULL, NULL, NULL)
;

-- Assign role 'admin' to the first 5 users, 'client' to the next 20 users, and 'freelancer' to users starting from user 26
WITH ranked_users AS (
    SELECT id,
           ROW_NUMBER() OVER (ORDER BY id) AS rn -- Use appropriate ordering criteria
    FROM users
)
INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id
FROM ranked_users u
JOIN roles r ON (
        (u.rn <= 5 AND r.name = 'ROLE_ADMIN') OR
        (u.rn > 5 AND u.rn <= 25 AND r.name = 'ROLE_CLIENT') OR
        (u.rn > 25 AND r.name = 'ROLE_FREELANCER')  -- Assign ROLE_FREELANCER to users starting from 26
    )
WHERE u.rn <= (SELECT COUNT(*) FROM users);  -- Limit to the total number of users
