# Read-only roster feed

Public, read-only endpoint for scheduling agents to read the live CRM roster without signing in.

## What it exposes

Only two fields from the CRM settings row:

| Field | Meaning |
|---|---|
| `roster` | Array of 7 weekday lists, Sunday first. Each list contains staff first names (lowercase), e.g. `["aaron","kapil","paras"]`. |
| `limits` | Daily job limit per staff first name, e.g. `{"aaron":6,"jackson":3,...}`. |
| `updated_at` | When the settings row was last saved. |

It does not expose leads, clients, addresses, phone numbers, job notes, prices, templates, or any other settings.

## Endpoint

```
GET https://haarvltpfcbixqbwkxpl.supabase.co/rest/v1/roster_feed?select=roster,limits,updated_at
apikey: <the public Supabase anon key already used by index.html>
```

The endpoint is created by `supabase/migrations/0002_public_roster.sql`. It reads directly from `config.data.jcRoster` and `config.data.jcCap`, so ticks and job-limit changes made in the CRM appear automatically.

## To remove it

```sql
drop view if exists public.roster_feed;
notify pgrst, 'reload schema';
```
