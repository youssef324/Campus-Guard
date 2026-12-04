-- Run as campusguard_owner in campusguard. Expected: success and no persistent table.
BEGIN;
DO $$ BEGIN
 IF current_user <> 'campusguard_owner' OR current_database() <> 'campusguard' THEN RAISE EXCEPTION 'Wrong connection'; END IF;
END $$;
CREATE TABLE public.stage0_permission_test (test_id integer PRIMARY KEY);
ROLLBACK;
