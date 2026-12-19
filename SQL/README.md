# Supply Chain SQL Analysis (MySQL)

30 MySQL queries that explore and analyse a supply chain dataset: revenue, profit margin, delivery performance, customers, products and suppliers. The queries progress from basic `SELECT` statements to joins, `CASE` logic, subqueries, CTEs and window functions.

**File:** `supply_chain_queries.sql`

## Data
Five tables in a database called `supply_chain_management`:

| Table | Rows | Description |
|-------|------|-------------|
| `fact_orders` | 12,000 | One row per order: dates, ship mode, carrier, revenue, COGS, processing and transit days, delay days, delivery status, fill rate |
| `dim_customer` | 1,500 | Region, country, city and segment |
| `dim_product` | 92 | Product name, category and sub-category |
| `dim_supplier` | 32 | Supplier name, country, tier (A, B, C) and reliability score |
| `dim_warehouse` | 20 | Warehouse location and region |

## Query Guide

| Queries | Topic | SQL concepts | What it answers |
|---------|-------|--------------|-----------------|
| 1-2 | Look at the data | `SELECT`, `LIMIT` | Preview orders and pick specific columns |
| 3-4 | Filter | `WHERE`, `AND` | How many orders were late, and which Air orders were worth over 100,000 |
| 5 | Sort | `ORDER BY` | The 5 biggest orders |
| 6-7 | Key numbers | `COUNT`, `SUM`, `AVG`, `ROUND` | Total orders, revenue, gross profit, margin %, average delay |
| 8-10 | Group | `GROUP BY` | Orders and revenue by ship mode, on-time % by ship mode, orders per year |
| 11-16 | Joins | `JOIN`, `LEFT JOIN` | Revenue by customer region and segment, top products, margin by category, on-time % by supplier tier, customers who never ordered |
| 17-19 | Conditional logic | `CASE WHEN` | Lateness labels, delay buckets, perfect order rate |
| 20-21 | Dates | `DATE_FORMAT`, `DATEDIFF` | Monthly revenue and average order-to-delivery time |
| 22-23 | Subqueries | Nested `SELECT` | Orders and customers above the average |
| 24-25 | Window functions | CTE, `LAG`, running `SUM() OVER` | Month-over-month growth and cumulative revenue |
| 26-28 | Ranking | `RANK`, `PARTITION BY` | Top 5 and bottom 5 suppliers, best supplier in each tier |
| 29-30 | Root-cause analysis | `CASE`, `DATEDIFF`, `AVG` | How processing time and promised lead time affect on-time delivery |

## Key Results

| Metric | Result |
|--------|--------|
| Total orders / revenue | 12,000 orders, $193,992,801 |
| Gross profit / margin | $70,160,851 (36.2%) |
| Late orders | 4,076 (34.0%), averaging 4.29 days late |
| Perfect orders (on time and in full) | 6,709 (55.9%) |
| Average order-to-delivery time | 11.4 days |
| Revenue by year | $93.1M (2023), $100.9M (2024) |
| Largest region / segment | Asia ($76.3M) / Wholesale ($133.9M) |
| Top product | Gaming Laptop Deluxe ($40.3M) |
| Best margin by category | Healthcare (39.2%), lowest Food & Beverage (35.1%) |
| On-time % by supplier tier | A 70.0%, B 65.6%, C 59.6% |
| On-time % by ship mode | Same-day 12.5%, Rail 57.4%, Air 61.5%, Road 81.8%, Sea 83.2% |
| Customers who never ordered | 379 of 1,500 |

### Findings
- **Processing time drives lateness.** On-time delivery falls from 92.9% for orders processed in 1-2 days to 7.2% for 9+ days (Query 29).
- **Same-day promises can't be met.** Same-day orders are promised in 2 days but spend 4.9 days in processing (Query 30).
- **Even the best suppliers fall short.** The top supplier (Kinetic Partners) is on time only 76.5% of the time, and the best in Tier C reaches 64.4% (Queries 26 and 28).
- **Revenue is volatile month to month**, for example -31.8% in February 2023 followed by +54.9% in March 2023 (Query 24).
- **Revenue is concentrated.** Wholesale customers generate about 69% of revenue (Query 12).

## How to Run
1. Install **MySQL 8.0 or later** (window functions and CTEs need it) and MySQL Workbench.
2. Create the database: `CREATE DATABASE supply_chain_management;`
3. Import the five tables (for example, export each sheet of the Excel workbook to CSV and use Workbench's *Table Data Import Wizard*). Name the tables as in the table above.
4. Open `supply_chain_queries.sql` and run it. The first lines select the database, and each query is numbered with a comment.

## Notes
- Supplier rankings (Queries 26-28) include suppliers with few orders, such as 51 for Kinetic Partners. Add a minimum order count (`HAVING COUNT(*) >= 100`) for more reliable rankings.
- "Late" means `Delay_Days > 0`. Orders 1-3 days late are labelled "slightly late" and 4+ days "very late".
