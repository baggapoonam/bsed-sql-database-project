/* Birchwood & Saffron Event Decor (BSED) */
/* Course: DA1B (hIntSQL) - Introduction to SQL Databases */
/* File 2: Data Population and Data Cleaning Script (DML - 75 Total Records) */


# Selects the bsed_event_decor database so all data records are inserted into the proper schema
USE bsed_event_decor;

# Confirms the active database before populating records
# The output reflects 'bsed_event_decor' as the active schema
SELECT DATABASE() AS ACTIVE_DATABASE;



/* SECTION 1: DATA POPULATION (DML — 74 INITIAL RECORDS + 1 UPDATE INSERT = 75 TOTAL RECORDS) */


# Table 1: Inventory_Assets (12 Rows)
# Populates physical decor items into Inventory_Assets while omitting total_asset_value because MySQL auto-calculates it
# The output displays all 12 inventory rows totaling 212 physical units and $100,000.00 in generated asset value
# total_asset_value is auto-generated as (qty_in_stock * unit_replacement_cost)
INSERT INTO Inventory_Assets 
    (asset_id, item_name, category, qty_in_stock, unit_replacement_cost, storage_zone, condition_status)
VALUES
    ('INV101', 'Carved Mandap Pillar Set', 'South Asian Decor', 4, 2450.00, 'Warehouse A - Bay 1', 'Excellent'),
    ('INV102', 'Heavy-Duty Telescopic Pipe & Base Kit (6ft -20ft)', 'Hardware Pipe Structures', 25, 320.00, 'Warehouse A - Rack 4', 'Good'),
    ('INV103', 'Velvet Crushed Champagne Drape Panel (10ft-20ft)', 'Fabric Panels', 60, 145.00, 'Textile Vault B', 'Excellent'),
    ('INV104', 'Tufted Ivory Sofa and chairs set', 'Furniture', 6, 1850.00, 'Showroom Mezzanine', 'Excellent'),
    ('INV105', 'Wireless RGBWA+UV Par Uplight Pack (8-Unit)', 'Lighting', 10, 960.00, 'Tech Cage C', 'Good'),
    ('INV106', 'Hand-Carved decorative lanterns-matka sets', 'South Asian Decor', 18, 425.00, 'Warehouse A - Bay 2', 'Excellent'),
    ('INV107', 'Fiberglass- Acrylic-carved Backdrop frames', 'Backdrops', 8, 1150.00, 'Warehouse B - Wall 1', 'Good'),
    ('INV108', 'Silk Marigold, Rose and  & Jasmine vines (50ft)', 'Flowers & Botanicals', 30, 260.00, 'Floral Loft D', 'Excellent'),
    ('INV109', 'Glass vases with candles & incenses (1ft-4ft) tall (set of 20)', 'Centerpieces', 12, 450.00, 'Warehouse B - Rack 3', 'Fair'),
    ('INV110', 'Mandap furniture and traditional décor items', 'South Asian Decor', 15, 510.00, 'Warehouse B - Bay', 'Excellent'),
    ('INV111', 'Faux Wisteria & flower garlands', 'Flowers & Botanicals', 14, 650.00, 'Floral Loft B', 'Excellent'),
    ('INV112', 'Silk Floral centerpieces arrangements in multiple colors (set of 20)', 'Flowers & Botanicals', 10, 600.00, 'Floral Loft C', 'Fair');

# Retrieves all rows from Inventory_Assets to confirm the generated total_asset_value column matches my Excel calculations
SELECT * FROM Inventory_Assets;


# Table 2: Artisan_Suppliers (12 Rows)
# Inserts 12 synthetic vendor records across Canada and India into the Artisan_Suppliers parent table
# The output shows 12 unique suppliers with their specialties and restock lead times ranging from 4 to 30 days
INSERT INTO Artisan_Suppliers 
    (supplier_id, vendor_name, contact_person, email, city_region, primary_specialty, lead_time_days)
