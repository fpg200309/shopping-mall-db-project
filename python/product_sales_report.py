import pandas as pd
from db_connection import get_connection
def main():
    conn = get_connection()

    sql = """
        SELECT 
            p.product_id,
            p.product_name,
            p.category,
            SUM(oi.quantity) AS total_quantity,
            SUM(oi.quantity * oi.unit_price) AS total_sales_amount
        FROM order_items oi
        INNER JOIN products p
            ON oi.product_id = p.product_id
        INNER JOIN orders o
            ON oi.order_id = o.order_id
        WHERE o.order_status = 'PAID'
        GROUP BY
            p.product_id,
            p.product_name,
            p.category
        ORDER BY
            total_sales_amount DESC,
            p.product_id ASC;
    """

    df = pd.read_sql(sql, conn)

    print(df)

    df.to_csv(
        "reports/product_sales_report.csv",
        index=False,
        encoding="utf-8-sig"
    )

    conn.close()


if __name__ == "__main__":
    main()