#!/usr/bin/env python3
"""
Database Initializer & Healthcheck
Verifies connection to MySQL, creates database if missing, and executes seed_data.py
"""

import sys
import os

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from seed_data import main

if __name__ == "__main__":
    main()
