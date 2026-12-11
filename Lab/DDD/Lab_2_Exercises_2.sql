SELECT did, COUNT(eid) as 'no of employees'
from works
group by did

select did as 'dept name', count (eid) as 'no of employees'
from works
group by did

select did
from works
group by did
having count (eid) > 2

select did as 'dept name',count(eid)as'no of employees'
from works
group by did 
having count(eid)>2
order by count(eid)ASC