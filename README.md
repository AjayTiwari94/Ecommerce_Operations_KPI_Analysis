# E-commerce Operations KPI Analysis

**A Business Analytics Case Study | Python · Pandas · SQL · Excel**

> **Project Status: Under Development**
>
> This project is currently under development. Initial data preparation and exploratory KPI analysis have been completed using Python and Pandas. SQL validation, deeper operational analysis, business recommendations, and final project documentation are in progress. The complete set of project files and final deliverables will be uploaded once the analysis is completed.

## Project Overview

This project focuses on analysing e-commerce operational performance through key business metrics, with an emphasis on order fulfilment, delivery performance, cancellations, and customer support operations.

The objective is to demonstrate how structured data analysis and SQL-based reporting can help identify operational inefficiencies, monitor business performance, and support data-driven decision-making.

The case study uses a **synthetic e-commerce dataset** created for analytical and learning purposes. It is not based on Amazon or any other company's internal or customer data.

## Business Objectives

- Evaluate order fulfilment and delivery performance.
- Monitor cancellation trends and operational KPIs.
- Analyse regional and sales-channel performance.
- Assess customer support workload and resolution efficiency.
- Identify potential operational gaps through data-driven analysis.
- Develop SQL queries for recurring KPI reporting and business performance monitoring.

## Dataset Overview

The project currently uses two synthetic datasets:

| Dataset | Records | Description |
|---|---:|---|
| Orders | 1,200 | Order-level information covering fulfilment, delivery, region, sales channel, category and order value. |
| Support Tickets | 357 | Customer support records covering issue types, resolution time and ticket status. |

**Analysis period:** 3 August 2026 – 25 October 2026 (12 weeks).

### Key Data Attributes

**Orders dataset**
- Order ID and order date
- Region and sales channel
- Product category and customer type
- Order value and order status
- Promised and actual delivery days

**Support tickets dataset**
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

These findings are preliminary and will be further investigated to understand underlying operational drivers and potential improvement areas.

## Work Completed So Far

- Created synthetic e-commerce order and customer support datasets.
- Performed initial data preparation and exploratory analysis using Python.
- Calculated key operational KPIs using Pandas.
- Prepared weekly KPI reference calculations.
- Developed initial regional, category and support-performance analysis.
- Drafted MySQL 8+ queries for weekly reporting, regional performance, sales-channel analysis and order-to-support-ticket analysis.

## Technology Stack

- **Python:** Data analysis and processing
- **Pandas:** Data manipulation and KPI calculations
- **SQL (MySQL 8+):** Business queries and operational reporting
- **Excel:** KPI reference and analytical summaries

## Work in Progress

The following activities are planned before the project is marked complete:

- Execute and validate SQL queries against the Python-generated KPI results.
- Investigate delivery delays and regional operational performance.
- Analyse support-ticket patterns and their relationship with fulfilment performance.
- Develop evidence-based business recommendations.
- Finalise project documentation, methodology and analytical findings.
- Upload the completed SQL scripts, datasets and supporting analysis files.

## Project Structure

The repository will be updated as the project progresses.

```text
ecommerce-operations-kpi-analysis/
│
├── README.md
├── data/
│   ├── orders.csv
│   └── support_tickets.csv
│
├── sql/
│   └── analysis_queries.sql
│
├── analysis/
│   └── analysis_summary.md
│
└── reference/
    └── weekly_kpi_reference.csv
```

## Important Note

This is an independent learning and portfolio project built using synthetic data. All reported metrics are calculated from the generated dataset and are illustrative, not actual business performance figures or realised business improvements.

The repository will be updated with validated analysis and final deliverables as development progresses.
