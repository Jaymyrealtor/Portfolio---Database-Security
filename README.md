# Jeremiah Stokes — Database Administration & Information Security Portfolio

* **Candidate:** Jeremiah Stokes (Team 1)
* **Institution:** Ferris State University — Department of Information Security and Intelligence
* **Course:** ISIN 306: Security Informatics
* **Instructor:** Dr. Greg Gogolin
* **Date:** December 2026

---

## Executive Summary

The Senior Database Administrator, along with three supporting Administrators, presents these T-SQL Development and Database Administration recommendations to be implemented by CORPORATION, building directly upon CORPORATION’s established Database standards to support 1,500 end users and supporting entities. The mission readiness of CORPORATION relies upon the unified execution of these security policies, backup schedules, and standardized T-SQL database routines.

Due to the kinetic environment of CORPORATION operations, regulatory guardrails establish baseline recommendations across all departments; it is expected that these guardrails be re-examined quarterly to ensure compliance and uncover opportunities for restructuring. These guardrails require certain data to be housed, maintained, and controlled outside specific areas of operation, increasing CORPORATION's dependence on regional Cloud Service Providers (CSPs).

Proper risk mitigation requires reducing abnormal, predictable, and unforeseen circumstances that threaten the integrity of the overall operation. An assessment of CORPORATION's current and historical trends indicates that errors generated through human-in-the-loop operations, unpredictable weather patterns, technological failures, and unforeseen irregularities pose considerable danger to the current standing infrastructure.

Currently, CORPORATION transaction net sales equate to approximately $250M annually with a 10% forecasted growth pattern. To enforce the security, change control, and recovery standards already established for CORPORATION without a costly system overhaul, this phase establishes standardized, authorized T-SQL routines—enforcing relational constraints, parameterized stored procedures, `TRY...CATCH` transaction rollbacks, automated audit triggers, role-based access views, active session controls, and verified T-SQL backup and restore operations.

To demonstrate and standardize these controls safely prior to production deployment, the Equipment Rental Database (`equipmentrentaldb`) scenario and each numbered T-SQL script documented in this portfolio serve as CORPORATION’s authorized internal reference routines. Rather than permitting ad-hoc queries or unverified scripts across production environments, CORPORATION administrators and approved applications must utilize these validated T-SQL templates as the baseline standard across CORPORATION’s database infrastructure.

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
