# BI implementation

Import data.csv as Data. Use Date and Segment filters. 

## Power BI (DAX)
```dax
Energy delivered (MWh) = SUM(Data[EnergyDeliveredMWh])
Loss rate = DIVIDE(SUM(Data[EnergyInputMWh]) - [Energy delivered (MWh)], SUM(Data[EnergyInputMWh]))
Outage minutes = SUM(Data[OutageMinutes])
```

## Tableau calculated fields
- **Energy delivered (MWh):** `SUM([EnergyDeliveredMWh])`
- **Loss rate:** `1-SUM([EnergyDeliveredMWh])/SUM([EnergyInputMWh])`
- **Outage minutes:** `SUM([OutageMinutes])`

Format ratio metrics as percentages; use KPI cards, monthly line charts and segment bar charts. Import numeric fields as numbers.
