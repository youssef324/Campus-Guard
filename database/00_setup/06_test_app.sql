-- Run as campusguard_app in campusguard.
-- PASS only if CREATE TABLE is denied with insufficient_privilege (42501).
BEGIN;
DO $$
BEGIN
 IF current_user <> 'campusguard_app' OR current_database() <> 'campusguard' THEN
   RAISE EXCEPTION 'Wrong connection';
 END IF;
 BEGIN
   CREATE TABLE public.stage0_permission_test (test_id integer PRIMARY KEY);
   RAISE EXCEPTION 'FAIL: application role can create tables';
 EXCEPTION WHEN insufficient_privilege THEN
   RAISE NOTICE 'PASS: application role denied CREATE TABLE (42501)';
 END;
END $$;
ROLLBACK;
