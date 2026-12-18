# ChurnGuard — Customer Retention Analytics

An end-to-end customer churn analysis project using Python, PostgreSQL, and Power BI to explore customer behaviour, identify churn patterns, and understand which customer segments have higher churn rates.

The project uses the IBM Telco Customer Churn dataset to analyse how factors such as contract type, tenure, payment method, monthly charges, and subscribed services relate to customer churn.

## 1. Business Problem

Customer churn is an important challenge for subscription-based businesses. When customers discontinue their services, businesses may lose recurring revenue and need to spend additional resources acquiring new customers.

The objective of this project is to analyse historical customer data, understand the patterns associated with churn, and identify customer segments that may need greater retention attention.

## 2. Project Objectives

- Analyse overall customer churn and retention.
- Identify customer segments with higher churn rates.
- Understand the relationship between contract type and churn.
- Examine how customer tenure relates to churn.
- Analyse churn patterns across payment methods and subscribed services.
- Use statistical tests to evaluate important relationships.
- Build a Power BI dashboard to communicate the findings.
- Develop data-driven recommendations for customer retention.

## 3. Dataset Overview

**Dataset:** IBM Telco Customer Churn

The dataset contains customer information from a telecommunications company.

| Description | Value |
|---|---:|
| Total customers | 7,043 |
| Total columns | 21 |
| Churned customers | 1,869 |
| Retained customers | 5,174 |
| Overall churn rate | 26.54% |
| Retention rate | 73.46% |

The dataset includes customer demographics, account information, contract details, subscribed services, payment methods, monthly charges, total charges, and churn status.

### Data Cleaning

The following cleaning and validation steps were performed:

- Checked missing values and duplicate records.
- Removed unnecessary whitespace from relevant fields.
- Converted `TotalCharges` into a numeric data type.
- Handled 11 blank `TotalCharges` values by replacing them with 0, as these customers had zero tenure.
- Verified customer IDs for duplicates.
- Saved the cleaned dataset for further analysis.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, exploration, and statistical analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| SciPy & Statsmodels | Statistical testing |
| PostgreSQL | SQL-based customer churn analysis |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Analysis and documentation |
| Git & GitHub | Version control and project hosting |

## 5. Project Workflow

The project was completed through the following stages:

1. **Data Understanding:** Explored the dataset, columns, data types, and customer information.
2. **Data Cleaning:** Handled missing values, corrected data types, and validated records.
3. **Exploratory Data Analysis:** Examined churn patterns across customer characteristics and services.
4. **Statistical Analysis:** Applied statistical tests to evaluate relationships between customer attributes and churn.
5. **SQL Analysis:** Used PostgreSQL to analyse churn rates, customer segments, and churn concentration.
6. **Dashboard Development:** Created an interactive Power BI dashboard to present key findings.
7. **Business Insights:** Identified customer segments that may require further retention investigation.

## 6. Key Business Findings

### Overall Customer Churn

Out of 7,043 customers, 1,869 discontinued their services, resulting in an overall churn rate of 26.54%.

### Contract Type

Contract type showed a strong relationship with customer churn.

| Contract Type | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Month-to-month | 3,875 | 1,655 | 42.71% |
| One year | 1,473 | 166 | 11.27% |
| Two year | 1,695 | 48 | 2.83% |

Month-to-month customers had a substantially higher observed churn rate than customers on longer-term contracts.

### Customer Tenure

| Tenure Group | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| 0–12 months | 2,186 | 1,037 | 47.44% |
| 13–24 months | 1,024 | 294 | 28.71% |
| 25–48 months | 1,594 | 325 | 20.39% |
| 49–72 months | 2,239 | 213 | 9.51% |

Customers in the 0–12 month tenure group had the highest observed churn rate.

### Payment Method

| Payment Method | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Electronic check | 2,365 | 1,071 | 45.29% |
| Mailed check | 1,612 | 308 | 19.11% |
| Bank transfer (automatic) | 1,544 | 258 | 16.71% |
| Credit card (automatic) | 1,522 | 232 | 15.24% |

Customers using electronic checks had a noticeably higher churn rate than customers using automatic payment methods.

### Monthly Charges

The average monthly charges differed between retained and churned customers.

| Customer Status | Average Monthly Charges |
|---|---:|
| Retained | $61.27 |
| Churned | $74.44 |

Churned customers had higher average monthly charges in this dataset. This is an observed association and does not establish that higher prices caused customers to leave.

### Internet Service

