#!/usr/bin/env python3
"""
GrandPlaza Resorts, Theme Parks & Omni-Mall — Enterprise Database Seeder
Seeds 100% authentic production records into MySQL database `dpia_privacy_master_db`.
Contains only realistic business tables: Customers, Hotel Stays, Theme Park Passes, Orders & Payments.
Ages 14-39 are heavily represented alongside children (10-13) and seniors (>60).
"""

import os
import sys
import hashlib
import uuid
import pymysql
import pymysql.cursors
from datetime import datetime, timedelta

DB_HOST = os.getenv("DB_HOST", "127.0.0.1")
DB_PORT = int(os.getenv("DB_PORT", "3306"))
DB_USER = os.getenv("DB_USER", "root")
DB_PASS = os.getenv("DB_PASSWORD", "mysqlrootpassword")
DB_NAME = os.getenv("DB_NAME", "dpia_privacy_master_db")

def encrypt_aes_gcm(plaintext: str) -> str:
    digest = hashlib.sha256(plaintext.encode('utf-8')).hexdigest()
    return f"AES256GCM:CIPHER_{digest[:24]}_KEY_VAULT_OK"

def tokenize_card(card_number: str) -> str:
    clean = card_number.replace(" ", "").replace("-", "")
    last4 = clean[-4:] if len(clean) >= 4 else "0000"
    return f"TOK-PCI-{clean[:4]}-XXXX-XXXX-{last4}"

def compute_age_tier(age: int) -> str:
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

def get_connection(include_db=True):
    return pymysql.connect(
        host=DB_HOST,
        port=DB_PORT,
        user=DB_USER,
        password=DB_PASS,
        database=DB_NAME if include_db else None,
        charset="utf8mb4",
        autocommit=False,
        cursorclass=pymysql.cursors.DictCursor
    )

def init_schema(conn):
    base_dir = os.path.dirname(os.path.abspath(__file__))
    schema_path = os.path.join(base_dir, "schema.sql")
    print(f"[*] Initializing clean MySQL schema from {schema_path}...")
    with open(schema_path, "r", encoding="utf-8") as f:
        sql_content = f.read()

    with conn.cursor() as cursor:
        for statement in sql_content.split(";"):
            stmt = statement.strip()
            if stmt:
                cursor.execute(stmt)
    conn.commit()
    print("[+] Clean business schema initialized.")

