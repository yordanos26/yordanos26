-- SQLite: import data.csv into Data with numeric types for measures.
SELECT Segment, COUNT(*) AS KPI1, AVG(ResolutionHours) AS KPI2, 1.0*SUM(CASE WHEN ResolutionHours>SLAHours THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0) AS KPI3 FROM Data  GROUP BY Segment;
SELECT substr(Date,1,7) AS Month, COUNT(*) AS KPI1, AVG(ResolutionHours) AS KPI2, 1.0*SUM(CASE WHEN ResolutionHours>SLAHours THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0) AS KPI3 FROM Data  GROUP BY Month ORDER BY Month;
