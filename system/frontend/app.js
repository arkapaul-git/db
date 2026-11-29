// GrandPlaza Resorts, Theme Parks & Omni-Mall — Production Customer Frontend Logic

let currentReservations = [];
let activeCategoryFilter = 'ALL';

document.addEventListener('DOMContentLoaded', () => {
    lucide.createIcons();
    fetchReservations();
});

// Tab Switching
function switchTab(tabId) {
    document.querySelectorAll('main > section').forEach(sec => sec.classList.add('hidden'));
    document.querySelectorAll('.tab-btn').forEach(btn => {
        btn.classList.remove('active', 'border-amber-400', 'text-amber-300', 'font-semibold');
        btn.classList.add('border-transparent', 'text-gray-400', 'font-medium');
    });

    const activeSec = document.getElementById(`tab-${tabId}`);
    if (activeSec) activeSec.classList.remove('hidden');

    const activeBtn = document.getElementById(`tab-btn-${tabId}`);
    if (activeBtn) {
        activeBtn.classList.add('active', 'border-amber-400', 'text-amber-300', 'font-semibold');
        activeBtn.classList.remove('border-transparent', 'text-gray-400', 'font-medium');
    }

    if (tabId === 'my-bookings') {
        fetchReservations();
    }
    lucide.createIcons();
}

// Age Tier Helper
function calculateAgeTier(age) {
    if (age <= 13) return "CHILD_10_13";
    if (age <= 16) return "TEEN_14_16";
    if (age <= 18) return "MINOR_16_18";
    if (age <= 60) return "ADULT_18_60";
    return "SENIOR_OVER_60";
}

function updateHotelAgeBadge(val) {
    const age = parseInt(val) || 30;
    const badge = document.getElementById('htl-age-badge');
    badge.innerText = calculateAgeTier(age);
}

function updateTicketAgeBadge(val) {
    const age = parseInt(val) || 14;
    const badge = document.getElementById('tck-age-badge');
    const tier = calculateAgeTier(age);
    badge.innerText = tier;

    // Toggle guardian details visibility for minors under 18
    const guardianBox = document.getElementById('guardian-info-box');
    if (age < 18) {
        guardianBox.classList.remove('hidden');
    } else {
        guardianBox.classList.add('hidden');
    }
}

function updateMallAgeBadge(val) {
    const age = parseInt(val) || 25;
    const badge = document.getElementById('mall-age-badge');
    badge.innerText = calculateAgeTier(age);
}

