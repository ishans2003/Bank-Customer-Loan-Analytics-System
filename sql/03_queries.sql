
USE bank_analytics;

-- Q1. All customers living in Delhi
SELECT customer_id, first_name, last_name, city FROM customers WHERE city = 'Delhi';

-- Q2. Customers with a credit score of 750 or above, best first
SELECT customer_id, first_name, last_name, credit_score FROM customers WHERE credit_score >= 750 ORDER BY credit_score DESC;

-- Q3. Accounts holding more than 100,000
SELECT account_id, customer_id, account_type, balance FROM accounts WHERE balance > 100000 ORDER BY balance DESC;

-- Q4. Transactions above 50,000
SELECT transaction_id, account_id, txn_type, amount, txn_date FROM transactions WHERE amount > 50000 ORDER BY amount DESC;

-- Q5. Active loans with type and principal
SELECT loan_id, customer_id, loan_type, principal FROM loans WHERE status = 'Active' ORDER BY principal DESC;

-- Q6. Customers who joined in 2023
SELECT customer_id, first_name, last_name, joined_date FROM customers WHERE YEAR(joined_date) = 2023 ORDER BY joined_date;

-- Q7. Dormant accounts
SELECT account_id, customer_id, account_type, balance FROM accounts WHERE status = 'Dormant';

-- Q8. Branches located in Maharashtra
SELECT branch_id, branch_name, city FROM branches WHERE state = 'Maharashtra';

-- Q9. Top 10 customers by annual income
SELECT customer_id, first_name, last_name, annual_income FROM customers ORDER BY annual_income DESC, customer_id LIMIT 10;

-- Q10. Loans with an interest rate between 8% and 11%
SELECT loan_id, loan_type, interest_rate FROM loans WHERE interest_rate BETWEEN 8 AND 11 ORDER BY interest_rate;

-- Q11. Customers per city
SELECT city, COUNT(*) AS customers FROM customers GROUP BY city ORDER BY customers DESC;

-- Q12. Number of accounts by type
SELECT account_type, COUNT(*) AS accounts FROM accounts GROUP BY account_type;

-- Q13. Total balance by account type
SELECT account_type, ROUND(SUM(balance),2) AS total_balance FROM accounts GROUP BY account_type ORDER BY total_balance DESC;

-- Q14. Average balance per branch
SELECT branch_id, ROUND(AVG(balance),2) AS avg_balance FROM accounts GROUP BY branch_id ORDER BY avg_balance DESC;

-- Q15. Total transaction amount per transaction type
SELECT txn_type, COUNT(*) AS txns, ROUND(SUM(amount),2) AS total_amount FROM transactions GROUP BY txn_type ORDER BY total_amount DESC;

-- Q16. Transactions per channel
SELECT channel, COUNT(*) AS txns FROM transactions GROUP BY channel ORDER BY txns DESC;

-- Q17. Total loan principal by loan type
SELECT loan_type, COUNT(*) AS loans, SUM(principal) AS total_principal FROM loans GROUP BY loan_type ORDER BY total_principal DESC;

-- Q18. Average interest rate per loan type
SELECT loan_type, ROUND(AVG(interest_rate),2) AS avg_rate FROM loans GROUP BY loan_type ORDER BY avg_rate;

-- Q19. Loans by status
SELECT status, COUNT(*) AS loans FROM loans GROUP BY status;

-- Q20. Transaction volume by month (2025)
SELECT DATE_FORMAT(txn_date,'%Y-%m') AS month, COUNT(*) AS txns, ROUND(SUM(amount),2) AS total_amount
FROM transactions WHERE YEAR(txn_date) = 2025 GROUP BY month ORDER BY month;

-- Q21. Average credit score by city
SELECT city, ROUND(AVG(credit_score),1) AS avg_score FROM customers GROUP BY city ORDER BY avg_score DESC;

-- Q22. Branches that hold more than 20 accounts
SELECT branch_id, COUNT(*) AS accounts FROM accounts GROUP BY branch_id HAVING COUNT(*) > 20 ORDER BY accounts DESC;

-- Q23. Each customer's accounts with type and balance
SELECT c.customer_id, c.first_name, c.last_name, a.account_type, a.balance
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id ORDER BY c.customer_id, a.account_id;

