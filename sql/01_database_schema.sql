DROP DATABASE IF EXISTS election_revision;
CREATE DATABASE election_revision;
USE election_revision;


CREATE TABLE voters_raw (
    voter_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(20),
    aadhaar_id VARCHAR(20),
    address_line1 VARCHAR(100),
    area VARCHAR(50),
    city VARCHAR(50),
    district VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    registration_date DATE
);

CREATE TABLE death_registry (
    death_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    death_date DATE,
    district VARCHAR(50)
);

CREATE TABLE migration_registry (
    migration_id INT PRIMARY KEY AUTO_INCREMENT,
    voter_id INT,
    migration_status VARCHAR(20)
);

CREATE TABLE voters_clean (
    voter_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,
    gender VARCHAR(10),
    phone_number VARCHAR(20),
    aadhaar_id VARCHAR(20),
    address_line1 VARCHAR(100),
    area VARCHAR(50),
    city VARCHAR(50),
    district VARCHAR(50),
    state VARCHAR(50),
    pincode VARCHAR(10),
    registration_date DATE,
    derived_age INT,
    dq_status VARCHAR(30)
);


CREATE TABLE voters_dedupe (
    voter_id INT PRIMARY KEY,
    duplicate_type VARCHAR(40)
);


CREATE TABLE voters_verification (
    verification_id INT PRIMARY KEY AUTO_INCREMENT,
    voter_id INT,
    check_type VARCHAR(30),
    detected_flag VARCHAR(10),
    verification_status VARCHAR(30),
    confidence_score DECIMAL(4,2)
);


CREATE TABLE voters_eligibility (
    voter_id INT PRIMARY KEY,
    eligibility_status VARCHAR(20),
    reason_code VARCHAR(50),
    confidence_score DECIMAL(4,2)
);


CREATE TABLE voters_final (
    voter_id INT PRIMARY KEY
);

CREATE TABLE audit_log (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    voter_id INT,
    decision VARCHAR(20),
    reason_code VARCHAR(50),
    confidence_score DECIMAL(4,2),
    decision_timestamp DATETIME
);

SHOW TABLES;
