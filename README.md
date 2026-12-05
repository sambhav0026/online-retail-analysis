# Online Retail Sales and Customer Analysis

**Question:** Where do sales come from, and which customers have stopped ordering?

**Tools:** SQL, Power BI

**Data:** [Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii) from the UCI Machine Learning Repository (sheet "Year 2010-2011"). Amounts are in pounds sterling.

## Cleaning

Removed cancellation rows (invoices starting with `C`) and rows with zero or negative quantity or price. Figures are gross sales: the original orders behind cancellations may still be included.

## Findings

**1. Sales peaked in November 2011**
Monthly gross sales reached £1,509,496.33.
*Action:* Plan stock and campaigns ahead of this period.

**2. The top 10 customers matter**
The top 10 of 4,338 identified customers brought 17.26% of gross sales from identified customers (£1,538,276.65 of £8,911,425.90).
*Action:* Give these accounts dedicated follow-up.

**3. Many customers have gone quiet**
1,449 identified customers had not ordered in the last 90 days of the data. Their past purchases totalled £1,035,270.41.
*Action:* Contact the highest-value ones first.

## Dashboard

![Dashboard](Screenshot_20261205-170724.png)

## Limits

- December 2011 is a partial month.
- Rows without a customer ID are left out of customer analysis.
- Postage and adjustment entries may remain.
- The data covers about one year, so the November peak is not proof of a yearly pattern.
- The 90-day inactivity cut-off is my own choice.

## Files

- `queries.sql`: SQL used for cleaning and analysis
- `Screenshot_20261205-170724.png`: Power BI dashboard screenshot
