
# Delivery Analytics Database

## Project Description

This project contains an SQLite database for analyzing the work of a delivery service.

The database is called `delivery_analytics_db`.

## Database Structure

The database contains three tables:

- `couriers` - stores courier information.
- `clients` - stores client information.
- `deliveries` - stores delivery information.

## Test Data

The database contains:

- 5 couriers
- 5 clients
- 20 deliveries

## Analytical Queries

The SQL file contains six analytical queries:

1. Count deliveries by status.
2. Count deliveries for each courier.
3. Find couriers with more than three deliveries.
4. Calculate average delivery cost by city.
5. Find couriers whose delivery count is above average.
6. Find couriers with at least three successful deliveries.

## SQL Functions

The project uses:

- GROUP BY
- COUNT()
- SUM()
- AVG()
- HAVING
- WHERE
- ORDER BY
- JOIN

## Files

- `delivery_analytics.sql` - creates tables, inserts test data and contains analytical queries.
- `delivery_analytics_db.db` - SQLite database.
- `README.md` - project description.

## Tools

- SQLite
- DB Browser for SQLite
- PyCharm
- GitHub
