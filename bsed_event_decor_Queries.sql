/* Birchwood & Saffron Event Decor (BSED) */
/* Course: DA1B (hIntSQL) - Introduction to SQL Databases */
/* File 4: SQL Queries : Queries Creation Script */


# Selects the bsed_event_decor database so all data records are inserted into the proper schema
USE bsed_event_decor;

# Confirms the active database before populating records
# The output reflects 'bsed_event_decor' as the active schema
SELECT DATABASE() AS ACTIVE_DATABASE;



/* SECTION 1: MULTI-TABLE JOINS (WHERE-CLAUSE & INNER JOIN) */

# Query 1A: Joins Inventory_Assets, Booking_Asset_Allocations, and Maintenance_And_Restock_Logs via asset_id to filter items with 'Completed' maintenance logs
# I learned that omitting the second join condition (mr.asset_id = ia.asset_id) causes a 126-row Cartesian product; with both join conditions included, the output reflects 11 matching records after adding ALC515
SELECT 
    ia.asset_id, ia.item_name, ia.category, 
    ba.allocation_id, ba.logistics_status, 
    mr.log_id, mr.service_description, mr.service_status
FROM Inventory_Assets AS ia, Booking_Asset_Allocations AS ba, Maintenance_And_Restock_Logs AS mr
WHERE (ia.asset_id = ba.asset_id)
  AND (mr.asset_id = ia.asset_id)
  AND (mr.service_status = 'Completed')
ORDER BY ia.asset_id;


# Query 1B: Uses the same 3-table join while filtering specifically for the 'Flowers & Botanicals' category
# The output displays 4 floral allocation and maintenance records (INV108 booked twice, INV111, and INV112)
SELECT 
    ia.asset_id, ia.item_name, ia.category, 
    ba.allocation_id, ba.logistics_status, 
    mr.log_id, mr.service_description, mr.service_status
FROM Inventory_Assets AS ia, Booking_Asset_Allocations AS ba, Maintenance_And_Restock_Logs AS mr
WHERE (ia.asset_id = ba.asset_id)
  AND (mr.asset_id = ia.asset_id)
  AND (ia.category = 'Flowers & Botanicals')
ORDER BY ia.asset_id;


# Query 1C: Joins the same 3 tables and applies the <= comparison operator to find items with unit replacement costs of $500.00 or less
# The output reflects 7 records across lower-cost catalog items sorted ascending by asset_id
SELECT 
    ia.asset_id, ia.item_name, ia.category, 
    ba.allocation_id, ba.logistics_status, 
    mr.log_id, mr.service_description, mr.service_status
FROM Inventory_Assets AS ia, Booking_Asset_Allocations AS ba, Maintenance_And_Restock_Logs AS mr
WHERE (ia.asset_id = ba.asset_id)
  AND (mr.asset_id = ia.asset_id)
  AND (ia.unit_replacement_cost <= 500)
ORDER BY ia.asset_id;


# Query 2: Rewrites the 3-table join using explicit INNER JOIN syntax and filters for rental rates above $100.00 per unit
# I observed that explicit INNER JOIN syntax separates join logic from WHERE filters cleanly, and the output reflects 11 high-rate allocation records (including ALC515 for INV107)
SELECT 
    ia.asset_id, ia.item_name, ia.category, 
    ba.allocation_id, ba.rental_rate_per_unit, 
    mr.log_id, mr.service_description, mr.service_status
FROM Inventory_Assets AS ia
INNER JOIN Booking_Asset_Allocations AS ba
    ON ia.asset_id = ba.asset_id
INNER JOIN Maintenance_And_Restock_Logs AS mr
    ON ia.asset_id = mr.asset_id
WHERE ba.rental_rate_per_unit > 100.00
ORDER BY ia.asset_id;



/* SECTION 2: OUTER JOINS (LEFT JOIN & RIGHT JOIN) */

# Query 3: Performs a LEFT JOIN from Client_Accounts to Event_Bookings using client_id to review all clients alongside their booked events
# The output shows all 12 clients matched with their respective event titles, dates, and venues without NULL rows because every client has a booking
SELECT 
    ca.client_id, 
    ca.client_name, 
    ca.account_type,
    eb.booking_id, 
    eb.event_title, 
    eb.event_date, 
    eb.venue_name
FROM Client_Accounts AS ca
LEFT JOIN Event_Bookings AS eb
    ON ca.client_id = eb.client_id
ORDER BY eb.booking_id;


