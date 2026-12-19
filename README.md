# Tata 1mg SQL Analysis

> 19 business questions answered in MySQL on a simulated healthcare e-commerce database covering medicine orders, lab tests and doctor consultations.

## Overview

This project analyses a simulated Tata 1mg-style database (Jan 2025 – Oct 2026) to answer operational, commercial and customer questions an analytics team would ask: revenue trends, delivery performance, stock-outs, pricing and generic substitution, customer retention, and cross-service behaviour.

Every query is documented with its business question, tables used, logic, assumptions and headline result, and the findings are summarised in [insights.md](insights.md).

## Dataset

Simulated data created for teaching by **@analyticswithayushi**. It is not real company data and is not affiliated with Tata 1mg.

| Table | Rows | Contents |
|---|---|---|
| `customers` | 5,000 | Gender, age group, city, signup date, acquisition channel |
| `orders` | 29,998 | Status, payment mode, delivery type, timestamps, order value |
| `order_items` | 64,736 | Items per order, quantity, price, generic substitutions |
| `products` | 116 | Category, brand type, MRP, selling price, prescription flag |
| `lab_bookings` | 11,565 | Test bookings, collection status, amount |
| `consultations` | 6,000 | Specialty, mode, fee, status |
| `cities` | 15 | City, state, region, express-delivery availability |
| `lab_tests` | 20 | Test name, category, price |
| `phlebotomists` | 63 | City and joining date |

**Business rules used throughout**
- Medicine revenue counts only `Delivered` orders (with `Fulfilled` items).
- Lab revenue counts only `Collected` bookings.
- Consultation revenue counts only `Completed` consultations.
- An order's city comes from its customer's city.

## Repository structure

```
tata1mg-sql-analysis/
├── README.md
├── insights.md
├── data/
│   └── tata1mg_db.sql
└── queries/
    ├── q01_october_kpis.sql
    ├── ...
    └── q19_multi_service_customers.sql
```

## Questions and queries

| # | Topic | Key techniques | File |
|---|---|---|---|
| 1 | October 2026 order performance | Conditional aggregation | [q01](queries/q01_october_kpis.sql) |
| 2 | Top 10 cities by orders and share | CTEs, `DENSE_RANK`, `CROSS JOIN` | [q02](queries/q02_top_cities_share.sql) |
| 3 | Late express deliveries by city | `TIMESTAMPDIFF`, ratios | [q03](queries/q03_express_late_delivery.sql) |
| 4 | Fever & Cold sales, year over year | CTEs, YoY growth, `NULLIF` | [q04](queries/q04_fever_cold_yoy_by_region.sql) |
| 5 | Weekly lab-booking spikes | Self-join, date functions | [q05](queries/q05_weekly_fever_panel_growth.sql) |
| 6 | Out-of-stock hotspots | `COUNT(DISTINCT)`, `HAVING` | [q06](queries/q06_out_of_stock_by_city.sql) |
| 7 | Top 3 phlebotomists per city | `DENSE_RANK` with `PARTITION BY` | [q07](queries/q07_top_phlebotomists.sql) |
| 8 | Generic substitution savings | Self-join on products, conditional aggregation | [q08](queries/q08_generic_switch_savings.sql) |
| 9 | Pune's slowest express hour | `HAVING` sample-size threshold | [q09](queries/q09_pune_slowest_hour.sql) |
| 10 | Best acquisition channel by AOV | Subquery, `DENSE_RANK` | [q10](queries/q10_channel_aov.sql) |
| 11 | Missed or rescheduled lab collections | Conditional counts, ranking | [q11](queries/q11_lab_test_miss_rate.sql) |
| 12 | Lapsed Diabetes customers | `COUNT(DISTINCT)`, `NOT EXISTS` | [q12](queries/q12_diabetes_lapsed_customers.sql) |
| 13 | COD vs UPI/Card cancellations | CTEs, `CROSS JOIN` | [q13](queries/q13_cod_vs_digital_cancellations.sql) |
| 14 | Monthly revenue and MoM growth | `LAG` | [q14](queries/q14_monthly_revenue_mom.sql) |
| 15 | Regional running revenue | Cumulative `SUM() OVER` | [q15](queries/q15_regional_running_revenue.sql) |
| 16 | Repeat purchase within 60 days | `ROW_NUMBER`, cohort logic | [q16](queries/q16_repeat_purchase_by_channel.sql) |
| 17 | Consultation performance | Conditional aggregation | [q17](queries/q17_consultation_performance.sql) |
| 18 | Customer revenue concentration | `NTILE` | [q18](queries/q18_customer_revenue_concentration.sql) |
| 19 | Customers using multiple services | Multi-CTE `LEFT JOIN`, `COALESCE` | [q19](queries/q19_multi_service_customers.sql) |

