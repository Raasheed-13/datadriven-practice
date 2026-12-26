WITH cte AS(SELECT DATE(first_at) AS error_date,  COUNT(*) AS error_count  FROM err_tracks GROUP BY DATE(first_at))
SELECT  error_date,error_count,
lag(error_count,1) OVER(ORDER BY error_date) as prev_count,
error_count - lag(error_count,1) OVER(ORDER BY error_date) as day_over_day_change
FROM cte;
