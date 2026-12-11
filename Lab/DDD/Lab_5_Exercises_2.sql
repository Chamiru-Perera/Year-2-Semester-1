SELECT  *
FROM Movie

SELECT *
FROM MovieStar


SELECT *
FROM StarsIn 

SELECT *
FROM Theater


SELECT *
FROM Show


SELECT *
FROM Booking

--a
SELECT SI.starname
FROM Movie M,StarsIn SI
WHERE M.title=SI.movieTitle AND M.year = SI.movieYear AND M.DirectorName='Jon Watts'

--b
SELECT S.movieTitle,SUM(S.spectators)AS sum_of_spectators
FROM Show S,Theater T
WHERE T.theaterName=S.theaterName AND T.city='LA'
GROUP BY S.movieTitle

--c
SELECT B.custName
FROM Booking B
JOIN Show S 
   ON B.showId = S.showId
GROUP BY B.custName
HAVING COUNT(DISTINCT S.movieTitle) > 1;


--d
SELECT S.theaterName
FROM Show S
GROUP BY theaterName
HAVING SUM(S.ticketPrice*S.spectators)>50000


--e
SELECT b.custName
FROM Booking b
JOIN Show s ON b.showId = s.showId
GROUP BY b.custName
HAVING COUNT(DISTINCT s.theaterName) > 1;
