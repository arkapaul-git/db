#!/usr/bin/env python3
"""
GrandPlaza Resort, Theme Parks & Omni-Mall Platform — Server Launcher
Starts the FastAPI application server on http://127.0.0.1:8085
"""

import os
import sys
import uvicorn

# Ensure the root of seed is in sys.path
SEED_ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if SEED_ROOT not in sys.path:
    sys.path.insert(0, SEED_ROOT)

def main():
    port = int(os.getenv("SYSTEM_PORT", "8085"))
    print("==================================================================", flush=True)
    print("   GRANDPLAZA RESORTS, THEME PARKS & OMNI-MALL ENTERPRISE PORTAL  ", flush=True)
    print("==================================================================", flush=True)
    print(f"[*] Starting GrandPlaza portal on http://127.0.0.1:{port}", flush=True)
    print(f"[*] Customer Web Application: http://127.0.0.1:{port}/", flush=True)
    print(f"[*] Public OpenAPI Docs: http://127.0.0.1:{port}/docs", flush=True)
    print("==================================================================", flush=True)

    uvicorn.run("system.backend.main:app", host="127.0.0.1", port=port, reload=False)

if __name__ == "__main__":
    main()
