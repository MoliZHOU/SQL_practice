select
staff_id,
date(payment_date) as one_day,
sum(amount),
count(*)
from payment
where amount != 0
group by staff_id, one_day
order by 3 desc