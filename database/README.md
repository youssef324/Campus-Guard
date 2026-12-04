# CampusGuard V3 — PostgreSQL Stage 0

## Scope
Initialize a fresh local PostgreSQL 15+ database using native SQL and pgAdmin 4. Stage 0 creates no application tables. The 16-table ERD remains unchanged.

The V3 Software Architecture (pp. 13–14) proposes separate schema/migration ownership and restricted runtime grants. The database name, role names, public schema, UTC session default, and PostgreSQL 15+ baseline are implementation decisions. App roles (ADMIN, OFFICER, REVIEWER) are distinct from PostgreSQL roles.

| Database role | Purpose |
| --- | --- |
| postgres | Local server administrator |
| campusguard_owner | Owns the database and creates its tables |
| campusguard_app | Restricted future Spring Boot login |

## Setup in pgAdmin
Use a fresh dedicated development instance. Do not run these scripts against an existing shared database without reviewing ownership and ACLs. Run files separately in order; the first two are intentionally not rerunnable.

1. Register the local server (localhost:5432 by default) as postgres and open Query Tool on the postgres maintenance database. Run `00_setup/01_create_roles.sql`. Alternatively create the two roles through pgAdmin with matching flags, not both methods. Set strong distinct passwords using the role Definition dialogs before registering new connections. Never put real credentials into Git or SQL files.
2. Run `02_create_database.sql` alone with auto-commit enabled (CREATE DATABASE cannot run in a transaction).
3. Refresh Databases, open a new Query Tool on campusguard as postgres, and run `03_database_security.sql`.
4. Reconnect to campusguard as postgres and run `04_verify_setup.sql`. Check the database owner is campusguard_owner, UTC is active, and both roles have LOGIN but no elevated role flags. The permission booleans must be true, false, false, true, false, true, false, in that order. The public schema must have no base tables.
5. Register two connections to the same server, using campusguard as maintenance database and campusguard_owner or campusguard_app as username. Run `05_test_owner.sql` as owner and `06_test_app.sql` as app. Both scripts must complete; the latter reports a PASS notice only if the attempted table creation is denied with SQLSTATE 42501. If any script errors, issue ROLLBACK if a transaction is open, then investigate before moving on.

## Security and limitations
- Do not connect Spring Boot as postgres or campusguard_owner. Do not grant the app membership in the owner role.
- Explicit per-table privileges will be added later. No blanket future table grants.
- All application tables should be created as campusguard_owner. These scripts do not configure pg_hba.conf, TLS, host/firewall isolation, or access to other databases in the cluster. Keep the development server local.
- UTC is a database session default, not a restriction on session overrides.
- No USERS, AUDIT_LOGS, Java, Flyway, real data, or credentials are included.
- SQL review is not proof of successful execution. Run and record all local verification and permission tests before starting Stage 1.

## Next stage
Create USERS and AUDIT_LOGS based on ERD V3, with explicit constraints, permissions and audit-chain design. No additional tables are introduced here.
