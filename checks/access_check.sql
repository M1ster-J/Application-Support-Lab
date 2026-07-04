.headers on
.mode column

CREATE TEMP TABLE users (
    username TEXT,
    account_status TEXT,
    department TEXT,
    last_login TEXT
);

INSERT INTO users VALUES
    ('j.smith', 'active', 'support', '2026-07-04 09:15:01'),
    ('a.johnson', 'active', 'support', '2026-07-04 08:54:11'),
    ('m.rivera', 'active', 'operations', '2026-07-04 08:22:45');

CREATE TEMP TABLE user_groups (
    username TEXT,
    group_name TEXT
);

INSERT INTO user_groups VALUES
    ('j.smith', 'customer_lookup_users'),
    ('j.smith', 'portal_users'),
    ('a.johnson', 'support_dashboard_users'),
    ('a.johnson', 'customer_lookup_users'),
    ('m.rivera', 'portal_users');

SELECT
    username,
    account_status
FROM users
WHERE username = 'j.smith';

SELECT
    username,
    group_name
FROM user_groups
WHERE username = 'j.smith'
ORDER BY group_name;

SELECT
    u.username,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM user_groups g
            WHERE g.username = u.username
              AND g.group_name = 'support_dashboard_users'
        )
        THEN 'HAS_ACCESS'
        ELSE 'MISSING_ACCESS'
    END AS support_dashboard_access
FROM users u
WHERE u.username = 'j.smith';
