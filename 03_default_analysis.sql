USE loan_risk;

-- Default rate by grade, compared with the overall rate
WITH grade_summary AS (
  SELECT grade,
         COUNT(*) AS loans,
         SUM(loan_status = 'Charged Off') AS defaults,
         AVG(int_rate) AS avg_rate
  FROM loans
  GROUP BY grade
)
SELECT grade, loans, defaults,
       ROUND(100 * defaults / loans, 2) AS default_rate_pct,
       ROUND(avg_rate, 2) AS avg_interest_rate,
       ROUND(100 * SUM(defaults) OVER () / SUM(loans) OVER (), 2) AS overall_rate_pct
FROM grade_summary
ORDER BY grade;

-- find out how much money each grade earned and lost

SELECT grade,
       COUNT(*) AS loans,
       ROUND(AVG(int_rate), 2) AS avg_rate,
       ROUND(SUM(funded_amnt)) AS funded,
       ROUND(SUM(total_pymnt) - SUM(funded_amnt)) AS net_profit,
       ROUND(SUM(CASE WHEN loan_status = 'Charged Off'
                 THEN funded_amnt - total_pymnt ELSE 0 END)) AS default_loss
FROM loans
GROUP BY grade
ORDER BY grade;