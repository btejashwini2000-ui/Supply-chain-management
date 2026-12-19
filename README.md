# Supply Chain Management Analytics

An end-to-end analysis of a global supply chain: revenue, profitability, delivery performance and supplier reliability. The project uses **SQL** for data exploration and three dashboards built in **Excel, Tableau and Power BI**, each answering a different business question.

## Business Problem
A global supply chain needs to know whether it is profitable, whether customers receive their orders on time and in full, and what is causing delays: suppliers, carriers, ship modes or internal processing. This project answers those questions using SQL and three dashboards.

## Dataset
12,000 orders from 2023 to 2024, plus 1,500 customers, 92 products, 32 suppliers and 20 warehouses, organised as a star schema with one fact table and four dimension tables.

## Project Structure

| Folder | Tool | What it covers |
|--------|------|----------------|
| [`SQL`](SQL) | MySQL | 30 queries from basic `SELECT` to joins, CTEs and window functions, plus root-cause analysis of late deliveries |
| [`Excel_Dashboard`](Excel_Dashboard) | Excel | Executive summary: revenue, margin, on-time delivery, fill rate and perfect order rate against targets |
| [`Tableau`](Tableau) | Tableau | Operational view of order and delivery performance by carrier, ship mode and month |
| [`Power_BI`](Power_BI) | Power BI | Supplier performance: reliability scores vs actual delivery, by tier and supplier |

Each folder has its own README with details.

## Dashboard Previews

**Excel: Supply Chain Executive Summary**
![Excel Dashboard](Excel_Dashboard/excel%20dashboard.png)

**Tableau: Order & Delivery Performance**
![Tableau Dashboard](Tableau/Tableau%20Dashboard.png)

**Power BI: Supplier Performance**
![Power BI Dashboard](Power_BI/PowerBi%20Dashboard.png)

## Headline Results

| Metric | Result | Target |
|--------|--------|--------|
| Total revenue | $193.99M | Track only |
| Gross margin | 36.2% | 30% |
| On-time delivery | 66.0% | 90% |
| Fill rate | 96.9% | 95% |
| Perfect order rate | 55.9% | 85% |

## Key Insights
- **Profitable, but delivery is the weakness.** Margin and fill rate meet their targets, while on-time delivery (66.0%) and perfect orders (55.9%) fall well short.
- **Processing time is the strongest driver of late orders.** On-time delivery drops from 92.9% for orders processed in 2 days or less to 7.2% for 9 or more days.
- **Ship mode matters a lot.** Same-day orders are on time only 12.5% of the time, because they are promised in 2 days but spend about 4.9 days in processing. Sea (83.2%) and Road (81.8%) perform best.
- **Suppliers fall short of their reliability scores.** Active suppliers average a score of 86.8 but deliver 66.0% on time, a 20.7-point gap. Tier A is 70.0%, Tier B 65.6% and Tier C 59.6%.
- **Carrier performance varies enormously**, from 9.8% on-time (Local Courier) to 85.3% (MSC).
- **Growth and concentration.** Revenue grew about 8.5% from 2023 to 2024. Asia generates about 39% of revenue, and Wholesale customers about 69%.

## Tools & Skills
- **MySQL:** joins, CASE logic, subqueries, CTEs, window functions (`LAG`, `RANK`, running totals)
- **Excel:** PivotTables, calculated fields, slicers, timeline, KPI dashboard
- **Tableau:** calculated fields, KPI tiles, interactive dashboards
- **Power BI:** data modelling, DAX measures, interactive reporting

## How to Explore
1. Browse the previews above, then open each folder's README for details.
2. Download the `.xlsx`, `.twbx` or `.pbix` files to use the filters (desktop Excel, Tableau Desktop and Power BI Desktop).
3. Run the SQL queries in MySQL 8.0 or later after importing the tables.

## Author
**Tejashwini B** | LinkedIn: - www.linkedin.com/in/tejashwini-b- | Email: - btejashwini2000@gmail.com
