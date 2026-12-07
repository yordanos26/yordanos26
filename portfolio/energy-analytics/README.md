# Energy & Power Systems Analytics

**Portfolio demonstration | Synthetic data | Power BI, Tableau and SQL**

## Business question
Which feeders experience the largest losses and interruptions?

## Explore
- [Interactive dashboard](dashboard.html) — download and open locally, or use GitHub Pages if enabled.
- [Dataset](data.csv) — 768 fictional observations, 2024–2025.
- [SQL analysis](analysis.sql)
- [Power BI and Tableau measures](bi-measures.md)

## Results (synthetic data)
- Energy delivered (MWh): **100,233**
- Loss rate: **6.9%**
- Outage minutes: **12,498**

## Data dictionary
| Field | Definition |
|---|---|
| ID | Unique observation identifier |
| Date | Month start date |
| Segment | Feeder North, Feeder South, Feeder East, Feeder West |
| EnergyInputMWh | Primary observed measure |
| EnergyDeliveredMWh | Comparison measure |
| OutageMinutes | Additional operational or budget measure |

## Methodology
Validate unique IDs and nonnegative numeric fields. Import into a table named Data, set Date to date, and use Segment as a dimension. Aggregate ratios using their numerator and denominator, not averages of group percentages.

## Dashboard design
1. Executive KPI cards
2. Monthly trends
3. Segment comparisons
4. Detailed data and recommendations

## Business application
Use the segment breakdown to prioritize investigation; validate any observed gaps against operational source data before acting. All results are illustrative, not employer results.

## Reproduction
Open dashboard.html in a browser (no dependencies). For SQL, import data.csv as Data in SQLite. For Power BI or Tableau, import the CSV and build the visuals using the supplied measures. Native PBIX/TWBX files are not included or validated.