VALUES
    ('SUP201', 'Synthetic Brasscraft Foundry (Vendor-A)', 'Vikramaditya Rathore', 'vrathore@vendor-a.example.in', 'Jaipur, India', 'South Asian Decor', 21),
    ('SUP202', 'Northridge Truss & Rigging (Vendor-B)', 'Declan Mercer', 'dmercer@vendor-b.example.ca', 'Vaughan, ON', 'Hardware Pipe Structures', 7),
    ('SUP203', 'Boreal Loom & Textile Mill (Vendor-C)', 'Ananya Deshmukh', 'adeshmukh@vendor-c.example.ca', 'Mississauga, ON', 'Fabric Panels', 10),
    ('SUP204', 'Mont-Royal Seating Atelier (Vendor-D)', 'Genevieve Lafleur', 'glafleur@vendor-d.example.ca', 'Montreal, QC', 'Furniture', 18),
    ('SUP205', 'Lakeshore DMX Lighting Lab (Vendor-E)', 'Kendrick Osei', 'kosei@vendor-e.example.ca', 'Toronto, ON', 'Lighting', 5),
    ('SUP206', 'Varanasi Teak Carvers Guild (Vendor-F)', 'Siddharth Kulkarni', 'skulkarni@vendor-f.example.in', 'Varanasi, India', 'South Asian Decor', 30),
    ('SUP207', 'Chinguacousy Acrylic Works (Vendor-G)', 'Henrik Lindholm', 'hlindholm@vendor-g.example.ca', 'Brampton, ON', 'Backdrops', 12),
    ('SUP208', 'Capilano Silk Flora Studio (Vendor-H)', 'Linnea Chen', 'lchen@vendor-h.example.ca', 'Vancouver, BC', 'Flowers & Botanicals', 14),
    ('SUP209', 'Cootes Paradise Candles Studio (Vendor-I)', 'Mateo Castellanos', 'mcastellanos@vendor-i.example.ca', 'Hamilton, ON', 'Candles and incenses', 4),
    ('SUP210', 'Bronte Gilded Metalworks (Vendor-J)', 'Zayd Al-Khoury', 'zalkhoury@vendor-j.example.ca', 'Oakville, ON', 'Wedding Decorations', 11),
    ('SUP211', 'Speed River Botanical Supply (Vendor-K)', 'Camille Beaulieu', 'cbeaulieu@vendor-k.example.ca', 'Guelph, ON', 'Flowers & Botanicals', 6),
    ('SUP212', 'Simcoe Banquet Furnishings (Vendor-L)', 'Chidinma Nwosu', 'cnwosu@vendor-l.example.ca', 'Barrie, ON', 'Furniture', 9);

# Displays all 12 supplier records so I can verify that every vendor row loaded without truncation
SELECT * FROM Artisan_Suppliers;


# Table 3: Client_Accounts (12 Rows)
# Populates 12 synthetic client profiles into Client_Accounts before loading child booking records
# The output reflects 12 client accounts onboarded between July 2024 and June 2025
INSERT INTO Client_Accounts 
    (client_id, client_name, account_type, email, phone_number, city, onboard_date)
