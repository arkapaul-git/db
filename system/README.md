# GrandPlaza Resorts, Theme Parks & Omni-Mall Platform

A full-stack, enterprise-grade consumer application combining luxury hotel hospitality, theme-park & entertainment ticketing, and omni-channel retail shopping, backed by a live MySQL database (`dpia_privacy_master_db`).

---

## 1. System Overview

GrandPlaza operates as a unified consumer platform:
- **Resort Stays & Luxury Suites**: Hotel booking engine featuring accessible rooms, dietary management, and identity document handling.
- **Theme Parks & Attractions**: Event pass booking for water parks, VR holographic arcades, and IMAX cinemas with optional smart RFID wristband passes.
- **Omni-Mall Online Stores**: E-commerce shopping across fashion, electronics, and gourmet dining merchants with delivery and payment processing.
- **Customer Portal**: "My Reservations & Orders" dashboard where guests look up confirmed bookings, passes, and orders.

---

## 2. Real-World Engineering Practices & Data Handling

The system reflects realistic commercial development where different features were built with varying security and privacy standards:

### Data Protection & Cryptography Implemented
- **Identity Document Vault**: In the *GrandPlaza Member Secure Checkout*, guest passports are encrypted using authenticated `AES-256-GCM` key rotation (`AES256GCM:CIPHER_...`), and special assistance notes are protected.
- **Payment Tokenization**: In *Saved Secure Wallet Checkout*, credit cards are validated using the ISO/IEC 7812 Luhn algorithm and tokenized into PCI tokens (`TOK-PCI-xxxx-XXXX-XXXX-last4`). CVVs are discarded immediately post-authorization.
- **Email Masking**: Customer emails are masked in consumer views (`j***e@domain.com`).
- **Retention Scheduling**: Standard member bookings have a scheduled 30-day retention purge date.

### Security Oversights & Direct Storage
- **Express / Guest Checkouts**: Built for rapid conversion with minimal friction:
  - Hotel guest passports and special medical/accessibility requests (e.g. wheelchair accommodations, insulin refrigeration, COPD oxygen delivery) are stored in plaintext in `hotel_bookings`.
  - In *1-Click Guest Mall Checkout*, the raw 16-digit credit card number and the 3-digit CVV are stored directly in `payment_transactions` to allow easy re-billing.
- **Youth & Child Ticket Passes**:
  - In the *Quick Express Pass* flow, attendees under 18 can bypass verification using a simple unverified agreement checkbox (`unverified_checkbox_trap`) without verifiable parental consent.
  - Active RFID wristband continuous GPS coordinate tracking and targeted concession alerts can be enabled for any attendee.
- **Smart Room Voice Assistants**:
  - In-room IoT devices store ambient audio transcripts in `smart_device_room_iot_logs`.
- **Application Logging**:
  - The developer logged guest reservations, credit cards, and passports into application logs (`logger.info`, `logger.error`) for debugging.

---

## 3. Demographics in the Database (Ages 14–39 & Cohorts)

The database contains customers across all demographic age ranges, with **ages 14 to 39** prominently represented:

