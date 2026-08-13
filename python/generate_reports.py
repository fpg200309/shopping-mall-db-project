import pandas as pd
from db_connection import get_connection


def save_report(conn, sql, file_path, report_name):
    df = pd.read_sql(sql, conn)

    print(f"\n===== {report_name} =====")
    print(df)

    df.to_csv(
        file_path,
        index=False,
        encoding="utf-8-sig"
    )

    print(f"{file_path} 저장 완료")


def main():
    conn = get_connection()

    customer_sales_sql = """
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

    product_sales_sql = """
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

    category_sales_sql = """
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

    save_report(
        conn,
        customer_sales_sql,
        "reports/customer_sales_report.csv",
        "회원별 구매금액 리포트"
    )

    save_report(
        conn,
        product_sales_sql,
        "reports/product_sales_report.csv",
        "상품별 매출 리포트"
    )

    save_report(
        conn,
        category_sales_sql,
        "reports/category_sales_report.csv",
        "카테고리별 매출 리포트"
    )

    conn.close()


if __name__ == "__main__":
    main()