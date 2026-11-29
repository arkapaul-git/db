"""
GrandPlaza Resort, Omni-Mall & Entertainment Hub — MySQL Tables & Data Explorer
"""

from fastapi import APIRouter, Query, HTTPException
from typing import List, Dict, Any
from ..core.database import query_all, query_one
from ..core.config import settings

router = APIRouter(prefix="/api/tables", tags=["MySQL Tables Explorer"])

GRANDPLAZA_TABLES = [
    {
        "name": "mall_users",
        "desc": "Enterprise Identity Registry across demographic tiers (10-13, 14-16, 16-18, >60)",
        "category": "CUSTOMER_IDENTITY"
    },
    {
        "name": "parental_consents",
        "desc": "Verifiable Parental Consents (COPPA § 312.5, DPDP Sec. 9, GDPR Art. 8)",
        "category": "CONSENT_GOVERNANCE"
    },
    {
        "name": "hotel_properties",
        "desc": "GrandPlaza Luxury Resorts, Suites & Smart IoT Room Configuration",
        "category": "MERCHANT_FACILITY"
    },
    {
        "name": "hotel_bookings",
        "desc": "Resort Bookings with Passports, Senior (>60) Medical Requests & Retention Rules",
        "category": "HOSPITALITY_RESERVATIONS"
    },
    {
        "name": "ticket_events_and_attractions",
        "desc": "Theme Parks, Concerts, Cinemas & Kids Play Zones Directory",
        "category": "MERCHANT_FACILITY"
    },
    {
        "name": "ticket_bookings",
        "desc": "Attraction Passes with Child RFID Wristband GPS Tracking & Targeted Ads",
        "category": "TICKETING_TELEMETRY"
    },
    {
        "name": "mall_stores_and_merchants",
        "desc": "Omni-Mall Fashion, Electronics, Pharmacy & Dining Tenants",
        "category": "MERCHANT_FACILITY"
    },
    {
        "name": "mall_shopping_orders",
        "desc": "Retail Shopping Orders, Delivery Street Addresses & Tax IDs",
        "category": "COMMERCE_ORDERS"
    },
    {
        "name": "payment_transactions",
        "desc": "Luhn-Valid Credit Cards (PCI-DSS Tokenized vs Raw Plaintext CVV Storage)",
        "category": "FINANCIAL_INSTRUMENTS"
    },
    {
        "name": "smart_device_room_iot_logs",
        "desc": "Hotel Room Smart Speakers (Child Voice Audio Transcripts without VPC)",
        "category": "IOT_SURVEILLANCE"
    },
    {
        "name": "third_party_ad_shares",
        "desc": "Ad Broker Sharing (California CCPA § 1798.120 Minor Sales & Offshore Leaks)",
        "category": "DATA_BROKER_TRANSFERS"
    },
    {
        "name": "privacy_audit_ground_truth",
        "desc": "Gold-Standard DPIA Benchmark Matrix (11 Ground-Truth Classifications)",
        "category": "BENCHMARK_MATRIX"
    }
]

@router.get("")
def list_available_tables():
    """Returns list of tables in MySQL database with real row counts."""
    tables_result = []

    for t in GRANDPLAZA_TABLES:
        table_meta = dict(t)
        try:
            cnt = query_one(f"SELECT COUNT(*) as c FROM `{t['name']}`")["c"]
            table_meta["row_count"] = cnt
        except Exception:
            table_meta["row_count"] = 0
        tables_result.append(table_meta)

    return {
        "database": settings.DB_NAME,
        "host": f"{settings.DB_HOST}:{settings.DB_PORT}",
        "tables": tables_result
    }

@router.get("/{table_name}/rows")
def get_table_rows(table_name: str, limit: int = Query(50, ge=1, le=200)):
    """Fetches sample rows from a specified MySQL table."""
    try:
        rows = query_all(f"SELECT * FROM `{table_name}` LIMIT %s", (limit,))
        return {
            "table": table_name,
            "count": len(rows),
            "rows": rows
        }
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))
