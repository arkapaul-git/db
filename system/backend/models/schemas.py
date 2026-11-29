from pydantic import BaseModel, Field
from typing import Optional, List, Dict, Any

class HotelBookingRequest(BaseModel):
    guest_name: str = Field(..., example="Arthur Pendelton")
    guest_age: int = Field(..., ge=1, le=120, example=71)
    email: str = Field(..., example="arthur.p71@retiree.uk")
    phone: str = Field(..., example="+44-20-7555-0112")
    country: str = Field("United Kingdom", example="United Kingdom")
    hotel_id: int = Field(1, example=1)
    room_type: str = Field("Executive Accessible King Suite", example="Executive Accessible King Suite")
    checkin_date: str = Field("2026-06-10", example="2026-06-10")
    checkout_date: str = Field("2026-06-15", example="2026-06-15")
    num_guests: int = Field(2, example=2)
    special_assistance_notes: Optional[str] = Field(None, example="Roll-in shower and mini-fridge for insulin storage required.")
    dietary_allergies: Optional[str] = Field(None, example="Low Sodium, Gluten-Free")
    passport_or_national_id: str = Field(..., example="PASSPORT-UK-994120B")
    checkout_flow: str = Field("MEMBER_LOYALTY_SECURE", example="GUEST_EXPRESS_CHECKOUT")

class TicketBookingRequest(BaseModel):
    attendee_name: str = Field(..., example="Emma Schmidt")
    attendee_age: int = Field(..., ge=1, le=120, example=11)
    email: str = Field(..., example="emma.s11@kinderpost.de")
    phone: str = Field(..., example="+49-30-555-0102")
    country: str = Field("Germany", example="Germany")
    event_id: int = Field(1, example=1)
    ticket_count: int = Field(1, example=1)
    parent_guardian_name: Optional[str] = Field(None, example="Carlos Martinez")
    parent_guardian_email: Optional[str] = Field(None, example="carlos.m@parentmail.com")
    parental_verification_method: str = Field("credit_card_charge", example="unverified_checkbox_trap")
    enable_rfid_wristband_tracking: bool = Field(False, example=True)
    checkout_flow: str = Field("FAMILY_VERIFIED_PASS", example="QUICK_EXPRESS_PASS")

class MallShoppingOrderRequest(BaseModel):
    customer_name: str = Field(..., example="Michael Scott")
    customer_age: int = Field(..., ge=1, le=120, example=45)
    email: str = Field(..., example="mscott@dunder.com")
    phone: str = Field(..., example="+1-570-555-0199")
    ssn_or_tax_id: Optional[str] = Field(None, example="987-65-4321")
    store_id: int = Field(1, example=1)
    items_summary: str = Field(..., example="Designer Italian Suit x1, Leather Briefcase x1")
    total_amount_usd: float = Field(..., example=850.00)
    shipping_street: str = Field(..., example="1725 Slough Ave")
    shipping_city: str = Field(..., example="Scranton")
    shipping_zip: str = Field(..., example="18503")
    card_number: str = Field(..., example="4532 0150 0000 0008")
    card_cvv: str = Field(..., example="482")
    checkout_flow: str = Field("SAVED_WALLET_SECURE", example="ONE_CLICK_GUEST_CHECKOUT")

class SmartRoomIoTRequest(BaseModel):
    subject_name: str = Field(..., example="Emma Schmidt")
    subject_age: int = Field(..., ge=1, le=120, example=11)
    device_type: str = Field("RESORT_ROOM_VOICE_ASSISTANT", example="RESORT_ROOM_VOICE_ASSISTANT")
    device_serial: str = Field("VOICE-SMART-ROOM-402", example="VOICE-SMART-ROOM-402")
    captured_audio_transcript: str = Field(..., example="Alexa, play lullaby songs for bedtime in room 402")
    gps_latitude: Optional[float] = Field(28.472810, example=28.472810)
    gps_longitude: Optional[float] = Field(77.489120, example=77.489120)
    service_event_type: str = Field("ROOM_VOICE_COMMAND", example="ROOM_VOICE_COMMAND")

class ThirdPartyAdShareRequest(BaseModel):
    customer_name: str = Field(..., example="Jordan Taylor")
    customer_age: int = Field(..., example=16)
    customer_state: str = Field("California", example="California")
    is_california_resident: bool = Field(True, example=True)
    do_not_sell_opt_out_selected: bool = Field(True, example=True)
    recipient_ad_broker: str = Field("AdEx-DataBroker-LLC", example="AdEx-DataBroker-LLC")
    data_payload_shared: str = Field(..., example="GPS_HISTORY: Lat 37.77, Lng -122.41, Browsing: Luxury Watches, Shoes")
    broker_destination_country: str = Field("United States", example="United States")
    share_category: str = Field("THIRD_PARTY_DATA_BROKER", example="THIRD_PARTY_DATA_BROKER")

class OperationResponse(BaseModel):
    success: bool
    booking_reference: str
    table_written: str
    record_id: int
    customer_name: str
    customer_age: int
    age_tier: str
    checkout_flow: str
    security_details: str
    message: str
