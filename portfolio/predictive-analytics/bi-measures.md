# BI implementation

Import data.csv as Data. Use Date and Segment filters. Filter Date to 2025 for all evaluation metrics.

## Power BI (DAX)
```dax
Actual demand = SUM(Data[ActualDemand])
Mean absolute error = AVERAGEX(Data, ABS(Data[ActualDemand]-Data[PredictedDemand]))
WAPE = DIVIDE(SUMX(Data, ABS(Data[ActualDemand]-Data[PredictedDemand])), [Actual demand])
```

## Tableau calculated fields
- **Actual demand:** `SUM([ActualDemand])`
- **Mean absolute error:** `AVG(ABS([ActualDemand]-[PredictedDemand]))`
- **WAPE:** `SUM(ABS([ActualDemand]-[PredictedDemand]))/SUM([ActualDemand])`

Format ratio metrics as percentages; use KPI cards, monthly line charts and segment bar charts. Import numeric fields as numbers.
