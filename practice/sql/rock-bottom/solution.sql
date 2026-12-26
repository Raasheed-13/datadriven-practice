SELECT svc_name,min_uptime
FROM 
  (
    SELECT 
    svc_name, min(uptime) as min_uptime ,
    dense_rank() OVER(order by min(uptime)) as rk
    FROM svc_health 
    group by svc_name
  ) a where rk<=10;
