-- Run as postgres. Fresh installation only.
-- Provision unique passwords separately in pgAdmin; never commit credentials.
BEGIN;
CREATE ROLE campusguard_owner LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
CREATE ROLE campusguard_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
COMMIT;
