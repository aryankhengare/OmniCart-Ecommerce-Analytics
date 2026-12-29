# 🛒 OmniCart – E-Commerce Sales, Customer & Operations Analytics

**An End-to-End Data Analytics Portfolio Project**

A complete data analytics project exploring e-commerce sales performance, customer behaviour, product performance, payment outcomes, delivery efficiency, and returns using Python, SQL, MySQL, and Power BI.

> **Project type:** Self-directed portfolio project using synthetic data. OmniCart is a fictional e-commerce company and is not an actual client or employer.

---

## 📌 Project Overview

The objective of this project was to simulate a real-world business analytics assignment and transform raw e-commerce data into meaningful business insights.

The project follows an end-to-end analytics workflow:

1. Data exploration and quality assessment using Python.
2. Data cleaning and preprocessing using Pandas.
3. Data analysis using MySQL and advanced SQL queries.
4. Business KPI development and analysis.
5. Interactive dashboard development using Power BI.
6. Business insights and recommendations.

## 🎯 Business Objectives

- Analyse monthly and yearly sales performance.
- Identify high-performing product categories.
- Understand customer purchasing and repeat purchase behaviour.
- Evaluate sales channel performance.
- Measure payment success and failure rates.
- Analyse delivery performance and return patterns.
- Identify potential areas for business improvement.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and cleaning |
| Pandas | Data manipulation and preprocessing |
| MySQL | Database management |
| SQL | Business analysis and KPI calculations |
| Power BI | Interactive dashboards and visualisation |
| Excel | Supporting data review and analysis |
| Git & GitHub | Version control and project documentation |

## 📂 Project Structure

```text
OmniCart_100K_Dataset/
│
├── cleaned data/
│   └── cleaned.csv
│
├── data cleaning/
│   ├── data cleaning.py
│   ├── data clening audit 1 .py
│   └── cleaning report
│
├── power bi dashboard/
│   ├── omnicart data.pbix
│   └── Dashboard Screenshots
│
├── presentation/
│   └── OMNICART.pdf
│
├── raw data/
│   ├── omnicart_orders_raw.csv
│   └── DATA_DICTIONARY.md
│
├── requirement/
│   └── omnicart reuirement.pdf
│
├── sql analysis/
│   └── buissnes_questions.sql
│
└── README.md
```

## 🧹 Data Cleaning & Preparation

The original dataset contained **100,200 rows and 25 columns**.

Data quality checks and cleaning included:

- Identifying and removing 200 exact duplicate records.
- Handling missing values.
- Converting date columns into appropriate date formats.
- Standardising inconsistent text values and categorical data.
- Identifying invalid quantity values.
- Detecting discount percentages outside the valid range.
- Performing data validation and maintaining cleaning records.

**Final cleaned dataset:** 100,000 rows.

Missing values were handled according to their business meaning rather than blindly replacing every missing value.

## 📊 SQL Analysis

SQL was used to answer 15 business questions covering sales, customers, products, payments, delivery, and returns.

Key SQL concepts used:

- SELECT, WHERE, GROUP BY and HAVING
- Aggregate functions
- CASE statements
- Common Table Expressions (CTEs)
- Subqueries
- JOIN operations
- Window functions
- RANK() and DENSE_RANK()
- LAG()
- Date functions
- Conditional aggregation

## 📈 Power BI Dashboard

The Power BI report contains five analytical sections:

### 1. Executive Overview
- Overall sales and profit KPIs
- Monthly sales trends
- Category and channel performance
- City-level sales analysis

### 2. Customer Insights
- Customer spending analysis
- Repeat purchase rate
- Customer segmentation
- Customer purchasing patterns

### 3. Product Performance
- Category-wise sales and profit
- Product sales rankings
- Units sold
- Product return-rate analysis

### 4. Operations Analytics
- Payment success rate
- Payment method performance
- Average delivery time
- Return reason analysis

### 5. Data Quality
- Data quality indicators
- Missing and duplicate records
- Data validation observations

## 🔍 Key Business Insights

The analysis highlighted the following observations:

- **Sales performance:** Recorded annual net sales remained relatively stable across 2024–2026, indicating limited overall growth.
- **Sales channels:** Mobile App and Website were major contributors to recorded sales.
- **Product categories:** Fashion and Electronics were among the strongest categories by recorded sales.
- **Customer retention:** The repeat purchase rate was approximately 35.28% among qualifying customers.
- **Customer spending:** Average customer spending was approximately ₹7.14K based on the selected analysis filters.
- **Payment performance:** The calculated payment success rate was 75.03%, excluding pending payments from its denominator.
- **Delivery performance:** Average delivery time was approximately 5.52 days.
- **Returns:** Common recorded return reasons included changed mind, wrong item, size issues, and damaged products.

## 💡 Business Recommendations

Based on the analysis, the following actions could be investigated:

1. Explore strategies to improve customer retention and repeat purchases.
2. Investigate growth opportunities in lower-performing product categories.
3. Review product handling and packaging processes to reduce damaged-item returns.
4. Investigate order fulfilment and product accuracy to reduce wrong-item returns.
5. Identify opportunities to improve delivery efficiency.
6. Review unsuccessful and pending payment patterns to improve payment completion.

These are recommendations for further investigation, not proven causes of the observed business patterns.

## ⚠️ Data Limitations

This project uses a synthetic dataset created for learning and portfolio demonstration.

- The dataset covers only three years.
- Some records contain missing or invalid values.
- Product identifiers were found to have inconsistent category and brand mappings.
- Therefore, product-level and brand-level findings should be treated as exploratory rather than definitive.
- The available data does not contain enough operational detail to establish the causes of delivery delays or returns.
- The analysis represents the available dataset and selected metric definitions, not audited financial performance.

## 📁 Project Deliverables

- Python data cleaning scripts
- Raw and cleaned datasets
- Data quality report
- SQL business analysis queries
- Interactive Power BI dashboard
- Project presentation PDF

## 👨‍💻 Author

**Aryan Khengare**

BBA CA Student | Aspiring Data Analyst | AI Enthusiast

**Technical Skills:** Python, Pandas, SQL, MySQL, Excel, Power BI

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

**Project:** OmniCart – E-Commerce Sales, Customer & Operations Analytics
