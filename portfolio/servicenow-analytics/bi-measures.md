# BI implementation

Import data.csv as Data. Use Date and Segment filters. 

## Power BI (DAX)
```dax
Tickets = COUNTROWS(Data)
Average resolution hours = AVERAGE(Data[ResolutionHours])
SLA breach rate = DIVIDE(COUNTROWS(FILTER(Data, Data[ResolutionHours] > Data[SLAHours])), [Tickets])
```

## Tableau calculated fields
- **Tickets:** `COUNT([ID])`
- **Average resolution hours:** `AVG([ResolutionHours])`
- **SLA breach rate:** `AVG(IIF([ResolutionHours]>[SLAHours],1,0))`

Format ratio metrics as percentages; use KPI cards, monthly line charts and segment bar charts. Import numeric fields as numbers.