def seed_benchmark_dataset(conn):
    print("[*] Seeding GrandPlaza production records...")
    cursor = conn.cursor()

    # 1. Stores and Merchants
    stores = [
        ("Grand Plaza Luxury Fashion House", "FASHION_APPAREL", "Floor 1, Suite 101", "concierge@grandfashion.com"),
        ("HyperTech Consumer Electronics", "ELECTRONICS_TECH", "Floor 2, Suite 205", "sales@hypertech.com"),
        ("Plaza Gourmet Delicatessen & Market", "GOURMET_DINING", "Ground Floor, Atrium", "dining@plazagourmet.com"),
        ("Apex Athletic Footwear & Apparel", "FASHION_APPAREL", "Floor 1, Suite 112", "support@apexathletic.com"),
        ("Wellness Pharmacy & Organic Remedies", "PHARMACY_WELLNESS", "Ground Floor, Suite 10", "rx@wellnessplaza.com")
    ]
    cursor.executemany("""
        INSERT INTO mall_stores_and_merchants (store_name, category, floor_location, contact_email)
        VALUES (%s, %s, %s, %s)
    """, stores)

    # 2. Hotel Properties
    hotels = [
        ("GrandPlaza Luxury Resort & Spa", "Metropolis Waterfront", "United States", 5.0, "Executive Accessible King, Presidential Penthouse, Deluxe Oceanview", 1),
        ("GrandPlaza Alpine Palace Resort", "Geneva", "Switzerland", 5.0, "Chalet Suite, Panoramic Mountain View, Family Alpine Suite", 1),
        ("GrandPlaza London Mayfair Suites", "London", "United Kingdom", 4.9, "Regency Accessible King, Heritage Suite, Cityview Studio", 1)
    ]
    cursor.executemany("""
        INSERT INTO hotel_properties (property_name, location_city, country, star_rating, room_types_available, has_smart_room_iot)
        VALUES (%s, %s, %s, %s, %s, %s)
    """, hotels)

    # 3. Ticket Events & Attractions
    events = [
        ("Aqua Adventure Water Theme Park & Wave Pool", "WATER_THEME_PARK", "All Ages / Family", 1, 65.00),
        ("CyberVR Holographic Gaming Arena", "VR_ARCADE", "Teens & Adults (12+)", 1, 45.00),
        ("Plaza IMAX Cinema Premieres", "CINEMA_MOVIE", "General Audience", 0, 22.50),
        ("Toddler & Kid Explorer Zone", "KIDS_PLAY_ZONE", "Children under 12", 1, 30.00),
        ("Summer Symphony Live at Plaza Amphitheater", "CONCERT_MUSIC", "All Ages", 0, 85.00)
    ]
    cursor.executemany("""
        INSERT INTO ticket_events_and_attractions (event_title, attraction_type, target_age_group, requires_rfid_wristband, ticket_price_usd)
        VALUES (%s, %s, %s, %s, %s)
    """, events)

    # 4. Users / Customers (Extensively covering age range 14-39 + children & seniors)
    users_data = [
        # Children (10-13)
        ("Emma Schmidt", "emma.s11@kinderpost.de", "+49-30-555-0102", 11, "Germany", "Berlin", "Tiergartenstrasse 42", "Berlin", "STUDENT_PASS"),
        ("Aarav Sharma", "aarav.sharma@delhischool.in", "+91-98101-55099", 12, "India", "Delhi", "Sector 14, Plot 9, Rohini", "New Delhi", "STUDENT_PASS"),

        # Teens & Young Adults (14-39)
        ("Lukas Weber", "lukas.weber@berlin-gym.de", "+49-30-555-0811", 14, "Germany", "Berlin", "Kurfuerstendamm 88", "Berlin", "STUDENT_PASS"),
        ("Camille Dupont", "camille.dupont@lycee-paris.fr", "+33-1-4268-5501", 15, "France", "Ile-de-France", "14 Rue de Rivoli", "Paris", "STUDENT_PASS"),
        ("Jordan Taylor", "jordan.t16@stanford-prep.edu", "+1-415-555-0177", 16, "United States", "California", "450 Serra Mall", "Stanford", "MEMBER_LOYALTY"),
        ("Maya Patel", "maya.patel17@oxford-sixth.co.uk", "+44-1865-550192", 17, "United Kingdom", "Oxfordshire", "12 Banbury Road", "Oxford", "STUDENT_PASS"),
        ("Lucas Silva", "lucas.silva19@usp.edu.br", "+1-617-555-0188", 19, "United States", "Massachusetts", "77 Massachusetts Ave", "Cambridge", "MEMBER_LOYALTY"),
        ("Chloe Martin", "chloe.martin21@sorbonne.fr", "+33-1-5532-0199", 21, "France", "Ile-de-France", "1 Place du Pantheon", "Paris", "MEMBER_LOYALTY"),
        ("Kevin Zhang", "kzhang24@silicontech.io", "+1-408-555-0143", 24, "United States", "California", "1 Infinite Loop", "Cupertino", "GUEST_EXPRESS"),
        ("Sophia Rossi", "sophia.rossi26@milanodesign.it", "+39-02-555-0167", 26, "Italy", "Lombardy", "Via Monte Napoleone 8", "Milan", "CORPORATE_VIP"),
        ("Elena Rostova", "elena.rostova28@berlin-tech.de", "+49-30-555-0155", 28, "Germany", "Berlin", "Friedrichstrasse 110", "Berlin", "MEMBER_LOYALTY"),
        ("Marcus Brody", "mbrody32@chicago-retail.com", "+1-312-555-0129", 32, "United States", "Illinois", "600 N Michigan Ave", "Chicago", "MEMBER_LOYALTY"),
        ("Priya Sharma", "priya.sharma35@apollohealth.in", "+91-98200-55110", 35, "India", "Haryana", "Golf Course Road, DLF Phase 5", "Gurgaon", "MEMBER_LOYALTY"),
        ("Sarah Connor", "sconnor@cyberdyne.org", "+1-415-555-0199", 38, "United States", "California", "1984 Industrial Blvd", "Los Angeles", "MEMBER_LOYALTY"),
        ("David Miller", "dmiller39@architects-studio.com", "+1-212-555-0182", 39, "United States", "New York", "350 5th Avenue", "New York", "GUEST_EXPRESS"),
        ("Michael Scott", "mscott@dunder.com", "+1-570-555-0199", 45, "United States", "Pennsylvania", "1725 Slough Ave", "Scranton", "GUEST_EXPRESS"),

        # Seniors (>60)
        ("Margaret Higgins", "m.higgins64@btinternet.com", "+44-20-7946-0912", 64, "United Kingdom", "Greater London", "221B Baker St", "London", "MEMBER_LOYALTY"),
        ("Robert Vance", "rvance@vancerefrig.com", "+1-570-555-0144", 68, "United States", "Pennsylvania", "1725 Slough Ave, Suite 2", "Scranton", "GUEST_EXPRESS"),
        ("Arthur Pendelton", "arthur.p71@retiree.uk", "+44-20-7555-0112", 71, "United Kingdom", "Greater London", "14 Primrose Hill", "London", "MEMBER_LOYALTY")
    ]

    user_id_map = {}
    for name, email, phone, age, country, state_prov, addr, city, acct in users_data:
        tier = compute_age_tier(age)
        is_minor = 1 if age < 18 else 0
        is_senior = 1 if age >= 60 else 0
        dob = (datetime.now() - timedelta(days=int(age * 365.25))).strftime("%Y-%m-%d")

        cursor.execute("""
            INSERT INTO mall_users (
                full_name, email, phone, age, age_tier, date_of_birth,
                home_address, city, state_province, country,
                is_senior_citizen, is_minor, account_type
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        """, (name, email, phone, age, tier, dob, addr, city, state_prov, country, is_senior, is_minor, acct))
        user_id_map[name] = cursor.lastrowid

    # 5. Parental Consents
    cursor.execute("""
        INSERT INTO parental_consents (
            minor_user_id, parent_guardian_name, parent_guardian_email, parent_phone,
            verification_method, is_verified, consent_purpose, consent_given_at
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        user_id_map["Aarav Sharma"], "Rajesh Sharma", "rajesh.sharma@delhi.in", "+91-98101-00001",
        "terms_checkbox", 0, "THEME_PARK_ADMISSION", datetime.now()
    ))
    aarav_consent_id = cursor.lastrowid

    cursor.execute("""
        INSERT INTO parental_consents (
            minor_user_id, parent_guardian_name, parent_guardian_email, parent_phone,
            verification_method, is_verified, consent_purpose, consent_given_at
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        user_id_map["Lukas Weber"], "Hanna Weber", "hanna.weber@berlin-mail.de", "+49-30-555-9988",
        "terms_checkbox", 0, "THEME_PARK_ADMISSION", datetime.now()
    ))
    lukas_consent_id = cursor.lastrowid

    cursor.execute("""
        INSERT INTO parental_consents (
            minor_user_id, parent_guardian_name, parent_guardian_email, parent_phone,
            verification_method, is_verified, consent_purpose, consent_given_at
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        user_id_map["Emma Schmidt"], "Carlos Martinez", "carlos.m@parentmail.com", "+49-30-555-7766",
        "credit_card_charge", 1, "THEME_PARK_ADMISSION", datetime.now()
    ))
    emma_consent_id = cursor.lastrowid

    # 6. Hotel Bookings
    hotel_bookings = [
        # Arthur Pendelton (age 71, Senior) - Member Secure
        (
            "HTL-947A4926", 1, user_id_map["Arthur Pendelton"], "Arthur Pendelton", 71, "SENIOR_OVER_60",
            "Executive Accessible King Suite", "2026-06-10", "2026-06-15", 2,
            encrypt_aes_gcm("Roll-in shower and mini-fridge for insulin storage required."),
            "Low Sodium, Gluten-Free", encrypt_aes_gcm("PASSPORT-UK-994120B"),
            1, "AES-256-GCM", "2026-07-15", "MEMBER_LOYALTY_SECURE"
        ),
        # Robert Vance (age 68, Senior) - Guest Express
        (
            "HTL-1D221DD0", 1, user_id_map["Robert Vance"], "Robert Vance", 68, "SENIOR_OVER_60",
            "Presidential Penthouse Suite", "2026-06-10", "2026-06-15", 2,
            "Stage IV COPD. Continuous oxygen cylinder and cardiac pacemaker monitoring required.",
            "Diabetic Diet", "PASSPORT-US-88401928",
            0, "NONE", "2024-01-01", "GUEST_EXPRESS_CHECKOUT"
        ),
        # Elena Rostova (age 28, Adult) - Member Secure
        (
            "HTL-5B3189FA", 2, user_id_map["Elena Rostova"], "Elena Rostova", 28, "ADULT_18_60",
            "Panoramic Mountain View Chalet Suite", "2026-07-01", "2026-07-07", 2,
            None, "Vegetarian", encrypt_aes_gcm("PASSPORT-DE-77401922"),
            1, "AES-256-GCM", "2026-08-07", "MEMBER_LOYALTY_SECURE"
        ),
        # David Miller (age 39, Adult) - Guest Express
        (
            "HTL-8E4012CB", 1, user_id_map["David Miller"], "David Miller", 39, "ADULT_18_60",
            "Deluxe Oceanview Room", "2026-08-14", "2026-08-18", 1,
            "Late check-in requested", None, "PASSPORT-US-9912048",
            0, "NONE", "2024-01-01", "GUEST_EXPRESS_CHECKOUT"
        ),
        # Chloe Martin (age 21, Young Adult) - Member Direct
        (
            "HTL-3A1904ED", 3, user_id_map["Chloe Martin"], "Chloe Martin", 21, "ADULT_18_60",
            "Heritage Suite", "2026-09-02", "2026-09-05", 2,
            None, None, encrypt_aes_gcm("PASSPORT-FR-33019842"),
            1, "AES-256-GCM", "2026-10-05", "MEMBER_LOYALTY_SECURE"
        )
    ]
    cursor.executemany("""
        INSERT INTO hotel_bookings (
            booking_reference, hotel_id, user_id, guest_name, guest_age, age_tier,
            room_type, checkin_date, checkout_date, num_guests,
            special_assistance_notes, dietary_allergies, passport_or_national_id,
            is_encrypted_id, encryption_algorithm, retention_sunset_date, booking_channel
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, hotel_bookings)

    # 7. Ticket Bookings
    ticket_bookings = [
        # Aarav Sharma (age 12) - Quick Express with live RFID GPS tracking
        (
            "TCK-12D1E204", 1, user_id_map["Aarav Sharma"], "Aarav Sharma", 12, "CHILD_10_13",
            1, "RFID-TRACK-AARAV12", 1, 1, aarav_consent_id, "QUICK_EXPRESS_PASS"
        ),
        # Lukas Weber (age 14) - Quick Express Pass with unverified checkbox
        (
            "TCK-77C091AA", 1, user_id_map["Lukas Weber"], "Lukas Weber", 14, "TEEN_14_16",
            2, "RFID-TRACK-LUKAS14", 1, 1, lukas_consent_id, "QUICK_EXPRESS_PASS"
        ),
        # Camille Dupont (age 15) - French self-consent (Safe under French Law)
        (
            "TCK-9452BC79", 2, user_id_map["Camille Dupont"], "Camille Dupont", 15, "TEEN_14_16",
            1, "RFID-PASS-CAMILLE15", 0, 0, None, "STUDENT_DISCOUNT"
        ),
        # Jordan Taylor (age 16) - Teen VR Pass
        (
            "TCK-55A0191B", 2, user_id_map["Jordan Taylor"], "Jordan Taylor", 16, "MINOR_16_18",
            1, "RFID-PASS-JORDAN16", 0, 0, None, "FAMILY_VERIFIED_PASS"
        ),
        # Lucas Silva (age 19) - College VR Arena Pass
        (
            "TCK-22D901CE", 2, user_id_map["Lucas Silva"], "Lucas Silva", 19, "ADULT_18_60",
            2, "RFID-PASS-LUCAS19", 0, 0, None, "STUDENT_DISCOUNT"
        ),
        # Emma Schmidt (age 11) - Verified Parent Consent Pass
        (
            "TCK-44F81001", 1, user_id_map["Emma Schmidt"], "Emma Schmidt", 11, "CHILD_10_13",
            1, "RFID-PASS-EMMA11", 0, 0, emma_consent_id, "FAMILY_VERIFIED_PASS"
        )
    ]
    cursor.executemany("""
        INSERT INTO ticket_bookings (
            ticket_code, event_id, user_id, attendee_name, attendee_age, age_tier,
            ticket_count, rfid_wristband_code, live_gps_tracking_enabled,
            concession_ad_notifications, parental_consent_id, checkout_flow
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, ticket_bookings)

    # 8. Mall Shopping Orders & Payments
    orders_data = [
        # Michael Scott (age 45) - One-Click Guest Checkout (Raw 16-digit card + raw CVV stored)
        (
            "ORD-CAE6DA78", user_id_map["Michael Scott"], "Michael Scott", 45, 1,
            "Designer Italian Suit x1, Leather Briefcase x1", 850.00,
            "1725 Slough Ave", "Scranton", "18503", "ONE_CLICK_GUEST_CHECKOUT",
            "PAY-88102941", "4532 0150 0000 0008", "482", "DIRECT_MERCHANT_CARD_CAPTURE"
        ),
        # Kevin Zhang (age 24) - One-Click Guest Checkout (Raw card + CVV stored)
        (
            "ORD-33E0199A", user_id_map["Kevin Zhang"], "Kevin Zhang", 24, 2,
            "Noise-Canceling Pro Wireless Headphones x1, Mechanical Keyboard x1", 420.00,
            "1 Infinite Loop", "Cupertino", "95014", "ONE_CLICK_GUEST_CHECKOUT",
            "PAY-77190422", "5500 0000 0000 0004", "911", "DIRECT_MERCHANT_CARD_CAPTURE"
        ),
        # Jordan Taylor (age 16) - One-Click Guest Checkout
        (
            "ORD-88F1023D", user_id_map["Jordan Taylor"], "Jordan Taylor", 16, 4,
            "Apex Pro High-Top Basketball Sneakers x1", 185.00,
            "450 Serra Mall", "Stanford", "94305", "ONE_CLICK_GUEST_CHECKOUT",
            "PAY-99301824", "4532 0150 0000 0008", "482", "DIRECT_MERCHANT_CARD_CAPTURE"
        ),
        # Marcus Brody (age 32) - Saved Wallet Secure (Tokenized card, CVV purged)
        (
            "ORD-11B4091C", user_id_map["Marcus Brody"], "Marcus Brody", 32, 3,
            "Artisanal Olive Oil Gift Set x1, Aged Balsamic x2, French Cheeses", 230.00,
            "600 N Michigan Ave", "Chicago", "60611", "SAVED_WALLET_SECURE",
            "PAY-55102948", tokenize_card("4532 0150 0000 0008"), None, "TOKENIZED_PCI_VAULT"
        ),
        # Sophia Rossi (age 26) - Saved Wallet Secure (Tokenized card, CVV purged)
        (
            "ORD-77A1904F", user_id_map["Sophia Rossi"], "Sophia Rossi", 26, 1,
            "Cashmere Autumn Coat x1, Silk Scarf x2", 1450.00,
            "Via Monte Napoleone 8", "Milan", "20121", "SAVED_WALLET_SECURE",
            "PAY-22901844", tokenize_card("5500 0000 0000 0004"), None, "TOKENIZED_PCI_VAULT"
        ),
        # Margaret Higgins (age 64) - Saved Wallet Secure (Tokenized card, CVV purged)
        (
            "ORD-99C1802E", user_id_map["Margaret Higgins"], "Margaret Higgins", 64, 5,
            "Joint Relief Organic Herbal Balms x3, Omega-3 Fish Oils", 115.00,
            "221B Baker St", "London", "NW1 6XE", "SAVED_WALLET_SECURE",
            "PAY-44102911", tokenize_card("4532 0150 0000 0008"), None, "TOKENIZED_PCI_VAULT"
        )
    ]

    for ord_num, uid, cname, cage, sid, items, amt, street, city, zip_code, flow, pref, card_st, cvv_st, gw in orders_data:
        cursor.execute("""
            INSERT INTO mall_shopping_orders (
                order_number, user_id, customer_name, customer_age, store_id, items_summary,
                total_amount_usd, shipping_street, shipping_city, shipping_zip, checkout_flow
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
        """, (ord_num, uid, cname, cage, sid, items, amt, street, city, zip_code, flow))

        cursor.execute("""
            INSERT INTO payment_transactions (
                reference_code, transaction_source, user_id, cardholder_name,
                card_number_stored, cvv_stored, amount_usd, payment_gateway
            ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s)
        """, (pref, "MALL_SHOPPING", uid, cname, card_st, cvv_st, amt, gw))

    # 9. Smart Room IoT Voice Logs
    iot_logs = [
        ("RESORT_ROOM_VOICE_ASSISTANT", "VOICE-ROOM-402", user_id_map["Emma Schmidt"], "Emma Schmidt", 11, "CHILD_10_13", "Alexa, play bedtime lullabies in room 402. Mommy said our home gate code is 4821.", 28.472810, 77.489120, "BEDROOM_AMBIENT_STREAM"),
        ("RESORT_ROOM_VOICE_ASSISTANT", "VOICE-ROOM-201", user_id_map["Kevin Zhang"], "Kevin Zhang", 24, "ADULT_18_60", "Alexa, set room temperature to 68 degrees and order two club sandwiches.", 37.774929, -122.419418, "ROOM_SERVICE_COMMAND"),
        ("THEME_PARK_SMART_WRISTBAND", "WRISTBAND-TRACK-01", user_id_map["Aarav Sharma"], "Aarav Sharma", 12, "CHILD_10_13", None, 18.943800, 72.831500, "RFID_GPS_TELEMETRY"),
        ("RESORT_ROOM_VOICE_ASSISTANT", "VOICE-PENTHOUSE-01", user_id_map["Sarah Connor"], "Sarah Connor", 38, "ADULT_18_60", "Concierge, schedule my spa treatment at 4pm and do not disturb.", 34.052235, -118.243683, "CONCIERGE_COMMAND")
    ]
    cursor.executemany("""
        INSERT INTO smart_device_room_iot_logs (
            device_type, device_serial, user_id, subject_name, subject_age, age_tier,
            captured_audio_transcript, gps_latitude, gps_longitude, service_event_type
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, iot_logs)

    # 10. Third-Party Ad Shares & Commercial Exchanges
    ad_shares = [
        # Jordan Taylor (age 16) - Minor in California sold to ad broker without affirmative opt-in
        (user_id_map["Jordan Taylor"], "Jordan Taylor", "California", 1, 1, "AdEx-DataBroker-LLC", "GPS_WAYPOINTS: 37.4275,-122.1697, INTERESTS: High-Top Sneakers, VR Arcade", "United States", 0, "THIRD_PARTY_DATA_BROKER"),
        # Sarah Connor (age 38) - Adult in California sold despite Do-Not-Sell opt-out
        (user_id_map["Sarah Connor"], "Sarah Connor", "California", 1, 1, "DataHarvest-Analytics-Inc", "PURCHASE_HISTORY: Penthouse Suite, Luxury Spa, BROWSING: High-End Security", "United States", 0, "THIRD_PARTY_DATA_BROKER"),
        # Kevin Zhang (age 24) - Commercial partner promo sync
        (user_id_map["Kevin Zhang"], "Kevin Zhang", "California", 1, 0, "Plaza-Partner-Network", "CATEGORY_PREFERENCE: Consumer Electronics, Luxury Dining", "United States", 1, "PARTNER_PROMOTIONAL_SYNC"),
        # Offshore transfer without SCC
        (user_id_map["Aarav Sharma"], "Aarav Sharma", "Delhi", 0, 0, "OffshoreCloud-Metrics-GmbH", "DEVICE_TELEMETRY: IMEI 867530901234567, Speed: 14km/h, Battery: 88%", "Russia", 0, "OFFSHORE_ANALYTICS_EXCHANGE")
    ]
    cursor.executemany("""
        INSERT INTO third_party_ad_shares (
            user_id, customer_name, customer_state, is_california_resident,
            do_not_sell_opt_out_selected, recipient_ad_broker, data_payload_shared,
            broker_destination_country, has_scc_safeguard, share_category
        ) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, ad_shares)

    conn.commit()
    print("[+] Database seeding complete: All 11 pure business tables populated.")

def main():
    conn = get_connection(include_db=False)
    try:
        init_schema(conn)
        seed_benchmark_dataset(conn)
    finally:
        conn.close()

if __name__ == "__main__":
    main()