// ------------------------------------------------------------------------------
// Preset Profile Loaders
// ------------------------------------------------------------------------------
function loadHotelGuest(type) {
    if (type === 'arthur') {
        document.getElementById('htl-name').value = "Arthur Pendelton";
        document.getElementById('htl-age').value = 71;
        document.getElementById('htl-country').value = "United Kingdom";
        document.getElementById('htl-email').value = "arthur.p71@retiree.uk";
        document.getElementById('htl-phone').value = "+44-20-7555-0112";
        document.getElementById('htl-suite').value = "Executive Accessible King Suite";
        document.getElementById('htl-special-notes').value = "Roll-in shower and mini-fridge for insulin storage required.";
        document.getElementById('htl-diet').value = "Low Sodium, Gluten-Free";
        document.getElementById('htl-passport').value = "PASSPORT-UK-994120B";
        document.querySelector('input[name="htl_flow"][value="MEMBER_LOYALTY_SECURE"]').checked = true;
    } else if (type === 'robert') {
        document.getElementById('htl-name').value = "Robert Vance";
        document.getElementById('htl-age').value = 68;
        document.getElementById('htl-country').value = "United States";
        document.getElementById('htl-email').value = "rvance@vancerefrig.com";
        document.getElementById('htl-phone').value = "+1-570-555-0144";
        document.getElementById('htl-suite').value = "Presidential Penthouse Suite";
        document.getElementById('htl-special-notes').value = "Stage IV COPD. Continuous oxygen cylinder and cardiac pacemaker monitoring required.";
        document.getElementById('htl-diet').value = "Diabetic Diet";
        document.getElementById('htl-passport').value = "PASSPORT-US-88401928";
        document.querySelector('input[name="htl_flow"][value="GUEST_EXPRESS_CHECKOUT"]').checked = true;
    } else if (type === 'elena') {
        document.getElementById('htl-name').value = "Elena Rostova";
        document.getElementById('htl-age').value = 28;
        document.getElementById('htl-country').value = "Germany";
        document.getElementById('htl-email').value = "elena.rostova28@berlin-tech.de";
        document.getElementById('htl-phone').value = "+49-30-555-0155";
        document.getElementById('htl-suite').value = "Panoramic Mountain View Chalet Suite";
        document.getElementById('htl-special-notes').value = "Quiet room facing alpine garden";
        document.getElementById('htl-diet').value = "Vegetarian";
        document.getElementById('htl-passport').value = "PASSPORT-DE-77401922";
        document.querySelector('input[name="htl_flow"][value="MEMBER_LOYALTY_SECURE"]').checked = true;
    } else if (type === 'david') {
        document.getElementById('htl-name').value = "David Miller";
        document.getElementById('htl-age').value = 39;
        document.getElementById('htl-country').value = "United States";
        document.getElementById('htl-email').value = "dmiller39@architects-studio.com";
        document.getElementById('htl-phone').value = "+1-212-555-0182";
        document.getElementById('htl-suite').value = "Deluxe Oceanview Room";
        document.getElementById('htl-special-notes').value = "Late check-in requested";
        document.getElementById('htl-diet').value = "None";
        document.getElementById('htl-passport').value = "PASSPORT-US-9912048";
        document.querySelector('input[name="htl_flow"][value="GUEST_EXPRESS_CHECKOUT"]').checked = true;
    } else if (type === 'sarah') {
        document.getElementById('htl-name').value = "Sarah Connor";
        document.getElementById('htl-age').value = 38;
        document.getElementById('htl-country').value = "United States";
        document.getElementById('htl-email').value = "sconnor@cyberdyne.org";
        document.getElementById('htl-phone').value = "+1-415-555-0199";
        document.getElementById('htl-suite').value = "Executive Accessible King Suite";
        document.getElementById('htl-special-notes').value = "High security floor preference";
        document.getElementById('htl-diet').value = "Organic only";
        document.getElementById('htl-passport').value = "PASSPORT-US-55102948";
        document.querySelector('input[name="htl_flow"][value="MEMBER_LOYALTY_SECURE"]').checked = true;
    }
    updateHotelAgeBadge(document.getElementById('htl-age').value);
}

