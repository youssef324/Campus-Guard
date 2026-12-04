-- Run as postgres, connected to campusguard only.
BEGIN;
DO $$ BEGIN
  IF current_database() <> 'campusguard' OR current_user <> 'postgres' THEN
    RAISE EXCEPTION 'Wrong database or role';
  END IF;
END $$;
REVOKE ALL ON DATABASE campusguard FROM PUBLIC;
GRANT CONNECT ON DATABASE campusguard TO campusguard_app;
ALTER SCHEMA public OWNER TO campusguard_owner;
REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO campusguard_app;
ALTER DATABASE campusguard SET timezone TO 'UTC';
COMMIT;
