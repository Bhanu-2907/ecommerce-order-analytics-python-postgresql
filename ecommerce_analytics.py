import os
import psycopg

DB_CONFIG = {
    "host": 'localhost',
    port=5432,
    dbname='postgres',
    user='postgres',
    password='Enter your password'
}


def setup_database(conn):
    with open("schema_and_queries.sql", "r", encoding="utf-8") as f:
        sql_text = f.read()

    # Run only the table creation and insert statements
    setup_sql = sql_text.split("-- Analytical Queries")[0]

    with conn.cursor() as cur:
        cur.execute(setup_sql)
    conn.commit()
    print("Tables and sample records ready.\n")


def order_payment_details(conn):
    query = """
        SELECT c.name, o.order_id, o.order_date, o.order_status,
               p.payment_method, p.amount, p.payment_status
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN payment p ON o.order_id = p.order_id
        ORDER BY o.order_id ASC
        LIMIT 10;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 1. Order & Payment Details ---")
    for r in rows:
        print(f"{r[0]} | Order #{r[1]} ({r[2]}, {r[3]}) | {r[4]}: Rs.{r[5]} [{r[6]}]")
    print()


def customer_spending(conn):
    query = """
        SELECT c.customer_id, c.name,
               COUNT(DISTINCT o.order_id) AS total_orders,
               SUM(p.amount) AS total_spending
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN payment p ON o.order_id = p.order_id
        WHERE p.payment_status = 'Paid'
        GROUP BY c.customer_id, c.name
        ORDER BY total_spending DESC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 2. Customer Spending (Paid Orders) ---")
    for r in rows:
        print(f"ID {r[0]} | {r[1]} | Orders: {r[2]} | Total Spent: Rs.{r[3]}")
    print()


def high_value_customers(conn, min_spend=50000):
    query = """
        SELECT c.customer_id, c.name,
               SUM(p.amount) AS total_payments,
               COUNT(p.transaction_id) AS tx_count
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        JOIN payment p ON o.order_id = p.order_id
        WHERE p.payment_status = 'Paid'
        GROUP BY c.customer_id, c.name
        HAVING SUM(p.amount) > %s
        ORDER BY total_payments DESC;
    """
    with conn.cursor() as cur:
        cur.execute(query, (min_spend,))
        rows = cur.fetchall()

    print(f"--- 3. High-Value Customers (> Rs.{min_spend}) ---")
    for r in rows:
        print(f"ID {r[0]} | {r[1]} | Paid: Rs.{r[2]} ({r[3]} transactions)")
    print()


def bestselling_products(conn):
    query = """
        SELECT p.product_id, p.name,
               SUM(oi.quantity) AS total_qty,
               SUM(oi.subtotal) AS total_revenue
        FROM products p
        JOIN order_items oi ON p.product_id = oi.product_id
        GROUP BY p.product_id, p.name
        ORDER BY total_qty DESC, total_revenue DESC
        LIMIT 5;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 4. Top 5 Best-Selling Products ---")
    for r in rows:
        print(f"#{r[0]} {r[1]} | Sold: {r[2]} units | Revenue: Rs.{r[3]}")
    print()


def payment_method_summary(conn):
    query = """
        SELECT payment_method,
               COUNT(*) AS total_tx,
               COUNT(CASE WHEN payment_status = 'Paid' THEN 1 END) AS paid_tx,
               ROUND(COUNT(CASE WHEN payment_status = 'Paid' THEN 1 END) * 100.0 / COUNT(*), 2) AS success_pct,
               COALESCE(SUM(CASE WHEN payment_status = 'Paid' THEN amount END), 0) AS revenue
        FROM payment
        GROUP BY payment_method
        ORDER BY revenue DESC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 5. Payment Method Performance ---")
    for r in rows:
        print(f"{r[0]} | Paid: {r[2]}/{r[1]} ({r[3]}%) | Collected: Rs.{r[4]}")
    print()


def order_status_summary(conn):
    query = """
        SELECT o.order_status,
               COUNT(DISTINCT o.order_id) AS total_orders,
               COALESCE(SUM(oi.subtotal), 0) AS gross_value
        FROM orders o
        LEFT JOIN order_items oi ON o.order_id = oi.order_id
        GROUP BY o.order_status
        ORDER BY total_orders DESC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 6. Order Status Breakdown ---")
    for r in rows:
        print(f"{r[0]} | Orders: {r[1]} | Gross Value: Rs.{r[2]}")
    print()


def repeat_customers(conn):
    query = """
        SELECT c.customer_id, c.name, c.email, COUNT(o.order_id) AS order_count
        FROM customers c
        JOIN orders o ON c.customer_id = o.customer_id
        GROUP BY c.customer_id, c.name, c.email
        HAVING COUNT(o.order_id) > 1
        ORDER BY order_count DESC, c.name ASC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 7. Repeat Customers ---")
    for r in rows:
        print(f"ID {r[0]} | {r[1]} ({r[2]}) | Orders: {r[3]}")
    print()


def above_avg_products(conn):
    query = """
        SELECT product_id, name, rating, price
        FROM products
        WHERE price > (SELECT AVG(price) FROM products)
        ORDER BY price DESC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 8. Products Priced Above Average ---")
    for r in rows:
        print(f"#{r[0]} {r[1]} | Rating: {r[2]} | Price: Rs.{r[3]}")
    print()


def customer_loyalty_tiers(conn):
    query = """
        WITH customer_totals AS (
            SELECT c.customer_id, c.name, COALESCE(SUM(p.amount), 0) AS total_paid
            FROM customers c
            LEFT JOIN orders o ON c.customer_id = o.customer_id
            LEFT JOIN payment p ON o.order_id = p.order_id AND p.payment_status = 'Paid'
            GROUP BY c.customer_id, c.name
        )
        SELECT customer_id, name, total_paid,
               CASE
                   WHEN total_paid >= 50000 THEN 'Platinum'
                   WHEN total_paid >= 20000 THEN 'Gold'
                   WHEN total_paid > 0 THEN 'Silver'
                   ELSE 'Inactive'
               END AS tier
        FROM customer_totals
        ORDER BY total_paid DESC, customer_id ASC;
    """
    with conn.cursor() as cur:
        cur.execute(query)
        rows = cur.fetchall()

    print("--- 9. Customer Loyalty Tiers ---")
    for r in rows:
        print(f"ID {r[0]} | {r[1]} | Paid: Rs.{r[2]} | Tier: {r[3]}")
    print()


if __name__ == "__main__":
    with psycopg.connect(**DB_CONFIG) as conn:
        setup_database(conn)
        order_payment_details(conn)
        customer_spending(conn)
        high_value_customers(conn)
        bestselling_products(conn)
        payment_method_summary(conn)
        order_status_summary(conn)
        repeat_customers(conn)
        above_avg_products(conn)
        customer_loyalty_tiers(conn)
