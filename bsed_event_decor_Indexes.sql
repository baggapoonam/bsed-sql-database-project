/* Birchwood & Saffron Event Decor (BSED) */
/* Course: DA1B (hIntSQL) - Introduction to SQL Databases */
/* File 3: Index Creation Script */

USE bsed_event_decor;
# Select the bsed_event_decor database so all indexes are created on the correct tables

SELECT DATABASE() AS active_databse;
# Verify which database is currently active; the output reflects 'bsed_event_decor'


/* PART 1: PERFORMANCE INDEXES ON FREQUENTLY FILTERED & GROUPED COLUMNS */

# 1. Inventory_Assets: Creates indexes on category and condition_status to speed up WHERE filters and GROUP BY queries
CREATE INDEX idx_inventory_category ON Inventory_Assets(category);

CREATE INDEX idx_inventory_condition ON Inventory_Assets(condition_status);


# 2. Artisan_Suppliers: Creates indexes on primary_specialty and city_region to optimize vendor searches by trade and location
CREATE INDEX idx_supplier_specialty ON Artisan_Suppliers(primary_specialty);

CREATE INDEX idx_supplier_region ON Artisan_Suppliers(city_region);


# 3. Client_Accounts: Creates indexes on city and account_type to speed up client directory lookups
CREATE INDEX idx_client_city ON Client_Accounts(city);

CREATE INDEX idx_client_account_type ON Client_Accounts(account_type);


# 4. Event_Bookings: Creates indexes on event_date and booking_status to improve BETWEEN date-range filters and chronological sorting
CREATE INDEX idx_event_date ON Event_Bookings(event_date);

CREATE INDEX idx_booking_status ON Event_Bookings(booking_status);


# 5. Booking_Asset_Allocations: Creates indexes on rental_rate_per_unit and logistics_status to speed up rate comparisons and status checks
CREATE INDEX idx_allocation_rental_rate ON Booking_Asset_Allocations(rental_rate_per_unit);

CREATE INDEX idx_allocation_logistics ON Booking_Asset_Allocations(logistics_status);


# 6. Maintenance_And_Restock_Logs: Creates indexes on service_cost and service_status to speed up cost subqueries and status filtering
CREATE INDEX idx_maintenance_cost ON Maintenance_And_Restock_Logs(service_cost);

CREATE INDEX idx_maintenance_status ON Maintenance_And_Restock_Logs(service_status);


/* PART 2: VERIFYING INDEXES WITH SHOW INDEX */
# Runs SHOW INDEX across all 6 tables to verify that each custom index was created
# I have observed that SHOW INDEX displays many diagnostic metadata columns 
# (such as Sub_part, Packed, and Comment) that appear blank or NULL because optional features were not used

# SHOW INDEXES VERIFIES INDEXES exist and information. 
SHOW INDEX FROM Inventory_Assets;

SHOW INDEX FROM Artisan_Suppliers;

SHOW INDEX FROM Client_Accounts;

SHOW INDEX FROM Event_Bookings;

SHOW INDEX FROM Booking_Asset_Allocations;

SHOW INDEX FROM Maintenance_And_Restock_Logs;

# this shows so many additional columns that are either blank or have null values
# MySQL displays a diagnostic report describing every index on that table. 
# Most of those diagnostic fields are optional features, so MySQL displays NULL or blank values for them 


/* PART 3: VERIFYING TABLE STRUCTURE WITH DESCRIBE */
# Uses DESCRIBE on all 6 tables to inspect the table blueprint and confirm indexed columns
# The output reflects 'PRI' for primary key columns and 'MUL' in the Key column for every indexed column without changing the table's column order

DESCRIBE Inventory_Assets;

DESCRIBE Artisan_Suppliers;

DESCRIBE Client_Accounts;

DESCRIBE Event_Bookings;

DESCRIBE Booking_Asset_Allocations;

DESCRIBE Maintenance_And_Restock_Logs;


/***** PART 4: ADDITIONAL FOREIGN KEY INDEXES 
ADDITIONAL FOREIGN KEY INDEXES
Improves join performance between parent and child tables*/
# Explicitly creates named indexes on foreign key columns across child tables to improve multi-table JOIN performance

# Event_Bookings -> Client_Accounts
CREATE INDEX idx_booking_client
ON Event_Bookings(client_id);

# Booking_Asset_Allocations -> Event_Bookings
CREATE INDEX idx_allocation_booking
ON Booking_Asset_Allocations(booking_id);


# Booking_Asset_Allocations -> Inventory_Assets
CREATE INDEX idx_allocation_asset
ON Booking_Asset_Allocations(asset_id);

# Maintenance_And_Restock_Logs -> Inventory_Assets
CREATE INDEX idx_maintenance_asset
ON Maintenance_And_Restock_Logs(asset_id);

# Maintenance_And_Restock_Logs -> Artisan_Suppliers
CREATE INDEX idx_maintenance_supplier
ON Maintenance_And_Restock_Logs(supplier_id);


# Runs SHOW INDEX on the 3 child tables; 
# the output confirms that both the earlier custom indexes and the new foreign key indexes exist
SHOW INDEX FROM Event_Bookings;
SHOW INDEX FROM Booking_Asset_Allocations;
SHOW INDEX FROM Maintenance_And_Restock_Logs;


/* PART 5: CLEAN SUMMARY VIEW OF INDEXES USING INFORMATION_SCHEMA */
# Queries INFORMATION_SCHEMA.STATISTICS to filter and display only the 5 newly added foreign key indexes
# I have observed that this returns a clean 3-column summary (TABLE_NAME, INDEX_NAME, COLUMN_NAME) without any extra NULL metadata columns

SELECT
TABLE_NAME,
INDEX_NAME,
COLUMN_NAME
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'bsed_event_decor'
AND INDEX_NAME IN
(
'idx_booking_client',
'idx_allocation_booking',
'idx_allocation_asset',
'idx_maintenance_asset',
'idx_maintenance_supplier'
)
ORDER BY TABLE_NAME, INDEX_NAME;


# Queries INFORMATION_SCHEMA.STATISTICS across the entire bsed_event_decor schema
# The output reflects all 28 indexes across all 6 tables (6 PRIMARY keys, 5 automatic InnoDB foreign key indexes, 12 column indexes, and 5 named foreign key indexes)
SELECT 
    TABLE_NAME, 
    INDEX_NAME, 
    COLUMN_NAME
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'bsed_event_decor';





































