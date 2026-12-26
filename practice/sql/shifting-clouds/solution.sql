select svc_name,bill_date,amount,(amount - lag(amount) over(partition by svc_name order by bill_date rows between 1 preceding and current row))as price_change  from cloud_costs;
