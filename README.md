#  Retail Banking Transaction Analysis

##  Project Overview
The **Retail Banking Transaction Analysis** project focuses on analyzing banking operations using MySQL. The objective is to understand customer profiles, account activities, transaction patterns, loan performance, repayment behavior, and card usage.

This project uses SQL queries to extract meaningful insights from banking data and support data-driven business decisions.

##  Project Objectives
- Analyze customer demographics and segmentation.
- Understand account distribution and balances.
- Identify transaction trends and customer spending patterns.
- Evaluate loan performance and repayment behavior.
- Analyze credit card usage and outstanding balances.
- Identify customers using multiple banking products.
- Perform data validation and quality checks.

##  Tools & Technologies
- **Database:** MySQL 8.0
- **IDE:** MySQL Workbench
- **Language:** SQL
- **Data Analysis:** SQL Queries

##  Database Structure

The project contains seven tables:

| Table Name | Description |
|---|---|
| branches | Stores branch information |
| customers | Stores customer details |
| accounts | Contains customer account information |
| transactions | Stores banking transaction records |
| loans | Contains loan details |
| loan_payments | Stores loan repayment information |
| cards | Contains debit and credit card details |

## Project Modules

### 1. Customer Profile & Segmentation
- Customer distribution by segment.
- Average annual income and credit score.
- Customer distribution by KYC status.
- Customer distribution by state.
- Customer tenure analysis.

### 2. Account Usage & Branch Activity
- Account counts by account type.
- Total and average account balances.
- Branch-wise account performance.
- Active versus closed account analysis.

### 3. Transaction Analysis
- Transactions by transaction type.
- Transaction analysis by channel and status.
- Monthly transaction trends.
- Top 10 accounts by transaction value.

### 4. Loan Performance & Repayment Analysis
- Loan portfolio by type and status.
- Outstanding loan balance analysis.
- Repayment behavior by payment status.
- Late and missed payment analysis.
- Branch-wise outstanding loan portfolio.

### 5. Card Usage & Product Engagement
- Card distribution by card type and network.
- Active card analysis.
- Credit limit and outstanding balance analysis.
- Credit utilization percentage.
- Customers using multiple banking products.

### 6. Data Quality & Validation
- Table row count verification.
- Identification of orphan records.
- Foreign key relationship validation.
- Data consistency checks.

##  SQL Concepts Used

- CREATE DATABASE and CREATE TABLE
- PRIMARY KEY and FOREIGN KEY
- JOINS (INNER JOIN and LEFT JOIN)
- GROUP BY and ORDER BY
- Aggregate Functions (COUNT, SUM, AVG)
- Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- EXISTS
- HAVING
- Date Functions
- Indexing
- Constraints

##  How to Run the Project

1. Install MySQL 8.0 and MySQL Workbench.
2. Open MySQL Workbench.
3. Open the `retail_bank_project.sql` file.
4. Execute the SQL script to create the database and tables.
5. Import the seven CSV datasets using the Table Data Import Wizard.
6. Execute the data validation queries.
7. Run the analysis queries to generate insights.

##  Expected Dataset Size

| Table | Expected Records |
|---|---:|
| Customers | 500 |
| Accounts | 700 |
| Branches | 40 |
| Transactions | 5,000 |
| Loans | 300 |
| Loan Payments | 2,000 |
| Cards | 600 |

## Key Learning Outcomes

- Developed practical experience in MySQL.
- Learned relational database design.
- Improved SQL querying and data analysis skills.
- Practiced joining multiple related tables.
- Learned to analyze business performance using SQL.
- Applied indexing and data validation techniques.

## Project Type
SQL Data Analytics Project

**Domain:** Retail Banking

**Technology:** MySQL 8.0

---

**Author:** Your Name

**Role:** Aspiring Data Analyst
