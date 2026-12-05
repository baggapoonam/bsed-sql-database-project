/* Birchwood & Saffron Event Decor (BSED) */
/* Course: DA1B (hIntSQL) - Introduction to SQL Databases */
/* File 1: Database and Table Creation Script (DDL) */
/* Third Normal Form (3NF) SQL & Excel Portfolio Dataset | Total Inventory Capital: $100,000.00 */
/* 100% Synthetic Data (2024–2025) with zero real-world references. Any relationship found is merely coincidental. */

CREATE DATABASE IF NOT EXISTS bsed_event_decor;
# Creates the bsed_event_decor database if it does not already exist so the script can be rerun safely

USE bsed_event_decor;
# sets bsed_event_decor database as the active databse for all subsequesnt table creation commands

SELECT DATABASE() AS ACTIVE_DATABASE;
# confirms which database is currently active; the outputs will reflect bsed_event_decor


/* TABLE DEFINITIONS (DDL - DATA DEFINITION LANGUAGE) */
# Drops all 6 tables in reverse dependency order (child tables with foreign keys first, parent tables last)
# I have observed that dropping child tables before parent tables prevents foreign key constraint errors when resetting the schema

DROP TABLE IF EXISTS Maintenance_And_Restock_Logs;
DROP TABLE IF EXISTS Booking_Asset_Allocations;
DROP TABLE IF EXISTS Event_Bookings;
DROP TABLE IF EXISTS Client_Accounts;
DROP TABLE IF EXISTS Artisan_Suppliers;
DROP TABLE IF EXISTS Inventory_Assets;


# Table 1: Inventory_Assets (Parent table storing physical decor inventory on hand)
# Defines asset_id as PRIMARY KEY, adds a CHECK constraint for valid condition statuses, and uses a generated column for total_asset_value
CREATE TABLE Inventory_Assets 
(
    asset_id CHAR(6) NOT NULL PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(40) NOT NULL,
    qty_in_stock INT NOT NULL,
    unit_replacement_cost DECIMAL(8,2) NOT NULL,
    total_asset_value DECIMAL(10,2) 
        AS (qty_in_stock * unit_replacement_cost),
    storage_zone VARCHAR(40) NOT NULL,
    condition_status VARCHAR(50) NOT NULL
        CHECK (condition_status IN ('Excellent', 'Good', 'Fair'))
) ENGINE = InnoDB;

# Describe inspects the structure of the Inventory_Assets; The output shows 'PRI' as Primary key on asset_id and 'VIRTUAL GENERATED' in the Extra column for total_asset_value
DESCRIBE Inventory_Assets;


# Table 2: Artisan_Suppliers (Parent table storing contact details, specialties, and lead times of approved vendors)
# Defines supplier_id as PRIMARY KEY using InnoDB engine to support foreign key relationships
CREATE TABLE Artisan_Suppliers 
(
    supplier_id CHAR(6) NOT NULL PRIMARY KEY,
    vendor_name VARCHAR(80) NOT NULL,
    contact_person VARCHAR(60) NOT NULL,
    email VARCHAR(80) NOT NULL,
    city_region VARCHAR(50) NOT NULL,
    primary_specialty VARCHAR(40) NOT NULL,
    lead_time_days TINYINT NOT NULL
) ENGINE = InnoDB;

# Verifies the columns and data types of Artisan_Suppliers; the output reflects 7 NOT NULL columns with supplier_id marked as 'PRI'
DESCRIBE Artisan_Suppliers;


# Table 3: Client_Accounts (Parent table storing client directory records and onboarding dates)
# Defines client_id as PRIMARY KEY with fixed-length CHAR(17) formatting for phone numbers
CREATE TABLE Client_Accounts 
(
    client_id CHAR(6) NOT NULL PRIMARY KEY,
    client_name VARCHAR(80) NOT NULL,
    account_type VARCHAR(40) NOT NULL,
    email VARCHAR(80) NOT NULL,
    phone_number CHAR(17) NOT NULL,
    city VARCHAR(50) NOT NULL,
    onboard_date DATE NOT NULL
) ENGINE = InnoDB;

# Verifies the structure of Client_Accounts; the output shows 7 NOT NULL columns and 'PRI' on client_id
DESCRIBE Client_Accounts;