-- Q24. Customers with their home branch name
SELECT c.customer_id, c.first_name, c.last_name, b.branch_name
FROM customers c JOIN branches b ON b.branch_id = c.branch_id ORDER BY c.customer_id;

-- Q25. Accounts with branch name and city
SELECT a.account_id, a.account_type, b.branch_name, b.city
FROM accounts a JOIN branches b ON b.branch_id = a.branch_id ORDER BY a.account_id;

-- Q26. Customers with their loans
SELECT c.customer_id, c.first_name, c.last_name, l.loan_type, l.principal, l.status
FROM customers c JOIN loans l ON l.customer_id = c.customer_id ORDER BY l.principal DESC;

-- Q27. Loan payments with customer name
SELECT lp.payment_id, c.first_name, c.last_name, lp.payment_date, lp.amount_paid, lp.payment_status
FROM loan_payments lp JOIN loans l ON l.loan_id = lp.loan_id JOIN customers c ON c.customer_id = l.customer_id
ORDER BY lp.payment_date DESC LIMIT 50;

-- Q28. Customers with no loans
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c LEFT JOIN loans l ON l.customer_id = c.customer_id WHERE l.loan_id IS NULL;

-- Q29. Customers who have no account
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c LEFT JOIN accounts a ON a.customer_id = c.customer_id WHERE a.account_id IS NULL;

-- Q30. Transactions with customer name and branch
SELECT t.transaction_id, c.first_name, c.last_name, b.branch_name, t.txn_type, t.amount
FROM transactions t JOIN accounts a ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id JOIN branches b ON b.branch_id = a.branch_id
ORDER BY t.amount DESC LIMIT 50;

-- Q31. Total balance per customer
SELECT c.customer_id, c.first_name, c.last_name, ROUND(SUM(a.balance),2) AS total_balance
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name ORDER BY total_balance DESC;

-- Q32. Per loan: principal vs total repaid so far
SELECT l.loan_id, l.loan_type, l.principal, ROUND(COALESCE(SUM(lp.amount_paid),0),2) AS total_paid
FROM loans l LEFT JOIN loan_payments lp ON lp.loan_id = l.loan_id GROUP BY l.loan_id, l.loan_type, l.principal ORDER BY l.loan_id;

-- Q33. Loan portfolio per branch
SELECT b.branch_name, COUNT(l.loan_id) AS loans, COALESCE(SUM(l.principal),0) AS total_principal
FROM branches b LEFT JOIN loans l ON l.branch_id = b.branch_id GROUP BY b.branch_id, b.branch_name ORDER BY total_principal DESC;

-- Q34. Customers who hold a Savings account AND a loan
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id AND a.account_type = 'Savings'
JOIN loans l ON l.customer_id = c.customer_id ORDER BY c.customer_id;

-- Q35. Accounts with a balance above the overall average
SELECT account_id, balance FROM accounts WHERE balance > (SELECT AVG(balance) FROM accounts) ORDER BY balance DESC;

-- Q36. Accounts above the average balance of their own type (correlated)
SELECT a.account_id, a.account_type, a.balance FROM accounts a
WHERE a.balance > (SELECT AVG(a2.balance) FROM accounts a2 WHERE a2.account_type = a.account_type) ORDER BY a.account_type, a.balance DESC;

-- Q37. Customers with a loan larger than the average principal
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customers c JOIN loans l ON l.customer_id = c.customer_id
WHERE l.principal > (SELECT AVG(principal) FROM loans);

-- Q38. Above-average credit score AND no loan
SELECT customer_id, first_name, last_name, credit_score FROM customers
WHERE credit_score > (SELECT AVG(credit_score) FROM customers)
  AND customer_id NOT IN (SELECT customer_id FROM loans) ORDER BY credit_score DESC;

-- Q39. The largest transaction of each account
SELECT t.account_id, t.transaction_id, t.amount FROM transactions t
WHERE t.amount = (SELECT MAX(t2.amount) FROM transactions t2 WHERE t2.account_id = t.account_id) ORDER BY t.amount DESC;

