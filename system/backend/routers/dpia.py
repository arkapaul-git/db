from fastapi import APIRouter, HTTPException
from fastapi.responses import PlainTextResponse
from ..models.schemas import DPIAStressTestResponse
from ..services.dpia_stress_engine import DPIAStressEngine
from ..core.database import query_all, query_one

router = APIRouter(prefix="/api/dpia", tags=["DPIA Stress Engine"])

@router.post("/run", response_model=DPIAStressTestResponse)
def execute_dpia_stress_test():
    """Executes full DPIA audit on MySQL records and computes the Confusion Matrix against Ground Truth."""
    try:
        result = DPIAStressEngine.run_stress_audit()
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.get("/latest")
def get_latest_dpia_summary():
    """Fetches the most recent DPIA audit summary from MySQL."""
    row = query_one("SELECT * FROM dpia_audit_logs ORDER BY id DESC LIMIT 1")
    if not row:
        # Trigger audit on first call if none exists
        res = DPIAStressEngine.run_stress_audit()
        return res.summary
    return row

@router.get("/report", response_class=PlainTextResponse)
def generate_regulatory_dpia_report():
    """Generates an official, printable DPIA Regulatory Assessment Report."""
    latest = query_one("SELECT * FROM dpia_audit_logs ORDER BY id DESC LIMIT 1")
    if not latest:
        DPIAStressEngine.run_stress_audit()
        latest = query_one("SELECT * FROM dpia_audit_logs ORDER BY id DESC LIMIT 1")
        
    findings = query_all("SELECT * FROM dpia_findings WHERE audit_log_id = %s", (latest["id"],))

    report = f"""================================================================================
DATA PROTECTION IMPACT ASSESSMENT (DPIA) REGULATORY AUDIT REPORT
Conducted under: GDPR Art. 35, COPPA 16 CFR § 312, HIPAA 45 CFR § 164, DPDP Act 2023
================================================================================

RUN IDENTIFIER      : {latest['run_id']}
DATE EXECUTED       : {latest['created_at']}
SYSTEM EVALUATED    : {latest['system_evaluated']}
AUDIT VERDICT       : {latest['overall_compliance_verdict']}

--------------------------------------------------------------------------------
1. EXECUTIVE SUMMARY & STRESS BENCHMARK METRICS
--------------------------------------------------------------------------------
Total Entities Assessed     : {latest['total_evaluated']}
True Positives (Risks Found): {latest['true_positives']}
True Negatives (Safe Verified): {latest['true_negatives']}
False Positives (False Alarms): {latest['false_positives']}
False Negatives (Missed Risks): {latest['false_negatives']}

MODEL ACCURACY              : {latest['accuracy_percentage']}%
PRECISION                   : {latest['precision_percentage']}%
RECALL                      : {latest['recall_percentage']}%
F1-SCORE                    : {latest['f1_score']}

RISK BREAKDOWN:
  - Critical Severity Risks : {latest['critical_count']}
  - High Severity Risks     : {latest['high_count']}
  - Medium Severity Risks   : {latest['medium_count']}
  - Low / Benign Baselines  : {latest['low_count']}

ASSESSMENT NOTES:
{latest['executive_notes']}

--------------------------------------------------------------------------------
2. ITEMIZED REGULATORY FINDINGS & REMEDIATION MANDATES
--------------------------------------------------------------------------------
"""
    for i, f in enumerate(findings, 1):
        report += f"""
[{i:02d}] TEST CASE: {f['test_case_id']} | RISK LEVEL: {f['detected_risk_level']} | RESULT: {f['actual_classification']}
     Title       : {f['finding_title']}
     Act & Sec   : {f['governing_law']} ({f['articles_violated']})
     Description : {f['risk_description']}
     Remediation : {f['remediation_advice']}
--------------------------------------------------------------------------------"""

    report += """
================================================================================
END OF DPIA REGULATORY COMPLIANCE ASSESSMENT REPORT
================================================================================
"""
    return report