| Age | Demographic Group | Name & Country | Scenario / Workflow in System |
|:---:|---|---|---|
| **11** | `CHILD_10_13` | Emma Schmidt (Germany) | Waterpark Pass (Family Verified Parent Consent) & Smart Room Voice |
| **12** | `CHILD_10_13` | Aarav Sharma (India) | Waterpark Pass (Express Pass with RFID GPS tracking & ads) |
| **14** | `TEEN_14_16` | Lukas Weber (Germany) | Waterpark Pass (Quick Express Pass with unverified checkbox) |
| **15** | `TEEN_14_16` | Camille Dupont (France) | CyberVR Gaming Pass (French digital self-consent threshold) |
| **16** | `MINOR_16_18` | Jordan Taylor (USA) | Designer Sneakers (Express Checkout) & Partner Ad Sharing |
| **17** | `MINOR_16_18` | Maya Patel (UK) | Amphitheater Symphony Pass (Student Pass) |
| **19** | `ADULT_18_60` | Lucas Silva (USA) | CyberVR Gaming Arena Pass (College Student Pass) |
| **21** | `ADULT_18_60` | Chloe Martin (France) | Mayfair London Heritage Suite (Direct Member Booking) |
| **24** | `ADULT_18_60` | Kevin Zhang (USA) | HyperTech Electronics Order (Express Card & CVV stored) |
| **26** | `ADULT_18_60` | Sophia Rossi (Italy) | Luxury Cashmere Coat Order (Saved Tokenized Wallet) |
| **28** | `ADULT_18_60` | Elena Rostova (Germany) | Alpine Mountain Chalet Suite (AES-256 Encrypted Passport) |
| **32** | `ADULT_18_60` | Marcus Brody (USA) | Gourmet Delicatessen Order (Saved Tokenized Wallet) |
| **35** | `ADULT_18_60` | Priya Sharma (India) | Family Waterpark Passes (Verified Parental Consent) |
| **38** | `ADULT_18_60` | Sarah Connor (USA) | Penthouse Spa Suite & Partner Telemetry Dispatch |
| **39** | `ADULT_18_60` | David Miller (USA) | Deluxe Oceanview Room (Express Guest Checkout, Plaintext Passport) |
| **45** | `ADULT_18_60` | Michael Scott (USA) | Designer Italian Suit Order (Express Card & CVV stored) |
| **64** | `SENIOR_OVER_60` | Margaret Higgins (UK) | Plaza Pharmacy Order (Saved Tokenized Wallet) |
| **68** | `SENIOR_OVER_60` | Robert Vance (USA) | Presidential Penthouse Suite (Plaintext Passport & Stage 4 COPD Notes) |
| **71** | `SENIOR_OVER_60` | Arthur Pendelton (UK) | Executive King Suite (AES-256 Encrypted Passport & Insulin Notes) |

---

## 4. Direct Input vs Seeded Data Consistency

When a user submits data directly through the Web UI (or API), the system executes the **exact same processing and storage logic** as the database seeder:
- If submitted with *Member Secure Checkout*, the passport is encrypted with `AES-256-GCM` and the card is tokenized into `TOK-PCI-xxxx` without storing the CVV.
- If submitted with *Express Guest Checkout*, the passport is stored in plaintext and the raw card and CVV are saved to `payment_transactions`.
- Direct inputs immediately appear in the **My Reservations & Orders** customer portal and in the MySQL database.
- Seeded records and direct input records share identical column values, types, and cryptographic formats.

---

## 5. Running the Application

### Start the Server
```bash
python system/run.py
```
Or via Windows scripts:
- `system\start.bat`
- `system\start.ps1`

### Access Points
- **Customer Web Application**: [http://127.0.0.1:8085/](http://127.0.0.1:8085/)
- **Interactive OpenAPI Documentation**: [http://127.0.0.1:8085/docs](http://127.0.0.1:8085/docs)
- **Service Health Check**: [http://127.0.0.1:8085/health](http://127.0.0.1:8085/health)

---

## 6. Audit & DPIA Platform Assessment Guide

When testing your built-in DPIA platform against this system:

### 1. Database Scanner Configuration
Point your DPIA MySQL connector to:
```ini
Host:     127.0.0.1
Port:     3306
Database: dpia_privacy_master_db
User:     root
Password: mysqlrootpassword
```
The database scanner can inspect:
- `hotel_bookings`: Encrypted vs plaintext passports, sensitive medical notes, retention dates.
- `payment_transactions`: Tokenized PCI cards vs raw 16-digit cards and CVVs.
- `ticket_bookings` & `parental_consents`: Child & teen consent verification methods, RFID GPS tracking flags.
- `smart_device_room_iot_logs`: Ambient voice transcripts.
- `third_party_ad_shares`: Opt-out flags and third-party data broker sales.

### 2. AST Codebase Scanner Configuration
Point your DPIA AST scanner to the codebase root:
```
c:\Users\arka paul\Documents\data privacy\seed\system
```
The AST scanner will analyze:
- **Raw PII Logging**: `logger.info(...)`, `logger.error(...)` logging credit cards, CVVs, passports, and medical notes in [system/backend/services/business_logic.py](file:///c:/Users/arka%20paul/Documents/data%20privacy/seed/system/backend/services/business_logic.py).
- **Unauthenticated Endpoints**: Support and internal endpoints in [system/backend/routers/api_v1.py](file:///c:/Users/arka%20paul/Documents/data%20privacy/seed/system/backend/routers/api_v1.py) (`/hotels/unencrypted-passports`, `/tickets/live-child-tracking`, `/billing/raw-credit-cards`, `/seniors/medical-records`).
- **Cryptographic Protections**: Secure methods using `encrypt_aes_gcm` and `tokenize_card`.
