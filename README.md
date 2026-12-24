# SQL Sales KPIs Analysis

A portfolio project demonstrating core SQL skills for data analysis by calculating key business performance indicators (KPIs) from a sample sales dataset.

## Project Structure
- `schema.sql`: Table definition (`sales`) and sample data (10 orders across Q1 2026).
- `kpi_queries.sql`: SQL queries covering key revenue, retention, and customer KPIs.

## KPIs Calculated
1. **Total Completed Revenue & AOV** (`COUNT`, `SUM`, `AVG`)
2. **Cancellation & Return Rate** (`CASE WHEN`)
3. **Revenue by Category & Ranking** (`GROUP BY`, `RANK() OVER`)
4. **Monthly Revenue & MoM Growth** (CTEs, `DATE_TRUNC`, `LAG() OVER`)
5. **Top Customers by Spend** (`GROUP BY`, `ORDER BY`)

## Sample Results (Completed Orders)
- **Completed Orders:** 8
- **Total Completed Revenue:** 7,550.00
- **Failure Rate (Cancelled / Returned):** 20.00% (2 of 10 orders)
- **Top Category:** Electronics (5,750.00)

## SQL Dialect Note
The month-over-month query uses PostgreSQL's `DATE_TRUNC`. For SQLite, replace it with `strftime('%Y-%m', order_date)`. For Oracle, use `TRUNC(order_date, 'MM')`.