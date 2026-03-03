# Electoral Roll Integrity & Anomaly Detection System

## Overview

This project simulates a state-level electoral roll revision process for Tamil Nadu’s 2026 elections.  
It detects duplicates, underage, migrated, and deceased voters and maps them to final eligibility outcomes using a structured validation workflow.

The system is built end-to-end using Python (Pandas), MySQL, and Power BI.

---

## Key Results

- Total Registered Voters: 53,000+
- Final Eligible Voters: 44,000+
- Total Deleted: 11,000+
- Deletion Rate: 21.59%
- Risk Index: 17%
- Verification Efficiency: 91%

---

## Project Structure

```
Electoral-Roll-Integrity-System/
│
├── python/                 → Data generation & processing pipeline
├── sql/                    → Database schema & analysis queries
├── dashboard/              → Power BI report & preview
├── requirements.txt        → Python dependencies
└── README.md
```

---

## Data Processing Flow

1. Generated 50K+ voter records within a 2021–2026 registration window.
2. Injected anomalies:
   - Aadhaar duplicates
   - Phone duplicates
   - Name + DOB duplicates
   - Underage voters
   - Migrated voters
   - Aadhaar-matched deceased voters
3. Built verification engine with:
   - check_type
   - verification_status
   - confidence_score
4. Mapped verified anomalies to final eligibility decisions.
5. Logged all deletion decisions into audit table.
6. Built SQL validation queries for governance checks.
7. Created Power BI dashboard for KPI tracking.

---

## Tech Stack

- Python (Pandas, NumPy, Faker)
- MySQL
- Power BI (DAX)

---

## How to Run

1. Execute `01_database_schema.sql` to create database and tables.
2. Run the Python notebook inside the `python/` folder.
3. Execute `02_analysis_queries.sql` for validation queries.
4. Refresh the Power BI dashboard.

---

## Dashboard

Power BI Public Link:
[https://app.powerbi.com/view?r=eyJrIjoiMzU0YzVmOWItMzg0ZC00MTRmLTkzMjYtZDBiNTY3Nzg1NWVkIiwidCI6IjUwZTFjNGMzLTE2ZmQtNGRkZS04ODAxLWIyZDQ5NGZkN2E5ZiJ9]