VALUES
    ('CLI301', 'Jasleen Sandhu & Kabir Bajwa', 'Private Wedding', 'jasleen.kabir@example.ca', '416-555-0141', 'Brampton, ON', '2024-11-12'),
    ('CLI302', 'Meera Subramanian & Liam MacLeod', 'Private Wedding', 'meera.liam@example.ca', '647-555-0188', 'Markham, ON', '2024-12-03'),
    ('CLI303', 'Fictitious Gala Agency Alpha', 'Event Agency', 'bookings@agency-alpha.example.ca', '416-555-0192', 'Toronto, ON ', '2024-09-18'),
    ('CLI304', 'Ayesha Qureshi & Tariq Mahmood', 'Private Wedding', 'ayesha.tariq@example.ca', '905-555-0134', 'Mississauga, ON', '2025-01-15'),
    ('CLI305', 'Fictitious Vineyard Estate Beta', 'Corporate Venue', 'events@venue-beta.example.ca', '905-555-0177', 'Niagara-on-the-Lake, ON', '2024-10-22'),
    ('CLI306', 'Shalini & Rajeshwar Iyer', 'Anniversary / Milestone', 'riyer@example.ca', '647-555-0129', 'Oakville, ON', '2025-02-04'),
    ('CLI307', 'Fictitious Arts Collective Gamma', 'Non-Profit Gala', 'info@nonprofit-gamma.example.org', '416-555-0165', 'Toronto, ON', '2024-08-30'),
    ('CLI308', 'Layla Al-Mansoori & Sami Haddad', 'Engagement Party', 'layla.sami@example.ca', '289-555-0150', 'Richmond Hill, ON', '2025-03-11'),
    ('CLI309', 'Olivier Gagnon & Camille Bouchard', 'Private Wedding', 'olivier.camille@example.ca', '613-555-0119', 'Ottawa, ON', '2025-04-02'),
    ('CLI310', 'Fictitious Wedding Studio Delta', 'Event Agency', 'hello@agency-delta.example.ca', '416-555-0103', 'Vaughan, ON', '2024-07-19'),
    ('CLI311', 'Manpreet & Gurpreet Dhaliwal', 'Sangeet & Reception', 'mdhaliwal@example.ca', '905-555-0181', 'Caledon, ON', '2025-05-14'),
    ('CLI312', 'Fictitious Tech Conference Epsilon', 'Corporate Conference', 'ops@summit-epsilon.example.ca', '647-555-0148', 'Toronto, ON', '2025-06-20');

# Displays all 12 client records to confirm formatting and primary key integrity
SELECT * FROM Client_Accounts;


# Table 4: Event_Bookings (12 Rows)
# Inserts 12 event contracts into Event_Bookings linked to valid client_id values in Client_Accounts
# The output shows 12 events totaling $120,850.00 across Confirmed, Completed, and Pending Deposit statuses
INSERT INTO Event_Bookings 
    (booking_id, client_id, event_title, event_date, venue_name, guest_count, contract_total, booking_status)
VALUES
    ('EVT401', 'CLI301', 'Anand Karaj & Grand Reception', '2025-07-18', 'Synthetic Venue 01 - Peel Convention Hall', 450, 14800.00, 'Confirmed'),
    ('EVT402', 'CLI302', 'Fusion Botanical Vows', '2025-08-08', 'Synthetic Venue 02 - York Glasshouse', 180, 9650.00, 'Confirmed'),
    ('EVT403', 'CLI303', 'Diwali Charity Masquerade', '2025-10-24', 'Synthetic Venue 03 - Waterfront Ballroom', 350, 12400.00, 'Confirmed'),
    ('EVT404', 'CLI304', 'Nikkah & Walima Royal Scenography', '2025-08-29', 'Synthetic Venue 04 - Vaughan Grand Pavilion', 500, 16900.00, 'Confirmed'),
    ('EVT405', 'CLI305', 'Autumn Harvest Vineyard Soiree', '2025-09-19', 'Synthetic Venue 05 - Niagara Barrel Hall', 140, 6200.00, 'Completed'),
    ('EVT406', 'CLI306', '25th Silver Jubilee Courtyard', '2025-06-13', 'Synthetic Venue 06 - Halton Heritage Manor', 120, 5850.00, 'Completed'),
    ('EVT407', 'CLI307', 'South Asian Heritage Arts Night', '2025-05-09', 'Synthetic Venue 07 - Don Valley Atrium', 260, 8900.00, 'Completed'),
    ('EVT408', 'CLI308', 'Candlelight Mehendi & Engagement', '2025-09-05', 'Synthetic Venue 08 - King Township Lodge', 160, 7400.00, 'Confirmed'),
    ('EVT409', 'CLI309', 'Modern Minimalist Archway Wedding', '2025-07-25', 'Synthetic Venue 09 - Rideau Canal Hall', 200, 8100.00, 'Confirmed'),
    ('EVT410', 'CLI310', 'Luxury Bridal Editorial Showcase', '2025-04-18', 'Synthetic Venue 10 - Rosedale Quarry Loft', 220, 7950.00, 'Completed'),
    ('EVT411', 'CLI311', 'Marigold Courtyard Sangeet', '2025-11-07', 'Synthetic Venue 11 - Humber Banquet Gardens', 400, 13200.00, 'Pending Deposit'),
    ('EVT412', 'CLI312', 'Keynote Stage & Lounge Installation', '2025-11-18', 'Synthetic Venue 12 - Downtown Expo Centre', 600, 9500.00, 'Pending Deposit');

