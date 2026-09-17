# MySQL Database Seeding Suite

A complete, production-grade MySQL database seeding suite that creates a realistic **E-Commerce & Retail Management** database with **10 relational tables** and **1,405 records** (~1,000+ records) adhering to strict foreign key integrity and constraints.

---

## Table of Contents
- [Overview](#overview)
- [Database Schema (10 Tables)](#database-schema-10-tables)
- [Quick Start: Choose How to Run](#quick-start-choose-how-to-run)
  - [Method 1: One-Click Direct SQL Importers (Zero Dependencies)](#method-1-one-click-direct-sql-importers-zero-dependencies)
  - [Method 2: Multi-Environment Runner Scripts (Python + Fallback)](#method-2-multi-environment-runner-scripts-python--fallback)
  - [Method 3: Manual SQL Import (Workbench / CLI / phpMyAdmin)](#method-3-manual-sql-import-workbench--cli--phpmyadmin)
  - [Method 4: Python Seeder Script](#method-4-python-seeder-script)
- [MySQL CLI Helper Shortcuts](#mysql-cli-helper-shortcuts)
- [Configuration (.env)](#configuration-env)
- [CLI Options](#cli-options)
- [Live Database Verification](#live-database-verification)
- [Troubleshooting](#troubleshooting)

---

## Overview

- **Database Name**: `ecommerce_seed_db` (configurable)
- **Engine**: InnoDB
- **Character Set**: `utf8mb4` | **Collation**: `utf8mb4_unicode_ci`
- **Total Tables**: 10
- **Total Seed Records**: 1,405 rows

---

## Database Schema (10 Tables)

```
 departments (10)
      │
      ▼
  categories (30) ──┐
                    ▼
  suppliers (25) ───► products (150) ◄──────┐
                         ▲                  │
                         │                  │
  customers (150)        │                  │
      │                  │                  │
      ├──────────────────┼────────────► product_reviews (150)
      ▼                  │
  customer_addresses (180)                  │
      │                  │                  │
      ▼                  │                  │
   orders (180) ─────────┼──────────────────┘
      │                  │
      ├──────────────────► order_items (350)
      ▼
   payments (180)
```

### Table Breakdown

| # | Table Name | Purpose | Record Count |
|---|---|---|---|
| 1 | `departments` | Top-level store departments (Electronics, Apparel, etc.) | **10** |
| 2 | `categories` | Sub-categories linked to departments | **30** |
| 3 | `suppliers` | Global hardware, tech, and retail vendors | **25** |
| 4 | `products` | Catalog items with SKU, price, cost, stock, and status | **150** |
| 5 | `customers` | Customers with name, email, phone, gender, and birth date | **150** |
| 6 | `customer_addresses` | Shipping and billing addresses linked to customers | **180** |
| 7 | `orders` | Customer orders with status, total, tax, and shipping | **180** |
| 8 | `order_items` | Individual line items linking orders to products | **350** |
| 9 | `payments` | Transactions linked to orders with payment methods | **180** |
| 10 | `product_reviews` | Customer ratings (1-5 stars), titles, and comments | **150** |
| **TOTAL** | | | **1,405** |

---

## Quick Start: Choose How to Run

You can populate your MySQL database using whichever method best fits your environment:

### Method 1: One-Click Direct SQL Importers (Zero Dependencies)

The fastest and simplest way to import the database. Requires no Python packages and pipes [`seed_data.sql`](seed_data.sql) directly into MySQL:

- **Windows**:
  Double-click or run:
  ```cmd
  import_sql.bat
  ```
  *(Enter your MySQL root password when prompted)*

- **Linux / macOS**:
  ```bash
  chmod +x import_sql.sh
  ./import_sql.sh
  ```

---

### Method 2: Multi-Environment Runner Scripts (Python + Fallback)

These scripts auto-detect Python, run [`seed.py`](seed.py) if available, or automatically fall back to the MySQL CLI:

- **Windows (Command Prompt / Double-click)**:
  ```cmd
  run_seed.bat
  ```
- **Windows (PowerShell)**:
  ```powershell
  .\run_seed.ps1
  ```
  *(With custom credentials)*:
  ```powershell
  .\run_seed.ps1 -User root -Password "your_pass"
  ```
- **Linux / macOS (Bash)**:
  ```bash
  chmod +x run_seed.sh
  ./run_seed.sh
  ```

---

### Method 3: Manual SQL Import (Workbench / CLI / phpMyAdmin)

If you prefer to import manually using standard database tooling:

#### Via MySQL Command Line:
```bash
mysql -u root -p < seed_data.sql
```
*(If your MySQL server runs on a custom host or port)*:
```bash
mysql -h 127.0.0.1 -P 3306 -u root -p < seed_data.sql
```

#### Via MySQL Workbench / DBeaver / HeidiSQL:
1. Open MySQL Workbench and connect to your server.
2. Go to **File** > **Open SQL Script...** and select [`seed_data.sql`](seed_data.sql).
3. Click the **Execute** button (lightning bolt icon).

#### Via phpMyAdmin:
1. Open phpMyAdmin in your browser.
2. Click on the **Import** tab.
3. Choose file [`seed_data.sql`](seed_data.sql) and click **Go**.

---

### Method 4: Python Seeder Script

The Python script [`seed.py`](seed.py) provides advanced CLI capabilities:

#### 1. Direct Seeding into MySQL
Edit [`.env`](.env) with your MySQL credentials, or pass CLI flags:
```bash
python seed.py
```
Or with CLI arguments:
```bash
python seed.py --host 127.0.0.1 --port 3306 --user root --password your_password --database ecommerce_seed_db
```

#### 2. Regenerate Standalone SQL File Only
```bash
python seed.py --sql-only
```

#### 3. Verify Live MySQL Database Row Counts
```bash
python seed.py --verify-only
```

---

## MySQL CLI Helper Shortcuts

Convenience wrapper scripts are provided so you can run the MySQL CLI without having MySQL configured in your global system `PATH`:

- **Windows**:
  ```cmd
  mysql8 -u root -p
  ```
- **Linux / macOS**:
  ```bash
  chmod +x mysql8.sh
  ./mysql8.sh -u root -p
  ```

---

## Configuration (.env)

Connection parameters can be set in [`.env`](.env) (copied from [`.env.example`](.env.example)):

```ini
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=ecommerce_seed_db
```

---

## CLI Options

```text
usage: seed.py [-h] [--host HOST] [--port PORT] [--user USER]
               [--password PASSWORD] [--database DATABASE] [--schema SCHEMA]
               [--output-sql OUTPUT_SQL] [--sql-only] [--verify-only]

Options:
  -h, --help            Show this help message and exit
  --host, -H            MySQL server host (default: 127.0.0.1 or DB_HOST)
  --port, -P            MySQL server port (default: 3306 or DB_PORT)
  --user, -u            MySQL username (default: root or DB_USER)
  --password, -p        MySQL password (default: empty or DB_PASSWORD)
  --database, -d        Target database name (default: ecommerce_seed_db)
  --schema              DDL schema file path (default: schema.sql)
  --output-sql, -o      Output SQL dump file path (default: seed_data.sql)
  --sql-only            Export SQL file only; do not connect to database
  --verify-only         Connect and print live row counts from MySQL
```

---

## Live Database Verification

Once seeded, you can verify live database counts directly using `seed.py`:

```bash
python seed.py --verify-only
```

Or query MySQL directly:

```sql
USE ecommerce_seed_db;
SELECT table_name, table_rows 
FROM information_schema.tables 
WHERE table_schema = 'ecommerce_seed_db';
```

---

## Troubleshooting

1. **Access denied for user 'root'@'localhost'**:
   - Check your password in [`.env`](.env) or pass `--password "your_password"`.
2. **Missing `pymysql` when running direct Python insert**:
   - Install required client drivers: `pip install pymysql cryptography`
   - Or simply use **Method 1** ([`import_sql.bat`](import_sql.bat) / [`import_sql.sh`](import_sql.sh)), which requires zero Python dependencies.
3. **Foreign key constraint failure**:
   - [`seed_data.sql`](seed_data.sql) and [`seed.py`](seed.py) wrap inserts between `SET FOREIGN_KEY_CHECKS = 0;` and `SET FOREIGN_KEY_CHECKS = 1;` within transactions to ensure seamless execution.
