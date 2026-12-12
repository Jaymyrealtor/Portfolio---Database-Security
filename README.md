# Jeremiah Stokes — Database Administration & Information Security Portfolio

* **Candidate:** Jeremiah Stokes (Team 1)
* **Institution:** Ferris State University — Department of Information Security and Intelligence
* **Course:** ISIN 306: Security Informatics
* **Instructor:** Dr. Greg Gogolin
* **Date:** December 2026

---

## Executive Summary

This portfolio demonstrates my applied capabilities in relational database architecture, enterprise security hardening, disaster recovery planning, and Transact-SQL (T-SQL) administration within Microsoft SQL Server. Organized across three progressive phases in the Table of Contents below, these deliverables showcase my ability to design normalized data models from the ground up, author enterprise governance policies, and engineer production-grade T-SQL automation.

To test and validate these skills against realistic business pressures, the centerpiece of this portfolio is built around **CORPORATION**—a simulated enterprise scenario supporting 1,500 end users with approximately $250M in annual net sales and a 10% forecasted growth rate. Within this scenario, CORPORATION operates in a kinetic environment shaped by quarterly regulatory guardrails, rigid Cloud Service Provider (CSP) service agreements, legacy system incompatibilities, and operational risks ranging from human-in-the-loop errors to unexpected infrastructure disruptions.

Rather than recommending a costly full-system overhaul, my work in this repository demonstrates how disciplined database engineering mitigates those risks at scale:
* **Schema & Data Integrity (Phase 1):** Designing relational tables with strict primary/foreign keys, check constraints, and historical rate preservation to prevent billing and data anomalies.
* **Security & Continuity Governance (Phase 2):** Authoring administrative standards, defense-in-depth security controls, lockout/tagout disaster recovery protocols, and formal Change Control documentation tailored to CORPORATION's growth and CSP constraints.
* **Standardized T-SQL Administration (Phase 3):** Developing and validating 24+ authorized T-SQL reference routines—using the Equipment Rental Database (`equipmentrentaldb`) scenario to demonstrate parameterized stored procedures, `TRY...CATCH` transaction rollbacks, automated `AFTER` audit triggers, least-privilege reporting views, active session management, and verified backup and restore operations.

---

## Table of Contents

### Phase 1: Relational Database Architecture & Modeling (October 2026)
* **[Database Design 1: Install and Populate](./Database%20Design%201%20Install%20and%20Populate.pdf)** — Covers initial relational schema engineering, primary/foreign key enforcement, domain check constraints, and synthetic data population.
* **[Database Design 2](./Database%20Design%202.pdf)** — Expands relational normalization, multi-table integrity constraints, and schema validation documentation.
* **[SQL 1 Entity-Relationship Diagram](./SQL%201%20Diagram%2010062026.png)** — Provides a visual schema blueprint illustrating table cardinality, primary keys, and foreign key relationships.
* **[SQL Lab 1 — Script (`SQL 1 10062026 .sql`)](./SQL%201%2010062026%20.sql)** — Demonstrates core DDL table creation, referential integrity constraints, and foundational data retrieval queries.
* **[SQL Lab 2 — Documentation](./sql%202%2010272026.pdf)** & **[Script (`sql 2 10272026.sql`)](./sql%202%2010272026.sql)** — Implements multi-table joins, aggregate reporting, conditional `CASE` logic, and date/revenue calculations.

### Phase 2: Enterprise Governance, Security & Disaster Recovery (November 2026)
* **[CORPORATION Database Standards](./CORPORATIONdatabasestandards11052026.pdf)** — Establishes baseline administrative standards, quarterly compliance guardrails, and operational risk mitigation policies.
* **[CORPORATION Security: Database Recommendation](./CORPORATIONSecuritydatabase11052026.pdf)** — Details defense-in-depth database security controls, access governance, and Cloud Service Provider (CSP) boundary protections.
* **[CORPORATION Backup and Recovery Recommendation](./CORPORATIONSBackup%20and%20Recovery.pdf)** — Outlines business continuity architecture, backup retention schedules, lockout/tagout recovery protocols, and change control procedures.

### Phase 3: Advanced T-SQL Administration & Capstone Manual (December 2026)
* **[SQL Lab 3 — Stored Procedures, Triggers & Transactions](./SQL%203%2012012026.pdf)** — Builds parameterized stored procedures, `AFTER` DML audit triggers, and `TRY...CATCH` atomic transaction rollbacks.
* **[SQL Lab 4 — T-SQL Development & Database Administration Manual](./SQL%204%2012082026.pdf)** — Compiles 24 authorized administrative routines covering session management, restricted views/roles, T-SQL backup/restore (`WITH MOVE`), cross-database joins, and 10,000-row synthetic dataset generation.
* **[Competition Analysis](./Competition.pdf)** — Presents a comparative technical evaluation and strategic infrastructure assessment.

---

## Core Technical Competencies

* **Database Administration (MS SQL Server / SSMS):** Full and copy database backups, point-in-time recovery, active session monitoring (`sys.dm_exec_sessions`), and least-privilege role-based access views.
* **T-SQL Development:** Parameterized stored procedures, multi-row `AFTER` audit triggers, local temporary tables, `TRY...CATCH` rollback handling with `THROW`, and set-based synthetic data generation.
* **Data Integrity & Compliance:** Entity, referential, and domain constraint enforcement, historical pricing preservation, and formal Change Control documentation.