# Verifies that all 12 event bookings loaded cleanly and satisfied the booking_status CHECK constraint
SELECT * FROM Event_Bookings;


# Table 5: Booking_Asset_Allocations (14 Initial Rows + 1 Added Below = 15 Rows)
# Inserts 14 initial line-item decor rentals linking Event_Bookings to Inventory_Assets while auto-generating line_rental_total
# The output initially displays 14 allocation rows totaling 186 allocated units and $21,255.00 in rental charges
INSERT INTO Booking_Asset_Allocations 
    (allocation_id, booking_id, asset_id, qty_allocated, rental_rate_per_unit, logistics_status)
VALUES
    ('ALC501', 'EVT401', 'INV101', 4, 650.00, 'Returned Clean'),
    ('ALC502', 'EVT401', 'INV104', 4, 450.00, 'Returned Clean'),
    ('ALC503', 'EVT401', 'INV108', 20, 65.00, 'Scheduled'),
    ('ALC504', 'EVT402', 'INV107', 4, 300.00, 'Scheduled'),
    ('ALC505', 'EVT402', 'INV111', 8, 175.00, 'Scheduled'),
    ('ALC506', 'EVT403', 'INV105', 8, 240.00, 'Scheduled'),
    ('ALC507', 'EVT403', 'INV106', 14, 110.00, 'Scheduled'),
    ('ALC508', 'EVT404', 'INV102', 18, 85.00, 'Scheduled'),
    ('ALC509', 'EVT404', 'INV103', 45, 40.00, 'Scheduled'),
    ('ALC510', 'EVT405', 'INV110', 10, 130.00, 'Returned Clean'),
    ('ALC511', 'EVT406', 'INV112', 8, 150.00, 'Returned Clean'),
    ('ALC512', 'EVT407', 'INV106', 12, 110.00, 'Returned Clean'),
    ('ALC513', 'EVT408', 'INV109', 6, 120.00, 'Scheduled'),
    ('ALC514', 'EVT411', 'INV108', 25, 65.00, 'Reserved');

# Retrieves all allocation records to verify foreign key links and generated line_rental_total values
SELECT * FROM Booking_Asset_Allocations;


# Table 6: Maintenance_And_Restock_Logs (12 Rows)
# Populates 12 refurbishment, sanitization, and repair logs linking each inventory SKU to an approved supplier
# The output shows 12 maintenance records totaling $3,110.00 across Completed and Scheduled statuses
INSERT INTO Maintenance_And_Restock_Logs 
    (log_id, asset_id, supplier_id, service_date, service_description, service_cost, service_status)
VALUES
    ('MNT601', 'INV101', 'SUP206', '2025-02-14', 'Teakwood Polish & Carving Touch-Up', 340.00, 'Completed'),
    ('MNT602', 'INV103', 'SUP203', '2025-03-02', 'Steam Sanitization & Hem Reinforcement', 215.00, 'Completed'),
    ('MNT603', 'INV105', 'SUP205', '2025-03-19', 'DMX Firmware Calibration & Battery Check', 180.00, 'Completed'),
    ('MNT604', 'INV112', 'SUP212', '2025-04-05', 'Resin Buffing & Seat Cushion Replacement', 420.00, 'Completed'),
    ('MNT605', 'INV102', 'SUP202', '2025-04-22', 'Baseplate Thread Inspection & Rust Coat', 150.00, 'Completed'),
    ('MNT606', 'INV106', 'SUP201', '2025-05-15', 'Brass Lacquer Seal & Polishing', 290.00, 'Completed'),
    ('MNT607', 'INV109', 'SUP209', '2025-06-01', 'Nozzle Valve Replacement & Pressure Test', 135.00, 'Completed'),
    ('MNT608', 'INV107', 'SUP207', '2025-06-28', 'Acrylic Scratch Buffing & Hinge Tighten', 260.00, 'Completed'),
    ('MNT609', 'INV104', 'SUP204', '2025-07-10', 'Upholstery Scotchgard & Gold Leaf Repair', 510.00, 'Completed'),
    ('MNT610', 'INV108', 'SUP208', '2025-08-12', 'Silk Petal Steam Refresh & Restock', 195.00, 'Scheduled'),
    ('MNT611', 'INV110', 'SUP210', '2025-09-01', 'Electroplated Gold Touch-Up', 240.00, 'Scheduled'),
    ('MNT612', 'INV111', 'SUP211', '2025-10-05', 'Floral Wire Frame Reinforcement', 175.00, 'Scheduled');

