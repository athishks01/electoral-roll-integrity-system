--1.1 Age Band Distribution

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

--1.2 Gender Split
SELECT 
    gender,
    COUNT(*) AS voters
FROM voters_clean
GROUP BY gender;


--1.3 District Distribution
SELECT 
    district,
    COUNT(*) AS voters
FROM voters_clean
GROUP BY district
ORDER BY voters DESC;

--2.1 Underage Percentage
SELECT 
    COUNT(CASE WHEN dq_status = 'UNDERAGE' THEN 1 END) * 100.0 /
    COUNT(*) AS underage_percentage
FROM voters_clean;

--2.2 Missing DOB Percentage
SELECT 
    COUNT(CASE WHEN dq_status = 'MISSING_DOB' THEN 1 END) * 100.0 /
    COUNT(*) AS missing_dob_percentage
FROM voters_clean;

--2.3 Duplicate Percentage
SELECT 
    COUNT(CASE WHEN duplicate_type != 'UNIQUE' THEN 1 END) * 100.0 /
    COUNT(*) AS duplicate_percentage
FROM voters_dedupe;

--2.4 Issues by District
SELECT 
    vc.district,
    COUNT(CASE WHEN vc.dq_status = 'UNDERAGE' THEN 1 END) AS underage,
    COUNT(CASE WHEN vc.dq_status = 'MISSING_DOB' THEN 1 END) AS missing_dob,
    COUNT(CASE WHEN vd.duplicate_type != 'UNIQUE' THEN 1 END) AS duplicates
FROM voters_clean vc
LEFT JOIN voters_dedupe vd 
    ON vc.voter_id = vd.voter_id
GROUP BY vc.district;


--3.1 Deletion Reasons
SELECT 
    reason_code,
    COUNT(*) AS voters_removed
FROM voters_eligibility
WHERE eligibility_status = 'DELETE'
GROUP BY reason_code
ORDER BY voters_removed DESC;


--3.2 Deletions by District
SELECT 
    vc.district,
    COUNT(*) AS deleted_voters
FROM voters_clean vc
JOIN voters_eligibility ve 
    ON vc.voter_id = ve.voter_id
WHERE ve.eligibility_status = 'DELETE'
GROUP BY vc.district
ORDER BY deleted_voters DESC;


--3.3 Verification Outcomes
SELECT 
    check_type,
    verification_status,
    COUNT(*) AS cases
FROM voters_verification
GROUP BY check_type, verification_status;



--4.1 Roll Before vs After
SELECT
    (SELECT COUNT(*) FROM voters_raw) AS total_registered,
    (SELECT COUNT(*) FROM voters_final) AS final_eligible;
    
    
    
--4.2 Deletion Percentage   
SELECT 
    COUNT(CASE WHEN eligibility_status = 'DELETE' THEN 1 END) * 100.0 /
    COUNT(*) AS deletion_percentage
FROM voters_eligibility;
    
    
--  4.3 Integrity Improvement 
SELECT 
    COUNT(*) AS verified_issues
FROM voters_verification
WHERE verification_status LIKE 'VERIFIED%';


--4.4 Decision Confidence
SELECT 
    eligibility_status,
    AVG(confidence_score) AS avg_confidence
FROM voters_eligibility
GROUP BY eligibility_status;