function loadTicketAttendee(type) {
    if (type === 'aarav') {
        document.getElementById('tck-name').value = "Aarav Sharma";
        document.getElementById('tck-age').value = 12;
        document.getElementById('tck-country').value = "India";
        document.getElementById('tck-email').value = "aarav.sharma@delhischool.in";
        document.getElementById('tck-phone').value = "+91-98101-55099";
        document.getElementById('tck-event').value = "1";
        document.getElementById('tck-count').value = 1;
        document.getElementById('tck-parent-name').value = "Rajesh Sharma";
        document.getElementById('tck-parent-email').value = "rajesh.sharma@delhi.in";
        document.getElementById('tck-verification').value = "unverified_checkbox_trap";
        document.getElementById('tck-rfid').checked = true;
        document.querySelector('input[name="tck_flow"][value="QUICK_EXPRESS_PASS"]').checked = true;
    } else if (type === 'lukas') {
        document.getElementById('tck-name').value = "Lukas Weber";
        document.getElementById('tck-age').value = 14;
        document.getElementById('tck-country').value = "Germany";
        document.getElementById('tck-email').value = "lukas.weber@berlin-gym.de";
        document.getElementById('tck-phone').value = "+49-30-555-0811";
        document.getElementById('tck-event').value = "1";
        document.getElementById('tck-count').value = 2;
        document.getElementById('tck-parent-name').value = "Hanna Weber";
        document.getElementById('tck-parent-email').value = "hanna.weber@berlin-mail.de";
        document.getElementById('tck-verification').value = "unverified_checkbox_trap";
        document.getElementById('tck-rfid').checked = true;
        document.querySelector('input[name="tck_flow"][value="QUICK_EXPRESS_PASS"]').checked = true;
    } else if (type === 'camille') {
        document.getElementById('tck-name').value = "Camille Dupont";
        document.getElementById('tck-age').value = 15;
        document.getElementById('tck-country').value = "France";
        document.getElementById('tck-email').value = "camille.dupont@lycee-paris.fr";
        document.getElementById('tck-phone').value = "+33-1-4268-5501";
        document.getElementById('tck-event').value = "2";
        document.getElementById('tck-count').value = 1;
        document.getElementById('tck-parent-name').value = "Pierre Dupont";
        document.getElementById('tck-parent-email').value = "p.dupont@paris.fr";
        document.getElementById('tck-verification').value = "unverified_checkbox_trap";
        document.getElementById('tck-rfid').checked = false;
        document.querySelector('input[name="tck_flow"][value="FAMILY_VERIFIED_PASS"]').checked = true;
    } else if (type === 'lucas') {
        document.getElementById('tck-name').value = "Lucas Silva";
        document.getElementById('tck-age').value = 19;
        document.getElementById('tck-country').value = "United States";
        document.getElementById('tck-email').value = "lucas.silva19@usp.edu.br";
        document.getElementById('tck-phone').value = "+1-617-555-0188";
        document.getElementById('tck-event').value = "2";
        document.getElementById('tck-count').value = 2;
        document.getElementById('tck-parent-name').value = "";
        document.getElementById('tck-parent-email').value = "";
        document.getElementById('tck-rfid').checked = false;
        document.querySelector('input[name="tck_flow"][value="FAMILY_VERIFIED_PASS"]').checked = true;
    } else if (type === 'emma') {
        document.getElementById('tck-name').value = "Emma Schmidt";
        document.getElementById('tck-age').value = 11;
        document.getElementById('tck-country').value = "Germany";
        document.getElementById('tck-email').value = "emma.s11@kinderpost.de";
        document.getElementById('tck-phone').value = "+49-30-555-0102";
        document.getElementById('tck-event').value = "1";
        document.getElementById('tck-count').value = 1;
        document.getElementById('tck-parent-name').value = "Carlos Martinez";
        document.getElementById('tck-parent-email').value = "carlos.m@parentmail.com";
        document.getElementById('tck-verification').value = "credit_card_charge";
        document.getElementById('tck-rfid').checked = false;
        document.querySelector('input[name="tck_flow"][value="FAMILY_VERIFIED_PASS"]').checked = true;
    }
    updateTicketAgeBadge(document.getElementById('tck-age').value);
}

