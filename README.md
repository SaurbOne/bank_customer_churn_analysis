# bank_customer_churn_analysis
_This project focuses on analyzing customer churn in the banking industry to identify customer segments associated with higher attrition rates and understand customer retention patterns._

---

## Table of Contents
- <a href="#overview">Overview</a>
- <a href="#business-problem">Business Problem</a>
- <a href="#objectives">Objectives</a>
- <a href="#tools-technologies">Tools & Technologies Used</a>
- <a href="#dataset-description">Dataset Description</a>
- <a href="#data-cleaning">Data Cleaning & Preparation</a>
- <a href="#eda">Exploratory Data Analysis (EDA)</a>
- <a href="#kpis">Key Performance Indicators (KPIs)</a>
- <a href="#powerbi-dashboard">Power BI Dashboard</a>
- <a href="#dashboard-preview">Dashboard Preview</a>
- <a href="#key-insights">Key Insights and Recommendation</a>
- <a href="#project-structure">Project Structure</a>
- <a href="#author">Author</a>

---
<h2><a class="anchor" id="overview"></a>Overview</h2>

This project focuses on analyzing customer churn in the banking industry to identify customer segments associated with higher attrition rates and understand customer retention patterns.
The analysis explores customer demographics, geographical distribution, account balances, membership activity and banking product usage to identify patterns associated with customer churn.
Using Microsoft Excel, MySQL and Power BI, this project follows an end-to-end data analysis workflow, from data cleaning and preparation to SQL-based analysis, interactive dashboard development and business recommendations.

---
<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

Customer retention is an important aspect of the banking industry. Customer attrition can affect a bank's customer base and long-term business performance.
In this hypothetical business scenario, a retail bank wants to understand why customers are leaving and identify the customer segments associated with higher churn rates.
The objective is to analyze customer and account-related information to identify churn patterns and provide data-driven recommendations that could support customer retention initiatives.

---
<h2><a class="anchor" id="objectives"></a>Objectives</h2>

- Calculate the overall customer churn rate and retention rate.
- Identify customer segments with higher churn rates.
- Analyze churn patterns across different age groups and genders.
- Investigate the relationship between account balances and customer churn.
- Evaluate whether inactive customers are more likely to leave.
- Analyze customer retention based on the number of banking products.
- Identify geographical regions with higher customer churn.
- Identify customer segments with relatively high balances and high churn.
- Provide actionable business recommendations.

---
<h2><a class="anchor" id="tools-technologies"></a>Tools & Technologies Used</h2>

- Microsoft Excel: Data cleaning and preparation.
- MySQL 8.0: Data storage, SQL queries and exploratory analysis.
- Power BI: Data visualization and interactive dashboard development.

---
<h2><a class="anchor" id="dataset-description"></a>Dataset Description</h2>

The dataset contains customer demographic information and banking account details.

The data is organized into two tables:
1. Customer_Info

Contains customer demographic and personal information.

- CustomerID
- Surname
- CreditScore
- Geography
- Gender
- Age
- Tenure
- EstimatedSalary

2. Account_Info

Contains customer banking and account-related information.

- CustomerId
- Balance
- NumOfProducts
- HasCrCard
- IsActiveMember
- Exited

Key Column: Exited
- 1 = Customer has left the bank (Churned).
- 0 = Customer has remained with the bank (Retained).

The two tables are connected using CustomerID / CustomerId.

---
<h2><a class="anchor" id="data-cleaning"></a>Data Cleaning & Preparation</h2>

Data cleaning and preparation were performed using Microsoft Excel.

The following activities were carried out:
- Identified and removed duplicate records.
- Standardized inconsistent geographical category values.
- Identified and handled inconsistent and missing values.
- Removed redundant columns.
- Standardized Yes/No categorical values into binary representations (0/1).
- Standardized currency columns by removing currency symbols and ensuring numeric values.
- Prepared missing values using MySQL-compatible NULL representations.
- Validated the cleaned datasets before importing them into MySQL.
For detailed documentation, see Data Cleaning Process.