## Key findings

| Area | Finding |
|---|---|
| Delivery | Pune's express orders are late **28.2%** of the time vs 6.1%–8.1% in other express cities (Q3). |
| Growth | October 2026 is the strongest month: **₹1,897,452** delivered revenue, **+14.7%** vs September (Q14). |
| Concentration | The top 20% of customers bring **54.1%** of revenue (Q18). |
| Cross-selling | Customers using all 3 services spend about **6×** more than single-service customers (Q19). |
| Pricing | Generic substitution saved customers about **₹730.6K**, led by Diabetes at ₹258.8K (Q8). |
| Regional growth | Fever & Cold sales in the North region nearly **doubled** year over year (+98.5%) (Q4). |
| Operations | Delhi and Gurugram are the only cities with repeated Fever & Cold stock-outs (Q6). |

Full interpretation, caveats and suggested actions are in [insights.md](insights.md).

## Skills demonstrated

- Multi-table joins and self-joins
- CTEs and subqueries
- Window functions: `DENSE_RANK`, `ROW_NUMBER`, `LAG`, `NTILE`, running totals
- Conditional aggregation (`CASE` inside `COUNT` / `SUM`)
- `NOT EXISTS` and anti-join logic
- Date and time functions (`TIMESTAMPDIFF`, `DATE_SUB`, `DATE_ADD`, `YEAR`, `MONTH`)
- Cohort and retention analysis
- Business-rule definition and result validation

## What I learned

These are the mistakes I caught while checking my own work:

- **Count the right thing.** Counting item rows instead of distinct orders inflated Q12 from 503 to 584 customers. One order is one purchase.
- **`LAG` skips empty periods.** In Q5, `LAG` compared against the wrong week when a week had no bookings, so I switched to a self-join on `week_start - 7 days`.
- **Small samples mislead.** Q9's "slowest hour" was based on just 4 orders, so I added a minimum of 20 orders.
- **Filter by status.** Cancelled and returned orders must be excluded from revenue and savings calculations (Q8, Q10).
- **Window functions run after `WHERE`.** Filtering inside the same query restarts a running total, so display filters belong in an outer query (Q15).
- **Don't overstate small gaps.** COD vs UPI/Card cancellations (4.62% vs 4.33%, Q13) and the repeat rates across channels (Q16) are close, and the differences are not meaningful.

## How to run

Requires **MySQL 8.0+** (window functions and CTEs).

```bash
# 1. Load the database (creates tata1mg_db)
mysql -u root -p < data/tata1mg_db.sql

# 2. Run any query
mysql -u root -p < queries/q01_october_kpis.sql
```

Each query file starts with a header describing the question, tables, logic, rules and result, followed by `USE tata1mg_db;`.

## Disclaimer

- **Database:** Not created by me. It is a simulated dataset provided for learning purposes, not real data, and not affiliated with Tata 1mg.
- **My work:** All 19 SQL queries, the analysis and the insights in this repository.
- Queries, analysis and insights: **Aadi Rathod**.

## Connect
- [LinkedIn](https://www.linkedin.com/in/aadi-rathod-520830392/)
- [GitHub](https://github.com/AadiRathod2510)
- Email: aadirathod1825@gmail.com