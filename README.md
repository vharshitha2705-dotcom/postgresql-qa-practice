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

## Project Structure

- sql/ – SQL scripts
- docs/ – QA documentation
- README.md – Project overview

# Learning Goals

Strengthen PostgreSQL skills and apply SQL-based database validation techniques to real-world QA scenarios.