# Algohire Technologies — QA Engineer (Fresher) Take-Home Assessment

**Candidate:** Dasari Vijay Manikanta  
**Submission Date:** December 5, 2026  
**Walkthrough Video (≤ 3 min):** https://drive.google.com/file/d/1CNT1RWRquYR1zPZDLhyotzaGGaXoluGA/view?usp=sharing

---

## Repository Structure & Deliverables

| Part | Deliverable | Path / Link |
| :--- | :--- | :--- |
| **Parts 1, 2, 4, 6, 7** | Full Assessment Report (Product Brief, Exploratory Sessions, API Findings, 9 Bug Reports, Test Strategy) | [`report.pdf`](report.pdf) |
| **Part 3** | Structured Website Test Cases (35 cases + Top 8 Automation Candidates) | [`QA_Test_Cases_Normal.xlsx`](QA_Test_Cases_Normal.xlsx) |
| **Part 4 (API)** | Postman Collection (20 requests, 7-step chained lifecycle, 25/25 assertions passing, secrets blanked) | [`api/collection.json`](api/collection.json) |
| **Part 4 (Env)** | Postman Environment (secrets blanked) | [`api/environment.json`](api/environment.json) |
| **Part 5 (SQL)** | PostgreSQL 12 Business & Data-Quality Audit Queries (Q1–Q23) | [`sql/queries.sql`](sql/queries.sql) |
| **Part 5 (DB Fiddle)** | Live PostgreSQL 12 Schema & Queries | [DB Fiddle Link](https://www.db-fiddle.com/f/t1SMJMeCgSDT2tpMhmsnKa/3) |
| **Evidence (API)** | Postman 7-Step Chained Flow (25/25 Passing) | [`evidence chainflow.png`](evidence%20chainflow.png) |
| **Evidence (DevTools)** | Browser DevTools UI vs. API Capture | [`evidence_devtools.png`](evidence_devtools.png) |

---

## How to Run the Postman Collection

1. Import [`api/collection.json`](api/collection.json) and [`api/environment.json`](api/environment.json) into Postman.
2. Select the imported environment and fill in `username` (`admin`) and `password` (`password123`) locally.
3. Open **1. Chained Booking Flow (Dependent 7-Step Lifecycle)** in Postman Collection Runner and click **Run** (25/25 assertions pass).