# Query 4: Performs a RIGHT JOIN from Booking_Asset_Allocations to Event_Bookings with a rental rate condition (>= $150.00) placed inside the ON clause
# I learned that placing the filter in ON preserves all 12 events while showing NULL on the left for events without premium rentals; after adding ALC515, EVT410 now displays 4 allocated units instead of NULL
SELECT 
    ba.allocation_id, 
    ba.booking_id, 
    ba.qty_allocated,
    eb.event_title, 
    eb.event_date, 
    eb.venue_name,
    eb.guest_count
FROM Booking_Asset_Allocations AS ba
RIGHT JOIN Event_Bookings AS eb
    ON eb.booking_id = ba.booking_id
    AND ba.rental_rate_per_unit >= 150.00
ORDER BY eb.booking_id;



/* SECTION 3: AGGREGATE FUNCTIONS, GROUP BY, WHERE, AND HAVING */

# Query 5: Combines INNER JOIN with SUM() and COUNT() grouped at the asset level to compare available stock against total units booked and rental revenue
# I learned during debugging that excluding qty_allocated and rental_rate_per_unit from GROUP BY allows multi-booked items (INV106, INV107, INV108) to combine properly, showing times_booked = 2 in the output
SELECT 
    ia.asset_id,
    ia.item_name,
    ia.category,
    ia.qty_in_stock,
    SUM(ba.qty_allocated) AS total_qty_booked,
    SUM(ba.qty_allocated * ba.rental_rate_per_unit) AS total_rental_revenue,
    COUNT(ba.booking_id) AS times_booked
FROM Inventory_Assets AS ia
INNER JOIN Booking_Asset_Allocations AS ba
    ON ia.asset_id = ba.asset_id
GROUP BY 
    ia.asset_id, 
    ia.item_name, 
    ia.category, 
    ia.qty_in_stock
ORDER BY ia.asset_id;


# Query 6A: Filters for 'Excellent' condition items using WHERE, groups by category, and applies HAVING (> $8,000.00) to rank top capital categories
# The output reflects 4 categories exceeding $8,000.00, led by South Asian Decor ($25,100.00 across 3 items) and Flowers & Botanicals ($16,900.00 across 2 items)
SELECT 
    category,
    COUNT(asset_id) AS item_count,
    SUM(qty_in_stock) AS total_qty,
    SUM(qty_in_stock * unit_replacement_cost) AS total_asset_value
FROM Inventory_Assets
WHERE condition_status = 'Excellent'
GROUP BY category
HAVING SUM(total_asset_value) > 8000.00
ORDER BY total_asset_value DESC;


# Query 6B: Modifies Query 6A by grouping by both category and asset_id so HAVING evaluates individual items rather than combined category totals
# I observed how changing GROUP BY granularity changes the output to 4 individual high-value items (INV104, INV101, INV111, and INV103) above $8,000.00
SELECT 
    category,
    asset_id,
    SUM(qty_in_stock) AS total_qty,
    SUM(qty_in_stock * unit_replacement_cost) AS total_asset_value
FROM Inventory_Assets
WHERE condition_status = 'Excellent'
GROUP BY category, asset_id
HAVING SUM(total_asset_value) > 8000.00
ORDER BY total_asset_value DESC;


# Query 7: Uses MIN() and MAX() aggregate functions with the BETWEEN operator to find the lowest and highest contract totals between April and August 2025
# The output returns a single summary row showing $5,850.00 as lowest_booking and $16,900.00 as highest_booking, without displaying the event details
SELECT 
    MIN(contract_total) AS lowest_booking,
    MAX(contract_total) AS highest_booking
FROM Event_Bookings
WHERE event_date BETWEEN '2025-04-01' AND '2025-08-30';


/* SECTION 4: NESTED SUBQUERIES (SCALAR, UNION, AND NOT IN) */

# Query 8: Uses a RIGHT JOIN with a scalar subquery in the WHERE clause to find maintenance services costing at or above the overall average ($260.00)
# After Update #4 reassigned MNT604 to SUP211, the output reflects 5 above-average service logs including SUP211 in Guelph, ON for $420.00
SELECT
    s.supplier_id,
    s.city_region,
    s.primary_specialty,
    mr.service_description,
    mr.service_cost
FROM Artisan_Suppliers AS s 
RIGHT JOIN Maintenance_And_Restock_Logs AS mr
    ON s.supplier_id = mr.supplier_id 
WHERE mr.service_cost >= (
    SELECT AVG(service_cost)
    FROM Maintenance_And_Restock_Logs    
);


# Query 9: Solves Query 7's limitation by using a self-contained nested subquery with MIN(), MAX(), UNION, and IN inside a BETWEEN date window
# I found that stacking MIN() and MAX() with UNION provides a single column for IN, and the output displays the full booking details for EVT406 ($5,850.00) and EVT404 ($16,900.00)
SELECT
    booking_id,
    event_title,
    event_date,
    venue_name,
    contract_total