# Displays all 12 maintenance logs so I can confirm dates, service costs, and supplier foreign keys
SELECT * FROM Maintenance_And_Restock_Logs;



/* SECTION 2: DATA CLEANING & AUDIT UPDATES (SYNCHRONIZED WITH EXCEL WORKBOOK) */

# Update 1: Trims trailing whitespace from the city value on client CLI303
# I learned that hidden trailing spaces can prevent exact WHERE filters from matching records, and the output confirms CLI303 now reads 'Toronto, ON'
UPDATE Client_Accounts
SET city = 'Toronto, ON'
WHERE client_id = 'CLI303';

# verifies the updated city string on CLI303
SELECT * FROM Client_Accounts WHERE client_id = 'CLI303';


# Update 2: Updates logistics_status on ALC503 from 'Scheduled' to 'Returned Clean' to match completed event EVT401
# The output confirms ALC503 is now consistent with ALC501 and ALC502 from the same event
UPDATE Booking_Asset_Allocations
SET logistics_status = 'Returned Clean'
WHERE allocation_id = 'ALC503';

# Select statement output confirms ALC503 status change
SELECT * FROM Booking_Asset_Allocations WHERE allocation_id = 'ALC503';


# Update 3: Inserts missing allocation record ALC515 for completed event EVT410 after cross-checking my Excel sheet with a NOT IN subquery
# The output shows 2 allocation rows for INV107 and brings the total database record count from 74 to 75
INSERT INTO Booking_Asset_Allocations 
    (allocation_id, booking_id, asset_id, qty_allocated, rental_rate_per_unit, logistics_status)
VALUES
    ('ALC515', 'EVT410', 'INV107', 4, 300.00, 'Returned Clean');

# Retrieves all allocations for INV107 to confirm both ALC504 and the newly added ALC515 appear with $1,200.00 generated totals
SELECT * FROM Booking_Asset_Allocations WHERE asset_id = 'INV107';



# Update 4: Reassigns MNT604 from furniture vendor SUP212 to floral supplier SUP211 and updates the service description for floral asset INV112
# I realized during my data audit that a furniture cushion repair did not match silk floral centerpieces, and the output reflects the corrected floral log
UPDATE Maintenance_And_Restock_Logs
SET 
    supplier_id = 'SUP211',
    service_description = 'Silk Petal Steam Refresh & Stem Re-Wiring'
WHERE log_id = 'MNT604';

# Displays all maintenance logs serviced and verify the update
SELECT * FROM Maintenance_And_Restock_Logs WHERE supplier_id = 'SUP211';



# Update 5: Updates service_description on MNT607 so it accurately describes servicing glass candle centerpieces (INV109)
# The output confirms MNT607 now displays 'Glass Polish, Wax Residue Removal & Wick Trim'
UPDATE Maintenance_And_Restock_Logs
SET 
    service_description = 'Glass Polish, Wax Residue Removal & Wick Trim'
WHERE log_id = 'MNT607';

# Displays MNT607 to confirm the updated description
SELECT * FROM Maintenance_And_Restock_Logs WHERE log_id = 'MNT607';


/* Below are the Runs SELECT * across all 6 tables in creation order (1 through 6) to verify the final cleaned dataset before running analytical queries
The outputs reflect 12 rows in each core table and 15 rows in Booking_Asset_Allocations, matching my updated Excel workbook
*/

SELECT * FROM inventory_assets;

SELECT * FROM artisan_suppliers;

SELECT * FROM client_accounts;

SELECT * FROM event_bookings;

SELECT * FROM booking_asset_allocations;

SELECT * FROM maintenance_and_restock_logs;


