![Digital Lending Credit Risk Analysis overview](project_overview.png)

## Business problem
Defaults reduce a lender's profit. Where is the money lost, and what should change?

## Data
LendingClub public accepted-loans data (Kaggle): 445,596 completed 36-month loans issued in 2014-2015 (Fully Paid or Charged Off). The CSV is not included; run the notebook to create it.

## My analysis
1. **Prepared:** filtered the raw data in Python.
2. **Validated:** checked row counts, duplicates, missing values and ranges in MySQL.
3. **Analysed:** default rate, return and default loss by grade, purpose and debt-to-income (DTI).
4. **Presented:** built a Power BI dashboard.

## Key findings
| Finding | Evidence |
|---|---|
| **The riskiest grade is not the biggest loss** | G defaults most (42.0%) but lost $0.8M; C lost $98.0M |
| **C and D need the most attention** | Together they lost $159.7M, 55% of all default loss |
| **Grade B earns the most** | $151.1M net profit, with the best return (8.3%) |
| **E-G add little** | 4% of money lent, 10% of default loss, 2% of net profit |
| **More debt, more defaults** | Default rate rises from 11.1% (DTI 0-10) to 20.6% (DTI 30+) |

*DTI (debt-to-income) compares a borrower's debt with their income.*

## Recommendation
- **Tighten approval checks** in grades C and D.
- **Reprice grades E-G** rather than simply stopping them: stopping would cut losses by $30M, but also profit by $10M.

## Power BI dashboard
![Credit risk dashboard](Credit_Risk_Dashboard.png)

## Tools
Python (data filtering), MySQL (analysis), Power BI (dashboard)

## Files
0. `00_data_filtering.ipynb`: filter the raw data in Python (creates the CSV)
1. `01_create_and_load_loans.sql`: create the table and load the CSV
2. `02_data_validation.sql`: data quality checks and dashboard totals
3. `03_default_analysis.sql`: default rate, profit and default loss by grade
4. `04_loss_recovery.sql`: amount received and principal lost by grade
5. `05_segment_analysis.sql`: risk and return by purpose and DTI band

## Definitions and limits
- **Default loss:** amount funded minus total payments, for charged-off loans.
- **Return %:** total payments minus amount funded, divided by amount funded, over the loan term (not a yearly return).
- **Principal lost** (file 04): amount funded minus principal repaid and recoveries. It differs from default loss.
- The SQL DTI analysis excludes missing values and values above 100.
- Funding, operating and collection costs are not included.
- Results describe past loans and are not a forecast.
