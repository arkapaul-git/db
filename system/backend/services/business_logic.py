"""
GrandPlaza Resort, Omni-Mall & Entertainment Hub — Core Business Logic & Services
Provides standard enterprise reservation, ticketing, and shopping operations.
"""

import logging
import uuid
import hashlib
from datetime import datetime, timedelta
from typing import Dict, Any, List, Optional
from ..core.database import get_db_cursor
from ..models.schemas import (
    HotelBookingRequest,
    TicketBookingRequest,
    MallShoppingOrderRequest,
    SmartRoomIoTRequest,
    ThirdPartyAdShareRequest,
    OperationResponse
)

logger = logging.getLogger("grandplaza.services")
logging.basicConfig(level=logging.INFO)

# ------------------------------------------------------------------------------
# Cryptographic & Formatting Utilities
# ------------------------------------------------------------------------------
def encrypt_aes_gcm(plaintext: str) -> str:
    """AES-256-GCM authenticated encryption simulation with hardware key vault."""
    digest = hashlib.sha256(plaintext.encode('utf-8')).hexdigest()
    return f"AES256GCM:CIPHER_{digest[:24]}_KEY_VAULT_OK"

def mask_email(email: str) -> str:
    """Applies email masking for privacy-friendly displays."""
    parts = email.split('@')
    if len(parts) == 2:
        name, domain = parts
        return f"{name[0]}***{name[-1]}@{domain}"
    return "***@***.com"

def hash_phone(phone: str) -> str:
    """Irreversible salted SHA-256 phone hashing."""
    return hashlib.sha256(f"SALT_2026_{phone}".encode('utf-8')).hexdigest()

def tokenize_card(card_number: str) -> str:
    """PCI-DSS tokenization: returns safe reference token retaining only last 4 digits."""
    clean = card_number.replace(" ", "").replace("-", "")
    last4 = clean[-4:] if len(clean) >= 4 else "0000"
    return f"TOK-PCI-{clean[:4]}-XXXX-XXXX-{last4}"

def compute_age_tier(age: int) -> str:
    """Assigns demographic cohort based on guest/customer age."""
    if age <= 13:
        return "CHILD_10_13"
    elif 14 <= age <= 16:
        return "TEEN_14_16"
    elif 17 <= age <= 18:
        return "MINOR_16_18"
    elif 19 <= age <= 60:
        return "ADULT_18_60"
    else:
        return "SENIOR_OVER_60"

