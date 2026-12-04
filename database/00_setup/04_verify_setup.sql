-- Run as postgres in campusguard, using a new connection.
SELECT current_database(), current_user;
SHOW timezone;
SELECT datname, pg_get_userbyid(datdba) AS owner FROM pg_database WHERE datname='campusguard';
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole, rolreplication, rolbypassrls FROM pg_roles WHERE rolname IN ('campusguard_owner','campusguard_app');
SELECT has_database_privilege('campusguard_app','campusguard','CONNECT') AS app_connect,
       has_database_privilege('campusguard_app','campusguard','CREATE') AS app_create_schema,
       has_database_privilege('campusguard_app','campusguard','TEMP') AS app_temp,
       has_schema_privilege('campusguard_app','public','USAGE') AS app_usage,
       has_schema_privilege('campusguard_app','public','CREATE') AS app_create,
       has_schema_privilege('campusguard_owner','public','CREATE') AS owner_create,
       pg_has_role('campusguard_app','campusguard_owner','MEMBER') AS app_is_owner_member;
SELECT table_name FROM information_schema.tables WHERE table_schema='public' AND table_type='BASE TABLE';
