
# Retail Sales Dashboard

An interactive Power BI report for exploring commercial performance across time, products, customers, regions, and stores. The report has three pages: **Executive Commercial Overview**, **Customer Behavior**, and **Regional & Store Performance**.

## Project overview

The dashboard combines headline revenue and profit measures with breakdowns by month, product category, product, customer segments, payment method, region, city, and store. Slicers let users filter by year, region, and category.

## Business problem and objective

Retail decision-makers need a consistent view of sales and profitability across products, customers, and locations. This report is designed to help users:

- Monitor revenue, profit, profit margin, transaction count, and average transaction value.
- Compare monthly revenue with prior-year revenue.
- Identify categories and products with high revenue or profit.
- Explore customer revenue and transaction patterns by demographic and payment segments.
- Compare store and regional performance and review discount levels alongside margin.

## Tools and technologies

- **Microsoft Power BI** for the report, interactive visuals, and semantic model
- **Power Query / Power BI data model** for data preparation and relationships (the PBIX does not document detailed transformation steps)
- **DAX measures** referenced in the dashboard, including Total Revenue, Total Profit, Profit Margin, Total Transactions, Average Transaction Value, PY Revenue, and Average Discount

## Dataset description

The PBIX model contains a `Transactions` table related to `Customers`, `Products`, `Stores`, and `Date`, plus a `Measures (2)` table for report calculations.

| Model table | Role in the report |
| --- | --- |
| `Transactions` | Transaction-level revenue, profit, discount, and payment method fields |
| `Products` | Product, subcategory, and category analysis |
| `Customers` | Customer, age group, gender, city, and high-value customer views |
| `Stores` | Store, city, and regional performance |
| `Date` | Year and month-year reporting for monthly and prior-year comparisons |
| `Measures (2)` | Revenue, profit, margin, transaction, average transaction value, prior-year revenue, and discount measures |

The model shows many-to-one relationships from Transactions to Customers, Products, Stores, and Date. The PBIX does not clearly document the original data source, full field definitions, refresh process, or DAX formulas. The visuals use `$` labels, but verify the actual currency and measure definitions in Power BI Desktop before publishing results.

## Step-by-step methodology

1. **Open the PBIX in Power BI Desktop** and confirm that the data model and report visuals load.
2. **Review the model** and confirm the relationships between Transactions and the customer, product, store, and date tables.
3. **Check the Executive Commercial Overview KPIs** for revenue, profit, profit margin, transaction count, and average transaction value.
4. **Review the time-series chart** comparing monthly revenue with prior-year revenue across the displayed date range.
5. **Compare categories and products** using the category revenue/profit chart and the top 10 products by revenue.
6. **Explore Customer Behavior** by age group, gender, payment method, category preferences, and high-value customer table.
7. **Review Regional & Store Performance** by region, store, city, and the discount-versus-margin visual.
8. **Use the year, region, and category slicers** to focus comparisons on the relevant period or segment.
9. **Validate calculations and filter context** before quoting any value or drawing a business conclusion.

## Key findings and insights

The following values are visible in the live dashboard's Executive Commercial Overview with the current report selections. Currency is shown as `$` in the report; the underlying currency definition is not documented.

- **Headline performance:** total revenue is **$14.30M**, total profit is **$3.83M**, displayed profit margin is **26.75%**, average transaction value is **$2.86K**, and transaction count is displayed as **5K**.
- **Category revenue:** Electronics leads at approximately **$6.32M**, Fashion follows at **$6.23M**, and Groceries is **$1.75M**.
- **Category profit:** Fashion has the highest displayed category profit at approximately **$1.66M**, slightly above Electronics at **$1.63M**. Groceries shows approximately **$0.53M**.
- **Top product:** Book Television leads the top 10 products by revenue at approximately **$605.0K**, followed by And Footwear at **$585.6K** and Set Dairy at **$573.8K**.
- **Monthly comparison:** the revenue-versus-prior-year chart covers **September 2023 through September 2025**. The accessible chart value for September 2023 is **$380,992.28**; the dashboard also provides a prior-year revenue series for comparison.

The other report pages provide customer and store/region comparisons, including age and gender, payment method, high-value customers, store scorecards, geographic sales, and discount versus margin. This README does not state a top customer, region, or store because those page-level values were not available in the live overview reading.

## Conclusion and recommendations

The overview shows a $14.30M revenue total and $3.83M profit, with Electronics and Fashion contributing most of the displayed category revenue. Fashion has slightly higher total profit than Electronics despite slightly lower revenue. The top product list is led by Book Television. These results are useful for directing further analysis, but their meaning depends on the source data, date coverage, filter selections, and measure definitions.

Recommended next steps:

- Verify the data source, currency, refresh date, date range, and DAX definitions for revenue, profit, profit margin, and average transaction value.
- Compare category profit margins and transaction volumes alongside total revenue to understand differences in profitability.
- Review the customer and store pages under documented slicer selections before adding segment leaders to the README.
- Investigate discount and margin patterns alongside product mix and store context before making pricing recommendations.
- Capture a refresh date and filter context when reporting dashboard figures.

## Requirements

- Microsoft Power BI Desktop to open and interact with the `.pbix` file
- Access to any source data or connections required to refresh the model

## Open the dashboard

1. Clone or download the repository containing the PBIX.
2. Open `Priya Singh_Retail_Sales_Dashboard.pbix` in Power BI Desktop.
3. Configure data source credentials or paths if prompted.
4. Refresh the model and verify that all visuals load.
5. Navigate between the three report pages and use the year, region, and category slicers to explore the data.

## Repository contents

```text
.
├── Priya Singh_Retail_Sales_Dashboard.pbix
└── README.md
```




