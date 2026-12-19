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
- **KPI cards** with target status that updates automatically with filters
- **Monthly Revenue & On-Time Delivery %:** combo chart showing trend and seasonality
- **Revenue Share by Region:** doughnut chart
- **Revenue by Country:** map chart
- **On-Time Delivery % by Supplier Tier:** column chart comparing Tier A, B and C
- **Slicers:** Category, Customer Segment, Customer Region, Ship Mode, Warehouse ID, Supplier Tier
- **Timeline:** filter by order date

## Key Insights
- Revenue grew about 8.5%, from $93.1M in 2023 to $100.9M in 2024.
- Gross margin of 36.2% is above the 30% target.
- On-time delivery (66.0%) and perfect order rate (55.9%) are well below target, so delivery reliability is the main weakness.
- Fill rate is 96.9%, so orders mostly ship complete but arrive late.
- On-time delivery falls by supplier tier: 70.0% (A), 65.6% (B), 59.6% (C).
- Asia generates the most revenue (about 39%), and Mexico is the top country.

## Built With
Microsoft Excel: PivotTables, calculated fields, slicers, timeline, charts, GETPIVOTDATA and IF formulas.

## How to Use
Download the `.xlsx` file and open it in desktop Excel (2016 or later). Use the slicers and timeline on the **Dashboard** sheet to filter. After changing data, use **Data > Refresh All**.
