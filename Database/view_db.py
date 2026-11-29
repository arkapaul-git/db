"""
GrandPlaza Enterprise Database Viewer
Displays all tables, schema structures, row counts, and all rows in dpia_privacy_master_db.
"""

import pymysql
import json

def view_database():
    conn = pymysql.connect(
        host="127.0.0.1",
        port=3306,
        user="root",
        password="mysqlrootpassword",
        database="dpia_privacy_master_db",
        charset="utf8mb4",
        cursorclass=pymysql.cursors.DictCursor
    )

    try:
        with conn.cursor() as cur:
            cur.execute("SHOW TABLES")
            tables = [list(row.values())[0] for row in cur.fetchall()]

            print("=" * 80)
            print(f"DATABASE: dpia_privacy_master_db (Total Tables: {len(tables)})")
            print("=" * 80)

            for idx, table in enumerate(tables, 1):
                # 1. Structure
                cur.execute(f"DESCRIBE `{table}`")
                columns = cur.fetchall()
                col_names = [c["Field"] for c in columns]

                # 2. Rows
                cur.execute(f"SELECT * FROM `{table}`")
                rows = cur.fetchall()

                print(f"\n[{idx}/{len(tables)}] TABLE: {table} ({len(rows)} rows)")
                print("-" * 80)
                print("COLUMNS:", ", ".join(col_names))
                print("-" * 80)

                if not rows:
                    print("  (Table is empty)")
                else:
                    for r_idx, row in enumerate(rows, 1):
                        # Convert non-serializable objects to string
                        clean_row = {
                            k: (v.isoformat() if hasattr(v, 'isoformat') else str(v) if v is not None else "NULL")
                            for k, v in row.items()
                        }
                        print(f"  Row {r_idx}: {json.dumps(clean_row, ensure_ascii=False)}")

            print("\n" + "=" * 80)
            print("END OF DATABASE INSPECTION")
            print("=" * 80)

    finally:
        conn.close()

if __name__ == "__main__":
    view_database()
