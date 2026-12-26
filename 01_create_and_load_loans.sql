CREATE DATABASE IF NOT EXISTS loan_risk;
USE loan_risk;

CREATE TABLE loans (
  id BIGINT, loan_amnt DECIMAL(10,2), funded_amnt DECIMAL(10,2),
  term VARCHAR(20), int_rate DECIMAL(5,2), grade CHAR(1),
  sub_grade CHAR(2), emp_length VARCHAR(20), home_ownership VARCHAR(20),
  annual_inc DECIMAL(14,2), issue_d DATE, loan_status VARCHAR(20),
  purpose VARCHAR(40), addr_state CHAR(2), dti DECIMAL(7,2),
  fico_range_low INT, total_pymnt DECIMAL(12,2),
  total_rec_prncp DECIMAL(12,2), recoveries DECIMAL(12,2)
);


SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/subapriya/Downloads/loans_2014_2015.csv'
INTO TABLE loans
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(id, loan_amnt, funded_amnt, @term, int_rate, grade, sub_grade, @emp,
 home_ownership, annual_inc, @issue, loan_status, purpose, addr_state,
 @dti, fico_range_low, total_pymnt, total_rec_prncp, recoveries)
SET term = TRIM(@term),
    emp_length = NULLIF(@emp, ''),
    dti = NULLIF(@dti, ''),
    issue_d = STR_TO_DATE(CONCAT('01-', @issue), '%d-%b-%Y');

SELECT COUNT(*) FROM loans;
SELECT * FROM loans LIMIT 5;