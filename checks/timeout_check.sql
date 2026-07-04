.headers on
.mode column

CREATE TEMP TABLE app_requests (
    request_id TEXT,
    request_time TEXT,
    endpoint TEXT,
    status_code INTEGER,
    duration_ms INTEGER,
    downstream TEXT
);

INSERT INTO app_requests VALUES
    ('REQ-10021', '2026-07-04 13:52:11', '/customer/search', 200, 1842, 'customer-profile-api'),
    ('REQ-10022', '2026-07-04 13:53:08', '/orders/recent', 200, 904, ''),
    ('REQ-10023', '2026-07-04 13:54:31', '/customer/search', 200, 2301, 'customer-profile-api'),
    ('REQ-10024', '2026-07-04 13:56:44', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10025', '2026-07-04 13:58:19', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10026', '2026-07-04 14:00:02', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10027', '2026-07-04 14:01:40', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10028', '2026-07-04 14:02:18', '/account/summary', 200, 1188, ''),
    ('REQ-10029', '2026-07-04 14:03:55', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10030', '2026-07-04 14:05:21', '/customer/search', 502, 12640, 'customer-profile-api'),
    ('REQ-10031', '2026-07-04 14:06:48', '/customer/search', 504, 30000, 'customer-profile-api'),
    ('REQ-10032', '2026-07-04 14:08:12', '/orders/recent', 200, 876, '');

SELECT
    request_id,
    request_time,
    endpoint,
    status_code,
    duration_ms,
    downstream
FROM app_requests
WHERE status_code = 504
   OR duration_ms >= 30000
ORDER BY request_time;

SELECT
    endpoint,
    status_code,
    COUNT(*) AS error_count
FROM app_requests
WHERE status_code >= 500
GROUP BY endpoint, status_code
ORDER BY error_count DESC;

SELECT
    endpoint,
    ROUND(AVG(duration_ms), 2) AS average_duration_ms,
    MAX(duration_ms) AS max_duration_ms,
    COUNT(*) AS request_count
FROM app_requests
GROUP BY endpoint
ORDER BY average_duration_ms DESC;
