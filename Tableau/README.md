# Order & Delivery Performance Dashboard (Tableau)

An interactive Tableau dashboard that tracks how well orders are processed, shipped and delivered: on-time delivery, delays, order cycle time, fill rate and shipping cost, broken down by carrier, ship mode and month.

![Tableau Order & Delivery Performance Dashboard](Tableau%20Dashboard.png)

## KPIs

| KPI | Result | How it is calculated |
|-----|--------|----------------------|
| Avg Delay Days | 4.29 days | Average delay of late orders only |
| Order Cycle Time | 11.4 days | Average days from order date to actual delivery |
| Avg Processing Time | 4.9 days | Average days from order to shipment |
| Fill Rate % | 96.9% | Shipped quantity / ordered quantity |
| Perfect Order % | 55.9% | Orders delivered on time and 100% filled / all orders |
| Shipping Cost % | 0.84% | Shipping cost / revenue |

## Dashboard Components

| Component | What it shows | What you see when you apply filters |
|-----------|---------------|-------------------------------------|
| **KPI tiles** | Avg delay days, order cycle time, avg processing time, fill rate, perfect order % and shipping cost % | All six numbers recalculate for the selected orders. |
| **Delivery Status by Month** | Share of orders each month that were on time, slightly delayed (1-3 days late) or delayed (4+ days late) | Shows whether delivery quality is improving or getting worse over the selected period. |
| **On-Time Delivery % by Carrier** | On-time rate for each of the 13 carriers | Shows which carriers perform well or badly within the selected data. |
| **Delayed Orders by Carrier** | Number of orders that were not on time, by carrier | Shows which carriers cause the most late orders. |
| **Delay Days Distribution** | How many orders fall into each delay bucket: on time, 1 day, 2-3, 4-6, 7-10, 11-20 and 21+ days | Shows whether late orders are slightly late or seriously late. |
| **Ship Mode Table** | Key measures for Air, Rail, Road, Sea and Same-day | Compares ship modes side by side for the selected data. |
| **Average Transit Time by Ship Mode** | Days in transit for each ship mode | Shows how long each mode takes to deliver. |
| **Filters** | Order Date and Delivery Status | Every chart and KPI updates together. |

### Example: what happens when you filter

| Filter applied | What the dashboard shows |
|----------------|--------------------------|
| Order Date = 2023 vs 2024 | Almost identical performance: 66.2% vs 65.8% on-time, 11.4-day cycle time in both years |
| Delivery Status = Delayed | 1,837 orders (15.3% of all orders). Local Courier has the most (225), and Air accounts for 31% of them |

## Key Insights
- **34% of orders arrive late** (4,076 of 12,000), by an average of 4.3 days. About 55% of late orders are only 1-3 days late.
- **Carrier performance varies enormously.** On-time delivery ranges from 9.8% (Local Courier) and 15.2% (Dunzo Express) up to 84.9% (Maersk) and 85.3% (MSC).
- **Longer transit does not mean later delivery.** Sea has the longest transit (24.5 days) but 83.2% on-time delivery, while Same-day has 1-day transit and only 12.5% on time.
- **Processing is a bottleneck.** Orders spend about 4.9 days in processing, which is 43% of the 11.4-day order cycle, and that time is about the same for every ship mode, including Same-day.
- **Shipping cost is low overall** at 0.84% of revenue, but highest for Same-day (2.1%), the least reliable mode.
- **Performance is flat year over year**, so the delivery problem is persistent, not a one-off.

## Built With
Tableau Desktop with a MySQL data source. Calculated fields: OTD %, Perfect Order %, Fill Rate %, Order Cycle Time, Avg Delay Days, Delay Bucket, Shipping Cost %, Avg Transit Time and Freight Cost per Order.

## How to Use
Download the `.twbx` file and open it in Tableau Desktop. Use the Order Date and Delivery Status filters to explore the dashboard.

> **Note:** The workbook was built on a local MySQL database. Without that database, the data will not load, so use the screenshot above for a preview.
