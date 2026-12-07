-- SQLite: import data.csv into Data with numeric types for measures.
SELECT Segment, SUM(Revenue) AS KPI1, SUM(Revenue-OperatingCost) AS KPI2, SUM(Revenue-Budget) AS KPI3 FROM Data  GROUP BY Segment;
SELECT substr(Date,1,7) AS Month, SUM(Revenue) AS KPI1, SUM(Revenue-OperatingCost) AS KPI2, SUM(Revenue-Budget) AS KPI3 FROM Data  GROUP BY Month ORDER BY Month;
