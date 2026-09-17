#!/usr/bin/env python3
"""
==============================================================================
MySQL Data Seeding Script
Creates an e-commerce database with 10 relational tables and ~1,000+ records.
Can run in two ways:
  1. Direct DB insertion (requires running MySQL server and pymysql)
  2. SQL export mode (generates standalone `seed_data.sql` without DB connection)
==============================================================================
"""

import os
import sys
import random
import argparse
from datetime import datetime, timedelta

# Ensure UTF-8 output encoding on Windows consoles
if sys.stdout.encoding != 'utf-8':
    try:
        sys.stdout.reconfigure(encoding='utf-8', errors='replace')
        sys.stderr.reconfigure(encoding='utf-8', errors='replace')
    except AttributeError:
        pass

# Try loading .env if python-dotenv is present, otherwise parse manually if .env exists
def load_env_file(filepath=".env"):
    if not os.path.exists(filepath):
        return
    try:
        with open(filepath, "r", encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if not line or line.startswith("#") or "=" not in line:
                    continue
                key, val = line.split("=", 1)
                key = key.strip()
                val = val.strip().strip("'\"")
                if key not in os.environ:
                    os.environ[key] = val
    except Exception as e:
        print(f"[WARN] Could not read .env file: {e}")

load_env_file()

# ----------------------------------------------------------------------
# Realistic Mock Data Pools
# ----------------------------------------------------------------------
FIRST_NAMES = [
    "James", "Mary", "John", "Patricia", "Robert", "Jennifer", "Michael", "Linda",
    "William", "Elizabeth", "David", "Barbara", "Richard", "Susan", "Joseph", "Jessica",
    "Thomas", "Sarah", "Charles", "Karen", "Christopher", "Nancy", "Daniel", "Lisa",
    "Matthew", "Betty", "Anthony", "Margaret", "Mark", "Sandra", "Donald", "Ashley",
    "Steven", "Kimberly", "Paul", "Emily", "Andrew", "Donna", "Joshua", "Michelle",
    "Kenneth", "Dorothy", "Kevin", "Carol", "Brian", "Amanda", "George", "Melissa",
    "Edward", "Deborah", "Ronald", "Stephanie", "Timothy", "Rebecca", "Jason", "Sharon",
    "Jeffrey", "Laura", "Ryan", "Cynthia", "Jacob", "Kathleen", "Gary", "Amy",
    "Nicholas", "Shirley", "Eric", "Angela", "Jonathan", "Helen", "Stephen", "Anna",
    "Larry", "Brenda", "Justin", "Pamela", "Scott", "Nicole", "Brandon", "Emma",
    "Benjamin", "Samantha", "Samuel", "Katherine", "Gregory", "Christine", "Frank", "Debra",
    "Alexander", "Rachel", "Raymond", "Catherine", "Patrick", "Carolyn", "Jack", "Janet",
    "Dennis", "Ruth", "Jerry", "Maria", "Tyler", "Heather", "Aaron", "Diane"
]

LAST_NAMES = [
    "Smith", "Johnson", "Williams", "Brown", "Jones", "Garcia", "Miller", "Davis",
    "Rodriguez", "Martinez", "Hernandez", "Lopez", "Gonzalez", "Wilson", "Anderson", "Thomas",
    "Taylor", "Moore", "Jackson", "Martin", "Lee", "Perez", "Thompson", "White",
    "Harris", "Sanchez", "Clark", "Ramirez", "Lewis", "Robinson", "Walker", "Young",
    "Allen", "King", "Wright", "Scott", "Torres", "Nguyen", "Hill", "Flores",
    "Green", "Adams", "Nelson", "Baker", "Hall", "Rivera", "Campbell", "Mitchell",
    "Carter", "Roberts", "Gomez", "Phillips", "Evans", "Turner", "Diaz", "Parker",
    "Cruz", "Edwards", "Collins", "Reyes", "Stewart", "Morris", "Morales", "Murphy",
    "Cook", "Rogers", "Gutierrez", "Ortiz", "Morgan", "Cooper", "Peterson", "Bailey",
    "Reed", "Kelly", "Howard", "Ramos", "Kim", "Cox", "Ward", "Richardson",
    "Watson", "Brooks", "Chavez", "Wood", "James", "Bennett", "Mendoza", "Gray"
]

EMAIL_DOMAINS = [
    "gmail.com", "outlook.com", "yahoo.com", "proton.me", "icloud.com",
    "mailhub.org", "techcorp.net", "innovate.io", "globalservices.com"
]

CITIES_DATA = [
    ("New York", "NY", "10001", "United States"),
    ("Los Angeles", "CA", "90001", "United States"),
    ("Chicago", "IL", "60601", "United States"),
    ("Houston", "TX", "77001", "United States"),
    ("Phoenix", "AZ", "85001", "United States"),
    ("Philadelphia", "PA", "19101", "United States"),
    ("San Antonio", "TX", "78201", "United States"),
    ("San Diego", "CA", "92101", "United States"),
    ("Dallas", "TX", "75201", "United States"),
    ("San Jose", "CA", "95101", "United States"),
    ("Austin", "TX", "78701", "United States"),
    ("Jacksonville", "FL", "32099", "United States"),
    ("Seattle", "WA", "98101", "United States"),
    ("Denver", "CO", "80201", "United States"),
    ("Boston", "MA", "02101", "United States"),
    ("Miami", "FL", "33101", "United States"),
    ("Atlanta", "GA", "30301", "United States"),
    ("Portland", "OR", "97201", "United States"),
    ("Toronto", "ON", "M5H 2N2", "Canada"),
    ("Vancouver", "BC", "V6B 1A1", "Canada"),
    ("London", "ENG", "EC1A 1BB", "United Kingdom"),
    ("Manchester", "ENG", "M1 1AE", "United Kingdom"),
    ("Sydney", "NSW", "2000", "Australia"),
    ("Melbourne", "VIC", "3000", "Australia")
]

STREET_NAMES = [
    "Oak Street", "Maple Avenue", "Pine Street", "Cedar Road", "Elm Street",
    "Washington Boulevard", "Lakeview Drive", "Highland Avenue", "Sunset Boulevard",
    "Market Street", "Broadway", "Main Street", "Chestnut Way", "Walnut Street",
    "Park Avenue", "River Road", "Meadow Lane", "Springfield Drive", "Madison Avenue",
    "Lexington Road", "Greenfield Street", "Crestwood Avenue", "Heritage Way"
]

DEPARTMENTS = [
    ("DEP-ELEC", "Electronics & Gadgets", "Consumer electronics, personal devices, audio, smart gear"),
    ("DEP-COMP", "Computers & Peripherals", "Laptops, desktops, displays, PC components, and accessories"),
    ("DEP-HOME", "Home & Kitchen", "Appliances, cookware, furnishings, decor, and dining"),
    ("DEP-FASH", "Fashion & Apparel", "Men's, women's, and children's apparel, shoes, and jewelry"),
    ("DEP-BEAU", "Beauty & Personal Care", "Skincare, haircare, grooming, cosmetics, and wellness"),
    ("DEP-SPRT", "Sports & Outdoors", "Fitness gear, outdoor recreation, athletic wear, and camping"),
    ("DEP-BOOK", "Books & Stationery", "Books, journals, office supplies, art materials"),
    ("DEP-AUTO", "Automotive & Tools", "Vehicle accessories, car care, diagnostic equipment, power tools"),
    ("DEP-TOYS", "Toys & Games", "Board games, educational toys, puzzles, collectible figures"),
    ("DEP-HLTH", "Health & Nutrition", "Vitamins, protein supplements, medical supplies, healthy foods")
]

CATEGORIES_BY_DEPT = {
    "DEP-ELEC": [
        ("Smartphones & Mobiles", "smartphones-mobiles", "Flagship and budget smart smartphones"),
        ("Audio & Headphones", "audio-headphones", "Wireless earbuds, noise-canceling headphones, soundbars"),
        ("Smart Home Devices", "smart-home", "Smart plugs, thermostats, security cameras, assistants")
    ],
    "DEP-COMP": [
        ("Laptops & Ultrabooks", "laptops-ultrabooks", "Productivity, ultralight, and gaming laptops"),
        ("Monitors & Displays", "monitors-displays", "4K, curved, gaming, and ergonomic monitors"),
        ("Keyboards & Mice", "keyboards-mice", "Mechanical keyboards, precision mice, and desk accessories")
    ],
    "DEP-HOME": [
        ("Kitchen Appliances", "kitchen-appliances", "Coffee makers, blenders, air fryers, toaster ovens"),
        ("Cookware & Bakeware", "cookware-bakeware", "Cast iron skillets, non-stick sets, knife blocks"),
        ("Home Decor & Lighting", "home-decor-lighting", "Lamps, wall art, vases, rugs, and ambient lighting")
    ],
    "DEP-FASH": [
        ("Men's Apparel", "mens-apparel", "Shirts, jackets, denim, suits, and activewear"),
        ("Women's Apparel", "womens-apparel", "Dresses, outerwear, tops, skirts, and activewear"),
        ("Footwear", "footwear", "Sneakers, boots, running shoes, loafers, sandals")
    ],
    "DEP-BEAU": [
        ("Skincare Essentials", "skincare-essentials", "Serums, moisturizers, cleansers, and sunscreen"),
        ("Hair Care & Styling", "hair-care-styling", "Shampoos, conditioners, styling clay, dryers"),
        ("Fragrances & Perfumes", "fragrances-perfumes", "Eau de parfum, cologne, mist, body sprays")
    ],
    "DEP-SPRT": [
        ("Fitness Equipment", "fitness-equipment", "Dumbbells, resistance bands, yoga mats, kettlebells"),
        ("Outdoor & Camping", "outdoor-camping", "Tents, sleeping bags, backpacks, lanterns, hydration"),
        ("Athletic Apparel", "athletic-apparel", "Moisture-wicking tops, shorts, compression tights")
    ],
    "DEP-BOOK": [
        ("Technology & Science", "tech-science-books", "Programming, machine learning, physics, design"),
        ("Fiction & Literature", "fiction-literature", "Sci-fi, mysteries, contemporary thrillers"),
        ("Planners & Notebooks", "planners-notebooks", "Bullet journals, fountain pens, desk organizers")
    ],
    "DEP-AUTO": [
        ("Car Electronics & Audio", "car-electronics", "Dashcams, GPS navigators, Bluetooth transmitters"),
        ("Car Care & Detailing", "car-care-detailing", "Ceramic coating, microfibers, foam cannons"),
        ("Hand & Power Tools", "hand-power-tools", "Socket sets, cordless drills, torque wrenches")
    ],
    "DEP-TOYS": [
        ("Board Games & Strategy", "board-games-strategy", "Tabletop games, card games, family strategy"),
        ("Building Sets & Blocks", "building-sets", "Modular architectural sets, engineering kits"),
        ("Action Figures & Models", "action-figures", "Collectible vinyl figures, scale models")
    ],
    "DEP-HLTH": [
        ("Vitamins & Supplements", "vitamins-supplements", "Multivitamins, Omega-3 fish oil, Vitamin D3"),
        ("Sports Nutrition", "sports-nutrition", "Whey protein isolate, creatine, electrolyte hydration"),
        ("Personal Diagnostics", "personal-diagnostics", "Blood pressure monitors, smart scales, thermometers")
    ]
}

SUPPLIERS_DATA = [
    ("Apex Global Logistics", "Marcus Vance", "marcus.v@apexlogistics.com", "+1-415-555-0192", "United States", "San Francisco"),
    ("Nordic Hardware AS", "Astrid Lindholm", "astrid@nordichw.no", "+47-22-555-0144", "Norway", "Oslo"),
    ("Zenith Components Ltd", "David Tanaka", "d.tanaka@zenithcomp.co.jp", "+81-3-555-0182", "Japan", "Tokyo"),
    ("Cascade Industrial Supplies", "Sarah Higgins", "orders@cascadeindustrial.com", "+1-206-555-0111", "United States", "Seattle"),
    ("Bavaria Precision Tech", "Hans Gruber", "h.gruber@bavariapr.de", "+49-89-555-0199", "Germany", "Munich"),
    ("Solstice Apparel Works", "Elena Rostova", "elena@solsticeapparel.com", "+1-212-555-0178", "United States", "New York"),
    ("Shenzhen Horizon Micro", "Wei Chen", "wei.chen@hzmicro.cn", "+86-755-555-0133", "China", "Shenzhen"),
    ("Alpine Outdoor Innovations", "Lukas Meyer", "lukas@alpineinnovations.ch", "+41-22-555-0176", "Switzerland", "Geneva"),
    ("Atlas Publishing & Media", "Rachel Green", "contact@atlasmedia.co.uk", "+44-20-555-0155", "United Kingdom", "London"),
    ("PureNature Organics", "Oliver Scott", "oliver@purenature.com", "+1-512-555-0149", "United States", "Austin"),
    ("Quantum Audio Labs", "Julian Weber", "j.weber@quantumaudio.de", "+49-30-555-0188", "Germany", "Berlin"),
    ("Pacific Rim Electronics", "Mei-Ling Ho", "sales@pacrimelec.tw", "+886-2-555-0122", "Taiwan", "Taipei"),
    ("Terra Verde Kitchenware", "Matteo Rossi", "m.rossi@terraverdecook.it", "+39-02-555-0191", "Italy", "Milan"),
    ("Velocity Sports Tech", "Kieran Byrne", "kieran@velocitysport.ie", "+353-1-555-0137", "Ireland", "Dublin"),
    ("Vanguard Security Systems", "Carl Bennett", "carl@vanguardsec.com", "+1-312-555-0164", "United States", "Chicago"),
    ("Silk & Wool Artisans", "Amara Sen", "amara@silkwool.in", "+91-11-555-0183", "India", "New Delhi"),
    ("Nexus Display Solutions", "Klaus Fischer", "klaus@nexusdisplays.at", "+43-1-555-0142", "Austria", "Vienna"),
    ("AeroPrecision Tools", "Liam O'Connor", "loconnor@aeroprecision.com", "+1-617-555-0152", "United States", "Boston"),
    ("OmniCare Formulations", "Sophie Martin", "smartin@omnicarehealth.fr", "+33-1-555-0161", "France", "Paris"),
    ("Polaris Gaming Gear", "Henrik Larsson", "henrik@polarisgear.se", "+46-8-555-0139", "Sweden", "Stockholm"),
    ("Nova Sound Systems", "Arthur Pendelton", "arthur@novasounds.com", "+1-213-555-0177", "United States", "Los Angeles"),
    ("BioLife Essentials", "Maya Patel", "maya.patel@biolife.co.uk", "+44-161-555-0128", "United Kingdom", "Manchester"),
    ("Apex Robotics & Toys", "Kenji Sato", "kenji@apexrobotics.jp", "+81-6-555-0119", "Japan", "Osaka"),
    ("Highland Textile Mills", "Fiona MacLeod", "fiona@highlandtextile.co.uk", "+44-131-555-0194", "United Kingdom", "Edinburgh"),
    ("Solvent Auto Accessories", "Carlos Morales", "carlos@solventauto.com", "+1-305-555-0168", "United States", "Miami")
]

PRODUCT_TEMPLATES = [
    # Electronics
    ("Apex Pro Smart Phone 5G (128GB)", "Next-generation OLED display with rapid charge and pro triple camera array.", 799.99, 450.00),
    ("Apex Ultra Max Smart Phone (256GB)", "Edge-to-edge titanium frame, satellite SOS, 120Hz dynamic refresh rate.", 1099.99, 620.00),
    ("EchoWave True Wireless Earbuds", "Active noise cancellation, transparency mode, and 36-hour charging case.", 129.99, 52.00),
    ("Quantum Sound ANC Over-Ear Headphones", "Hi-Res spatial audio, custom EQ, ultra-plush memory foam ear cups.", 249.99, 110.00),
    ("Aura Smart Speaker & Voice Hub", "Rich acoustic sound with built-in voice assistant and smart hub connectivity.", 89.99, 38.00),
    ("Guardian 2K Smart Home Security Camera", "Night vision, two-way audio, cloud storage, motion auto-tracking.", 79.99, 32.00),
    # Computers
    ("Zenith Horizon 15.6-inch Ultrabook", "Intel Core i7, 16GB RAM, 512GB NVMe SSD, aluminum slim chassis.", 949.99, 610.00),
    ("Zenith Titan 17-inch Gaming Laptop", "RTX 4070 GPU, AMD Ryzen 9, 32GB RAM, 240Hz QHD display.", 1799.99, 1250.00),
    ("SpectraView 27-inch 4K IPS Monitor", "99% sRGB color accuracy, USB-C 65W power delivery, ergonomic tilt stand.", 349.99, 210.00),
    ("Vortex Ultra-Wide 34-inch Curved Display", "144Hz 1ms response time, HDR400, panoramic gaming immersive view.", 499.99, 310.00),
    ("Keystone Pro Mechanical Keyboard", "Hot-swappable tactile switches, RGB per-key backlighting, PBT double-shot keys.", 119.99, 54.00),
    ("Precision glide Ergonomic Wireless Mouse", "Dual Bluetooth/2.4G connection, silent optical switches, 4000 DPI sensor.", 49.99, 21.00),
    # Home & Kitchen
    ("Barista Express Espresso Machine", "15-bar Italian pump, integrated conical burr grinder, manual microfoam wand.", 599.99, 320.00),
    ("TurboVortex Digital Air Fryer 6Qt", "8 one-touch cooking presets, rapid air circulation, dishwasher-safe basket.", 99.99, 45.00),
    ("ChefMaster 5-Ply Stainless Steel Pan", "Even heat distribution, oven-safe up to 500F, stay-cool ergonomic handle.", 69.99, 28.00),
    ("Cast Iron 6-Quart Dutch Oven", "Enameled exterior with cast iron heat retention, perfect for braising and baking.", 89.99, 39.00),
    ("Lumina Dimmable Arc Floor Lamp", "Brushed brass finish, heavy marble base, warm amber LED vintage bulb included.", 149.99, 65.00),
    ("Minimalist Geometric Handwoven Rug (5x7)", "100% natural wool, stain-resistant fibers, modern Scandinavian geometric motif.", 189.99, 85.00),
    # Fashion
    ("Merino Wool Crewneck Sweater", "Extra-fine breathable merino wool, thermo-regulating and ultra-soft feel.", 79.99, 32.00),
    ("Classic Raw Denim Selvedge Jeans", "13.5oz Japanese selvedge cotton, tailored straight fit, copper rivets.", 119.99, 48.00),
    ("Waterproof All-Weather Trench Coat", "Durable water-repellent shell, detachable hood, belted waist silhouette.", 169.99, 72.00),
    ("Silk-Blend Evening Slip Dress", "Bias-cut lustrous silk drape, adjustable criss-cross straps, side slit.", 139.99, 55.00),
    ("Velocity Performance Running Shoes", "Carbon composite plate, nitrogen-infused responsive foam, breathable mesh.", 149.99, 60.00),
    ("Heritage Leather Chelsea Boots", "Full-grain calfskin leather, Goodyear welted sole, elastic side gussets.", 199.99, 88.00),
    # Beauty
    ("HydraGlow Hyaluronic Acid Serum", "Triple-weight molecular hyaluronic complex, intensely plumps and hydrates.", 34.99, 11.50),
    ("Radiance Vitamin C Brightening Cream", "15% stabilized L-Ascorbic acid with ferulic acid, fades dark spots and evens tone.", 44.99, 15.00),
    ("Botanical Repair Restorative Hair Mask", "Plant-based lipids, argan oil, strengthens damaged and color-treated hair.", 28.99, 9.50),
    ("Santal Noir Eau de Parfum (100ml)", "Rich sandalwood, cardamom, violet leaves, and smoky cedarwood base notes.", 89.99, 28.00),
    # Sports & Outdoors
    ("Adjustable Dial Dumbbell Set (5-52 lbs)", "Rapid weight adjustment mechanism with durable anti-slip rubber knurling.", 299.99, 140.00),
    ("Pro-Grip High Density Yoga Mat", "6mm cushioned natural tree rubber with alignment laser-etched guidelines.", 59.99, 22.00),
    ("SummitTrail 3-Season 2-Person Tent", "Aluminum poles, 3000mm waterproof rainfly, dual vestibule gear storage.", 199.99, 90.00),
    ("Nomad 45L Tactical Travel Backpack", "MOLLE webbing, waterproof 1000D Cordura nylon, padded laptop compartment.", 109.99, 45.00),
    # Books & Stationery
    ("Designing Data-Intensive Applications", "Comprehensive guide to reliable, scalable, and maintainable systems.", 49.99, 22.00),
    ("Clean Architecture: Craftsman's Guide", "Software structure and design principles by Robert C. Martin.", 39.99, 18.00),
    ("Hardcover Dot-Grid Bullet Journal (160gsm)", "Fountain-pen friendly bleeding-resistant paper, numbered pages, dual ribbon.", 24.99, 8.00),
    ("Brass Precision Fountain Pen (Fine Nib)", "Solid machined brass construction with converter and stainless steel German nib.", 45.99, 17.00),
    # Auto & Tools
    ("4K Dual Front and Rear Dash Camera", "Sony Starvis sensor, built-in GPS Wi-Fi, supercapacitor heat tolerance.", 139.99, 58.00),
    ("Cordless Compact Impact Driver 20V", "Brushless motor delivering 1800 in-lbs torque with two 2.0Ah lithium batteries.", 129.99, 62.00),
    ("Professional 108-Piece Mechanics Tool Set", "Chrome vanadium steel ratchets, extensions, and standard/metric sockets.", 99.99, 44.00),
    ("Foam Cannon Pressure Washer Gun Kit", "Thick snow foam brass manifold with 5 quick-connect spray nozzle tips.", 39.99, 14.00),
    # Toys & Games
    ("Settlers of the Realm Strategy Board Game", "Award-winning resource trading, route building, and empire expansion game.", 49.99, 21.00),
    ("Galactic Explorers Modular Model Kit", "1250-piece precision snap-fit building bricks with functional motorized landing gear.", 89.99, 36.00),
    ("Classic Handcrafted Wooden Chess Set", "Carved Staunton chessmen, weighted felt bottoms, magnetic folding walnut board.", 59.99, 24.00),
    # Health & Nutrition
    ("Daily Comprehensive Men's Multivitamin", "Active methylated B-vitamins, minerals, antioxidants, and digestive enzymes.", 29.99, 9.50),
    ("Daily Comprehensive Women's Multivitamin", "Iron, folate, biotin, cranberry extract, and immune support botanicals.", 29.99, 9.50),
    ("Ultra-Pure Grass-Fed Whey Isolate (2.2 lbs)", "27g protein per scoop, zero added sugar, cold-filtered chocolate fudge flavor.", 54.99, 24.00),
    ("Smart Arm Blood Pressure Monitor", "Bluetooth sync to mobile app, irregular heartbeat detection, OLED readout.", 49.99, 19.00)
]

REVIEW_TEMPLATES = [
    (5, "Absolutely top tier quality!", "This exceeded my expectations in every way. Build quality is solid, looks elegant, and performs exactly as advertised."),
    (5, "Outstanding product, worth every single penny", "I did a lot of research before buying this and I could not be happier. Highly recommended to anyone on the fence."),
    (4, "Great product with minor room for improvement", "Very satisfied overall. Does its job effectively. The instructions could have been slightly clearer, but easy enough."),
    (4, "Solid build and dependable performance", "Good quality materials, arrived fast and nicely packaged. Will definitely consider buying from this brand again."),
    (3, "Decent value, does what it says", "It is okay for the price point. Nothing revolutionary, but it handles daily tasks without major issues."),
    (2, "Did not quite meet my expectations", "The specs sounded better than the real-world performance. Customer service was responsive, but product fell short."),
    (1, "Disappointed with quality control", "Had issues shortly after unboxing. Requested a replacement or refund.")
]

# ----------------------------------------------------------------------
# Generator Functions
# ----------------------------------------------------------------------
def generate_seed_dataset():
    """Generates a complete relational database dataset in memory (~1,405 records)."""
    random.seed(42)  # Deterministic seed for reproducible testing

    dataset = {
        "departments": [],
        "categories": [],
        "suppliers": [],
        "products": [],
        "customers": [],
        "customer_addresses": [],
        "orders": [],
        "order_items": [],
        "payments": [],
        "product_reviews": []
    }

    # 1. Departments (10 rows)
    for idx, (code, name, desc) in enumerate(DEPARTMENTS, start=1):
        dataset["departments"].append({
            "id": idx,
            "code": code,
            "name": name,
            "description": desc,
            "is_active": 1,
            "created_at": "2025-01-01 08:00:00"
        })

    # 2. Categories (30 rows, 3 per department)
    cat_id = 1
    for dept_idx, (code, _, _) in enumerate(DEPARTMENTS, start=1):
        for name, slug, desc in CATEGORIES_BY_DEPT[code]:
            dataset["categories"].append({
                "id": cat_id,
                "department_id": dept_idx,
                "name": name,
                "slug": slug,
                "description": desc,
                "created_at": "2025-01-02 09:00:00"
            })
            cat_id += 1

    # 3. Suppliers (25 rows)
    for idx, sup in enumerate(SUPPLIERS_DATA, start=1):
        dataset["suppliers"].append({
            "id": idx,
            "company_name": sup[0],
            "contact_name": sup[1],
            "contact_email": sup[2],
            "phone": sup[3],
            "country": sup[4],
            "city": sup[5],
            "created_at": "2025-01-03 10:00:00"
        })

    # 4. Products (150 rows)
    # Generate 150 products by rotating templates and adding realistic variants
    prod_id = 1
    num_categories = len(dataset["categories"])
    num_suppliers = len(dataset["suppliers"])
    statuses = ["in_stock", "in_stock", "in_stock", "low_stock", "out_of_stock"]

    for i in range(150):
        template = PRODUCT_TEMPLATES[i % len(PRODUCT_TEMPLATES)]
        cat_assigned = (i % num_categories) + 1
        sup_assigned = (i % num_suppliers) + 1
        variant_suffix = f" (Gen {i // len(PRODUCT_TEMPLATES) + 1})" if i >= len(PRODUCT_TEMPLATES) else ""
        sku = f"SKU-{1000 + i:05d}"
        title = template[0] + variant_suffix
        desc = template[1]
        unit_price = round(template[2] * (1.0 + (i % 5) * 0.05), 2)
        cost_price = round(template[3] * (1.0 + (i % 5) * 0.05), 2)
        stock = random.randint(5, 250) if i % 12 != 0 else 0
        status = "out_of_stock" if stock == 0 else (random.choice(["low_stock"] if stock < 15 else ["in_stock"]))

        dataset["products"].append({
            "id": prod_id,
            "category_id": cat_assigned,
            "supplier_id": sup_assigned,
            "sku": sku,
            "title": title,
            "description": desc,
            "unit_price": unit_price,
            "cost_price": cost_price,
            "stock_quantity": stock,
            "status": status,
            "created_at": (datetime(2025, 1, 10) + timedelta(days=i * 2)).strftime("%Y-%m-%d %H:%M:%S")
        })
        prod_id += 1

    # 5. Customers (150 rows)
    used_emails = set()
    genders = ["male", "female", "non_binary", "prefer_not_to_say"]
    for i in range(1, 151):
        first = FIRST_NAMES[(i - 1) % len(FIRST_NAMES)]
        last = LAST_NAMES[(i * 3) % len(LAST_NAMES)]
        domain = EMAIL_DOMAINS[i % len(EMAIL_DOMAINS)]
        email_cand = f"{first.lower()}.{last.lower()}{i}@{domain}"
        while email_cand in used_emails:
            email_cand = f"{first.lower()}.{last.lower()}{random.randint(100, 9999)}@{domain}"
        used_emails.add(email_cand)

        phone = f"+1-{random.randint(200, 999)}-{random.randint(200, 999)}-{random.randint(1000, 9999)}"
        gender = genders[i % len(genders)]
        birth_year = random.randint(1975, 2003)
        birth_month = random.randint(1, 12)
        birth_day = random.randint(1, 28)
        dob = f"{birth_year}-{birth_month:02d}-{birth_day:02d}"
        created_dt = (datetime(2025, 1, 15) + timedelta(days=i * 2)).strftime("%Y-%m-%d %H:%M:%S")

        dataset["customers"].append({
            "id": i,
            "first_name": first,
            "last_name": last,
            "email": email_cand,
            "phone": phone,
            "gender": gender,
            "date_of_birth": dob,
            "created_at": created_dt
        })

    # 6. Customer Addresses (180 rows, some customers have multiple addresses)
    addr_id = 1
    cust_default_addr = {}
    for c_id in range(1, 151):
        city_info = CITIES_DATA[c_id % len(CITIES_DATA)]
        street_no = 100 + (c_id * 17) % 8900
        street = f"{street_no} {STREET_NAMES[c_id % len(STREET_NAMES)]}"
        dataset["customer_addresses"].append({
            "id": addr_id,
            "customer_id": c_id,
            "address_type": "shipping",
            "street_address": street,
            "city": city_info[0],
            "state": city_info[1],
            "postal_code": city_info[2],
            "country": city_info[3],
            "is_default": 1,
            "created_at": "2025-01-20 12:00:00"
        })
        cust_default_addr[c_id] = addr_id
        addr_id += 1

    # Add 30 billing / secondary addresses for first 30 customers
    for c_id in range(1, 31):
        city_info = CITIES_DATA[(c_id + 5) % len(CITIES_DATA)]
        street_no = 500 + (c_id * 23) % 4000
        street = f"Suite {c_id * 10}, {street_no} {STREET_NAMES[(c_id + 3) % len(STREET_NAMES)]}"
        dataset["customer_addresses"].append({
            "id": addr_id,
            "customer_id": c_id,
            "address_type": "billing",
            "street_address": street,
            "city": city_info[0],
            "state": city_info[1],
            "postal_code": city_info[2],
            "country": city_info[3],
            "is_default": 0,
            "created_at": "2025-01-25 14:00:00"
        })
        addr_id += 1

    # 7. Orders (180 rows)
    # 8. Order Items (350 rows)
    order_statuses = ["delivered", "delivered", "delivered", "shipped", "processing", "pending", "cancelled"]
    item_id = 1
    order_id = 1
    base_order_date = datetime(2025, 2, 1)

    for i in range(1, 181):
        cust_id = ((i - 1) % 150) + 1
        addr = cust_default_addr.get(cust_id, 1)
        status = order_statuses[i % len(order_statuses)]
        order_no = f"ORD-2025-{10000 + i}"
        ordered_at = (base_order_date + timedelta(days=int(i * 1.9), hours=(i * 3) % 24)).strftime("%Y-%m-%d %H:%M:%S")

        # Determine number of items for this order (1 to 4 items)
        num_items = 1 if i % 5 == 0 else (2 if i % 3 != 0 else (3 if i % 7 != 0 else 4))
        # Keep total items to exactly 350
        # Average per order is 350 / 180 = ~1.94

        dataset["orders"].append({
            "id": order_id,
            "customer_id": cust_id,
            "order_number": order_no,
            "status": status,
            "total_amount": 0.0,  # will calculate after order items
            "shipping_fee": 9.99 if i % 4 == 0 else (0.00 if i % 2 == 0 else 14.50),
            "tax_amount": 0.0,
            "shipping_address_id": addr,
            "ordered_at": ordered_at
        })
        order_id += 1

    # Generate 350 Order Items distributed across the 180 orders
    target_items = 350
    items_created = 0
    for o in dataset["orders"]:
        o_id = o["id"]
        # Distribute items: each gets at least 1, some get 2 or 3 until we reach 350
        remaining_orders = 180 - o_id
        needed_items = target_items - items_created
        if remaining_orders > 0:
            count = min(max(1, needed_items // (remaining_orders + 1)), 4)
            if items_created + count + remaining_orders > target_items:
                count = 1
        else:
            count = needed_items

        subtotal_order = 0.0
        used_prods = set()
        for k in range(count):
            p_idx = (o_id * 3 + k * 7) % len(dataset["products"])
            while p_idx in used_prods:
                p_idx = (p_idx + 1) % len(dataset["products"])
            used_prods.add(p_idx)

            product = dataset["products"][p_idx]
            quantity = 1 if (o_id + k) % 4 != 0 else random.randint(2, 4)
            unit_price = product["unit_price"]
            line_total = round(quantity * unit_price, 2)
            subtotal_order += line_total

            dataset["order_items"].append({
                "id": item_id,
                "order_id": o_id,
                "product_id": product["id"],
                "quantity": quantity,
                "unit_price": unit_price,
                "total_price": line_total
            })
            item_id += 1
            items_created += 1

        tax = round(subtotal_order * 0.0825, 2)
        total = round(subtotal_order + o["shipping_fee"] + tax, 2)
        o["tax_amount"] = tax
        o["total_amount"] = total

    # 9. Payments (180 rows, 1 per order)
    pay_methods = ["credit_card", "credit_card", "debit_card", "paypal", "apple_pay", "bank_transfer"]
    for i, o in enumerate(dataset["orders"], start=1):
        if o["status"] == "cancelled":
            p_status = "failed"
        elif o["status"] == "pending":
            p_status = "pending"
        else:
            p_status = "completed"

        method = pay_methods[i % len(pay_methods)]
        txn_ref = f"TXN-{20250000 + i:08d}-{random.randint(1000, 9999)}"

        dataset["payments"].append({
            "id": i,
            "order_id": o["id"],
            "transaction_ref": txn_ref,
            "payment_method": method,
            "amount": o["total_amount"],
            "payment_status": p_status,
            "paid_at": o["ordered_at"]
        })

    # 10. Product Reviews (150 rows)
    for i in range(1, 151):
        p_id = ((i * 7) % len(dataset["products"])) + 1
        c_id = ((i * 11) % len(dataset["customers"])) + 1
        template = REVIEW_TEMPLATES[i % len(REVIEW_TEMPLATES)]
        rating = template[0]
        title = template[1]
        comment = template[2]
        created_dt = (datetime(2025, 2, 10) + timedelta(days=i * 2, hours=i % 12)).strftime("%Y-%m-%d %H:%M:%S")

        dataset["product_reviews"].append({
            "id": i,
            "product_id": p_id,
            "customer_id": c_id,
            "rating": rating,
            "title": title,
            "comment": comment,
            "is_verified_purchase": 1 if i % 8 != 0 else 0,
            "created_at": created_dt
        })

    return dataset


# ----------------------------------------------------------------------
# SQL File Generator
# ----------------------------------------------------------------------
def sql_quote(val):
    """Safely quotes and escapes values for MySQL / ANSI SQL."""
    if val is None:
        return "NULL"
    # Note: in Python, bool is a subclass of int, so check bool first!
    if isinstance(val, bool):
        return "1" if val else "0"
    if isinstance(val, (int, float)):
        return str(val)
    # Use ANSI standard '' for quote escaping (compatible with NO_BACKSLASH_ESCAPES)
    # and escape backslashes
    escaped = str(val).replace("\\", "\\\\").replace("'", "''")
    return f"'{escaped}'"


def generate_sql_file(dataset, schema_file="schema.sql", output_file="seed_data.sql", db_name="ecommerce_seed_db"):
    """Creates a comprehensive, standalone SQL file containing both DDL and all INSERT statements."""
    print(f"[*] Generating self-contained SQL file: {output_file}...")

    buffer = []
    buffer.append("-- ==========================================================")
    buffer.append(f"-- Automated MySQL Data Seeding Dump")
    buffer.append(f"-- Database: `{db_name}`")
    buffer.append(f"-- Generated At: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    buffer.append(f"-- Total Tables: {len(dataset)}")
    total_records = sum(len(rows) for rows in dataset.values())
    buffer.append(f"-- Total Records: {total_records}")
    buffer.append("-- ==========================================================\n")

    # Read schema if available
    if os.path.exists(schema_file):
        with open(schema_file, "r", encoding="utf-8") as sf:
            schema_content = sf.read()
            # Replace database name if different
            if db_name != "ecommerce_seed_db":
                schema_content = schema_content.replace("`ecommerce_seed_db`", f"`{db_name}`")
            buffer.append(schema_content)
    else:
        buffer.append(f"CREATE DATABASE IF NOT EXISTS `{db_name}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;\n")
        buffer.append(f"USE `{db_name}`;\n")

    buffer.append("\n-- ----------------------------------------------------------")
    buffer.append("-- Bulk Data Inserts with Foreign Key Safeguards")
    buffer.append("-- ----------------------------------------------------------")
    buffer.append("SET FOREIGN_KEY_CHECKS = 0;")
    buffer.append("SET AUTOCOMMIT = 0;")
    buffer.append("START TRANSACTION;\n")

    # Insertion order respecting foreign keys:
    table_order = [
        "departments",
        "categories",
        "suppliers",
        "products",
        "customers",
        "customer_addresses",
        "orders",
        "order_items",
        "payments",
        "product_reviews"
    ]

    for table in table_order:
        rows = dataset.get(table, [])
        if not rows:
            continue

        buffer.append(f"-- Table: `{table}` ({len(rows)} rows)")
        columns = list(rows[0].keys())
        cols_formatted = ", ".join(f"`{c}`" for c in columns)

        # Batch in chunks of 50 for clean, fast execution in MySQL
        chunk_size = 50
        for i in range(0, len(rows), chunk_size):
            chunk = rows[i:i + chunk_size]
            val_tuples = []
            for row in chunk:
                vals = [sql_quote(row[c]) for c in columns]
                val_tuples.append(f"({', '.join(vals)})")
            
            stmt = f"INSERT INTO `{table}` ({cols_formatted}) VALUES\n  " + ",\n  ".join(val_tuples) + ";"
            buffer.append(stmt)
        buffer.append("")

    buffer.append("COMMIT;")
    buffer.append("SET FOREIGN_KEY_CHECKS = 1;")
    buffer.append("SET AUTOCOMMIT = 1;")
    buffer.append("\n-- Seeding complete. All transactions committed successfully.")

    with open(output_file, "w", encoding="utf-8") as out:
        out.write("\n".join(buffer) + "\n")

    print(f"[+] Successfully wrote {total_records} records across {len(dataset)} tables to '{output_file}'!")


# ----------------------------------------------------------------------
# Direct MySQL Execution via PyMySQL
# ----------------------------------------------------------------------
def seed_directly_to_mysql(dataset, host, port, user, password, db_name, schema_file="schema.sql"):
    """Connects to MySQL server, creates database and tables, inserts data, and verifies counts."""
    try:
        import pymysql
    except ImportError:
        print("[!] `pymysql` is not installed. To seed directly into MySQL, install it via:")
        print("      pip install pymysql cryptography")
        print("[*] Falling back to SQL file generation mode.")
        return False

    print(f"\n[*] Connecting to MySQL server at {host}:{port} as user '{user}'...")
    try:
        # Initial connection without database to create DB
        conn = pymysql.connect(
            host=host,
            port=port,
            user=user,
            password=password,
            charset="utf8mb4",
            autocommit=True
        )
    except Exception as e:
        print(f"\n[ERROR] Connection failed: {e}")
        print("\n[TIP] Check your MySQL credentials in .env or pass flags:")
        print("      python seed.py --host 127.0.0.1 --port 3306 --user root --password your_password")
        print("      Or run 'seed_data.sql' directly in MySQL Workbench / phpMyAdmin / CLI.")
        return False

    with conn.cursor() as cur:
        print(f"[*] Ensuring database `{db_name}` exists...")
        cur.execute(f"CREATE DATABASE IF NOT EXISTS `{db_name}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;")
        cur.execute(f"USE `{db_name}`;")

        # Execute DDL statements
        print(f"[*] Applying schema definitions from '{schema_file}'...")
        if os.path.exists(schema_file):
            with open(schema_file, "r", encoding="utf-8") as sf:
                raw_sql = sf.read()
                ddl_statements = raw_sql.split(";")
                for stmt in ddl_statements:
                    # Strip leading comments and blank lines
                    lines = [l for l in stmt.splitlines() if not l.strip().startswith("--")]
                    cleaned = "\n".join(lines).strip()
                    if cleaned:
                        try:
                            cur.execute(cleaned)
                        except Exception as ddl_err:
                            err_msg = str(ddl_err).lower()
                            # Don't fail on benign DROP TABLE IF EXISTS on non-existent table
                            if "unknown table" not in err_msg:
                                print(f"    [NOTE] DDL Execution: {ddl_err}")
        else:
            print(f"[!] Schema file '{schema_file}' not found, skipping DDL creation.")

    conn.close()

    # Re-connect pointing directly to the database
    conn = pymysql.connect(
        host=host,
        port=port,
        user=user,
        password=password,
        database=db_name,
        charset="utf8mb4",
        autocommit=False
    )

    table_order = [
        "departments",
        "categories",
        "suppliers",
        "products",
        "customers",
        "customer_addresses",
        "orders",
        "order_items",
        "payments",
        "product_reviews"
    ]

    try:
        with conn.cursor() as cur:
            cur.execute("SET FOREIGN_KEY_CHECKS = 0;")
            
            # Clear existing data in reverse order
            print(f"[*] Truncating existing tables in `{db_name}`...")
            for table in reversed(table_order):
                cur.execute(f"TRUNCATE TABLE `{table}`;")

            print(f"[*] Inserting records into tables...")
            for table in table_order:
                rows = dataset.get(table, [])
                if not rows:
                    continue

                columns = list(rows[0].keys())
                cols_formatted = ", ".join(f"`{c}`" for c in columns)
                placeholders = ", ".join(["%s"] * len(columns))
                sql_insert = f"INSERT INTO `{table}` ({cols_formatted}) VALUES ({placeholders})"

                batch_data = []
                for r in rows:
                    batch_data.append(tuple(r[c] for c in columns))

                cur.executemany(sql_insert, batch_data)
                print(f"    -> Table `{table}`: Inserted {len(rows)} records")

            cur.execute("SET FOREIGN_KEY_CHECKS = 1;")
            conn.commit()
            print("[+] Direct database seeding completed successfully!")

    except Exception as err:
        conn.rollback()
        print(f"[ERROR] Seeding failed, rolled back: {err}")
        return False
    finally:
        conn.close()

    # Verify counts
    verify_database_counts(host, port, user, password, db_name)
    return True


def verify_database_counts(host, port, user, password, db_name):
    """Prints a verified row count table from the running MySQL database."""
    try:
        import pymysql
        conn = pymysql.connect(
            host=host,
            port=port,
            user=user,
            password=password,
            database=db_name,
            charset="utf8mb4"
        )
    except Exception:
        return

    table_order = [
        "departments",
        "categories",
        "suppliers",
        "products",
        "customers",
        "customer_addresses",
        "orders",
        "order_items",
        "payments",
        "product_reviews"
    ]

    print("\n" + "=" * 50)
    print(f"  DATABASE SEEDING VERIFICATION: `{db_name}`")
    print("=" * 50)
    print(f" {'#':<3} | {'Table Name':<22} | {'Row Count':>10}")
    print("-" * 50)

    total_rows = 0
    with conn.cursor() as cur:
        for idx, table in enumerate(table_order, start=1):
            cur.execute(f"SELECT COUNT(*) FROM `{table}`;")
            count = cur.fetchone()[0]
            total_rows += count
            print(f" {idx:<3} | {table:<22} | {count:>10,}")

    print("-" * 50)
    print(f" {'TOTAL':<27} | {total_rows:>10,}")
    print("=" * 50 + "\n")
    conn.close()


# ----------------------------------------------------------------------
# Main CLI Entrypoint
# ----------------------------------------------------------------------
def main():
    parser = argparse.ArgumentParser(
        description="Seed MySQL database with 10 tables and ~1,000+ realistic records."
    )
    parser.add_argument("--host", "-H", default=os.getenv("DB_HOST", "127.0.0.1"), help="MySQL host (default: 127.0.0.1)")
    parser.add_argument("--port", "-P", type=int, default=int(os.getenv("DB_PORT", "3306")), help="MySQL port (default: 3306)")
    parser.add_argument("--user", "-u", default=os.getenv("DB_USER", "root"), help="MySQL username (default: root)")
    parser.add_argument("--password", "-p", default="", help="MySQL password (default from .env or empty)")
    parser.add_argument("--prompt-password", action="store_true", help="Prompt securely for MySQL password in console")
    parser.add_argument("--database", "-d", default=os.getenv("DB_NAME", "ecommerce_seed_db"), help="Database name (default: ecommerce_seed_db)")
    parser.add_argument("--schema", default="schema.sql", help="Path to schema.sql (default: schema.sql)")
    parser.add_argument("--output-sql", "-o", default="seed_data.sql", help="Output SQL dump file path (default: seed_data.sql)")
    parser.add_argument("--sql-only", action="store_true", help="Only generate SQL file, do not connect to MySQL server")
    parser.add_argument("--verify-only", action="store_true", help="Only verify existing database row counts")

    args = parser.parse_args()

    # Resolve password safely (CLI flag -> interactive prompt -> .env -> empty)
    db_password = args.password
    if args.prompt_password:
        import getpass
        db_password = getpass.getpass("Enter MySQL password: ")
    elif not db_password and os.getenv("DB_PASSWORD"):
        db_password = os.getenv("DB_PASSWORD")

    if args.verify_only:
        verify_database_counts(args.host, args.port, args.user, db_password, args.database)
        return

    print("==========================================================")
    print("        MySQL Data Seeding Package Generator")
    print("==========================================================")

    # 1. Generate Dataset
    print("[*] Generating relational dummy dataset in memory...")
    dataset = generate_seed_dataset()
    total_records = sum(len(rows) for rows in dataset.values())
    print(f"[+] Dataset created: {len(dataset)} tables, {total_records} total records.")

    # 2. Always generate or update the SQL export file for zero-dependency portability
    generate_sql_file(dataset, schema_file=args.schema, output_file=args.output_sql, db_name=args.database)

    # 3. Direct DB execution if not in sql-only mode
    if not args.sql_only:
        print("\n[*] Attempting direct connection to MySQL...")
        success = seed_directly_to_mysql(
            dataset=dataset,
            host=args.host,
            port=args.port,
            user=args.user,
            password=db_password,
            db_name=args.database,
            schema_file=args.schema
        )
        if not success:
            print(f"\n[i] Note: Direct connection could not be established with current credentials.")
            print(f"[i] However, '{args.output_sql}' has been generated with all {total_records} records.")
            print(f"[i] You or any individual machine can import it at any time with:")
            print(f"      mysql -u {args.user} -p < {args.output_sql}")
            print(f"    Or open and execute '{args.output_sql}' in MySQL Workbench / phpMyAdmin / DBeaver.")
    else:
        print(f"\n[+] SQL export complete. Import into MySQL via:")
        print(f"      mysql -u {args.user} -p < {args.output_sql}")

    print("\n[SUCCESS] Finished successfully.")


if __name__ == "__main__":
    main()
