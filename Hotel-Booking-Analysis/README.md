# Hotel Booking Data Audit and Exploratory Analysis

A Jupyter Notebook project that audits hotel booking data and explores booking cancellations, lead time, deposit type, customer type, distribution channel, room assignment, and estimated canceled-booking value.

## Project overview

The notebook loads a hotel booking CSV, checks missing values and duplicate rows, creates analysis fields, flags unusual records, and compares booking outcomes across selected dimensions. It includes both City Hotel and Resort Hotel data.

## Business problem and objective

Hotels need to understand booking cancellations and assess where booking value may be at risk. This project aims to:

- Audit the quality and consistency of the supplied booking records.
- Compare cancellation rates across deposit types, lead-time bands, customer types, distribution channels, and room assignment outcomes.
- Estimate the ADR-based value associated with canceled bookings.
- Identify patterns that may be worth validating or investigating operationally.

The notebook is exploratory. It does not prove why bookings were canceled or establish the net financial loss that a hotel experienced.

## Tools and technologies

- **Python 3** for analysis
- **Jupyter Notebook** for the interactive workflow
- **pandas** and **NumPy** for data cleaning, grouping, and calculations
- **Matplotlib** for charts

## Dataset description

The notebook reads `EDA-Hotel-Audit.csv` from a local Downloads path. The CSV is not included with the notebook. The saved output reports **119,390 rows** and **32 columns**, including:

- **Property and timing:** `hotel`, `arrival_date_year`, `arrival_date_month`, `arrival_date_week_number`, `arrival_date_day_of_month`, `lead_time`, and `reservation_status_date`.
- **Stay and party details:** `stays_in_weekend_nights`, `stays_in_week_nights`, `adults`, `children`, `babies`, and `meal`.
- **Booking and customer details:** `is_canceled`, `is_repeated_guest`, `previous_cancellations`, `previous_bookings_not_canceled`, `customer_type`, and `total_of_special_requests`.
- **Sales and booking process:** `market_segment`, `distribution_channel`, `deposit_type`, `agent`, `company`, and `days_in_waiting_list`.
- **Room and price details:** `reserved_room_type`, `assigned_room_type`, `adr`, `required_car_parking_spaces`, and `booking_changes`.
- **Reservation outcome:** `reservation_status`.

The notebook derives `arrival_date`, `guest_count`, `total_nights`, and `room_type_changed`, then adds flags and lead-time bands for analysis. The notebook does not document the source, currency, date coverage, or whether the rows represent bookings, stays, or another unit in every field. Confirm those definitions before interpreting the results commercially.

## Step-by-step methodology

1. **Load and inspect** the CSV using pandas; review its shape, columns, and data types.
2. **Audit data quality** by counting exact duplicate rows and missing values.
3. **Create a working copy**; fill missing children values with zero and label missing country, agent, and company values as `Not recorded`.
4. **Create analysis fields** for arrival date, guest count, total nights, and whether assigned room type differs from reserved room type.
5. **Flag anomalies**, including bookings with zero recorded guests and completed bookings with non-positive ADR.
6. **Compare cancellation rates by deposit type** using booking counts, cancellation totals, and cancellation rates.
7. **Group lead time into bands** and compare cancellation rates across those bands.
8. **Compare cancellation rates by customer type and distribution channel**, alongside mean ADR by channel.
9. **Review room assignment differences** and compare cancellation rates and repeat-guest shares for matched versus changed room types.
10. **Estimate canceled-booking value** as ADR multiplied by total nights for canceled bookings, then summarize by hotel and market segment.

## Key findings and insights

The following findings come from the notebook's saved outputs or accompanying analysis notes. The notebook identified **31,994 exact duplicate rows** but did not remove them before calculating these summaries, so counts, rates, and totals may be affected.

- **Missing values:** children has 4 missing values, country 488, agent 16,340, and company 112,593. The notebook fills children with zero and labels the other missing values `Not recorded` in its working copy.
- **Record anomalies:** 180 bookings (0.15%) have zero recorded guests. There are 1,747 completed bookings with ADR at or below zero (1.46% of all rows). Some are complementary bookings, while others warrant validation.
- **Deposit type:** the notebook's notes report a 99.4% cancellation rate for Non Refund bookings (14,494 of 14,587), compared with 28.4% for No Deposit and 22.2% for Refundable bookings. This result does not support assuming that non-refundable deposits reduce cancellations; duplicate records and category definitions should be reviewed first.
- **Lead time:** the reported cancellation rate rises from 9.6% for bookings made 0–7 days before arrival to 67.7% for bookings made 366 or more days ahead. It reaches 55.5% in the 181–365 day band. These grouped results do not establish an exact day-level threshold.
- **Customer type:** Transient bookings have the highest reported cancellation rate at 40.7% and account for 36,514 cancellations. Group bookings have the lowest rate at 10.2%, across 577 bookings.
- **Distribution channel:** TA/TO is reported with high booking volume and a 41.0% cancellation rate, while Direct bookings have a 17.5% cancellation rate and slightly higher mean ADR. Profitability cannot be inferred because commission costs and resale/recovery information are not included.
- **Room assignment:** the notebook reports a 5.4% cancellation rate for bookings with a reserved/assigned room mismatch versus 41.6% for matched bookings. This likely reflects that canceled bookings may not have an assigned room; it should not be interpreted as room changes reducing cancellation.
- **Estimated canceled-booking exposure:** ADR × total nights for canceled bookings sums to **16,727,237.12** in the dataset's unlabeled currency units. City Hotel contributes 10,885,059.78 and Resort Hotel 5,842,177.34. City Hotel–Online TA is the largest hotel/channel combination at 6,222,700.93. This estimate includes duplicate rows and does not account for refunds, rebooking, commissions, or other revenue recovery, so it is not confirmed net loss.

## Conclusion and recommendations

The analysis suggests that cancellation rates vary substantially across booking lead times, deposit types, customer types, and distribution channels. The audit also found many duplicates and several anomaly categories, which should be resolved before the summaries are treated as reliable operational metrics.

Recommended next steps:

- Investigate the 31,994 exact duplicates and determine whether they are duplicate bookings, valid repeated records, or expected data structure before removing or retaining them.
- Validate the zero-guest and completed non-positive-ADR records against source systems.
- Confirm the meanings of `is_canceled`, `reservation_status`, ADR, currency, and the dataset's row grain.
- Recalculate cancellation rates and exposure after the duplicate policy is settled, and report booking counts alongside rates.
- Compare channel economics using commissions, refunds, rebooking, and realized stay revenue before changing channel strategy.
- Treat lead-time bands as exploratory segments; test any proposed cutoff on clean data and a separate time period.

## Requirements

- Python 3
- Jupyter Notebook or JupyterLab
- pandas
- NumPy
- Matplotlib

Install the packages with:

```bash
python -m pip install pandas numpy matplotlib notebook
```

## Run the notebook

1. Clone or download the repository.
2. Place an authorized copy of `EDA-Hotel-Audit.csv` beside the notebook, or update the path in the data-loading cell.
3. Install the dependencies above.
4. Start Jupyter from the project directory:

   ```bash
   jupyter notebook
   ```

5. Open `EDA-Hotel-Audit.ipynb` and run the cells from top to bottom.

## Repository contents

```text
.
├── EDA-Hotel-Audit.ipynb
├── README.md
└── EDA-Hotel-Audit.csv  # input data; not included
```
