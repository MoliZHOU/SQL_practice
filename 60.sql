select
customer_id,
date(payment_date),
avg(amount),
count(*)
from payment
where payment_date between '2020-04-28' and '2020-04-30 23:59'
group by customer_id, date(payment_date)
having count(*) > 1
order by avg(amount) desc