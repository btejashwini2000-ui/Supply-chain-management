# Supplier Performance Dashboard (Power BI)

An interactive Power BI dashboard that compares how reliable suppliers are on paper with how they actually perform on delivery. It tracks on-time delivery, delays, fill rate and the gap between each supplier's reliability score and their real results, by supplier tier, supplier and ship mode.

![Power BI Supplier Performance Dashboard](PowerBi%20Dashboard.png)

## KPIs

| KPI | Result | How it is calculated |
|-----|--------|----------------------|
| Actual On-Time % | 66.0% | On-time orders / total orders |
| Fill Rate % | 96.9% | Shipped quantity / ordered quantity |
| Avg Reliability Score | 86.8 | Average reliability score of suppliers that have orders |
| Reliability Gap | 20.7 points | Average reliability score minus actual on-time % |
| Active Suppliers | 32 | Distinct suppliers with orders |
| Avg Delay Days | 4.3 days | Average delay of late orders only |

## Dashboard Components

| Component | What it shows | What you see when you apply filters |
|-----------|---------------|-------------------------------------|
| **KPI cards** | The six KPIs above | All six numbers recalculate for the selected data. |
| **On-Time % and Avg Delay Days by Tier** | On-time delivery and average delay for Tier A, B and C suppliers | Shows whether the tier gap holds for a ship mode, region, category or warehouse. |
| **Revenue Share by Tier** | Donut chart of revenue split across the three tiers | Shows how much revenue depends on each tier in the selected data. |
| **Reliability Score vs Actual On-Time %** | Scatter plot with one bubble per supplier, coloured by tier | Shows which suppliers over- or under-perform their score. Hover over a bubble to see the supplier. |
| **On-Time % by Supplier** | Bar chart ranking every supplier by on-time delivery | Re-ranks suppliers for the selected data. |
| **Orders by Supplier Country** | Bar chart of order volume by supplier country | Shows which countries supply the selected orders. |
| **On-Time % by Ship Mode and Tier** | Matrix with a colour scale | Highlights the weakest combinations, such as Rail with Tier C. |
| **Slicers** | Warehouse, Order Date, Customer Region, Product Category, Supplier Tier, Ship Mode, Customer Segment | Click any value and the whole page updates. Click a chart element to cross-filter the others. |

### Example: what happens when you filter

| Filter applied | What the dashboard shows |
|----------------|--------------------------|
| Supplier Tier = **A** | 12 suppliers, 70.0% on-time, 3.7 days average delay, and a reliability gap of 25.3 points |
| Supplier Tier = **C** | 5 suppliers, 59.6% on-time, 5.0 days average delay, and a reliability gap of 13.1 points |
| Ship Mode = **Same-day** | On-time delivery falls to 12.5% |
| Ship Mode = **Sea** | On-time delivery rises to 83.2% |

## Key Insights
- **Suppliers fall well short of their scores.** Active suppliers average a reliability score of 86.8, but only 66.0% of orders arrive on time, a gap of 20.7 points.
- **The best-rated suppliers have the biggest gap.** Tier A suppliers score about 95 but deliver 70.0% on time (a 25.3-point gap), against 84.6 vs 65.6% for Tier B and 72.7 vs 59.6% for Tier C.
- **Tier still matters.** On-time delivery falls from 70.0% (Tier A) to 65.6% (B) to 59.6% (C), and average delay when late rises from 3.7 to 4.3 to 5.0 days.
- **No supplier is truly reliable.** The best supplier delivers 76.5% on time, and none reaches 80%.
- **Scores are a moderate predictor.** Across the 32 suppliers, reliability score and actual on-time delivery have a correlation of about 0.60.
- **Ship mode matters more than tier.** Same-day orders are on time only 10-13% of the time for every tier, while Road and Sea reach 75-87%.
- **Tier B carries the business:** 52.5% of revenue, versus 26.8% for Tier A and 20.7% for Tier C. Just 5 Tier C suppliers account for about 17% of orders.
- **Germany is the largest supplier country** with about 27% of orders, followed by India (22%).

 ## Additional Analysis: What Causes Late Deliveries?
To separate supplier performance from transport and warehouse effects, I segmented delays by processing time, ship mode, supplier, route, warehouse and delivery date:

| Segment | On-time delivery range | Effect on delays |
|---------|------------------------|------------------|
| Processing time (order to shipment) | 92.9% (2 days or less) to 7.2% (9+ days) | Very strong |
| Ship mode | 12.5% (Same-day) to 83.2% (Sea) | Very strong |
| Supplier tier | 59.6% to 70.0% | Moderate |
| Supplier country | 61.8% to 68.4% | Small |
| Route (supplier country to warehouse region) | 57.4% to 70.4% | Small |
| Warehouse | 63.5% to 69.1% | Small |
| Delivery weekday | 64.6% to 67.5% | None |

- **Processing time is the strongest driver.** Orders processed in 5-6 days are on time only 56.1% of the time, and those taking 9 or more days only 7.2%.
- **Promises do not match processing time.** Promised lead times are 2 days for Same-day, 7 for Air, 14 for Rail and Road, and 35 for Sea. Same-day orders spend an average of 4.9 days in processing, more than double the promise, before shipping even starts.
- **No sign of transport congestion.** On-time delivery is flat across delivery weekdays and stays between about 58% and 71% in every month.
- **No single bad warehouse.** All 20 warehouses fall between 63.5% and 69.1% on time, so the problem is the process, not one site.
- **Limitation:** processing time covers everything from order to shipment, so this data cannot separate warehouse handling from upstream supplier delays.

## Data Model
A star schema: `Fact_Orders` linked many-to-one to `Dim_Supplier`, `Dim_Customer`, `Dim_Product` and `Dim_Warehouse`, plus date tables for order, ship, promised and actual delivery dates. Measures are in a separate `_Measures` table.

## Built With
Power BI Desktop: data modelling, DAX measures (`Actual On-Time %`, `Fill Rate %`, `Avg Reliability Score`, `Reliability Gap`, `Avg Delay Days`, `Active Suppliers`), cards, combo, donut, scatter and bar charts, a matrix with conditional formatting, and slicers.

## How to Use
Download the `.pbix` file and open it in **Power BI Desktop** (free, Windows). The data is stored inside the file, so no database is needed. Use the slicers on the left to filter.