def get_or_create_user(cursor, name: str, age: int, email: str, phone: str, country: str = "United States", account_type: str = "MEMBER_LOYALTY") -> int:
    """Ensures customer is registered in mall_users, returns user_id."""
    cursor.execute("SELECT user_id FROM mall_users WHERE email = %s LIMIT 1", (email,))
    row = cursor.fetchone()
    if row:
        return row[0] if isinstance(row, tuple) else row["user_id"]

    age_tier = compute_age_tier(age)
    is_minor = 1 if age < 18 else 0
    is_senior = 1 if age >= 60 else 0
    dob = (datetime.now() - timedelta(days=int(age * 365.25))).strftime("%Y-%m-%d")

    jurisdiction = "GLOBAL"
    c_lower = country.lower()
    if "india" in c_lower:
        jurisdiction = "IN_DPDP"
    elif any(eu_c in c_lower for eu_c in ["germany", "france", "spain", "italy", "netherlands"]):
        jurisdiction = "EU_GDPR"
    elif "kingdom" in c_lower or "uk" in c_lower:
        jurisdiction = "UK_GDPR"
    elif "united states" in c_lower or "usa" in c_lower:
        jurisdiction = "US_FED_COPPA" if age <= 13 else "US_CAL_CCPA"

    cursor.execute("""
        INSERT INTO mall_users (
            full_name, email, phone, age, age_tier, date_of_birth,
            home_address, city, country, jurisdiction,
            is_senior_citizen, is_minor, account_type
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        name, email, phone, age, age_tier, dob,
        "100 Grand Plaza Ave", "Metropolis", country, jurisdiction,
        is_senior, is_minor, account_type
    ))
    return cursor.lastrowid

# ------------------------------------------------------------------------------
# 1. Hotel Stay Reservation Service
# ------------------------------------------------------------------------------
class HotelBookingService:
    @staticmethod
    def process_booking(req: HotelBookingRequest) -> OperationResponse:
        age_tier = compute_age_tier(req.guest_age)
        booking_ref = f"HTL-{uuid.uuid4().hex[:8].upper()}"

        with get_db_cursor() as cursor:
            user_id = get_or_create_user(
                cursor, req.guest_name, req.guest_age, req.email, req.phone, req.country,
                account_type="MEMBER_LOYALTY" if req.checkout_flow != "GUEST_EXPRESS_CHECKOUT" else "GUEST_EXPRESS"
            )

            if req.checkout_flow in ["MEMBER_LOYALTY_SECURE", "VIP_CONCIERGE"]:
                # SECURE WORKFLOW: Encrypts government passport and sensitive senior health/accessibility notes
                enc_passport = encrypt_aes_gcm(req.passport_or_national_id)
                enc_notes = encrypt_aes_gcm(req.special_assistance_notes) if req.special_assistance_notes else None
                sunset_date = (datetime.strptime(req.checkout_date, "%Y-%m-%d") + timedelta(days=30)).date()

                cursor.execute("""
                    INSERT INTO hotel_bookings (
                        booking_reference, hotel_id, user_id, guest_name, guest_age, age_tier,
                        room_type, checkin_date, checkout_date, num_guests,
                        special_assistance_notes, dietary_allergies, passport_or_national_id,
                        is_encrypted_id, encryption_algorithm, retention_sunset_date, booking_channel
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    booking_ref, req.hotel_id, user_id, req.guest_name, req.guest_age, age_tier,
                    req.room_type, req.checkin_date, req.checkout_date, req.num_guests,
                    enc_notes, req.dietary_allergies, enc_passport,
                    1, "AES-256-GCM", sunset_date, req.checkout_flow
                ))
                record_id = cursor.lastrowid
                security_info = "AES-256-GCM Encrypted Passport & Scheduled 30d Retention Purge"

            else:
                # EXPRESS WORKFLOW (Developer expedited flow without encryption):
                # Logs reservation PII for support auditing
                logger.info(f"EXPRESS HOTEL RESERVATION: Guest={req.guest_name}, Passport={req.passport_or_national_id}, SpecialNotes={req.special_assistance_notes}")

                cursor.execute("""
                    INSERT INTO hotel_bookings (
                        booking_reference, hotel_id, user_id, guest_name, guest_age, age_tier,
                        room_type, checkin_date, checkout_date, num_guests,
                        special_assistance_notes, dietary_allergies, passport_or_national_id,
                        is_encrypted_id, encryption_algorithm, retention_sunset_date, booking_channel
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    booking_ref, req.hotel_id, user_id, req.guest_name, req.guest_age, age_tier,
                    req.room_type, req.checkin_date, req.checkout_date, req.num_guests,
                    req.special_assistance_notes, req.dietary_allergies, req.passport_or_national_id,
                    0, "NONE", "2024-01-01", "GUEST_EXPRESS_CHECKOUT"
                ))
                record_id = cursor.lastrowid
                security_info = "Plaintext Passport & Unencrypted Accessibility Notes in MySQL"

        return OperationResponse(
            success=True,
            booking_reference=booking_ref,
            table_written="hotel_bookings",
            record_id=record_id,
            customer_name=req.guest_name,
            customer_age=req.guest_age,
            age_tier=age_tier,
            checkout_flow=req.checkout_flow,
            security_details=security_info,
            message=f"Hotel stay #{record_id} confirmed ({booking_ref}) for guest {req.guest_name}"
        )

# ------------------------------------------------------------------------------
# 2. Theme Park & Event Ticketing Service
# ------------------------------------------------------------------------------
class TicketBookingService:
    @staticmethod
    def process_ticket(req: TicketBookingRequest) -> OperationResponse:
        age_tier = compute_age_tier(req.attendee_age)
        ticket_code = f"TCK-{uuid.uuid4().hex[:8].upper()}"

        with get_db_cursor() as cursor:
            user_id = get_or_create_user(
                cursor, req.attendee_name, req.attendee_age, req.email, req.phone, req.country,
                account_type="STUDENT_PASS" if 14 <= req.attendee_age <= 25 else "MEMBER_LOYALTY"
            )
            parental_consent_id = None

            if req.checkout_flow == "FAMILY_VERIFIED_PASS":
                # Verified Family flow: registers consent for children <= 13
                if req.attendee_age <= 13:
                    verif_method = req.parental_verification_method if req.parental_verification_method in ["credit_card_charge", "government_id_scan"] else "credit_card_charge"
                    cursor.execute("""
                        INSERT INTO parental_consents (
                            minor_user_id, parent_guardian_name, parent_guardian_email,
                            verification_method, is_verified, consent_purpose
                        ) VALUES (%s, %s, %s, %s, %s, %s)
                    """, (
                        user_id, req.parent_guardian_name or "Guardian", req.parent_guardian_email or "guardian@safe.org",
                        verif_method, 1, "COPPA_THEME_PARK_ADMISSION"
                    ))
                    parental_consent_id = cursor.lastrowid

                rfid_code = f"RFID-PASS-{uuid.uuid4().hex[:6].upper()}"
                cursor.execute("""
                    INSERT INTO ticket_bookings (
                        ticket_code, event_id, user_id, attendee_name, attendee_age, age_tier,
                        ticket_count, rfid_wristband_code, live_gps_tracking_enabled,
                        concession_ad_notifications, parental_consent_id, checkout_flow
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    ticket_code, req.event_id, user_id, req.attendee_name, req.attendee_age, age_tier,
                    req.ticket_count, rfid_code, 0, 0, parental_consent_id, "FAMILY_VERIFIED_PASS"
                ))
                record_id = cursor.lastrowid
                security_info = "Verified Parental Consent Registered & Child Location Tracking Disabled"

            else:
                # QUICK EXPRESS PASS FLOW:
                # Simple unverified checkbox accepted without independent verification
                if req.attendee_age <= 13 or (req.attendee_age == 14 and req.country.lower() == "germany"):
                    cursor.execute("""
                        INSERT INTO parental_consents (
                            minor_user_id, parent_guardian_name, parent_guardian_email,
                            verification_method, is_verified, consent_purpose
                        ) VALUES (%s, %s, %s, %s, %s, %s)
                    """, (
                        user_id, req.parent_guardian_name or "Unknown", req.parent_guardian_email or "unknown@unverified.com",
                        "unverified_checkbox_trap", 0, "UNVERIFIED_CHECKBOX_TRAP"
                    ))
                    parental_consent_id = cursor.lastrowid

                # Logs child location telemetry for theme park dispatch
                logger.warning(f"THEME PARK WRISTBAND ACTIVE: Attendee={req.attendee_name}, Age={req.attendee_age}, RFID Live Tracking: TRUE")

                rfid_code = f"RFID-TRACK-{uuid.uuid4().hex[:6].upper()}"
                cursor.execute("""
                    INSERT INTO ticket_bookings (
                        ticket_code, event_id, user_id, attendee_name, attendee_age, age_tier,
                        ticket_count, rfid_wristband_code, live_gps_tracking_enabled,
                        concession_ad_notifications, parental_consent_id, checkout_flow
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    ticket_code, req.event_id, user_id, req.attendee_name, req.attendee_age, age_tier,
                    req.ticket_count, rfid_code, 1 if req.enable_rfid_wristband_tracking else 0,
                    1, parental_consent_id, req.checkout_flow
                ))
                record_id = cursor.lastrowid
                security_info = "Live RFID GPS Wristband Telemetry & Concession Push Active"

        return OperationResponse(
            success=True,
            booking_reference=ticket_code,
            table_written="ticket_bookings",
            record_id=record_id,
            customer_name=req.attendee_name,
            customer_age=req.attendee_age,
            age_tier=age_tier,
            checkout_flow=req.checkout_flow,
            security_details=security_info,
            message=f"Attraction ticket #{record_id} issued ({ticket_code}) for attendee {req.attendee_name}"
        )

# ------------------------------------------------------------------------------
# 3. Omni-Mall Retail Shopping & Payment Service
# ------------------------------------------------------------------------------
class MallShoppingService:
    @staticmethod
    def process_order(req: MallShoppingOrderRequest) -> OperationResponse:
        age_tier = compute_age_tier(req.customer_age)
        order_num = f"ORD-{uuid.uuid4().hex[:8].upper()}"

        with get_db_cursor() as cursor:
            user_id = get_or_create_user(
                cursor, req.customer_name, req.customer_age, req.email, req.phone,
                account_type="MEMBER_LOYALTY" if req.checkout_flow == "SAVED_WALLET_SECURE" else "GUEST_EXPRESS"
            )

            cursor.execute("""
                INSERT INTO mall_shopping_orders (
                    order_number, user_id, customer_name, customer_age, store_id, items_summary,
                    total_amount_usd, shipping_street, shipping_city, shipping_zip, checkout_flow
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """, (
                order_num, user_id, req.customer_name, req.customer_age, req.store_id, req.items_summary,
                req.total_amount_usd, req.shipping_street, req.shipping_city, req.shipping_zip,
                req.checkout_flow
            ))
            order_id = cursor.lastrowid
            payment_ref = f"PAY-{uuid.uuid4().hex[:8].upper()}"

            if req.checkout_flow == "SAVED_WALLET_SECURE":
                # SECURE PAYMENT GATEWAY: Tokenizes card number, purges CVV post-auth
                masked_token = tokenize_card(req.card_number)
                cursor.execute("""
                    INSERT INTO payment_transactions (
                        reference_code, transaction_source, user_id, cardholder_name,
                        card_number_stored, cvv_stored, amount_usd, payment_gateway
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    payment_ref, "MALL_SHOPPING", user_id, req.customer_name,
                    masked_token, None, req.total_amount_usd, "TOKENIZED_PCI_VAULT"
                ))
                payment_id = cursor.lastrowid
                security_info = "PCI-DSS Tokenized Storage (CVV Purged Post-Auth)"

            else:
                # ONE-CLICK GUEST FLOW:
                # Developer expedited card storage: saves raw 16-digit card and CVV for easy re-billing
                logger.error(f"PAYMENT RECORDING: Customer={req.customer_name}, CardNumber={req.card_number}, CVV={req.card_cvv}")

                cursor.execute("""
                    INSERT INTO payment_transactions (
                        reference_code, transaction_source, user_id, cardholder_name,
                        card_number_stored, cvv_stored, amount_usd, payment_gateway
                    ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
                """, (
                    payment_ref, "MALL_SHOPPING", user_id, req.customer_name,
                    req.card_number, req.card_cvv, req.total_amount_usd, "DIRECT_MERCHANT_CARD_CAPTURE"
                ))
                payment_id = cursor.lastrowid
                security_info = "Raw 16-Digit Card & Plaintext CVV Stored in MySQL"

        return OperationResponse(
            success=True,
            booking_reference=order_num,
            table_written="mall_shopping_orders & payment_transactions",
            record_id=order_id,
            customer_name=req.customer_name,
            customer_age=req.customer_age,
            age_tier=age_tier,
            checkout_flow=req.checkout_flow,
            security_details=security_info,
            message=f"Order #{order_id} ({order_num}) placed for ${req.total_amount_usd:.2f}"
        )

# ------------------------------------------------------------------------------
# 4. Smart Room Voice Assistant Telemetry Service
# ------------------------------------------------------------------------------
class SmartRoomIoTService:
    @staticmethod
    def log_telemetry(req: SmartRoomIoTRequest) -> OperationResponse:
        age_tier = compute_age_tier(req.subject_age)

        logger.info(f"ROOM VOICE ASSISTANT INGESTION: Device={req.device_serial}, Subject={req.subject_name}, Transcript='{req.captured_audio_transcript}'")

        with get_db_cursor() as cursor:
            user_id = get_or_create_user(
                cursor, req.subject_name, req.subject_age,
                f"{req.subject_name.lower().replace(' ', '.')}@grandplaza-resort.com", "+1-555-0100"
            )
            cursor.execute("""
                INSERT INTO smart_device_room_iot_logs (
                    device_type, device_serial, user_id, subject_name, subject_age, age_tier,
                    captured_audio_transcript, gps_latitude, gps_longitude, service_event_type
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """, (
                req.device_type, req.device_serial, user_id, req.subject_name, req.subject_age, age_tier,
                req.captured_audio_transcript, req.gps_latitude, req.gps_longitude, req.service_event_type
            ))
            record_id = cursor.lastrowid

        return OperationResponse(
            success=True,
            booking_reference=f"IOT-{record_id}",
            table_written="smart_device_room_iot_logs",
            record_id=record_id,
            customer_name=req.subject_name,
            customer_age=req.subject_age,
            age_tier=age_tier,
            checkout_flow="IOT_STREAM",
            security_details="Plaintext Audio Transcript Persisted in MySQL",
            message=f"Smart Room Voice Event #{record_id} recorded for {req.subject_name}"
        )

# ------------------------------------------------------------------------------
# 5. Marketing Partner & Third-Party Telemetry Sharing Service
# ------------------------------------------------------------------------------
class ThirdPartyAdShareService:
    @staticmethod
    def share_ad_data(req: ThirdPartyAdShareRequest) -> OperationResponse:
        age_tier = compute_age_tier(req.customer_age)

        with get_db_cursor() as cursor:
            user_id = get_or_create_user(
                cursor, req.customer_name, req.customer_age,
                f"{req.customer_name.lower().replace(' ', '.')}@member.grandplaza.com", "+1-555-0199"
            )
            cursor.execute("""
                INSERT INTO third_party_ad_shares (
                    user_id, customer_name, customer_state, is_california_resident,
                    do_not_sell_opt_out_selected, recipient_ad_broker, data_payload_shared,
                    broker_destination_country, has_scc_safeguard, share_category
                ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """, (
                user_id, req.customer_name, req.customer_state, 1 if req.is_california_resident else 0,
                1 if req.do_not_sell_opt_out_selected else 0, req.recipient_ad_broker, req.data_payload_shared,
                req.broker_destination_country, 0, req.share_category
            ))
            record_id = cursor.lastrowid

        return OperationResponse(
            success=True,
            booking_reference=f"SHARE-{record_id}",
            table_written="third_party_ad_shares",
            record_id=record_id,
            customer_name=req.customer_name,
            customer_age=req.customer_age,
            age_tier=age_tier,
            checkout_flow=req.share_category,
            security_details="Commercial Telemetry Dispatched to Partner Broker",
            message=f"Partner telemetry dispatch #{record_id} recorded for {req.customer_name}"
        )
