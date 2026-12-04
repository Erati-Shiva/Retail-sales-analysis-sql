# 🛒 Retail Sales Analysis Using SQL 

## 📌 Project Overview

The **Retail Sales Analysis** project uses PostgreSQL to analyze retail transaction data and generate meaningful business insights.

The project focuses on understanding sales performance, product category trends, customer purchasing behavior, monthly revenue patterns, high-value transactions, and sales activity across different times of the day.

SQL queries are used to inspect, clean, transform, and analyze retail data to support data-driven business decisions.

## 🎯 Project Objectives

- Analyze overall retail sales performance.
- Inspect dataset structure and identify missing values.
- Clean and standardize customer gender values.
- Analyze sales by product category and gender.
- Identify top-spending customers.
- Find high-value transactions.
- Analyze monthly sales and revenue trends.
- Understand customer purchasing patterns.
- Categorize transactions based on time-of-day shifts.

## 📂 Dataset Description

The project uses a `retail_sales` table containing transaction-level retail data.

| Column Name | Description |
|---|---|
| transaction_id | Unique transaction identifier (Primary Key) |
| sale_date | Date of the transaction |
| sale_time | Time of the transaction |
| customer_id | Unique customer identifier |
| age | Age of the customer |
| category | Product category |
| gender | Customer gender |
| price_per_unit | Price of one product unit |
| quantity | Number of units purchased |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

## 🛠️ Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **Database Management:** pgAdmin
- **Version Control:** Git & GitHub

## 🧹 Data Cleaning

The following data-cleaning activities are included:

- Checking dataset structure and completeness.
- Identifying missing or NULL values.
- Standardizing gender values (M/F into Male/Female).
- Checking transaction records for data-quality issues.
- Preparing data for further analysis.

## 📊 SQL Analysis & Business Questions

The project explores the following business questions:

1. What is the total revenue generated from retail sales?
2. How many transactions are recorded in the dataset?
3. What are the different product categories?
4. Which product category generates the highest revenue?
5. What is the average age of customers?
6. Which gender contributes more to sales?
7. Who are the top-spending customers?
8. Which transactions have a high total sale amount?
9. Which month generates the highest revenue?
10. How does sales activity vary across different time-of-day shifts?

## 💡 Business Insights

The SQL analysis is designed to help businesses:

- Understand overall sales performance.
- Identify profitable product categories.
- Recognize valuable customers.
- Understand customer purchasing behavior.
- Track monthly revenue trends.
- Identify peak shopping periods.
- Make better inventory and marketing decisions.

**Note:** Actual numerical findings and business conclusions will be added after importing the dataset and executing the SQL queries.

## 📁 Project Structure

```text
Retail-Sales-Analysis/
│
├── README.md
│
├── SQL/
│   └── retail_sales_analysis.sql
│
├── Dataset/
│   └── retail_sales.csv
│
└── Reports/
    └── Retail_Sales_Analysis_Report.pdf
```

*The folder structure is a suggested organization for the repository.*

## 🚀 How to Run This Project

1. Install PostgreSQL on your system.
2. Open pgAdmin or PostgreSQL Query Tool.
3. Create a database:

```sql
CREATE DATABASE retail_sales_db;
```

4. Connect to the newly created database.
5. Create the `retail_sales` table using the SQL script.
6. Import the retail sales CSV dataset.
7. Execute the data-cleaning queries.
8. Run the SQL analysis queries.
9. Review the results to identify business insights.

## 📈 Skills Demonstrated

- SQL
- SQL Queries
- Data Cleaning
- Data Exploration
- Data Aggregation
- GROUP BY and ORDER BY
- Aggregate Functions
- Date and Time Functions
- CASE Statements
- Business Data Analysis
- Problem Solving

## 🎓 Project Outcome

This project demonstrates how SQL can be used to transform raw retail transaction data into meaningful business information.

It provides practical experience in data cleaning, querying, aggregation, and business-oriented data analysis using PostgreSQL.

## 👨‍💻 Author

 **ERATI SHIVA**
GitHub: [Add Your GitHub Profile URL](https://github.com/)

LinkedIn: [Connect on LinkedIn](https://www.linkedin.com/in/erati-shiva-9a5611236/)

---

⭐ If you find this project useful, feel free to explore and share your feedback!
