# E-commerce Operations KPI Analysis

**Business Analytics Case Study | Python · Pandas · SQL · Power BI · Excel**

> **Project Status: SQL Analysis Completed | Power BI Dashboard In Progress**
>
> Synthetic data preparation, exploratory analysis and KPI calculations have been completed. A set of 20 MySQL queries has been executed and reviewed, including weekly trends, fulfilment performance, regional and category analysis, revenue contribution, and customer-support analysis. The SQL findings have been reconciled against the dataset totals.
>
> The next stage is to build the Power BI dashboard, communicate the findings visually, and document business recommendations.

---

## Project Overview

This project evaluates e-commerce operational performance through business metrics, with particular emphasis on order fulfilment, delivery performance, cancellations, revenue distribution and customer support operations.

The objective is to demonstrate how Python, SQL and interactive dashboards can be used to monitor operational KPIs, identify areas requiring attention and support data-informed decisions.

The case study uses **synthetic e-commerce data** created for analytical and learning purposes. It does not contain Amazon's or any other company's internal or customer data.

## Business Objectives

- Evaluate order fulfilment and delivery performance.
- Monitor cancellation trends and operational KPIs.
- Analyse regional, product-category and sales-channel performance.
- Assess customer-support workload and resolution efficiency.
- Examine support-ticket patterns across late, on-time and cancelled orders.
- Develop SQL queries for recurring KPI reporting and business performance monitoring.
- Build an interactive Power BI dashboard to communicate operational insights.

## Dataset Overview

The project uses two synthetic datasets:

| Dataset | Records | Description |
|---|---:|---|
| Orders | 1,200 | Order-level information covering fulfilment, delivery, region, sales channel, category, customer type and order value. |
| Support Tickets | 357 | Customer-support records covering associated order IDs, issue types, resolution time and ticket status. |

**Analysis period:** 3 August 2026 – 25 October 2026 (12 weekly reporting periods).

### Key Data Attributes

**Orders dataset**
- Order ID and order date
- Region and sales channel
- Product category and customer type
- Order value and order status
- Promised and actual delivery days
- Delivery date

**Support tickets dataset**
- Ticket ID and associated order ID
- Ticket creation date and issue type
- Resolution time in hours
- Ticket status

## Validated KPI Summary

The following figures are based on the completed SQL analysis of the 1,200 orders and 357 support tickets.

| KPI | Result |
|---|---:|
| Total Orders | 1,200 |
| Delivered Orders | 1,146 |
| Cancelled Orders | 54 |
| Cancellation Rate | 4.50% |
| Late Deliveries | 690 |
| Late Delivery Rate (delivered orders) | 60.21% |
| On-time Deliveries | 456 |
| Support Tickets | 357 |
| Resolved Support Tickets | 335 |
| Open Support Tickets | 22 |
| Support Ticket Resolution Rate | 93.84% |
| Average Order Value (AOV) | ₹1,428.99 |
| Average Resolution Time (resolved tickets) | 22.72 hours |
| Total Revenue | ₹17,14,782.87 |

### KPI Definitions

- **Cancellation rate:** Cancelled orders divided by total orders.
- **Late-delivery rate:** Late delivered orders divided by delivered orders. Cancelled orders are excluded from this denominator.
- **Ticket resolution rate:** Resolved tickets divided by all support tickets.
- **Average resolution time:** Average resolution hours for resolved tickets.
- **AOV:** Total order value divided by total orders.

## Key Findings

### Order and Delivery Performance

- **60.21%** of delivered orders were late (690 of 1,146), while 456 were delivered on time.
- The weekly late-delivery rate ranged from **50.00% to 67.01%**. The lowest rate in the supplied weekly results was recorded for the week beginning 19 October 2026.
- Grocery had the highest category-level late-delivery rate at **63.55%**, followed by Fashion at 61.05%.
- Marketplace had the highest channel-level late-delivery rate at **61.82%**. The App accounted for the largest late-delivery volume, with 375 late orders.
- At the region level, North recorded the highest late-delivery rate at **61.85%**.

### Cancellation Performance

- The overall cancellation rate was **4.50%** (54 of 1,200 orders).
- Marketplace had the highest channel-level cancellation rate at **6.78%**.
- Returning customers had a cancellation rate of **4.83%**, compared with 3.99% for new customers.
- In the region-category breakdown, West–Home had the highest cancellation rate at **8.75%**.

