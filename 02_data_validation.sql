USE loan_risk;

-- 1. Row count (expected: 445596)

SELECT COUNT(*) AS total_rows FROM loans;

-- 2. Duplicate loan IDs (expected: no rows)

SELECT id, COUNT(*) AS times
FROM loans
GROUP BY id
HAVING COUNT(*) > 1;

-- 3. Missing values in key columns

SELECT SUM(issue_d IS NULL) AS missing_date,
       SUM(funded_amnt IS NULL) AS missing_amount,
       SUM(int_rate IS NULL) AS missing_rate,
       SUM(annual_inc IS NULL) AS missing_income,
       SUM(dti IS NULL) AS missing_dti,
       SUM(emp_length IS NULL) AS missing_emp_length
FROM loans;

-- 4. Date range (expected: within 2014 and 2015)

SELECT MIN(issue_d) AS first_date, MAX(issue_d) AS last_date
FROM loans;

-- 5. Loan status and term (expected: 2 statuses, 36 months only)

SELECT loan_status, term, COUNT(*) AS loans
FROM loans
GROUP BY loan_status, term;

-- 6. Grades (expected: A to G)

SELECT grade, COUNT(*) AS loans
FROM loans
GROUP BY grade
ORDER BY grade;

-- 7. Value ranges (look for negative or unusual values)

SELECT MIN(funded_amnt) AS min_amount, MAX(funded_amnt) AS max_amount,
MIN(int_rate) AS min_rate, MAX(int_rate) AS max_rate,
MIN(annual_inc) AS min_income, MAX(annual_inc) AS max_income,
MIN(dti) AS min_dti, MAX(dti) AS max_dti
FROM loans;

-- Unusual income and DTI values (DTI above 100 is excluded from DTI analysis)

SELECT SUM(annual_inc = 0) AS zero_income,
       SUM(annual_inc > 1000000) AS income_above_1m_usd,
       SUM(dti > 100) AS dti_above_100,
       SUM(dti = 999) AS dti_999
FROM loans;

-- 8. Payments and recoveries by status
--    (Fully Paid loans should have little or no recovery)

SELECT loan_status,
MIN(total_pymnt) AS min_payment,
MAX(total_pymnt) AS max_payment,
SUM(recoveries) AS total_recoveries
FROM loans
GROUP BY loan_status;


-- For Power BI Data Validation

-- 1. Totals for the cards
SELECT COUNT(*) AS total_loans,
       SUM(loan_status = 'Charged Off') AS charged_off,
       ROUND(AVG(loan_status = 'Charged Off') * 100, 2) AS default_rate,
       SUM(funded_amnt) AS total_funded,
       ROUND((SUM(total_pymnt) - SUM(funded_amnt)) / SUM(funded_amnt) * 100, 2) AS return_pct
FROM loans;

-- 2. By grade
SELECT grade,
       ROUND(AVG(loan_status = 'Charged Off') * 100, 2) AS default_rate,
       ROUND((SUM(total_pymnt) - SUM(funded_amnt)) / SUM(funded_amnt) * 100, 2) AS return_pct
FROM loans
GROUP BY grade
ORDER BY grade;

-- 3. By purpose
SELECT purpose,
       ROUND(AVG(loan_status = 'Charged Off') * 100, 2) AS default_rate
FROM loans
GROUP BY purpose
ORDER BY default_rate DESC;