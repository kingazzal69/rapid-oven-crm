-- Read-only public roster feed for scheduling.
-- Exposes only the roster ticks (weekday -> staff first names) and daily job limits.
-- No leads, clients, jobs, phone numbers, notes or other CRM settings are exposed.
-- Safe to run more than once.

create or replace view public.roster_feed as
select
  data->'jcRoster' as roster,
  data->'jcCap' as limits,
  updated_at
from public.config
where id = 'default'
limit 1;

comment on view public.roster_feed is
  'Public read-only roster feed: staff first names by weekday (0=Sun..6=Sat) and daily job limits only.';

revoke all on public.roster_feed from public;
grant select on public.roster_feed to anon, authenticated;

-- Make the REST API pick up the new view immediately.
notify pgrst, 'reload schema';
