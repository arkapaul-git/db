from fastapi import APIRouter, Query
from typing import Optional, List, Dict, Any
from ..core.database import query_all, query_one

router = APIRouter(prefix="/api/records", tags=["MySQL Records Explorer"])

@router.get("")
def list_records(
    mode: Optional[str] = Query(None, description="COMPLIANT_PRIVACY_MAINTAINED or VIOLATING_PRIVACY_BREACHED"),
    category: Optional[str] = Query(None, description="CHILD_PII, HEALTH_PHI, BIOMETRIC_DATA, etc."),
    is_child: Optional[int] = Query(None, description="1 for child under 13, 0 for adult"),
    limit: int = Query(100, ge=1, le=500)
):
    """Returns stored personal data records with subject, consent, and transfer details."""
    sql = """
        SELECT 
            r.id,
            r.attribute_name,
            r.data_category,
            r.raw_sample,
            r.stored_value,
            r.is_encrypted,
            r.encryption_algorithm,
            r.is_pseudonymized,
            r.is_minimized,
            r.retention_period_days,
            r.retention_expiry_date,
            r.is_retention_overdue,
            r.processing_mode,
            r.compliance_violations,
            r.ingested_at,
            s.subject_code,
            s.full_name AS subject_name,
            s.age,
            s.is_child_under_13,
            s.jurisdiction,
            s.residence_country,
            s.vulnerability_category,
            a.activity_code,
            a.activity_name,
            a.target_framework,
            c.consent_type,
            c.is_valid AS consent_valid,
            c.parental_verification_method,
            c.has_dark_pattern,
            t.recipient_name,
            t.destination_country AS transfer_destination,
            t.transfer_status,
            gt.test_case_id,
            gt.ground_truth_risk_level,
            gt.expected_classification
        FROM personal_data_records r
        JOIN data_subjects s ON r.subject_id = s.id
        JOIN processing_activities a ON r.activity_id = a.id
        LEFT JOIN consents c ON c.subject_id = s.id AND c.activity_id = a.id
        LEFT JOIN third_party_transfers t ON t.record_id = r.id
        LEFT JOIN dpia_ground_truth gt ON gt.target_entity_type = 'RECORD' AND gt.entity_id = r.id
        WHERE 1=1
    """
    params = []
    if mode:
        sql += " AND r.processing_mode = %s"
        params.append(mode)
    if category:
        sql += " AND r.data_category = %s"
        params.append(category)
    if is_child is not None:
        sql += " AND s.is_child_under_13 = %s"
        params.append(is_child)
        
    sql += " ORDER BY r.id DESC LIMIT %s"
    params.append(limit)
    
    records = query_all(sql, tuple(params))
    return {
        "count": len(records),
        "records": records
    }

@router.get("/summary")
def get_records_summary():
    """Returns high-level statistics of records in MySQL."""
    total = query_one("SELECT COUNT(*) as cnt FROM personal_data_records")["cnt"]
    compliant = query_one("SELECT COUNT(*) as cnt FROM personal_data_records WHERE processing_mode = 'COMPLIANT_PRIVACY_MAINTAINED'")["cnt"]
    violating = query_one("SELECT COUNT(*) as cnt FROM personal_data_records WHERE processing_mode = 'VIOLATING_PRIVACY_BREACHED'")["cnt"]
    child_records = query_one("""
        SELECT COUNT(*) as cnt FROM personal_data_records r
        JOIN data_subjects s ON r.subject_id = s.id
        WHERE s.is_child_under_13 = 1
    """)["cnt"]
    unencrypted = query_one("SELECT COUNT(*) as cnt FROM personal_data_records WHERE is_encrypted = 0")["cnt"]
    
    return {
        "total_records": total,
        "compliant_records": compliant,
        "violating_records": violating,
        "child_records": child_records,
        "unencrypted_records": unencrypted
    }
