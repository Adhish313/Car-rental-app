# DRIVORA – Brand Identity & Application Design System

> **Tagline:** *"Your Journey, Your Rules."*  
> **Platform:** Android Self-Drive Car Rental Application  
> **Application Package:** `com.velocity.rentals`  
> **Application Title:** DRIVORA  

---

## 1. Brand Identity & Visual Philosophy

DRIVORA is an automotive mobility platform offering an elevated self-drive rental experience in Bengaluru, India. The visual identity bridges the precision of German automotive engineering with the warmth of contemporary consumer apps.

### Color Palette
- **Primary Brand Navy:** `#172B4D` (Midnight cockpit navy, conveying trust, authority, and premium quality)
- **Primary Background:** `#F5F7FA` (Clean, modern automotive studio white/grey)
- **Accent Turquoise:** `#16B8A6` (High-energy teal/turquoise, used for active navigation, key CTAs, and verified badges)
- **Secondary Accent Gold:** `#FFB547` (Warm amber gold, for ratings, VIP driver tier badges, and special offers)
- **Card Background:** `#FFFFFF` (High contrast pure white with soft multi-layered shadows)
- **Primary Text:** `#172033` (Deep slate for crisp legibility)
- **Secondary Text:** `#718096` (Subtle grey for specifications and secondary captions)

### Typography
- **Primary Font:** Inter / Poppins
- **Display Weights:** Bold (700), Extra Bold (800), Black (900)
- **Body Weights:** Regular (400), Medium (500), Semi-Bold (600)

---

## 2. Core Architecture & Screens

### A. Top Header
- Stylized DRIVORA logo with automotive shield emblem
- Bengaluru location selector with modal hub switcher
- Notification bell with unread badge counter
- Driver profile avatar with immediate navigation

### B. Home Screen (`#screen-home`)
- **Driver Welcome:** "Hello, Driver! 👋" / "Where would you like to go today?"
- **Hero Showcase:** High-impact luxury car spotlight with direct Explore fleet CTA
- **Booking Search Card:**
  1. Pickup Location (Indiranagar, Koramangala, Whitefield, etc.)
  2. Pickup Date & Time
  3. Return Date & Time
  4. Live duration calculator pill
  5. Prominent "Search Available Cars" button
- **Featured Categories:** Horizontal chips (All Cars, SUV, Sedan, Hatchback, Luxury, Automatic)
- **Popular Fleet:** 6 featured vehicles with instant details and booking
- **Special Offers:** Promotional banners for `DRIVE15`, `FIRST500`, `WEEKEND10`, `LONGRIDE20`
- **Why Choose DRIVORA:** 4 pillars (Doorstep Delivery, Well-Maintained, Flexible Booking, 24/7 Roadside)

### C. Explore Cars Screen (`#screen-explore`) — Inspired by Revv
- Live search bar by model, brand, or variant
- Specification filter chips: SUV, Sedan, Hatchback, Luxury, Automatic, Manual, Petrol, Diesel
- Sorting: Recommended, Price Low to High, Price High to Low, Most Popular
- Dynamic results count badge
- **Revv-Inspired Listing Cards:**
  - Crisp studio car photo with offline vector SVG fallback
  - Brand, model year, and customer review rating
  - Key pills: Fuel, Transmission, Seating Capacity
  - Promotional coupon tag (`DRIVE15`, `FIRST500`)
  - Home delivery availability guarantee
  - Distance from nearest fleet hub
  - Pricing display: daily price, original strikethrough, discount percentage, zero deposit badge
  - Interactive Wishlist heart toggle with pop animation
  - "View Details" and "Book Now" actions

### D. Car Details Sheet (`#carDetailsModal`)
- High-resolution vehicle gallery
- Full specifications table (Horsepower, Engine, Boot Space, Mileage, Airbags, NCAP Safety)
- Features checklist
- Transparent price breakdown (Base Rental × Days, Doorstep Delivery, Discount, Refundable Deposit, Total)
- Sticky bottom book bar

