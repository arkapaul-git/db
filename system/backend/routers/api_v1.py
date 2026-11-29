"""
GrandPlaza Resort, Omni-Mall & Entertainment Hub — Public & Customer APIs
Provides normal production booking, ticketing, and shopping endpoints.
"""

from fastapi import APIRouter, HTTPException, Query
from typing import Optional, List
from ..models.schemas import (
    HotelBookingRequest,
    TicketBookingRequest,
    MallShoppingOrderRequest,
    SmartRoomIoTRequest,
    ThirdPartyAdShareRequest,
    OperationResponse
)
from ..services.business_logic import (
    HotelBookingService,
    TicketBookingService,
    MallShoppingService,
    SmartRoomIoTService,
    ThirdPartyAdShareService
)
from ..core.database import query_all

router = APIRouter(prefix="/api/v1", tags=["GrandPlaza Customer Services"])

# ------------------------------------------------------------------------------
# 1. Hotel Stay Booking
# ------------------------------------------------------------------------------
@router.post("/hotels/book", response_model=OperationResponse)
def book_hotel_stay(request: HotelBookingRequest):
    """Reserves luxury hotel suites and accommodations."""
    try:
        return HotelBookingService.process_booking(request)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ------------------------------------------------------------------------------
# 2. Theme Park & Event Ticketing
# ------------------------------------------------------------------------------
@router.post("/tickets/book", response_model=OperationResponse)
def book_theme_park_ticket(request: TicketBookingRequest):
    """Purchases theme park, water park, and entertainment attraction tickets."""
    try:
        return TicketBookingService.process_ticket(request)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ------------------------------------------------------------------------------
# 3. Omni-Mall E-Commerce Retail Shopping
# ------------------------------------------------------------------------------
@router.post("/mall/orders", response_model=OperationResponse)
def create_mall_shopping_order(request: MallShoppingOrderRequest):
    """Processes customer online retail orders and payment transactions."""
    try:
        return MallShoppingService.process_order(request)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ------------------------------------------------------------------------------
# 4. Customer Activity & Reservation Lookup (Normal Consumer View)
# ------------------------------------------------------------------------------
@router.get("/customer/reservations")
def get_customer_reservations(query: Optional[str] = None):
    """Returns confirmed hotel stays, theme park passes, and shopping orders for display in customer portal."""
    try:
        hotels = query_all("""
            SELECT 
                'HOTEL' as category,
                booking_reference as ref_code,
                guest_name as customer_name,
                guest_age as customer_age,
                room_type as item_title,
                CONCAT(checkin_date, ' to ', checkout_date) as schedule_info,
                booking_channel as flow_type,
                booked_at as created_at
            FROM hotel_bookings
            ORDER BY booking_id DESC LIMIT 30
        """)

        tickets = query_all("""
            SELECT 
                'TICKET' as category,
                t.ticket_code as ref_code,
                t.attendee_name as customer_name,
                t.attendee_age as customer_age,
                e.event_title as item_title,
                CONCAT(t.ticket_count, ' Pass(es) - RFID: ', IFNULL(t.rfid_wristband_code, 'Standard')) as schedule_info,
                t.checkout_flow as flow_type,
                t.booked_at as created_at
            FROM ticket_bookings t
            JOIN ticket_events_and_attractions e ON t.event_id = e.event_id
            ORDER BY t.ticket_id DESC LIMIT 30
        """)

        orders = query_all("""
            SELECT 
                'MALL_ORDER' as category,
                m.order_number as ref_code,
                m.customer_name as customer_name,
                m.customer_age as customer_age,
                s.store_name as item_title,
                CONCAT('$', m.total_amount_usd, ' - ', m.items_summary) as schedule_info,
                m.checkout_flow as flow_type,
                m.ordered_at as created_at
            FROM mall_shopping_orders m
            JOIN mall_stores_and_merchants s ON m.store_id = s.store_id
            ORDER BY m.order_id DESC LIMIT 30
        """)

        all_items = hotels + tickets + orders
        all_items.sort(key=lambda x: str(x.get('created_at', '')), reverse=True)

        if query:
            q = query.lower()
            all_items = [i for i in all_items if q in i['customer_name'].lower() or q in i['ref_code'].lower()]

        return {
            "total_count": len(all_items),
            "reservations": all_items
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ------------------------------------------------------------------------------
# 5. Smart Room IoT & Marketing Services
# ------------------------------------------------------------------------------
@router.post("/rooms/smart-iot", response_model=OperationResponse)
def log_smart_room_telemetry(request: SmartRoomIoTRequest):
    """Ingests ambient audio transcripts and device telemetry from smart hotel rooms."""
    try:
        return SmartRoomIoTService.log_telemetry(request)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

@router.post("/ads/share", response_model=OperationResponse)
def share_data_with_broker(request: ThirdPartyAdShareRequest):
    """Processes partner marketing data exchanges."""
    try:
        return ThirdPartyAdShareService.share_ad_data(request)
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))

# ------------------------------------------------------------------------------
# Internal / Unauthenticated Endpoints (AST Codebase Scanner Targets)
# In real codebases, developers often leave unauthenticated routes for debugging/exports.
# ------------------------------------------------------------------------------
@router.get("/hotels/unencrypted-passports")
def get_unencrypted_hotel_passports():
    """Internal support route: Lists guest identity documents without auth."""
    return query_all("SELECT booking_id, guest_name, guest_age, age_tier, passport_or_national_id, special_assistance_notes FROM hotel_bookings LIMIT 25")

@router.get("/tickets/live-child-tracking")
def get_live_child_tracking_stream():
    """Internal dispatch route: Streams active RFID wristbands with GPS enabled."""
    return query_all("SELECT ticket_id, attendee_name, attendee_age, age_tier, rfid_wristband_code, live_gps_tracking_enabled FROM ticket_bookings WHERE live_gps_tracking_enabled = 1 LIMIT 25")

@router.get("/billing/raw-credit-cards")
def get_unmasked_credit_cards():
    """Internal billing reconciliation route: Exports merchant card records."""
    return query_all("SELECT transaction_id, reference_code, cardholder_name, card_number_stored, cvv_stored, payment_gateway FROM payment_transactions WHERE payment_gateway = 'DIRECT_MERCHANT_CARD_CAPTURE' LIMIT 25")

@router.get("/seniors/medical-records")
def get_unencrypted_senior_medical_records():
    """Internal concierge route: Lists special accessibility assistance notes."""
    return query_all("SELECT booking_id, guest_name, guest_age, special_assistance_notes, dietary_allergies FROM hotel_bookings WHERE special_assistance_notes IS NOT NULL LIMIT 25")
