
# Health Insurance Charges: Exploratory Data Analysis

A Jupyter Notebook project exploring how health insurance charges vary with smoking status, BMI category, age, and region. The analysis uses Python data tools to inspect the data and summarize selected relationships.

## Project overview

The notebook loads an insurance dataset, checks its structure and missing values, and performs four exploratory analyses: smoking status versus charges, BMI category versus average charges, age and smoking status versus charges, and total charges by region.

## Business problem and objective

Insurance charges can differ across customer characteristics and geographic areas. This project aims to describe patterns in the supplied dataset and identify areas for further investigation. It is exploratory: it does not estimate causal effects, assess the fairness of pricing, or prove that changing a health behavior will reduce costs.

## Tools and technologies

- **Python 3** for analysis
- **Jupyter Notebook** for the interactive workflow
- **pandas** and **NumPy** for data handling and calculations
- **Seaborn** and **Matplotlib** for charts

## Dataset description

The notebook loads `insurance.csv`, which is not included with the notebook. Its saved output reports **1,338 rows**, **7 columns**, and no missing values in those columns.

| Column | Description based on the notebook |
| --- | --- |
| `age` | Individual's age |
| `sex` | Sex category in the source data |
| `bmi` | Body mass index value |
| `children` | Number of children/dependents recorded |
| `smoker` | Smoking status (`yes` or `no`) |
| `region` | Region category |
| `charges` | Insurance charge amount; notebook charts label it in dollars |

The notebook does not document the dataset source, collection period, population, or full definitions. Confirm the source and amount units before interpreting or sharing results. The dataset is not established as employer-specific or representative of a particular insurer's current customers.

## Step-by-step methodology

1. **Load the CSV** into a pandas DataFrame.
2. **Inspect the data** with a preview, shape, and data-type summary.
3. **Check missing values** across the seven source columns.
4. **Compare median charges by smoking status** and calculate the ratio between smoker and non-smoker medians; visualize the distributions with a boxplot.
5. **Create BMI categories** using the notebook's cutoffs: underweight below 18.5, normal from 18.5 to below 25, overweight from 25 to below 30, and obese at 30 or above.
6. **Compare mean charges by BMI category** and plot the category averages.
7. **Explore age and smoking together** using a scatterplot of age versus charges, colored by smoking status.
8. **Sum charges by region**, sort the totals, and visualize the regional comparison.

## Key findings and insights

The following values are from the notebook's saved outputs:

- **Data quality:** all 1,338 rows have values for the seven columns inspected; the notebook reports no missing values.
- **Smoking status:** median charges are **$34,456.35** for smokers and **$7,345.41** for non-smokers. The smoker median is **4.69 times** the non-smoker median in this dataset.
- **BMI category:** mean charges are highest for the obese category (**$15,552.34**) and lowest for the underweight category (**$8,852.20**). Normal and overweight category means are **$10,409.34** and **$10,987.51**, respectively.
- **Age and smoking:** the scatterplot shows charges generally trending higher at older ages, with smoker observations often at higher charge levels. Some observed charges exceed $60,000. This is a visual association, not evidence that age or smoking alone caused the charge amount.
- **Regional totals:** the Southeast has the largest total charges (**about $5.36 million**), followed by the Northeast (**$4.34 million**), Northwest (**$4.04 million**), and Southwest (**$4.01 million**).

Regional totals can reflect differences in the number of records as well as differences in individual charges. The notebook does not compare regional averages or adjust for the characteristics of people in each region.

## Conclusion and recommendations

In this dataset, charges are substantially higher at the median for smokers, increase across the notebook's BMI categories, and tend to be higher among older observations. The Southeast also has the largest aggregate charge total. These are descriptive patterns within the supplied sample and should not be interpreted as causal effects or generalized without validating the data source and coverage.

Recommended next steps:

- Confirm data provenance, time period, population, and the units of `charges`.
- Compare regional average or median charges and record counts alongside totals.
- Analyze relevant factors together with a suitable statistical model and uncertainty estimates before drawing stronger conclusions.
- Treat health and demographic variables carefully; do not use these exploratory results alone to make individual coverage or pricing decisions.
- Consider documenting reproducible environment versions and adding a `requirements.txt` if the notebook will be shared as a complete project.

## Requirements

- Python 3
- Jupyter Notebook or JupyterLab
- pandas
- NumPy
- Seaborn
- Matplotlib

Install the packages with:

```bash
python -m pip install pandas numpy seaborn matplotlib notebook
```

## Run the notebook

1. Clone or download the repository.
2. Place an authorized copy of `insurance.csv` beside the notebook, or update the CSV path in its data-loading cell.
3. Install the dependencies above.
4. Start Jupyter from the project directory:

   ```bash
   jupyter notebook
   ```

5. Open `EDA-Insurance-foundation (1) (1).ipynb` and run the cells from top to bottom.

## Repository contents

```text
.
├── EDA-Insurance-foundation (1) (1).ipynb
├── README.md
└── insurance.csv  # input data; not included
```
