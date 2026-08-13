import pandas as pd
from db_connection import get_connection

def main():
    conn = get_connection()

    sql = """
        SELECT 
            c.customer_id,
            c.customer_name,
            COUNT(DISTINCT o.order_id) AS order_count,
            SUM(oi.quantity * oi.unit_price) AS customer_total_amount
        FROM order_items oi
        INNER JOIN orders o
            ON o.order_id = oi.order_id
        INNER JOIN customers c
            ON c.customer_id = o.customer_id
        WHERE o.order_status = 'PAID'
        GROUP BY
            c.customer_id,
            c.customer_name
        ORDER BY
            customer_total_amount DESC,
            c.customer_id ASC;
    """

    df = pd.read_sql(sql, conn)

    print(df)

    df.to_csv(
        "reports/customer_sales_report.csv",
        index=False,
        encoding="utf-8-sig"
    )

    conn.close()


if __name__ == "__main__":
    main()

if __name__ == "__main__":
    main()