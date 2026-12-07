-- SQLite: import data.csv into Data with numeric types for measures.
SELECT Segment, SUM(ActualDemand) AS KPI1, AVG(ABS(ActualDemand-PredictedDemand)) AS KPI2, 1.0*SUM(ABS(ActualDemand-PredictedDemand))/NULLIF(SUM(ActualDemand),0) AS KPI3 FROM Data WHERE Date >= '2025-01-01' GROUP BY Segment;
SELECT substr(Date,1,7) AS Month, SUM(ActualDemand) AS KPI1, AVG(ABS(ActualDemand-PredictedDemand)) AS KPI2, 1.0*SUM(ABS(ActualDemand-PredictedDemand))/NULLIF(SUM(ActualDemand),0) AS KPI3 FROM Data WHERE Date >= '2025-01-01' GROUP BY Month ORDER BY Month;