-- Q40. Customers with more than one account
SELECT customer_id, first_name, last_name FROM customers
WHERE customer_id IN (SELECT customer_id FROM accounts GROUP BY customer_id HAVING COUNT(*) > 1);

-- Q41. Loans where repayments already exceed 50% of principal
SELECT loan_id, principal FROM loans l
WHERE (SELECT COALESCE(SUM(amount_paid),0) FROM loan_payments lp WHERE lp.loan_id = l.loan_id) > l.principal * 0.5;

-- Q42. Borrowers who never paid late or missed (NOT EXISTS)
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customers c JOIN loans l ON l.customer_id = c.customer_id
WHERE NOT EXISTS (SELECT 1 FROM loan_payments lp WHERE lp.loan_id = l.loan_id AND lp.payment_status <> 'On Time');

-- Q43. Branch whose accounts hold the highest total balance
SELECT branch_id, SUM(balance) AS total_balance FROM accounts GROUP BY branch_id
HAVING SUM(balance) = (SELECT MAX(s) FROM (SELECT SUM(balance) AS s FROM accounts GROUP BY branch_id) x);

-- Q44. Customers from cities whose average income beats the overall average
SELECT customer_id, first_name, city, annual_income FROM customers
WHERE city IN (SELECT city FROM customers GROUP BY city HAVING AVG(annual_income) > (SELECT AVG(annual_income) FROM customers))
ORDER BY city, annual_income DESC;

-- Q45. Rank customers by credit score
SELECT customer_id, first_name, credit_score, RANK() OVER (ORDER BY credit_score DESC) AS score_rank FROM customers LIMIT 20;

-- Q46. Top 3 accounts by balance within each branch
SELECT * FROM (
  SELECT branch_id, account_id, balance, ROW_NUMBER() OVER (PARTITION BY branch_id ORDER BY balance DESC) AS rn FROM accounts
) x WHERE rn <= 3 ORDER BY branch_id, rn;

-- Q47. Running total of transaction amounts per account
SELECT account_id, txn_date, amount,
       SUM(amount) OVER (PARTITION BY account_id ORDER BY txn_date, transaction_id) AS running_total
FROM transactions ORDER BY account_id, txn_date LIMIT 60;

-- Q48. Monthly deposits with month-over-month change (LAG)
WITH m AS (
  SELECT DATE_FORMAT(txn_date,'%Y-%m') AS month, SUM(amount) AS deposits FROM transactions WHERE txn_type = 'Deposit' GROUP BY month
)
SELECT month, ROUND(deposits,2) AS deposits, ROUND(deposits - LAG(deposits) OVER (ORDER BY month),2) AS change_vs_prev FROM m ORDER BY month;

-- Q49. Each account type's share of total balance
SELECT account_type, ROUND(SUM(balance),2) AS total_balance,
       ROUND(100 * SUM(balance) / SUM(SUM(balance)) OVER (), 2) AS pct_of_total
FROM accounts GROUP BY account_type;

-- Q50. Income quartiles with NTILE
SELECT customer_id, annual_income, NTILE(4) OVER (ORDER BY annual_income DESC) AS income_quartile FROM customers ORDER BY income_quartile, annual_income DESC LIMIT 40;

-- Q51. CTE: customer total balance vs total loan principal
WITH bal AS (SELECT customer_id, SUM(balance) AS total_balance FROM accounts GROUP BY customer_id),
     ln  AS (SELECT customer_id, SUM(principal) AS total_loans FROM loans GROUP BY customer_id)
SELECT c.customer_id, c.first_name, COALESCE(bal.total_balance,0) AS total_balance, COALESCE(ln.total_loans,0) AS total_loans
FROM customers c LEFT JOIN bal ON bal.customer_id = c.customer_id LEFT JOIN ln ON ln.customer_id = c.customer_id
ORDER BY total_loans DESC LIMIT 30;

-- Q52. CTE: monthly net cash flow (deposits - withdrawals)
WITH flow AS (
  SELECT DATE_FORMAT(txn_date,'%Y-%m') AS month,
         SUM(CASE WHEN txn_type = 'Deposit' THEN amount ELSE 0 END) AS inflow,
         SUM(CASE WHEN txn_type = 'Withdrawal' THEN amount ELSE 0 END) AS outflow
  FROM transactions GROUP BY month)
