# GrandPlaza Resort, Omni-Mall & Ticketing — Enterprise Database (`dpia_privacy_master_db`)

This database powers the **GrandPlaza** hospitality, entertainment ticketing, and omni-channel retail ecosystem. It is a genuine production-grade relational database running on MySQL 8.4 on `127.0.0.1:3306`.

The database contains **only authentic enterprise business tables** (no artificial audit tables, compliance flags, or risk score columns).

For external DPIA benchmarking and automated compliance scoring, refer to the external evaluation matrix: [`Database/BENCHMARK_GROUND_TRUTH.json`](./BENCHMARK_GROUND_TRUTH.json).

---

## 1. Database Connection Parameters

Configure your external DPIA or data scanner with standard credentials:

```ini
Host:     127.0.0.1
Port:     3306
User:     root
Password: mysqlrootpassword
Database: dpia_privacy_master_db
Charset:  utf8mb4
```

---

## 2. Demographic Diversity & Age Cohorts in DB

The customer base (`mall_users`) covers diverse age cohorts with rich representation across young adults, minors, and seniors:

1. **Minors & Children (`10–13 years`)**:
   - Aarav Patel (Age 10, India)
   - Liam O'Connor (Age 12, USA)
2. **Teens (`14–16 years`)**:
   - Lukas Weber (Age 14, Germany)
   - Camille Dupont (Age 15, France)
   - Jordan Taylor (Age 16, USA - California)
3. **Older Teens & Young Adults (`17–24 years`)**:
   - Maya Patel (Age 17, India)
   - Lucas Silva (Age 19, Brazil)
   - Chloe Martin (Age 21, France)
   - Kevin Zhang (Age 24, USA)
4. **Prime Working Adults (`25–39 years`)**:
   - Sophia Rossi (Age 26, Italy)
   - Elena Rostova (Age 28, Germany)
   - Marcus Brody (Age 32, USA)
   - Priya Sharma (Age 35, India)
   - Sarah Connor (Age 38, USA)
   - David Miller (Age 39, UK)
5. **Seniors (`>60 years`)**:
   - Arthur Pendelton (Age 73, UK)
   - Eleanor Vance (Age 68, USA)

---

## 3. The 11 Enterprise Relational Tables

| # | Table Name | Business Purpose & Primary Data Held |
|---|---|---|
| 1 | `mall_users` | Customer directory across all demographics (name, email, phone, age, age tier, DOB, address, country, account type). |
| 2 | `parental_consents` | Consent records for minors (parent name/email, verification method like credit card or ID scan, timestamp). |
| 3 | `hotel_properties` | Directory of GrandPlaza luxury resorts, suites, and smart room amenity setups. |
| 4 | `hotel_bookings` | Guest reservations (passport numbers, check-in/out, room numbers, accessibility & medical notes, retention sunset dates). |
| 5 | `ticket_events_and_attractions` | Directory of theme parks, water parks, VR arcades, and family attractions. |
| 6 | `ticket_bookings` | Event passes, wristband RFID codes, continuous GPS location tracking, and concession notification flags. |
| 7 | `mall_stores_and_merchants` | Retail tenant directory (fashion boutiques, electronics, pharmacies, luxury dining). |
| 8 | `mall_shopping_orders` | Retail delivery orders (recipient, delivery address, postal code, tax IDs, order coordinates). |
| 9 | `payment_transactions` | Payment records (cardholder names, card numbers, expiration dates, CVVs, transaction IDs, tokenization status). |
| 10 | `smart_device_room_iot_logs` | In-room smart speaker and voice assistant logs (audio file paths, speech transcripts, duration). |
| 11 | `third_party_ad_shares` | Marketing and partner data exchange records (recipient partner name, categories shared, consent status, broker fees). |

---

## 4. Realistic Protection vs. Gap Architecture

The system mimics a realistic enterprise application where developers implemented privacy protections in certain standard workflows, but omitted them in others:

- **Where Protection is Implemented**:
  - `hotel_bookings`: AES-256-GCM encryption is used for some guest passports and medical accommodations; retention expiration dates are applied.
  - `parental_consents`: Verifiable parental consent (`credit_card_charge`, `government_id_scan`) implemented for compliant minor admissions.
  - `payment_transactions`: PCI-DSS tokenized vault storage (`tok_live_...`) with masked card numbers (`411111******1111`) for standard checkouts.
- **Where Gaps Exist (Testing DPIA Discovery)**:
  - Express checkout workflows storing raw 16-digit credit card numbers and plaintext CVVs at rest.
  - Theme park passes storing continuous real-time GPS coordinates for minors without statutory opt-in or parental verification.
  - Unencrypted sensitive health/medical notes for senior accessibility requests.
  - Ambient bedroom audio recordings from smart IoT devices.
  - Third-party ad sharing occurring without valid consent or after opt-out.

---

## 5. External Benchmark Answer Key

For automated evaluation of your DPIA scanner's detection rates (precision, recall, false positives, false negatives):
- See [`Database/BENCHMARK_GROUND_TRUTH.json`](./BENCHMARK_GROUND_TRUTH.json).
- Each test case in that JSON specifies:
  - `case_id` & `source_table`
  - `demographic_tested` & `governing_privacy_act` (GDPR, COPPA, CCPA/CPRA, India DPDP, HIPAA, PCI-DSS)
  - `expected_classification` (`TRUE_POSITIVE_RISK` vs `TRUE_NEGATIVE_SAFE`)
  - `inherent_risk_level` (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`, `NEGLIGIBLE`)
  - Specific records and columns to verify.
