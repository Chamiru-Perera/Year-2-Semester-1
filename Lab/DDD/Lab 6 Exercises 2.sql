SELECT * FROM Movie;
SELECT * FROM MovieStar;
SELECT * FROM StarsIn;
SELECT * FROM Theater;
SELECT * FROM Show;

--a)

CREATE VIEW MovieTheaterCount AS
SELECT m.title, m.year, m.DirectorName, COUNT(s.theaterName) AS theater_count
FROM Movie m
LEFT JOIN Show s ON m.title = s.movieTitle
GROUP BY m.title, m.year, m.DirectorName;

--b)
CREATE VIEW TheaterMovieCount AS
SELECT t.theaterName, t.city, COUNT(s.movieTitle) AS movie_count
FROM Theater t
LEFT JOIN Show s ON t.theaterName = s.theaterName
GROUP BY t.theaterName, t.city;

--c)
CREATE FUNCTION GetStarMovieCount(@starName CHAR(25))
RETURNS INT
AS
BEGIN
    DECLARE @movieCount INT;
    
    SELECT @movieCount = COUNT(DISTINCT movieTitle)
    FROM StarsIn
    WHERE starname = @starName;
    
    RETURN ISNULL(@movieCount, 0);
END;

--d)
CREATE FUNCTION GetTheaterSpectators(@theaterName VARCHAR(20))
RETURNS INT
AS
BEGIN
    DECLARE @totalSpectators INT;
    
    SELECT @totalSpectators = SUM(spectators)
    FROM Show
    WHERE theaterName = @theaterName;
    
    RETURN ISNULL(@totalSpectators, 0);
END;