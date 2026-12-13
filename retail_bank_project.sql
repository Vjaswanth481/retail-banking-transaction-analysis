/*
RETAIL BANKING TRANSACTION ANALYSIS
MySQL 8.0 project starter + analysis queries
Run this script in MySQL Workbench (File > Open SQL Script, then lightning bolt).
Import CSV files AFTER creating the tables, using Server > Table Data Import Wizard.
*/

CREATE DATABASE IF NOT EXISTS retail_banking;
USE retail_banking;

-- Drop child tables first if you need to rebuild from scratch.
-- Uncomment the following lines only if you want to DELETE existing project data:
-- DROP TABLE IF EXISTS loan_payments, transactions, cards, loans, accounts, customers, branches;

CREATE TABLE IF NOT EXISTS branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    state VARCHAR(10) NOT NULL,
    region VARCHAR(30) NOT NULL,
    opening_date DATE NOT NULL,
    employee_count INT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(20) NOT NULL,
    city VARCHAR(60) NOT NULL,
    state VARCHAR(10) NOT NULL,
    customer_since DATE NOT NULL,
    kyc_status VARCHAR(20) NOT NULL,
    segment VARCHAR(30) NOT NULL,
    annual_income DECIMAL(14,2) NOT NULL,
    credit_score INT NOT NULL,
    is_active VARCHAR(3) NOT NULL,
    CHECK (annual_income >= 0),
    CHECK (credit_score BETWEEN 300 AND 900),
    CHECK (is_active IN ('Yes','No'))
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS accounts (
    account_id VARCHAR(15) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    branch_id VARCHAR(10) NOT NULL,
    account_type VARCHAR(40) NOT NULL,
    open_date DATE NOT NULL,
    close_date DATE NULL,
    current_balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    interest_rate DECIMAL(6,3) NOT NULL DEFAULT 0,
    overdraft_limit DECIMAL(15,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_accounts_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_accounts_branch FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    CHECK (current_balance >= 0),
    CHECK (interest_rate >= 0),
    CHECK (overdraft_limit >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS loans (
    loan_id VARCHAR(10) PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    branch_id VARCHAR(10) NOT NULL,
    loan_type VARCHAR(40) NOT NULL,
    principal_amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(6,3) NOT NULL,
    tenure_months INT NOT NULL,
    disbursement_date DATE NOT NULL,
    maturity_date DATE NOT NULL,
    emi_amount DECIMAL(15,2) NOT NULL,
    outstanding_balance DECIMAL(15,2) NOT NULL,
    loan_status VARCHAR(25) NOT NULL,
    purpose VARCHAR(60) NOT NULL,
    CONSTRAINT fk_loans_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_loans_branch FOREIGN KEY (branch_id) REFERENCES branches(branch_id),
    CHECK (principal_amount >= 0),
    CHECK (outstanding_balance >= 0),
    CHECK (tenure_months > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id VARCHAR(15) PRIMARY KEY,
    account_id VARCHAR(15) NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_time TIME NOT NULL,
    transaction_type VARCHAR(30) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    channel VARCHAR(30) NOT NULL,
    description VARCHAR(100) NOT NULL,
    balance_after DECIMAL(15,2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_transactions_account FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CHECK (amount >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cards (
    card_id VARCHAR(15) PRIMARY KEY,
    account_id VARCHAR(15) NOT NULL,
    card_type VARCHAR(20) NOT NULL,
    issue_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    credit_limit DECIMAL(15,2) NOT NULL DEFAULT 0,
    outstanding_balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    reward_points INT NOT NULL DEFAULT 0,
    is_active VARCHAR(3) NOT NULL,
    network VARCHAR(30) NOT NULL,
    CONSTRAINT fk_cards_account FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CHECK (credit_limit >= 0),
    CHECK (outstanding_balance >= 0),
    CHECK (reward_points >= 0),
    CHECK (is_active IN ('Yes','No'))
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS loan_payments (
    payment_id VARCHAR(15) PRIMARY KEY,
    loan_id VARCHAR(10) NOT NULL,
    payment_date DATE NOT NULL,
    scheduled_amount DECIMAL(15,2) NOT NULL,
    paid_amount DECIMAL(15,2) NOT NULL,
    principal_paid DECIMAL(15,2) NOT NULL,
    interest_paid DECIMAL(15,2) NOT NULL,
    penalty DECIMAL(15,2) NOT NULL DEFAULT 0,
    days_late INT NOT NULL DEFAULT 0,
    payment_method VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_payments_loan FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    CHECK (scheduled_amount >= 0),
    CHECK (paid_amount >= 0),
    CHECK (penalty >= 0),
    CHECK (days_late >= 0)
) ENGINE=InnoDB;

-- Helpful indexes for common joins and filters
CREATE INDEX idx_accounts_customer ON accounts(customer_id);
CREATE INDEX idx_accounts_branch ON accounts(branch_id);
CREATE INDEX idx_loans_customer ON loans(customer_id);
CREATE INDEX idx_loans_branch ON loans(branch_id);
CREATE INDEX idx_transactions_account_date ON transactions(account_id, transaction_date);
CREATE INDEX idx_payments_loan_date ON loan_payments(loan_id, payment_date);
CREATE INDEX idx_cards_account ON cards(account_id);

-- After importing all seven CSVs, run the verification queries below.
-- Expected row counts: customers 500, accounts 700, branches 40,
-- transactions 5000, loans 300, loan_payments 2000, cards 600.

-- DATA VALIDATION
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL SELECT 'branches', COUNT(*) FROM branches
UNION ALL SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL SELECT 'loans', COUNT(*) FROM loans
UNION ALL SELECT 'loan_payments', COUNT(*) FROM loan_payments
UNION ALL SELECT 'cards', COUNT(*) FROM cards;

-- Latest transaction date in the supplied data (use this as "today" for time-based analysis)
SELECT MAX(transaction_date) AS analysis_as_of_date FROM transactions;

-- BASIC ANALYSIS 
-- Total customers
SELECT COUNT(*) AS total_customers FROM customers;

-- Total accounts
SELECT COUNT(*) AS total_accounts FROM accounts;

-- Different account types
SELECT DISTINCT account_type FROM accounts ORDER BY account_type;

-- Active customers
SELECT COUNT(*) AS active_customers FROM customers WHERE is_active = 'Yes';

-- Different transaction types
SELECT DISTINCT transaction_type FROM transactions ORDER BY transaction_type;

-- Total amount of completed transactions
SELECT ROUND(SUM(amount),2) AS completed_transaction_amount
FROM transactions WHERE status = 'Completed';

-- Different loan types
SELECT DISTINCT loan_type FROM loans ORDER BY loan_type;

-- Total number of loans
SELECT COUNT(*) AS total_loans FROM loans;

-- Different card types
SELECT DISTINCT card_type FROM cards ORDER BY card_type;

-- Total outstanding loan balance
SELECT ROUND(SUM(outstanding_balance),2) AS total_outstanding_loan_balance FROM loans;

-- CUSTOMER PROFILE & SEGMENTATION
-- Customer count and average financial profile by segment
SELECT segment, COUNT(*) AS customers,
       ROUND(AVG(annual_income),2) AS avg_annual_income,
       ROUND(AVG(credit_score),1) AS avg_credit_score
FROM customers
GROUP BY segment
ORDER BY customers DESC;

-- Customer distribution by KYC status and activity
SELECT kyc_status, is_active, COUNT(*) AS customer_count
FROM customers
GROUP BY kyc_status, is_active
ORDER BY customer_count DESC;

-- Customer distribution by state
SELECT state, COUNT(*) AS customer_count
FROM customers
GROUP BY state
ORDER BY customer_count DESC;

-- Customer tenure: use latest transaction date as the analysis date
SELECT customer_id, customer_since,
       TIMESTAMPDIFF(YEAR, customer_since, (SELECT MAX(transaction_date) FROM transactions)) AS tenure_years
FROM customers
ORDER BY tenure_years DESC
LIMIT 10;

--  ACCOUNT USAGE & BRANCH ACTIVITY
-- Account counts and balances by account type
SELECT account_type, COUNT(*) AS account_count,
       ROUND(SUM(current_balance),2) AS total_balance,
       ROUND(AVG(current_balance),2) AS avg_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;

-- Branch performance: accounts, balances and customer reach
SELECT b.branch_id, b.branch_name, b.city, b.state,
       COUNT(a.account_id) AS account_count,
       COUNT(DISTINCT a.customer_id) AS unique_customers,
       ROUND(SUM(a.current_balance),2) AS total_account_balance
FROM branches b
LEFT JOIN accounts a ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name, b.city, b.state
ORDER BY total_account_balance DESC;

-- Active vs closed account comparison
SELECT status, COUNT(*) AS account_count,
       ROUND(AVG(current_balance),2) AS avg_balance
FROM accounts
GROUP BY status;

--  TRANSACTION PATTERNS
-- Transactions by type
SELECT transaction_type, COUNT(*) AS txn_count,
       ROUND(SUM(amount),2) AS total_amount,
       ROUND(AVG(amount),2) AS avg_amount
FROM transactions
WHERE status = 'Completed'
GROUP BY transaction_type
ORDER BY total_amount DESC;

-- Transactions by channel and status
SELECT channel, status, COUNT(*) AS txn_count,
       ROUND(SUM(amount),2) AS total_amount
FROM transactions
GROUP BY channel, status
ORDER BY channel, status;

-- Monthly completed transaction trend
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
       COUNT(*) AS txn_count, ROUND(SUM(amount),2) AS total_amount
FROM transactions
WHERE status = 'Completed'
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;

-- Top 10 accounts by completed transaction value
SELECT a.account_id, a.customer_id, COUNT(t.transaction_id) AS completed_txns,
       ROUND(SUM(t.amount),2) AS total_transaction_value
FROM accounts a
JOIN transactions t ON a.account_id = t.account_id
WHERE t.status = 'Completed'
GROUP BY a.account_id, a.customer_id
ORDER BY total_transaction_value DESC
LIMIT 10;

--  LOAN PERFORMANCE & REPAYMENT BEHAVIOUR
-- Loan portfolio by type and status
SELECT loan_type, loan_status, COUNT(*) AS loan_count,
       ROUND(SUM(principal_amount),2) AS principal_total,
       ROUND(SUM(outstanding_balance),2) AS outstanding_total
FROM loans
GROUP BY loan_type, loan_status
ORDER BY outstanding_total DESC;

-- Repayment behaviour by payment status
SELECT status, COUNT(*) AS payment_count,
       ROUND(SUM(scheduled_amount),2) AS scheduled_total,
       ROUND(SUM(paid_amount),2) AS paid_total,
       ROUND(SUM(penalty),2) AS penalty_total,
       ROUND(AVG(days_late),1) AS avg_days_late
FROM loan_payments
GROUP BY status
ORDER BY payment_count DESC;

-- Late or missed payments by loan type
SELECT l.loan_type, COUNT(*) AS late_or_missed_payments,
       ROUND(SUM(lp.penalty),2) AS total_penalties,
       ROUND(AVG(lp.days_late),1) AS avg_days_late
FROM loans l
JOIN loan_payments lp ON l.loan_id = lp.loan_id
WHERE lp.status IN ('Late','Missed')
GROUP BY l.loan_type
ORDER BY late_or_missed_payments DESC;

-- Branch-wise outstanding loan portfolio
SELECT b.branch_id, b.branch_name, b.city,
       COUNT(l.loan_id) AS loan_count,
       ROUND(SUM(l.outstanding_balance),2) AS total_outstanding
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY total_outstanding DESC;

--  CARD USAGE & PRODUCT ENGAGEMENT
-- Card portfolio by card type and network
SELECT card_type, network, COUNT(*) AS card_count,
       SUM(CASE WHEN is_active = 'Yes' THEN 1 ELSE 0 END) AS active_cards,
       ROUND(SUM(outstanding_balance),2) AS total_card_outstanding,
       SUM(reward_points) AS total_reward_points
FROM cards
GROUP BY card_type, network
ORDER BY card_count DESC;

-- Card balances compared with credit limits
SELECT card_type, COUNT(*) AS card_count,
       ROUND(AVG(credit_limit),2) AS avg_credit_limit,
       ROUND(AVG(outstanding_balance),2) AS avg_outstanding,
       ROUND(AVG(CASE WHEN credit_limit > 0
           THEN outstanding_balance / credit_limit * 100 END),2) AS avg_utilization_pct
FROM cards
GROUP BY card_type;

-- Customers using multiple banking products (accounts, cards, loans)
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(DISTINCT a.account_id) AS account_count,
       COUNT(DISTINCT cd.card_id) AS card_count,
       COUNT(DISTINCT l.loan_id) AS loan_count
FROM customers c
LEFT JOIN accounts a ON c.customer_id = a.customer_id
LEFT JOIN cards cd ON a.account_id = cd.account_id
LEFT JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING account_count > 0 AND (card_count > 0 OR loan_count > 0)
ORDER BY account_count DESC, card_count DESC, loan_count DESC;

-- Customers with all three products
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
WHERE EXISTS (SELECT 1 FROM accounts a WHERE a.customer_id = c.customer_id)
  AND EXISTS (SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id)
  AND EXISTS (
      SELECT 1 FROM accounts a
      JOIN cards cd ON cd.account_id = a.account_id
      WHERE a.customer_id = c.customer_id
  );

-- DATA QUALITY: orphan checks should each return 0
SELECT COUNT(*) AS accounts_without_customer
FROM accounts a LEFT JOIN customers c ON a.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS transactions_without_account
FROM transactions t LEFT JOIN accounts a ON t.account_id = a.account_id
WHERE a.account_id IS NULL;

SELECT COUNT(*) AS payments_without_loan
FROM loan_payments p LEFT JOIN loans l ON p.loan_id = l.loan_id
WHERE l.loan_id IS NULL;
