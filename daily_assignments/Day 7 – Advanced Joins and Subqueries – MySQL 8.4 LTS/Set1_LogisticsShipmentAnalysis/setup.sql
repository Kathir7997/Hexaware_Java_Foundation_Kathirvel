DROP DATABASE IF EXISTS logistics_db;
CREATE DATABASE logistics_db;
USE logistics_db;

CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL
);

CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(60) NOT NULL,
    mode VARCHAR(20) NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(60) NOT NULL,
    city VARCHAR(40) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(60) NOT NULL,
    role VARCHAR(40) NOT NULL,
    hub_id INT NOT NULL,
    supervisor_id INT NULL,
    FOREIGN KEY (hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (supervisor_id) REFERENCES employees(emp_id)
);

CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    tracking_no VARCHAR(20) NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    carrier_id INT NOT NULL,
    origin_hub_id INT NOT NULL,
    dest_hub_id INT NOT NULL,
    shipped_date DATE NOT NULL,
    expected_date DATE NOT NULL,
    delivered_date DATE NOT NULL,
    shipping_cost DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (carrier_id) REFERENCES carriers(carrier_id),
    FOREIGN KEY (origin_hub_id) REFERENCES hubs(hub_id),
    FOREIGN KEY (dest_hub_id) REFERENCES hubs(hub_id)
);

CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT NOT NULL,
    event_date DATE NOT NULL,
    event_status VARCHAR(30) NOT NULL,
    remarks VARCHAR(80) NOT NULL,
    FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id)
);

INSERT INTO hubs VALUES
(1, 'Chennai Central', 'Chennai'),
(2, 'Bengaluru Tech Park', 'Bengaluru'),
(3, 'Mumbai West', 'Mumbai'),
(4, 'Kochi Port', 'Kochi');

INSERT INTO carriers VALUES
(1, 'BlueDart Express', 'Air'),
(2, 'Delhivery Surface', 'Road'),
(3, 'SafeXpress Cargo', 'Road'),
(4, 'QuickFreight Air', 'Air');

INSERT INTO customers VALUES
(1, 'Aarav Mehta', 'Chennai'),
(2, 'Divya Nair', 'Bengaluru'),
(3, 'Rohan Verma', 'Mumbai'),
(4, 'Sneha Iyer', 'Chennai'),
(5, 'Vikram Das', 'Pune');

INSERT INTO employees VALUES
(1, 'Karthik Rao', 'Regional Director', 1, NULL),
(2, 'Meera Menon', 'Hub Manager', 1, 1),
(3, 'Suresh Babu', 'Dispatch Lead', 2, 1),
(4, 'Ananya Roy', 'Hub Manager', 3, 1),
(5, 'Pranav Joshi', 'Route Coordinator', 1, 2),
(6, 'Neha Kapoor', 'Hub Executive', 2, 3);

INSERT INTO shipments VALUES
(1, 'TRK1001', 1, 1, 2, 1, '2026-12-01', '2026-12-03', '2026-12-03', 450.00),
(2, 'TRK1002', 1, 1, 1, 2, '2026-12-02', '2026-12-04', '2026-12-05', 620.00),
(3, 'TRK1003', 1, 2, 1, 3, '2026-12-02', '2026-12-05', '2026-12-09', 980.00),
(4, 'TRK1004', 1, 3, 3, 4, '2026-12-04', '2026-12-07', '2026-12-10', 840.00),
(5, 'TRK1005', 2, 2, 2, 3, '2026-12-05', '2026-12-08', '2026-12-12', 1100.00),
(6, 'TRK1006', 2, 1, 2, 4, '2026-12-06', '2026-12-08', '2026-12-08', 540.00),
(7, 'TRK1007', 2, 3, 1, 4, '2026-12-08', '2026-12-11', '2026-12-14', 1250.00),
(8, 'TRK1008', 3, 2, 3, 1, '2026-12-10', '2026-12-13', '2026-12-17', 920.00),
(9, 'TRK1009', 3, 1, 3, 2, '2026-12-12', '2026-12-14', '2026-12-15', 700.00),
(10, 'TRK1010', 4, 3, 1, 2, '2026-12-14', '2026-12-17', '2026-12-18', 750.00),
(11, 'TRK1011', 4, 2, 2, 1, '2026-12-15', '2026-12-18', '2026-12-18', 880.00);

INSERT INTO delivery_events VALUES
(1, 1, '2026-12-01', 'DISPATCHED', 'Departed Bengaluru hub'),
(2, 1, '2026-12-03', 'DELIVERED', 'Signed at Chennai desk'),
(3, 2, '2026-12-05', 'DELIVERED', 'Minor weather hold'),
(4, 3, '2026-12-09', 'DELIVERED', 'Highway traffic delay'),
(5, 4, '2026-12-10', 'DELIVERED', 'Port clearance delay'),
(6, 5, '2026-12-12', 'DELIVERED', 'Late linehaul arrival'),
(7, 6, '2026-12-08', 'DELIVERED', 'Delivered on time'),
(8, 7, '2026-12-14', 'DELIVERED', 'Route diversion delay'),
(9, 8, '2026-12-17', 'DELIVERED', 'Hub sorting backlog'),
(10, 9, '2026-12-15', 'DELIVERED', 'Slight arrival delay');

/*
output
Database logistics_db created
Inserted 4 hubs, 4 carriers, 5 customers, 6 employees, 11 shipments, 10 delivery_events

we created the logistics database with hubs carriers customers employees shipments and delivery events
one hub has zero outbound shipments one carrier has no shipments and one customer has no orders
this seed data supports inner left right self joins and nested subqueries cleanly
*/