### Revenue Performance

- Total order revenue was **₹17,14,782.87**.
- West contributed the largest regional revenue share at **30.26%**, closely followed by North at 30.08%.
- West and North together accounted for **60.34%** of total revenue.

### Customer Support Performance

- The support dataset contains **357 tickets**: 335 resolved and 22 open.
- The overall ticket resolution rate was **93.84%**.
- Late Delivery was the largest support issue category, with **136 tickets**.
- Refund tickets had the highest average resolution time at **28.43 hours** among the issue categories.
- Late-delivery orders were associated with 283 tickets, compared with 50 tickets associated with on-time orders and 24 with cancelled orders.
- The analysis found **no orders with more than one support ticket**: all 357 ticket records had distinct order IDs. Therefore, the multiple-ticket query (Query 15) correctly returned an empty result.

These are descriptive findings from the synthetic dataset. They indicate areas to investigate; they do not establish causal relationships.

## SQL Analysis

A set of **20 MySQL queries** was executed and reviewed. The analysis covers:

1. Weekly operations KPI and WBR summary
2. Region-wise operations performance
3. Sales-channel and category performance
4. Support tickets by issue type
5. Order status, delivery status and support-ticket analysis
6. Promised versus actual delivery days
7. Category-wise delivery performance
8. Sales-channel-wise delivery performance
9. Sales-channel-wise cancellation analysis
10. Customer-type-wise cancellation analysis
11. Region-wise revenue contribution
12. Top 10 highest-value orders
13. Open support tickets by issue type
14. Support resolution rate and average resolution time by issue type
15. Orders generating multiple support tickets
16. Region-wise delivery status and support-ticket analysis
17. Week-over-week order and cancellation trend
18. Week-over-week late-delivery trend
19. Region- and category-level operations performance
20. Support issue mix by fulfilment group

**Query 15 note:** The query uses a `HAVING COUNT(ticket_id) > 1` condition. It returned no rows because the diagnostic check showed 357 total tickets and 357 distinct order IDs. This is an expected result for the current dataset, not a SQL execution error.

## Work Completed

- Created synthetic e-commerce order and customer-support datasets.
- Performed data preparation and exploratory analysis using Python and Pandas.
- Calculated core operational KPIs and reference metrics.
- Loaded the datasets into MySQL.
- Reconciled the final SQL table counts: 1,200 orders and 357 support tickets.
- Executed and reviewed 20 SQL queries covering operational, delivery, revenue and support analysis.
- Checked query-level totals and percentage calculations against the overall dataset totals.
- Documented the key findings and KPI definitions in this README.

## Technology Stack

- **Python:** Data analysis and processing.
- **Pandas:** Data manipulation, exploratory analysis and KPI calculations.
- **SQL (MySQL 8+):** Data validation, business queries and operational reporting.
- **Power BI:** Interactive dashboards, KPI visualisation and operational performance monitoring.
- **Excel:** Data inspection and analytical summaries.

## Next Steps

- Build an interactive Power BI dashboard for executive and operational KPI monitoring.
- Create views for weekly trends, regional performance, category and channel analysis, and customer-support performance.
- Add appropriate slicers and drill-downs for date, region, category and sales channel.
- Translate the findings into practical, evidence-based business recommendations.
- Publish the final dashboard and supporting project files.

## Planned Project Structure

```text
ecommerce-operations-kpi-analysis/
│
├── README.md
│
├── data/
│   ├── orders.csv
│   └── support_tickets.csv
│
├── python/
│   └── exploratory_analysis.ipynb
│
├── sql/
│   └── analysis_queries.sql
│
├── powerbi/
│   └── operations_kpi_dashboard.pbix
│
├── analysis/
│   └── analysis_summary.md
│
└── reference/
    └── weekly_kpi_reference.csv
```

## Expected Deliverables

- Synthetic order and support-ticket datasets.
- Python-based exploratory analysis and KPI calculations.
- MySQL query script covering the 20 operational analyses.
- Interactive Power BI dashboard with key business metrics.
- Regional, category, channel and fulfilment performance analysis.
- Business insights and actionable recommendations.
- Complete project documentation.

## Important Note

This is an independent learning and portfolio project developed using synthetic data. All metrics and findings are illustrative and apply only to the generated dataset. They do not represent actual company performance, customer behaviour or realised operational improvements.
