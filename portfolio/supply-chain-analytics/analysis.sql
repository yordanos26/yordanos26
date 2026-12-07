-- SQLite: import data.csv into Data with numeric types for measures.
SELECT Segment, SUM(OrderedUnits) AS KPI1, 1.0*SUM(DeliveredUnits)/NULLIF(SUM(OrderedUnits),0) AS KPI2, 1.0*SUM(CASE WHEN DelayDays=0 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0) AS KPI3 FROM Data  GROUP BY Segment;
SELECT substr(Date,1,7) AS Month, SUM(OrderedUnits) AS KPI1, 1.0*SUM(DeliveredUnits)/NULLIF(SUM(OrderedUnits),0) AS KPI2, 1.0*SUM(CASE WHEN DelayDays=0 THEN 1 ELSE 0 END)/NULLIF(COUNT(*),0) AS KPI3 FROM Data  GROUP BY Month ORDER BY Month;
