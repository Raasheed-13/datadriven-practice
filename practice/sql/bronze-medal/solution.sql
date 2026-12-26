SELECT
  distinct amount
FROM (
  SELECT
    amount,
    DENSE_RANK() OVER (ORDER BY amount DESC) AS t
  FROM cloud_costs
) AS r
WHERE t <= 3
ORDER BY amount DESC
