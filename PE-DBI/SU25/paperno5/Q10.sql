INSERT INTO Ranking (RankingID, UniversityID, AgencyID, RankingYear, Score)
VALUES (
    (SELECT MAX(RankingID) + 1 FROM Ranking),
    
    (SELECT UniversityID FROM University WHERE UniversityName = 'FPT University'),
    
    (SELECT AgencyID FROM RankingAgency WHERE AgencyName = 'QS World University Rankings'),
    
    2025,
    
    67.25
);
