select 'inner_join' as join_type, count(*) as row_count from users u join ad_impressions a on u.user_id=a.user_id
union all
select 'left_join', count(*) from users u left join ad_impressions a on u.user_id=a.user_id
union all
select 'full_outer_join' , count(*) from users u full outer join ad_impressions a on u.user_id=a.user_id
