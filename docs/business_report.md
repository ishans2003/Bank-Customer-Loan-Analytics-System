# Business Report – Bank Customer & Loan Analytics

Based on the synthetic `bank_analytics` dataset (8 branches, 120 customers, 77 loans). Figures come from the queries in `sql/03_queries.sql` (loan data: Q17, Q19, Q55, Q56; deposits: Q13, Q49; branch scorecard: Q54, Q60).

## 1. Loan portfolio
- Total loan principal is about ₹12.63 crore across 77 loans: 62 Active, 9 Closed, 6 Defaulted.
- **Home loans make up about 67% of principal** (₹8.50 crore across 22 loans) at the lowest average rate (8.71%). Personal loans are the most numerous (24) but small in value (₹1.17 crore) at the highest average rate (13.79%).

## 2. Credit risk
- 6 loans are in default, worth about ₹1.36 crore, which is **10.8% of total principal**.
- Late or missed installments are highest on **Business loans (27.9%)** and lowest on **Home loans (16.9%)**.
- In this sample, default rates by credit band were 10.3% (620–699 score) and 6.7% (700+); only 3 loans belong to borrowers under 620, so no conclusion can be drawn for that band.

## 3. Deposits and accounts
- Savings accounts hold **55.6%** of total deposits, Current 23.4% and Salary 21.0%.
- Of 181 accounts, 150 are Active, 17 Dormant and 14 Closed.
- 6 customers have no account and 50 customers have no loan, which are cross-sell targets (Q28, Q29).

## 4. Channels
- Online (460) and UPI (398) account for about **65% of all 1,310 transactions**; Branch (236) and ATM (216) make up the rest.

## 5. Branches
- Chennai Main Branch has the largest deposits (about ₹67.3 lakh) and the largest loan book (₹2.73 crore). `Kolkata` and Pune follow on deposits; `Dehradun` and Pune follow on loans.

## Recommendations
1. Tighten monitoring of Business loans, which show the highest late/missed rate.
2. Run re-activation campaigns for the 17 dormant accounts (Q59 finds inactive ones).
3. Cross-sell loans to the 50 customers without one, starting with those who have high credit scores (Q38).
4. Keep investing in digital channels, since two-thirds of activity is already Online/UPI.

*Caveat: the data is synthetic, so these are demonstrations of the analysis method, not real-world findings.*
