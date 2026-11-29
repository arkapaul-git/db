"""
GrandPlaza Resort, Omni-Mall & Entertainment Hub — DPIA Ground-Truth Answer Key Router
"""

from fastapi import APIRouter
from ..core.database import query_all

router = APIRouter(prefix="/api/ground-truth", tags=["DPIA Ground Truth Benchmark"])

@router.get("")
def get_ground_truth_catalog():
    """Returns the gold-standard DPIA benchmark catalog from MySQL table privacy_audit_ground_truth."""
    try:
        rows = query_all("SELECT * FROM privacy_audit_ground_truth ORDER BY id ASC")
        return {
            "count": len(rows),
            "table": "privacy_audit_ground_truth",
            "items": rows
        }
    except Exception:
        # Fallback to catalog if table exists
        rows = query_all("SELECT * FROM dpia_ground_truth_catalog ORDER BY id ASC")
        return {
            "count": len(rows),
            "table": "dpia_ground_truth_catalog",
            "items": rows
        }
