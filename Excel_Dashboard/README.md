# Supply Chain Executive Dashboard (Excel)

An interactive Excel dashboard that gives executives a one-page view of supply chain performance: revenue, profitability, on-time delivery, order fulfilment and supplier reliability.

![Excel Executive Dashboard](excel%20dashboard.png)

## KPIs

| KPI | Result | Target | Status |
|-----|--------|--------|--------|
| Total Revenue | $193.99M | Track only | n/a |
| Gross Margin % | 36.2% | 30% | On target |
| On-Time Delivery % | 66.0% | 90% | Below target |
| Fill Rate % | 96.9% | 95% | On target |
| Perfect Order % | 55.9% | 85% | Below target |

## Dashboard Components

| Component | What it shows | What you see when you apply filters |
|-----------|---------------|-------------------------------------|
| **KPI cards** | Total revenue, gross margin %, on-time delivery %, fill rate % and perfect order %, each with an "On target" or "Below target" label | All five numbers and their status labels recalculate for the selected data. For example, choosing the **Same-day** ship mode drops on-time delivery to 12.5%. |
| **Monthly Revenue & On-Time Delivery %** | Monthly revenue (columns) and on-time delivery % (line) for 2023 and 2024 | Shows the month-by-month trend for whatever you select, such as one category, region or supplier tier. |
| **Revenue Share by Region** | How revenue splits across Asia, Europe, North America, South America and the Middle East | Shows the share of the selected data. Picking one customer region leaves only that region in the chart. |
| **Revenue by Country** | Map of revenue by customer country | Countries without matching orders disappear. Choosing a region leaves only its countries on the map. |
| **On-Time Delivery % by Supplier Tier** | On-time delivery for Tier A, B and C suppliers | Shows whether the tier gap holds within a category, ship mode or region. Selecting one tier shows only that bar. |
| **Slicers** | Category, Customer Segment, Customer Region, Ship Mode, Warehouse ID, Supplier Tier | Click one or more values to filter the whole dashboard at once. Use the clear-filter icon to reset. |
| **Timeline** | Order date | Select a month, quarter or year to see only that period. |

### Example: what happens when you filter

| Filter applied | What the dashboard shows |
|----------------|--------------------------|
| Ship Mode = **Same-day** | $14.1M revenue, only 12.5% on-time delivery and 10.9% perfect orders |
| Ship Mode = **Sea** | $12.9M revenue, 83.2% on-time delivery, the best of any ship mode |
| Supplier Tier = **C** | $40.2M revenue, 59.6% on-time delivery and 50.8% perfect orders |
| Category = **Electronics** | $152.7M revenue, about 79% of the company total |
| Order date = **2024** | $100.9M revenue and 65.8% on-time delivery |

## Key Insights
- Revenue grew about 8.5%, from $93.1M in 2023 to $100.9M in 2024.
- Gross margin of 36.2% is above the 30% target.
- On-time delivery (66.0%) and perfect order rate (55.9%) are well below target, so delivery reliability is the main weakness.
- Fill rate is 96.9%, so orders mostly ship complete but arrive late.
- On-time delivery falls by supplier tier: 70.0% (A), 65.6% (B), 59.6% (C).
- Asia generates the most revenue (about 39%), and Mexico is the top country.
- Ship mode is the main cause of late deliveries: Same-day orders are on time only 12.5% of the time, versus 81.8% for Road and 83.2% for Sea.

## Built With
Microsoft Excel: PivotTables, calculated fields, slicers, timeline, charts, GETPIVOTDATA and IF formulas.

## How to Use
Download the `.xlsx` file and open it in desktop Excel (2016 or later). Use the slicers and timeline on the **Dashboard** sheet to filter. After changing data, use **Data > Refresh All**.
