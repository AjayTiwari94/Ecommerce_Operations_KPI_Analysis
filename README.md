# E-commerce Operations KPI Analysis

**Business Analytics Case Study | Python · Pandas · SQL · Power BI · Excel**

> 🚧 **Project Status: Under Development**
>
> Initial data preparation, exploratory analysis and KPI calculations have been completed using Python and Pandas. SQL validation, deeper operational analysis, Power BI dashboard development and business recommendations are currently planned as the next stages.
>
> The complete project files and final deliverables will be uploaded as the project progresses and will be finalised once all stages of analysis are completed.

---

## Project Overview

This project focuses on evaluating e-commerce operational performance through business metrics, with particular emphasis on order fulfilment, delivery performance, cancellations and customer support operations.

The objective is to demonstrate how data analysis, SQL-based reporting and interactive dashboards can help identify operational inefficiencies, monitor business performance and support data-driven decision-making.

The case study uses a **synthetic e-commerce dataset** created for analytical and learning purposes. It does not contain Amazon or any other company's internal or customer data.

## Business Objectives

- Evaluate order fulfilment and delivery performance.
- Monitor cancellation trends and operational KPIs.
- Analyse regional, product category and sales-channel performance.
- Assess customer support workload and resolution efficiency.
- Identify potential operational gaps through data-driven analysis.
- Develop SQL queries for recurring KPI reporting and business performance monitoring.
- Build an interactive Power BI dashboard to communicate operational insights.

## Dataset Overview

The project currently uses two synthetic datasets:

| Dataset | Records | Description |
|---|---:|---|
| Orders | 1,200 | Order-level information covering fulfilment, delivery, region, sales channel, category and order value. |
| Support Tickets | 357 | Customer support records covering issue types, resolution time and ticket status. |

**Analysis Period:** 3 August 2026 – 25 October 2026 (12 weeks).

### Key Data Attributes

**Orders Dataset**
- Order ID and order date
- Region and sales channel
- Product category and customer type
- Order value and order status
- Promised and actual delivery days

**Support Tickets Dataset**
- Ticket ID and associated order ID
- Ticket creation date and issue type
- Resolution time
- Ticket status

## Initial Analysis & Findings

Initial KPI calculations have been completed using Python and Pandas.

| KPI | Initial Result |
|---|---:|
| Total Orders | 1,200 |
| Customer Support Tickets | 357 |
| Cancellation Rate | 4.50% |
| Late Delivery Rate | 60.21% |
| Average Order Value (AOV) | ₹1,428.99 |
| Average Support Resolution Time | 22.72 hours |

### Initial Observations

- **Delivery Performance:** The initial analysis indicates that 60.21% of delivered orders were delivered later than their promised delivery timelines.
- **Order Cancellations:** The cancellation rate stands at 4.50% across the analysed orders.
- **Customer Support:** The average resolution time for resolved support tickets is approximately 22.72 hours.
- **Operational Monitoring:** Weekly, regional, category-level and sales-channel-level KPI breakdowns have been prepared for further investigation.

These findings are preliminary. Further analysis will investigate the underlying operational drivers and potential improvement opportunities.

## Work Completed So Far

- Created synthetic e-commerce order and customer support datasets.
- Performed initial data preparation and exploratory analysis using Python.
- Calculated key operational KPIs using Pandas.
- Prepared weekly KPI reference calculations.
- Developed initial regional, category and support-performance analysis.
- Drafted MySQL 8+ queries for weekly reporting, regional performance, sales-channel analysis and order-to-support-ticket analysis.

## Technology Stack

- **Python:** Data analysis and processing.
- **Pandas:** Data manipulation, exploratory analysis and KPI calculations.
- **SQL (MySQL 8+):** Business queries, data validation and operational reporting.
- **Power BI:** Interactive dashboards, KPI visualisation and operational performance monitoring.
- **Excel:** Data inspection, KPI reference and analytical summaries.

## Work in Progress

The following activities are planned before the project is marked complete:

- Execute and validate SQL queries against Python-generated KPI results.
- Investigate delivery delays and regional operational performance.
- Analyse support-ticket patterns and their relationship with fulfilment performance.
- Build an interactive Power BI dashboard for operational KPI monitoring and performance analysis.
- Develop evidence-based business recommendations.
- Finalise project documentation, methodology and analytical findings.
- Upload the completed SQL scripts, datasets, Power BI dashboard and supporting analysis files.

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

- Cleaned and structured analytical datasets.
- Python-based exploratory analysis and KPI calculations.
- Validated MySQL queries for operational reporting.
- Interactive Power BI dashboard with key business metrics.
- Regional and fulfilment performance analysis.
- Business insights and actionable recommendations.
- Complete project documentation.

## Important Note

This is an independent learning and portfolio project developed using synthetic data. All reported metrics are calculated from the generated dataset and are illustrative. They do not represent actual business performance or realised operational improvements.

The repository will be updated with validated analysis, dashboard deliverables and final findings as development progresses.