FROM Event_Bookings
WHERE event_date BETWEEN '2025-05-05' AND '2025-10-10'
  AND contract_total IN ( 
      SELECT MIN(contract_total) AS lowest_booking
      FROM Event_Bookings
      UNION 
      SELECT MAX(contract_total) AS highest_booking
      FROM Event_Bookings
  )
ORDER BY contract_total;

# Query 10: Uses a multi-table NOT IN nested subquery to identify events in Event_Bookings that have no records in Booking_Asset_Allocations
# After inserting ALC515 for completed event EVT410, the output accurately flags only the 2 unallocated events: EVT409 (awaiting decor selection) and EVT412 (pending deposit)
SELECT 
    booking_id,
    event_title,
    event_date,
    booking_status,
    contract_total
FROM Event_Bookings
WHERE booking_id NOT IN ( 
    SELECT booking_id
    FROM Booking_Asset_Allocations
)
ORDER BY event_date;


/* SECTION 5: STRING FUNCTIONS AND VIEWS */

# Query 11: Uses CONCAT() to combine vendor_name and city_region into a single formatted supplier directory string
# The output displays 12 rows pairing each supplier_id with its combined vendor name and location label
SELECT 
    supplier_id,
    CONCAT(vendor_name, ' - ', city_region) AS supplier_location
FROM Artisan_Suppliers;

# Query 12: Uses GROUP_CONCAT() with GROUP BY to combine all inventory item names belonging to each category onto one row
# The output condenses all 12 inventory SKUs into 7 category rows with comma-separated item lists
SELECT 
    category,
    GROUP_CONCAT(item_name SEPARATOR ', ') AS items_in_category
FROM Inventory_Assets
GROUP BY category;

# Query 13: Creates a reusable virtual table (VIEW) filtering Event_Bookings for 'Confirmed' events only, then queries the view
# The output displays the 6 confirmed upcoming events without needing to rewrite the WHERE status filter each time
CREATE OR REPLACE VIEW Confirmed_Events AS
SELECT booking_id, event_title, event_date, contract_total
FROM Event_Bookings
WHERE booking_status = 'Confirmed';

SELECT * FROM Confirmed_Events;


# Query 14: Creates a reusable VIEW summarizing key valuation columns from Inventory_Assets, then retrieves all rows from the view
# I created this view to simplify financial inventory reporting, and the output reflects all 12 SKU lines with their stock quantities and generated asset values
CREATE OR REPLACE VIEW Inventory_Value_Summary AS
SELECT
    asset_id,
    item_name,
    category,
    qty_in_stock,
    unit_replacement_cost,
    total_asset_value
FROM Inventory_Assets;
# This view can be used whenever I need to analyze inventory value without repeatedly writing the same SELECT statement

SELECT * FROM Inventory_Value_Summary;


# Query 15: Creates a reusable VIEW joining Event_Bookings and Client_Accounts to present a complete client-event revenue report
# I designed this view to store a frequently used join as a virtual table, and the output displays all 12 bookings alongside client names and contract totals
CREATE OR REPLACE VIEW Event_Revenue_Details AS
SELECT
    eb.booking_id,
    ca.client_name,
    eb.event_title,
    eb.event_date,
    eb.venue_name,
    eb.contract_total,
    eb.booking_status
FROM Event_Bookings eb
INNER JOIN Client_Accounts ca
    ON eb.client_id = ca.client_id;

SELECT * FROM Event_Revenue_Details;
# This view joins clients and bookings into a reusable business report.

# ***** This view stores a frequently used join between bookings and clients and is appropriate 
# because my project already includes several multi-table joins on Event_Bookings and Client_Accounts



/* =============================================================================
    AI USE REFLECTION
   =============================================================================
   1. Schema & Dataset Design: I designed the 3NF tables, business rules, and synthetic event decor dataset myself, using AI only as a secondary reviewer to double-check foreign key relationships and data consistency across Excel and MySQL.
   2. Query Writing & Testing: I wrote and tested my own JOIN, GROUP BY, HAVING, and subquery statements in MySQL Workbench, consulting AI occasionally to compare alternative ways of structuring multi-table filters.
   3. Critical Evaluation (Where AI Was Confusing): When I asked for feedback on simplifying a date-range subquery, AI suggested advanced syntax beyond our course scope, which I rejected in favor of writing simpler, textbook-aligned SQL.
   4. Overall Learning Takeaway: Using AI strictly as a verification tool rather than relying on it to write code reinforced my own troubleshooting skills and confidence in relational database design.
*/