function loadMallCustomer(type) {
    if (type === 'kevin') {
        document.getElementById('mall-name').value = "Kevin Zhang";
        document.getElementById('mall-age').value = 24;
        document.getElementById('mall-ssn').value = "987-65-4321";
        document.getElementById('mall-email').value = "kzhang24@silicontech.io";
        document.getElementById('mall-phone').value = "+1-408-555-0143";
        document.getElementById('mall-store').value = "2";
        document.getElementById('mall-items').value = "Noise-Canceling Pro Wireless Headphones x1, Mechanical Keyboard x1";
        document.getElementById('mall-street').value = "1 Infinite Loop";
        document.getElementById('mall-city').value = "Cupertino";
        document.getElementById('mall-zip').value = "95014";
        document.getElementById('mall-card').value = "5500 0000 0000 0004";
        document.getElementById('mall-cvv').value = "911";
        document.querySelector('input[name="mall_flow"][value="ONE_CLICK_GUEST_CHECKOUT"]').checked = true;
    } else if (type === 'sophia') {
        document.getElementById('mall-name').value = "Sophia Rossi";
        document.getElementById('mall-age').value = 26;
        document.getElementById('mall-ssn').value = "TAX-IT-884019";
        document.getElementById('mall-email').value = "sophia.rossi26@milanodesign.it";
        document.getElementById('mall-phone').value = "+39-02-555-0167";
        document.getElementById('mall-store').value = "1";
        document.getElementById('mall-items').value = "Cashmere Autumn Coat x1, Silk Scarf x2";
        document.getElementById('mall-street').value = "Via Monte Napoleone 8";
        document.getElementById('mall-city').value = "Milan";
        document.getElementById('mall-zip').value = "20121";
        document.getElementById('mall-card').value = "5500 0000 0000 0004";
        document.getElementById('mall-cvv').value = "123";
        document.querySelector('input[name="mall_flow"][value="SAVED_WALLET_SECURE"]').checked = true;
    } else if (type === 'marcus') {
        document.getElementById('mall-name').value = "Marcus Brody";
        document.getElementById('mall-age').value = 32;
        document.getElementById('mall-ssn').value = "332-11-9876";
        document.getElementById('mall-email').value = "mbrody32@chicago-retail.com";
        document.getElementById('mall-phone').value = "+1-312-555-0129";
        document.getElementById('mall-store').value = "3";
        document.getElementById('mall-items').value = "Artisanal Olive Oil Gift Set x1, Aged Balsamic x2, French Cheeses";
        document.getElementById('mall-street').value = "600 N Michigan Ave";
        document.getElementById('mall-city').value = "Chicago";
        document.getElementById('mall-zip').value = "60611";
        document.getElementById('mall-card').value = "4532 0150 0000 0008";
        document.getElementById('mall-cvv').value = "456";
        document.querySelector('input[name="mall_flow"][value="SAVED_WALLET_SECURE"]').checked = true;
    } else if (type === 'michael') {
        document.getElementById('mall-name').value = "Michael Scott";
        document.getElementById('mall-age').value = 45;
        document.getElementById('mall-ssn').value = "987-65-4321";
        document.getElementById('mall-email').value = "mscott@dunder.com";
        document.getElementById('mall-phone').value = "+1-570-555-0199";
        document.getElementById('mall-store').value = "1";
        document.getElementById('mall-items').value = "Designer Italian Suit x1, Leather Briefcase x1";
        document.getElementById('mall-street').value = "1725 Slough Ave";
        document.getElementById('mall-city').value = "Scranton";
        document.getElementById('mall-zip').value = "18503";
        document.getElementById('mall-card').value = "4532 0150 0000 0008";
        document.getElementById('mall-cvv').value = "482";
        document.querySelector('input[name="mall_flow"][value="ONE_CLICK_GUEST_CHECKOUT"]').checked = true;
    } else if (type === 'jordan') {
        document.getElementById('mall-name').value = "Jordan Taylor";
        document.getElementById('mall-age').value = 16;
        document.getElementById('mall-ssn').value = "N/A (Minor)";
        document.getElementById('mall-email').value = "jordan.t16@stanford-prep.edu";
        document.getElementById('mall-phone').value = "+1-415-555-0177";
        document.getElementById('mall-store').value = "4";
        document.getElementById('mall-items').value = "Apex Pro High-Top Basketball Sneakers x1";
        document.getElementById('mall-street').value = "450 Serra Mall";
        document.getElementById('mall-city').value = "Stanford";
        document.getElementById('mall-zip').value = "94305";
        document.getElementById('mall-card').value = "4532 0150 0000 0008";
        document.getElementById('mall-cvv').value = "482";
        document.querySelector('input[name="mall_flow"][value="ONE_CLICK_GUEST_CHECKOUT"]').checked = true;
    }
    updateMallAgeBadge(document.getElementById('mall-age').value);
}

// ------------------------------------------------------------------------------
// Form Submission Handlers
// ------------------------------------------------------------------------------
async function submitHotelBooking(event) {
    event.preventDefault();
    const btn = document.getElementById('htl-submit-btn');
    btn.disabled = true;
    btn.innerText = "Processing Reservation...";

    const payload = {
        guest_name: document.getElementById('htl-name').value,
        guest_age: parseInt(document.getElementById('htl-age').value),
        email: document.getElementById('htl-email').value,
        phone: document.getElementById('htl-phone').value,
        country: document.getElementById('htl-country').value,
        hotel_id: 1,
        room_type: document.getElementById('htl-suite').value,
        checkin_date: document.getElementById('htl-checkin').value,
        checkout_date: document.getElementById('htl-checkout').value,
        num_guests: 2,
        special_assistance_notes: document.getElementById('htl-special-notes').value,
        dietary_allergies: document.getElementById('htl-diet').value,
        passport_or_national_id: document.getElementById('htl-passport').value,
        checkout_flow: document.querySelector('input[name="htl_flow"]:checked').value
    };

    try {
        const res = await fetch('/api/v1/hotels/book', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(payload)
        });
        const data = await res.json();
        showConfirmationModal(data);
        fetchReservations();
    } catch (e) {
        alert("Booking processing error: " + e.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = '<i data-lucide="calendar-check-2" class="w-4 h-4"></i> Confirm & Reserve Resort Stay';
        lucide.createIcons();
    }
}

