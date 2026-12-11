-- Run once in Supabase Dashboard -> SQL Editor.
-- The application server uses the service_role key; do not expose it in browser code.
create table if not exists public.app_state (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;
grant all on table public.app_state to service_role;
-- No anon/authenticated policies are created: only the server-side service_role may access this table.

insert into storage.buckets (id, name, public)
values ('contestant-photos', 'contestant-photos', true)
on conflict (id) do update set public = excluded.public;
