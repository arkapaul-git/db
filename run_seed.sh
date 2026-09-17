#!/usr/bin/env bash
# ==========================================================
# MySQL Database Seeding Suite Runner (Linux / macOS)
# ==========================================================

echo "=========================================================="
echo "          MySQL Database Seeding Suite (Bash)             "
echo "=========================================================="

if command -v python3 &>/dev/null; then
    echo "[INFO] Running seed.py with python3..."
    python3 seed.py "$@"
elif command -v python &>/dev/null; then
    echo "[INFO] Running seed.py with python..."
    python seed.py "$@"
elif command -v mysql &>/dev/null; then
    echo "[WARN] Python not found. Falling back to mysql client..."
    echo "[INFO] Importing seed_data.sql into MySQL..."
    mysql -u root -p < seed_data.sql
else
    echo "[ERROR] Neither Python nor mysql client found in PATH."
    echo "[INFO] Please install Python or import 'seed_data.sql' via MySQL Workbench / phpMyAdmin."
    exit 1
fi