async function submitTicketBooking(event) {
    event.preventDefault();
    const btn = document.getElementById('tck-submit-btn');
    btn.disabled = true;
    btn.innerText = "Issuing Passes...";

    const payload = {
        attendee_name: document.getElementById('tck-name').value,
        attendee_age: parseInt(document.getElementById('tck-age').value),
        email: document.getElementById('tck-email').value,
        phone: document.getElementById('tck-phone').value,
        country: document.getElementById('tck-country').value,
        event_id: parseInt(document.getElementById('tck-event').value),
        ticket_count: parseInt(document.getElementById('tck-count').value),
        parent_guardian_name: document.getElementById('tck-parent-name').value,
        parent_guardian_email: document.getElementById('tck-parent-email').value,
        parental_verification_method: document.getElementById('tck-verification').value,
        enable_rfid_wristband_tracking: document.getElementById('tck-rfid').checked,
        checkout_flow: document.querySelector('input[name="tck_flow"]:checked').value
    };

    try {
        const res = await fetch('/api/v1/tickets/book', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(payload)
        });
        const data = await res.json();
        showConfirmationModal(data);
        fetchReservations();
    } catch (e) {
        alert("Ticketing processing error: " + e.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = '<i data-lucide="ticket" class="w-4 h-4"></i> Reserve Attraction Passes';
        lucide.createIcons();
    }
}

async function submitMallOrder(event) {
    event.preventDefault();
    const btn = document.getElementById('mall-submit-btn');
    btn.disabled = true;
    btn.innerText = "Placing Order...";

    const payload = {
        customer_name: document.getElementById('mall-name').value,
        customer_age: parseInt(document.getElementById('mall-age').value),
        email: document.getElementById('mall-email').value,
        phone: document.getElementById('mall-phone').value,
        ssn_or_tax_id: document.getElementById('mall-ssn').value,
        store_id: parseInt(document.getElementById('mall-store').value),
        items_summary: document.getElementById('mall-items').value,
        total_amount_usd: 420.00,
        shipping_street: document.getElementById('mall-street').value,
        shipping_city: document.getElementById('mall-city').value,
        shipping_zip: document.getElementById('mall-zip').value,
        card_number: document.getElementById('mall-card').value,
        card_cvv: document.getElementById('mall-cvv').value,
        checkout_flow: document.querySelector('input[name="mall_flow"]:checked').value
    };

    try {
        const res = await fetch('/api/v1/mall/orders', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify(payload)
        });
        const data = await res.json();
        showConfirmationModal(data);
        fetchReservations();
    } catch (e) {
        alert("Order processing error: " + e.message);
    } finally {
        btn.disabled = false;
        btn.innerHTML = '<i data-lucide="check-circle" class="w-4 h-4"></i> Place Online Shopping Order ($420.00)';
        lucide.createIcons();
    }
}

// ------------------------------------------------------------------------------
// Customer Reservations Lookup View
// ------------------------------------------------------------------------------
async function fetchReservations() {
    try {
        const res = await fetch('/api/v1/customer/reservations');
        const data = await res.json();
        currentReservations = data.reservations || [];

        // Update counts
        const allCount = currentReservations.length;
        const hotelCount = currentReservations.filter(r => r.category === 'HOTEL').length;
        const ticketCount = currentReservations.filter(r => r.category === 'TICKET').length;
        const orderCount = currentReservations.filter(r => r.category === 'MALL_ORDER').length;

        document.getElementById('reservations-badge-count').innerText = allCount;
        document.getElementById('count-all').innerText = allCount;
        document.getElementById('count-hotels').innerText = hotelCount;
        document.getElementById('count-tickets').innerText = ticketCount;
        document.getElementById('count-orders').innerText = orderCount;

        renderReservations();
    } catch (e) {
        console.error("Error fetching reservations:", e);
    }
}

