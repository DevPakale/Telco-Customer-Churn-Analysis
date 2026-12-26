# Telco Customer Churn Analysis

An end-to-end customer retention analytics project using Python, MySQL and Power BI. The project cleans the IBM Telco Customer Churn dataset, analyses churn across customer segments, and presents the findings in a two-page interactive dashboard.

## Project at a glance

| KPI | Result |
| --- | ---: |
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Retained customers | 5,174 |
| Overall churn rate | 26.54% |
| Monthly charges associated with churn | $139,130.85 |
| Annualized equivalent | $1,669,570.20 |

The annualized figure is the historical monthly charges associated with churned customers multiplied by 12. It is an estimate of revenue exposure, with no guarantee of future revenue loss or lost profit.

## Power BI dashboard

### Churn overview

![Power BI churn overview showing customer KPIs and churn by tenure, internet service, billing and payment method](assets/dashboard/churn-overview.png)

### Customer behaviour analysis

![Power BI customer behaviour analysis showing churn by support, security, demographics and billing](assets/dashboard/customer-behaviour.png)

### Filtered dashboard examples

**Month-to-month contract · Fiber optic**

The selected segment shows 2,128 customers, 1,162 churned customers and a 54.61% churn rate.

![Filtered churn overview for month-to-month fiber optic customers](assets/dashboard/month-to-month-fiber.png)

**Two-year contract · DSL**

The selected segment shows 628 customers, 12 churned customers and a 1.91% churn rate.

![Filtered churn overview for two-year DSL customers](assets/dashboard/two-year-dsl.png)

These screenshots reflect the selected filters. The project-wide KPIs above use the full dataset.

## Business question

How can a telecommunications company use customer data to understand churn patterns, identify segments with higher observed churn rates, and prioritize retention investigations?

## Tools and workflow

| Tool | Purpose |
| --- | --- |
| Python, Pandas, NumPy, Jupyter Notebook | Inspect data, validate fields and export a cleaned CSV |
| MySQL and SQL | Aggregate customer records and compare churn across segments |
| Power BI and DAX | Build KPI measures, calculated groups and interactive visualizations |
| PowerPoint and PDF | Communicate findings and recommendations |

1. **Inspect and clean:** Review data types, missing values, duplicate IDs and service combinations. Convert `TotalCharges` to numeric and fill the 11 blank values with zero. These records have zero tenure.
2. **Validate:** Confirm 7,043 rows, 21 columns, no missing values after cleaning and no duplicate customer IDs.
3. **Query:** Import the cleaned CSV into the `customers` table in the `telco_churn` database. Run SQL queries for overall churn, contracts, payment methods, tenure, internet service, billing, charges, revenue exposure, senior status and gender.
4. **Visualize:** Explore the Power BI report's **Churn OverView** and **Customer Behavior Analysis** pages, including KPI cards, segment charts and slicers.
5. **Interpret:** Compare segment rates and identify questions for further retention research.

## Key findings

| Segment | Observed churn rate |
| --- | ---: |
| Month-to-month contract | 42.71% |
| One-year contract | 11.27% |
| Two-year contract | 2.83% |
| Tenure of 0–12 months | 47.44% |
| Tenure of 49–72 months | 9.51% |
| Electronic check | 45.29% |
| Fiber optic internet | 41.89% |
| No tech support subscription | 41.64% |
| High monthly charges (above $70) | 35.36% |

Average monthly charges were **$74.44** for churned customers and **$61.27** for retained customers. Average tenure among churned customers was **17.98 months**.

These rates describe each segment's churned customers as a share of that segment's customers. Segments can overlap. The results show associations and do not establish causation.

### Retention opportunities

- Investigate first-year onboarding and early engagement.
- Evaluate incentives for longer contracts and review the payment experience for electronic-check customers.
- Explore fiber service quality, pricing and perceived value.
- Assess whether support and security bundles meet customer needs.

## Repository structure

```text
churn_project/
├── assets/
│   └── dashboard/
│       ├── churn-overview.png
│       ├── customer-behaviour.png
│       ├── month-to-month-fiber.png
│       └── two-year-dsl.png
├── data/
│   └── Telco-Customer-Churn.csv
├── notebook/
│   ├── cleaned_telco.ipynb
│   └── telco_churn_cleaned.csv
├── sql/
│   └── churn_analysis.sql
├── power bi/
│   └── Telco_Churn_Analysis.pbix
├── presentation/
│   └── Telco_Customer_Churn_Analysis.pptx
├── report/
│   ├── Telco_Customer_Churn_Analysis.pdf
│   └── Telco_Customer_Churn_Analysis (1).pdf
└── README.md
```

## Project files

| File | Description |
| --- | --- |
| [Original dataset](data/Telco-Customer-Churn.csv) | Raw customer records |
| [Cleaning notebook](notebook/cleaned_telco.ipynb) | Python inspection, cleaning and validation |
| [Cleaned dataset](notebook/telco_churn_cleaned.csv) | CSV used for analysis and reporting |
| [SQL analysis](sql/churn_analysis.sql) | MySQL queries for business analysis |
| [Power BI dashboard](power%20bi/Telco_Churn_Analysis.pbix) | Interactive two-page report |
| [Presentation](presentation/Telco_Customer_Churn_Analysis.pptx) | Project presentation |
| [PDF report](report/Telco_Customer_Churn_Analysis.pdf) | 12-page report version |
| [Detailed PDF report](report/Telco_Customer_Churn_Analysis%20%281%29.pdf) | 15-page report version |

## Run the project

### 1. Python and Jupyter

Install Python, then install the notebook dependencies:

```bash
python -m pip install pandas numpy notebook
jupyter notebook
```

Open `notebook/cleaned_telco.ipynb` and run the cells in order. The notebook reads `../data/Telco-Customer-Churn.csv` relative to its working directory and writes `telco_churn_cleaned.csv` there. If your kernel uses a different working directory, update the input and output paths accordingly.

### 2. MySQL

1. Create a database named `telco_churn`.
2. Import `notebook/telco_churn_cleaned.csv` into a table named `customers`, using the first row as column names.
3. Check that `tenure` and `SeniorCitizen` are integers and `MonthlyCharges` and `TotalCharges` are numeric. Keep `customerID` as text.
4. Open [churn_analysis.sql](sql/churn_analysis.sql) in MySQL Workbench and run the queries.

### 3. Power BI

Open [Telco_Churn_Analysis.pbix](power%20bi/Telco_Churn_Analysis.pbix) in Power BI Desktop. If the data source points to the original machine, update the CSV path in Power Query to your local cleaned dataset and refresh. Use the dashboard slicers to explore contract and internet-service segments.

## Dataset

The project uses the IBM Telco Customer Churn dataset supplied in `data/`. It contains 7,043 customer records and 21 columns covering demographics, subscriptions, billing and the `Churn` target. The analysis is descriptive and reflects this dataset's customer population. No predictive model was trained.
