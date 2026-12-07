# BI implementation

Import data.csv as Data. Use Date and Segment filters. 

## Power BI (DAX)
```dax
Ordered units = SUM(Data[OrderedUnits])
Fill rate = DIVIDE(SUM(Data[DeliveredUnits]), [Ordered units])
On-time order rate = DIVIDE(CALCULATE(COUNTROWS(Data), Data[DelayDays] = 0), COUNTROWS(Data))
```

## Tableau calculated fields
- **Ordered units:** `SUM([OrderedUnits])`
- **Fill rate:** `SUM([DeliveredUnits])/SUM([OrderedUnits])`
- **On-time order rate:** `AVG(IIF([DelayDays]=0,1,0))`

Format ratio metrics as percentages; use KPI cards, monthly line charts and segment bar charts. Import numeric fields as numbers.
