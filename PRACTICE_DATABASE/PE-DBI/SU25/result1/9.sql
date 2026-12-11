CREATE or ALTER TRIGGER PreventDuplicateRanking 
on Ranking
INSTEAD OF INSERT
AS
BEGIN
    if not exists (
        SELECT 1
        from inserted i
        JOIN Ranking r on r.UniversityID = i.UniversityID
         and r.AgencyID = i.AgencyID
         and r.RankingYear = i.RankingYear
    )
    
    begin
    INSERT into Ranking(RankingID, UniversityID, AgencyID, RankingYear, Score)
    
    SELECT i.RankingID,
    i.UniversityID,
    i.AgencyID,
    i.RankingYear,
    i.Score
     from inserted i
END
END

INSERT INTO Ranking (RankingID, UniversityID, AgencyID, RankingYear, Score)
values (110, 4, 5, 2024, 68.95),
(111, 41, 10, 2024, 78.87)

INSERT INTO Ranking (RankingID, UniversityID, AgencyID, RankingYear, Score)
values (110, 4, 6, 2024, 68.95),
(111, 41, 10, 2024, 78.87)

DELETE from Ranking
WHERE (RankingID = 110 and UniversityID = 4 and AgencyID = 6)
or (RankingID = 111 and UniversityID = 41 and AgencyID = 10)

SELECT * from Ranking

