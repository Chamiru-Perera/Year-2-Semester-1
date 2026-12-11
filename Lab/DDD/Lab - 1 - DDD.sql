-- a.
SELECT did
FROM works
GROUP BY did
HAVING COUNT(eid) < 3

-- b.
SELECT managerid, COUNT(did)
FROM dept
GROUP BY managerid
HAVING COUNT(did) > 1
ORDER BY COUNT(did) ASC

-- c.
SELECT age, AVG(salary)
from emp
GROUP BY age
HAVING AVG(salary) > 40000

-- d.
SELECT eid, COUNT(did)
FROM works
GROUP BY eid
having COUNT(did) > 2

-- e.
SELECT did
FROM dept
GROUP BY did
HAVING SUM(budget) > 1000000