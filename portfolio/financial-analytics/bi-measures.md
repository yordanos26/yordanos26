# BI implementation

Import data.csv as Data. Use Date and Segment filters. 

## Power BI (DAX)
```dax
Revenue = SUM(Data[Revenue])
Operating profit = [Revenue] - SUM(Data[OperatingCost])
Budget variance = [Revenue] - SUM(Data[Budget])
```

## Tableau calculated fields
- **Revenue:** `SUM([Revenue])`
- **Operating profit:** `SUM([Revenue])-SUM([OperatingCost])`
- **Budget variance:** `SUM([Revenue])-SUM([Budget])`

Format ratio metrics as percentages; use KPI cards, monthly line charts and segment bar charts. Import numeric fields as numbers.
