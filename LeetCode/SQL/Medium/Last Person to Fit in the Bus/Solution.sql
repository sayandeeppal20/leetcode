# Write your MySQL query statement below
with new_table as (select *, sum(weight) 
        over (order by turn) as total_weight from queue)

select person_name from new_table where total_weight <= 1000 order by total_weight desc limit 1