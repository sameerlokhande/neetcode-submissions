-- Write your query below
select s.name 
from sales_person s
left join orders o
on o.sales_id=s.sales_id
AND o.com_id IN (SELECT com_id FROM Company WHERE name = 'CRIMSON')
WHERE o.order_id IS NULL;