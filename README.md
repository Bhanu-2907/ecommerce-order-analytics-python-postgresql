# E-Commerce Order & Customer Analytics

A Python and PostgreSQL project for analyzing e-commerce orders, customer spending, and product sales using `psycopg`.

## Tech Stack
- Python 3
- PostgreSQL (queries tested in DBeaver)
- `psycopg` (PostgreSQL database adapter)

## Files
- `schema_and_queries.sql` - Table definitions (`customers`, `products`, `orders`, `order_items`, `payment`), sample data, and 9 SQL analysis queries.
- `ecommerce_analytics.py` - Connects to PostgreSQL, initializes the tables, and prints all 9 analytical reports.

## Queries Included
1. Customer order and payment overview (`JOIN` across `customers`, `orders`, and `payment`)
2. Total orders and paid spending per customer
3. High-value customers with paid transactions over Rs. 50,000
4. Top 5 best-selling products by quantity sold and revenue
5. Payment method success rate and collected revenue (`CASE WHEN`)
6. Order status summary across `Delivered`, `Shipped`, `Processing`, `Pending`, and `Cancelled` orders
7. Repeat customers with more than one order
8. Products priced above the catalog average (subquery)
9. Customer loyalty segmentation (`Platinum`, `Gold`, `Silver`, `Inactive`) using a CTE

## How to Run

1. Install `psycopg`:
   ```bash
   pip install "psycopg[binary]"
