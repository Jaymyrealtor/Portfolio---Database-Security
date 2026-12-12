# Jeremiah Stokes — Database Administration & Information Security Portfolio

* **Candidate:** Jeremiah Stokes (Team 1)
* **Institution:** Ferris State University — Department of Information Security and Intelligence
* **Course:** ISIN 306: Security Informatics
* **Instructor:** Dr. Greg Gogolin
* **Date:** December 2026

---

## Executive Summary

This portfolio demonstrates my applied capabilities in relational database architecture, enterprise security hardening, disaster recovery planning, and Transact-SQL (T-SQL) administration within Microsoft SQL Server. Organized across three progressive phases in the Table of Contents below, these deliverables showcase my ability to design normalized data models from the ground up, author enterprise governance policies, and engineer production-grade T-SQL routines.

To test and validate these skills against realistic business pressures, the centerpiece of this portfolio is built around **CORPORATION**—a simulated enterprise scenario supporting 1,500 end users with approximately $250M in annual net sales and a 10% forecasted growth rate. Within this scenario, CORPORATION operates in a kinetic environment shaped by quarterly regulatory guardrails, rigid Cloud Service Provider (CSP) service agreements, legacy system incompatibilities, and operational risks ranging from human-in-the-loop errors to unexpected infrastructure disruptions.

Rather than recommending a costly full-system overhaul, my work in this repository demonstrates how disciplined database engineering mitigates those risks at scale:
* **Schema & Data Integrity (Phase 1):** Designing relational tables with strict primary/foreign keys, check constraints, and historical rate preservation to prevent billing and data anomalies.
* **Security & Continuity Governance (Phase 2):** Authoring administrative standards, defense-in-depth security controls, lockout/tagout disaster recovery protocols, and formal Change Control documentation tailored to CORPORATION's growth and CSP constraints.
* **Standardized T-SQL Administration (Phase 3):** Developing and validating modular T-SQL routines—covering DDL schema engineering, custom scalar functions, parameterized stored procedures, `TRY...CATCH` transaction rollbacks, automated `AFTER` audit triggers, least-privilege reporting views, active session management, and verified backup and restore operations.

---

## Table of Contents

### Phase 1: Relational Database Architecture & Querying (October 2026)
* **[Database Design 1: Install and Populate](./Database%20Design%201%20Install%20and%20Populate.pdf)** — Covers initial 8-table relational schema engineering (`Country` database), sequential master/bridge table population, and row-count validation.
* **[SQL 1 Entity-Relationship Diagram](./SQL%201%20Diagram%2010062026.png)** — Provides a visual schema blueprint illustrating table cardinality, primary keys, and foreign key relationships across `Country`, `Continent`, `Language`, and `Person`.
* **[SQL Lab 1 — Script (`SQL 1 10062026 .sql`)](./SQL%201%2010062026%20.sql)** — Demonstrates multi-table implied joins, aggregate functions, `LIKE` pattern filtering, `TRUNCATE` operations, `GROUP BY` summaries, and multi-table inserts.
* **[SQL Lab 2 — Documentation](./sql%202%2010272026.pdf)** & **[Script (`sql 2 10272026.sql`)](./sql%202%2010272026.sql)** — Implements database views (`viewtwotable`), clustered primary key table definitions, `INNER`/`LEFT`/`RIGHT` outer joins, and multi-column sorting.

### Phase 2: Enterprise Governance, Security & Disaster Recovery (November 2026)
* **[CORPORATION Database Standards](./CORPORATIONdatabasestandards11052026.pdf)** — Establishes baseline administrative standards, vendor/platform governance, quarterly compliance guardrails, and operational risk mitigation policies.
* **[CORPORATION Security: Database Recommendation](./CORPORATIONSecuritydatabase11052026.pdf)** — Details defense-in-depth database security controls, passphrase/onboarding/offboarding policies, physical facility isolation, and Cloud Service Provider (CSP) boundary protections.
* **[CORPORATION Backup and Recovery Recommendation](./CORPORATIONSBackup%20and%20Recovery.pdf)** — Outlines business continuity architecture, OLTP/OLAP backup retention schedules, 9-step forensic lockout/tagout recovery protocols, active session termination (`KILL`), and formal Change Control Request Forms.
* **[Database Design 2](./Database%20Design%202.pdf)** — Expands relational normalization (`App` & `TOS` privacy tracking schema) alongside enforced datatype and naming standards.

### Phase 3: Procedural T-SQL, Database Administration & Capstone Manual (December 2026)
* **[SQL Lab 3 — DDL, Procedural Logic & Error Handling](./SQL%203%2012012026.pdf)** — Builds `IDENTITY` tables, composite/single-column indexes, database views, `IF`/`ELSE IF`/`CASE` control flow, `@@ERROR` validation, `IGNORE_DUP_KEY` deduplication, and multi-table `LEFT JOIN` reporting.
* **[SQL Lab 4 — Relational Updates, Scalar Functions & Rate Calculations](./SQL%204%2012082026.pdf)** — Implements relational foreign-key updates (`newapp`) and engineers an `insurance` database featuring a custom scalar age-calculation function (`dbo.getage`), age-bracket views (`viewgetcustomerrate`), `BIT` rider flags, and conditional `CASE` pricing calculations.
* **[CORPORATION T-SQL Development & Database Administration Manual](./CORPORATION_TSQL_Final.pdf)** *(Update filename if uploaded)* — Compiles 24 authorized administrative routines (`equipmentrentaldb`) covering entity/referential integrity constraints, parameterized stored procedures, `AFTER` DML audit triggers, `TRY...CATCH` transaction rollbacks, restricted reporting views/roles, active session termination, T-SQL backup/restore (`WITH MOVE`), cross-database joins, and 10,000-row synthetic dataset generation.
* **[Competition Analysis](./Competition.pdf)** — Presents a comparative technical evaluation and strategic infrastructure assessment.

---

## Core Technical Competencies

* **Database Administration (MS SQL Server / SSMS):** Full and copy database backups (`BACKUP` / `RESTORE WITH MOVE`), single/restricted-user lockout modes, active session monitoring (`sys.dm_exec_sessions`), and least-privilege role-based access views.
* **T-SQL Development:** Scalar user-defined functions (`dbo.getage`), parameterized stored procedures, multi-row `AFTER` audit triggers, local temporary tables, `TRY...CATCH` rollback handling with `THROW`, and set-based synthetic data generation.
* **Data Integrity & Compliance:** Entity, referential, and domain constraint enforcement, duplicate key prevention (`IGNORE_DUP_KEY`), historical pricing preservation, and formal Change Control documentation.
