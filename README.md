# Retail Sales & Business Analytics | SQL Portfolio Project

## Overview
A relational database project built with MySQL 8.0+ to model a small online retail business and answer practical business questions about revenue, products, customers, payments, order fulfilment and inventory.

This is a portfolio learning project using fictional sample data.

## Business questions answered
1. What are the key sales KPIs: revenue, paid orders, unique buyers and average order value?
2. How does revenue change month by month?
3. Which product categories and products contribute the most revenue?
4. Which customers have the highest lifetime spend and who are repeat buyers?
5. Which payment methods collect the most revenue?
6. What is the order fulfilment status mix?
7. Which cities generate the most revenue?
8. Which products rank highest within each category?
9. What is cumulative revenue over time?
10. Which products need inventory attention?

## Database design
The database contains six related tables:
- `customers`: customer profile and city
- `categories`: product category lookup
- `products`: product details, price and stock
- `orders`: customer orders and fulfilment status
- `order_items`: products and quantities within each order
- `payments`: payment method, status, date and amount

Relationships:
- One customer can place many orders.
- One order can contain many order items.
- One product can appear in many order items.
- Each product belongs to one category.
- Each order has one payment record in this sample model.

## SQL concepts demonstrated
- Relational schema design, primary keys and foreign keys
- Constraints (`NOT NULL`, `UNIQUE`, `CHECK`, `ENUM`)
- Indexes for common filters and joins
- Data insertion and retrieval
- Multi-table `INNER JOIN` and `LEFT JOIN`
- Filtering, sorting and conditional aggregation
- Aggregate functions (`COUNT`, `SUM`, `AVG`)
- `GROUP BY` and `HAVING`
- Common Table Expressions (CTEs)
- Window functions (`DENSE_RANK`, running `SUM OVER`)
- Subqueries and `CASE` expressions

## Project structure
- `schema.sql` — creates the database, tables, constraints and indexes
- `seed_data.sql` — inserts fictional sample records
- `analysis_queries.sql` — 14 business analysis queries

## How to run
1. Install MySQL 8.0+ and optionally MySQL Workbench.
2. Open MySQL Workbench and connect to your local MySQL server.
3. Run `schema.sql` first.
4. Run `seed_data.sql` second.
5. Run `analysis_queries.sql` to generate the business reports.
6. Inspect the result grids and experiment by changing filters or customer IDs.

Run the scripts in the order above. The schema script creates the database if it does not exist, but the table creation and sample inserts are intended for a fresh project database. If you rerun the seed script, duplicate primary-key errors will occur unless you reset the project database first.

## Assumptions and limitations
- The data is synthetic and created only for demonstration.
- The project records one payment row per order.
- Revenue KPIs use successful (`Paid`) payments. Product/category sales reports calculate item revenue from paid orders.
- The stock quantity is a simple snapshot; this project does not implement a stock movement ledger.
- This is an analytical learning project, not a production e-commerce platform.

## Possible future improvements
- Add returns/refunds at item level.
- Create views for reusable KPI reports.
- Add stored procedures for monthly reporting.
- Add triggers to maintain inventory after an order is placed.
- Connect the database to Power BI or Tableau for a dashboard.
