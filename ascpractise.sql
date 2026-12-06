


CREATE DATABASE factory_traffic_db;


-- =========================================
-- FACTORY TRAFFIC INTERLOCK
-- PHASE 1: DATABASE TABLES
-- =========================================


-- TABLE 1: JUNCTIONS

CREATE TABLE junctions (
    junction_id SERIAL PRIMARY KEY,
    junction_name VARCHAR(100),
    location VARCHAR(150)
);


-- TABLE 2: VEHICLES

CREATE TABLE vehicles (
    vehicle_id SERIAL PRIMARY KEY,
    vehicle_name VARCHAR(100),
    vehicle_type VARCHAR(50)
);


-- TABLE 3: VEHICLE EVENTS

CREATE TABLE vehicle_events (
    event_id SERIAL PRIMARY KEY,
    junction_id INTEGER REFERENCES junctions(junction_id),
    vehicle_id INTEGER REFERENCES vehicles(vehicle_id),
    direction VARCHAR(20),
    event_type VARCHAR(50),
    sequence_no INTEGER,
    event_time TIMESTAMP
);


-- TABLE 4: VEHICLE QUEUES

CREATE TABLE vehicle_queues (
    queue_id SERIAL PRIMARY KEY,
    junction_id INTEGER REFERENCES junctions(junction_id),
    direction VARCHAR(20),
    vehicle_type VARCHAR(50),
    queue_count INTEGER
);

SELECT * FROM vehicle_queues;



-- INSERT INTO JUNCTIONS

INSERT INTO junctions
(junction_name, location)
VALUES
('Junction A', 'Factory North Zone'),
('Junction B', 'Factory South Zone');


-- INSERT INTO VEHICLES

INSERT INTO vehicles
(vehicle_name, vehicle_type)
VALUES
('Emergency Vehicle 01', 'EMERGENCY'),
('Delivery Truck 01', 'TRUCK'),
('Forklift 01', 'FORKLIFT'),
('Employee Car 01', 'EMPLOYEE_VEHICLE');


-- INSERT INTO VEHICLE EVENTS

INSERT INTO vehicle_events
(junction_id, vehicle_id, direction,
 event_type, sequence_no, event_time)
VALUES
(1, 1, 'NORTH', 'VEHICLE_ARRIVED', 1, NOW()),
(1, 2, 'EAST', 'VEHICLE_ARRIVED', 1, NOW()),
(1, 3, 'SOUTH', 'VEHICLE_ARRIVED', 1, NOW()),
(2, 4, 'WEST', 'VEHICLE_ARRIVED', 1, NOW());


-- INSERT INTO VEHICLE QUEUES

INSERT INTO vehicle_queues
(junction_id, direction, vehicle_type, queue_count)
VALUES
(1, 'NORTH', 'EMERGENCY', 1),
(1, 'EAST', 'TRUCK', 2),
(1, 'SOUTH', 'FORKLIFT', 3),
(2, 'WEST', 'EMPLOYEE_VEHICLE', 2);


SELECT * FROM vehicle_queues;

SELECT * FROM vehicle_events;

SELECT * FROM vehicles;

SELECT * FROM junctions;