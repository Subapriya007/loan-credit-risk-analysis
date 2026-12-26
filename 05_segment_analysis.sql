USE loan_risk;

-- A. Loan purpose: risk and return
SELECT purpose,
       COUNT(*) AS loans,
       ROUND(100 * AVG(loan_status = 'Charged Off'), 2) AS default_rate_pct,
       ROUND(100 * SUM(total_pymnt - funded_amnt) / SUM(funded_amnt), 2) AS return_pct,
       RANK() OVER (ORDER BY SUM(total_pymnt - funded_amnt) / SUM(funded_amnt)) AS worst_return_rank
FROM loans
GROUP BY purpose
ORDER BY worst_return_rank;

-- B. Debt-to-income (DTI) bands

WITH banded AS (
  SELECT CASE
           WHEN dti < 10 THEN '1. Below 10'
           WHEN dti < 20 THEN '2. 10 to below 20'
           WHEN dti < 30 THEN '3. 20 to below 30'
           ELSE '4. 30 and above'
         END AS dti_band,
         loan_status, funded_amnt, total_pymnt
  FROM loans
  WHERE dti <= 100
)
SELECT dti_band,
       COUNT(*) AS loans,
       ROUND(100 * AVG(loan_status = 'Charged Off'), 2) AS default_rate_pct,
       ROUND(100 * SUM(total_pymnt - funded_amnt) / SUM(funded_amnt), 2) AS return_pct,
       ROUND(SUM(CASE WHEN loan_status = 'Charged Off'
                      THEN funded_amnt - total_pymnt ELSE 0 END) / 1000000, 2) AS default_loss_million
FROM banded
GROUP BY dti_band
ORDER BY dti_band;