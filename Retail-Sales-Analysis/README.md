# Retail Sales Analysis

An exploratory Python project that summarizes retail sales, retail transfers, and warehouse sales by month and item type. The analysis uses a CSV dataset in a Jupyter Notebook and pandas.

## Project overview

This project inspects a retail inventory and sales dataset containing 30,000 records and nine fields. It checks data quality, examines the month distribution, and calculates aggregate sales measures by month and item type.

## Business problem and objective

Retail and distribution teams need a clear view of how product categories move through retail and warehouse channels. This analysis aims to:

- Compare retail sales, retail transfers, and warehouse sales across recorded months.
- Identify which item types have the highest retail sales.
- Highlight differences between retail activity and warehouse movement that may merit operational review.

The notebook is an initial descriptive analysis. It does not establish causes, profitability, demand forecasts, or an optimal inventory level.

## Tools and technologies

- **Python 3** for analysis
- **Jupyter Notebook** for the interactive workflow
- **pandas** for loading, inspecting, grouping, and summarizing the data

## Dataset description

The notebook reads a CSV file named `Retail and wherehouse Sale.csv`. The dataset is not included in this repository. The saved notebook output reports 30,000 rows and these nine columns:

| Column | Description |
| --- | --- |
| `YEAR` | Year associated with the record |
| `MONTH` | Month number associated with the record |
| `SUPPLIER` | Supplier name |
| `ITEM CODE` | Product identifier |
| `ITEM DESCRIPTION` | Product description |
| `ITEM TYPE` | Product category, such as beer, wine, or liquor |
| `RETAIL SALES` | Retail sales measure in the source data |
| `RETAIL TRANSFERS` | Retail transfer measure in the source data |
| `WAREHOUSE SALES` | Warehouse sales measure in the source data |

The source file's units and business definitions for the three measures are not documented in the notebook. Confirm them with the data owner before interpreting the numbers as units, cases, or revenue.

To run the project, place an authorized copy of the CSV in a local `data/` folder beside the notebook and update the path in the first cell:

```python
from pathlib import Path
import pandas as pd

csv_path = Path("data") / "Retail and wherehouse Sale.csv"
df = pd.read_csv(csv_path)
```

The current notebook uses a machine-specific path. The CSV is not committed here; only share it if you have permission to distribute it.

## Step-by-step methodology

1. **Load the data** from CSV into a pandas DataFrame.
2. **Preview and profile the dataset** with `head()`, `shape`, and `info()` to review records, fields, types, and non-null counts.
3. **Check missing values** using `isna().sum()`.
4. **Inspect month coverage** with a count of records by `MONTH`.
5. **Aggregate by month** by summing `RETAIL SALES`, `RETAIL TRANSFERS`, and `WAREHOUSE SALES` for each month.
6. **Aggregate by item type** by summing those same measures, ranking item types by `RETAIL SALES`.
7. **Review the summaries** as descriptive comparisons; validate unusual values and missing months with the source data owner before making operational decisions.

## Key findings and insights

The following are the saved notebook results for this dataset. Monthly totals are grouped by month number across all rows; the notebook does not separate years.

- **Data completeness:** `SUPPLIER` has 33 missing values and `RETAIL SALES` has 1 missing value. The other seven fields have no missing values in the saved profile.
- **Month coverage:** rows are present for months 1, 3, 7, and 9 only. Month 1 has the most records (11,987), followed by month 7 (11,190), month 3 (5,730), and month 9 (1,093). Other month numbers do not appear in the notebook's count output, so the available data may be partial or filtered.
- **Monthly totals:** month 7 has the largest recorded totals for retail sales (94,539.0), retail transfers (82,706.6), and warehouse sales (418,094.4). Month 9 has the smallest totals among the recorded months.
- **Retail sales by item type:** liquor leads at 81,742.85, followed by wine at 59,688.84 and beer at 59,538.76.
- **Warehouse sales by item type:** beer leads by a wide margin at 697,279.68, followed by wine at 119,459.93. This differs substantially from the retail sales ranking and is a useful area for follow-up.
- **Unusual warehouse totals:** `DUNNAGE` (-12,115.00) and `REF` (-1,329.00) have negative warehouse totals. These may represent returns or adjustments, but the notebook alone cannot confirm the explanation.

> The notebook groups by `MONTH` without grouping by `YEAR`, so monthly totals combine all years represented in the CSV. It also sums source values as-is, including any missing or negative values. Treat these results as descriptive and verify definitions and data coverage before comparing periods.

## Conclusion and recommendations

The saved results show different patterns across channels: liquor has the highest retail sales total, while beer accounts for the largest warehouse sales total. Month 7 leads the recorded months across all three measures. These patterns can guide questions for further analysis, but incomplete month coverage and undocumented metric units limit business conclusions.

Recommended next steps:

- Confirm the dataset's date range, whether missing months are expected, and the definitions and units for each sales measure.
- Group by both `YEAR` and `MONTH` to compare periods without combining different years.
- Investigate negative warehouse totals and validate missing supplier and retail sales values.
- If available, add revenue, cost, inventory, and product-level detail to assess profitability, stock needs, and performance trends.

## Requirements

- Python 3
- Jupyter Notebook or JupyterLab
- pandas

Install dependencies:

```bash
python -m pip install pandas notebook
```

## Run the notebook

1. Clone or download the repository.
2. Put the CSV in a local `data/` folder and update the path in the notebook's first cell.
3. Install the dependencies above.
4. Start Jupyter from the project directory:

   ```bash
   jupyter notebook
   ```

5. Open `Retail Sales Python Project.ipynb` and run the cells from top to bottom.

## Repository contents

```text
.
├── Retail Sales Python Project.ipynb
├── README.md
└── data/
    └── Retail and wherehouse Sale.csv  # local input; not committed
```

