WITH cte AS (
  SELECT
    *,
    ROW_NUMBER() OVER (
      PARTITION BY server_name, message
      ORDER BY log_timestamp
    ) AS rk,
    MAX(log_timestamp) over() AS m
  FROM server_logs
)

SELECT
  log_id,
  server_name,
  log_level,
  message,
  response_time_ms,
  log_timestamp
FROM cte
WHERE rk = 1
  AND log_timestamp >= m - INTERVAL 90 DAY
ORDER BY log_timestamp DESC
