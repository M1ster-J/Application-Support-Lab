.headers on
.mode column

CREATE TEMP TABLE work_items (
    work_item_id TEXT,
    status TEXT,
    completed_at TEXT,
    owner TEXT
);

WITH RECURSIVE item_numbers(n) AS (
    SELECT 1
    UNION ALL
    SELECT n + 1 FROM item_numbers WHERE n < 139
)
INSERT INTO work_items
SELECT
    printf('WI-%03d', n),
    'completed',
    '2026-07-04 04:45:00',
    'support'
FROM item_numbers;

INSERT INTO work_items VALUES
    ('WI-140', 'completed', '2026-07-04 05:02:10', 'support'),
    ('WI-141', 'completed', '2026-07-04 05:03:44', 'support'),
    ('WI-142', 'completed', '2026-07-04 05:04:58', 'support');

SELECT
    COUNT(*) AS completed_before_cutoff
FROM work_items
WHERE status = 'completed'
  AND completed_at <= '2026-07-04 05:00:15';

SELECT
    COUNT(*) AS current_completed_count
FROM work_items
WHERE status = 'completed';

SELECT
    work_item_id,
    completed_at,
    owner
FROM work_items
WHERE status = 'completed'
  AND completed_at > '2026-07-04 05:00:15'
ORDER BY completed_at;
