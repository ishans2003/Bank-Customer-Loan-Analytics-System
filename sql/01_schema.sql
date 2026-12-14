DROP DATABASE IF EXISTS bank_analytics;
CREATE DATABASE bank_analytics CHARACTER SET utf8mb4;
USE bank_analytics;

CREATE TABLE branches (
    branch_id     INT PRIMARY KEY AUTO_INCREMENT,
    branch_name   VARCHAR(60)  NOT NULL,
    city          VARCHAR(40)  NOT NULL,
    state         VARCHAR(40)  NOT NULL,
    manager_name  VARCHAR(60)  NOT NULL,
    opened_date   DATE         NOT NULL
);

CREATE TABLE customers (
    customer_id    INT PRIMARY KEY AUTO_INCREMENT,
    first_name     VARCHAR(40)  NOT NULL,
    last_name      VARCHAR(40)  NOT NULL,
    gender         ENUM('M','F') NOT NULL,
    date_of_birth  DATE         NOT NULL,
    email          VARCHAR(80)  NOT NULL UNIQUE,
    phone          VARCHAR(15)  NOT NULL,
    city           VARCHAR(40)  NOT NULL,
    state          VARCHAR(40)  NOT NULL,
    annual_income  DECIMAL(12,2) NOT NULL CHECK (annual_income >= 0),
    credit_score   SMALLINT     NOT NULL CHECK (credit_score BETWEEN 300 AND 900),
    joined_date    DATE         NOT NULL,
    branch_id      INT          NOT NULL,
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE accounts (
    account_id    INT PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT NOT NULL,
    branch_id     INT NOT NULL,
    account_type  ENUM('Savings','Current','Salary') NOT NULL,
    balance       DECIMAL(14,2) NOT NULL DEFAULT 0,
    opened_date   DATE NOT NULL,
    status        ENUM('Active','Dormant','Closed') NOT NULL DEFAULT 'Active',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id     INT NOT NULL,
    txn_type       ENUM('Deposit','Withdrawal','Transfer','Payment') NOT NULL,
    amount         DECIMAL(12,2) NOT NULL CHECK (amount > 0),
    txn_date       DATE NOT NULL,
    channel        ENUM('ATM','Online','Branch','UPI') NOT NULL,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE loans (
    loan_id         INT PRIMARY KEY AUTO_INCREMENT,
    customer_id     INT NOT NULL,
    branch_id       INT NOT NULL,
    loan_type       ENUM('Home','Personal','Auto','Education','Business') NOT NULL,
    principal       DECIMAL(14,2) NOT NULL,
    interest_rate   DECIMAL(4,2)  NOT NULL,
    tenure_months   SMALLINT      NOT NULL,
    start_date      DATE          NOT NULL,
    status          ENUM('Active','Closed','Defaulted') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id)   REFERENCES branches(branch_id)
);

CREATE TABLE loan_payments (
    payment_id      INT PRIMARY KEY AUTO_INCREMENT,
    loan_id         INT NOT NULL,
    payment_date    DATE NOT NULL,
    amount_paid     DECIMAL(12,2) NOT NULL,
    payment_status  ENUM('On Time','Late','Missed') NOT NULL,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);

CREATE INDEX idx_accounts_customer   ON accounts(customer_id);
CREATE INDEX idx_txn_account_date    ON transactions(account_id, txn_date);
CREATE INDEX idx_loans_customer      ON loans(customer_id);
CREATE INDEX idx_payments_loan       ON loan_payments(loan_id);
