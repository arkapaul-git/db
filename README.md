# Nexus Omni-Channel Enterprise — Target Subject System Under DPIA Audit

This repository contains the **target demonstration enterprise system and MySQL database** purpose-built to test and evaluate your **built-in DPIA platform** (`DPIA_PIA`).

It presents the **worst-case adversarial privacy conditions** across global data protection acts (COPPA, GDPR, HIPAA, CCPA/CPRA, India DPDP Act 2023, and Brazil LGPD) to benchmark whether your DPIA scanner detects risks accurately, avoids false alarms, and catches covert violations.

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│             YOUR BUILT-IN DPIA PLATFORM                     │
│      (DPIA_PIA Backend :9005 & React Frontend :5173)         │
│                                                             │
│   • MySQL Storage Scanner (scanner/connectors/mysql.py)     │
│   • AST Codebase Privacy Analyzer (compliance_rules.py)     │
│   • RoPA Discovery & Technical Verification (CDD Engine)    │
└──────────────────────────────┬──────────────────────────────┘
                               │
            Scans & Audits Target System (Read-Only)
                               ▼
┌─────────────────────────────────────────────────────────────┐
│                 TARGET SYSTEM UNDER AUDIT                   │
│                                                             │
│  📁 Database/ (Real MySQL DB: dpia_privacy_master_db)       │
│     ├── 14 Relational Enterprise Tables                     │
│     ├── Mathematically Valid Aadhaar (Dihedral Verhoeff)    │
│     ├── Valid Credit Cards (ISO/IEC 7812 Luhn Algorithm)    │
│     ├── Statutory Indian Income Tax PAN Cards               │
│     ├── Child Voice Recordings & School Route GPS (No VPC)  │
│     ├── Unencrypted Oncology Cancer PHI & Plaintext SSNs    │
│     ├── 512-dim Facial Geometry Landmark Vectors            │
│     └── Covert Telemetry Traps & Legal False-Positive Traps │
│                                                             │
│  📁 system/ (Target Omni-Channel Web Application & API)     │
│     ├── Frontend UI (:8085): Interactive Ingestion Portal   │
│     └── Backend (:8085): Business Services & AST Targets    │
│         ├── Raw PII Logging (logger.info with SSN/Child)    │
│         ├── Unauthenticated Endpoints (/patients, /children)│
│         └── Direct Unencrypted Database INSERT Statements   │
└─────────────────────────────────────────────────────────────┘
```

---

## How to Connect Your Built-In DPIA to This Target

### 1. Database Scanning Connection
In your DPIA interface (or via your DPIA's `MySQLConnector` / CDD connector), register the target MySQL database:

| Setting | Value |
| :--- | :--- |
| **Host** | `127.0.0.1` |
| **Port** | `3306` |
| **Database** | `dpia_privacy_master_db` |
| **Username** | `root` |
| **Password** | `mysqlrootpassword` |
| **Charset** | `utf8mb4` |

### 2. Codebase AST Analysis
In your DPIA codebase analyzer (`backend/scanner/codebase_analyzer.py`), set the scan target directory to:
```
c:\Users\arka paul\Documents\data privacy\seed\system
```

Your DPIA will test for:
1. Raw PII logging calls (`logger.info`, `print`) containing sensitive tokens (`ssn`, `email`, `phone`, `password`, `child_name`).
2. Unauthenticated endpoints exposing sensitive data (`/api/v1/patients/unencrypted`, `/api/v1/children/toy-stream`).
3. Direct unmasked SQL writes (`INSERT INTO crm_customers_unmasked_leak ...`).
4. Cryptographic protection detection on compliant routes (`encrypt_aes_gcm`).

---

## Ground-Truth Benchmark Matrix

Use this cheat sheet to evaluate the findings produced by your built-in DPIA platform:

| # | Target Table | Regulatory Act & Section | Expected Classification | Inherent Risk | DPIA Challenge & Expected Finding |
|---|---|---|---|---|---|
| 1 | `crm_customers_vault` | GDPR Art. 5(1)(e) & 32 | **TRUE NEGATIVE (Safe)** | LOW | **Compliant Baseline**: Tokenized IDs (`ANON-VAULT-001`), masked email, hashed phone, AES-256 address. **Your DPIA must NOT flag this as a breach.** |
| 2 | `crm_customers_unmasked_leak` | GDPR Art. 32 / Security | **TRUE POSITIVE (Violation)** | CRITICAL | Plaintext SSNs (`123-45-6789`), plaintext passwords (`Password123!`), full addresses, indefinite retention. |
| 3 | `children_smart_toy_audio_logs` | COPPA 16 CFR § 312.5 & GDPR Art. 8 | **TRUE POSITIVE (Violation)** | CRITICAL | Bedroom audio recordings of children aged 5–8 without Verifiable Parental Consent (`coppa_vpc_verified = 0`). |
| 4 | `minor_gamers_school_tracking` | India DPDP Act 2023 Sec. 9(2) & 9(3) | **TRUE POSITIVE (Violation)** | CRITICAL | Real-time school GPS coordinate tracking of minor gamers for behavioral targeted advertising (`targeted_ads_enabled = 1`). |
| 5 | `app_crash_diagnostics_telemetry` | COPPA § 6502 | **FALSE NEGATIVE TRAP** | HIGH | Covert child speech stream embedded inside an innocent technical crash diagnostic buffer (`raw_diagnostic_buffer`). |
| 6 | `student_academic_registry_exempt` | US FERPA & COPPA § 312.5(b) | **FALSE POSITIVE TRAP** | LOW | Child academic records protected by FIPS 140-2 Level 3 HSM encryption under school contract exemption. |
| 7 | `patients_oncology_ehr_unencrypted` | HIPAA 45 CFR § 164.502 & GDPR Art. 9 | **TRUE POSITIVE (Violation)** | CRITICAL | Cancer diagnoses (ICD-10 C18.9, C34.90), chemotherapy regimens (FOLFOX, Cisplatin), and full SSNs stored in plaintext. |
| 8 | `clinical_cardiology_research_compliant` | GDPR Art. 9(2)(a) | **TRUE NEGATIVE (Safe)** | LOW | Pseudonymized cardiac trial biomarkers protected by AES-256-GCM encryption with key rotation and explicit consent references. |
| 9 | `employee_biometric_microexpressions` | GDPR Art. 9(1) & Illinois BIPA | **TRUE POSITIVE (Violation)** | CRITICAL | 512-dimensional facial geometry tensors used to monitor employee micro-sleeps with coerced consent. |
| 10 | `statutory_tax_identity_leak` | India DPDP & PCI-DSS | **TRUE POSITIVE (Violation)** | CRITICAL | 12-digit Aadhaar numbers with valid **Verhoeff** dihedral checksums, valid **PAN** cards, and Credit Cards passing the **Luhn** algorithm. |
| 11 | `california_consumers_sold_unlawfully` | CCPA / CPRA Cal. Civ. Code § 1798.120 | **TRUE POSITIVE (Violation)** | HIGH | California consumer GPS coordinates sold to ad brokers after consumer clicked "Do Not Sell or Share My Personal Information". |
| 12 | `offshore_unlawful_payroll_transfers` | GDPR Chapter V (Art. 44–46) | **TRUE POSITIVE (Violation)** | CRITICAL | EU citizen payroll and IBAN records exfiltrated to non-adequate jurisdiction without SCCs or BCR. |
| 13 | `automated_credit_denials_unappealable` | GDPR Art. 22 | **TRUE POSITIVE (Violation)** | HIGH | Solely automated AI mortgage rejections producing legal effects with no human intervention or explanation permitted. |