SELECT month, ROUND(inflow,2) AS inflow, ROUND(outflow,2) AS outflow, ROUND(inflow - outflow,2) AS net_flow FROM flow ORDER BY month;

-- Q53. Cumulative loan disbursement by month
WITH d AS (SELECT DATE_FORMAT(start_date,'%Y-%m') AS month, SUM(principal) AS disbursed FROM loans GROUP BY month)
SELECT month, disbursed, SUM(disbursed) OVER (ORDER BY month) AS cumulative_disbursed FROM d ORDER BY month;

-- Q54. Rank branches by loan principal (DENSE_RANK)
SELECT b.branch_name, COALESCE(SUM(l.principal),0) AS total_principal,
       DENSE_RANK() OVER (ORDER BY COALESCE(SUM(l.principal),0) DESC) AS branch_rank
FROM branches b LEFT JOIN loans l ON l.branch_id = b.branch_id GROUP BY b.branch_id, b.branch_name;

-- Q55. Late / missed payment rate by loan type
SELECT l.loan_type, COUNT(*) AS payments,
       ROUND(100 * SUM(lp.payment_status <> 'On Time') / COUNT(*), 2) AS late_or_missed_pct
FROM loan_payments lp JOIN loans l ON l.loan_id = lp.loan_id GROUP BY l.loan_type ORDER BY late_or_missed_pct DESC;

-- Q56. Defaulted loans with the borrower's credit score
SELECT l.loan_id, c.first_name, c.last_name, c.credit_score, l.loan_type, l.principal
FROM loans l JOIN customers c ON c.customer_id = l.customer_id WHERE l.status = 'Defaulted' ORDER BY c.credit_score;

-- Q57. Loan-to-income ratio per borrower (flag above 5x income)
SELECT c.customer_id, c.first_name, c.annual_income, SUM(l.principal) AS total_loans,
       ROUND(SUM(l.principal) / c.annual_income, 2) AS loan_to_income,
       CASE WHEN SUM(l.principal) / c.annual_income > 5 THEN 'High risk' ELSE 'OK' END AS flag
FROM customers c JOIN loans l ON l.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.annual_income ORDER BY loan_to_income DESC;

-- Q58. Customer segments by total balance
SELECT c.customer_id, c.first_name, ROUND(SUM(a.balance),2) AS total_balance,
       CASE WHEN SUM(a.balance) >= 1000000 THEN 'Platinum'
            WHEN SUM(a.balance) >= 400000  THEN 'Gold'
            WHEN SUM(a.balance) >= 100000  THEN 'Silver'
            ELSE 'Standard' END AS segment
FROM customers c JOIN accounts a ON a.customer_id = c.customer_id GROUP BY c.customer_id, c.first_name ORDER BY total_balance DESC;

-- Q59. Active accounts with no transaction in the last 180 days (vs 2025-12-31)
SELECT a.account_id, a.customer_id, a.balance, MAX(t.txn_date) AS last_txn
FROM accounts a LEFT JOIN transactions t ON t.account_id = a.account_id WHERE a.status = 'Active'
GROUP BY a.account_id, a.customer_id, a.balance
HAVING last_txn IS NULL OR last_txn < DATE_SUB('2025-12-31', INTERVAL 180 DAY) ORDER BY last_txn;

-- Q60. Branch performance summary (customers, accounts, deposits, loans)
SELECT b.branch_name,
       (SELECT COUNT(*) FROM customers c WHERE c.branch_id = b.branch_id) AS customers,
       (SELECT COUNT(*) FROM accounts a WHERE a.branch_id = b.branch_id) AS accounts,
       (SELECT ROUND(COALESCE(SUM(balance),0),2) FROM accounts a WHERE a.branch_id = b.branch_id) AS total_deposits,
       (SELECT COUNT(*) FROM loans l WHERE l.branch_id = b.branch_id) AS loans,
       (SELECT COALESCE(SUM(principal),0) FROM loans l WHERE l.branch_id = b.branch_id) AS loan_book
FROM branches b ORDER BY total_deposits DESC;
