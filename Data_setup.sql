-- ============================================
-- BANKING TRANSACTION & CUSTOMER ANALYTICS
-- PROJECT
-- ============================================

-- 1. CUSTOMERS
CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    customer_name VARCHAR2(100) NOT NULL,
    gender VARCHAR2(10),
    date_of_birth DATE,
    city VARCHAR2(50),
    state VARCHAR2(50),
    account_type VARCHAR2(20),
    account_open_date DATE,
    credit_score NUMBER,
    annual_income NUMBER(12,2)
);


-- 2. ACCOUNTS
CREATE TABLE accounts (
    account_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    account_number VARCHAR2(20) UNIQUE NOT NULL,
    account_type VARCHAR2(20),
    branch_code VARCHAR2(10),
    balance NUMBER(15,2) DEFAULT 0,
    account_status VARCHAR2(20),
    opened_date DATE,

    CONSTRAINT fk_account_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- 3. TRANSACTIONS
CREATE TABLE transactions (
    transaction_id NUMBER PRIMARY KEY,
    account_id NUMBER NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_type VARCHAR2(30),
    amount NUMBER(15,2),
    merchant_category VARCHAR2(50),
    payment_method VARCHAR2(30),
    transaction_status VARCHAR2(20),
    location VARCHAR2(100),

    CONSTRAINT fk_transaction_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);


-- 4. LOANS
CREATE TABLE loans (
    loan_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    loan_type VARCHAR2(30),
    loan_amount NUMBER(15,2),
    interest_rate NUMBER(5,2),
    tenure_months NUMBER,
    start_date DATE,
    end_date DATE,
    loan_status VARCHAR2(20),
    outstanding_amount NUMBER(15,2),

    CONSTRAINT fk_loan_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- 5. LOAN PAYMENTS
CREATE TABLE loan_payments (
    payment_id NUMBER PRIMARY KEY,
    loan_id NUMBER NOT NULL,
    payment_date DATE,
    payment_amount NUMBER(15,2),
    payment_status VARCHAR2(20),

    CONSTRAINT fk_payment_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
);


-- 6. BRANCHES
CREATE TABLE branches (
    branch_code VARCHAR2(10) PRIMARY KEY,
    branch_name VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    manager_name VARCHAR2(100)
);