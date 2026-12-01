# 📦 Olist Delivery Performance: SQL Analysis

Where do deliveries run late, and do late deliveries hurt customer reviews? A SQL analysis of about 100,000 real Brazilian e-commerce orders.

## What it does
Uses SQL (SQLite) to analyse the Olist Brazilian E-Commerce dataset across several linked tables. It compares the delivery time Olist promised with what actually happened, finds where lateness is concentrated, and tests whether customers react more to a long wait or to a broken promise. Every step is a numbered query in `queries/`, with the reasoning in `findings.md`.

## Key Findings
- **Estimates are padded.** Orders took 12.6 days on average against 23.7 days promised, so only 8.1% of delivered orders arrived late.
- **Late orders hurt reviews.** Average score 2.57 for late orders vs 4.29 for on-time, about 1.7 points lower.
- **Broken promises cost more than waiting.** Late orders score lower in every wait bucket, and the gap grows with the wait. On-time orders that took over 21 days still scored 3.92 vs 2.30 for late ones.
- **Late orders are mostly long waits:** 79% of late orders took over 21 days.
- **Lateness clusters by state:** MA 19.7%, CE 15.3%, BA 14.0% and RJ 13.5% late, vs about 6% in São Paulo.
- **Caveats:** 2016 to 2018 data, correlation is not cause, and one wait bucket is tiny (224 orders). See `findings.md`.

## Tools Used
- SQL (SQLite)
- Python (pandas, sqlite3) in a Jupyter notebook to run the queries
- VS Code

## Concepts Covered
- Joins across multiple tables
- Aggregation with `GROUP BY` and `HAVING`
- Conditional aggregation with `CASE WHEN`
- Date arithmetic with `julianday`
- CTEs and the `ROW_NUMBER()` window function
- Data traps: orders with several reviews are deduplicated to the latest review before joining, and 8 orders marked "delivered" with no delivery date are excluded
- Turning query results into a business recommendation

## Repo Structure
```
olist-sql-analysis/
├── README.md
├── findings.md
├── analysis.ipynb
└── queries/
    ├── 01_orders_by_status.sql
    ├── 02_delivery_lateness.sql
    ├── 03_late_by_state.sql
    ├── 04_reviews_vs_lateness.sql
    └── 05_wait_vs_lateness_reviews.sql
```

## Setup / Dependencies / Files Needed
**Libraries:** Python 3, Jupyter, pandas (SQLite comes built into Python)

**Data files (download from Kaggle: "Brazilian E-Commerce Public Dataset by Olist", not included in this repo):**
- `olist_orders_dataset.csv`
- `olist_customers_dataset.csv`
- `olist_order_items_dataset.csv`
- `olist_order_reviews_dataset.csv`

Place them in a `data/` folder, then run the first cell of `analysis.ipynb` to build the SQLite database.

## Note
The dataset covers 2016 to 2018. Findings describe that period, not Olist today.

Real data, real traps, and every number traceable to a query. 🚀