| Internet Service | Customers | Churned | Churn Rate |
|---|---:|---:|---:|
| Fiber optic | 3,096 | 1,297 | 41.89% |
| DSL | 2,421 | 459 | 18.96% |
| No internet service | 1,526 | 113 | 7.40% |

Fiber optic customers had the highest observed churn rate among the internet service categories.

### Additional Service Adoption

Customers subscribed to a greater number of additional services generally showed lower churn rates across several service-count groups. This pattern suggests that service adoption is worth investigating further when studying customer retention.

## 7. Statistical Analysis

Statistical methods were used to evaluate selected relationships in the dataset.

| Analysis | Statistical Method |
|---|---|
| Contract type vs churn | Chi-square test of independence |
| Tenure vs churn | Mann–Whitney U test |
| Monthly charges vs churn | Mann–Whitney U test |
| Tenure groups vs churn | Chi-square test of independence |
| Pairwise contract churn comparisons | Two-proportion Z-tests with Holm correction |
| Association strength | Cramér's V |
| Churn rate estimation | 95% confidence intervals |

The analysis identified statistically significant differences and associations across several customer attributes.

Statistical significance does not establish causation or prove that a particular retention intervention will work.

## 8. Power BI Dashboard

The Power BI dashboard contains two pages.

### Executive Overview

This page provides a summary of customer churn, including:

- Total customers, churned customers, and churn rate.
- Churn by contract type.
- Churn by tenure group.
- Churn by payment method.
- Churn by internet service.
- Interactive slicers for customer exploration.

![Executive Overview](screenshots/executive_overview.png)

### Customer Risk Analysis

This page explores customer segments and service-related churn patterns, including:

- Technical support and churn.
- Monthly charge segments.
- Contract type and tenure combinations.
- Online security and churn.

![Customer Risk Analysis](screenshots/customer_risk_analysis.png)

## 9. Business Recommendations

Based on the observed patterns, the following areas could be investigated by the business:

1. **Improve early customer experience:** Investigate onboarding and customer support during the first year, when observed churn rates are highest.
2. **Focus on month-to-month customers:** Explore retention strategies for customers without long-term contracts.
3. **Review electronic check payments:** Understand whether payment experience, convenience, or customer preferences contribute to the higher churn rate in this group.
4. **Investigate fiber optic service experience:** Examine service quality, pricing, and customer satisfaction among fiber optic customers.
5. **Improve service engagement:** Explore whether customers using additional services have better retention outcomes.

These recommendations are investigation opportunities based on historical associations, not proven causal solutions.

## 10. Limitations

- The analysis uses a historical dataset and does not represent real-time customer behaviour.
- The findings describe associations and do not establish cause-and-effect relationships.
- No machine learning churn prediction model has been developed as part of this project.
- Customer tenure comparisons are descriptive; further survival analysis would be needed to study time-to-churn more rigorously.
- Business recommendations require validation using additional customer and operational data.

## 11. Repository Structure

```text
ChurnGuard-Customer-Retention-Analytics/
│
├── dataset/
│   ├── WA_Fn-UseC_-Telco-Customer-Churn.csv
│   └── cleaned_customer_churn.csv
│
├── notebook/
│   └── customer_churn_analysis.ipynb
│
├── sql/
│   └── churn_analysis.sql
│
├── dashboard/
│   └── churn_dashboard.pbix
│
├── screenshots/
│   ├── executive_overview.png
│   └── customer_risk_analysis.png
│
├── README.md
├── requirements.txt
└── .gitignore
```

## 12. How to Run the Project

### Step 1: Clone the Repository

```bash
git clone <your-github-repository-url>
```

### Step 2: Navigate to the Project

```bash
cd ChurnGuard-Customer-Retention-Analytics
```

### Step 3: Create a Virtual Environment

```bash
python -m venv .venv
```

Activate it on Windows:

```bash
.venv\Scripts\activate
```

### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 5: Run the Notebook

```bash
jupyter notebook
```

Open `notebooks/customer_churn_analysis.ipynb` and execute the analysis cells.

### Step 6: Run SQL Analysis

- Create a PostgreSQL database.
- Import `dataset/cleaned_customer_churn.csv` into a table named `public.customers`.
- Open `sql/churn_analysis.sql` in pgAdmin or another PostgreSQL client.
- Execute the queries.

### Step 7: Open the Power BI Dashboard

Open `dashboard/churn_dashboard.pbix` using Power BI Desktop.

---

## Author

**ChurnGuard — Customer Retention Analytics**

A data analytics portfolio project demonstrating data cleaning, exploratory analysis, statistical testing, SQL analysis, and interactive dashboard development.