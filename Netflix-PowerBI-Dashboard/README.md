
# Netflix Userbase Dashboard

An interactive Power BI dashboard for exploring a Netflix userbase dataset by country, device, gender, and subscription type. The report contains two pages: **Netflix Userbase Overview** and **Netflix Subscription Analysis**.

## Project overview

The dashboard presents user and revenue summary measures alongside demographic, geographic, device, and subscription breakdowns. The overview page includes slicers for subscription type, device, and gender. The subscription analysis page compares users and revenue across plans and country segments.

## Business problem and objective

A streaming business needs to understand the composition and value of its user base across markets and subscription plans. This report is designed to help users:

- Review total users, revenue, and average age.
- Compare user distribution across countries, devices, and genders.
- Examine user count and revenue across subscription types.
- Compare revenue across countries and subscription segments.

## Tools and technologies

- **Microsoft Power BI** for the dashboard, interactive visualizations, and data model
- **Power BI semantic model** with `Netflix Userbase`, `Country`, `Device`, `gender`, and `Subscription` tables
- **DAX measures** referenced in the visuals, including Total Users, Total Revenue, Average Age, and Total Revenue SUMX

## Dataset description

The PBIX contains a model centered on a table named `Netflix Userbase`, with supporting tables named `Country`, `Device`, `gender`, and `Subscription`. The report uses these fields and measures:

| Data area | Fields or measures shown | Use in the dashboard |
| --- | --- | --- |
| Netflix Userbase | Total Users, Total Revenue, Average Age, Total Revenue SUMX | Headline user, revenue, and age metrics |
| Country | Country | Geographic comparison of users and revenue |
| Device | Device | User distribution by device |
| gender | Gender | User distribution by gender and device/gender comparisons |
| Subscription | Subscription Type | User and revenue comparisons by plan |

The live report contains 2,500 users across 10 countries and three subscription types. The PBIX does not identify the original data source, data collection period, currency, or refresh process. Although the report is titled for Netflix, the file alone does not establish that this is official Netflix data. Verify its provenance before presenting the results as company performance figures.

## Step-by-step methodology

1. **Open the PBIX** in Power BI Desktop and verify that its model and visuals load.
2. **Review the semantic model** and its four relationships from `Netflix Userbase` to the country, device, gender, and subscription tables.
3. **Check the headline KPIs** on the overview page: total users, total revenue, and average age.
4. **Explore the userbase breakdowns** by country, device, and gender. Use the subscription, device, and gender slicers to filter the page.
5. **Compare subscription plans** on the analysis page using the user distribution and revenue visuals.
6. **Compare revenue by country** and review the country-by-subscription matrix.
7. **Validate calculations and context** in the model, especially the two separately displayed revenue measures, before reusing the results.

## Key findings and insights

These values are from the dashboard as currently displayed, with no slicers selected. Revenue units and currency are not specified in the report.

- **User base:** 2,500 total users. The displayed average age is 39.
- **Subscription mix:** Basic has 999 users (39.96%), Standard has 768 (30.72%), and Premium has 733 (29.32%). Basic is the largest plan by user count, though the distribution is not heavily concentrated in one plan.
- **Revenue by plan:** the dashboard's `Total Revenue SUMX` visual shows 12,469 for Basic, 9,573 for Standard, and 9,229 for Premium. The displayed total is 31,271 (shown as 31K on the card). These figures are in the model's units; the currency is not identified.
- **Device mix:** Laptop leads with 636 users (25.44%), followed closely by Tablet with 633 (25.32%), Smartphone with 621 (24.84%), and Smart TV with 610 (24.40%). Device usage is very evenly distributed in this dataset.
- **Gender mix:** Female users total 1,257 (50.28%) and male users 1,243 (49.72%), also a near-even split.
- **Users by country:** Spain and the United States tie for the highest displayed user count at 451 each. Canada follows with 317. The remaining seven countries each show 183 users in the country matrix.
- **Revenue by country:** the country revenue visual ranks the United States first at 5,664 and Spain second at 5,662, nearly equal in the displayed values.

## Conclusion and recommendations

In this dataset, users are spread fairly evenly across subscription plans, devices, and genders. Basic is the largest plan by user count and reported revenue, while Spain and the United States lead the displayed country-level user counts; the United States has a small lead in country revenue. These are descriptive results from the currently loaded report and should be interpreted in the context of the underlying data source and measure definitions.

Recommended next steps:

- Confirm the dataset's source, date range, and whether it represents actual Netflix activity or a sample/assignment dataset.
- Document the revenue currency and verify the definitions of Total Revenue and Total Revenue SUMX, which are shown as separate measures.
- Add a clear period filter or date analysis if the source contains time information; the current report pages do not show a time trend.
- Compare plan revenue with plan user counts and, if available, subscription prices, churn, and viewing behavior before recommending pricing or retention actions.

## Requirements

- Microsoft Power BI Desktop to open and interact with the `.pbix` file
- Access to any source data or connections required to refresh the model

## Open the dashboard

1. Clone or download the repository containing the PBIX.
2. Open `Assignment-1 Netflix Dashboard ..Priya singh.pbix` in Power BI Desktop.
3. Configure data source credentials or paths if prompted.
4. Refresh the model and verify that the visuals load.
5. Navigate between the overview and subscription analysis pages and use the slicers to explore the data.

## Repository contents

```text
.
├── Assignment-1 Netflix Dashboard ..Priya singh.pbix
└── README.md
```

