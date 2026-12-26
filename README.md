# Digital Lending Credit Risk Analysis

![Credit Risk Dashboard](Credit_Risk_Dashboard.png)

## Business problem
Defaults reduce a lender's profit. Where is the money lost, and which loans should be repriced or checked more closely?

## Data
LendingClub public accepted-loans data (Kaggle): 445,596 completed 36-month loans issued in 2014-2015 (Fully Paid or Charged Off). The CSV is not included; run the notebook to create it.

## Tools
Python (data filtering), MySQL (analysis), Power BI (dashboard)

## Files
0. `00_data_filtering.ipynb`: filter the raw data in Python (creates the CSV)
1. `01_create_and_load_loans.sql`: create the table and load the CSV
2. `02_data_validation.sql`: data quality checks and dashboard totals
3. `03_default_analysis.sql`: default rate, profit and default loss by grade
4. `04_loss_recovery.sql`: amount received and principal lost by grade
5. `05_segment_analysis.sql`: risk and return by purpose and DTI band

## Key findings
- Default rate is 14.5%, with $289.8M lost on charged-off loans.
- Grades C and D caused 55% of that loss.
- Grades E-G returned 4.4%, against 7.6% for grades A-D.
- Stopping E-G would cut losses by $30M, but also profit by $10M.

## Recommendation
Reprice grades E-G rather than simply stopping them, and tighten approval checks in C and D.

## Definitions and limits
- **Default loss:** amount funded minus total payments, for charged-off loans.
- **Return %:** total payments minus amount funded, divided by amount funded, over the loan term (not a yearly return).
- **Principal lost** (file 04): amount funded minus principal repaid and recoveries. It differs from default loss.
- The SQL DTI analysis excludes missing values and values above 100.
- Funding, operating and collection costs are not included.
- Results describe past loans and are not a forecast.
