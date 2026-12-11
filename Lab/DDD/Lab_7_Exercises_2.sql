-- Excercise-2
-- a)
ALTER TABLE MovieStar
ADD rank INT DEFAULT 0;

-- Process to update rank of all movie stars
CREATE PROCEDURE UpdateStarRanks
AS
BEGIN
    -- Update each stars rank based on lead roles
    UPDATE MovieStar
    SET rank = (
        SELECT COUNT(*)
        FROM StarsIn S
        WHERE S.starname = MovieStar.name
          AND LOWER(LTRIM(RTRIM(S.role))) = 'lead'
    );
END;
GO

-- b)
-- Trigger to auto-update rank when a new StarsIn record is inserted
CREATE TRIGGER trg_UpdateRankOnNewMovie
ON StarsIn
AFTER INSERT
AS
BEGIN
    -- Update only those stars who played lead in new insert
    UPDATE MovieStar
    SET rank = rank + 1
    WHERE name IN (
        SELECT starname
        FROM INSERTED
        WHERE LOWER(LTRIM(RTRIM(role))) = 'lead'
    );
END;
GO

-- Run the procedure
EXEC UpdateStarRanks;
SELECT * FROM MovieStar;

-- Insert a new lead role to check trigger
INSERT INTO StarsIn VALUES ('Avengers', 2018, 'Tom Holland', 'lead');

-- Check updated rank
SELECT name, rank FROM MovieStar WHERE name = 'Tom Holland';