# Table 4: Event_Bookings (Child table storing scheduled and completed event contracts)
# Links client_id as a FOREIGN KEY referencing Client_Accounts(client_id) and enforces valid booking statuses via a CHECK constraint
CREATE TABLE Event_Bookings 
(
    booking_id CHAR(6) NOT NULL PRIMARY KEY,
    client_id CHAR(6) NOT NULL,
    event_title VARCHAR(80) NOT NULL,
    event_date DATE NOT NULL,
    venue_name VARCHAR(80) NOT NULL,
    guest_count INT NOT NULL,
    contract_total DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) NOT NULL
        CHECK (booking_status IN ('Confirmed', 'Completed', 'Pending Deposit')),
    FOREIGN KEY (client_id) REFERENCES Client_Accounts(client_id)
) ENGINE = InnoDB;

# Inspects Event_Bookings; I have observed that MySQL automatically displays 'PRI' on booking_id and 'MUL' on client_id to indicate the foreign key index
DESCRIBE Event_Bookings;


# Table 5: Booking_Asset_Allocations (Junction table resolving the many-to-many relationship between events and inventory SKUs)
# Links booking_id to Event_Bookings and asset_id to Inventory_Assets, and auto-calculates line_rental_total as a generated column
CREATE TABLE Booking_Asset_Allocations 
(
    allocation_id CHAR(6) NOT NULL PRIMARY KEY,
    booking_id CHAR(6) NOT NULL,
    asset_id CHAR(6) NOT NULL,
    qty_allocated SMALLINT NOT NULL,
    rental_rate_per_unit DECIMAL(7,2) NOT NULL,
    line_rental_total DECIMAL(10,2) 
        AS (qty_allocated * rental_rate_per_unit),
    logistics_status VARCHAR(20) NOT NULL
        CHECK (logistics_status IN ('Returned Clean', 'Scheduled', 'Reserved')),
    FOREIGN KEY (booking_id) REFERENCES Event_Bookings(booking_id),
    FOREIGN KEY (asset_id) REFERENCES Inventory_Assets(asset_id)
) ENGINE = InnoDB;

# Verifies Booking_Asset_Allocations; the output shows 'PRI' on allocation_id, 'MUL' on both foreign keys, and 'VIRTUAL GENERATED' on line_rental_total
DESCRIBE Booking_Asset_Allocations;


# Table 6: Maintenance_And_Restock_Logs (Child table tracking refurbishment, sanitization, and supplier maintenance history)
# Connects asset_id to Inventory_Assets and supplier_id to Artisan_Suppliers, restricting service_status to 'Completed' or 'Scheduled'
CREATE TABLE Maintenance_And_Restock_Logs 
(
    log_id CHAR(6) NOT NULL PRIMARY KEY,
    asset_id CHAR(6) NOT NULL,
    supplier_id CHAR(6) NOT NULL,
    service_date DATE NOT NULL,
    service_description VARCHAR(120) NOT NULL,
    service_cost DECIMAL(8,2) NOT NULL,
    service_status VARCHAR(20) NOT NULL 
        CHECK (service_status IN ('Completed', 'Scheduled')),
    FOREIGN KEY (asset_id) REFERENCES Inventory_Assets(asset_id),
    FOREIGN KEY (supplier_id) REFERENCES Artisan_Suppliers(supplier_id)
) ENGINE = InnoDB;

# Verifies Maintenance_And_Restock_Logs; the output reflects 'PRI' on log_id and 'MUL' on both asset_id and supplier_id
DESCRIBE Maintenance_And_Restock_Logs;


# Lists all tables created inside bsed_event_decor
# I have observed that SHOW TABLES displays all 6 tables in alphabetical order rather than the order they were created in the script
SHOW TABLES;

# I ran this show tables command once again after making the view tables so now I see 9 tables instead of 6 tables.
# 6 Base Tables: artisan_suppliers, booking_asset_allocations, client_accounts, event_bookings, inventory_assets, and maintenance_and_restock_logs.
# 3 Views: Earlier, MySQL saved them inside bsed_event_decor alongside my tables. The tables can be located in Schemas.





