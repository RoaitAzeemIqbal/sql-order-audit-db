# sql-order-audit-db
Normalized PostgreSQL schema, seed data, and analytical/audit SQL queries for order tracking and reconciliation.
# Enterprise Order & Audit Database (PostgreSQL / SQL)

A relational PostgreSQL schema, seed dataset, and analytical/audit query pack designed for order tracking, revenue reporting, and data integrity checks.

## Project Structure
- `sql/schema.sql`: Normalized tables (`customers`, `products`, `orders`, `order_items`, `audit_logs`) with primary/foreign keys and check constraints.
- `sql/seed.sql`: Sample records for testing joins, aggregations, and audit queries.
- `sql/queries.sql`: Analytical and auditing queries using joins, CTEs, aggregations, and window functions.

## Key Audit & Reporting Queries
- Monthly revenue and order volume trends
- Customer spend rankings using window functions
- Potential duplicate or anomalous order checks
- Inventory vs. ordered quantity reconciliation
