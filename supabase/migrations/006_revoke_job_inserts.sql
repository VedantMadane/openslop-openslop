-- Jobs are server-issued. The asset queue callback is unauthenticated by
-- design (`@vercel/queue` does not sign deliveries), so a job row a caller
-- could write themselves is a way to run a connector with a `request` that
-- never passed the route's schema, from a session that has no API access.
-- `createJob` writes with the service key instead, which bypasses RLS.
drop policy if exists "jobs_insert_own" on jobs;