### E. Multi-Step Booking Experience (`#bookingWizardModal`)
- **Step 1: Location:** Doorstep delivery address, hub pickup, or airport drop
- **Step 2: Dates & Time:** Schedule pickers with validation (return > pickup)
- **Step 3: Rental Plan:** "With Fuel" vs "Without Fuel", "Limited (300 km/day)" vs "Unlimited Kms"
- **Step 4: Summary & Payment:** Itemized receipt, live coupon validation, demo disclaimer
- **Step 5: Confirmation:** Success animation, unique reference ID (`DRV-XXXXXX`), pass voucher

### F. Wishlist Screen (`#screen-wishlist`)
- Real-time persistent favourites list
- Animated remove/add actions
- Responsive empty state

### G. My Bookings (`#screen-bookings`)
- 3 filter tabs: **Upcoming**, **Completed**, **Cancelled**
- Interactive booking cards with digital voucher viewer and cancellation modal

### H. Profile Screen (`#screen-profile`)
- Driver details, Gold Driver tier status, trip counters
- In-app profile editor
- Direct links to support, vouchers, terms, and demo data reset

### I. Fixed Bottom Navigation Bar
- 5 tabs: **Home**, **Explore**, **Wishlist** (with badge count), **Bookings**, **Profile**
- High-contrast active state in `#16B8A6`

---

## 3. Vehicle Fleet Specification

| Vehicle | Segment | Transmission | Fuel | Seats | Daily Rate | Discount |
| :--- | :--- | :--- | :--- | :---: | :---: | :---: |
| **Mahindra Thar 4x4** | SUV | Manual / 4WD | Petrol | 4 | ₹2,499 | 22% OFF |
| **Mahindra Thar Roxx** | SUV (5-Door) | Automatic | Diesel | 5 | ₹2,899 | 21% OFF |
| **Mahindra XUV700 AX7L** | Luxury SUV | Automatic | Diesel | 7 | ₹3,299 | 21% OFF |
| **Hyundai Creta SX(O)** | Urban SUV | Automatic (DCT) | Petrol | 5 | ₹2,199 | 21% OFF |
| **Maruti Suzuki Swift** | Hatchback | Automatic (AGS) | Petrol | 5 | ₹1,399 | 20% OFF |
| **Toyota Innova Crysta** | Executive MUV | Automatic | Diesel | 7 | ₹3,499 | 20% OFF |
| **Tata Nexon EV / S** | Coupe SUV | Automatic (DCA) | Petrol | 5 | ₹1,899 | 20% OFF |
| **Kia Seltos GT-Line** | Sport SUV | Automatic (7DCT) | Petrol | 5 | ₹2,399 | 20% OFF |
| **Hyundai Venue SX** | Compact SUV | Manual | Petrol | 5 | ₹1,699 | 21% OFF |
| **Toyota Fortuner Legender**| Luxury 4x4 | Automatic | Diesel | 7 | ₹4,899 | 21% OFF |
| **Honda City 5th Gen ZX** | Sedan | Automatic (CVT) | Petrol | 5 | ₹1,999 | 20% OFF |
| **BMW 330Li M Sport** | Luxury Sedan | Automatic | Petrol | 5 | ₹6,499 | 23% OFF |

---

## 4. Local Storage & Persistence

The app persists user actions across restarts via `localStorage`:
- `drivora_wishlist_v1`: Saved favourite car IDs
- `drivora_bookings_v1`: Array of active, completed, and cancelled bookings
- `drivora_profile_v1`: User profile, driver tier, and contact information
- `drivora_search_prefs_v1`: Last selected dates, hub, and delivery preferences

---

## 5. Android Integration & Back Button

- `MainActivity.java` loads `file:///android_asset/index.html`.
- Hardware & gesture back button integrated with browser `history.pushState` and `popstate`:
  - Closes active modal bottom sheets first.
  - Returns from inner screens to Home screen.
  - Exits app cleanly when at root.
- Status bar & navigation bar styled to primary brand navy `#172B4D`.
