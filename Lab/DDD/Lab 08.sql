--Exercise 1

select eid,ename,salary
from emp
where salary > (select salary from emp where ename = 'Lakmal')

select eid, ename, salary
from emp
where salary = (select MIN(salary) from emp)

Select did
from dept
where budget > (select AVG(salary) from emp);


select eid, ename, salary
from emp
where salary <> (select AVG(salary) from emp);


select eid, ename, salary
from emp
where salary < (select salary from emp where eid = (select managerId from dept WHERE did = 'ITSD'));

--Exercise 2

select e.eid, e.ename, e.salary
from emp e, works w
where e.eid = w.eid AND w.did IN (select did from dept where budget >= 1000000)


select e.eid, e.ename, e.salary
from emp e, works w
where e.eid = w.eid
AND w.did NOT IN (select did from dept where did IN ('Academic', 'Admin'));


select e.eid, e.ename, e.salary
from emp e, works w
where e.eid = w.eid
AND e.salary > ALL (select salary from emp where did = (select did from dept where did = 'Admin'));

select e.eid, e.ename, e.salary
from emp e, works w
where e.eid = w.eid
AND e.salary > ANY (select salary from emp where did = (select did from dept where did = 'Finance'));

select w.did
from works w
where w.did NOT IN (select w.did from works w, emp e where w.eid = e.eid
    group by w.did
    having MIN(e.salary) < 30000
);