# AI-Powered Demand Forecasting

**Portfolio demonstration | Synthetic data | Power BI, Tableau and SQL**

## Business question
How accurately can a transparent seasonal baseline predict future demand?

## Explore
- [Interactive dashboard](dashboard.html) — download and open locally, or use GitHub Pages if enabled.
- [Dataset](data.csv) — 96 fictional observations, 2024–2025.
- [SQL analysis](analysis.sql)
- [Power BI and Tableau measures](bi-measures.md)

## Results (synthetic data)
- Actual demand: **18,534**
- Mean absolute error: **46**
- WAPE: **11.9%**

## Data dictionary
| Field | Definition |
|---|---|
| ID | Unique observation identifier |
| Date | Month start date |
| Segment | Product A, Product B, Product C, Product D |
| ActualDemand | Primary observed measure |
| PredictedDemand | Same segment's prior-year actual, used as seasonal naive forecast |
| PriorYearDemand | Prior-year actual (0 denotes unavailable in 2024) |

## Methodology
Validate unique IDs and nonnegative numeric fields. Import into a table named Data, set Date to date, and use Segment as a dimension. 2024 is the historical period; 2025 is the held-out evaluation period. Forecasts use only the same month from the preceding year. Exclude 2024 from error measures. This is a seasonal baseline, not a trained ML model.

## Dashboard design
1. Executive KPI cards
2. Monthly trends
3. Segment comparisons
4. Detailed data and recommendations

## Business application
Use the segment breakdown to prioritize investigation; validate any observed gaps against operational source data before acting. All results are illustrative, not employer results.

## Reproduction
Open dashboard.html in a browser (no dependencies). For SQL, import data.csv as Data in SQLite. For Power BI or Tableau, import the CSV and build the visuals using the supplied measures. Native PBIX/TWBX files are not included or validated.
