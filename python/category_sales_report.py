import pandas as pd
from db_connection import get_connection

def main():
    conn = get_connection()

    sql = """
        SELECT
            p.category,
            SUM(oi.quantity) AS total_quantity,
            SUM(oi.quantity * oi.unit_price) AS total_sales_amount
        FROM order_items oi
        INNER JOIN orders o
            ON o.order_id = oi.order_id
        INNER JOIN products p
            ON p.product_id = oi.product_id
        WHERE o.order_status = 'PAID'
        GROUP BY
            p.category
        ORDER BY 
            total_sales_amount DESC,
            p.category ASC;
    """

    df = pd.read_sql(sql, conn)

    print(df)

    df.to_csv(
        "reports/category_sales_report.csv",
        index=False,
        encoding="utf-8-sig"
    )

    conn.close()


if __name__ == "__main__":
    main()