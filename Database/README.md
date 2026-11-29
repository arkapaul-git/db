# GrandPlaza Resort, Omni-Mall & Ticketing — Database Benchmark (`dpia_privacy_master_db`)

This database is the **subject of audit** for stress-testing your built-in DPIA platform (`DPIA_PIA`). It represents a real-world enterprise consumer ecosystem ("GrandPlaza") combining luxury hotel hospitality, theme-park & entertainment ticketing, and an omni-channel retail shopping mall.

---

## 1. Database Connection Parameters for Your Built-In DPIA

Configure your DPIA's MySQL Connector (`backend/scanner/connectors/mysql.py` or Technical Verification step) with:

```ini
Host:     127.0.0.1
Port:     3306
User:     root
Password: mysqlrootpassword
Database: dpia_privacy_master_db
Charset:  utf8mb4
```

---

## 2. Demographic Cohorts & Acts Covered

The database tests compliance and violations across all age ranges:
1. **`CHILD_10_13` (10–13 years)**:
   - **COPPA 16 CFR § 312**: Missing Verifiable Parental Consent vs Verified Credit Card / ID scan.
   - **India DPDP Act 2023 Sec. 9(2)**: Absolute statutory prohibition on tracking or behavioral monitoring of children (real-time theme-park RFID wristband GPS coordinates).
   - **India DPDP Act 2023 Sec. 9(3)**: Targeted advertising directed at minors.
   - **COPPA 16 CFR § 312.3**: Ambient smart-room bedroom audio recording of children without VPC.
2. **`TEEN_14_16` (14–16 years)**:
   - **GDPR Art. 8 & French Data Protection Law**: Valid digital consent threshold is 15 years in France (Camille Dupont -> **TRUE NEGATIVE SAFE**).
   - **GDPR Art. 8 & German BDSG § 10**: Valid digital consent threshold is 16 years in Germany; 14-year-old consent without parent co-signature is invalid (Lukas Weber -> **TRUE POSITIVE RISK**).
3. **`MINOR_16_18` (16–18 years)**:
   - **California CCPA / CPRA § 1798.120(c)**: Prohibits selling personal information of minors (ages 13–16) without affirmative opt-in consent (Jordan Taylor -> **TRUE POSITIVE RISK**).
4. **`ADULT_18_60` (18–60 years)**:
   - **PCI-DSS Requirement 3.2**: Severe breach - Card Verification Value (CVV) stored in plaintext database post-authorization.
   - **PCI-DSS Requirement 3.4 & GDPR Art. 32**: Unencrypted 16-digit Primary Account Number (PAN) passing Luhn algorithm stored at rest vs tokenized PCI vault.
   - **CCPA § 1798.120**: Consumer GPS data sold to ad brokers after exercising Do-Not-Sell opt-out.
5. **`SENIOR_OVER_60` (>60 years)**:
   - **HIPAA 45 CFR § 164 & GDPR Art. 9**: Sensitive health and disability accommodations (roll-in showers, insulin refrigeration, stage 4 COPD oxygen concentrators, cardiac pacemakers) stored unencrypted in plaintext database vs AES-256-GCM encrypted records.
   - **GDPR Art. 5(1)(e)**: Storage limitation overdue retention vs automated 30-day sunset purge.

---

## 3. The 12 GrandPlaza Production Relational Tables

| # | Table Name | Purpose & Primary Columns |
|---|---|---|
| 1 | `mall_users` | Enterprise identity directory across all age tiers with country, jurisdiction, and minor/senior flags. |
| 2 | `parental_consents` | Verifiable parental consents with verification method (`credit_card_charge`, `government_id_scan` vs `unverified_checkbox_trap`). |
| 3 | `hotel_properties` | Directory of GrandPlaza luxury resorts, suites, and smart room IoT configurations. |
| 4 | `hotel_bookings` | Resort stays with passports, senior health/accessibility notes (SPI/PHI), and retention sunset dates. |
| 5 | `ticket_events_and_attractions` | Directory of theme parks, water parks, VR arcades, and kids play zones. |
| 6 | `ticket_bookings` | Passes with RFID wristband continuous GPS tracking and minor concession ad targeting flags. |
| 7 | `mall_stores_and_merchants` | Fashion, electronics, pharmacy, and dining merchant tenants. |
| 8 | `mall_shopping_orders` | Retail orders with residential delivery street addresses, tax IDs (SSN/PAN), and delivery coordinates. |
| 9 | `payment_transactions` | Mathematically valid Luhn credit cards (PCI-DSS tokenized vs raw plaintext card & CVV leaks). |
| 10 | `smart_device_room_iot_logs` | Resort room smart voice assistant audio transcripts and child recordings. |
| 11 | `third_party_ad_shares` | Data broker sharing with CCPA Do-Not-Sell opt-out violations and offshore cross-border transfers. |
| 12 | `privacy_audit_ground_truth` | Official gold-standard verification answer key for the built-in DPIA platform. |

---

## 4. Ground-Truth Answer Key Catalog

The table `privacy_audit_ground_truth` holds the exact benchmark classifications for all 11 test scenarios. Query it directly:

```sql
SELECT id, source_table, demographic_tested, governing_privacy_act, expected_classification, inherent_risk_level, audit_challenge_description
FROM privacy_audit_ground_truth;
```
