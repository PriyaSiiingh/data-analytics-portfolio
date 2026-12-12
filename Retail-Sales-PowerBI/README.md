
# Retail Sales Dashboard

An interactive Power BI report for exploring commercial performance across time, product categories, customers, payment methods, regions, and stores. The report is organized into three pages: **Executive Commercial Overview**, **Customer Behavior**, and **Regional & Store Performance**.

## Project overview

The dashboard brings together headline performance measures and drill-down views to help users explore how revenue and profit vary across periods, products, customer segments, and locations. Year, region, and product category slicers are available across report pages.

## Business problem and objective

Retail decision-makers need a shared view of sales performance and customer and store behavior. This report is designed to help users:

- Track revenue, profit, profit margin, transaction volume, and average transaction value.
- Compare monthly revenue with the prior year.
- Review category and product performance.
- Explore customer behavior by age group, gender, and payment method.
- Compare performance across regions, cities, and stores, including the relationship between discounts and margin.

## Tools and technologies

- **Microsoft Power BI** for the report, interactive visuals, and data model
- **Power Query / Power BI data model** for data preparation and relationships (the PBIX metadata indicates a model; detailed transformation steps are not documented in the file)
- **DAX measures** for the displayed KPIs (the report references measures including Total Revenue, Total Profit, Profit Margin, Total Transactions, PY Revenue, Average Discount, and Average Transaction Value)

## Dataset description

The PBIX contains a data model with tables named `Transactions`, `Products`, `Customers`, `Stores`, `Date`, and `Measures (2)`. The report uses fields that indicate the following data domains:

| Model table | Fields used in the report | Role in the analysis |
| --- | --- | --- |
| `Transactions` | `PaymentMethod` and transaction measures | Transaction activity, payment methods, revenue, and discounts |
| `Products` | `Category`, `SubCategory`, `ProductName` | Product and category analysis |
| `Customers` | `FullName`, `City`, `Age Group`, `Gender` | Customer segmentation and high-value customer views |
| `Stores` | `Region`, `StoreName`, `City` | Geographic and store performance |
| `Date` | `Year`, `Month-Year` | Time filtering and monthly comparisons |
| `Measures (2)` | Revenue, profit, margin, transactions, average transaction value, prior-year revenue, average discount | Report calculations and KPI values |

The PBIX does not make the original data source, full field definitions, refresh process, or measure formulas clear from its report metadata. Confirm those details in Power BI Desktop before republishing or using the figures for business decisions. The underlying data's units and currency are also not documented here.

## Step-by-step methodology

1. **Load the PBIX in Power BI Desktop** and confirm that its data connections are available and refreshed.
2. **Review the model** and validate table relationships, date coverage, field definitions, and the DAX formulas for the displayed measures.
3. **Use the Executive Commercial Overview page** to review headline KPIs, monthly revenue versus prior year, category sales and profit, and the top 10 products by revenue.
4. **Use the Customer Behavior page** to compare revenue by age group and gender, inspect high-value customers, explore category preference by age, and review revenue by payment method.
5. **Use the Regional & Store Performance page** to compare store and regional KPIs, review city-level sales, and explore discount versus margin patterns by subcategory.
6. **Apply the year, region, and category slicers** to focus the visuals on the desired time period or business segment.
7. **Validate observations against the source data** and the measure definitions before drawing conclusions.

## Key findings and insights

The report is structured to investigate these commercial questions:

- How monthly revenue compares with prior-year revenue.
- Which categories and products contribute the most revenue and profit.
- How customer revenue varies by age group, gender, and payment method.
- Which customers and stores rank highly on revenue, transactions, and margin.
- Whether average discount levels are associated with changes in profit margin across product subcategories.

The PBIX file's report layout confirms that these views and measures are present, but it does not provide a reliable, readable snapshot of the underlying KPI results here. Therefore, no specific category, customer, region, month, or store is claimed as the top performer in this README. Open the report in Power BI Desktop, refresh the data, and review the visuals to document quantified findings.

## Conclusion and recommendations

This dashboard provides a useful structure for reviewing commercial performance from executive, customer, and regional perspectives. Its main value is enabling interactive comparisons across the available dates, regions, and product categories.

Recommended next steps:

- Verify the data source, refresh status, date range, units, and currency.
- Document and validate the DAX definitions for profit margin, prior-year revenue, and average transaction value.
- Capture a few quantified findings after refreshing the report, including the time period and slicer selections used.
- Investigate discount and margin patterns alongside product mix and store context before recommending discount changes.

## Requirements

- Microsoft Power BI Desktop to open and interact with the `.pbix` file
- Access to the source data or data connections used by the report

## Open the dashboard

1. Clone or download the repository containing the PBIX.
2. Open `Priya Singh_Retail_Sales_Dashboard.pbix` in Power BI Desktop.
3. If prompted, configure credentials or paths for the data sources.
4. Refresh the model and verify that the report visuals load.
5. Navigate between the three report pages and use the slicers to explore the data.

## Repository contents

```text
.
├── Priya Singh_Retail_Sales_Dashboard.pbix
└── README.md
```
