USE loan_risk;

-- Principal not recovered on charged-off loans, by grade.
-- Differs from default_loss in file 03, which also counts interest already received

SELECT grade,
       ROUND(SUM(funded_amnt) / 1000000, 2) AS funded_million,
       ROUND(SUM(total_pymnt) / 1000000, 2) AS received_million,
       ROUND(SUM(total_pymnt - funded_amnt) / 1000000, 2) AS net_gain_million,
       ROUND(100 * SUM(total_pymnt - funded_amnt) / SUM(funded_amnt), 2) AS return_pct,
       ROUND(SUM(CASE WHEN loan_status = 'Charged Off'
                      THEN funded_amnt - total_rec_prncp - recoveries
                      ELSE 0 END) / 1000000, 2) AS principal_lost_million
FROM loans
GROUP BY grade
ORDER BY grade;