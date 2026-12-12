
# HR Attrition Exploratory Data Analysis

A Jupyter Notebook project exploring employee attrition patterns in an HR dataset. It examines workforce composition and compares attrition across departments, job roles, overtime, income, satisfaction, and career-tenure groups.

## Project overview

The notebook profiles the dataset, checks data quality and logical consistency, and establishes an overall attrition baseline. It then uses grouped summaries and visualizations to explore which workforce segments have higher observed attrition rates, and calculates an illustrative salary-based estimate of historical attrition cost.

## Business problem and objective

Organizations need to understand employee turnover and identify patterns that may warrant further investigation. This analysis aims to:

- Describe the workforce and its overall attrition rate.
- Compare attrition across departments, job roles, overtime status, satisfaction scores, and career-tenure groups.
- Explore how monthly income relates to attrition status.
- Estimate a possible financial exposure using the notebook's stated cost assumption.

This is descriptive analysis. It does not establish why employees left, predict individual departures, or demonstrate that any proposed intervention will reduce attrition.

## Tools and technologies

- **Python 3** for analysis
- **Jupyter Notebook** for the interactive workflow
- **pandas** and **NumPy** for data inspection and calculations
- **Matplotlib** and **Seaborn** for charts

## Dataset description

The notebook reads a CSV named `IBM_HR_Anaytics.csv` from a `Downloads/` relative path. The CSV is not included with the notebook. The saved output contains **1,470 employee records** and **35 columns**, with no missing values and no exact duplicate rows reported.

The fields cover:

- **Workforce and role:** `Age`, `Gender`, `Department`, `JobRole`, `BusinessTravel`, `DistanceFromHome`, `Education`, and `EducationField`.
- **Compensation and performance:** `DailyRate`, `HourlyRate`, `MonthlyIncome`, `MonthlyRate`, `PercentSalaryHike`, and `PerformanceRating`.
- **Satisfaction and work conditions:** `EnvironmentSatisfaction`, `JobInvolvement`, `JobSatisfaction`, `RelationshipSatisfaction`, `WorkLifeBalance`, `OverTime`, and `StockOptionLevel`.
- **Tenure and career history:** `TotalWorkingYears`, `YearsAtCompany`, `YearsInCurrentRole`, `YearsSinceLastPromotion`, `YearsWithCurrManager`, `NumCompaniesWorked`, and `TrainingTimesLastYear`.
- **Outcome and identifiers:** `Attrition`, `EmployeeNumber`, plus `EmployeeCount`, `Over18`, and `StandardHours`.

The notebook treats `EmployeeNumber` as an identifier and removes it from the analysis copy. `EmployeeCount`, `Over18`, and `StandardHours` are also excluded because they do not vary in this dataset. Satisfaction, education, job level, and work-life balance fields are ordered ratings or levels; they should not automatically be interpreted as continuous measurements.

The dataset's source, collection period, currency, and representativeness are not documented in the notebook. Confirm these details before generalizing the results or using them in workforce decisions.

## Step-by-step methodology

1. **Load the CSV** into pandas and preview the employee records.
2. **Profile the data** by checking row and column counts, data types, missing values, and duplicate rows.
3. **Prepare an analysis copy** by excluding constant fields and the employee identifier from comparisons.
4. **Classify variables** as nominal categories, ordinal categories, discrete numeric values, continuous numeric values, or identifiers/invariant fields.
5. **Check tenure consistency** by testing whether any employee's `YearsAtCompany` exceeds `TotalWorkingYears`.
6. **Calculate the attrition baseline** with employee counts and percentages for employees who stayed or left.
7. **Describe workforce demographics** with charts for age, gender, education, and department.
8. **Compare attrition rates** across department and job role, and then by overtime status.
9. **Compare median monthly income** for employees who stayed and left, and visualize the distributions.
10. **Explore age and income together** with a scatterplot colored by attrition status.
11. **Examine satisfaction and career progression** by calculating attrition rates across satisfaction scores and tenure groups.
12. **Estimate historical attrition cost** using the notebook's assumption of monthly income × 12 × 1.5 for each departed employee.
13. **Review correlations** between satisfaction measures and a binary attrition flag.

## Key findings and insights

The following values are from the notebook's saved outputs:

- **Overall attrition:** 237 of 1,470 employees left (16.1%); 1,233 stayed (83.9%).
- **Department rates:** Sales has the highest attrition rate at 20.6%, followed by Human Resources at 19.0% and Research & Development at 13.8%.
- **Role rates:** Sales Representatives have the highest observed rate at 39.8%. Laboratory Technicians (23.9%) and Human Resources roles (23.1%) are also above the overall baseline.
- **Overtime:** attrition is 30.5% among employees marked as working overtime, compared with 10.4% among those not marked as working overtime.
- **Monthly income:** median monthly income is 3,202 for employees who left and 5,204 for those who stayed, a difference of 2,002 in the dataset's income units.
- **Satisfaction:** the lowest scores are associated with higher attrition in several measures. For example, the attrition rate is 22.8% at job-satisfaction score 1 versus 11.3% at score 4; it is 25.4% at environment-satisfaction score 1 versus 13.5% at score 4. Work-life-balance score 1 has a 31.2% rate, though rates do not decline steadily at every higher score.
- **Career tenure:** attrition is highest in the 0–1 year current-manager tenure group (about 28%) and generally declines across longer manager-tenure groups. Attrition by time since last promotion is less consistent.
- **Estimated cost:** applying the notebook's salary-based assumption yields an estimated total of **$20,421,738**. Research & Development accounts for about $9,834,732 and Sales about $9,784,404. This is a modeled estimate, not an audited or observed replacement-cost total.
- **Data checks:** no missing values or duplicate rows were found, and no record had `YearsAtCompany` greater than `TotalWorkingYears`.

These comparisons are unadjusted descriptive rates. Differences may reflect multiple factors, and the notebook does not test statistical significance or causal relationships. The salary-based cost formula is an assumption (1.5 times annual salary) and should be validated before use.

## Conclusion and recommendations

The analysis highlights higher observed attrition in the Sales Representative role and among employees working overtime, along with patterns involving income, satisfaction, and manager tenure. These findings can help prioritize follow-up questions, but they do not identify causes or justify individual employment decisions.

Recommended next steps:

- Review workload, scheduling, and staffing in roles with high attrition, especially Sales Representatives and overtime groups.
- Investigate pay, satisfaction, and career progression while comparing employees with similar job levels, tenure, and work context.
- Validate the attrition-cost assumption with finance or HR cost data, and label the result clearly as an estimate.
- Track attrition rates over time and evaluate retention actions with appropriate comparison groups.
- Confirm the dataset's source, time period, currency, and limitations before sharing conclusions.
- Keep results aggregated and avoid using this exploratory analysis alone to rank or make decisions about individual employees.

## Requirements

- Python 3
- Jupyter Notebook or JupyterLab
- pandas
- NumPy
- Matplotlib
- Seaborn

Install the packages with:

```bash
python -m pip install pandas numpy matplotlib seaborn notebook
```

## Run the notebook

1. Clone or download the repository.
2. Place the CSV in a local `Downloads/` folder relative to the notebook's working directory, or update the path in the data-loading cell.
3. Install the dependencies above.
4. Start Jupyter from the project directory:

   ```bash
   jupyter notebook
   ```

5. Open `EDA_HR_AUDIt.ipynb` and run the cells from top to bottom.

## Repository contents

```text
.
├── EDA_HR_AUDIt.ipynb
├── README.md
└── IBM_HR_Anaytics.csv  # input data; not included
```
