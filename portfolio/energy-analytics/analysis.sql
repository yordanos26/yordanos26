-- SQLite: import data.csv into Data with numeric types for measures.
SELECT Segment, SUM(EnergyDeliveredMWh) AS KPI1, 1.0*SUM(EnergyInputMWh-EnergyDeliveredMWh)/NULLIF(SUM(EnergyInputMWh),0) AS KPI2, SUM(OutageMinutes) AS KPI3 FROM Data  GROUP BY Segment;
SELECT substr(Date,1,7) AS Month, SUM(EnergyDeliveredMWh) AS KPI1, 1.0*SUM(EnergyInputMWh-EnergyDeliveredMWh)/NULLIF(SUM(EnergyInputMWh),0) AS KPI2, SUM(OutageMinutes) AS KPI3 FROM Data  GROUP BY Month ORDER BY Month;
