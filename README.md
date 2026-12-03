# PostgreSQL QA Practice

A 7-day hands-on PostgreSQL learning project focused on database concepts, SQL queries, JSONB operations, and QA data validation.

### Technologies
- PostgreSQL
- pgAdmin 4
- SQL
- JSONB
- Git & GitHub

## Database
- Database: ecommerce_db
- Tables: users, products, orders, order_items, payments
- Additional Table: api_test_logs (JSONB practice)

## Daily Progress

### Day 1 – Database Schema Design
- Installed PostgreSQL and pgAdmin.
- Created ecommerce_db.
- Created five relational tables.
- Practised Primary Keys, Foreign Keys, NOT NULL, UNIQUE, CHECK and DEFAULT constraints.

### Day 2 – Data Insertion and JSONB
- Inserted sample records into all five ecommerce tables.
- Practised multi-row INSERT operations and record-count validation.
- Created an api_test_logs table using PostgreSQL JSONB to store sample API responses.
- Practised extracting customer details and nested address fields.
- Validated missing JSON keys, NULL values, HTTP response statuses and error objects.

### Day 3 – SELECT Queries
Practised SELECT, WHERE, ORDER BY, LIMIT, DISTINCT,
LIKE, ILIKE, IN, BETWEEN and IS NULL.
Completed 6 QA data-validation challenges.

### Day 4 – JOINs and Aggregate Functions

**JOINs**
- Practiced INNER JOIN and LEFT JOIN.
- Implemented multi-table JOINs across users, orders, order_items and products.
- Identified users without orders and orders without payment records.
- Performed orphan record validation for product references.

**Aggregate Functions**
- Practiced COUNT, SUM, AVG, MIN and MAX.
- Applied GROUP BY, HAVING and ORDER BY.
- Explored conditional aggregation using PostgreSQL FILTER.
- Performed category-wise revenue analysis using multiple-table JOINs.

## Project Structure

- sql/ – SQL scripts
- docs/ – QA documentation
- README.md – Project overview

# Learning Goals

Strengthen PostgreSQL skills and apply SQL-based database validation techniques to real-world QA scenarios.