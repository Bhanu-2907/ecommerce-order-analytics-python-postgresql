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
   ```

2. Set your PostgreSQL credentials (or update `DB_CONFIG` in `ecommerce_analytics.py`):
   ```bash
   export DB_NAME="postgres"
   export DB_USER="postgres"
   export DB_PASSWORD="your_password"
   ```

3. Run the script:
   ```bash
   python ecommerce_analytics.py
   ```

## Sample Output

```text
Tables and sample records ready.

--- 1. Order & Payment Details ---
Rahul Sharma | Order #301 (2026-01-05, Delivered) | UPI: Rs.58999.98 [Paid]
Priya Reddy | Order #302 (2026-01-06, Pending) | Credit Card: Rs.26599.98 [Paid]
Kiran Kumar | Order #303 (2026-01-07, Shipped) | Debit Card: Rs.13999.50 [Paid]
Kiran Kumar | Order #303 (2026-01-07, Shipped) | Debit Card: Rs.7500.00 [Paid]
Sneha Patel | Order #304 (2026-01-08, Processing) | UPI: Rs.9998.00 [Pending]
Arjun Rao | Order #305 (2026-01-09, Delivered) | Net Banking: Rs.22999.98 [Paid]
Arjun Rao | Order #305 (2026-01-09, Delivered) | Net Banking: Rs.55000.00 [Refunded]
Divya Sharma | Order #306 (2026-01-10, Cancelled) | Cash: Rs.1299.00 [Failed]
Vijay Kumar | Order #307 (2026-01-11, Delivered) | Credit Card: Rs.85000.00 [Paid]
Ananya Reddy | Order #308 (2026-01-12, Pending) | UPI: Rs.3798.00 [Paid]

--- 2. Customer Spending (Paid Orders) ---
ID 7 | Vijay Kumar | Orders: 1 | Total Spent: Rs.85000.00
ID 3 | Kiran Kumar | Orders: 2 | Total Spent: Rs.71499.50
ID 1 | Rahul Sharma | Orders: 2 | Total Spent: Rs.61696.98
ID 14 | Keerthi Reddy | Orders: 1 | Total Spent: Rs.36000.00
ID 2 | Priya Reddy | Orders: 1 | Total Spent: Rs.26599.98
ID 5 | Arjun Rao | Orders: 2 | Total Spent: Rs.26199.94
ID 12 | Meena Devi | Orders: 1 | Total Spent: Rs.12500.00
ID 4 | Sneha Patel | Orders: 1 | Total Spent: Rs.5999.97
ID 8 | Ananya Reddy | Orders: 1 | Total Spent: Rs.3798.00
ID 15 | Naveen Kumar | Orders: 1 | Total Spent: Rs.2499.99

--- 3. High-Value Customers (> Rs.50000) ---
ID 7 | Vijay Kumar | Paid: Rs.85000.00 (1 transactions)
ID 3 | Kiran Kumar | Paid: Rs.71499.50 (3 transactions)
ID 1 | Rahul Sharma | Paid: Rs.61696.98 (2 transactions)

--- 4. Top 5 Best-Selling Products ---
#5 Mouse | Sold: 6 units | Revenue: Rs.4799.94
#3 Headphones | Sold: 5 units | Revenue: Rs.9999.95
#2 Smartphone | Sold: 3 units | Revenue: Rs.75000.00
#4 Keyboard | Sold: 3 units | Revenue: Rs.4498.50
#15 USB Hub | Sold: 3 units | Revenue: Rs.2697.00

--- 5. Payment Method Performance ---
UPI | Paid: 5/7 (71.43%) | Collected: Rs.151997.94
Credit Card | Paid: 4/4 (100.00%) | Collected: Rs.126796.98
Debit Card | Paid: 4/4 (100.00%) | Collected: Rs.29999.46
Net Banking | Paid: 1/3 (33.33%) | Collected: Rs.22999.98
Cash | Paid: 0/2 (0.00%) | Collected: Rs.0

--- 6. Order Status Breakdown ---
Delivered | Orders: 7 | Gross Value: Rs.222896.92
Pending | Orders: 4 | Gross Value: Rs.36397.95
Shipped | Orders: 4 | Gross Value: Rs.24498.50
Processing | Orders: 3 | Gross Value: Rs.21997.98
Cancelled | Orders: 2 | Gross Value: Rs.56299.00

--- 7. Repeat Customers ---
ID 5 | Arjun Rao (arjun@gmail.com) | Orders: 2
ID 3 | Kiran Kumar (kiran@gmail.com) | Orders: 2
ID 2 | Priya Reddy (priya@gmail.com) | Orders: 2
ID 1 | Rahul Sharma (rahul@gmail.com) | Orders: 2
ID 4 | Sneha Patel (sneha@gmail.com) | Orders: 2

--- 8. Products Priced Above Average ---
#11 Gaming Laptop | Rating: 4.9 | Price: Rs.85000.00
#1 Laptop | Rating: 4.5 | Price: Rs.55000.00
#2 Smartphone | Rating: 4.8 | Price: Rs.25000.00
#8 Tablet | Rating: 4.4 | Price: Rs.18000.00

--- 9. Customer Loyalty Tiers ---
ID 7 | Vijay Kumar | Paid: Rs.85000.00 | Tier: Platinum
ID 3 | Kiran Kumar | Paid: Rs.71499.50 | Tier: Platinum
ID 1 | Rahul Sharma | Paid: Rs.61696.98 | Tier: Platinum
ID 14 | Keerthi Reddy | Paid: Rs.36000.00 | Tier: Gold
ID 2 | Priya Reddy | Paid: Rs.26599.98 | Tier: Gold
ID 5 | Arjun Rao | Paid: Rs.26199.94 | Tier: Gold
ID 12 | Meena Devi | Paid: Rs.12500.00 | Tier: Silver
ID 4 | Sneha Patel | Paid: Rs.5999.97 | Tier: Silver
ID 8 | Ananya Reddy | Paid: Rs.3798.00 | Tier: Silver
ID 15 | Naveen Kumar | Paid: Rs.2499.99 | Tier: Silver
ID 6 | Divya Sharma | Paid: Rs.0 | Tier: Inactive
ID 9 | Rohit Verma | Paid: Rs.0 | Tier: Inactive
ID 10 | Pooja Singh | Paid: Rs.0 | Tier: Inactive
ID 11 | Sandeep Rao | Paid: Rs.0 | Tier: Inactive
ID 13 | Varun Teja | Paid: Rs.0 | Tier: Inactive
```