---
<h2><a class="anchor" id="eda"></a>Exploratory Data Analysis (EDA)</h2>

Using MySQL, I explored the dataset to answer the following business questions:
- How many customers are leaving the bank?
- Which customer groups are more likely to leave?
- Does customer age influence churn?
- Does account balance influence churn?
- Are inactive customers more likely to leave?
- Does the number of banking products influence customer retention?
- Are there particular geographical regions with higher churn?
- Which customer groups have relatively high balances and high churn?

---
<h2><a class="anchor" id="kpis"></a>Key Performance Indicators (KPIs)</h2>

The following KPIs were calculated to understand customer churn and retention:
- Total Customers
- Churned Customers
- Retained Customers
- Churn Rate (%)
- Retention Rate (%)
- Average Account Balance

Churn Rate Formula:
- Churn Rate = (Churned Customers / Total Customers) × 100

Retention Rate Formula:
- Retention Rate = (Retained Customers / Total Customers) × 100

---
<h2><a class="anchor" id="powerbi-dashboard"></a>Power BI Dashboard</h2>

The interactive Power BI dashboard provides an overview of customer churn and retention patterns.

It includes visualizations covering:
- Overall customer churn and retention.
- Customer demographics and age groups.
- Churn by geographical region.
- Account balance distribution and churn.
- Active vs. inactive customer churn.
- Churn based on the number of banking products.
- High-balance customer segments with higher churn.

---
<h2><a class="anchor" id="dashboard-preview"></a>Dashboard Preview</h2>

![Bank Churn Dashboard](screenshots/bank_churn_analysis.png)

---
<h2><a class="anchor" id="key-insights"></a>Key Insights and Recommendation</h2>

1. Which customer segments should the bank prioritize?
- Bank should prioritize Germans than French and Spanish people because Germans have higher churn rate.
- Bank should prioritize Females over Males, because Female customers have relatively High churn rate.
- Bank should prioritize customer who have poor credit Score because they have highest Churn rate and they more likely to leave.
- Bank should prioritize Mature Adults and Seniors because they are more likely to leave.
- Customer which has higher salary has highest churn rate.

2. What customer-retention strategies could the bank consider?
- Bank should Offer less products because customers which has more no. of products have higher Churn rate.
-- Retention strategies:
- Customer re-engagement campaigns
- Personalized banking services
- Customer feedback and satisfaction surveys
- Improve customer onboarding 
- High-value customer relationship management

3. Which customer behaviours should the bank monitor?
- The bank should monitor customer behaviours that may indicate declining engagement or potential customer attrition.
- The bank should monitor Account activity Whether customers are active or inactive.
- The bank should monitor Churn differences between cardholders and non-cardholders.

---
<h2><a class="anchor" id="project-structure"></a>Project Structure</h2>

```

Bank-Customer-Churn-Analysis/
│
├── data/
│   ├── customer_info.csv
│   ├── account_info.csv
│   └── bank_churn_data_dictionary.csv
│
├── documentation/
│   ├── business_problem.md
│   ├── business_question.md
|   ├── dax_queries.md
│   ├── insights_and_recommendations.md
│   └── kpis_graphs_charts.md
│
├── excel/
│   ├── bank_churn_data_cleaned.xlsx
│   └── data_cleaning_process.md
│
├── powerbi/
│   └── bank_churn_powerbi_dashboard.pbix
│
├── screenshots/
│   ├── bank_churn_analysis.png
│   └── bank_customer_analysis.png
│
└── README.md

```

---
<h2><a class="anchor" id="author"></a>👨‍💻 Author</h2>

**Saurabh Yadav**

Aspiring Data Analyst | Excel | SQL | Power BI

[LinkedIn](https://www.linkedin.com/in/sauro1/) | [GitHub](https://github.com/SaurbOne)

*This is a personal portfolio project created to demonstrate practical skills in data cleaning, SQL analysis, data visualization and business problem-solving.*
