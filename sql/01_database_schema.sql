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





SELECT COUNT(*) FROM voters_raw;
SELECT COUNT(*) FROM death_registry;
SELECT COUNT(*) FROM migration_registry;



SELECT dq_status, COUNT(*)
FROM voters_clean
GROUP BY dq_status;




SELECT duplicate_type, COUNT(*)
FROM voters_dedupe
GROUP BY duplicate_type;


SELECT check_type, verification_status, COUNT(*)
FROM voters_verification
GROUP BY check_type, verification_status;



SELECT eligibility_status, reason_code, COUNT(*)
FROM voters_eligibility
GROUP BY eligibility_status, reason_code;




INSERT INTO voters_final (voter_id)
SELECT voter_id
FROM voters_eligibility
WHERE eligibility_status = 'KEEP';


SELECT 
    CASE
        WHEN derived_age < 18 THEN 'Underage'
        WHEN derived_age BETWEEN 18 AND 25 THEN '18-25'
        WHEN derived_age BETWEEN 26 AND 40 THEN '26-40'
        WHEN derived_age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS age_band,
    COUNT(*) AS voters
FROM voters_clean
GROUP BY age_band
ORDER BY age_band;

SELECT 
    gender,
    COUNT(*) AS voters
FROM voters_clean
GROUP BY gender;


SELECT 
    district,
    COUNT(*) AS voters
FROM voters_clean
GROUP BY district
ORDER BY voters DESC;


SELECT 
    COUNT(CASE WHEN dq_status = 'UNDERAGE' THEN 1 END) * 100.0 /
    COUNT(*) AS underage_percentage
FROM voters_clean;


SELECT 
    COUNT(CASE WHEN dq_status = 'MISSING_DOB' THEN 1 END) * 100.0 /
    COUNT(*) AS missing_dob_percentage
FROM voters_clean;


SELECT 
    COUNT(CASE WHEN duplicate_type != 'UNIQUE' THEN 1 END) * 100.0 /
    COUNT(*) AS duplicate_percentage
FROM voters_dedupe;

SELECT 
    vc.district,
    COUNT(CASE WHEN vc.dq_status = 'UNDERAGE' THEN 1 END) AS underage,
    COUNT(CASE WHEN vc.dq_status = 'MISSING_DOB' THEN 1 END) AS missing_dob,
    COUNT(CASE WHEN vd.duplicate_type != 'UNIQUE' THEN 1 END) AS duplicates
FROM voters_clean vc
LEFT JOIN voters_dedupe vd 
    ON vc.voter_id = vd.voter_id
GROUP BY vc.district;





SELECT 
    reason_code,
    COUNT(*) AS voters_removed
FROM voters_eligibility
WHERE eligibility_status = 'DELETE'
GROUP BY reason_code
ORDER BY voters_removed DESC;


SELECT 
    vc.district,
    COUNT(*) AS deleted_voters
FROM voters_clean vc
JOIN voters_eligibility ve 
    ON vc.voter_id = ve.voter_id
WHERE ve.eligibility_status = 'DELETE'
GROUP BY vc.district
ORDER BY deleted_voters DESC;


SELECT 
    check_type,
    verification_status,
    COUNT(*) AS cases
FROM voters_verification
GROUP BY check_type, verification_status;




SELECT
    (SELECT COUNT(*) FROM voters_raw) AS total_registered,
    (SELECT COUNT(*) FROM voters_final) AS final_eligible;
    
    
    
    
SELECT 
    COUNT(CASE WHEN eligibility_status = 'DELETE' THEN 1 END) * 100.0 /
    COUNT(*) AS deletion_percentage
FROM voters_eligibility;
    
    
    
SELECT 
    COUNT(*) AS verified_issues
FROM voters_verification
WHERE verification_status LIKE 'VERIFIED%';


SELECT 
    eligibility_status,
    AVG(confidence_score) AS avg_confidence
FROM voters_eligibility
GROUP BY eligibility_status;




SELECT aadhaar_id, COUNT(*) AS cnt
FROM voters_clean
GROUP BY aadhaar_id
HAVING COUNT(*) > 1;



SELECT DISTINCT district
FROM voters_clean;