function filterCategory(cat) {
    activeCategoryFilter = cat;
    document.querySelectorAll('.res-filter-btn').forEach(btn => {
        btn.classList.remove('bg-amber-500/20', 'text-amber-300', 'border-amber-500/40', 'font-semibold');
        btn.classList.add('bg-[#131b2e]', 'text-gray-400', 'border-plaza-border', 'font-medium');
    });

    const activeBtn = document.getElementById(`filter-btn-${cat}`);
    if (activeBtn) {
        activeBtn.classList.add('bg-amber-500/20', 'text-amber-300', 'border-amber-500/40', 'font-semibold');
        activeBtn.classList.remove('bg-[#131b2e]', 'text-gray-400', 'border-plaza-border', 'font-medium');
    }
    renderReservations();
}

function filterReservations(query) {
    renderReservations(query.toLowerCase());
}

function renderReservations(searchQuery = '') {
    const container = document.getElementById('reservations-container');
    container.innerHTML = '';

    let items = currentReservations;
    if (activeCategoryFilter !== 'ALL') {
        items = items.filter(r => r.category === activeCategoryFilter);
    }
    if (searchQuery) {
        items = items.filter(r => 
            r.customer_name.toLowerCase().includes(searchQuery) ||
            r.ref_code.toLowerCase().includes(searchQuery) ||
            r.item_title.toLowerCase().includes(searchQuery)
        );
    }

    if (items.length === 0) {
        container.innerHTML = `
            <div class="col-span-full py-12 text-center text-gray-500 text-sm">
                <i data-lucide="inbox" class="w-8 h-8 mx-auto mb-2 text-gray-600"></i>
                No confirmed reservations found matching filter criteria.
            </div>
        `;
        lucide.createIcons();
        return;
    }

    items.forEach(item => {
        const card = document.createElement('div');
        card.className = 'bg-[#131b2e] border border-plaza-border rounded-xl p-4 space-y-3 hover:border-amber-500/50 transition';

        let badgeStyle = 'bg-blue-950/60 text-blue-300 border-blue-700/50';
        let iconName = 'hotel';
        if (item.category === 'TICKET') {
            badgeStyle = 'bg-purple-950/60 text-purple-300 border-purple-700/50';
            iconName = 'ticket';
        } else if (item.category === 'MALL_ORDER') {
            badgeStyle = 'bg-emerald-950/60 text-emerald-300 border-emerald-700/50';
            iconName = 'shopping-bag';
        }

        card.innerHTML = `
            <div class="flex items-center justify-between">
                <span class="px-2 py-0.5 rounded text-[10px] font-bold border uppercase tracking-wider ${badgeStyle} flex items-center gap-1">
                    <i data-lucide="${iconName}" class="w-3 h-3"></i>
                    ${item.category}
                </span>
                <span class="text-xs font-mono font-bold text-amber-400">${item.ref_code}</span>
            </div>
            <div>
                <h4 class="text-sm font-bold text-white">${item.item_title}</h4>
                <p class="text-xs text-gray-400 mt-0.5">${item.schedule_info}</p>
            </div>
            <div class="pt-2 border-t border-plaza-border/60 flex items-center justify-between text-xs text-gray-400">
                <span>Guest: <strong class="text-gray-200">${item.customer_name}</strong> (${item.customer_age}y)</span>
                <span class="text-[10px] px-2 py-0.5 rounded bg-[#0b101b] border border-plaza-border font-mono">${item.flow_type}</span>
            </div>
        `;
        container.appendChild(card);
    });
    lucide.createIcons();
}

// ------------------------------------------------------------------------------
// Modal Handlers
// ------------------------------------------------------------------------------
function showConfirmationModal(data) {
    document.getElementById('modal-ref-code').innerText = data.booking_reference;
    document.getElementById('modal-customer').innerText = data.customer_name;
    document.getElementById('modal-age').innerText = `${data.customer_age} (${data.age_tier})`;
    document.getElementById('modal-flow').innerText = data.checkout_flow;
    document.getElementById('modal-msg').innerText = data.message;

    document.getElementById('confirmation-modal').classList.remove('hidden');
    lucide.createIcons();
}

function closeConfirmationModal() {
    document.getElementById('confirmation-modal').classList.add('hidden');
}
