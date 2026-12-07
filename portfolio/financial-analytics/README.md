# Financial Performance & Forecasting

**Portfolio demonstration | Synthetic data | Power BI, Tableau and SQL**

## Business question
Where are budget variances concentrated and how is operating profit evolving?

## Explore
- [Interactive dashboard](dashboard.html) — download and open locally, or use GitHub Pages if enabled.
- [Dataset](data.csv) — 768 fictional observations, 2024–2025.
- [SQL analysis](analysis.sql)
- [Power BI and Tableau measures](bi-measures.md)

## Results (synthetic data)
- Revenue: **15,927,882**
- Operating profit: **4,202,724**
- Budget variance: **145,482**

## Data dictionary
| Field | Definition |
|---|---|
| ID | Unique observation identifier |
| Date | Month start date |
| Segment | Consumer, Enterprise, Public Sector, Services |
| Revenue | Primary observed measure |
| OperatingCost | Comparison measure |
| Budget | Additional operational or budget measure |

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
