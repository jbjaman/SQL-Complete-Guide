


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